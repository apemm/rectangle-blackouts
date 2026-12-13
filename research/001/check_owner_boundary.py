"""Check the period-43 sequence followed by zero in owner_boundary_return.md."""

from collections import defaultdict
from math import isqrt

K = 43
OLD = range(19, 62)
INV3 = pow(3, -1, K)


def divisors(n):
    assert n > 0
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            yield d
            if d * d != n:
                yield n // d


def tilted():
    # Normalized point (t,2i) for t<0, with i=3t modulo K. The new
    # low neighbor is at t+k and the other old neighbor at t+l.
    heights = defaultdict(list)
    completed = {}
    for i in OLD:
        for j in OLD:
            if j <= i:
                continue
            product = 4 * i * (j - i)
            for l in divisors(product):
                k = product // l
                if l >= k or (3 * l - j + i) % K:
                    continue
                heights[i, j].append((k, l))
                u0 = l + (INV3 * i + k) % K
                for u in range(u0, k, K):
                    t = u - k - l
                    if not (t + l < 0 <= t + k and (3 * t - i) % K == 0):
                        raise AssertionError(("bad interval", t, k, l))
                    w = (u, 2 * (j - i))
                    if w in completed:
                        raise AssertionError(("two completions", w, completed[w], (t, k, l)))
                    completed[w] = (t, k, l)
    return {key: sorted(v) for key, v in heights.items() if len(v) > 1}, len(completed)


def mixed():
    # The left endpoints have half-indices a,c and the right ones b,d.
    # Each pair is read from left to right. The proof removes horizontal
    # sides and diameters wholly in the zero tail.
    candidates = []
    for a in OLD:
        for c in OLD:
            for b, d in [(0, d) for d in OLD] + [(b, 0) for b in OLD] + [(0, 0)]:
                y, z = b - a, d - c
                jh = c + d - a - b
                if not y or not jh or c + d + 1 < abs(y):
                    continue
                product = -2 * y * jh
                for k in divisors(abs(product)):
                    ll = k * k + 4 * (y * y - z * z)
                    if ll <= 0:
                        continue
                    l = isqrt(ll)
                    if l * l != ll:
                        continue
                    j = product // k
                    u = j + (k - l) // 2
                    if (a + 3 * u - c) % K:
                        continue
                    if b and (a + 3 * k - b) % K:
                        continue
                    if d and (c + 3 * l - d) % K:
                        continue
                    # The zero tail begins at relative column r=-t.
                    last_old = max([0, u] + ([k] if b else []) + ([u + l] if d else []))
                    first_zero = min(([] if b else [k]) + ([] if d else [u + l]))
                    if last_old >= first_zero:
                        continue
                    data = (a, b, c, d, k, l, u, last_old, first_zero)
                    candidates.append(data)
                    r = last_old + 1 + (-INV3 * a - last_old - 1) % K
                    if r <= first_zero:
                        raise AssertionError(("mixed comparison", data, r))
    return sorted(candidates)


if __name__ == "__main__":
    repetitions, completions = tilted()
    print("Old pairs with multiple factorizations")
    for k, v in repetitions.items():
        print(k, v)
    print("Distinct completed points", completions)
    print("Mixed candidates before the absolute time congruence")
    for data in mixed():
        print(*data)
    print("No collisions and no mixed comparisons")
