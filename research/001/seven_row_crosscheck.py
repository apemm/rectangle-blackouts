"""Second 7-row threshold check by explicit perpendicular sides.

Use python research/001/seven_row_crosscheck.py 20 --jobs 4
from the repository root. Requires python-sat.
"""
from argparse import ArgumentParser
from concurrent.futures import ProcessPoolExecutor
from itertools import combinations, product
from math import gcd
from pysat.solvers import Solver
from pysat.formula import IDPool
from pysat.card import CardEnc, EncType


def shapes(width):
    grid = {(x, y) for x in range(width) for y in range(7)}
    result = set()
    for x, y in sorted(grid):
        for u, v in sorted(grid):
            dx, dy = u - x, v - y
            if not dx or not dy:
                continue
            g = gcd(dx, dy)
            for sign in (-1, 1):
                a, b = sign * dy // g, -sign * dx // g
                p, q = x + a, y + b
                while (p, q) in grid and (p + dx, q + dy) in grid:
                    result.add(tuple(sorted(((x, y), (u, v), (p, q), (p + dx, q + dy)))))
                    p += a
                    q += b
    return sorted(result)


def model(width, short):
    rows = range(7)
    columns = range(width)
    long = tuple(i for i in rows if i not in short)
    pool = IDPool()
    cell = {(x, y): pool.id() for x in columns for y in rows}
    pairs = list(product(short, long))
    owner = {(x, i, j): pool.id() for x in columns for i, j in pairs}
    double = [pool.id() for _ in columns]
    clauses = []

    def at_most_one(variables):
        clauses.extend([-a, -b] for a, b in combinations(variables, 2))

    for x in columns:
        clauses.append([cell[x, y] for y in rows])
        for side in [short, long]:
            at_most_one([cell[x, y] for y in side])
            clauses.append([-double[x]] + [cell[x, y] for y in side])
        for i, j in pairs:
            a, b = cell[x, i], cell[x, j]
            e = owner[x, i, j]
            clauses.extend([[-a, -b, e], [-e, a], [-e, b], [-e, double[x]]])
        clauses.append([-double[x]] + [owner[x, i, j] for i, j in pairs])
        at_most_one([owner[x, i, j] for i, j in pairs])
    for i, j in pairs:
        possible = [owner[x, i, j] for x in columns]
        clauses.append(possible)
        at_most_one(possible)
    clauses.extend(CardEnc.equals(double, 12, vpool=pool, encoding=EncType.totalizer).clauses)

    # The column containing the first required pair may be reflected to
    # the left half, including the middle column for odd widths.
    i, j = pairs[0]
    clauses.append([owner[x, i, j] for x in range((width + 1) // 2)])

    by_segment = {}
    for square in shapes(width):
        for x, y in square:
            negative = [-cell[z] for z in square if z != (x, y)]
            clauses.append(negative + [-double[x]])
            clauses.append(negative + [-cell[x, y]])
            opposite = long if y in short else short
            for u in opposite:
                clauses.append(negative + [-cell[x, u]])
        for p, q in combinations(square, 2):
            complement = [-cell[z] for z in square if z not in (p, q)]
            i, a = p
            j, b = q
            if i == j:
                if (a in short) != (b in short):
                    clauses.append(complement)
            elif a == b:
                for y in rows:
                    clauses.append(complement + [-cell[i, y], -cell[j, y]])
            else:
                clauses.append(complement + [-cell[i, b], -cell[j, a]])
            previous = by_segment.setdefault((p, q), [])
            for old in previous:
                clauses.append(old + complement)
            previous.append(complement)
    return clauses, cell


def check(arguments):
    width, short, solver_name = arguments
    cnf, cells = model(width, short)
    label = ''.join(str(y + 1) for y in short)
    with Solver(name=solver_name, bootstrap_with=cnf) as solver:
        status = solver.solve()
        if status:
            solution = set(solver.get_model())
            board = [''.join(str(y + 1) for y in range(7) if cells[x, y] in solution)
                     for x in range(width)]
            return label, 'candidate', ','.join(board)
        assert status is False
        return label, 'UNSAT', len(cnf)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('width', type=int)
    parser.add_argument('--jobs', type=int, default=1)
    parser.add_argument('--solver', default='cadical195')
    args = parser.parse_args()
    assert args.width >= 12
    cases = [(args.width, part, args.solver) for part in combinations(range(7), 3)
             if part <= tuple(6 - x for x in reversed(part))]
    assert len(cases) == 19
    with ProcessPoolExecutor(args.jobs) as executor:
        for result in executor.map(check, cases):
            print(*result, flush=True)
            assert result[1] == 'UNSAT', 'The relaxation admits a candidate'


if __name__ == '__main__':
    main()
