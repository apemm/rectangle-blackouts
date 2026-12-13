"""Exhaust the one-row criterion on the four by four square."""

from collections import defaultdict
from itertools import combinations


def rectangles(h, m):
    diagonals = defaultdict(list)
    for (x, y), (u, v) in combinations([(x, y) for x in range(m) for y in range(h)], 2):
        diagonals[x+u, y+v, (x-u)**2+(y-v)**2].append((1 << (x+y*m)) | (1 << (u+v*m)))
    return [a | b for group in diagonals.values() for a, b in combinations(group, 2)]


def edges(h, m, rects, old):
    row = (1 << m)-1
    assert h >= 3 and not old & row
    result = set()
    black = [(old >> (y*m)) & row for y in range(h)]
    for mask in black:
        for i, j in combinations([i for i in range(m) if mask >> i & 1], 2):
            result.add((1 << i) | (1 << j))
    groups = defaultdict(list)
    for r in rects:
        sig, last = r & ~(old | row), r & row
        for prev in groups[sig]:
            if (prev ^ last).bit_count() <= 2:
                result.add(prev ^ last)
        groups[sig].append(last)
        if last.bit_count() == sig.bit_count() == 1:
            y, x = divmod(sig.bit_length()-1, m)
            for u in range(m):
                triple = (1 << x) | last | (1 << u)
                if (black[y] >> u) & 1 and triple.bit_count() == 3:
                    result.add(triple)
    for d in range(1, (h+1)//2):
        for z in range(d, m-d):
            if (black[2*d] >> z) & 1:
                result.add((1 << (z-d)) | (1 << z) | (1 << (z+d)))
    return result


def main():
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    h = m = 4
    rects = rectangles(h, m)
    assert len(rects) == 44
    counts = [0]*(h*m+1)
    for old in range(0, 1 << (h*m), 1 << m):
        forbidden = edges(h, m, rects, old)
        for new in range(1 << m):
            mask = old | new
            valid = len({r & ~mask for r in rects}) == len(rects)
            assert valid == all(e & new != e for e in forbidden)
            counts[mask.bit_count()] += int(valid)
    for old, triple in [(1 << 9, 7), ((1 << 7) | (1 << 11) | (1 << 14), 11)]:
        assert {e for e in edges(h, m, rects, old) if e & triple == e} == {triple}
    print("All 65536 masks agree. Counts by size:", counts)


if __name__ == "__main__":
    main()
