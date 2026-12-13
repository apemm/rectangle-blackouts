"""Exact prescription mass for the quadratic phase. Python 3.10+.

Run with no argument to also compare with finite-frame diagonal enumeration.
With a height, use the infinite strip and generate rectangles at a common
vertex by factoring the vertical product. The number of pairs grows quickly.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import isqrt
from argparse import ArgumentParser


def color(j):
    return (j // 2) % 2


def divisors(n):
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            yield d
            if d*d != n:
                yield n//d


def at_corner(h, y):
    # The positive-slope leg comes first. The horizontal product is -v*w.
    p = (0, y)
    for v in range(1-y, h+1-y):
        if not v:
            continue
        for w in range(1-y, h+1-y):
            if not w or not 1 <= y+v+w <= h:
                continue
            for d in divisors(abs(v*w)):
                x = d if v > 0 else -d
                z = -v*w//x
                yield frozenset((p, (x, y+v), (z, y+w), (x+z, y+v+w)))


def strip(h):
    patterns = set()

    def emit(cells):
        if len(cells) not in (4, 6) or len({x for x,y in cells}) != len(cells):
            return
        lo = min(x for x,y in cells)
        key = tuple(sorted((x-lo, y) for x,y in cells))
        if any(all(color(i+x)==color(y) for x,y in key) for i in range(4)):
            patterns.add(key)

    for y in range(1, h+1):
        p = (0, y)
        rects = list(at_corner(h,y))
        assert len(set(rects)) == len(rects)
        for r in rects:
            if min(r) == p:
                emit(r)
                # A horizontal common pair has horizontal private side.
                # An oblique common pair is the diagonal of its axis box.
                for (x,b),(u,c) in combinations(r,2):
                    rem = r - {(x,b),(u,c)}
                    if x == u:
                        continue  # remote vertical owner excluded by the phase
                    if b == c:
                        for v in range(1,h+1):
                            if v != b:
                                emit(rem | {(x,v),(u,v)})
                    else:
                        emit(rem | {(x,c),(u,b)})
        # Both frames are allowed to extend on either side of the shared point.
        # Periodic phase identity permits a preliminary filter on their triples.
        for i in range(4):
            if color(i) != color(y):
                continue
            eligible = [r for r in rects if all(color(i+x)==color(b) for x,b in r)]
            for r,s in combinations(eligible,2):
                emit(r ^ s)
        # For two common vertices their colors need not be the prescribed ones.
        by_second = {}
        for r in rects:
            for point in r - {p}:
                bucket = by_second.setdefault(point, [])
                for s in bucket:
                    emit(r ^ s)
                bucket.append(r)
    return patterns


def finite(h):
    from segment_width import supports
    width = 1+2*(1+(h-1)**2//4)
    ans = set()
    for pts,left,right in supports(h,width)[None]:
        if any(mask.bit_count()!=1 for x,mask in pts):
            continue
        p = tuple((x,mask.bit_length()) for x,mask in pts)
        if any(all(color(i+x)==color(y) for x,y in p) for i in range(4)):
            assert len(p) in (4,6)
            ans.add(p)
    return ans


def terms(h, patterns):
    sizes = Counter(color(y) for y in range(1,h+1))
    totals = Counter()
    for p in patterns:
        for i in range(4):
            denom = 4
            for x,y in p:
                if color(i+x) != color(y):
                    break
                denom *= sizes[color(y)]
            else:
                totals[len(p),denom] += 1
    return tuple(sum((Fraction(v,d) for (k,d),v in totals.items() if k==j),
                     Fraction(0)) for j in (4,6))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled')
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('height', type=int, nargs='?')
    h0 = parser.parse_args().height
    if h0 is not None and h0 < 4:
        parser.error('Use a height of at least four')
    print('height  templates  four-letter mass  six-letter mass  total')
    for h in ((h0,) if h0 is not None else range(4,9)):
        p = strip(h)
        if h0 is None:
            q = finite(h)
            assert p==q, (h, len(p-q), len(q-p), next(iter(p^q)))
        m4, m6 = terms(h,p)
        print(h, len(p), m4, m6, m4+m6, flush=True)
