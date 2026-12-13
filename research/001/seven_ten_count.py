"""Audit all 7 by 10 optima and their extensions by one row.

Pipe the output of the nine crop-only runs to this program, or pass a log path.
Masks have stride eight. Every eighth bit is zero on a crop.
"""

from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import re
import sys


def rectangles():
    out = set()
    cells = list(range(80))
    for p in cells:
        x, y = divmod(p, 8)
        for a, b in combinations(cells, 2):
            if p in (a, b):
                continue
            i, j = divmod(a, 8)
            u, v = divmod(b, 8)
            if (i-x)*(u-x)+(j-y)*(v-y):
                continue
            X, Y = i+u-x, j+v-y
            if 0 <= X < 10 and 0 <= Y < 8:
                out.add(sum(1 << t for t in (p, a, b, X*8+Y)))
    return sorted(out)


def reverse_columns(mask):
    return int.from_bytes(mask.to_bytes(10, "little"), "big")


LAST = sum(1 << (8*x+7) for x in range(10))
FIRST = LAST >> 7
ROW = [1 << (8*x+7) for x in range(10)]


def extensions(mask, corners):
    """Group all rectangles by visible cells outside the last row."""
    groups = {}
    forbidden = set()
    for rect in corners:
        key = rect & ~(mask | LAST)
        extra = rect & LAST
        if key in groups:
            prior = groups[key]
            for prev in prior:
                diff = extra ^ prev
                if not diff:
                    return None
                if diff.bit_count() <= 2:
                    forbidden.add(diff)
            prior.append(extra)
        else:
            groups[key] = [extra]
    singles = [x for x in ROW if x not in forbidden]
    assert all(a in forbidden or b in forbidden or (a | b) in forbidden
               for a, b in combinations(singles, 2))
    return singles


def main(lines):
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    corners = rectangles()
    crop = [r for r in corners if not r & LAST]
    assert len(corners) == 1944
    profiles = {(1, t, 0) for t in (0, 1)} | {
        (0, t, z) for z in (0, 1) for t in range(4-z)}
    seen = set()
    all_masks = set()
    extended = set()
    stats = Counter()
    for line in lines:
        fields = re.fullmatch(
            r"complete q=(\d) t=(\d) b=(\d) visits=(\d+) seconds=\S+ solutions=(\d+) masks=([A-F0-9,]*)",
            line.strip())
        if not fields:
            raise ValueError(f"Unexpected record {line[:55]}")
        q, t, z, visits, count = map(int, fields.groups()[:5])
        key = q, t, z
        assert key in profiles and key not in seen
        seen.add(key)
        raw = {int(s, 16) for s in fields[6].split(",") if s}
        assert len(raw) == count
        masks = raw | {reverse_columns(b) for b in raw}
        assert masks.isdisjoint(all_masks)
        all_masks.update(masks)
        valid_empty = valid_one = 0
        for b in masks:
            assert b.bit_length() <= 80 and not b & LAST and b.bit_count() == 18
            cols = b.to_bytes(10, "little")
            assert cols[0] and cols[-1]
            degrees = Counter(c.bit_count() for c in cols)
            assert max(degrees) <= 4 and (degrees[4], degrees[3], degrees[0]) == key
            assert len({r & ~b for r in crop}) == len(crop)
            choices = extensions(b, corners)
            if choices is None:
                continue
            valid_empty += 1
            valid_one += len(choices)
            stats[len(choices)] += 1
            for x in choices:
                mask = b | x
                assert len({r & ~mask for r in corners}) == len(corners)
                extended.add(mask)
        print(q, t, z, visits, count, len(masks), valid_empty, valid_one)
    assert seen == profiles
    print("Rectangles", len(crop), len(corners))
    print("Optima", len(all_masks))
    digest = sha256(b"".join(m.to_bytes(10, "big") for m in sorted(all_masks))).hexdigest()
    print("SHA256", digest)
    assert len(all_masks) == 8630
    assert digest == "dedfd3c84d9eb14bd93f9a41e426a21749c6301b5502fcc9ce61942b2c573df3"
    print("Singleton choices per valid empty extension", sorted(stats.items()))
    both = sum((m & FIRST).bit_count() == 1 for m in extended)
    assert stats == {0: 3192, 1: 880, 2: 72, 3: 2}
    assert (len(extended), both) == (1030, 32)
    print("Bottom singleton", len(extended), "both", both, "either", 2*len(extended)-both)


if __name__ == "__main__":
    main(Path(sys.argv[1]).read_text(encoding="utf-8-sig").splitlines()
         if len(sys.argv) > 1 else sys.stdin)
