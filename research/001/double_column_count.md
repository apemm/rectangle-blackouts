# How many choices do the double columns have?

Put \(q=\lfloor h^2/4\rfloor\) and let \(A(h,m)\) count valid labeled blackouts of size \(m+q\), with value zero if there are none. Write \(L=\log h,\ l=\log L\). Throughout this note \(h\) is sufficiently large. For \(m\ge q\), we have
\[
 A(h,m)\ \le\
 \binom mq\, (h/2)^{m-q}
 \exp\!\left(O\!\left(h+\frac{ml}{L^{1/18}}\right)\right)
 \left[h\min\left\{1,\frac{C l^2(m/q)^3}{L}\right\}\right]^{2q}.
 \tag{1}
\]
All constants are absolute. In particular, uniformly on \(q\le m\le C_0 q\) for each fixed \(C_0\),
\[
 \log A(h,m)\le (m+q)\log h-2q\log\log h+
                  O_{C_0}(q\log\log\log h).
 \tag{2}
\]
Use \(\log 0=-\infty\). Each double costs nearly \(2\log\log h\) in the upper bound on the logarithm, even if we prescribe all double positions in advance. Here we use a separate, three-uniform hypergraph for the doubles. The same proof bounds the number of windows, with no mixed-pair test or conditions at their ends.

The [row bound](../../papers/extremal/sections/sec3_rowbound.tex) tells us that each contributing board has one double per edge of a balanced complete bipartite graph on the rows, and one point in each remaining column. Call the two parts colors. The [window argument](../../papers/extremal/sections/sec4_windows.tex) gives two restrictions, also when the columns involved are far apart.

* No tilted rectangle has three black corners with the remaining corner in a double column.
* For three black corners of a tilted rectangle with remaining corner \(w\), no black point in the column of \(w\) has the opposite color to \(w\).

Indeed, an entirely black tilted rectangle is impossible. If \(w\) is white and \(w'\) is such a point, the row pair of \(w,w'\) occurs in another column, giving an axis rectangle with presentation \(\{w\}\). A double contains both colors.

## A small record of an independent set

