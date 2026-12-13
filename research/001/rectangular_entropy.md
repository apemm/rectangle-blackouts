# Counts by size on the two sides of width \(h^{3/2}\)

Write \(V_k=V_k(h,m)\) for the number of labeled valid blackouts of size \(k\) and \(A_k\) for the count with only the axis tests. Put \(H=\log(2h)\). The logarithms below are natural.

**Theorem.** As \(h\to\infty\), the following formulas hold uniformly in the indicated integer sizes. Each remains true with \(A_k\) in place of \(V_k\).
\[
\begin{array}{ll}
 \log V_k=\log\binom{hm}{k}+o(m)
   & h\le m=o(h^{3/2}),\quad 0\le k\le C m,\\[3pt]
 \log V_k=k\log(h/2)+\log\binom{2m}{k}+o(m)
   & h^{3/2}=o(m),\quad m=o(h^2/H^2),\quad 0\le k\le 2m .
\end{array}                                                     \tag{1}
\]
Here \(C\) can be any fixed positive constant. In the second width range, for each fixed \(\delta>0\) and \(B>0\), eventually
\[
                       V_k\le A_k\le h^k \exp(-Bm)
                         \quad(k\ge(2+\delta)m).                \tag{2}
\]
The upper bound (2) does not imply that these sizes are impossible.

In particular throughout \(h\le m=o(h^2/H^2)\), including \(m\asymp h^{3/2}\),
\[
                    \log V_k=\log A_k+o(m)\qquad(0\le k\le2m).
\]
Indeed [the count transfer](rectangular_count_transfer.md) gives this through \(m\le h^{7/4}\), and the second formula in (1) gives the rest. This consequence retains the order-\(m\) term even at the transition, though it does not evaluate the axis count there.

For each fixed \(\lambda>0\) the sum over **all** sizes satisfies
\[
 \frac1m\log\sum_{k=0}^{hm}V_k(\lambda/h)^k\longrightarrow
 \begin{cases}
   \lambda,&h\le m=o(h^{3/2}),\\
   2\log(1+\lambda/2),&h^{3/2}=o(m),\quad m=o(h^2/H^2).
 \end{cases}                                                    \tag{3}
\]
We also give the first correction in part of the shorter range.

## Shorter widths

