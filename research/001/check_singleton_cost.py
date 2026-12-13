"""Two ways of counting the restricted targets in even_singleton_cost.md.
All four vertex columns must be distinct. No finite check establishes a limit.
Run from this folder or the root of the repository. Python 3.10 or newer.
"""
from math import isqrt, log, pi
from segment_width import rectangles


def tau_table(limit):
    t = [0] * (limit + 1)
    for d in range(1, limit + 1):
        for k in range(d, limit + 1, d):
            t[k] += 1
    return t


def counts(h, b, tau):
    # At a designated corner, prescribe signed vertical increments i,j.
    # The two signed horizontal increments have product -ij.
    # Omit |dx|=|dy|, then account for the two orders of the legs.
    n1 = n2 = 0
    for i in range(1, h):
        for j in range(1, h-i):
            n = i*j
            t = tau[n] - (isqrt(n)**2 == n)
            if not (i%2 or j%2):
                n1 += 4 * ((h - i - j + 1)//2) * t
            else:
                n2 += t * ((i+j<=h-b) + (i+j<b)
                           + (i<=h-b and j<b) + (j<=h-b and i<b))
    return n1, n2


def direct(h):
    # Equal diagonals generate every translated rectangle exactly once
    # after requiring leftmost column zero. Handle all choices of pivot.
    w = 2 + (h-1)**2//4
    even = {b:set() for b in range(2,h+1,2)}
    odd = set()
    for rect in rectangles(h,w):
        xs = {x for x,y in rect}
        if len(xs)!=4 or min(xs)!=0:
            continue
        for x,y in rect:
            others = frozenset((u-x,v+1) for u,v in rect if v%2==0 and u!=x)
            if y%2==0 and len(others)==3:
                assert others not in odd
                odd.add(others)
            if y%2 and len(others)==2:
                assert others not in even[y+1]
                even[y+1].add(others)
    return len(odd), {b:len(v) for b,v in even.items()}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled')
    tau = tau_table(1024**2)
    total = 0
    for h in range(4,16):
        n1, n2 = direct(h)
        for b,v in n2.items():
            assert counts(h,b,tau)==(n1,v), (h,b)
            total += 1
    print('Height and even-row comparisons', total)
    print('h  type I / log^2 h  type II(2) / log^2 h')
    for h in (16,32,64,128,256,512,1024):
        n1, n2 = counts(h,2,tau)
        a = (h+1)//2
        print(h, n1/(a**3*log(h)**2), n2/(a**2*log(h)**2))
    print('Predicted limits', 20/(3*pi**2), 7/pi**2)
