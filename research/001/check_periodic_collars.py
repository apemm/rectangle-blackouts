from collections import defaultdict
from itertools import combinations
nboards=nrect=0
for h in range(3,10):
    L=2*(1+(h-1)**2//4)
    Q=lambda z: (z*(z-1)//2)%2
    cases=[([1],lambda y:y%2),([2],lambda y:y%2),([1,2],lambda y:y%2)]
    for e in (0,1):
        c=lambda y,e=e:(Q(y)+e*y)%2
        a=1 if c(1)!=c(2) else 2
        cases.append(([a,a,a+1,a+1],c))
    t=4*((L+3)//4)
    words=[]
    for i,(P,c) in enumerate(cases):
        A=(P*((t+4)//len(P)))[:t+2]
        words.append(([1]*L+A+[1]*L,c))
    m=len(words[0][0])
    diagonals=defaultdict(list)
    for (x,y),(X,Y) in combinations(((x,y) for x in range(m) for y in range(1,h+1)),2):
        diagonals[(x+X,y+Y,(x-X)**2+(y-Y)**2)].append(((x,y),(X,Y)))
    visible=[set() for _ in words]
    for bucket in diagonals.values():
        for first,second in combinations(bucket,2):
            rectangle=first+second
            nrect+=1
            for i,(y,c) in enumerate(words):
                white=frozenset((u,v) for u,v in rectangle if y[u]!=v)
                assert white and white not in visible[i],(h,i,rectangle,white)
                if len(white)<=2:
                    visible[i].add(white)
                if len(white)==1:
                    (u,v),=white
                    assert c(y[u])==c(v),(h,i,white)
                elif len(white)==2:
                    (u,v),(w,z)=white
                    if u==w:
                        assert c(v)==c(z),(h,i,white)
    nboards+=len(words)
print(nboards,nrect,nrect*len(cases))
