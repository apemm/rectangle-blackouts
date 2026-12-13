// See square_eight.md. The search uses no symmetry reduction.
// Compile in PowerShell 7.3 or newer with Add-Type -CompilerOptions '/optimize'.
using System;
using System.Numerics;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using System.Diagnostics;
using static System.Numerics.BitOperations;

public sealed class SquareEight
{
    // Point (column,row) has bit column * 8 + row. Number from zero.
    readonly int[] stack = new int[64];
    readonly ulong[] forbid = new ulong[64*64*64], complete = new ulong[64*64*64];
    readonly int[] size = new int[256];
    readonly int[][][] choices = new int[256][][];
    readonly long[] counts = new long[9];
    readonly HashSet<ulong> result = new HashSet<ulong>();
    readonly List<ulong> rects;
    readonly int target;
    public readonly int differentFours;

    static HashSet<ulong> Diagonals() {
        var groups = new Dictionary<(int,int,int),List<ulong>>();
        var output = new HashSet<ulong>();
        for(int a=0;a<64;a++) for(int b=a+1;b<64;b++){
            int x=a/8,y=a%8,u=b/8,v=b%8;
            var key=(x+u,y+v,(x-u)*(x-u)+(y-v)*(y-v));
            ulong seg=(1UL<<a)|(1UL<<b);
            if(!groups.TryGetValue(key,out var alt))
                groups[key]=alt=new List<ulong>();
            foreach(ulong opp in alt) output.Add(seg|opp);
            alt.Add(seg);
        }
        return output;
    }

    // Independent construction. A and B are adjacent to the pivot P.
    static HashSet<ulong> PerpendicularSides(){
        var output = new HashSet<ulong>();
        for(int p=0;p<64;p++) for(int a=0;a<64;a++) if(p!=a)
        for(int b=a+1;b<64;b++) if(p!=b){
            int ux=a/8-p/8, uy=a%8-p%8, vx=b/8-p/8, vy=b%8-p%8;
            if(ux*vx+uy*vy!=0)continue;
            int x=a/8+vx,y=a%8+vy;
            if(x<0||x>=8||y<0||y>=8)continue;
            output.Add((1UL<<a)|(1UL<<b)|(1UL<<p)|(1UL<<(8*x+y)));
        }
        return output;
    }

    static void Index(ulong four,ulong[] table) {
        // Each ordered list of three distinct cells gets the omitted cell.
        for(ulong a=four;a!=0;a&=a-1){
            int p=TrailingZeroCount(a);
            ulong rem=four^(1UL<<p);
            for(ulong b=rem;b!=0;b&=b-1){
                int q=TrailingZeroCount(b);
                ulong rest=rem^(1UL<<q);
                for(ulong c=rest;c!=0;c&=c-1){
                    int r=TrailingZeroCount(c);
                    table[p*4096+q*64+r]|=rest^(1UL<<r);
                }
            }
        }
    }

    public SquareEight(int wanted=17) {
        if(wanted<17||wanted>64)throw new ArgumentOutOfRangeException();
        target=wanted;
        var r=Diagonals();
        if(!r.SetEquals(PerpendicularSides())||r.Count!=1192)throw new Exception("rectangle lists differ");
        rects=new List<ulong>(r);
        var fours = new HashSet<ulong>();
        for(int i=0;i<rects.Count;i++){
            Index(rects[i],complete);
            for(int j=0;j<i;j++){
                ulong diff=rects[i]^rects[j];
                if(PopCount(diff)==4)fours.Add(diff);
            }
        }
        if(!fours.IsSupersetOf(r))throw new Exception("a hidden rectangle survived");
        differentFours=fours.Count;
        foreach(ulong f in fours) Index(f,forbid);
        foreach(ulong t in complete)if(PopCount(t)>1)throw new Exception("ambiguous fourth point");
        for(int i=0;i<256;i++){
            size[i]=PopCount((uint)i);
            var ar=new List<int>[9];
            for(int j=0;j<=8;j++) ar[j]=new List<int>();
            for(int m=i;;m=(m-1)&i){
                ar[size[m]].Add(m);
                if(m==0)break;
            }
            choices[i]=new int[9][];
            for(int j=0;j<=8;j++) choices[i][j]=ar[j].ToArray();
        }
    }

