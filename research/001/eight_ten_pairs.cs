// Supplement to the 8 by 10 search. See eight_ten_pairs.md.
// Compile in PowerShell 7.3 or newer with Add-Type -CompilerOptions '/optimize'.
using System;
using System.Numerics;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using System.Diagnostics;
using static System.Numerics.BitOperations;

public sealed class SevenTenFill
{
    const int H=8,W=10,N=80,target=20;
    // Row sets use the first seven rows. Bit j of labels[rows]
    // records whether rows contains the j-th possible double.
    readonly uint[] labels=new uint[128];
    readonly int[] pair=new int[21], topPair=new int[45];
    // Each bit of tops represents an entire pair of sites in row 8.
    // include indexes the pairs through one column, allow all pairs
    // contained in a column set, block the forbidden pairs at two pins.
    readonly ulong[] add=new ulong[128], include=new ulong[10], block=new ulong[N*N], allow=new ulong[1024];
    // Edges across two disjoint sets of the first seven rows.
    readonly uint[] cross=new uint[128*128];
    // For counting optimal seven-row crops, ignore every rectangle meeting row eight.
    readonly bool cropOnly;
    long limit;
    readonly int[] stack;
    readonly UInt128[] forbid,complete;
    readonly int[] size;
    readonly int[][][] choices;
    long visits;
    readonly string stopFile;
    void CancelIfRequested(){
        if(stopFile!=null && System.IO.File.Exists(stopFile))throw new OperationCanceledException();
    }
    readonly HashSet<UInt128> result = new HashSet<UInt128>();
    readonly List<UInt128> rects;
    public readonly int differentFours;

    HashSet<UInt128> Diagonals() {
        var groups = new Dictionary<(int,int,int),List<UInt128>>();
        var output = new HashSet<UInt128>();
        for(int a=0;a<N;a++) for(int b=a+1;b<N;b++){
            int x=a/H,y=a%H,u=b/H,v=b%H;
            var key=(x+u,y+v,(x-u)*(x-u)+(y-v)*(y-v));
            UInt128 seg=(((UInt128)1)<<a)|(((UInt128)1)<<b);
            if(!groups.TryGetValue(key,out var alt))
                groups[key]=alt=new List<UInt128>();
            foreach(UInt128 opp in alt) output.Add(seg|opp);
            alt.Add(seg);
        }
        return output;
    }

    // Independent construction. A and B are adjacent to the pivot P.
    HashSet<UInt128> PerpendicularSides(){
        var output = new HashSet<UInt128>();
        for(int p=0;p<N;p++) for(int a=0;a<N;a++) if(p!=a)
        for(int b=a+1;b<N;b++) if(p!=b){
            int ux=a/H-p/H, uy=a%H-p%H, vx=b/H-p/H, vy=b%H-p%H;
            if(ux*vx+uy*vy!=0)continue;
            int x=a/H+vx,y=a%H+vy;
            if(x<0||x>=W||y<0||y>=H)continue;
            output.Add((((UInt128)1)<<a)|(((UInt128)1)<<b)|(((UInt128)1)<<p)|(((UInt128)1)<<(H*x+y)));
        }
        return output;
    }

    void Index(UInt128 four,UInt128[] table) {
        // Each ordered list of three distinct cells gets the omitted cell.
        for(UInt128 a=four;a!=0;a&=a-1){
            int p=(int)UInt128.TrailingZeroCount(a);
            UInt128 rem=four^(((UInt128)1)<<p);
            for(UInt128 b=rem;b!=0;b&=b-1){
                int q=(int)UInt128.TrailingZeroCount(b);
                UInt128 rest=rem^(((UInt128)1)<<q);
                for(UInt128 c=rest;c!=0;c&=c-1){
                    int r=(int)UInt128.TrailingZeroCount(c);
                    table[p*(N*N)+q*N+r]|=rest^(((UInt128)1)<<r);
                }
            }
        }
    }