Use \(k\) labeled slots and a uniform injection of them into the \(hm\) grid points. A prescribed set of \(j\) distinct points is selected with probability \((k)_j/(hm)_j\), where the subscript denotes the falling factorial. Take as bad supports the axis four- and six-cycles, together with the [geometric four- and six-point supports](axis_transference.md#which-supports-must-we-remove). This suffices by the [segment characterization](segment_class_optimization.md) and the [axis criterion](../../papers/extremal/sections/sec2_prelim.tex). Repeated exclusions may be removed.

For clarity the required counts are as follows. There are \(\binom h2\binom m2\) axis four-cycles and \((h)_3(m)_3/6\) axis six-cycles. The latter are obtained by listing the alternating vertices in cyclic order starting at a row, with three choices of first row and two directions. The geometric four-point supports number \(O(m^2 h^2 H+mh^{3+o(1)})\) and the geometric six-point supports number \(O(m^2 h^4 H^2)\) by (4) of [the transference estimate](axis_transference.md). For either geometric count the number of supports using any given column is at most a constant times the same bound divided by \(m\). Normalize each support to have leftmost column zero. Each normalized support has at least \(m\) translates on the grid of width \(2m\), and at most six translates using the given column. The axis counts have this per-column bound by symmetry.

Expand each bad event as a disjoint union of assignments of specific slots to the indicated points. Join assignments sharing a slot or a grid point. The total sum of assignment probabilities, counting occurrences, is at most
\[
 O_C\left(\frac{m^3}{h^3}+\frac{m^2 H^2}{h^2}
                       +m h^{-1+o(1)}\right)=o(m)               \tag{4}
\]
when \(k\le Cm\), \(m=o(h^{3/2})\). In fact this bound has the additional factor \(O_C(k/m)\), by retaining one factor of \(k/m\) when using \((k)_j/(hm)_j\le(k/(hm))^j\). Thus the sum at a fixed slot is \(o(1)\) by symmetry, since each assignment uses at most six slots. The sum at a fixed point is also \(o(1)\) by the per-column bound. For \(k=0\) nothing needs checking.

By [the permutation estimate](rectangular_count_transfer.md#a-permutation-estimate), the probability of no occurrence is at least \(\exp(-o(m))\). More precisely, if \(\mu_0\) is the total sum of the probabilities, the lower bound is \(\exp(-(1+o(1))\mu_0)\). The conditional occurrence probabilities in that argument are at most \(1+o(1)\) times the original probabilities because the maximum sum of neighbor probabilities tends to zero. The unordered set chosen by the injection is uniform. Since \(V_k\le A_k\le\binom{hm}{k}\), this proves the first part of (1).

### The first correction from the six-cycles

Suppose now \(h^{1+\epsilon}\le m=o(h^{3/2})\) for fixed \(\epsilon>0\) and \(k/m\to t\in(0,\infty)\). Then
\[
             \log V_k=\log\binom{hm}{k}
                    -\left(\frac{t^6}6+o(1)\right)\frac{m^3}{h^3}.
                                                               \tag{5}
\]
The same holds for \(A_k\). The mean number of axis six-cycles is
\[
       \mu=\frac{(h)_3(m)_3}{6}\frac{(k)_6}{(hm)_6}
                        \sim\frac{t^6m^3}{6h^3}.
\]
The other terms in (4) are \(o(\mu)\). This gives the lower bound just proved with the sharper exponent.

For the upper bound choose each point independently with probability \(p=(1-k^{-1/3})k/(hm)\). The resulting size is at most \(k\) with probability tending to one by the variance bound. The probability of avoiding all six-cycles is nonincreasing in the fixed sample size, by restricting a uniform ordering of the points to its initial segments. Thus the probability of avoidance at size \(k\) is at most \(1+o(1)\) times that in the independent model.

In the independent model the sum of six-cycle probabilities is \((1+o(1))\mu\). For a fixed six-cycle \(E\), condition on its occurrence. Another six-cycle sharing \(j\ge1\) edges but distinct from it meets it on a proper subforest of \(E\). If the shared edges occupy \(a\) rows and \(b\) columns, then \(a+b\ge j+1\). For each of the boundedly many overlap types, the conditional sum of probabilities is at most
\[
       O(h^{3-a}m^{3-b}p^{6-j})
          \ll h^{-1}(m/h)^{3-b}\le m^2/h^3=o(1).
\]
Indeed at most \(3-a\) rows and \(3-b\) columns remain to be specified. One may group by the exact shared edge set, allowing shared vertices in addition.

Order the six-cycle events. The probability of \(E\) given avoidance of earlier events sharing no edge with \(E\) is its original probability. Under this conditioning the probability of \(E\) together with a neighboring event is at most \(1+o(1)\) times its original value. To see this, first condition on avoiding events disjoint from their union, then use the conditional avoidance bound of the permutation estimate for the remaining earlier events. Here the variables are independent, and the neighbor sum at every event is \(o(1)\) by the preceding calculation. Subtract the probabilities of these intersections and divide by the conditional probability of avoiding the earlier neighbors of \(E\), which is at most one. Thus each successive conditional occurrence probability is at least \((1-o(1))p^6\). Multiplying the avoidance factors yields the required upper bound \(\exp(-(1-o(1))\mu)\).

## Longer widths

For the lower bound, prescribe the column sizes arbitrarily from \(\{0,1,2\}\). Choose the singleton rows independently from all \(h\) rows and the pairs independently across one fixed balanced bipartition. Write \(q=\lfloor h^2/4\rfloor\). Every axis failure would require a repeated pair, since the pair graph is bipartite. Each geometric \(j\)-point support occurs with probability \(O(h^{-j})\), allowing a zero probability if the column sizes are too small. By the same per-column estimates the sum of event probabilities involving a fixed column is
\[
                 O\left(\frac{m H^2}{h^2}+h^{-1+o(1)}\right)=o(1),
\]
including the \(O(m/h^2)\) cost of repeated pairs. The independent-variable version of the avoidance bound now gives probability at least \(\exp(-o(m))\), uniformly in the prescribed sizes. The numbers of assignments before this test multiply over columns. Summing over size lists gives
\[
 V_k\ge \exp(-o(m))[x^k](1+hx+qx^2)^m
       \ge \exp(-o(m))(h/2)^k\binom{2m}{k},\qquad 0\le k\le2m.
                                                               \tag{6}
\]
For the second step compare coefficients with \((1+(h/2)x)^{2m}\). Rounding \(h^2/4\) down loses at most a factor \((1-h^{-2})^m\).

For the upper bound we must justify dropping columns of size larger than two. We first count ordered lists of \(s\) triples on \(h\) rows with no repeated pair and no triangle of row pairs belonging to three different triples. Such lists arise by choosing three points of each column of size at least three in an axis-valid board. The graph formed by their row pairs has each edge in exactly one triangle. Indeed if two pairs of a triangle come from one triple, that triple contains the third pair as well.

### Recording the triangles that are allowed

Fix \(\xi>0\). For \(s\le m\) the number of these lists is at most
\[
                         h^{3s}\xi^s \exp(o_\xi(m))              \tag{7}
\]
when \(h^{3/2}=o(m)\). Here \(\xi\) can be any sufficiently small fixed constant. This adapts [the triangle-free fingerprint calculation](rectangular_count_transfer.md). We give the details since allowing the designated triangles changes what has to be recorded.

Write \(I\) for the graph of pairs from the list. Start with all possible pairs \(U\) and an empty graph \(J\) on \(U\). Two adjacent pairs in \(J\) cannot both be in \(I\). While \(U\) contains more than \(\xi h^3\) triangles, choose a queried pair \(v\) by the following rule. If some degree in \(J\) is at least \(\lceil\sqrt h\rceil\), choose a pair of maximum such degree. Otherwise choose a pair on the most triangles of \(U\). Use fixed tie breaking.

Discard \(v\). If \(v\in I\), record its whole owner triple and the position of that triple in the list. In the high-degree case discard all its neighbors in \(J\) as well. In the other case add a \(J\)-edge between the other two pairs of every triangle of \(U\) through \(v\) just before its deletion, **except** for the owner triple. If \(v\notin I\) do neither extra step. Drop all \(J\)-edges at discarded vertices. The exception preserves the asserted incompatibility in \(J\), since \(v\) belongs to just its owner triangle in \(I\).

At most \(O(h^{3/2})\) queries in the high-degree case produce records. Each positive query in the other case adds \(\gg_\xi h\) fresh edges to \(J\) by averaging the triangle incidences and subtracting at most one. Each insertion is a matching, since for a fixed \(v\) a second pair determines the third pair. Further, two given pairs determine the only \(v\) that could insert their \(J\)-edge. Thus the maximum degree in \(J\) stays at most \(\lceil\sqrt h\rceil\), and at most \(O(h^{5/2})\) edges are ever added by charging each to its first discarded endpoint or counting it at the end. The number of different recorded positions is at most \(C_\xi h^{3/2}\).

The recorded triples and positions suffice for replay. Every positive query belongs to a recorded triple, and every pair from such a triple lies in \(I\). This determines each answer, including the exception in the insertion step. An unrecorded triple has all three pairs in the final \(U\), since no discarded neighbor belongs to \(I\). Hence there are at most \(\xi h^3\) choices for each unrecorded position. The bound is
\[
           \sum_{j\le C_\xi h^{3/2}}
               \binom{s}{j}h^{3j}(\xi h^3)^{s-j}
                \le h^{3s}\xi^s\exp(o_\xi(m)).
\]
Indeed \(s\le m\) and the summation ends at \(o_\xi(m)\), proving (7).

### Few points in large columns

Fix \(\eta>0\) and let \(l\) be the number of points in columns of size at least three. For each \(B>0\), uniformly in \(k\), the number of axis-valid boards with \(l\ge\eta m\) is at most
\[
                              h^k e^{-Bm}                       \tag{8}
\]
for all sufficiently large grids in this range. To see this, let \(s\) be the number of these columns and choose a small constant \(\sigma>0\).

If \(s\le\sigma m\), first specify these columns in at most \(2^m\) ways. For a given \(l\) the count is at most
\[
    2^m\binom{sh}{l}\binom{mh}{k-l}
        \le 2^m h^k(e\sigma/\eta)^l e^m.
\]
We used \(\binom{mh}{a}h^{-a}\le(1+1/h)^{mh}\le e^m\). Taking \(\sigma\) sufficiently small in terms of \(\eta,B\) gives the desired exponential saving.

If \(s>\sigma m\), record three points of each such column. Their lists satisfy (7), and we can choose all remaining points arbitrarily. Thus the bound for a given \(s\) is at most
\[
    2^m h^{3s}\xi^s\exp(o_\xi(m))\binom{hm}{k-3s}
          \le h^k \exp((1+\log 2)m+o_\xi(m))\xi^{\sigma m}.
\]
Now take \(\xi>0\) sufficiently small depending on \(\sigma,B\). There are only polynomially many choices of \(l,s\), absorbed by choosing both savings with room to spare. This proves (8). For \(k\ge(2+\delta)m\) we have \(l\ge\delta m\), giving (2).

### Counting the remaining columns

Suppose \(l<\eta m\). Choose the \(l\) points of the large columns arbitrarily. For an upper bound use all \(m\) positions again for the remaining empty, singleton and double columns. The row pairs of the doubles are distinct and form a triangle-free graph. For any \(d\le m\) prescribed double positions the number of ordered lists of these pairs is at most
\[
                       (q+\xi h^2)^d\exp(o_\xi(m)) .
\]
This is the triangle-free calculation in [the counting note](rectangular_count_transfer.md), with the denominator \(m\) used in bounding the logarithmic error even when \(d\) is small. In detail, at most \(C_\xi h^{3/2}\) positions are recorded, so the excess factor is bounded by
\(\sum_{j\le C_\xi h^{3/2}}\binom mj (\binom h2/(q+\xi h^2))^j=\exp(o_\xi(m))\).

For fixed \(l\) this yields the bound
\[
\begin{aligned}
 &\binom{hm}{l}\exp(o_\xi(m))
       [x^{k-l}](1+hx+(q+\xi h^2)x^2)^m\\
 &\hspace{15mm}\le
  \binom{hm}{l}\exp(4\xi m+o_\xi(m))
                       (h/2)^{k-l}\binom{2m}{k-l}.
\end{aligned}
\]
For \(0\le l\le k\le2m\) one has
\(\binom{2m}{k-l}/\binom{2m}{k}\le \binom{2m}{l}\) by counting nested subsets. The remaining factors after division by \((h/2)^k\binom{2m}{k}\) thus have logarithm at most
\[
               4\xi m+O(\eta\log(2/\eta)m)+o_\xi(m).
\]
Summing over \(l\) costs \(o(m)\) in the logarithm. The bound (8) with \(B=4\) is negligible here, since \(2^{-k}\binom{2m}k\ge 4^{-m}\). Letting \(\xi,\eta\) tend to zero proves the second estimate of (1) together with (6).

## Summing over all sizes

For the shorter range the unrestricted sum is \((1+\lambda/h)^{hm}=\exp(\lambda m+o(m))\). After normalization its coefficients at \(k\) have the binomial distribution of mean \(\lambda m/(1+\lambda/h)\). For any fixed \(C>\lambda\), the sizes \(k\le Cm\) account for a fraction tending to one by the variance bound. The first part of (1) gives the matching lower bound after the validity tests.

For the longer range, summing (6) gives the lower bound \((1+\lambda/2)^{2m}\exp(-o(m))\). To upper bound the full sum, including \(k>2m\), first take a sufficiently large fixed \(C>e\lambda\). The unrestricted contribution from \(k>Cm\) is at most \(\sum_{k>Cm}(e\lambda/C)^k\). For \(k\le Cm\) we can discard the terms with \(l\ge\eta m\) using (8) with \(B>C\log(1+\lambda)+1\). The remaining terms are bounded by the unrestricted product from the double-column estimate and the sum over \(l<\eta m\). More explicitly the upper bound is
\[
 \exp(o_\xi(m))
 \left(1+\lambda+(q/h^2+\xi)\lambda^2\right)^m
 \sum_{l<\eta m}\binom{hm}{l}(\lambda/h)^l .
\]
The last factor has logarithm \(O_\lambda(\eta\log(2/\eta)m)+o(m)\) as \(\eta\) decreases to zero. Letting \(\xi,\eta\) tend to zero gives (3).

In the probability distribution proportional to \((\lambda/h)^{|S|}\) on valid blackouts, (3) also gives concentration of \(|S|/m\) around \(\lambda\) in the shorter range and \(2\lambda/(2+\lambda)\) in the longer one. Indeed apply the exponential Markov bound at weights \(\lambda e^u/h\) for both signs of a small fixed \(u\). The derivative at zero of the corresponding limit for the logarithm of the moment generating function divided by \(m\) is precisely the claimed center, giving exponential decay for every fixed positive deviation.

These formulas concern counts at prescribed sizes and at fixed normalized weights. The error bounds do not permit taking \(\lambda\to\infty\) with the dimensions to recover the count at the maximum size.