    struct State {
        public ulong mask, claimed, invalid;
        public int k, rest;
    }

    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Push(ref State s,int p) {
        if((s.invalid&(1UL<<p))!=0)return false;
        int off=p<<12;
        ulong b=s.invalid,c=s.claimed;
        for(int j=1;j<s.k;j++){
            int z=off+(stack[j]<<6);
            for(int i=0;i<j;i++) {
                int id=z+stack[i];
                b|=forbid[id];
                ulong x=complete[id];
                if((c&x)!=0)return false;
                c|=x;
            }
        }
        s.invalid=b|c; s.claimed=c; s.mask|=1UL<<p; stack[s.k++]=p;
        return true;
    }

    void Save(ulong bits){
        // Recheck every output from the literal definition of validity.
        var visible = new HashSet<ulong>();
        foreach(ulong corners in rects)
            if(!visible.Add(corners&~bits))throw new Exception("duplicate presentation");
        if(PopCount(bits)!=target || !result.Add(bits))throw new Exception("bad terminal");
    }

    void Search(State s,int max,int after) {
        counts[8-size[s.rest]]++;
        if(s.k==target){Save(s.mask);return;}
        int need=target-s.k;
        if(size[s.rest]*max<need)return;
        // Specify columns of size max, in order, before any smaller size.
        if(max>=3){
            if(need>=max)for(int x=after;x<8;x++)if((s.rest&(1<<x))!=0){
                if(size[s.rest]*(max-1)+size[s.rest>>x]<need)return;
                int avail=255&~(int)(s.invalid>>(8*x));
                foreach(int mask in choices[avail][max]){
                    var child=s;
                    bool ok=true;
                    for(int f=mask;f!=0;f&=f-1)
                        if(!Push(ref child,x*8+TrailingZeroCount((uint)f))){ok=false;break;}
                    if(!ok)continue;
                    child.rest^=1<<x;
                    Search(child,max,x+1);
                }
            }
            Search(s,max-1,0);
            return;
        }
        // Doubles, singletons and blanks. Fill one least available column.
        int pos=-1,min=9,cap=0;
        for(int rr=s.rest;rr!=0;rr&=rr-1){
            int x=TrailingZeroCount((uint)rr);
            int avail=255&~(int)(s.invalid>>(8*x));
            int m=size[avail];
            if(m<min){pos=x;min=m;}
            cap+=Math.Min(2,m);
        }
        if(cap<need)return;
        int avail2=255&~(int)(s.invalid>>(8*pos));
        s.rest^=1<<pos;
        for(int m=Math.Min(need,Math.Min(2,min));m>=Math.Max(0,need-(cap-Math.Min(2,min)));m--){
            foreach(int mask in choices[avail2][m]){
                var child=s;
                bool ok=true;
                for(int f=mask;f!=0;f&=f-1)
                    if(!Push(ref child,pos*8+TrailingZeroCount((uint)f))){ok=false;break;}
                if(ok)Search(child,2,0);
            }
        }
    }

    public string Run(){
        if(counts[0]!=0)throw new Exception("Use a new instance for each search.");
        var sw=Stopwatch.StartNew();
        Search(new State{rest=255},8,0);
        return $"size {target} rectangles={rects.Count} four-sets={differentFours} visits={string.Join(",",counts)} solutions={result.Count} {sw.Elapsed.TotalSeconds:F2}s";
    }

    public string[] Boards(){
        var a=new List<string>();
        foreach(ulong m in result)a.Add(m.ToString("X16"));
        a.Sort(StringComparer.Ordinal);
        return a.ToArray();
    }
}
