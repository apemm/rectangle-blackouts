// See seven_row_completion.md. 7 rows, at least eleven doubles, both end columns double.
// A set of remaining columns is rejected when no balanced cut can supply enough owners.
using System;
using System.Numerics;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using System.Diagnostics;

public class SevenEdgeOmission
{
    const int H=7;
    readonly int m, n;
    readonly int[] pairId, cells, word, reverse, adj;
    readonly int[][] alt, conflicts;
    readonly UInt128[] bit;

    readonly Dictionary<(int,int,int),List<int>> sides=new Dictionary<(int,int,int),List<int>>();
    readonly Dictionary<(int,int,int),List<int>> diams=new Dictionary<(int,int,int),List<int>>();
    readonly int[] pairs, triples;
    readonly int[][] pairing;
    readonly long[] counts;

    public long solutions;
    public int[] witness;
    public SevenEdgeOmission(int width) {
       m=width; n=m*H;
       if(n>128) throw new ArgumentException();
       pairId=new int[n*n];
       alt=new int[n*n][];
       conflicts=new int[n*n][];
       cells=new int[n]; word=new int[m];
       bit=new UInt128[n];
       reverse=new int[128]; adj=new int[7];
       pairing=new int[128][];
       counts=new long[m+1];
       var d=new List<int>(); var t=new List<int>();
       for (int mask=0;mask<128;mask++){
           var pts=new List<int>();
           for(int r=0;r<7;r++) if((mask&(1<<r))!=0){
               pts.Add(r); reverse[mask]|=1<<(6-r);
           }
           pairing[mask]=pts.ToArray();
           if(pts.Count==2)d.Add(mask);
           if(pts.Count==3)t.Add(mask);
       }
       pairs=d.ToArray(); triples=t.ToArray();
       var S=new (int,int,int)[n*n]; var D=new (int,int,int)[n*n];
       for(int i=0;i<n;i++) {
          bit[i]=(UInt128)1<<i;
          for(int j=i+1;j<n;j++){
              int id=i*n+j; pairId[i*n+j]=pairId[j*n+i]=id;
              int x=i/7,y=i%7,dx=j/7-x,dy=j%7-y;
              S[id]=(dx,dy,x*dx+y*dy); D[id]=(2*x+dx,2*y+dy,dx*dx+dy*dy);
              if(!sides.ContainsKey(S[id])) sides[S[id]]=new List<int>();
              sides[S[id]].Add(id);
              if(!diams.ContainsKey(D[id])) diams[D[id]]=new List<int>();
              diams[D[id]].Add(id);
          }
       }
       for(int i=0;i<n;i++) for(int j=i+1;j<n;j++){
          int id=i*n+j;
          var block=new HashSet<int>();
          foreach(int a in sides[S[id]]) foreach(int b in diams[D[a]]) block.Add(b);
          foreach(int a in diams[D[id]]) foreach(int b in sides[S[a]]) block.Add(b);
          block.Remove(id);
          conflicts[id]=new List<int>(block).ToArray();
          var list=new List<int>();
          foreach(int a in diams[D[id]]) if(a!=id) { list.Add(a/n); list.Add(a%n); }
          alt[id]=list.ToArray();
       }
       forbid=new UInt128[n*n*n]; fourth=new byte[n*n*n];
       rival=new int[n*n]; adjMask=new int[7*128];
       FillConflictData();
    }
    readonly UInt128[] forbid;
    readonly byte[] fourth;
    readonly int[] rival, adjMask;
    readonly int[] labels=new int[128];
    readonly int[] pairbit=new int[49];

