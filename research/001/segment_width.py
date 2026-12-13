"""Translation counts of connected segment obstructions. Python 3.10+.
No state matrix, no search for a maximizing board. Intended for small checks.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import comb, factorial
from argparse import ArgumentParser

def bits(n):
    while n:
        v=n&-n
        yield v.bit_length()-1
        n-=v

def graphs(h,m,minimum=0):
    pairs=list(combinations(range(h),2))
    for k in range(max(0,minimum),len(pairs)+1):
        for F in combinations(pairs,k):
            nbr=[1<<y for y in range(h)]
            for a,b in F:
                nbr[a]|=1<<b
                nbr[b]|=1<<a
            cl=sorted({nbr[a]&nbr[b] for a,b in F})
            if len(cl)>m or any(t&~nbr[y] for t in cl for y in bits(t)):
                continue
            e=sum(t.bit_count()-1 for t in cl)
            if e>=minimum:
                yield tuple(cl),frozenset(F),e

def rectangles(h,w):
    diag=defaultdict(list)
    for a,b in combinations(product(range(w),range(h)),2):
        x,y=a
        u,v=b
        diag[x+u,y+v,(x-u)**2+(y-v)**2].append((a,b))
    for segments in diag.values():
        for e,f in combinations(segments,2):
            yield frozenset(e+f)

def supports(h,w):
    """A support is the set of forced black masks, with its two margins.
    Dictionary keys specify the remote pair that activates this support.
    """
    events=defaultdict(set)
    def emit(cells,frame,pair=None):
        if min(x for x,y in frame)!=0:return
        masks=defaultdict(int)
        for x,y in cells:
            masks[x]|=1<<y
        left=min(masks)
        right=max(x for x,y in frame)-max(masks)
        events[pair].add((tuple((x-left,masks[x]) for x in sorted(masks)),left,right))

    tilted=[r for r in rectangles(h,w) if len({x for x,y in r})>2]
    seen=defaultdict(list)
    for r in tilted:
        emit(r,r)
        for p in r:
            for other in seen[p]:
                emit(r^other,r|other)
            seen[p].append(r)
            x,y=p
            for v in range(h):
                if v!=y:
                    emit((r-{p})|{(x,v)},r,tuple(sorted((v,y))))
        for p,q in combinations(r,2):
            rem=r-{p,q}
            x,y=p
            u,v=q
            if x==u:
                emit(rem,r,tuple(sorted((y,v))))
            elif y==v:
                for t in range(h):
                    if t!=y:emit(rem|{(x,t),(u,t)},r)
            else:
                emit(rem|{(x,v),(u,y)},r)
    return events

def connected_sum(n,edges):
    """Alternating sum of connected spanning edge families."""
    N=1<<n
    ok=[1]*N
    for edge in edges: ok[edge]=0
    for j in range(n):
        bit=1<<j
        for t in range(N):
            if t&bit and not ok[t^bit]:ok[t]=0
    g=ok[:]
    for s in range(1,N):
        root=s&-s
        tail=s^root
        part=tail
        while part:
            if ok[part]: g[s]-=g[s^part]
            part=(part-1)&tail
    return g[-1]

@lru_cache(None)
def total(n,edges):
    if n>1:
        component=1
        while True:
            old=component
            for e in edges:
                if component&e:component|=e
            if component==old:break
        if component!=(1<<n)-1:return 0
    return connected_sum(n,edges)

class Geometry:
    def __init__(self,h,cap):
        self.h=h
        self.cap=cap
        self.patterns=supports(h,min(cap,2*(1+(h-1)**2//4)+1))

    def templates(self,cl,F):
        letters=[1<<y for y in range(self.h)]+list(cl)
        result=defaultdict(set)
        for p in (None,*F):
            for pattern,left,right in self.patterns[p]:
                xs=tuple(x for x,y in pattern)
                choices=[[t for t in letters if y&~t==0] for x,y in pattern]
                for ts in product(*choices):
                    result[tuple(zip(xs,ts))].add((left,right))
        return result

def kernels(h,cap,templates,cliques,singles):
    # Connected pieces are normalized to minimum occupied column 0.
    # Ordered coordinates for named cliques. Identical singleton slots
    # are enumerated as multisets and weighted by their multinomial.
    n=len(cliques)+singles
    out=Counter()
    W=1+(h-1)**2//4
    from itertools import combinations_with_replacement
    singleton_sites=tuple(product(range(cap),[1<<i for i in range(h)]))
    for sm in combinations_with_replacement(singleton_sites,singles):
        mult=factorial(singles)
        for rep in Counter(sm).values():mult//=factorial(rep)
        for xs in product(range(cap),repeat=len(cliques)):
            atoms=sorted(sm+tuple(zip(xs,cliques)))
            if atoms[0][0]:continue
            if any(b[0]-a[0]>W for a,b in zip(atoms,atoms[1:])):continue
            last=atoms[-1][0]
            hits=defaultdict(set)
            # Coincident slots prevent an injection.
            for i,j in combinations(range(n),2):
                if atoms[i][0]==atoms[j][0]:
                    hits[0,0].add((1<<i)|(1<<j))
            for k in range(1,min(n,6)+1):
                for idx in combinations(range(n),k):
                    t=atoms[idx[0]][0]
                    key=tuple((atoms[i][0]-t,atoms[i][1]) for i in idx)
                    for l,r in templates.get(key,()):
                        need=(max(0,l-t),max(0,r+atoms[idx[-1]][0]-last))
                        if last+sum(need)<cap:
                            hits[need].add(sum(1<<i for i in idx))
            if n>1 and not hits:continue
            # A connected one-vertex component may have no events.
            levels=sorted({0}|{l for l,r in hits})
            tails=sorted({0}|{r for l,r in hits})
            prev=[0]*len(tails)
            for l in levels:
                row=[]
                for j,r in enumerate(tails):
                    edges=set()
                    for (il,ir),events in hits.items():
                        if il<=l and ir<=r:edges.update(events)
                    val=total(n,tuple(sorted(edges)))
                    delta=val-prev[j]
                    if j:delta-=row[-1]-prev[j-1]
                    d=last+1+l+r
                    if d<=cap:out[d]+=mult*delta
                    row.append(val)
                prev=row
    return {d:c for d,c in out.items() if c}

def segment_table(h,cap,minimum=0,point_limit=None,only=None):
    # minimum is required surplus over the width, possibly negative.
    geo=Geometry(h,cap)
    counts=Counter()
    for cl,F,e in graphs(h,cap,max(0,minimum)):
        if only is not None and cl!=only:continue
        b=len(cl)
        upper=cap-b
        if point_limit is not None:upper=min(upper,point_limit-b-e)
        if upper<0:continue
        templates=geo.templates(cl,F)
        @lru_cache(None)
        def terms(mask,s):
            return kernels(h,cap,templates,tuple(cl[i] for i in bits(mask)),s)
        @lru_cache(None)
        def moment(mask,s,m):
            if not mask and not s:return 1
            result=0
            root=mask&-mask
            rest=mask^root
            t=rest
            while True:
                take=t|root
                for v in range(0 if root else 1,s+1):
                    ways=comb(s,v) if root else comb(s-1,v-1)
                    K=sum((m+1-d)*coef for d,coef in terms(take,v).items() if d<=m)
                    if K:
                        result+=ways*K*moment(mask^take,s-v,m)
                if not t:break
                t=(t-1)&rest
            return result
        for m in range(4,cap+1):
            for s in range(max(0,m+minimum-e-b),min(upper,m-b)+1):
                k=s+b+e
                val=moment((1<<b)-1,s,m)
                assert val>=0 and val%factorial(s)==0
                counts[m,k]+=val//factorial(s)
    return counts

def direct(h,m):
    # Literal presentations, with each rectangle represented by a bitset.
    R=[sum(1<<(x*h+y) for x,y in r) for r in rectangles(h,m)]
    return Counter(B.bit_count() for B in range(1<<(h*m))
                   if len({r&~B for r in R})==len(R))

def check():
    C=segment_table(4,4,minimum=-4)
    D=direct(4,4)
    assert all(C[4,k]==D[k] for k in range(17))
    print('4 x 4 all sizes',dict(sorted(D.items())))
    C=segment_table(4,5,minimum=3)
    assert C[5,8]==1810 and C[5,9]==0
    print('4 x 5',C[5,8],C[5,9])

if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('height',type=int,nargs='?')
    parser.add_argument('width',type=int,nargs='?')
    parser.add_argument('--surplus',type=int)
    parser.add_argument('--limit',type=int)
    args=parser.parse_args()
    if (args.height is None) != (args.width is None):
        parser.error("Specify both height and width, or omit both for the checks.")
    if args.height is None:check()
    else:
        h,m=args.height,args.width
        if min(h,m)<4:parser.error("Both dimensions must be at least four.")
        s=args.surplus if args.surplus is not None else (h-1 if args.limit is None else -m)
        for (w,k),n in sorted(segment_table(h,m,s,args.limit).items()):
            print(h,w,k,n)
