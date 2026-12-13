"""Finite checks of the growth construction. The large-height proof is separate."""

from collections import Counter

# Each prime divisor of p has a unit of order divisible by 2**32.
# Two such factors already have product greater than p.
p = 2**64 - 2**32 + 1
assert pow(7, (p - 1) // 2, p) == p - 1
assert (p - 1) % 2**32 == 0 and (1 + 2**32) ** 2 > p
N = 101
h = N*p + 1
M = 100*N*N + 2
assert p % 4 == 1 and M % 4 == 2
Y = (1 + 50*p, 1 + 51*p)
# Reduced scales for testing the integer identities without requiring
# the asymptotic exponents to give nonempty groups at this prime.
H = h // 1024
T0 = h // 2**34
end = h // 100000
last_active = H // 20000
min_t = (T0 + 3) // 4
assert min_t > 10*N*N
assert 4*H//(400*min_t) + 2 < p
assert 2*last_active < end < p//2


def Q(n):
    return (n * (n - 1) // 2) % 2


def active(t):
    a = t % p
    return min_t <= a <= last_active and a % M == 0


def row(x):
    t, r = divmod(x, p)
    assert 10*N*N < t < p - 10*N*N  # samples stay inside the first period
    j, which = divmod(r, 4)
    if which < 2:
        a = t % p
        if active(t) and 1000*a*j <= H:
            return Y[which]
        # In this period the canonical modifications are at default sites.
        if active(t) and t == a and 6*H <= 5000*a*j <= 12*H:
            return h if which else 1
        for neighbor in range(t//M - 1, t//M + 2):
            t2 = neighbor * M
            if (abs(t - t2) <= 10*N*N and active(t2)
                    and 1000*t2*j <= H):
                return h if which == 0 else 1
    return h if Q(x) else 1


def sample(a, b):
    assert a <= b, (a, b)
    return sorted({a, b, (a+b)//2})


def multiples(a, b, gap, residue=0):
    return [residue + gap*n for n in
            sample((a - residue + gap - 1)//gap, (b-residue)//gap)]


def check():
    counts = Counter()
    case_targets = [
        ("phase", multiples(T0 + 1, end, 2)),
        ("old", multiples(T0 + 1, last_active, M)),
        ("final", multiples((end+1)//2, end, 2)),
    ]
    for mode, targets in case_targets:
        for T in targets:
            if mode == "old":
                assert active(T)
                U = max(T0, (T+31)//32)
                K = sample((6*H + 5000*T-1)//(5000*T), 7*H//(5000*T))
            else:
                U = max(T0, (T+1023)//1024)
                K = sample(1, H//(1000*U))
            for j in sample(0, H//(1000*T)):
                for side in (0, 1):
                    v = T*p + 4*j + side
                    residue = T % 4 if mode == "old" else 2*(1-side)
                    for t in multiples((U+3)//4, U//3, 2*M,
                                       M if residue else 0):
                        assert active(t) and t % 4 == residue
                        i = t*p + 4*j + side
                        for k in K:
                            other = t*p + 4*(j+k) + 1-side
                            assert (row(i), row(other)) == (Y[side], Y[1-side])
                            r = other - i
                            s = row(other) - row(i)
                            shift, rem = divmod(-r*(v-i), s)
                            assert rem == 0
                            y = row(i) + shift
                            assert 1 <= y <= h and 1 <= y+s <= h
                            if mode == "phase":
                                target, partner = Q(v), Q(v+r)
                            else:
                                target, partner = Q(row(v)), Q(row(v+r))
                                if mode == "old":
                                    assert row(v) == Y[side]
                                    assert row(v+r) in (1, h)
                                else:
                                    assert (target, partner) == (Q(v), Q(v+r))
                            assert (Q(y), Q(y+s)) == (target, 1-partner)
                            counts[mode, side] += 1
    assert len(counts) == 6 and min(counts.values()) > 0
    print(sum(counts.values()), "projected rows checked", dict(counts))


if __name__ == "__main__":
    check()
