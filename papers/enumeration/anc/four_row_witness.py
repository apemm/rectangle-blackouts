"""Test of the words S_m of Corollary "4 rows" against the definition of validity.

S_m is the blackout of the 4 x m grid with the column word
{3,4} {1,3} {1}^(m-4) {1,2} {2,4}. Points are (column, row) with rows 1 to 4. A blackout is
valid if distinct lattice rectangles, tilted or not, have distinct sets of white corners.
The script lists every lattice rectangle of the grid and tests S_m for 6 <= m <= 11.
Usage:  py four_row_witness.py
"""


def rectangles(h, m):
    pts = [(x, y) for x in range(1, m + 1) for y in range(1, h + 1)]
    grid = set(pts)
    out = set()
    for a in pts:
        for b in pts:
            if b <= a:
                continue
            dx, dy = b[0] - a[0], b[1] - a[1]
            for c in pts:
                ex, ey = c[0] - a[0], c[1] - a[1]
                if (ex, ey) == (0, 0) or dx * ex + dy * ey != 0:
                    continue
                d = (b[0] + ex, b[1] + ey)
                if d in grid:
                    out.add(frozenset([a, b, c, d]))
    return out


def valid(black, h, m):
    seen = set()
    for r in rectangles(h, m):
        white = r - black
        if white in seen:
            return False
        seen.add(white)
    return True


def word(m):
    letters = [{3, 4}, {1, 3}] + [{1}] * (m - 4) + [{1, 2}, {2, 4}]
    return {(x, y) for x, col in enumerate(letters, start=1) for y in col}


if __name__ == '__main__':
    for m in range(6, 12):
        S = word(m)
        assert len(S) == m + 4
        ok = valid(S, 4, m)
        print(f'm = {m}: {len(S)} points, valid = {ok}')
        assert ok
    print('PASS')
