"""Weights u(e) of Section 5 of the extremal paper, for even h with g = h.

Checks that the set of forms has 38 elements and prints, for each h given on the
command line (default 40 and 100), the smallest, median and largest weight of the
parity edges, and the ratio of the sum of u(e)^2 to the number of edges times the
largest weight squared. Usage: py weights_example.py [h ...]
"""
from fractions import Fraction as Fr
from itertools import product
from statistics import median, mean
import sys

def forms():
    # a form is (coef_r, coef_s, const_1, const_g): value = a r + b s + c*1 + d*g
    out = set()
    syms = ["r", "s", "1", "g"]
    def vec(terms):
        v = {"r": Fr(0), "s": Fr(0), "1": Fr(0), "g": Fr(0)}
        for sym, c in terms:
            v[sym] += c
        return v
    def ok(terms):
        cnt = {"r": 0, "s": 0}
        for sym, _ in terms:
            if sym in cnt: cnt[sym] += 1
        return cnt["r"] <= 1 and cnt["s"] <= 1 and (cnt["r"] + cnt["s"]) >= 1
    for u, v in product(syms, repeat=2):
        t = [(u, 1), (v, -1)]
        if ok(t):
            x = vec(t)
            if x["r"] or x["s"]:
                out.add(tuple(x[k] for k in syms))
    for a, b, c, d in product(syms, repeat=4):
        t = [(a, Fr(1, 2)), (b, Fr(1, 2)), (c, Fr(-1, 2)), (d, Fr(-1, 2))]
        if ok(t):
            x = vec(t)
            if x["r"] or x["s"]:
                out.add(tuple(x[k] for k in syms))
    return sorted(out)

def tau(n):
    n = abs(n); c = 0; i = 1
    while i * i <= n:
        if n % i == 0:
            c += 1 if i * i == n else 2
        i += 1
    return c

def pi(x, y):
    if x == 0 or y == 0 or x.denominator != 1 or y.denominator != 1:
        return 0
    return tau(int(x * y))


def report(h):
    g = h
    assert h % 2 == 0
    W = []
    for r in range(1, h + 1, 2):
        for s in range(2, h + 1, 2):
            vals = [a * r + b * s + c + d * g for (a, b, c, d) in F]
            assert all(abs(v) <= h - 1 for v in vals)
            W.append(1 + sum(pi(x, y) for x in vals for y in vals))
    top = max(W)
    ratio = sum(u * u for u in W) / (len(W) * top * top)
    print(f"h={h}: {len(W)} edges, weights {min(W)} to {top}, median {median(W)}, ratio {ratio:.2f}")

F = forms()
assert len(F) == 38, len(F)
print("number of forms", len(F))
for h in [int(a) for a in sys.argv[1:]] or [40, 100]:
    report(h)
