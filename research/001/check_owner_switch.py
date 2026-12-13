"""Verify the finite arithmetic for the return with 17 constant offsets."""

from itertools import product
from math import gcd

K = 43
A = 10**12
# (offset, index change mod 43, index change mod |offset|, sign).
DATA = (
    (-2, 0, 0, -1), (-1, 0, 0, 1), (2, 0, 0, 1), (6, 0, 0, -1),
    (-14, 0, 0, -1), (-10, 0, 0, -1), (-6, 26, 4, -1),
    (3, 31, 1, -1), (-5, 0, 0, -1), (-3, 20, 1, 1),
    (-78, 33, 6, -1), (-66, 0, 0, 1), (-62, 21, 14, 1),
    (-58, 14, 24, 1), (-54, 18, 8, 1), (-50, 23, 8, -1),
    (-46, 39, 38, -1),
)


def levels():
    assert len(set(row[0] for row in DATA)) == len(DATA)
    for j, (r, residue, rem, sign) in enumerate(DATA, 1):
        assert r not in (0, 1) and gcd(r, K) == 1
        lo = sign * 10**7 * j
        c = next(z for z in range(lo, lo + 10000)
                 if z % K == residue and z % abs(r) == rem)
        assert abs(c) < A // 100 and c * sign > 0
        yield r, c, sign


def witnesses():
    certificates = {}
    for r, c, sign in levels():
        for w in range(K):
            choices = {}
            for a in range(K):
                z = 2 * ((3 * a) % K)
                if (c - z) % r:
                    continue
                factor = (c - z) // r
                if factor * (w - z) % K == a:
                    choices[z % 4] = (a, z, factor)
            if len(choices) == 2:
                pair = list(choices.values())
                assert (pair[0][1] - pair[1][1]) % 4 == 2
                for a, z, f in pair:
                    assert f * r == c - z and f * (w - z) % K == a
                certificates.setdefault((w, sign), (r, c, pair))
    assert set(certificates) == set(product(range(K), (-1, 1)))
    return certificates


def transitions():
    total = 0
    for l in range(-42, 1):
        for t in range(K):
            v = 2 * l + 2 * ((3 * t - l) % K)
            u = 2 * (l - 1) + 2 * ((3 * t - l + 1) % K)
            assert v - u == (86 if (3 * t - l + 1) % K == 0 else 0)
            total += 1
    for n in range(1, K):
        assert sum(4 * n % d == 0 for d in range(-168, 169)
                   if d % K == (-12) % K) <= 1
    return total


def scaled():
    """Divisors, parity and compatibility of the prime classes at 43."""
    for g, prime, powers in [(26, 1, (0,)), (7, 16, (0, 1, 2))]:
        assert 2 * g * prime % K == 9
        for sign, n in product((-1, 1), range(1, K)):
            matches = [
                (i, e) for i in powers for e in range(sign, 169 * sign, sign)
                if (e + 4 * g * prime ** (2 - i)) % K == 0 and 4 * n % e == 0
            ]
            assert len(matches) <= 1
        for u, eps, half in product(range(1, K), (0, 1), range(K + 1)):
            assert 2 <= abs(2 * (u + K * (1 - 2 * eps) - half)) <= 170
    data = [(a, 26 * a % K, 7 * a % K) for a in range(1, K)]
    counts = [sum((c % 2, b % 2) == pair for _, c, b in data)
              for pair in product((0, 1), repeat=2)]
    assert counts == [11, 10, 10, 11]
    j, r = 0, 1
    for w, row, v, sign in product(range(K), range(4), range(4), (-1, 1)):
        j += 1
        r *= K
        q = (v + r) % 4 // 2
        (a0, c0, b0), (a1, c1, b1) = next(
            (i, k) for i, k in product(data, repeat=2) if i != k
            and (2 * i[1] - w) % K and (2 * k[1] - w) % K
            and i[1] % 2 == q and k[1] % 2 == (q + row) % 2
            and (i[2] - k[2]) % 2 == (1 + row) % 2)
        l0 = a0 * pow(w - 2 * c0, -1, K) % K
        l1 = a1 * pow(w - 2 * c1, -1, K) % K
        mod = K * r
        prime_class = ((2 * (c0 - c1) + r * (l0 - l1)) *
                       pow(2 * (b0 - b1), -1, mod)) % mod
        assert prime_class % K == 16
        if not prime_class % 2:
            prime_class += mod
        s0, s1 = 2 * (c0 - prime_class * b0), 2 * (c1 - prime_class * b1)
        assert (s0 + r * l0 - s1 - r * l1) % mod == 0
        assert (s0 - s1 - 2 * r) % 4 == 0
    return j


if __name__ == "__main__":
    print("Residue and sign certificates", len(witnesses()))
    print("Adjacent base transitions", transitions())
    print("Scaled prime classes", scaled())
    print("Offsets and height changes", [(r, c) for r, c, _ in levels()])
