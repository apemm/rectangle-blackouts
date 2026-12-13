# An exact staircase for the axis bound near saturation

Let \(h\ge6\), \(m\ge4\), \(q_i=\lfloor i^2/4\rfloor\), and put
\[
 B=q_{h-1},\qquad C=q_{h-2}+2,\qquad
 t(m)=\left\lfloor\frac{1+\sqrt{1+4(B-m)}}2\right\rfloor
 \quad(m\le B).
\]
Write \(f_{\rm ax}\) for the optimum with only axis-aligned rectangles. The bound \(m+q_h\) at \(m\ge q_h\) is due to [Neuwirth, Proposition 17](https://arxiv.org/pdf/math/0102210#page=10). The following argument gives the exact axis optimum for a strip of widths immediately below \(q_h\). It also restricts full blackouts at those sizes.

**Proposition.** In the indicated ranges,
\[
 f(h,m)\le f_{\rm ax}(h,m)=
 \begin{cases}
  m+q_h &m\ge q_h,\\
  2m &B<m\le q_h,\\
  2m+t(m)&m\le B,\quad m+t(m)\ge C+1.
 \end{cases}                                                     \tag{1}
\]
In particular the third range contains every \(C\le m\le B\). The upper bound concerns the original problem, while the constructions proving equality on the right concern the axis problem only.

## Why the triples must have a common row

Let \(u\le m\) be the number of occupied columns and \(e=|S|-u\). Each column of \(b>0\) points contributes \(b-1\) to \(e\). By the [row bound](../../papers/extremal/sections/sec3_rowbound.tex), \(e\le q_h\), and the row-column incidence graph has no 4- or 6-cycle. In particular a row pair has at most one owner, and if the three pairs on three rows all have owners these must be the same column.

Deleting the rows of a fixed \(b\)-point column reduces the excess by at most \(h-1\). Indeed this column costs \(b-1\). Every other column meeting both its row set and the remaining rows costs just one. Each remaining row can occur in at most one of these other columns, by the cycle conditions. Thus there are at most \(h-b\) such columns. This is the row-deletion bound.

A column with \(b\ge4\) now gives
\(e\le h-1+q_{h-4}=C\).
Even one triple gives \(e\le h-1+q_{h-3}=B+1\). Two disjoint triples give
\[
                      e\le h-1+(h-4)+q_{h-6}=C+1
\]
by applying deletion twice. Therefore if \(e>C+1\), all nonsingleton columns are doubles or triples, and the triples meet pairwise. Two triples meet in exactly one row. A third meeting those two at different rows would make a 6-cycle. Hence all triples contain one common row.

Suppose there are \(t\ge1\) such triples. Choose their common row \(z\), arbitrarily in the case \(t=1\). Call the \(2t\) other rows of the triples the leaves, in \(t\) pairs. Write \(d=h-1-2t\) for the number of remaining rows. There are no doubles joining two leaves, since either their pair is taken or they would make a triangle with \(z\) using three owners. No double joins \(z\) to a leaf. Each of the \(d\) other rows can meet at most one leaf per pair, and if it meets \(z\) it meets no leaf. Thus it sends at most \(t\) doubles to the union of the triples. Doubles within the remaining \(d\) rows form a triangle-free graph. Consequently
\[
             e\le 2t+td+q_d=B+2t-t^2,\qquad e\le m+t .            \tag{2}
\]

## Optimizing and realizing the bounds

If \(m>B\), even one column of size at least three gives \(e\le B+1\le m\). Otherwise \(e\le m\) directly. Up to \(m=q_h\), any \(m\) distinct edges of a balanced complete bipartite graph on the rows give \(2m\) points. At larger widths use all edges and fill the rest with singletons.

Now suppose \(m\le B\) and put \(r=t(m)\). Thus \(r(r-1)\le B-m<r(r+1)\). The case \(e\le C+1\) gives the bound in (1) by hypothesis. For larger \(e\), if there are at most \(r\) triples then \(e\le m+r\). For \(t\ge r+1\), (2) gives
\[
                     e\le B+1-r^2\le m+r.
\]
This proves the upper bound since \(u\le m\).

For the matching axis construction split the \(h-1\) rows other than \(z\) into parts of sizes \(a=\lfloor(h-1)/2\rfloor\), \(b=\lceil(h-1)/2\rceil\). Select \(r\) leaves on each side, match them across the cut, and use each matching edge together with \(z\) as a triple. Use all cross pairs with at least one nonleaf as doubles. These choices are possible since \((r-1)^2\le B-C=a-2\), by \(m+r\ge C+1\) and \(r(r-1)\le B-m\). In particular \(r<a\) and \(m\ge r\). There are
\[
                      r+ab-r^2=B-r(r-1)\ge m
\]
columns. Remove doubles until \(m\) columns remain. There are no repeated pairs. The graph of owned pairs outside \(z\) is bipartite, and any triangle through \(z\) lies in one triple. This proves axis validity, with \(2m+r\) black cells.

## Uniqueness and the number of candidates at a step

Take \(m=B-r(r-1)\), \(r\ge2\), and \(m+r>C+1\). At \(2m+r\) points equality forces exactly \(r\) triples and all other columns doubles. Indeed \(t<r\) gives \(e<m+r\), while \(t>r\) gives \(e\le B+1-r^2<m+r\). Equality holds at every step of (2). The \(d\) nonleaf rows other than \(z\) carry a balanced complete bipartite graph. Each of those rows has one double to each leaf pair, and none to \(z\) because \(r>1\). Adjacent rows must choose opposite leaves from each pair. The graph on these \(d\) rows is connected since \(r<a\). Thus each pair has one leaf attached to each whole side. This gives exactly the construction above.

On labeled grids the number of axis-valid maximizers at this step is
\[
           \frac{h}{1+\mathbf1_{a=b}}\binom{h-1}a
               \binom ar\binom br r!\,m! .                      \tag{3}
\]
The center is recovered from the triples, the two parts from the connected graph of doubles, and the matching from the triples. Exchanging the parts gives the only duplication when \(a=b\).

## What the fourth-corner condition adds

Let \(F\) be the graph of all owned row pairs and let \(D_x\) be the set of black rows in column \(x\). For a white point in row \(y\) of \(x\) there is a one-point axis presentation exactly when \(y\) has a neighbor in \(D_x\). Indeed any owner of that pair is in another column. By the [one-corner segment test](segment_class_optimization.md), the number of tilted rectangles with three black corners is at most
\[
        \sum_x\#\{y\notin D_x:N_F(y)\cap D_x=\varnothing\}.       \tag{4}
\]
No [fully black tilted rectangle](../../papers/extremal/sections/sec4_windows.tex) occurs. In particular each of the remaining white points can be used just once.

At the unique step family of (3), put \(p=a-r,\ q=b-r\). A triple column has no available completion. A double on two nonleaves can complete only at \(z\). A double on one leaf and one nonleaf can complete only at a leaf in the other part distinct from its matched partner. Hence (4) is exactly
\[
                            pq+r(r-1)(p+q).
\]
This also specifies the allowed rows at each of the \(m\) columns before trying any geometric order. The other segment tests are still necessary.

For the neighboring regime with just doubles, singletons and blanks, suppose the graph of doubles is bipartite with sides of sizes \(a,b\) summing to \(h\). Let \(s=ab-|E(F)|\) be the number of missing cross pairs, and let \(\delta_v\) count missing cross pairs incident to row \(v\). **The contribution of all double columns** to (4) is
\[
                 hs-\sum_v\delta_v^2\le (h-2)s.                  \tag{5}
\]
A double \(ij\) allows exactly \(\delta_i+\delta_j\) rows. Summing gives \(\sum_v\deg_F(v)\delta_v\), which expands to (5). A singleton in row \(v\) adds \(h-1-\deg_F(v)\), and an empty column adds \(h\). In particular one missing cross pair permits at most \(h-2\) tilted triples completing in doubles over the whole board, and these columns must all meet a row of the missing pair.
