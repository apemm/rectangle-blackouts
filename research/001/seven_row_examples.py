"""Check the 7-row witnesses independently by diagonals and perpendicular legs."""
from collections import defaultdict
from itertools import combinations
from math import gcd

# The words at widths 18 through 20 are crops of S_21 from the supplement.
WITNESSES = {
    9: '2456,1,1,34,13,1,15,17,67',
    10: '7,2456,1,1,34,13,1,15,17,67',
    11: '146,26,17,1,2,7,37,7,7,345,23',
    12: '123,34,45,56,6,6,7,7,167,6,25,47',
    13: '123,34,45,56,6,6,7,7,167,6,25,47,1',
    14: '123,34,45,56,6,6,6,7,7,167,6,25,47,1',
    15: '567,25,4,24,1,1,1,7,1,17,12,2,23,37,47',
    16: '14,47,7,16,27,7,67,12,7,7,7,6,5,56,235,2',
    17: '27,47,14,7,34,3,23,2,12,1,1,2,2,45,25,56,67',
    18: '25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45,34,23',
    19: '16,36,5,25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45',
    20: '16,36,5,25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45,34',
}


def by_diagonals(grid):
    segments = defaultdict(list)
    for p, q in combinations(grid, 2):
        x, y = p
        a, b = q
        segments[x + a, y + b, (x - a) ** 2 + (y - b) ** 2].append((p, q))
    return {frozenset(e + f) for group in segments.values()
            for e, f in combinations(group, 2)}


def by_legs(grid):
    shapes = set()
    for x, y in grid:
        for u, v in grid:
            if (x, y) == (u, v):
                continue
            dx, dy = u - x, v - y
            divisor = gcd(dx, dy)
            for sign in [-1, 1]:
                a, b = -sign * dy // divisor, sign * dx // divisor
                i, j = x + a, y + b
                while (i, j) in grid and (i + dx, j + dy) in grid:
                    shapes.add(frozenset([(x, y), (u, v), (i, j), (i + dx, j + dy)]))
                    i += a
                    j += b
    return shapes


def check(width, word):
    columns = word.split(',')
    assert len(columns) == width
    grid = {(x, y) for x in range(width) for y in range(1, 8)}
    black = {(x, int(y)) for x, s in enumerate(columns) for y in s}
    assert black <= grid and len(black) == sum(map(len, columns))
    rectangles = by_diagonals(grid)
    assert by_legs(grid) == rectangles
    assert len({shape - black for shape in rectangles}) == len(rectangles)
    print(width, len(black), len(rectangles))


if __name__ == '__main__':
    for width, word in WITNESSES.items():
        check(width, word)