    public SevenTenFill(string stopFile=null, bool cropOnly=false) {
        this.cropOnly=cropOnly;
        int n=0;
        for(int x=0;x<7;x++)for(int y=x+1;y<7;y++)pair[n++]=(1<<x)|(1<<y);
        n=0;
        for(int x=0;x<10;x++)for(int y=x+1;y<10;y++){
            int m=(1<<x)|(1<<y);
            topPair[n]=m;
            include[x]|=1UL<<n;
            include[y]|=1UL<<n;
            for(int i=0;i<1024;i++)if((i&m)==m)allow[i]|=1UL<<n;
            n++;
        }
        for(int a=0;a<128;a++){
            for(int i=0;i<7;i++)if((a&(1<<i))!=0)add[a]|=(ulong)(a^(1<<i))<<(7*i);
            for(int j=0;j<21;j++)if((pair[j]&a)==pair[j])labels[a]|=1U<<j;
            for(int b=0;b<128;b++)for(int j=0;j<21;j++)
                if((pair[j]&a)!=0&&(pair[j]&b)!=0&&(pair[j]&(a|b))==pair[j])cross[a*128+b]|=1U<<j;
        }
        this.stopFile=stopFile;
        stack=new int[N];forbid=new UInt128[N*N*N];complete=new UInt128[N*N*N];
        size=new int[1<<W];choices=new int[1<<W][][];
        var r=Diagonals();
        if(!r.SetEquals(PerpendicularSides()))throw new Exception("rectangle lists differ");
        if(cropOnly){
            UInt128 last=0;
            for(int i=0;i<W;i++)last|=(UInt128)1<<(8*i+7);
            r.RemoveWhere(bits=>(bits&last)!=0);
        }
        rects=new List<UInt128>(r);
        var fours = new HashSet<UInt128>();
        for(int i=0;i<rects.Count;i++){
            Index(rects[i],complete);
            for(int j=0;j<i;j++){
                UInt128 diff=rects[i]^rects[j];
                if((int)UInt128.PopCount(diff)==4)fours.Add(diff);
            }
        }
        if(!fours.IsSupersetOf(r))throw new Exception("a hidden rectangle survived");
        differentFours=fours.Count;
        foreach(UInt128 f in fours) {
            Index(f,forbid);
            int a=-1,b=-1,top=0;
            for(UInt128 g=f;g!=0;g&=g-1){
                int p=(int)UInt128.TrailingZeroCount(g);
                if(p%8==7)top|=1<<(p/8);
                else if(a<0)a=p;
                else b=p;
            }
            if(PopCount((uint)top)==2){
                block[a*N+b]|=allow[top];
                block[b*N+a]|=allow[top];
            }
        }
        foreach(UInt128 t in complete)if((int)UInt128.PopCount(t)>1)throw new Exception("ambiguous fourth point");
        for(int i=0;i<size.Length;i++)size[i]=PopCount((uint)i);
        for(int i=0;i<(1<<W);i++){
            var ar=new List<int>[W+1];
            for(int j=0;j<=W;j++) ar[j]=new List<int>();
            for(int m=i;;m=(m-1)&i){
                ar[size[m]].Add(m);
                if(m==0)break;
            }
            choices[i]=new int[W+1][];
            for(int j=0;j<=W;j++) choices[i][j]=ar[j].ToArray();
        }
    }

    struct State {
        public UInt128 mask, claimed, invalid;
        public int k, rest, later;
        public uint eligible;
        public ulong tops,adj;
    }

    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Push(ref State s,int p) {
        if((s.invalid&(((UInt128)1)<<p))!=0)return false;
        if(p%8!=7){
            for(int t=0;t<s.k;t++)s.tops&=~block[p*N+stack[t]];
            if(s.tops==0)return false;
        }
        int off=p*(N*N);
        UInt128 b=s.invalid,c=s.claimed;
        for(int j=1;j<s.k;j++){
            int z=off+(stack[j]*N);
            for(int i=0;i<j;i++) {
                int id=z+stack[i];
                b|=forbid[id];
                UInt128 x=complete[id];
                if((c&x)!=0)return false;
                c|=x;
            }
        }
        s.invalid=b|c; s.claimed=c; s.mask|=((UInt128)1)<<p; stack[s.k++]=p;
        return true;
    }

    void Save(UInt128 bits){
        // Recheck every output from the literal definition of validity.
        var visible = new HashSet<UInt128>();
        foreach(UInt128 corners in rects)
            if(!visible.Add(corners&~bits))throw new Exception("duplicate presentation");
        if((int)UInt128.PopCount(bits)!=(cropOnly?18:target) || !result.Add(bits))throw new Exception("bad terminal");
    }


    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    void Count(){
        if(++visits>=limit)throw new OperationCanceledException("visit limit");
        if((visits&0x7ffffL)==0)CancelIfRequested();
    }
    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    static int Free(State s,int x){return 127&~(int)(s.invalid>>(8*x));}

    // Commit a whole crop column. Its row pairs may not repeat or
    // form a triangle with owners in three different columns.
    bool Place(ref State s,int x,int rows){
        int nr=size[rows];
        if(nr>=2){
            uint use=labels[rows];
            if((use & s.eligible)!=use)return false;
            int neighbors=0;
            for(int m=rows;m!=0;m&=m-1)
                neighbors|=127&(int)(s.adj>>(7*TrailingZeroCount((uint)m)));
            s.eligible&=~(use|cross[128*rows+neighbors]);
            s.adj|=add[rows];
        } else if(x==0||x==9){
            if(nr==0)return false;
            if(!cropOnly)s.tops&=include[x];
            if(s.tops==0)return false;
        }
        for(int f=rows;f!=0;f&=f-1)
            if(!Push(ref s,8*x+TrailingZeroCount((uint)f)))return false;
        // Remove top pairs that would use an individual forbidden cell.
        int ok=0;
        for(int j=0;j<10;j++)
            if(((s.invalid>>(8*j+7))&1)==0)ok|=1<<j;
        s.tops&=allow[ok];
        return s.tops!=0;
    }

