"""Finite arithmetic checks for the protected phase comparison."""

from math import gcd, isqrt, pi


def q(x):
    return x * (x - 1) // 2


def color(kind, x, y):
    if kind == "constant":
        return y % 2
    if kind == "alternating":
        return (x + y) % 2
    return (q(y) + q(x) + kind[0] * x + kind[1] * y + kind[2]) % 2


def compatible_legs(kind, x, y, u, v):
    hits = 0
    for k in range(4):
        for l in range(4):
            A = color(kind, x + k * u, y + k * v)
            B = color(kind, x - l * v, y + l * u)
            C = color(kind, x + k * u - l * v, y + k * v + l * u)
            assert (A + B + C) % 2 == 0
            hits += A == B == C == 0
    return hits


def check_leg_fractions(kinds):
    count = 0
    for kind in kinds:
        for x in range(4):
            for y in range(4):
                if color(kind, x, y):
                    continue
                for u in range(4):
                    for v in range(4):
                        if not (u % 2 or v % 2):
                            continue
                        odd = bool((u * v) % 2)
                        if kind == "constant":
                            expected = 4 if odd else 8
                        elif kind == "alternating":
                            expected = 16 if odd else 4
                        else:
                            expected = 8 if odd else 4
                        assert compatible_legs(kind, x, y, u, v) == expected
                        count += 1
    return count


def check_translation(kinds):
    count = 0
    for kind in kinds[2:]:
        for i in range(1, 9):
            for j in range(1, 9):
                if gcd(i, j) > 1:
                    continue
                for sign in (1, -1):
                    for g in range(1, 5):
                        n = 0
                        for x in range(4):
                            for y in range(4):
                                if color(kind, x, y) == 0:
                                    n += color(kind, x + g * i, y + sign * g * j) == 0
                        assert n == 4 if (g % 2) else n <= 8
                        count += 1
    return count


def check_gaussian(limit):
    rho = [0] * (limit + 1)
    for d in range(1, limit + 1, 2):
        rho[d] = sum((u * u + 1) % d == 0 for u in range(d))
    count = 0
    for g in range(1, limit + 1):
        positive_x = 0
        for x in range(1, g + 1):
            y2 = g * g - x * x
            if isqrt(y2) ** 2 == y2:
                positive_x += 2 if y2 else 1
        reps = 2 * positive_x + 2
        assert reps == 4 * sum(rho[d] for d in range(1, g + 1) if g % d == 0)
        count += 1
    return count


if __name__ == "__main__":
    kinds = ["constant", "alternating"] + [
        (a, b, c) for a in range(2) for b in range(2) for c in range(2)
    ]
    print("leg fractions", check_leg_fractions(kinds))
    print("side translations", check_translation(kinds))
    print("Gaussian square norms", check_gaussian(1024))
    quad = 144 / (5 * pi**4) + 4 / (3 * pi**2)
    pure = 45 / pi**4
    assert quad < pure
    print("quadratic upper deficit", quad)
    print("constant lower deficit", pure)
