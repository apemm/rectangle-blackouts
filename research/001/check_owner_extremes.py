"""Replay the odd-height splices and the first-erasure tables.

This checks the finite binary rules, the divisor conditions at index 1 and
the normalized source arithmetic. The proofs of the geometric reductions
and the arbitrary-height results are in the accompanying notes.
"""

from itertools import product
from math import isqrt


def factors(k):
    return [(r, k*k//r) for r in range(1, k) if k*k % r == 0]


def mixed_failure(seq, r, s):
    for a, b, c, d in zip(seq, seq[r:], seq[s:], seq[r+s:]):
        if None not in (a, b, c, d) and a == d and b != c:
            return True
    return False


def turns(data, origin, k):
    # All signed pairs with positive product 2k-1.
    n = 2*k-1
    for d in range(1, isqrt(n)+1):
        if n % d == 0:
            for sign in (-1, 1):
                assert data[origin+sign*d] == data[origin+sign*(n//d)]


def check_bands(limit=40):
    count = 0
    for k in range(2, limit+1):
        B = k*k
        q = B//4
        for bits in product(range(2), repeat=4):
            # Translate the changed residue to 0.
            fixed = bits[1] == bits[3]
            if not fixed and k % 2 == 0:
                continue

            def band(size):
                return [bits[x % 4] if x < 0 or x % 4 else
                        None if x < 4*size else 1-bits[0]
                        for x in range(-B-4, 4*size+B+5)]

            n = q if fixed else 0
            seq = band(n)
            for r, s in factors(k):
                assert not mixed_failure(seq, r, s)
            for i in range(n):
                turns(seq, B+4+4*i, k)
            if fixed:
                assert mixed_failure(band(n-1), 1, B)
            count += 1
    return count


def binary(text):
    return [int(c) for c in text]


def bridge(k, charge, gain):
    """Return two length-B tail periods and their complement flags."""
    B = k*k
    if k == 2:
        assert gain == 2
        w = [0, charge//2, 0]
        return [0]+w, w+[1], 0, 0
    if k == 3 and gain == 2:
        if charge == 6:
            w = binary("01010101")
            return [0]+w, w+[0], 1, 1
        w = [0]+[int(charge >= 2)]*2+[0, 0]+[int(charge == 4)]*2+[0]
        return [0]+w, w+[1], 0, 0
    if k == 3:
        text, j = [("00011111", 1), ("00010001", 5),
                   ("01010001", 5)][charge//2]
        u = binary(text)
    else:
        m = 2*k-1
        edges = B-2*m
        for alt in range(3):
            mid = charge+(gain == 4)-alt*(m-1)
            if 0 <= mid <= edges:
                break
        else:
            raise AssertionError((k, charge, gain))
        left = [i % 2 if alt else 0 for i in range(m)]
        right = [(gain == 4) ^ (i % 2 if alt == 2 else 0) for i in range(m)]
        u = left + [min(i, mid) % 2 for i in range(1, edges)] + right
        if gain == 2:
            return [0]+u, u+[1], 0, 0
        j = next(i for i in range(m, B-1) if u[i-1] == u[i])
    assert u[j-1] == u[j]
    v = u[:j]+[1-c for c in u[j:]]
    return [0]+u, v+[1], 1, 0


def tail_charge(period, flip):
    transitions = sum(a != b for a, b in zip(period, period[1:]))
    transitions += period[-1] != (period[0] ^ flip)
    return transitions-flip


def check_splices(limit=43):
    counts = {2: 0, 4: 0}
    for k in range(2, limit+1):
        if any(k % i == 0 for i in range(2, isqrt(k)+1)):
            continue
        B = k*k
        for gain in (2, 4):
            if k == 2 and gain == 4:
                continue
            for C in range(0, B+1-gain, 2):
                left, right, lflip, rflip = bridge(k, C, gain)
                assert len(left) == len(right) == B
                assert tail_charge(left, lflip) == C
                assert tail_charge(right, rflip) == C+gain
                seq = [c ^ lflip for c in left]+left+[None]+right+[c ^ rflip for c in right]
                assert not mixed_failure(seq, 1, B)
                turns(seq, 2*B, k)
                counts[gain] += 1
    return counts


def check_erasure():
    levels = [13, 13, 4, 4]
    ones = {9, 17, 30}
    for gap in range(2, 40, 2):
        for t, y in enumerate(levels):
            z = levels[(t+gap) % 4]
            norm = gap*gap+(z-y)**2
            length = isqrt(norm)
            if length*length == norm and (y+z-length) % 2 == 0:
                a, b = (y+z-length)//2, (y+z+length)//2
                if 0 <= a and b <= 39:
                    assert (a in ones) == (b in ones)
    for T, (low, high) in enumerate([((18, 2), (39, 6)), ((18, 2), (117, 2)),
                                     ((12, 3), (117, 2)), ((36, 1), (39, 6))]):
        for E, (d, r) in [(0, low), (39, high)]:
            assert d > r > 0
            a, b = levels[(T-d) % 4], levels[(T-d+r) % 4]
            assert d*r + (E-a)*(b-a) == 0
            assert E+b-a in ones


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check_erasure()
    print("All eight first-erasure witnesses and vertical tests pass")
    print("Band profiles up to translation", check_bands())
    print("Prime splices by gain", check_splices())
