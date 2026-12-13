# The cost of more than two points per column

Let \(V_k(h,m)\) count labeled valid blackouts with \(k\) points, and \(A_k(h,m)\) the corresponding count with only the axis tests. We continue [the calculation through size \(2m\)](rectangular_entropy.md). Write
\[
           Y=\max(1,m^2/h^3),\qquad L=1+\log Y .
\]

**Theorem.** For fixed \(C>0\), \(0<\delta\le1\), uniformly for \(h\le m\le h^{2-\delta}\) and \(0\le k\le Cm\), we have
\[
 \log V_k(h,m)
      = k\log h-(k-2m)_+\log Y + O_C(m\sqrt L).                 \tag{1}
\]
More precisely if \(h^{3/2}=o(m)\), then for \(k=2m+s\) and \(0\le s\le Cm\),
\[
 \log V_{2m+s}(h,m)
   =(2m+s)\log h-m\log4-s\log Y
                      +O_C(s\sqrt L)+o(m).                     \tag{2}
\]
Both hold for \(A_k\) as well. The estimates concern sequences of growing heights. For instance if \(s\sim\beta m/\log Y\) with \(\beta>0\) and \(Y\to\infty\), then
\[
             \log V_{2m+s}=(2m+s)\log h-(\log4+\beta)m+o(m).
\]
If \(m=h^{a+o(1)}\) and \(k/m\to u\), with \(1\le a<2\), the simpler limit is
\[
               \frac{\log V_k}{m\log h}
                   \longrightarrow u-(u-2)_+(2a-3)_+ .
\]

We use only the axis test in the counting argument below. The transfer \(\log V_k=\log A_k+o(m)\) in [Theorem 1 of the count transfer](rectangular_count_transfer.md) applies throughout this range, since \(m\le h^{2-\delta}\) and \(k/m\) is bounded. The loss per additional point above \(2m\) has two explanations. In the upper bound, once we specify a pair of rows, few common neighbors remain available to join it in a column. For the lower bound, we group the rows so that their labels can be chosen independently inside many smaller grids.

## Limiting the common neighbors of a row pair

Assume first \(Y\to\infty\), and take
\[
              R=\lceil L^2\rceil,\qquad \xi=L^8/Y,\qquad
              d=\lceil\sqrt{\xi h}\rceil .
\]
Eventually \(0<\xi<1\), and \(\xi h\ge L^8\) since \(Y\le h\). Given a column of size \(b>0\), split its rows into \(\lceil b/R\rceil\) blocks of size \(R\) except possibly the last, in increasing order of the rows. Empty columns have no blocks. Forgetting the increasing order in the upper bound only gives more choices.

In the [axis incidence graph](../../papers/extremal/sections/sec2_prelim.tex), splitting a column this way preserves the absence of four- and six-cycles, since any short cycle would project to a closed trail of distinct edges containing a short cycle. Make a graph \(I\) of all row pairs within a block. Each pair belongs to at most one block. Every triangle in \(I\) lies entirely in one block. Indeed two edges from one block force the third, and three edges from different blocks would give a six-cycle.

The following procedure refines the [triangle fingerprint argument](rectangular_entropy.md). Start with all row pairs available in \(U\), and a graph \(J\) on these pairs, initially empty. No edge of \(J\) may join two members of \(I\). While some pair of \(U\) lies in more than \(\xi h\) triangles of \(U\), query a pair \(v\in U\) as follows. If the maximum degree of \(J\) is at least \(d\), use a pair of maximum degree. Otherwise use a pair on the largest number of triangles in \(U\). Use fixed orders to break ties.

Discard the queried pair. If \(v\in I\), record its whole owner block with its position. In the high-degree case discard its \(J\)-neighbors too. In the other case, for each triangle through \(v\) just before its deletion, add a \(J\)-edge between the two remaining pairs unless the triangle belongs to the recorded block. If \(v\notin I\), take neither extra step. Drop edges at discarded vertices from \(J\). This preserves the incompatibility condition on \(J\), by the statement about triangles in \(I\).

At most \(O(h^2/d)\) positive queries occur in the high-degree case. In the other case every positive query adds at least \(\xi h-R\ge \xi h/2\) fresh \(J\)-edges. They form a matching, and any two row pairs determine the only third pair that could insert their \(J\)-edge. Thus \(J\) has maximum degree at most \(d\), and at most \(O(h^2 d)\) edges can be added in all by counting each at its first discarded endpoint or at termination. The number of distinct recorded blocks is at most
\[
            J_0=O\left(\frac{h^2}d+\frac{h^2d}{\xi h}\right)
                     =O(h^{3/2}/\sqrt\xi)=O(m/L^4).
\]
Given the column sizes, the list of recorded blocks determines the final \(U\). At each query the answer is positive exactly when its pair occurs in a recorded block, and this also identifies the owner. Every pair from an unrecorded block lies in the final \(U\), since neighbors discarded in the high-degree case are outside \(I\).