    // All 18 crop points are known. Now try every surviving pair.
    void Finish(State s){
        if(cropOnly){Save(s.mask);return;}
        if(s.k!=18)throw new Exception("wrong profile size");
        for(ulong m=s.tops;m!=0;m&=m-1){
            var z=s;int top=topPair[TrailingZeroCount(m)];
            int x=TrailingZeroCount((uint)top),y=Log2((uint)top);
            if(Push(ref z,8*x+7)&&Push(ref z,8*y+7))Save(z.mask);
        }
    }
    void Singles(State s,int blanks){
        Count();
        if(s.rest==0){if(blanks==0)Finish(s);return;}
        int lowest=8,pos=-1,avail=0;
        for(int m=s.rest;m!=0;m&=m-1){
            int x=TrailingZeroCount((uint)m),a=Free(s,x);
            if(size[a]<lowest){lowest=size[a];pos=x;avail=a;}
        }
        s.rest^=1<<pos;
        if(blanks>0&&pos!=0&&pos!=9)Singles(s,blanks-1);
        if(blanks>size[s.rest])return;
        for(int m=avail;m!=0;m&=m-1){
            var z=s;
            if(Place(ref z,pos,m&-m))Singles(z,blanks);
        }
    }

    // rest contains candidate double columns, later contains columns
    // reserved for a singleton or a blank. Branch on the smallest list.
    void Doubles(State s,int d,int blanks){
        Count();
        if(d==0){
            s.rest|=s.later;
            Singles(s,blanks);return;
        }
        if(PopCount(s.eligible)<d)return;
        int lowest=22,pos=-1,ncolumns=0;
        uint union=0,cand=0;
        for(int m=s.rest;m!=0;m&=m-1){
            int x=TrailingZeroCount((uint)m);
            int a=Free(s,x);
            uint poss=s.eligible&labels[a];
            int p=PopCount(poss);
            if(poss!=0)ncolumns++;
            else if(a==0&&(blanks==0||x==0||x==9))return;
            union|=poss;
            if(p<lowest){pos=x;cand=poss;lowest=p;}
        }
        if(ncolumns<d||PopCount(union)<d)return;
        s.rest^=1<<pos;
        if(cand==0||ncolumns>d){
            var z=s;z.later|=1<<pos;
            if(!cropOnly&&(pos==0||pos==9))z.tops&=include[pos];
            if(z.tops!=0)Doubles(z,d,blanks);
        }
        for(uint m=cand;m!=0;m&=m-1){
            var z=s;
            if(Place(ref z,pos,pair[TrailingZeroCount(m)]))Doubles(z,d-1,blanks);
        }
    }

    // Place the quad, then the triples, in increasing order within a size.
    // mirror records the first triple position if no quad is present.
    void Tall(State s,int quads,int triples,int d,int blanks,int after,int mirror){
        Count();
        if(quads+triples==0){Doubles(s,d,blanks);return;}
        int len=quads==1?4:3;
        for(int x=after;x<W;x++)if((s.rest&(1<<x))!=0){
            if(mirror>=0 && x+mirror>9)break;
            if(s.k==0 && x>=5)break;
            foreach(int rows in choices[Free(s,x)][len]){
                var z=s;
                if(!Place(ref z,x,rows))continue;
                z.rest^=1<<x;
                if(len==4)Tall(z,0,triples,d,blanks,0,-1);
                else Tall(z,0,triples-1,d,blanks,x+1,s.k==0?x:mirror);
            }
        }
    }
    public string Run(int quad,int triples,int blanks,long visitLimit=long.MaxValue){
        int d=8+blanks-3*quad-2*triples;
        var sw=Stopwatch.StartNew();
        result.Clear();visits=0;limit=visitLimit;
        string state="complete";
        try{
            Tall(new State{rest=1023,eligible=(1U<<21)-1,tops=(1UL<<45)-1},
                 quad,triples,d,blanks,0,-1);
        }catch(OperationCanceledException){state="interrupted";}
        string words=string.Join(",",new List<UInt128>(result).ConvertAll(a=>a.ToString("X20")));
        return $"{state} q={quad} t={triples} b={blanks} visits={visits} seconds={sw.Elapsed.TotalSeconds:F2} solutions={result.Count} masks={words}";
    }
}
