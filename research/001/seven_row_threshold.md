# The seven-row threshold

12 December 2026. I get \(m_7=21\), \(f(7,9)=17\), and \(f(7,20)=31\) by finite computation. The proof uses the equality structure and a smaller set of necessary conditions than all the rival-pair clauses. In particular, the test for width 20 can omit every comparison between two tilted rectangles meeting at one corner.

For the completed table and the remaining exclusions see [all widths at height seven](seven_row_completion.md).

## Proof of the threshold

The [row bound and equality proposition](../../papers/extremal/sections/sec3_rowbound.tex) give \(f(7,m)\le m+12\). If equality holds, choose the part \(A\) of size 3 from the seven rows. The other part \(B\) has size 4. All columns are singletons or doubles, and the doubles carry all 12 pairs across \(A,B\) once each. A word over the 7 singleton types and 12 double types with this property is axis-valid. Reflection of the rows leaves 19 cases for \(A\), since 3 of the 35 triples are fixed.

The [threshold checker](seven_row_upper.py) excludes equality for all 19 cases at width 20. The first 20 columns of \(S_{21}\) in the [supplement](../../papers/extremal/supplement.tex) have 31 black points, and restriction to consecutive columns preserves validity. Thus \(f(7,20)=31\). The supplement gives \(m+12\) for every \(m\ge21\) by explicit witnesses and the finite collar theorem. Therefore
\[
m_7=21.
\]
This implication needs no monotonicity of the optimum.

## Necessary conditions

Call the two corners of a rectangle off a given segment its complement at that segment. If two different rectangles have both complements black at the same segment, their visible corners are equal. This test works even when an endpoint of the shared segment is black. For every tilted rectangle the following conditions are necessary.

1. Suppose three of its corners are black and the fourth is \((x,y)\). The fourth must be white by the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex). If column \(x\) contains a black row \(r\) opposite \(y\) in the partition, the pair \(\{r,y\}\) has an owner in another column. The corresponding axis rectangle has \((x,y)\) as its only white corner, just like the tilted rectangle. Hence column \(x\) must be a singleton in the part containing \(y\), in a row other than \(y\).

2. Suppose two corners are black. If the remaining segment is vertical and joins different parts, the two black corners are forbidden. The vertical segment has an axis rival at the owner of the pair. If that owner is the column of the segment itself, all four corners of the tilted rectangle would be black. For a horizontal segment, the two columns cannot have a common black row. If the common row is the row of the segment, the same hidden-rectangle argument applies. For a nonaxial segment from \((i,a)\) to \((j,b)\), the cells \((i,b),(j,a)\) cannot both be black, since the axis rectangle with this diagonal has a black complement.

3. Among the tilted rectangles through any given pair of points, at most one can have its two other corners black. The common segment can serve either role in each rectangle.

These three conditions suffice for the reported exclusions at widths 18, 19 and 20. The relaxed run uses column reflection to put the type of the first column at or before that of the last in the order of the type list. In the full run I also impose that at most one tilted black triple can have any given fourth corner. I give the candidate triples different binary indices and require a common group of bits to equal the index of any active triple. The full run uses both column directions.

## Replay

Use Python 3 with the package python-sat, from the repository root. The searches here used python-sat 1.9.dev27 and the CaDiCaL 1.9.5 interface. Each command with a width and no fixed part runs all row-reflection representatives. The positive control fixes the 21-column witness of the paper.

~~~
python research/001/seven_row_examples.py
python research/001/seven_row_upper.py 21 --part 246 --control
python research/001/seven_row_upper.py 15
python research/001/seven_row_upper.py 16
python research/001/seven_row_upper.py 17
python research/001/seven_row_upper.py 18 --relax
python research/001/seven_row_upper.py 19 --relax
python research/001/seven_row_upper.py 20 --relax
python research/001/seven_row_crosscheck.py 20 --jobs 4
python research/001/seven_row_crosscheck.py 20 --jobs 5 --solver glucose42
~~~

The first encoding uses an indicator for each column type. The [second encoding](seven_row_crosscheck.py) generates tilted rectangles by perpendicular sides, chooses at most one row from each part per column, and represents each cross pair by its owner indicators. It uses column reflection to put the first designated edge in the left half, including the center for odd widths. Both encodings use the same geometric implications. At width 20 all 19 parts returned UNSAT under the second encoding with CaDiCaL 1.9.5 and again with Glucose 4.2. These are numerical SAT decisions without stored LRAT certificates.

| Part | 20-column clauses, first encoding |
|---|---:|
| 123 | 39768 |
| 124 | 39752 |
| 125 | 39772 |
| 126 | 39722 |
| 127 | 39740 |
| 134 | 39738 |
| 135 | 39686 |
| 136 | 39704 |
| 137 | 39722 |
| 145 | 39742 |
| 146 | 39688 |
| 147 | 39774 |
| 156 | 39708 |
| 234 | 39724 |
| 235 | 39740 |
| 236 | 39758 |
| 245 | 39724 |
| 246 | 39670 |
| 345 | 39710 |

