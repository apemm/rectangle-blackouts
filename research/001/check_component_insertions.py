"""Finite checks for the mixed equations and the retained-row obstruction.

Use only integer arithmetic. These checks do not certify any asymptotic estimate.
"""
from collections import defaultdict
from itertools import product
from math import gcd, isqrt


def directions():
    buckets = defaultdict(list)
    for x, y in product(range(-14, 15), repeat=2):
        if x:
            buckets[x*x+y*y].append((x, y))
    tested = vertical = large = 0
    for norm, bucket in buckets.items():
        for (r, s), (q, t) in product(bucket, repeat=2):
            if r*t == s*q:
                continue
            g = gcd(r, s)
            m = gcd(r+q, s+t)
            u, v = (r+q)//m, (s+t)//m
            n = (s-t)//u if u else (q-r)//v
            assert (r-q, s-t) == (-n*v, n*u)
            den1 = norm // gcd(norm, r*q+s*t, r*t-q*s)
            den2 = norm // gcd(norm, r*q-s*t, r*t+q*s)
            assert norm % (den1*den2) == 0
            for k in range(-8, 9):
                if not k:
                    continue
                hx, hy = -k*s//g, k*r//g
                if (hx+r-q) % 2 or (hy+s-t) % 2:
                    continue
                a, b = (hx+r-q)//2, (hy+s-t)//2
                if (a, b) == (0, 0):
                    continue
                assert r*(2*a+q-r) + s*(2*b+t-s) == 0
                # Divide 4g(a+ib) by i(u+iv), checking the exact quotient.
                d = u*u+v*v
                re, im = 4*g*(b*u-a*v), -4*g*(a*u+b*v)
                assert re == d*(k*m+2*g*n) and im == d*k*n != 0
                if a == 0 and r != q:
                    assert s and r*(q-r) % s == 0
                    assert r == -s*(t-s+2*b)//(q-r)
                    vertical += 1
                large += min(den1, den2) > 1
                tested += 1
    assert vertical and large
    return tested, vertical, large


def color(y):
    return (y*(y-1)//2) % 2


def sawtooth(h):
    a = h//4+1
    def row(x):
        j = (x-a) % h
        return a+min(j, h-1-j)

    # Test the two residues in each row and every other-colored target.
    candidates = 0
    for i in range(h):
        assert abs(row(i)-row(i-1)) <= 1
        assert color(i) == color(row(i))
    for y in range(a, a+h//2):
        for x in range(h):
            if color(x) == color(y):
                continue
            p = next(i for i in range(x-h//2, x+h//2+1)
                     if row(i) == y and (i-x) % 4 == 2)
            j = abs(x-p)//2
            assert 1 <= y-j and y+j <= h
            assert color(y-j) != color(y+j)
            assert (x-p)**2 == (2*j)**2
            candidates += 1
    return candidates


def check_determinants():
    # E is the sum of the degrees of the N cheapest monomials in two variables.
    k, d = 1024, 64
    N = k*d*(d+1)//2
    D = (isqrt(1+8*N)-1)//2
    E = (D-1)*D*(D+1)//3 + D*(N-D*(D+1)//2)
    assert N == 2129920 and 65*E > 1000*d*N
    assert 10*k+2*k-1 < 50000
    return N, E


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    print("Mixed configurations, vertical initial pairs, both denominators above one",
          *directions())
    print("Blocked row and column choices",
          sum(sawtooth(h) for h in range(8, 257, 8)))
    print("Determinant size and valuation", *check_determinants())
