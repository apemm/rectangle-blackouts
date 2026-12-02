# Problem 001: maximum blackout preserving rectangle identifiability

**Source:** peterkagey.com/problems/001/

Black out as many grid points as possible so that every rectangle with corners on grid points can
still be identified from its set of visible (not blacked out) corners.

## Conventions

Both implementations are written from these conventions.

1. Coordinates are (i, j), where i is the column and j the row, and (1,1) is the top-left point.
   An r x m grid has r rows, m columns and r*m points, so a "2 x m strip" has 2 rows and m
   columns.
2. The rectangles are all rectangles with 4 corners on grid points, tilted ones included.
   Degenerate (zero-area) rectangles are excluded.
3. The presentation map is P_S(R) = C(R) \ S, the set of visible corners. S is **valid** if P_S
   is injective over all rectangles. The empty presentation is an ordinary value, so at most one
   rectangle is fully hidden as a corollary, with no extra axiom.
4. Reduction (Lemma 1). C1\S = C2\S if and only if C1 △ C2 ⊆ S. Hence S is valid if and only if
   the kept set K = V \ S hits every difference set, so a maximum blackout is the complement of a
   minimum hitting set of the difference hypergraph.
5. Preprocessing. Remove duplicate rows and delete any row that contains another row, since a
   superset row adds no constraint. This is proved on 2 x 4 and in general in the paper.

## Status
- Strips are solved by the **Strip Theorem**. For 2 x m with m >= 3 the maximum blackout is m+1,
  and there are exactly m * 2^(m-1) maximum blackouts, which are characterized. For m = 2 the
  problem is vacuous, since every S is valid.
- Three rows are solved, with maximum blackout m+2 for every m >= 3.
- Four rows are solved, with maximum blackout m+4 for every m >= 6. For 4 x 4 and 4 x 5 it is 7
  and 8, by a check of every blackout that could reach the upper bound.
- 5 x 5 is solved, with maximum blackout 10, since a bipartite graph on 10 vertices with no C4 or
  C6 has at most 10 edges. The 8 optima (one D4 orbit) come from a computation.
- The maximum blackout is at most m + floor(n^2/4) for m >= 3, and the transposed bound holds when
  n >= 3. The row-column incidence graph has no C4 or C6, so Mantel's theorem gives the bound.
- The proofs are in the 2 papers in `papers/extremal` and `papers/enumeration`, and the earlier
  combined manuscript is `jis/pemmasani.tex`. The checks are in `verify_narrow.py`,
  `papers/extremal/scripts` and `jis/scripts`.
- Excess 1 is refuted, since f(5,8) = 14 > 5+8, and f(6,8) = 15.
- Six rows are solved at every width. On 7 rows, f(7,m) = m+12 for m >= 21.
- The explicit construction (Section 4 of the extremal paper) gives f(h,m) = m + floor(h^2/4) for every h >= 3 and all
  large m.
- Still open are the least such width, the count of optima beyond 4 rows, and the growth of f(n,n).