## Widths below 21

The [example checker](seven_row_examples.py) lists the words. It constructs the rectangles independently by diagonals and by primitive perpendicular vectors. It checks that both lists coincide and compares all presentations. The lower bounds for widths 18 through 20 also follow by cropping the known word \(S_{21}\).

| Width | Size attained | Rectangles checked |
|---:|---:|---:|
| 9 | 17 | 1113 |
| 10 | 18 | 1385 |
| 11 | 19 | 1680 |
| 12 | 21 | 1996 |
| 13 | 22 | 2333 |
| 14 | 23 | 2691 |
| 15 | 24 | 3070 |
| 16 | 25 | 3470 |
| 17 | 27 | 3891 |
| 18 | 28 | 4333 |
| 19 | 29 | 4796 |
| 20 | 31 | 5280 |

A structural restriction helps with the remaining cases. Write \(u\) for the number of nonempty columns and \(e=|S|-u\) for the number of edges after choosing one spanning tree per nonempty column. Let some column have \(t\) rows. It contributes \(t-1\) edges. Every outside row can appear together with one of these \(t\) rows in at most one other column, and then with just one of them. Otherwise the incidence graph has a 4-cycle or a 6-cycle. The graph on the other \(7-t\) rows is triangle-free. Hence
\[
e\le (t-1)+(7-t)+\lfloor (7-t)^2/4\rfloor
  =6+\lfloor (7-t)^2/4\rfloor .
\]
Thus \(e\ge11\) forces all nonempty columns to have size at most two, and \(e\ge9\) forces size at most three.

A triangle-free graph on 7 vertices with 11 edges is bipartite. Indeed a shortest odd cycle has length 5 or 7. A 7-cycle permits no chord, and for a 5-cycle each of the two outside vertices has at most two neighbors on it, giving at most \(5+4+1=10\) edges. Hence 11 edges give a \(K_{3,4}\) missing one edge, since \(2\cdot5=10\). A blackout of size \(m+11\) therefore has either 11 doubles of this form and all other columns singletons, or all 12 doubles and one empty column with the other columns singletons.

## Nine columns

The first witness and the [seven by nine checker](seven_by_nine.py) give
\[
f(7,9)=17.
\]
Since validity passes to subsets of the black points, it suffices to exclude size 18. Here is the reduction to the three cases checked.

At size 18, \(e=18-u\ge9\), so the column sizes are at most 3. Write \(j\) for the number of triples. For each triple \(T\), let \(U\) be the other four rows. In any other column meeting \(T\) there is just one row of \(T\). Choose its tree to have just one edge from this row to \(U\), connecting the remaining rows within \(U\). Each outside row is in at most one column meeting \(T\), so there are at most \(4-b\) such edges, where \(b\) counts the other triples meeting \(T\). A triple disjoint from \(T\) lies in \(U\), and there can be at most one, since two triples in four rows would share a pair. Write \(c=1\) if it exists and \(c=0\) otherwise.

The contraction within \(U\) has at most \(4-c\) edges. Indeed four edges would give \(K_{2,2}\). If a triple in \(U\) contributed the path \(a,b,d\) to this graph, the fourth vertex would be joined to both \(a,d\). Replacing \(ab\) by \(ad\) in its tree would create a triangle. The number of within-\(U\) edges is unchanged under this replacement, and the row-bound lemma applies to every choice of trees. Hence for \(j\ge1\),
\[
e\le 2+(4-b)+(4-c)=11-j.
\]
Consequently \(j\le2\), and \(e=10\) allows at most one triple. If there were at most eight occupied columns, then \(e\ge10\). For \(e=10\), at most eight columns and at most one triple give \(e\le9\). For \(e\ge11\) there are no triples and \(e\le8\). Thus all nine columns are occupied. The only possible sizes are \(j\) triples, \(9-2j\) doubles, and \(j\) singletons, with \(j=0,1,2\).

For \(j=0,1\), the checker branches by column size with an exact count of singletons and triples. Reflection puts the larger end first and then chooses one of the two vertical orientations of that column. For \(j=2\), it enumerates the two triples and five doubles as an unordered family of row sets. A repeated pair would give a 4-cycle. A triangle of row pairs must lie in a single triple because the three pair owners either all coincide or are all distinct, and the latter would give a 6-cycle. These tests leave 3,780 families, of which 1,914 remain after row reflection. The solver fixes the presence or absence of every row pair to agree with each family.

In these tests a row pair is present if and only if it has an owner column. The geometric comparison at a vertical segment now uses this presence indicator instead of membership in a fixed complete bipartite graph. If a tilted black triple leaves the point \((x,y)\), every row \(r\ne y\) black in column \(x\) requires that \(\{r,y\}\) have no owner. Otherwise there is an axis rival, since \((x,y)\) is white. The other geometric comparisons are unchanged. Every case returned UNSAT using the same solver interface as the threshold calculation, without a proof log. The two-triple calculation takes most of the time.

~~~
python research/001/seven_by_nine.py
~~~
