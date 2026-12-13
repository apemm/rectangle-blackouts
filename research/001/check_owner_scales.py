"""Finite checks for the owner projection proofs, with no solver dependencies.

The growing scales, full words and entropy estimates are proved in the notes.
This checks identities and local choices only.
"""

from itertools import combinations, product
from math import comb, gcd


def bit(x):
    return x * (x - 1) // 2 % 2


def anchors():
    k = 101
    z = [406, 110, 78, 56, 64, 180, 114]
    pairs = [(a, b) for b in range(7) for a in range(b)]
    norms = [((a - b) ** 2 + (z[a] - z[b]) ** 2) % k for a, b in pairs]
    assert norms == [
        50, 23, 15, 97, 92, 81, 22, 4, 99, 65, 96, 68, 10, 28,
        24, 56, 41, 100, 40, 80, 14,
    ]
    assert len(set(norms)) == len(set(abs(z[a] - z[b]) for a, b in pairs)) == 21
    for a, b in pairs:
        for c in set(range(7)) - {a, b}:
            assert ((a - c) * (b - c) + (z[a] - z[c]) * (z[b] - z[c])) % k
    intercepts = [
        (a * z[b] - b * z[a]) * pow(a - b, -1, k) % k
        for a, b in pairs if a
    ]
    assert intercepts == [41, 36, 21, 58, 92, 32, 42, 10, 72, 4, 89, 60, 99, 65, 5]
    assert len(set(intercepts)) == 15 and set(intercepts).isdisjoint(x % k for x in z[1:])
    choices = 0
    for p0 in range(1, k):
        p = p0 + k * ((1 - p0) % 4)
        heights = [1 + p * value for value in z]
        for w in range(k):
            ratios = {
                i: i * pow(p * (w - z[i]), -1, k) % k
                for i in range(1, 7) if (w - z[i]) % k
            }
            ids = [
                i for i, val in ratios.items()
                if sum(x == val for x in ratios.values()) == 1
            ]
            assert len(ids) >= 4
            for row, v in product(range(4), repeat=2):
                # The large power of K in the offset is 1 modulo four.
                for r in (1, 3):
                    one = next((i for i in ids if bit(heights[i]) == bit(v + r)), None)
                    two = next((i for i in ids if i != one and
                                bit(heights[i]) == (bit(v + r) + row) % 2), None)
                    if one is not None and two is not None:
                        break
                else:
                    raise AssertionError((p, w, row, v))
                for sigma, index in enumerate((one, two)):
                    alpha = ratios[index]
                    alpha += k * ((2 * sigma - alpha) % 4)
                    assert 0 < alpha < 4 * k
                    assert (p * alpha * (w - z[index]) - index) % k == 0
                    s = p * r * alpha
                    i = v + p * alpha * (row - heights[index])
                    assert bit(heights[index] + s) == bit(i + r)
                    assert bit(row + s) == bit(row) ^ sigma
                choices += 1
    return choices


def unedited():
    count = 0
    # Check both the mark and the tilted projections at every residue.
    for v, y, e, p in product(range(4), range(4), (1, 3), (1, 5, 9, 13)):
        if bit(v + e):
            continue
        g = 1 - y % 2
        for r in (e, e + 4):
            for aa, ab in product((-8, -4, 4, 8), (-6, -2, 2, 6)):
                shifted = []
                for sigma, a in enumerate((aa, ab)):
                    i = v + p * a * (y - g)
                    s = p * a * r
                    assert r * (v - i) + s * (y - g) == 0
                    assert (i - v) % 4 == 2 * sigma
                    assert bit(g + s) == bit(i + r)
                    shifted.append(bit(y + s))
                assert shifted[0] != shifted[1]
                count += 1
    assert all((k * k + j * j) % 16 == 8
               for k, j in product((2, 6, 10, 14), repeat=2))
    return count


