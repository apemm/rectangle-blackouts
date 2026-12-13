# How far can a frozen future letter propagate through two old pairs?

12 December 2026

This is a deterministic closure lemma for one obstruction to freezing the sparse exceptional columns in [the whole-future estimate](bridge_six_sparse.md). It concerns exactly those six-point tests where each tilted rectangle uses an old pair of past points at the end far from its completion \(W\). The two near ends are \(W,f\) and \(W,(v,y)\), where \(f\) is a previously frozen future point. The result controls this mechanism alone. Extra pins can affect other tests as well.

Fix the old past pins \(S\) and a cut \(x\) satisfying the initial dyadic occupancy bounds of [the moving cut proof](bridge_cut_dispersion.md). A scale \(D=h^{1+\beta}\) means a dyadic span in \([D,2D)\) above \(h^{1.02}\), so \(0.02-o(1)\le\beta\le1+o(1)\). The old pins within \(O(D)\) of the cut number at most
\[
                 M_D\ll h^{\beta+0.002},
           \qquad J_D=C h^{1-\beta}
\]
bounds the horizontal length of the short leg. Use sufficiently large absolute radii in the occupancy bounds.

Consider an ordered old pair \(B,C\) with nonzero horizontal difference at most \(J_D\) in absolute value. Allow translates by an integral vector perpendicular to \(C-B\), of horizontal length comparable to \(D\), such that both translated points are in the row strip and in the future. Call the resulting edge a future edge at this scale. Count a source pair with its scale and orientation, choosing the first endpoint to be the one that will translate to the target. Since there is just one pin per column, the number of relevant sources at a scale is
\[
                N_D\ll M_D\min(M_D,J_D)\ll h^{1.004}.
\]
All implicit counts below can absorb \(h^{o(1)}\) from divisors, constants and sums over scales.

**Proposition.** Begin with at most \(h^{0.03}\) frozen future columns, one arbitrary point per frozen column. Repeatedly choose an unfrozen column \(v\) with at least \(h^{0.99}\) distinct rows \(y\) for which there exists a two-edge walk from some frozen point \(f\) to \((v,y)\) through a point \(W\). Use future edges as above for both steps, with arbitrary scales. Freeze any point at \(v\), whether or not one of these target rows. Every such process ends before reaching \(h^{0.06}\) frozen columns. In fact its final size is at most \(h^{0.044+o(1)}\).

## Reuse of a source

Fix a source \(B,C\) at the second step. Write \(C-B=g(p,q)\) in primitive form, \(g>0\). Nonvertical and nonhorizontal tilted legs give \(pq\ne0\). The possible targets are
\[
                    (v,y)=B+t(-q,p).
\]
Since \(|tp|\le h\) and \(|tq|\gg D\), necessarily \(|q|\gg h^\beta\). In one target column a source gives at most one target row. If the same source contributes to two different columns \(v,v'\) then
\[
                       q\mid v-v',\qquad B_x\equiv v\pmod{|q|}.
\]
Their difference is at most \(O(h^2)\) since the source is fixed. Given \(q\) and the other endpoint \(C\), there are \(O(1+J_D/|q|)\) possible columns of \(B\), each carrying at most one old pin. Thus the number of sources shared by two fixed columns at this scale is
\[
                 \ll M_D(1+J_D/h^\beta)h^{o(1)}
                    \ll h^{\max(\beta,1-\beta)+0.002+o(1)}.       \tag{1}
\]
The use of the endpoint on the *other* side of the old pair in this count is essential.

## Counting a prefix

Take any prefix with at most \(2h^{0.06}\) frozen columns. For each added column choose scales \(h^{1+\alpha}\), \(h^{1+\beta}\) of the first and second edge supporting at least \(R=h^{0.99-o(1)}\) distinct target rows. Choose one witness per such row. There are only \(O(\log^2 h)\) choices of scale pair, so a common \(R\) works. Since \(N_D\ge R\) for the second scale, \(\beta\ge0.493-o(1)\).

First count additions with \(\beta\le0.95\), at a fixed second scale. Their sets of \(R\) sources have pairwise intersection at most \(I=h^{0.952+o(1)}\) by (1). If there are \(l\) such sets, Cauchy on the source multiplicities gives
\[
                   (lR)^2\le N_D(lR+l^2 I).
\]
Since \(N_D I=o(R^2)\), this gives \(l\le 2N_D/R\). Altogether there are at most \(h^{0.014+o(1)}\) such additions.

Next take \(\beta>0.95\) but \(\alpha\le0.70\). For a fixed added column \(v\), count the target rows from sources also used at a different added column \(v'\) of the prefix. The latter column has at most \(2h^{0.06}\) choices and then \(q\) has only divisor choices. The intermediate abscissa \(W_x\) has \(O(h^{0.05})\) choices since its distance to \(v\) is at most \(J_D\). Once \(W_x\) and the frozen starting point \(f\) are fixed, there are at most \(O(h^{0.702})\) possibilities for \(W_y\). Indeed in the first source the ordered horizontal gap is now specified, so there are only \(O(M_{h^{1+\alpha}})\) candidate pairs, and a source has at most one translate with that first endpoint \(f\). Finally \(y-W_y\) is a multiple of \(q\) of size at most \(h\), with \(O(h^{0.05})\) choices. Even allowing all \(2h^{0.06}\) frozen points, the number of these target rows is at most
\[
                      h^{0.06+0.05+0.702+0.05+0.06+o(1)}
                           =h^{0.922+o(1)}=o(R).
\]
Thus at least \(R/2\) sources per such column are used nowhere else. Summing over scales gives at most \(h^{0.014+o(1)}\) additions of this kind.

Declare the two types of additions just counted, together with the initial columns, to be seeds. Their number is at most \(h^{0.03+o(1)}\). For every remaining added column we have \(\beta>0.95\) and \(\alpha>0.70\), so any chosen witness starts in a previously frozen column at distance \(O(h^{0.30})\) from the new one. Tracing back through earlier choices puts every such column within \(O(h^{0.36})\) of some seed. In any one such interval, every source of second scale \(\beta>0.95\) contributes to at most one column since its horizontal step is \(\gg h^{0.95}\). Hence there are at most \(h^{0.014+o(1)}\) added columns of this final kind per seed interval, by dividing the sum of the source counts by \(R\).

The prefix has at most \(h^{0.044+o(1)}\) frozen columns. In particular it cannot first reach \(\lceil h^{0.06}\rceil\). This proves the proposition.

The result is uniform over the row choices and the order of addition for a fixed old list. It does not identify the true exceptional columns of a sampled word with those of an adaptive moment expansion. It also does not estimate tests with near frozen letters in other roles. Those are separate requirements in using the lemma for a full bridge.
