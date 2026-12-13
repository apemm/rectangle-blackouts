"""Rational lower sums for the second-moment term in square_density.md."""

from fractions import Fraction as F


def d(q):
    return (1-q)**2 + q*q


def variance_bound(q, t):
    b = 1-2*q
    u = 1/(1+2*t+2*t*t)
    return (1+b*(1+b)*(1-u))/12


def certificate():
    scale = 10**12
    # q=t^2. Drop the nonnegative contribution for .49 < q <= .5.
    boxes = []
    for j in range(700):
        t, T = F(j, 1000), F(j+1, 1000)
        r, R = t*t, T*T
        boxes.append((d(R), d(r), variance_bound(R, t), variance_bound(r, T),
                      scale*F(256, 15)*(R-r)))
    sums = []
    for k in range(250):
        x, X = F(k, 1000), F(k+1, 1000)
        lower = 0
        for a, b, v, V, weight in boxes:
            gap = max(0, x*a-V, v-X*b)
            lower += int(weight*gap**3)
        sums.append((lower, k))
    low, k = min(sums)
    assert 15000*low > scale
    print(f"Smallest numerator {low} / {scale} in x interval {k} / 1000 to {k+1} / 1000")
    return F(low, scale)


def log_lower(x):
    assert x > 1
    z = (x-1)/(x+1)
    return 2*sum(z**(2*i+1)/(2*i+1) for i in range(24))


def atan_sum(x, terms):
    return sum((-1)**i*x**(2*i+1)/(2*i+1) for i in range(terms))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    bonus = certificate()
    assert bonus > F(1, 15000)
    s = F(1414213562373, 10**12)
    S = s+F(1, 10**12)
    assert s*s < 2 < S*S
    old = (log_lower(2+s)+1-S)/3
    pi = 16*atan_sum(F(1, 5), 9)-4*atan_sum(F(1, 239), 4)
    assert 0 < pi < F(355, 113)
    assert pi*pi < 2*(old+F(1, 15000))*F("2.62987")**3
    assert 15*pi*pi < 2*(53*log_lower(F(2))-29)*F("2.122918")**3
    print("Verified upper bounds 2.62987 and 2.122918 (the latter for a uniform limit).")
