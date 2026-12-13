"""Check periodic length sums by exact finite differences, independently of residues in the proof."""

from math import comb, factorial, gcd, lcm, prod


def add_factor(data, p, b, s, cutoff):
    out = [0] * len(data)
    for n in range(cutoff + (b - cutoff) % p, len(data), p):
        weight = n**s
        for j in range(len(data) - n):
            out[j + n] += weight * data[j]
    return out


def check(periods, residues, powers, cutoff):
    assert len(periods) == len(residues) == len(powers)
    degree = sum(powers) + len(powers) - 1
    step = lcm(*periods)
    g = gcd(*periods)
    # Each progression has polynomial weights after its first term.
    # Start beyond all initial shifts and test three successive differences.
    start = sum(cutoff + p for p in periods)
    data = [1] + [0] * (start + (degree + 3) * step)
    for p, b, s in zip(periods, residues, powers):
        data = add_factor(data, p, b, s, cutoff)
    for n in range(start, start + 3 * step):
        allowed = (n - sum(residues)) % g == 0
        diff = sum(
            (-1) ** (degree - i) * comb(degree, i) * data[n + i * step]
            for i in range(degree + 1)
        )
        expected = g * step**degree * prod(map(factorial, powers)) if allowed else 0
        assert diff * prod(periods) == expected, (periods, powers, n)
        if not allowed:
            assert data[n] == 0
    return 3 * step


def main():
    tests = samples = 0
    for pp in [(1,), (5,), (2, 4), (6, 9), (2, 2, 2), (4, 6, 8), (3, 4, 5), (2, 4, 6, 8)]:
        for cutoff in (1, 7, 11):
            for shift in range(4):
                bb = [(shift + 3 * i) % p for i, p in enumerate(pp)]
                for ss in ([0] * len(pp), [1] * len(pp), [2, 0, 3, 1][:len(pp)]):
                    samples += check(pp, bb, ss, cutoff)
                    tests += 1
    print(f"{tests} periodic convolutions, {samples} leading differences checked")


if __name__ == "__main__":
    main()