The stopping condition implies
\[
                           |U|\le \alpha h^2,\qquad
                         \alpha=(1+\xi)/4.
\]
Indeed the sum of the common-neighbor counts over the edges of \(U\) is at least \(4|U|^2/h-h|U|\) by summing endpoint degrees and applying Cauchy–Schwarz. It is at most \(\xi h|U|\). More importantly, a clique of size \(b\ge3\) in \(U\) can be chosen in at most \(h^2(\xi h)^{b-2}\) ways, by choosing two rows and taking the others among their common neighbors.

## Summing the block choices

Fix the original column sizes summing to \(k=O_C(m)\). For an unrecorded block of size \(b=1,2,\ge3\) use the bounds \(h,\alpha h^2,h^b\xi^{b-2}\) respectively. The number of ways to select the recorded positions is at most \(\sum_{j\le J_0}\binom{k}{j}=\exp(o_C(m))\), interpreted as one if there are no positions. Each recorded block can be chosen arbitrarily at cost \(h^b\). The extra logarithmic cost over the unrecorded bounds is \(O(J_0R L)=o(m)\).

For an unsplit column these bounds now give weights \(h^b w_b\), where
\[
              w_0=w_1=1,\qquad w_2=\alpha,\qquad
                        w_b=\xi^{b-2}\quad(b\ge3).
\]
A split column on \(j\) blocks has cost at most \(h^b w_b \xi^{-2(j-1)}\), since the sum of \((b_i-2)_+\) over its block sizes is at least \(b-2j\). The total number of extra blocks is at most \(k/R\). Thus this change costs at most \(O_C(mL/R)=o_C(m)\) in the logarithm. These errors are uniform in the column sizes, so
\[
     \frac{A_k}{h^k}\le \exp(o_C(m))[x^k]
               \left(1+x+\alpha x^2+\frac{\xi x^3}{1-\xi x}\right)^m.
                                                               \tag{3}
\]
At \(k=2m+s\) evaluate at \(x=1/(\xi L)\). Dividing the parenthesis by \(x^2\) gives
\(\alpha+1/x+1/x^2+1/(L-1)=1/4+o(1)\). Therefore
\[
 \log A_{2m+s}
  \le (2m+s)\log h-m\log4-s\log Y+9s\log L+o_C(m).
                                                               \tag{4}
\]
For \(k\le2m\) the unrestricted \(\binom{hm}{k}\le h^k e^m\) already suffices for the upper bound in (1). The same bound suffices for any \(k\) if \(Y\) is bounded.

## A supply of small blocks with no interaction

Fix an integer \(t\ge3\). We first construct many choices for \(n\le m\) prescribed columns of size \(t\) using a pool of
\[
                             h'\ge h e^{-\sqrt L}/3
\]
rows. The pool will be disjoint from those used for other column sizes. We show that the logarithm of the number of axis-valid assignments in it is at least
\[
                 n\left(t\log h-(t-2)\log Y-O_t(\sqrt L)\right).
                                                               \tag{5}
\]
There is nothing to check for \(n=0\).

