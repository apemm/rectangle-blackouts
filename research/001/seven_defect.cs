// See seven_defect.md for the segment test, symmetry reductions and replay instructions.
using System;
using System.Numerics;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using System.Diagnostics;

public class SevenDefect
{
    const int H=7;
    readonly int m, n;
    readonly int[] pairId, banned, cells, word, reverse, adj;
    readonly int[][] alt, conflicts;
    readonly UInt128[] mates, bit;
    UInt128 occupied, claimed;
    int nb;
    readonly Dictionary<(int,int,int),List<int>> sides=new Dictionary<(int,int,int),List<int>>();
    readonly Dictionary<(int,int,int),List<int>> diams=new Dictionary<(int,int,int),List<int>>();
    readonly int[] pairs, triples;
    readonly int[][] pairing;
    readonly int[] order;
    readonly long[] counts;
    bool first=true;
    public long solutions;
    public int[] witness;
    public SevenDefect(int width) {
       m=width; n=m*H;
       if(n>128) throw new ArgumentException();
       pairId=new int[n*n];
       banned=new int[n*n];
       alt=new int[n*n][];
       conflicts=new int[n*n][];
       cells=new int[n]; word=new int[m];
       bit=new UInt128[n]; mates=new UInt128[n];
       reverse=new int[128]; adj=new int[7];
       pairing=new int[128][];
       order=new int[m]; counts=new long[m+1];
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
    }

    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    bool Push(int p) {
       int offset=p*n;
       var next=claimed;
       if((mates[p]&(occupied|next))!=0) return false;
       next|=mates[p];
       for(int j=0;j<nb;j++){
           int id=pairId[offset+cells[j]];
           if(banned[id]!=0) return false;
           int[] ar=alt[id];
           for(int f=0;f<ar.Length;f+=2) {
               var u=bit[ar[f]]; var v=bit[ar[f+1]];
               if ((occupied&u)!=0) {
                   if((v&(occupied|next))!=0) return false;
                   next|=v;
               } else if ((occupied&v)!=0) {
                   if((u&next)!=0) return false;
                   next|=u;
               }
           }
       }
       for(int j=0;j<nb;j++){
           int id=pairId[offset+cells[j]];
           foreach(int b in conflicts[id]) banned[b]++;
           int[] ar=alt[id];
           for(int f=0;f<ar.Length;f+=2) {
               int u=ar[f],v=ar[f+1];
               mates[u]|=bit[v]; mates[v]|=bit[u];
           }
       }
       occupied|=bit[p]; claimed=next;
       cells[nb++]=p;
       return true;
    }
    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    void PopTo(int size, UInt128 old) {
       while(nb>size) {
           int p=cells[--nb]; occupied^=bit[p];
           int offset=p*n;
           for(int j=0;j<nb;j++){
               int id=pairId[offset+cells[j]];
               foreach(int b in conflicts[id]) banned[b]--;
               int[] ar=alt[id];
               for(int f=0;f<ar.Length;f+=2) {
                   int u=ar[f],v=ar[f+1];
                   mates[u]^=bit[v]; mates[v]^=bit[u];
               }
           }
       }
       claimed=old;
    }
    bool EndsOK(int x,int mask){
       if((x==0||x==m-1) && pairing[mask].Length<2) return false;
       return true;
    }
    bool Try(int x,int mask){
       if(!EndsOK(x,mask))return false;
       if(nb==0&&reverse[mask]<mask)return false;
       int[] rs=pairing[mask];
       for(int i=0;i<rs.Length;i++){
           int a=rs[i];
           if((adj[a]&mask)!=0)return false;
           for(int j=i+1;j<rs.Length;j++)if((adj[a]&adj[rs[j]])!=0)return false;
       }
       if(rs.Length==2){
           int a=x*7+rs[0], b=x*7+rs[1];
           if((mates[b]&(claimed|occupied))!=0||banned[pairId[a*n+b]]!=0)return false;
           for(int j=0;j<nb;j++)if(banned[pairId[b*n+cells[j]]]!=0)return false;
       }
       int size=nb;var old=claimed;
       foreach(int a in rs)if(!Push(7*x+a)){PopTo(size,old);return false;}
       foreach(int a in rs)adj[a]|=mask^(1<<a);
       word[x]=mask;
       return true;
    }
    void Undo(int x,int mask,UInt128 old){
       word[x]=0;
       foreach(int a in pairing[mask])adj[a]^=mask^(1<<a);
       PopTo(nb-pairing[mask].Length,old);
    }
    void Rest(int dep,int singles,int blanks,int dubs,int eligible){
       counts[dep]++;
       if(dep==m){
          solutions++; if(witness==null)witness=(int[])word.Clone();
          return;
       }
       int x=order[dep];
       var old=claimed;
       if(blanks>0 && x>0&&x<m-1){
          Rest(dep+1,singles,blanks-1,dubs,eligible);
          if(first && solutions>0)return;
       }
       if(singles>0 && x>0&&x<m-1)for(int mask=1;mask<128;mask*=2){
          if(Try(x,mask)){
             Rest(dep+1,singles-1,blanks,dubs,eligible); Undo(x,mask,old);
             if(first && solutions>0)return;
          }
       }
       if(dubs>0){
         int cand=eligible;
         while(cand!=0){
           int ix=BitOperations.TrailingZeroCount(cand); cand&=cand-1;
           int mask=pairs[ix];
           if(Try(x,mask)){
               int rem=eligible^(1<<ix);
               int cc=rem;
               while(cc!=0){
                  int pos=BitOperations.TrailingZeroCount(cc); cc&=cc-1;
                  int[] p=pairing[pairs[pos]];
                  if((adj[p[0]]&adj[p[1]])!=0)rem^=1<<pos;
               }
               if(BitOperations.PopCount((uint)rem)>=dubs-1)Rest(dep+1,singles,blanks,dubs-1,rem);
               Undo(x,mask,old);
               if(first && solutions>0)return;
           }
         }
       }
    }
    void Triple(int dep,int start,int tri,int singles,int blanks){
       if(tri==0){
          int k=dep;
          for(int x=0;x<m;x++)if(word[x]==0)order[k++]=x;
          int eligible=0;
          for(int ix=0;ix<pairs.Length;ix++){
             int[] p=pairing[pairs[ix]];
             if((adj[p[0]]&pairs[ix])==0&&(adj[p[0]]&adj[p[1]])==0)eligible|=1<<ix;
          }
          int dubs=m-dep-singles-blanks;
          if(BitOperations.PopCount((uint)eligible)>=dubs)Rest(dep,singles,blanks,dubs,eligible);
          return;
       }
       var old=claimed;
       for(int x=start;x+tri<=m;x++){
          if(dep>0 && x+order[0]>=m)break;
          if(dep==0 && tri==1 && 2*x>=m)break;
          foreach(int mask in triples){
            if(dep==0 && reverse[mask]<mask)continue;
            if(Try(x,mask)){
               order[dep]=x;
               Triple(dep+1,x+1,tri-1,singles,blanks);
               Undo(x,mask,old);
               if(first && solutions>0)return;
            }
          }
       }
    }
    public string Test(int tri,int singles,int blanks){
       var clock=Stopwatch.StartNew();
       Triple(0,0,tri,singles,blanks);
       return string.Format("m={0} t={1} single={2} blank={3} {4} {5:F2}s nodes={6}",m,tri,singles,blanks,witness==null?"UNSAT":string.Join(",",witness),clock.Elapsed.TotalSeconds,string.Join(",",counts));
    }
}