    const int All=(1<<21)-1;
    struct State {
        public UInt128 invalid, claimed, tilted, occupied;
        public int allowed, taken, size;
        public ulong part;
    }
    State state;
    int initialD;
    readonly int[] crossing=new int[35];
    readonly ulong[] partBit=new ulong[21];
    const ulong allParts=(1UL<<35)-1;
    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Refine(int select) {
       ulong cc=state.part;
       if(select!=0)cc&=partBit[BitOperations.TrailingZeroCount(select)];
       int keep=0;
       ulong valid=0;
       while(cc!=0){
          int i=BitOperations.TrailingZeroCount(cc); cc&=cc-1;
          int edges=state.allowed&crossing[i];
          if(BitOperations.PopCount((uint)edges)>=initialD){
             valid|=1UL<<i; keep|=edges;
          }
       }
       if(valid==0)return false;
       state.part=valid; state.allowed=keep;return true;
    }
    void Add4(int a,int b,int c,int d){
        forbid[a*n*n+pairId[b*n+c]]|=bit[d];
        forbid[b*n*n+pairId[a*n+c]]|=bit[d];
        forbid[c*n*n+pairId[b*n+a]]|=bit[d];
    }
    void Add3(int a,int b,int c,int d) {
        fourth[a*n*n+pairId[b*n+c]]=(byte)(d+1);
        fourth[b*n*n+pairId[a*n+c]]=(byte)(d+1);
        fourth[c*n*n+pairId[b*n+a]]=(byte)(d+1);
    }
    void FillConflictData(){
        for(int i=0;i<21;i++){
            int[] ij=pairing[pairs[i]];
            pairbit[7*ij[0]+ij[1]]=pairbit[7*ij[1]+ij[0]]=1<<i;
        }
        for(int mask=0;mask<128;mask++)for(int i=0;i<21;i++)
            if((pairs[i]&mask)==pairs[i])labels[mask]|=1<<i;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
            int id=i*n+j;
            foreach(int b in conflicts[id]){
                int u=b/n,v=b%n;
                if(u==i||u==j||v==i||v==j)throw new Exception("intersection");
                Add4(i,j,u,v); Add4(i,j,v,u); Add4(i,u,v,j); Add4(j,u,v,i);
                if(u/7==v/7 && i/7!=j/7) {
                    // Only a vertical rival with the used tilted diagonal can ban an owner at any column.
                    if((i/7+j/7)%2==0 && i%7+j%7==u%7+v%7 &&
                       (i/7-j/7)*(i/7-j/7)+(i%7-j%7)*(i%7-j%7)==(u%7-v%7)*(u%7-v%7))
                       rival[id]|=pairbit[(u%7)*7+v%7];
                }
            }
            var ar=alt[id];
            for(int k=0;k<ar.Length;k+=2) {
                int u=ar[k],v=ar[k+1];
                Add3(i,j,u,v);Add3(i,j,v,u);Add3(u,v,i,j);Add3(u,v,j,i);
            }
        }
        for(int i=0;i<triples.Length;i++)for(int j=0;j<pairs.Length;j++){
            int a=triples[i]&pairs[j];
            if(a!=0&&a!=pairs[j]){
               crossing[i]|=1<<j;
               partBit[j]|=1UL<<i;
            }
        }
        // Pairs joining row r to any row of mask.
        for(int r=0;r<7;r++)for(int mask=0;mask<128;mask++){
            int b=0;
            foreach(int s in pairing[mask]) b|=pairbit[7*r+s];
            adjMask[128*r+mask]=b;
        }
    }
    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    int RowMask(UInt128 bits,int x){return (int)(bits>>(7*x))&127;}
    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Push(int p){
       if((state.invalid&bit[p])!=0)return false;
       int offset=p*n*n;
       var claimed=state.claimed;
       var tilted=state.tilted;
       var invalid=state.invalid;
       int allowed=state.allowed;
       int row=p%7, col=p/7;
       allowed&=~adjMask[128*row+RowMask(tilted,col)];
       for(int i=0;i<state.size;i++){
          int q=cells[i];
          allowed&=~rival[pairId[p*n+q]];
          for(int j=0;j<i;j++){
             int r=cells[j];
             int key=offset+pairId[q*n+r];
             invalid|=forbid[key];
             int w=fourth[key]-1;
             if(w<0)continue;
             if((claimed&bit[w])!=0)return false;
             claimed|=bit[w];
             if(col!=q/7 && col!=r/7 && q/7!=r/7 || row!=q%7 && row!=r%7 && q%7!=r%7) {
                 tilted|=bit[w];
                 allowed&=~adjMask[128*(w%7)+RowMask(state.occupied|bit[p],w/7)];
             }
          }
       }
       if((state.taken&allowed)!=state.taken)return false;
       state.invalid=invalid|claimed;
       state.occupied|=bit[p];
       state.claimed=claimed;
       state.tilted=tilted;
       state.allowed=allowed;
       cells[state.size++]=p;
       return true;
    }
    bool Try(int x,int mask) {
       var old=state;
       if(state.size==0&&reverse[mask]<mask)return false;
       if((RowMask(state.invalid,x)&mask)!=0)return false;
       var rs=pairing[mask];
       if(rs.Length>1){
           int add=labels[mask];
           if((add&state.allowed)!=add || (add&state.taken)!=0)return false;
           foreach(int a in rs)
               foreach(int b in rs)if(a!=b&&((adj[a]&adj[b])!=0))return false;
           state.taken|=add;
           foreach(int a in rs)foreach(int b in rs)if(a!=b)
               state.allowed&=~adjMask[128*a+adj[b]];
       }
       foreach(int a in rs)if(!Push(7*x+a)){ state=old;return false; }
       if(!Refine(labels[mask])){state=old;return false;}
       foreach(int a in rs) adj[a]|=mask^(1<<a);
       word[x]=mask;
       return true;
    }
    void Undo(int x,int mask,State old) {
       foreach(int a in pairing[mask])adj[a]^=mask^(1<<a);
       state=old;word[x]=0;
    }
    void Rest(int dep,int singles,int blanks,int dubs) {
       counts[dep]++;
       // The first half (including an odd middle column for eleven doubles)
       // contains at least six doubles in one of the two orientations.
       int half=(m+(initialD%2))/2;
       if(dep<=half && dep-(initialD-dubs)>half-6)return;
       if(dep==m){solutions++; witness=(int[])word.Clone();return;}
       int available=state.allowed&~state.taken;
       int able=0, forced=0, union=0;
       // Every remaining double needs two available rows, a new label,
       // and a slot that can accommodate the existing tilted claims.
       for(int col=dep;col<m;col++) {
           int rowset=127^RowMask(state.invalid,col);
           int poss=labels[rowset]&available;
           int tilt=RowMask(state.tilted,col);
           if(tilt!=0 && (initialD==12 || (tilt&(tilt-1))!=0))poss=0;
           union|=poss;
           if(rowset==0)forced++;
           if(poss!=0)able++;
           else if(col==0||col==m-1)return;
       }
       if(able<dubs || forced>blanks ||
          BitOperations.PopCount((uint)union)<dubs)return;
       int x=dep;
       var prior=state;
       state.allowed&=union|state.taken;
       if(!Refine(0)){state=prior;return;}
       var old=state;
       if(blanks>0 && x>0 && x<m-1) {
          Rest(dep+1,singles,blanks-1,dubs);
          if(solutions>0)return;
       }
       int rows=127^RowMask(state.invalid,x);
       if(singles>0 && x>0 && x<m-1){
          foreach(int a in pairing[rows]) {
             int mask=1<<a;
             if(Try(x,mask)){
               Rest(dep+1,singles-1,blanks,dubs);
               Undo(x,mask,old); if(solutions>0)return;
             }
          }
       }
       if(dubs>0){
          int cand=labels[rows]&available;
          while(cand!=0){
             int ix=BitOperations.TrailingZeroCount(cand);
             cand&=cand-1;
             int mask=pairs[ix];
             if(Try(x,mask)){
                Rest(dep+1,singles,blanks,dubs-1);
                Undo(x,mask,old); if(solutions>0)return;
             }
          }
       }
       state=prior;
    }
    public string Test(int blanks) {
       if(state.part!=0 || blanks<0 || blanks>1)throw new ArgumentException();
       initialD=11+blanks;
       int singles=m-initialD-blanks;
       if(singles<0)throw new ArgumentException();
       var clock=Stopwatch.StartNew();
       state.allowed=All; state.part=allParts;
       Rest(0,singles,blanks,initialD);
       long visits=0;
       foreach(long value in counts) visits+=value;
       return string.Format("m={0} doubles={1} singles={2} blanks={3} {4} {5:F2}s visits={6}",
               m,initialD,singles,blanks,witness==null?"UNSAT":string.Join(",",witness),
               clock.Elapsed.TotalSeconds,visits);
    }
}
