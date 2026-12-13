"""Check finite insertion neighborhoods and cut detectors without search.
Raises on a hidden rectangle, a mixed pair, a tilted triple or a vertical rival.
"""
from collections import defaultdict
from itertools import combinations
from math import isqrt


def level(h, a, b):
    if h%2:
        return h
    if b==h:
        n=h-1-a
        return h-3 if n>0 and isqrt(n)**2==n else h-1
    return h-3 if isqrt(h-b)**2==h-b else h-1


def check_pins(h, K, a, b):
    g=level(h,a,b)
    points=[(x,1) for x in range(-K,0)]+[(0,a),(0,b)]+[(x,g) for x in range(1,K+1)]
    # A tilted triple is a black diameter with an extra black point on its circle.
    lengths=defaultdict(list)
    for (x,y),(z,w) in combinations(points,2):
        d=(z-x)**2+(w-y)**2
        if (y-w)%2 and z>x and (x+z)%2==0:
            s=isqrt(d)
            assert s*s!=d or y+w-s<2 or y+w+s>2*h,('rival',h,a,b,g)
        mx,my=x+z,y+w
        for X,Y in points:
            if (2*X-mx)**2+(2*Y-my)**2!=d:continue
            if X in (x,z) or Y in (y,w):continue
            assert not 1<=my-Y<=h,('tilt',h,a,b,g,(x,y),(z,w),(X,Y))
        lengths[d].append((x,y,z,w))
    for bucket in lengths.values():
        for x,y,z,w in bucket:
            dx,dy=z-x,w-y
            for i,j,k,l in bucket:
                if (dx,dy)==(k-i,l-j):continue
                tx,ty=i+k-x-z,j+l-y-w
                if tx%2 or ty%2 or dx*tx+dy*ty:continue
                if not (1<=y+ty//2<=h and 1<=w+ty//2<=h):continue
                raise AssertionError(('mixed',h,a,b,g,(x,y,z,w),(i,j,k,l)))


def detectors(h):
    odd=list(range(1,h+1,2))
    graph={i:set() for i in odd}
    count=0
    for r,s in combinations(odd,2):
        if (s-r)%4==0:
            u=v=(s+r)//2
            d=s-r
        elif s-r==10:
            u,v,d=r+2,r+8,8
        else:continue
        assert u%2==v%2==1 and u+v==r+s
        assert d*d+(v-u)**2==(s-r)**2 and d%2==0
        graph[r].add(s)
        graph[s].add(r)
        count+=1
    reached={1}
    stack=[1]
    while stack:
        new=graph[stack.pop()]-reached
        reached.update(new)
        stack.extend(new)
    assert len(reached)==len(odd)
    return count


if __name__=='__main__':
    if not __debug__:raise SystemExit("Run with assertions enabled")
    n=0
    for K,h in [(2,49),(2,50),(3,99),(3,100),(4,161),(4,162)]:
        for a in range(1,h+1,2):
            for b in range(2,h+1,2):
                check_pins(h,K,a,b)
                n+=1
    print('Pinned neighborhoods',n)
    print('Odd-row detectors',sum(detectors(h) for h in range(11,201)))
