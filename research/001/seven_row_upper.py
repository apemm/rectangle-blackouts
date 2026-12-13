"""Replay the 7-row upper bounds.

Run from the repository root with Python 3 and python-sat installed.
Examples:
    python research/001/seven_row_upper.py 17
    python research/001/seven_row_upper.py 18 --relax
    python research/001/seven_row_upper.py 21 --part 246 --control

The relaxed option removes the test for two tilted rectangles with a common
visible singleton and uses horizontal reflection. UNSAT for the relaxation
still proves the upper bound. SAT only gives a candidate.
"""
import argparse
from itertools import combinations
from collections import defaultdict
from pathlib import Path
import sys

from pysat.card import CardEnc, EncType
from pysat.formula import IDPool
from pysat.solvers import Solver

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from verify_narrow import axis_rectangles, collision, mask, rectangles


def indices(n):
    while n:
        bit = n & -n
        yield bit.bit_length() - 1
        n -= bit


def encode(width, part, relax):
    short = {int(y) - 1 for y in part}
    assert len(short) == 3 and short <= set(range(7))
    pairs = [(a, b) for a, b in combinations(range(7), 2)
             if (a in short) != (b in short)]
    pool = IDPool(start_from=7 * width + 1)
    columns = range(width)

    def cell(x, y):
        return 1 + y * width + x

    types = [str(y + 1) for y in range(7)]
    types.extend(str(a + 1) + str(b + 1) for a, b in pairs)
    letters = [{s: pool.id((x, s)) for s in types} for x in columns]
    double = [pool.id(('double', x)) for x in columns]
    clauses = []

    def exactly_one(literals):
        clauses.append(literals)
        clauses.extend([-a, -b] for a, b in combinations(literals, 2))

    # The 12 edge types of this partition occur once each. Cell variables
    # record the union of the rows specified by the selected type.
    for x in columns:
        exactly_one(list(letters[x].values()))
        for s, t in letters[x].items():
            for digit in s:
                clauses.append([-t, cell(x, int(digit) - 1)])
            clauses.append([-t, double[x] if len(s) == 2 else -double[x]])
        for y in range(7):
            clauses.append([-cell(x, y)] + [t for s, t in letters[x].items()
                                             if str(y + 1) in s])
        clauses.append([-double[x]] + [t for s, t in letters[x].items() if len(s) == 2])
        clauses.append([double[x]] + [t for s, t in letters[x].items() if len(s) == 1])
    for s in types[7:]:
        exactly_one([letters[x][s] for x in columns])
    clauses.extend(CardEnc.equals(double, bound=12, vpool=pool,
                                  encoding=EncType.totalizer).clauses)

    grid_rectangles = rectangles(7, width)
    tilted = set(grid_rectangles) - set(axis_rectangles(7, width))
    pairs_by_segment = defaultdict(list)
    triples_by_cell = defaultdict(list)
    for rectangle in tilted:
        points = list(indices(rectangle))
        for i in points:
            x, y = i % width, i // width
            triple = [-1 - j for j in points if j != i]
            # Three black corners require a singleton at the remaining
            # column in the same part as the missing row, distinct from it.
            clauses.append(triple + [-double[x]])
            clauses.append(triple + [-1 - i])
            allowed = [letters[x][str(r + 1)] for r in range(7)
                       if (r in short) == (y in short) and r != y]
            clauses.append(triple + allowed)
            triples_by_cell[i].append(triple)
        for i, j in combinations(points, 2):
            complement = [-1 - k for k in points if k != i and k != j]
            pairs_by_segment[i, j].append(complement)

    # For each common segment of two rectangles, prohibit simultaneous
    # black complements. The axis complement depends on the segment type.
    for (i, j), complements in pairs_by_segment.items():
        a, b = i % width, j % width
        y, z = i // width, j // width
        if a == b:
            if (y in short) != (z in short):
                clauses.extend(complements)
        elif y == z:
            for complement in complements:
                for r in range(7):
                    clauses.append(complement + [-cell(a, r), -cell(b, r)])
        else:
            for complement in complements:
                clauses.append(complement + [-cell(a, z), -cell(b, y)])
        for first, second in combinations(complements, 2):
            clauses.append(first + second)

    if relax:
        for i, left in enumerate(types):
            for right in types[:i]:
                clauses.append([-letters[0][left], -letters[-1][right]])
    else:
        # At most one black triple may claim a given fourth corner.
        # Each triple forces its own binary index in the same code bits.
        for claims in triples_by_cell.values():
            if len(claims) <= 1:
                continue
            code = [pool.id() for _ in range((len(claims) - 1).bit_length())]
            for i, triple in enumerate(claims):
                for j, bit in enumerate(code):
                    clauses.append(triple + [bit if i & (1 << j) else -bit])
    return clauses, letters, grid_rectangles


def partitions():
    for rows in combinations('1234567', 3):
        part = ''.join(rows)
        reflection = ''.join(str(8 - int(r)) for r in reversed(rows))
        if part <= reflection:
            yield part


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('width', type=int)
    parser.add_argument('--part', choices=[''.join(r) for r in combinations('1234567', 3)])
    parser.add_argument('--solver', default='cadical195')
    parser.add_argument('--relax', action='store_true')
    parser.add_argument('--control', action='store_true')
    args = parser.parse_args()
    if args.width < 12:
        parser.error('Need room for 12 doubles')
    if args.control and (args.width, args.part) != (21, '246'):
        parser.error('The positive control uses width 21 and part 246')
    tested = 0
    for part in [args.part] if args.part else partitions():
        cnf, letters, grid = encode(args.width, part, args.relax)
        assumptions = []
        if args.control:
            seq = '16,36,5,25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45,34,23'.split(',')
            assumptions = [letters[x][s] for x, s in enumerate(seq)]
        with Solver(name=args.solver, bootstrap_with=cnf) as solver:
            found = solver.solve(assumptions=assumptions)
            if found:
                model = set(solver.get_model())
                seq = [next(s for s, t in options.items() if t in model)
                       for options in letters]
                black = mask([(x, int(r) - 1) for x, s in enumerate(seq) for r in s],
                             args.width)
                valid = collision(grid, black) is None
                print(args.width, part, 'SAT', ','.join(seq), 'valid', valid, flush=True)
                if not args.relax:
                    assert valid and black.bit_count() == args.width + 12
                return
            assert found is False and not args.control
            print(args.width, part, 'UNSAT', len(cnf), flush=True)
            tested += 1
    assert tested == (1 if args.part else 19)
    print('Partitions excluded up to row reflection:', tested)


if __name__ == '__main__':
    main()
