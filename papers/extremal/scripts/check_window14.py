"""Check the window of width 15 on 14 rows in Section 4 of the extremal paper.

Points are (column, row), one-based. A window of width k for a partition (A, B) of the rows
1..h, with |A| = ceil(h/2), is a set P of 2k points of the h x k grid such that
  (i)   every column has 2 points of P, one in a row of A and one in a row of B,
  (ii)  the k row pairs of the columns are distinct,
  (iii) every tilted rectangle of the h x k grid has at most 2 corners in P.
The script checks (i) to (iii) for the 15 columns below by listing every tilted rectangle
of the 14 x 15 grid through its leftmost corner. It uses only the standard library.
Run: py check_window14.py
"""
import math

H = 14
PAIRS = [(1, 14), (1, 4), (2, 7), (3, 10), (13, 14), (2, 9), (5, 12), (1, 8), (4, 11),
         (7, 14), (2, 3), (6, 13), (9, 14), (12, 14), (1, 2)]
PART_A = {1, 3, 7, 9, 11, 12, 13}


def tilted_rectangles(h, k):
    """Yield the corner sets of the tilted rectangles of the h x k grid.

    The leftmost corner is (x, r), and the sides from it are (a, -b) and (c, d) with
    positive a, b, c, d and ac = bd.
    """
    for b in range(1, h):
        for d in range(1, h - b):
            n = b * d
            for a in range(1, n + 1):
                if n % a:
                    continue
                c = n // a
                if a + c > k - 1:
                    continue
                for x in range(1, k - a - c + 1):
                    for r in range(1 + b, h - d + 1):
                        yield {(x, r), (x + a, r - b), (x + c, r + d), (x + a + c, r - b + d)}


def main():
    k = len(PAIRS)
    assert len(PART_A) == math.ceil(H / 2)
    assert all((s in PART_A) != (t in PART_A) for s, t in PAIRS), "(i) fails"
    assert len(set(PAIRS)) == k, "(ii) fails"
    points = {(i + 1, row) for i, pair in enumerate(PAIRS) for row in pair}
    assert len(points) == 2 * k
    count = 0
    for corners in tilted_rectangles(H, k):
        count += 1
        assert len(corners & points) <= 2, ("(iii) fails", sorted(corners))
    print(f"window of width {k} on {H} rows: (i), (ii), (iii) hold, "
          f"{count} tilted rectangles checked")


if __name__ == "__main__":
    main()