We include the container argument to track the cost when the set of available cells gets small. This is a version of the degree reduction used in the [hypergraph container method](https://arxiv.org/abs/1204.6595).

Let \(G\) be an \(r\)-uniform multihypergraph on \(N\) vertices, with \(r\ge1\) fixed. Let \(\Delta_j\) be the largest number of edges containing any prescribed \(j\) vertices, counted with multiplicities. Suppose
\[
 |G|\ge bND,\qquad \Delta_j\le D\tau^{j-1}\quad(1\le j\le r),
 \qquad N\tau\ge1,\quad 0<\tau<c_r b .
 \tag{3}
\]
Here \(|G|\) counts edges, and \(c_r>0\) can be chosen sufficiently small depending only on \(r\). For each independent set \(I\) one can ask membership questions with at most \(C_r N\tau\) positive answers and find at least \(c_r bN\) vertices outside \(I\). The queries and output are deterministic given the answers. Consequently the *set* of positive answers suffices to reconstruct the output. This remains true for a sequence of such procedures, using a fixed rule to choose each next graph from the earlier answers. We keep already recorded vertices in the available set unless they have been ruled out, and an affirmative answer is always a vertex of \(I\).

For \(r=1\) the singleton edges already exclude \(bN\) vertices. For larger \(r\), build an initially empty \((r-1)\)-graph \(G'\) on the same vertices. Stop if \(|G'|\ge a b ND\tau\), with \(a=2^{-r-3}\), or if we have queried at least \(bN/4\) vertices at this level. Before each query discard from \(G\) all edges containing a previously queried vertex at this level. Also discard edges containing any \(j\)-set of degree at least \(D\tau^j\) in \(G'\), for \(1\le j<r\). The first deletion costs at most \(bND/4\). The second costs at most
\[
 \sum_{j=1}^{r-1}\binom{r-1}j \frac{|G'|}{D\tau^j}\,D\tau^{j-1}
 \ \le\ 2^{r-1}abND.
\]
Query a maximum degree vertex of the remaining graph, breaking ties in a fixed order. Its degree is at least \(bD/2\). On a positive answer add its current link to \(G'\). This preserves independence of \(I\) in \(G'\). Each \(j\)-degree in \(G'\) stays at most \(2D\tau^j\) since one addition raises it by at most \(\Delta_{j+1}(G)\).

There have been at most \(2a N\tau+1\) positive answers by stopping. If the query limit was reached we have at least \(bN/8\) negative answers for sufficiently small \(c_r\). Otherwise apply induction to \(G'\) with \(D'=2D\tau,\ b'=ab/2\). Reducing \(c_r\) as needed proves the claim. The output can discard just vertices known to be outside \(I\), including the vertices excluded in the base case.

## Many directions on a square

Work in an \(h\)-column block. We use tilted rectangles with four distinct columns whose side directions are
\[
 (p,s),\quad (-s,p),\qquad 1\le s<p,\quad (p,s)=1,\quad
 h^{1/10}\le p\le h^{1/5}.
\]
For any set \(U\) of \(\alpha h^2\) cells with \(\alpha\ge L^{-2}\), at least
\[
                         c\alpha^4 h^4 L                         \tag{4}
\]
such rectangles lie in \(U\).

To see this, decompose into the \(p^2+s^2\) cosets of the lattice of the two directions. Each coset fits in a square of side \(n=\lceil 4h/p\rceil\) in the new coordinates, by orthogonal projection. If the coset contains \(u\) points, the number of ordered rectangles allowing repetitions is at least \(u^4/n^4\). This follows by applying Cauchy--Schwarz first to the row counts and then to the common neighbor counts of pairs of columns. Repetitions cost at most \(2n^3\), and ordinary rectangles have four orderings. Across the cosets, convexity gives at least \(c\alpha^4 h^4/p^2-O(h^3/p)\) rectangles. A repeated physical column would require the two nonzero side multipliers \(i,j\) to satisfy \(ip=\pm js\). There are \(O(h/p^2)\) choices per starting cell. Their total \(O(h^3/p^2)\) is negligible as well. The directions distinguish the rectangles. Summing proves (4), since the sum of \(1/p^2\) over the primitive pairs is of order \(L\). For example, in each dyadic square of pairs in \([R,2R)^2\), at most \(\sum_{d=2}^{2R}(R/d+1)^2\le(\pi^2/6-1)R^2+O(R\log R)\) pairs are nonprimitive, and half the primitive pairs lie below the diagonal.

Let \(J\) be a prescribed set of double columns in the block. On the cells of these columns take the triples from the indicated rectangles with all four columns in \(J\). Call this three-uniform graph \(G_3\). On all cells take the three corners of an indicated rectangle together with an opposite-color replacement at the fourth column. Call this four-uniform graph \(G_4\). Repeated edges may be kept with multiplicity. With absolute implied constants the degree bounds are
\[
\begin{array}{c|rrrr}
 &\Delta_1&\Delta_2&\Delta_3&\Delta_4\\ \hline
 G_3& h^2 L&h^{9/10}&1&\\
 G_4& h^3 L&h^2&h&1 .
\end{array}                                                     \tag{5}
\]
For a fixed corner, each direction has \(O((h/p)^2)\) choices of the two side multipliers. For two corners forming a side, the direction is determined and one multiplier has \(O(h/p)\) choices. A diagonal fixes both multipliers in each of \(O(h^{2/5})\) directions. A triple of corners determines the rectangle. For \(G_4\), if the replacement is unspecified there are at most \(h\) choices of it. If only the replacement is fixed, its missing corner has at most \(h\) possible rows. If a replacement and one corner are fixed, in each direction the known column difference fixes a multiplier or gives a nontrivial linear equation in the two multipliers, leaving \(O(h)\) choices. If two corners and the replacement are fixed, a side leaves at most one multiplier determined by the missing column, and a diagonal gives at most one rectangle per direction. Finally there are at most four choices of which point is the replacement in the full edge. This proves (5).

## Recording the double columns

Suppose there are \(t>0\) double columns in the block, and put \(\delta=t/h\). The black cells on them form an independent set of size \(2t\) in \(G_3\). We claim that their number of possible arrangements is at most
\[
                \left[h\min\{1,C l^2/(\delta^3 L)\}\right]^{2t}.
                \tag{6}
\]
The trivial bound \(h^{2t}\) suffices unless the second term is smaller. Put \(\epsilon=l^2/(\delta^2 L)\), so in this latter case \(\epsilon<\delta\).

Start with the \(th\) available cells. If the current set \(U\) has size \(N=\alpha h^2>\epsilon h^2\), we can use (3) with
\[
      D=\alpha^3 h^2 L,\qquad b=c>0,\qquad \tau=C_1/\sqrt D .
\]
To bound the maximum degree by \(D\), greedily take triples in \(G_3[U]\) subject to this cap, stopping when no further triple can be added. If at least half the vertices have degree \(\lfloor D\rfloor\), we already have \(\gg ND\) triples. Otherwise the uncapped vertices contain \(\gg\alpha^4 h^4 L\) triples by (4), all of which were taken. Here every fourth column is in \(J\) because the rectangles themselves lie in \(U\). This gives (3) with an absolute \(b\). The other degrees satisfy (3) by (5), since \(D\tau\gg h/L^{5/2}\), and \(C_1\) can absorb the bounded triple multiplicities.

Discard the vertices excluded by (3) and repeat. Each round shrinks the current set by a constant fraction. Its record costs \(O(h/\sqrt{\alpha L})\) vertices. Summing geometrically until \(|U|\le\epsilon h^2\) gives a total record size
\[
                         O(h/\sqrt{\epsilon L})=O(t/l).
\]
There are at most
\[
                 \sum_{j\le C_2 t/l}\binom{th}{j}
                         \binom{\lfloor\epsilon h^2\rfloor}{2t-j}
\]
arrangements, since the record determines the final available set. To see (6), use \(\binom nk\le(en/k)^k\). With \(u=j/(2t)\) the logarithm of each summand divided by \(2t\) is at most
\[
             \log(h\epsilon/\delta)+u\log(\delta/\epsilon)+O(1)
                  \le\log(h\epsilon/\delta)+O(1).
\]
Here \(u=O(1/l)\) and \(\delta/\epsilon\le L\). The number of summands costs at most another constant in this bound. This proves (6).

## Recording the singleton columns

The black cells on the \(h-t\) other columns alone form an independent set in \(G_4\). For a current set \(U\), let \(v_x\) be the smaller of the two color counts in column \(x\), and put \(\eta=L^{-1/18}\). As long as
\(\sum_x v_x>\eta h^2\), the columns with \(v_x\ge\eta h/2\) contain at least \(\eta h^2/2\) available cells. By (4), the rectangles among those cells give
\(\gg\eta^5 h^5 L\) edges in \(G_4[U]\), since each has at least \(\eta h/2\) possible replacements.

Use (3) with \(N=h^2\), keeping discarded vertices isolated, \(D=C_3 h^3 L,\ b=c_3\eta^5,\ \tau=1/(h L^{1/3})\). The degree bounds follow from (5). The vertices excluded by the proof of (3) are incident to edges in the current graph, so we can always discard \(\gg\eta^5 h^2\) new vertices. After \(O(\eta^{-5})\) rounds our record has size at most \(s=O(h/L^{1/18})\) and \(\sum_x v_x\le\eta h^2\).

A record of size \(j\le s\) lies in distinct columns, giving at most \(\binom hj h^j\) choices. In the remaining singleton columns the available counts are at most \(\lceil h/2\rceil+v_x\). Using \(1+x\le e^x\), the product is at most \((h/2)^{h-t-j}\exp(O(1+\eta h))\). Thus the number of singleton arrangements for a fixed cut and fixed double positions is bounded by
\[
                   (h/2)^{h-t}\exp(O(hl/L^{1/18})).
                   \tag{7}
\]
Indeed the sum of \(\binom hj 2^j\) up to \(s\) has logarithm \(O(hl/L^{1/18})\).

## Joining the estimates

Take \(n=\lceil m/h\rceil\) blocks, padding the last one with unused columns. For its singleton choices one can simply use \(h\) choices per singleton, at loss at most \(2^h\). Write \(t_i\) for the double counts. In (6) we can use the trivial term throughout or use the second term throughout. Since \(\sum t_i=q\),
\[
 \sum_{i:t_i>0} t_i\log(h/t_i)\le q\log(nh/q)
                                      \le q\log(2m/q).
\]
Multiplying (6) and (7), and allowing at most \(2^h\) cuts and \(\binom mq\) choices of positions, proves (1). The argument does not require any independence between blocks. Every global board maps injectively to its tuple of restrictions.

For windows alone the same proof with every column a double gives at most
\[
                    \big(C h l^2/L\big)^{2k}
\]
patterns of width \(k\ge h\). Here we used only (6) and the last averaging step with \(k\) in place of \(q,m\). No factor for the cut is needed. In particular the fraction of all permutations of the \(q\) edges of a balanced cut that can form a width-\(q\) window is at most \(\exp(-(2-o(1))q\log\log h)\), by \(q!\ge(q/e)^q\). This does not rule out an exceptional ordering.
