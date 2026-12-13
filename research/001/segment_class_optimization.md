# A segment formulation for the optimum on every grid

Let \(V=[m]\times[h]\) and \(N=hm\). The following formulation gives \(f(h,m)\) as a linear optimization with \(N\) binary variables. It uses \(O(N^2)\) further continuous variables, constraints and nonzero coefficients. The number \(a_h(m)\) counts the distinct optimal assignments of the binary variables. The input consists of the grid points and their segments. No enumeration of rectangles or pairs of rectangles is needed.

## Two classes for each segment

Orient each unordered pair \(e=\{p,q\}\) lexicographically from its smaller to its larger point, and put \(u=q-p\). Attach two keys to the segment:
\[
       S(e)=(u,p\cdot u),\qquad D(e)=(p+q,\|u\|^2).
\]
Two segments have the same side key precisely when they are perpendicular translates of one another. Two segments have the same diagonal key precisely when they have the same midpoint and length. Distinct segments in the same side class are the opposite sides of one rectangle. Distinct segments in the same diagonal class are the diagonals of one rectangle. The two constructions both have positive area. Two distinct segments cannot have both keys equal, since an oriented displacement and a midpoint determine the segment.

Make a bipartite graph \(\Gamma\) with these side classes and diagonal classes as its two parts. The segment \(e\) gives one edge joining \(S(e)\) to \(D(e)\). The graph is simple. For a set \(B\subseteq V\), let \(x_p\) indicate membership and \(z_e=x_px_q\). Write \(b_s\) and \(d_c\) for the number of black segments incident with the class \(s\) or \(c\). Thus
\[
                 b_s=\sum_{e:S(e)=s}z_e,\qquad
                 d_c=\sum_{e:D(e)=c}z_e .
\]

**Two corners.** For any segment \(e=\{p,q\}\), the number of rectangles containing its two endpoints and having both other corners black is
\[
                  b_{S(e)}+d_{D(e)}-2z_e.                       \tag{1}
\]
If \(e\) is a side, choose the opposite black side in its side class. If \(e\) is a diagonal, choose the other black diagonal in its diagonal class. Exclude \(e\) itself from both counts. Each rectangle containing \(e\) is counted in one of the two ways. The colors of \(p,q\) are unrestricted. Whenever (1) exceeds one, two rectangles have identical presentations on \(\{p,q\}\), including the case when either point is black.

**One corner.** The number of rectangles containing \(p\) with all three other corners black is
\[
                   \sum_{q\ne p}x_q(d_{D(pq)}-z_{pq}).          \tag{2}
\]
Here \(q\) is the corner opposite \(p\). Choose the other, black diagonal in their class. Formula (2) also holds at a black point \(p\). Two rectangles counted at a point have the same presentation.

**No corners.** Each completely black rectangle is an unordered pair of black diagonals in one class, and its representation this way is unique. Its contribution to the total is counted by
\[
                              \sum_c\binom{d_c}{2}.              \tag{3}
\]

A set \(B\) is valid if and only if every value of (1), every value of (2), and the sum (3) are at most one. For the converse, two rectangles with identical presentations have at most two visible corners, since three corners determine a rectangle. Two visible corners violate (1), one violates (2), and zero violate (3). This proves the criterion, including dimensions in which there is no rectangle or only one.

## The optimization

Give \(x_p\) domain \(\{0,1\}\), keep the class sums above, and use continuous variables \(z_e\) subject to
\[
       0\le z_e\le x_p,\qquad z_e\le x_q,\qquad z_e\ge x_p+x_q-1 .
\]
These conditions force the products for every binary assignment. For each segment impose (1) \(\le1\). In particular \(0\le d_{D(e)}-z_e\le1\), since \(b_{S(e)}-z_e\ge0\), and every \(d_c\) is at most two. Introduce continuous \(t_c\ge0\) with \(t_c\ge d_c-1,\ \sum_c t_c\le1\). Such variables exist precisely when (3) holds. For each ordered pair \(p,q\) of distinct points impose
\[
     y_{pq}\ge0,\qquad y_{pq}\ge x_q+d_{D(pq)}-z_{pq}-1,\qquad
     \sum_{q\ne p}y_{pq}\le1\quad(p\in V).
\]
The least possible \(y_{pq}\) is the summand of (2), so this system enforces the one-corner test. Maximize \(\sum_p x_p\). Its optimal objective is \(f(h,m)\), and the distinct optimal black indicator vectors number \(a_h(m)\). Auxiliary continuous assignments can have slack and do not count as additional blackouts. Each \(z_e\) occurs once in each of the two class-sum definitions, which gives the claimed bound on the size of the formulation. The running time of a general integer optimizer does not follow from this size bound.

## Induced matchings and the fourth corner

If the grid admits no hidden rectangle in a valid blackout, there is another form of the two-corner test. This applies when \(h,m\ge4\) by the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex). A proposed set \(B\) has no hidden rectangle and satisfies (1) \(\le1\) for every segment if and only if its \(\binom{|B|}{2}\) black segments form an induced matching in \(\Gamma\). In one direction, a shared side or diagonal class would give a hidden rectangle. Thus the black segments form a matching. A segment outside the matching cannot join two used classes, since that segment would have value 2 in (1). The converse follows by the same counts. Equivalently one may require \(b_{S(e)}+d_{D(e)}-z_e\le1\) for every segment. This condition enforces an induced matching, including class capacities, and already precludes hidden rectangles.

For a matching of black segments, place an edge between two grid points whenever their diagonal class is used, giving a graph \(A\) on \(V\). All points of \(B\) form a clique. For \(p\) outside \(B\), (2) counts precisely its neighbors in \(B\); the required condition is at most one such neighbor. At points of \(B\), (2) vanishes because the used diagonal through any other black point is their own segment. Consequently if \(u,v\) are any two distinct points of a valid \(B\), then \(B=N_A[u]\cap N_A[v]\), with closed neighborhoods. Equivalently, the in-grid fourth point of a right triangle on three black points must be claimed by at most one such triangle.

The last condition is necessary. In coordinates starting at zero, the six black points \((0,2),(1,0),(1,1),(1,2),(1,3),(2,0)\) in a \(4\times4\) grid satisfy the induced matching condition. The axis rectangle with other points \((1,0),(2,0),(1,2)\) and the diamond with other points \((0,2),(1,1),(1,3)\) both show just \((2,2)\).

I checked the class sums on every black subset of six grids, testing validity independently by building all rectangles from pairs of diagonals and comparing their actual white sets. Both tests agreed on every subset.

| Grid | Maximum size | Number attaining it |
|---|---:|---:|
| \(1\times4\) | 4 | 1 |
| \(2\times2\) | 4 | 1 |
| \(2\times4\) | 5 | 32 |
| \(3\times3\) | 5 | 53 |
| \(3\times4\) | 6 | 224 |
| \(4\times4\) | 7 | 316 |

For a count at every size see [the connected segment formula](segment_width.md).
