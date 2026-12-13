// Heuristic lower bounds for boards of at most 128 points.
// Every reported mask is checked against literal rectangle presentations.
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Runtime.CompilerServices;

public sealed class BoardWalk
{
    readonly int h, m, n;
    readonly int[] cells;
    readonly UInt128[] forbidden, fourth;
    readonly List<UInt128> rectangles = new();
    readonly Random rng;
    readonly UInt128 all;
    static UInt128 Bit(int p) => (UInt128)1 << p;
    static int Count(UInt128 mask) => (int)UInt128.PopCount(mask);
    static int First(UInt128 mask) => (int)UInt128.TrailingZeroCount(mask);
    static UInt128 Take(ref UInt128 mask) {
        UInt128 bit = Bit(First(mask));
        mask ^= bit;
        return bit;
    }

    public BoardWalk(int height, int width, int seed) {
        if(height < 4 || width < 4 || (long)height * width > 128)
            throw new ArgumentOutOfRangeException();
        h=height; m=width; n=h*m;
        all=UInt128.MaxValue >> (128-n);
        rng=new Random(seed);
        cells=new int[n];
        forbidden=new UInt128[n*n*n];
        fourth=new UInt128[n*n*n];
        var chords=new Dictionary<(int,int,int), List<UInt128>>();
        var through=new Dictionary<UInt128,List<UInt128>>();
        var fours=new HashSet<UInt128>();
        for(int a=0;a<n;a++) for(int b=0;b<a;b++) {
            int x=a/h, y=a%h, dx=b/h-x, dy=b%h-y;
            var key=(2*x+dx,2*y+dy,dx*dx+dy*dy);
            if(!chords.TryGetValue(key,out var list)) chords[key]=list=new();
            UInt128 seg=Bit(a)|Bit(b);
            foreach(UInt128 other in list) {
                UInt128 r=seg|other;
                rectangles.Add(r);
                Index(r,fourth);
                for(UInt128 t=r;t!=0;) {
                    UInt128 p=Take(ref t);
                    for(UInt128 v=t;v!=0;) {
                        UInt128 pair=p|Take(ref v);
                        if(!through.TryGetValue(pair,out var seen))through[pair]=seen=new();
                        foreach(UInt128 prev in seen) fours.Add(r^prev);
                        seen.Add(r);
                    }
                }
            }
            list.Add(seg);
        }
        if(!fours.IsSupersetOf(rectangles)) throw new Exception("Missing hidden rectangle");
        foreach(UInt128 four in fours) Index(four,forbidden);
    }

    void Index(UInt128 four, UInt128[] table) {
        if(Count(four)!=4) throw new Exception("Not a four-set");
        for(UInt128 t=four;t!=0;) {
            int p=First(Take(ref t));
            UInt128 rem=four^Bit(p);
            for(UInt128 u=rem;u!=0;) {
                int q=First(Take(ref u));
                UInt128 rest=rem^Bit(q);
                for(UInt128 v=rest;v!=0;) {
                    UInt128 r=Take(ref v);
                    table[(p*n+q)*n+First(r)] |= rest^r;
                }
            }
        }
    }

    struct State { public UInt128 mask, claims, invalid; public int k; }

    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Push(ref State s,int p) {
        UInt128 bit=Bit(p);
        if((s.invalid & bit)!=0)return false;
        UInt128 ban=s.invalid, w=s.claims;
        for(int j=1;j<s.k;j++) {
            int id=(p*n+cells[j])*n;
            for(int i=0;i<j;i++) {
                int t=id+cells[i];
                UInt128 f=fourth[t];
                if((w&f)!=0)return false;
                w|=f; ban|=forbidden[t];
            }
        }
        s.mask|=bit; s.claims=w; s.invalid=ban|w|bit;
        cells[s.k++]=p;
        return true;
    }

    State Build(UInt128 mask) {
        State s=default;
        for(UInt128 t=mask;t!=0;)
            if(!Push(ref s,First(Take(ref t))))throw new Exception("Invalid starting mask");
        return s;
    }

    int Pick(UInt128 mask) {
        int j=rng.Next(Count(mask));
        while(j-->0) mask&=mask-1;
        return First(mask);
    }

    // Partially erase a board, then grow a maximal extension in a new order.
    State Grow(UInt128 keep, UInt128 avoid) {
        State s=Build(keep);
        UInt128 pool=all & ~s.invalid;
        while(pool!=0) {
            UInt128 fresh=pool & ~avoid;
            int p=Pick(fresh!=0 ? fresh : pool);
            pool^=Bit(p);
            if(Push(ref s,p)) pool &= ~s.invalid;
        }
        return s;
    }

    public string Describe(string value) {
        UInt128 mask=UInt128.Parse(value,System.Globalization.NumberStyles.HexNumber);
        if((mask & ~all)!=0)throw new ArgumentException("Point outside board");
        var seen=new HashSet<UInt128>();
        foreach(UInt128 r in rectangles)
            if(!seen.Add(r & ~mask)) throw new Exception("Presentation collision");
        State s=Build(mask);
        var cols=new int[h+1]; var rows=new int[m+1];
        for(int x=0;x<m;x++) cols[Count((mask>>(x*h)) & (Bit(h)-1))]++;
        for(int y=0;y<h;y++) {
            int d=0;
            for(int x=0;x<m;x++) if((mask&Bit(x*h+y))!=0)d++;
            rows[d]++;
        }
        return $"size={s.k} mask={mask:X} cols={string.Join(",",cols)} rows={string.Join(",",rows)}";
    }

    public string Walk(int seconds, string initial, string stopFile) {
        State best=Build(UInt128.Parse(initial,System.Globalization.NumberStyles.HexNumber));
        State here=best;
        var sw=Stopwatch.StartNew();
        int ties=0;
        long steps=0;
        while(sw.Elapsed.TotalSeconds<seconds) {
            if((steps&255)==0 && File.Exists(stopFile))
                throw new OperationCanceledException();
            if(steps%512==0)here=Grow(0,0);
            else if(steps%64==0)here=best;
            UInt128 keep=here.mask;
            int r=rng.Next(1,Math.Min(here.k,steps%8==0 ? 9 : 5)+1);
            for(int j=0;j<r;j++) keep^=Bit(Pick(keep));
            State next=Grow(keep,here.mask);
            if(next.k>=here.k || (next.k+1==here.k && rng.Next(12)==0))
                here=next;
            if(here.k>best.k) {best=here;ties=0;}
            if(here.k==best.k && here.mask!=best.mask && rng.Next(++ties)==0)
                best=here;
            steps++;
        }
        return Describe(best.mask.ToString("X"))+$" steps={steps} elapsed={sw.Elapsed.TotalSeconds:F2}";
    }
}
