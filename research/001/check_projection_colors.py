"""Finite checks of horizontal coverage, the two signed graphs and the local color tests."""

from collections import defaultdict
from math import isqrt


def bit(y):
    return y * (y - 1) // 2 % 2


def check(p, odd):
    assert p % 4 == 1 and all(p % j for j in range(2, isqrt(p) + 1))
    h, a = 101 * p + 1, 50 * p + 1
    b = a + 11 * p
    color = [bit(y) for y in range(h + 1)]
    for y in range(1, h + 1, p):
        color[y] = ((y - a) // p) % 2
    diff = sum(color) - h // 2
    for y in range(h // 10 + 1, h // 8 + 1):
        if diff and (y - 1) % p and color[y] == int(diff > 0):
            diff += 1 - 2 * color[y]
            color[y] ^= 1
    assert not diff and sum(color) == h // 2 and color[a] != color[b]
    assert (color[1], color[h]) == (0, 1)
    motif = [(0, 0), (2, 2), (6, -6), (8, -4)]
    points = {j + dx: y + p * z for j, z in motif for dx, y in ((0, a), (20, b))}
    if odd:
        points[1] = a + p
    assert len(set(points.values())) == len(points)

    for x in range(4 * p):
        j, y = (0, a) if x % p else (20, b)
        v = min((j + t * p for t in range(-4, 9) if (j + t * p - x) % 4 == 2),
                key=lambda v: abs(v - x))
        gap = abs(x - v) // 2
        assert gap < p and gap % 2 and color[y - gap] != color[y + gap]

    # Check every source residue and every possible target row. We use all
    # gaps at most 28 and horizontal translations of at least 16 periods.
    # These are finite cutoffs, not numerical evaluations of the tiny powers.
    checks = 0
    fixed_holes = []
    lifted = []
    signs = defaultdict(set)
    for j, u in points.items():
        count = survive = 0
        for y in range(1, h + 1):
            if bit(y) != color[y]:
                continue
            fixed_ok = True
            lifted_ok = True
            for l, z in points.items():
                r, s = l - j, z - u
                if not r or not (1 <= y + s <= h):
                    continue
                dx, rem = divmod((u - y) * s, r)
                if rem or dx % p or abs(dx) < 16 * p:
                    continue
                checks += 1
                assert r * dx + s * (y - u) == 0
                delta = (bit(u) + bit(z) + r * dx) % 2
                assert delta == bit(y) ^ bit(y + s)
                if bit(y + s) == color[y + s]:
                    signs[j, l, delta].add(y)
                fixed_ok &= color[y + s] == color[z]
                lifted_ok &= color[y + s] == bit(z)
            if j in (0, 20) and color[y] == color[u] and fixed_ok:
                count += 1
            if (y - u) % 4 == 0 and lifted_ok:
                survive += 1
        if j in (0, 20):
            fixed_holes.append(count)
        lifted.append(survive)
    assert max(fixed_holes) <= 32 + 2 * 204
    assert min(lifted) >= h // 4 - len(points) * 204
    if odd:
        assert min(len(signs[0, 1, d]) for d in (0, 1)) > h // 3
    else:
        assert all(d == bit(points[j]) ^ bit(points[l]) for j, l, d in signs)
    print(f"p={p}, sites={len(points)}, horizontal={4*p}, projections={checks}, "
          f"fixed holes={fixed_holes}, minimum retained in lifted class={min(lifted)}")


if __name__ == "__main__":
    for prime in (401, 601, 1009):
        for extra in (False, True):
            check(prime, extra)