We need a family \(\mathcal F\) of \(t\)-sets of \([B]\) with no pair repeated and no triangle across three sets, of size at least
\[
                        B^2\exp(-c_t\sqrt{\log B}) .            \tag{6}
\]
For completeness this follows from [the integer sphere construction](axis_transference.md#two-families-of-axis-graphs) with fixed \(t\). Take rows \((i,y)\) for \(0\le i<t,\ 0\le y<N_0=\lfloor B/t\rfloor\). Use columns \((i,b+i d)\) as \(i\) varies, with \(0\le b<\lfloor N_0/2\rfloor\) and \(0\le d<X=\lfloor N_0/(2t)\rfloor\). For \(j=\lceil\sqrt{\log X}\rceil\) take \(j\)-digit numbers \(d\) in base \(t w\), \(w=\lfloor X^{1/j}/t\rfloor\), with digits less than \(w\) and a common squared Euclidean norm of the digit vectors. Some norm supplies at least \(w^{j-2}/j\ge X\exp(-O_t(\sqrt{\log X}))\) choices. Two different columns agree at most once. Three meeting pairwise at different points would have three different indices of intersection. Subtracting the equations at them makes one of three distinct directions a strict weighted mean of the other two with positive integer weights adding to less than \(t\). There are no carries, so this contradicts strict convexity on the sphere of digits. Taking all \(b\)'s proves (6).

Set
\[
                        B=\left\lceil Y\exp(C_t\sqrt L)\right\rceil
\]
for a sufficiently large fixed \(C_t\). Since \(Y\le\max(1,h^{1-2\delta})\), we have \(B=o(h')\). Divide the pool into \(B\) groups of \(r=\lfloor h'/B\rfloor\) rows, ignoring unused rows. A column is first assigned a member of \(\mathcal F\). It will use one actual row from each of the \(t\) specified groups.

There is a constant \(c'_t>0\) such that we can use up to \(\lfloor c'_t r^{3/2}\rfloor\) columns on any one member of \(\mathcal F\) and still have many choices. Indeed for \(b\) such columns take their rows independently and uniformly in the indicated groups. The probability that two columns share two rows is \(O_t(r^{-2})\). The probability that three columns meet pairwise at three different rows is \(O_t(r^{-3})\), since the three coincidences have to occur in different groups. The sum of bad event probabilities at a given column is
\[
                       O_t(b/r^2+b^2/r^3).
\]
Take \(c'_t\) sufficiently small. The independent-variable avoidance estimate in [the count transfer](rectangular_count_transfer.md#a-permutation-estimate) gives at least \(r^{tb}\exp(-O_t(b))\) valid assignments.

These choices are independent across different members of \(\mathcal F\). Two columns using different members can share at most one row. Three columns using three different members cannot form a triangle, since that would give a triangle at three different group indices. If two use one member and the third a different member, the third can meet the first two only in their one possible common group with it. The third column has just one row there, so the two intersection rows could not be distinct. This checks all four- and six-cycle conditions.

There is enough capacity to assign every column while retaining at least \(|\mathcal F|/2\) choices at each step. In fact
\[
 \frac{|\mathcal F|r^{3/2}}{m}
   \gg \frac{(h')^{3/2}\sqrt B}{m}
                   \exp(-c_t\sqrt{\log B})
   \gg \exp\left((C_t/2-3/2)\sqrt L
                          -c_t\sqrt{L+C_t\sqrt L+1}\right).
\]
Here \(m\le h^{3/2}\sqrt Y\). Since \(L\ge1\), the last bound can be made uniformly larger than \(4/c'_t\) by choosing \(C_t\) sufficiently large. Thus fewer than half of the members can be full at any stage for large \(h\).

Every assignment determines which groups were used by each column. Multiplying the counts gives a logarithm at least
\[
 n\left(\log(|\mathcal F|/2)+t\log r-O_t(1)\right)
 \ \ge\ n\left(t\log h-(t-2)\log Y-O_t(\sqrt L)\right).
\]
This proves (5).

## Recovering the lower bounds

For \(0\le k\le2m\), prescribe \(\lfloor k/2\rfloor\) double columns and, if needed, a single singleton. Choose the doubles without repetition across a balanced cut, in their specified positions. Since \(m=o(h^2)\), this gives \(\log A_k\ge k\log h-O(m)\), which proves the lower bound of (1) there.

For \(0\le s\le m\), use a pool of \(\lfloor h e^{-\sqrt L}\rfloor\) rows for \(s\) prescribed triples, by (5). On the remaining rows use a balanced cut and choose \(m-s\) different pairs in their prescribed columns. No incidence cycle can use both pools. If \(Y\to\infty\), the cut supplies \((1-o(1))h^2/4\) pairs, and \(m=o(h^2)\). The pair choices therefore contribute
\((m-s)(2\log h-\log4)-o(m)\) to the logarithm. Adding (5) for the triples gives
\[
             \log A_{2m+s}\ge (2m+s)\log h-m\log4
                             -s\log Y-O(s\sqrt L)-o(m).
\]
For bounded \(Y\) the cut still has \(\gg h^2\) pairs, giving the required lower bound in (1).

For \(s>m\), prescribe columns of sizes \(\lfloor k/m\rfloor\) and \(\lceil k/m\rceil\) with total size \(k\). Use disjoint half pools of rows for the two sizes. Both are bounded in terms of \(C\) and at least three, so (5) gives
\[
                 \log A_k\ge k\log h-(k-2m)\log Y-O_C(m\sqrt L).
\]
Here \(m\le s\), so this suffices for (2) as well. Combining these lower bounds with (4) and the count transfer proves both assertions.

For a fixed \(t\ge3\) the same proof, keeping every column of size \(t\), gives
\[
  \log D_t(h,m)=tm\log h-(t-2)m\log Y+O_t(m\sqrt L)
\]
for the count \(D_t\) of such valid boards. The upper bound follows from (1), and (5) together with [the fixed-column-size transfer](rectangular_count_transfer.md) gives the lower bound.

The argument controls counts at every fixed multiple of the width. The factor \(k/m\) can itself grow at an optimum. The constants used in (6) and in the small-block occupancy estimate depend on \(t\), so passing to unbounded \(t\) requires additional estimates.
