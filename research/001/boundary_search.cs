// General boundary search for the successor boards. See board_search.md.
// Compile in PowerShell 7.3 or newer with Add-Type -CompilerOptions '/optimize'.
using System;
using System.Numerics;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using System.Diagnostics;
using static System.Numerics.BitOperations;

public sealed class BoundarySearch
{
    public readonly int H, W, N;
    readonly int minCol, minRow;
    readonly UInt128 outer;
    // Point (column,row) has bit column * H + row. Number from zero.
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
    readonly int target;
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

    public BoundarySearch(int h,int w,int wanted,int colLow,int rowLow,string stopFile=null) {
        if(h<4||h>11||w<h||w>13||w*h>128||colLow<2||colLow>h||rowLow<0||rowLow>w||
           wanted<2*colLow||wanted>h*w||(w==h && colLow!=rowLow))throw new ArgumentOutOfRangeException();
        H=h;W=w;N=h*w;target=wanted;minCol=colLow;minRow=rowLow;
        this.stopFile=stopFile;
        stack=new int[N];forbid=new UInt128[N*N*N];complete=new UInt128[N*N*N];
        size=new int[1<<W];choices=new int[1<<W][][];
        for(int x=0;x<W;x++)outer|=((UInt128)1|(UInt128)1<<(H-1))<<(H*x);
        var r=Diagonals();
        if(!r.SetEquals(PerpendicularSides()))throw new Exception("rectangle lists differ");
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
        foreach(UInt128 f in fours) Index(f,forbid);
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
        public int k, rest;
    }

    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Push(ref State s,int p) {
        if((s.invalid&(((UInt128)1)<<p))!=0)return false;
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
        if((int)UInt128.PopCount(bits)!=target || !result.Add(bits))throw new Exception("bad terminal");
    }

    void Search(State s,int max,int after) {
        if((++visits&0x7ffffL)==0)CancelIfRequested();
        if(s.k==target){Save(s.mask);return;}
        int need=target-s.k;
        if(size[s.rest]*max<need)return;
        // Specify columns of size max, in order, before any smaller size.
        if(max>=3){
            int lowerCap=0,eligible=0;
            for(int rr=s.rest;rr!=0;rr&=rr-1){
                int x=TrailingZeroCount((uint)rr);
                int available=((1<<H)-1)&~(int)(s.invalid>>(H*x));
                int amount=size[available];
                lowerCap+=Math.Min(max-1,amount);
                if(x>=after && amount>=max)eligible|=1<<x;
            }
            if(need>=max)for(;eligible!=0;eligible&=eligible-1){
                if(lowerCap+size[eligible]<need)return;
                int x=TrailingZeroCount((uint)eligible);
                int avail=((1<<H)-1)&~(int)(s.invalid>>(H*x));
                foreach(int mask in choices[avail][max]){
                    var child=s;
                    bool ok=true;
                    for(int f=mask;f!=0;f&=f-1)
                        if(!Push(ref child,x*H+TrailingZeroCount((uint)f))){ok=false;break;}
                    if(!ok)continue;
                    child.rest^=1<<x;
                    Search(child,max,x+1);
                }
            }
            if(lowerCap>=need)Search(s,max-1,0);
            return;
        }
        // Doubles, singletons and blanks. Fill one least available column.
        int pos=-1,min=H+1,cap=0;
        for(int rr=s.rest;rr!=0;rr&=rr-1){
            int x=TrailingZeroCount((uint)rr);
            int avail=((1<<H)-1)&~(int)(s.invalid>>(H*x));
            int m=size[avail];
            if(m<min){pos=x;min=m;}
            cap+=Math.Min(2,m);
        }
        if(cap<need)return;
        int avail2=((1<<H)-1)&~(int)(s.invalid>>(H*pos));
        s.rest^=1<<pos;
        for(int m=Math.Min(need,Math.Min(2,min));m>=Math.Max(0,need-(cap-Math.Min(2,min)));m--){
            foreach(int mask in choices[avail2][m]){
                var child=s;
                bool ok=true;
                for(int f=mask;f!=0;f&=f-1)
                    if(!Push(ref child,pos*H+TrailingZeroCount((uint)f))){ok=false;break;}
                if(ok)Search(child,2,0);
            }
        }
    }

    int Reverse(int mask){
        int b=0;for(int j=0;j<H;j++){b=(b<<1)|(mask&1);mask>>=1;}return b;
    }

    void Rows(State s,int a,int y){
        int avail=0,init=0;
        for(int x=0;x<W;x++){
            var bit=(UInt128)1<<(H*x+y);
            if((s.mask&bit)!=0)init|=1<<x;
            if(x!=0&&x!=W-1&&(s.invalid&bit)==0)avail|=1<<x;
        }
        for(int i=Math.Max(0,minRow-size[init]);i<=Math.Min(size[avail],target-s.k);i++){
            foreach(int row in choices[avail][i]){
                if(H==W && ((row|init)<a||Reverse(row|init)<a))continue;
                var z=s;bool ok=true;
                for(int f=row;f!=0;f&=f-1)if(!Push(ref z,H*TrailingZeroCount((uint)f)+y)){ok=false;break;}
                if(!ok)continue;
                if(y==0)Rows(z,a,H-1);
                else {z.invalid|=outer;Search(z,H-2,0);}
            }
        }
    }

    public string RunChunk(int a,int bStart,int bStop){
        if(a<0||a>=(1<<H)||bStart<0||bStart>bStop||bStop>(1<<H))
            throw new ArgumentOutOfRangeException();
        CancelIfRequested();
        visits=0;
        result.Clear();
        int low=minCol;
        if(size[a]>=low && a<=Reverse(a)){
            var s=new State{rest=(1<<(W-1))-2};
            bool ok=true;
            for(int f=a;f!=0;f&=f-1)if(!Push(ref s,TrailingZeroCount((uint)f))){ok=false;break;}
            if(ok)for(int b=Math.Max(a+1,bStart);b<bStop;b++)
                if(size[b]>=low && a<=Reverse(b)){
                    CancelIfRequested();
                    var z=s;ok=true;
                    for(int f=b;f!=0;f&=f-1)
                        if(!Push(ref z,H*(W-1)+TrailingZeroCount((uint)f))){ok=false;break;}
                    if(ok)Rows(z,a,0);
                }
        }
        return $"solutions={result.Count} visits={visits} boards={string.Join(",",Boards())}";
    }

    public string[] Boards(){
        var a=new List<string>();
        foreach(UInt128 m in result)a.Add(m.ToString("X"));
        a.Sort(StringComparer.Ordinal);
        return a.ToArray();
    }
}