def second_point():
    count = 0
    for a, b in product(range(3, 128, 8), range(1, 128, 8)):
        delta = b - a
        assert delta % 8 == 6
        for x in range(1, 16, 2):
            assert ((3 * a + b) // 2 * x * x + a * a * (delta // 2)) % 8 == 4
            count += 1
    # Factorization for two whole slots, including both crossed diagonals.
    for u, v in combinations(range(4, 81, 4), 2):
        d, z = abs(u * u - v * v) // 2, u - v
        assert d * d + z * z == d * d + (z + 2 * (v - u)) ** 2
        assert 4 * d + z * 2 * (u + v) == 0
        d, z = (u + v) ** 2 // 2, -2 * v
        assert (d + 2) ** 2 == (d - 2) ** 2 + (z - 2 * u) ** 2
    # Check truncated alternating sums against the true empty-set indicator.
    for n, r in product(range(40), range(0, 28, 2)):
        upper = sum((-1) ** i * comb(n, i) for i in range(r + 1))
        assert 0 <= upper - (n == 0) <= comb(n, r + 1)
    return count


def transfer():
    count = 0
    for p, q in product(range(-4, 5), range(1, 14)):
        if p == 0 or gcd(p, q) != 1:
            continue
        for g, mul, j, step in product((-3, 1, 2), (1, 5), range(-6, 7), range(-6, 7)):
            m = mul * q
            r, s = p * g, q * g
            a = m * p // q
            i, u = 120, 201
            v, y = i + q * j, u - p * j
            v1, y1 = v + m * step, y - a * step
            assert r * (v - i) + s * (y - u) == r * (v1 - i) + s * (y1 - u) == 0
            if step % 4 == 0:
                assert bit(y1 + s) == bit(y + s)
            count += 1
    return count


def full_word():
    """Make all special offsets from the seven-class construction."""
    z = 224
    last = 10**8 * 100**z
    base = 2800 * last
    assert base % 28 == 0
    count = 0
    for p0 in range(1, 7):
        # Only p mod 28 is needed for these checks.
        p = p0 + 7 * ((p0 - 1) % 4)
        assert p % 4 == 1 and p % 7 == p0
        values = [base + 2 * a for a in range(7)]
        previous = 12
        for j, (w, rho, v, sign) in enumerate(
            product(range(7), range(4), range(4), (1, -1)), 1
        ):
            r, scale = 4 * j + 1, 10**8 * 100**j
            levels = {}
            shifts = []
            for sigma in (0, 1):
                a = next(a for a in range(7) if a not in levels and (w - 2 * a) % 7
                         and bit(1 + p * values[a]) == (bit(v + r) + sigma * rho) % 2)
                lo = base + sign * (a + 1) * scale - scale // 100
                alpha = (lo - values[a] + r - 1) // r
                residue = a * pow(p * (w - 2 * a), -1, 7)
                alpha += next(t for t in range(28) if (alpha + t - residue) % 7 == 0
                              and (alpha + t) % 4 == 2 * sigma)
                levels[a] = values[a] + r * alpha
                assert sign * alpha > 0 and abs(alpha) <= 8 * last
                assert alpha * p * (w - 2 * a) % 7 == a
                i = v + p * alpha * (rho - 1 - p * values[a])
                assert bit(1 + p * levels[a]) == bit(i + r)
                shifts.append(bit(rho + p * r * alpha))
            assert sum(shifts) == 1
            a, b = list(levels)
            slope = (levels[b] - levels[a]) * pow(b - a, -1, 7) % 7
            assert (1 + slope * slope) % 7
            for t in range(7):
                mid = base + sign * (t + 1) * scale
                res = (levels[a] + slope * (t - a)) % 7
                levels.setdefault(t, mid + (8 * res - mid) % 14)
                assert levels[t] % 2 == 0 and levels[t] % 7 == res
                assert abs(levels[t] - mid) <= scale // 100
                assert 0 < levels[t] < 2 * base
            diffs = [abs(x - y) for x, y in combinations(levels.values(), 2)]
            assert min(diffs) > 2 * previous
            previous = max(diffs)
            count += 1
        assert j == z
    return count


if __name__ == "__main__":
    print("Anchor choices", anchors())
    print("Unedited residue choices", unedited())
    print("Second-point congruences", second_point())
    print("Target transfers", transfer())
    print("Full-word offsets", full_word())
