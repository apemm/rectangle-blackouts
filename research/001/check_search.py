"""Read live local logs. Verify witnesses from perpendicular sides and audit chunk coverage.

Run from any directory. No solvers are started or interrupted.
"""
from collections import defaultdict
import csv
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
RUN = HERE / "runs"


def verify(h, m, value, size):
    """Use perpendicular vectors, independently of the diagonal-based walk."""
    assert 0 <= value < (1 << (h*m)) and value.bit_count() == size
    corners = set()
    for p in range(h*m):
        x, y = divmod(p, h)
        for a, b in combinations(range(h*m), 2):
            if p in (a, b):
                continue
            i, j = divmod(a, h)
            u, v = divmod(b, h)
            if (i-x)*(u-x)+(j-y)*(v-y):
                continue
            X, Y = i+u-x, j+v-y
            if 0 <= X < m and 0 <= Y < h:
                corners.add((1 << p) | (1 << a) | (1 << b) | (1 << (X*h+Y)))
    assert len(corners) == len({r & ~value for r in corners})
    return len(corners)


def lines(name):
    p = RUN / (name+".log")
    if p.is_file():
        for line in p.read_text("utf-8").splitlines(keepends=True):
            if line.endswith("\n"):
                yield line.rstrip()


def witnesses():
    doc = (HERE / "square_witnesses.md").read_text("utf-8")
    items = re.findall(r"^\| (\d+) x (\d+) \| (\d+) \| ([0-9A-F]+) \|$", doc, re.M)
    assert len(items) == 14
    for h, m, k, mask in items:
        verify(int(h), int(m), int(mask, 16), int(k))
    print(len(items), "saved witnesses verified")


def best():
    scores = {}
    for line in lines("best"):
        entry = re.search(r" (\d+)x(\d+) size=(\d+) mask=([0-9A-F]+) .* end$", line)
        if entry:
            h, m, k = map(int, entry.groups()[:3])
            value = int(entry[4], 16)
            assert k > scores.get((h, m), (0, 0))[0]
            verify(h, m, value, k)
            scores[h, m] = k, value
    for (h, m), (k, value) in sorted(scores.items()):
        print(f"{h}x{m} >= {k}   {value:X}")


def reverse(x):
    return int(f"{x:09b}"[::-1], 2)


def coverage():
    digest = sha256((HERE / "nine_twenty.cs").read_bytes()).hexdigest().upper()
    expected = {(a, b) for a, b in combinations(range(512), 2)
                if a.bit_count() >= 2 and a <= reverse(a)}
    completed = set()
    visits = 0
    answers = set()
    chunks = defaultdict(int)
    for worker in range(2):
        for line in lines("exact"+str(worker)):
            match = re.search(
                rf" done {digest} (\d+)/(\d+)/(\d+) solutions=(\d+) visits=(\d+) boards=([0-9A-F,]*) end$",
                line)
            if not match:
                continue
            a, lo, hi, nsol, calls = map(int, match.groups()[:5])
            assert a < lo < hi <= 512
            for b in range(lo, hi):
                assert (a, b) in expected and (a, b) not in completed
                completed.add((a, b))
            chunks[worker] += 1
            visits += calls
            masks = [int(s,16) for s in match[6].split(",") if s]
            assert len(masks) == nsol
            for mask in masks:
                assert mask & 511 == a and lo <= mask >> 72 < hi
                verify(9, 9, mask, 20)
                answers.add(mask)
    assert len(expected) == 87965
    print("9x9 size 20   chunks", sum(chunks.values()), "mask pairs",
          len(completed), "/", len(expected), "visits", visits)
    if answers:
        print("Validated size 20", *(f"{s:X}" for s in sorted(answers)))
    elif completed == expected:
        print("Every chunk negative. The 19-point lower bound is sharp.")
    else:
        print("Local replay incomplete. See nine_complete.md for the full run.")


def check_table(filename, height, chunk_size, totals):
    """Reconstruct the boundary counts before comparing with any local runs."""
    with (HERE / filename).open(encoding="utf-8", newline="") as fp:
        table = csv.reader(fp, delimiter="\t")
        assert next(table) == ["a", "chunks", "pairs", "passing_pairs", "visits", "solutions"]
        rows = [tuple(map(int, row)) for row in table]

    def reflected(mask):
        return int(f"{mask:0{height}b}"[::-1], 2)

    limit = 1 << height
    eligible = [a for a in range(limit-1) if a.bit_count() >= 3 and a <= reflected(a)]
    assert [row[0] for row in rows] == eligible
    for a, chunks, pairs, passed, visits, solutions in rows:
        assert pairs == limit-1-a and chunks == (pairs+chunk_size-1)//chunk_size
        assert passed == sum(b.bit_count() >= 3 and reflected(b) >= a for b in range(a+1, limit))
        assert visits >= 0 and solutions == 0
    assert [len(rows)] + [sum(field) for field in list(zip(*rows))[1:]] == totals
    return {row[0]: row[4] for row in rows}


def strips():
    """Unsigned left masks minimal under the two axis reflections."""
    archives = {
        "9x10-22-3-0": check_table("nine_ten_22.tsv", 9, 4,
                                   [245, 19756, 78727, 55917, 15286751971, 0]),
        "8x11-22-3-2": check_table("eight_eleven.tsv", 8, 8,
                                   [114, 2274, 17799, 12251, 7205412597, 0]),
    }
    assert verify(8, 11, 0xA0890202028202061C7041, 21) == 2370
    digest = sha256((HERE / "boundary_search.cs").read_bytes()).hexdigest().upper()
    for h, m, target, c, r in [(8,10,20,2,3), (9,10,21,2,0), (9,10,22,3,0),
                               (8,11,22,3,2), (9,11,24,3,0)]:
        name = f"{h}x{m}-{target}-{c}-{r}"
        expected = {(a, b) for a, b in combinations(range(1 << h), 2)
                    if a.bit_count() >= c and a <= int(f"{a:0{h}b}"[::-1], 2)}
        done = set()
        answers = set()
        calls = 0
        per_mask = defaultdict(int)
        for worker in range(2):
            for line in lines("exact"+str(worker)):
                match = re.search(
                    rf" covered {name} {digest} (\d+)/(\d+)/(\d+) solutions=(\d+) visits=(\d+) boards=([A-F0-9,]*) end$", line)
                if not match:
                    continue
                a, lo, hi, count, visited = map(int, match.groups()[:5])
                assert a < lo < hi <= 1 << h
                for b in range(lo, hi):
                    assert (a, b) in expected and (a, b) not in done
                    done.add((a, b))
                calls += visited
                per_mask[a] += visited
                masks = [int(s,16) for s in match[6].split(",") if s]
                assert len(masks) == count
                for mask in masks:
                    assert mask & ((1 << h)-1) == a and lo <= mask >> ((m-1)*h) < hi
                    assert mask not in answers
                    verify(h, m, mask, target)
                    answers.add(mask)
        print(f"{h}x{m} size {target}   mask pairs {len(done)} / {len(expected)} visits {calls}")
        if name in archives and done == expected:
            assert not answers and dict(per_mask) == archives[name]
            print(f"All {len(per_mask)} left-mask visit counts match the archived run.")
        if answers:
            print("Validated witnesses", len(answers), "example", f"{min(answers):X}")
        elif done == expected and r > 2:
            print(f"Negative with both end rows of size at least {r}. See eight_ten_pairs.md for the separate two-point case.")
        elif done == expected:
            print(f"Every chunk negative. Maximum at most {target-1}.")
        else:
            print("Incomplete. No upper bound from this run.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    witnesses()
    best()
    coverage()

    strips()
