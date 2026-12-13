"""Exhaust the 7 x 9 cases at size 18. Requires Python 3 and python-sat.

Run python research/001/seven_by_nine.py from the repository root.
"""
from itertools import combinations
from pathlib import Path
from collections import defaultdict
import sys

from pysat.solvers import Solver
from pysat.card import CardEnc, EncType
from pysat.formula import IDPool

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from verify_narrow import rectangles, axis_rectangles


ROWS = range(7)
COLS = range(9)
PAIRS = tuple(combinations(ROWS, 2))
TRIPLES = tuple(combinations(ROWS, 3))


def cell(x, r):
    return 1 + 9 * r + x


def base_formula():
    pool = IDPool(start_from=64)
    cnf = []
    owner = {}
    for i, j in PAIRS:
        edge = pool.id()
        owner[i, j] = owner[j, i] = edge
        holders = []
        for x in COLS:
            both = pool.id()
            holders.append(both)
            cnf.extend([[-cell(x, i), -cell(x, j), both],
                        [-both, cell(x, i)], [-both, cell(x, j)], [-both, edge]])
        cnf.append([-edge] + holders)
        cnf.extend([-a, -b] for a, b in combinations(holders, 2))
    for i, j, k in TRIPLES:
        # If all three pairs have owners, their owners must agree.
        missing = [-owner[i, j], -owner[i, k], -owner[j, k]]
        for x in COLS:
            cnf.append(missing + [-cell(x, i), -cell(x, j), cell(x, k)])
    for x in COLS:
        for selected in combinations(ROWS, 4):
            cnf.append([-cell(x, r) for r in selected])

    # Compare each tilted complement against every relevant axis complement
    # and against all competing tilted complements at that segment or point.
    by_segment = defaultdict(list)
    by_corner = defaultdict(list)
    tilted = set(rectangles(7, 9)) - set(axis_rectangles(7, 9))
    for rect in tilted:
        points = [i for i in range(63) if (rect >> i) & 1]
        for i in points:
            x, y = i % 9, i // 9
            neg = [-1 - j for j in points if j != i]
            cnf.append(neg + [-1 - i])
            for r in ROWS:
                if r != y:
                    cnf.append(neg + [-cell(x, r), -owner[y, r]])
            by_corner[i].append(neg)
        for i, j in combinations(points, 2):
            by_segment[i, j].append([-1 - k for k in points if k not in (i, j)])
    for (i, j), complements in by_segment.items():
        a, b = i % 9, j % 9
        y, z = i // 9, j // 9
        for neg in complements:
            if a == b:
                cnf.append(neg + [-owner[y, z]])
            elif y == z:
                for r in ROWS:
                    cnf.append(neg + [-cell(a, r), -cell(b, r)])
            else:
                cnf.append(neg + [-cell(a, z), -cell(b, y)])
        for f, g in combinations(complements, 2):
            cnf.append(f + g)
    for claims in by_corner.values():
        bits = [pool.id() for _ in range((len(claims) - 1).bit_length())]
        for index, neg in enumerate(claims):
            for k, bit in enumerate(bits):
                cnf.append(neg + [bit if (index >> k) & 1 else -bit])
    for order in [list(range(1, 64)), [cell(x, y) for x in COLS for y in ROWS]]:
        cnf.extend(CardEnc.atleast(order, 18, vpool=pool, encoding=EncType.totalizer).clauses)
    return cnf, owner


def check_column_sizes(triples):
    cnf, _ = base_formula()
    pool = IDPool(start_from=max(abs(v) for clause in cnf for v in clause) + 1)
    columns, single, triple = [], [], []
    for x in COLS:
        types = {s: pool.id() for k in (1, 2, 3) for s in combinations(ROWS, k)}
        columns.append(types)
        cnf.append(list(types.values()))
        for s, t in types.items():
            for r in ROWS:
                cnf.append([-t, cell(x, r) if r in s else -cell(x, r)])
        for r in ROWS:
            cnf.append([-cell(x, r)] + [t for s, t in types.items() if r in s])
        for k in (1, 2, 3):
            flag = pool.id()
            cnf.append([-flag] + [t for s, t in types.items() if len(s) == k])
            for s, t in types.items():
                cnf.append([-t, flag if len(s) == k else -flag])
            if k == 1:
                single.append(flag)
            if k == 3:
                triple.append(flag)
    for flags in [single, triple]:
        cnf.extend(CardEnc.equals(flags, triples, vpool=pool, encoding=EncType.totalizer).clauses)
    # Reflect columns to put the larger end first, then reflect rows to
    # choose the lexicographically smaller orientation of that first column.
    for s, t in columns[0].items():
        if s > tuple(sorted(6 - r for r in s)):
            cnf.append([-t])
        for u, v in columns[-1].items():
            if len(s) < len(u):
                cnf.append([-t, -v])
    with Solver(name='cadical195', bootstrap_with=cnf) as solver:
        status = solver.solve()
        if status is not False:
            raise RuntimeError('unexpected candidate', triples)
        print(triples, 'triples: UNSAT', flush=True)


def cases_with_two_triples():
    # Add each new double to the graph of row-pair owners. Repeated edges
    # and edges closing a triangle with two old edges are forbidden.
    for first, second in combinations(TRIPLES, 2):
        edges = set(combinations(first, 2)) | set(combinations(second, 2))
        if len(edges) != 6:
            continue
        neighbors = [set() for _ in ROWS]
        for a, b in edges:
            neighbors[a].add(b)
            neighbors[b].add(a)
        options = [(a, b) for a, b in PAIRS
                   if (a, b) not in edges and not neighbors[a].intersection(neighbors[b])]
        for doubles in combinations(options, 5):
            all_edges = edges | set(doubles)
            if any(t not in (first, second) and all(e in all_edges for e in combinations(t, 2))
                   for t in TRIPLES):
                continue
            yield tuple(sorted((first, second) + doubles)), all_edges


def check_two_triples():
    cnf, owner = base_formula()
    total = tested = 0
    with Solver(name='cadical195', bootstrap_with=cnf) as solver:
        for columns, edges in cases_with_two_triples():
            total += 1
            reflection = tuple(sorted(tuple(sorted(6 - y for y in s)) for s in columns))
            if columns > reflection:
                continue
            tested += 1
            assumptions = [owner[e] if e in edges else -owner[e] for e in PAIRS]
            status = solver.solve(assumptions=assumptions)
            if status is not False:
                raise RuntimeError('unexpected candidate', columns)
    assert (total, tested) == (3780, 1914)
    print('2 triples: UNSAT', total, 'families,', tested, 'tested after reflection')


if __name__ == '__main__':
    check_column_sizes(0)
    check_column_sizes(1)
    check_two_triples()
