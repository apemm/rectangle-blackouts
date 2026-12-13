"""Verify the 8-by-8 orbit and every extension by one point in the new border."""

from collections import defaultdict


def transform(mask, f):
    out = 0
    for i in range(64):
        if mask >> i & 1:
            x, y = f(*divmod(i, 8))
            out |= 1 << (8 * x + y)
    return out


def orbit():
    m = 0x031E704040C08188
    out = set()
    for _ in range(4):
        out.add(m)
        out.add(transform(m, lambda x, y: (x, 7 - y)))
        m = transform(m, lambda x, y: (y, 7 - x))
    assert sorted(f"{m:016X}" for m in out) == [
        "031E704040C08188", "073C20604140C082", "11810302020E78C0", "4103028206043CE0",
        "82C0404160203C07", "8881C04040701E03", "C0780E0202038111", "E03C040682020341",
    ]
    return sorted(out)


def rectangles(w, h):
    groups = defaultdict(list)
    rects = []
    for a in range(w * h):
        for b in range(a):
            x, y = divmod(a, h)
            u, v = divmod(b, h)
            key = (x + u, y + v, (x - u)**2 + (y - v)**2)
            seg = 1 << a | 1 << b
            rects.extend(seg | other for other in groups[key])
            groups[key].append(seg)
    return rects


def check(w, h):
    rects = rectangles(w, h)
    assert len(rects) == len(set(rects))

    def valid(bits):
        return len({r & ~bits for r in rects}) == len(rects)

    best = 0
    for m in orbit():
        start = sum(1 << (h * (i // 8) + i % 8) for i in range(64) if m >> i & 1)
        if not valid(start):
            print(w, h, f"{m:016X}", "invalid")
            continue
        possible = [i for i in range(w * h) if (i // h >= 8 or i % h >= 8)
                    and valid(start | (1 << i))]
        # Monotonicity rules out all other points. Check that these coexist.
        assert valid(start | sum(1 << i for i in possible))
        print(w, h, f"{m:016X}", [divmod(i, h) for i in possible])
        best = max(best, start.bit_count() + len(possible))
    assert best == w + h + 1


if __name__ == "__main__":
    check(8, 8)
    check(9, 8)
    check(9, 9)
