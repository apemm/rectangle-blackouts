"""Count valid blackouts of every size by extending a sorted list of points.

Run python research/001/square_polynomial.py [n]. The default checks n <= 5.
The same implementation applies to nonsquare grids. The search is exponential.
"""
from collections import defaultdict
from itertools import combinations
from math import comb
import sys


def rectangles(h, m):
    chords = defaultdict(list)
    for a, b in combinations(range(h*m), 2):
        x, y = divmod(a, h)
        u, v = divmod(b, h)
        key = x+u, y+v, (x-u)**2+(y-v)**2
        for c, d in chords[key]:
            yield (a, b, c, d)
        chords[key].append((a, b))


def literal(h, m):
    """Reference implementation. Compare every presentation on every subset."""
    rects = [sum(1 << v for v in e) for e in rectangles(h, m)]
    out = [0]*(h*m+1)
    for mask in range(1 << (h*m)):
        if len({r & ~mask for r in rects}) == len(rects):
            out[mask.bit_count()] += 1
    while not out[-1]:
        out.pop()
    return out


def tables(h, m):
    """Map triples to forbidden next points and to their fourth corner."""
    block = defaultdict(int)
    claim = {}
    incident = defaultdict(list)

    def forbid(four):
        for p in four:
            t = tuple(sorted(v for v in four if v != p))
            block[t] |= 1 << p

    for corners in rectangles(h, m):
        # Hidden rectangles are forbidden in these dimensions.
        forbid(corners)
        for p in corners:
            t = tuple(sorted(v for v in corners if v != p))
            assert t not in claim
            claim[t] = 1 << p
        for pair in combinations(sorted(corners), 2):
            private = tuple(v for v in corners if v not in pair)
            for earlier in incident[pair]:
                assert not set(private).intersection(earlier)
                forbid(private+earlier)
            incident[pair].append(private)
    return dict(block), claim


def polynomial(h, m):
    if min(h, m) < 1:
        raise ValueError("Positive dimensions required")
    if min(h, m) < 4:
        return literal(h, m)
    block, claim = tables(h, m)
    counts = [0]*(h*m+1)
    # Each stack entry contains (sorted points, candidate bits, claimed bits).
    stack = [((), (1 << (h*m))-1, 0)]
    while stack:
        chosen, candidates, claimed = stack.pop()
        counts[len(chosen)] += 1
        pairs = tuple(combinations(chosen, 2))
        while candidates:
            bit = candidates & -candidates
            candidates -= bit
            p = bit.bit_length()-1
            free = candidates
            used = claimed
            for a, b in pairs:
                triple = a, b, p
                w = claim.get(triple, 0)
                if used & w:
                    break
                used |= w
                free &= ~block.get(triple, 0)
            else:
                stack.append((chosen+(p,), free & ~used, used))
    while not counts[-1]:
        counts.pop()
    return counts


def check():
    for n, optimum in enumerate([(1, 1), (4, 1), (5, 53), (7, 316), (10, 8)], 1):
        a = polynomial(n, n)
        assert (len(a)-1, a[-1]) == optimum
        assert a[:4] == [comb(n*n, k) for k in range(min(n*n+1, 4))]
        if n == 4:
            assert a == literal(n, n)
        print(n, a)
    assert polynomial(4, 5) == polynomial(5, 4) == [
        1, 20, 190, 1140, 4673, 12874, 21394, 16420, 1810]


if __name__ == "__main__":
    if len(sys.argv) == 1:
        check()
    else:
        n = int(sys.argv[1])
        a = polynomial(n, n)
        print("Coefficients", a)
        print("Maximum size", len(a)-1, "number attaining it", a[-1])
