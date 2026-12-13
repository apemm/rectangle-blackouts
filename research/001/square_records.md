# The cost of prescribing many black points on a square

Write \(N=n^2,\ L=\log n,\ K_0=n^{6/5}L^{-2/5}\), and let \(J_k=\log\binom Nk-\log V_k\) be the deficit in the number of valid \(k\)-sets, as in [the first square count](square_counts.md). We take \(J_k=+\infty\) when \(V_k=0\).

**Theorem.** There is an absolute \(c>0\) such that for every \(K_0\le k\le N\), for large \(n\),
\[
                  J_k\ge c k\min(k/K_0,\log n).                 \tag{1}
\]
If \(k/(K_0\log n)\to\infty\), then
\[
        J_k\ge k\min\left(\tfrac12\log k,\tfrac23\log n\right)
                         -o(k\log n).                           \tag{2}
\]
For example, if \(k=n^{\beta+o(1)}\) with \(6/5<\beta\le4/3\), the number of valid sets is at most
\[
               \exp\big((2-3\beta/2+o(1)) k\log n\big).
\]
At the upper exponent this estimate only saves the leading logarithm. It gives no upper bound on \(k\) there. At sizes just above \(K_0\), (1) gives the lower estimate in (3) of the first count.

## Triangles in an arbitrary set

Fix \(0<\eta<1/100\). Constants in this proof may depend on \(\eta\). Let \(B\) be an arbitrary set of \(m=\alpha N\) grid points, with
\[
                     n^{-2/3+\eta}\le\alpha\le1 .
\]
We first construct many right triangles in \(B\) completing to a rectangle in the square. We use the nearest neighbor choice on lines, at a range of directions selected to keep the number of triangles through any two corners small. The fourth corner \(W\) can belong to \(B\).

Partition each coordinate into two consecutive intervals of sizes differing by at most one. Retain a quadrant containing at least \(m/4\) points, rotating it to lie in \([1,\lceil n/2\rceil]^2\). For each coprime pair \(i,j>0\) with
\[
             \alpha n^{1-\eta}\le r=i+j\le \alpha n^{1-\eta/2}
\]
take \(u=(i,j),\ v=(-j,i)\). At every pivot in the retained set take the first
\[
                     d=\left\lfloor\frac{\alpha n}{100r}\right\rfloor
\]
other retained points forward along \(u\), and the first \(d\) forward along \(v\). Use all \(d^2\) combinations if both lists are full, and none otherwise. The fourth corner lies in the original square. Its horizontal coordinate is between the two endpoints' horizontal coordinates, and its vertical coordinate is bounded above by \(2\lceil n/2\rceil-1\) and below by the pivot height.

There are at most \(2nr\) lines of either direction meeting the quadrant, by the range of the corresponding integral normal coordinate. Thus at most \(4nrd\le m/25\) retained points lack a full list. We have \(d\asymp\alpha n/r\) uniformly. At any dyadic scale \([R,2R)\) in the displayed interval, \(\gg R^2\) directions occur. Indeed one can take \(i,j\in[R/2,R)\) and discard the pairs with a common divisor by the union bound and \(\sum_{a\ge2}1/a^2<1\). There are \(\gg_\eta L\) full scales. Each triangle has a unique pivot and direction pair. Putting
\[
                        P=\alpha^2 n^2 L,\qquad F=\alpha P ,
\]
the family of triangles therefore has \(\gg_\eta mP\) members.

Two further properties will be useful.

1. A given private point occurs in \(O_\eta(P)\) triangles. At a fixed direction it is the pivot at most \(d^2\) times. As either endpoint it has at most \(d\) possible pivots, with \(d\) opposite choices. Sum over the same scales.
2. Two specified grid points occur as corners in \(O_\eta(n^\eta)\) of these completed triangles. This includes a specified completion \(W\) and one private point. For opposite corners, the other diagonal has the same midpoint and the same length. The sum of two squares formula and divisor bound give \(n^{o(1)}\) possibilities. For adjacent corners their direction determines the two primitive directions up to boundedly many orientations. If both are private, they include the pivot, with at most \(d\) choices on the other arm. If they are \(W\) and a private point \(Q\), the pivot is among at most \(d\) predecessors of \(Q\) on the perpendicular line, and the rectangle then follows. Here \(d\le n^\eta\).

The second estimate concerns the selected family. Unrestricted rectangles through a prescribed side could give order \(n\) possibilities.

## Many comparisons with bounded degrees

We use only comparisons of two triangles with the same completion and disjoint private triples. Take a sufficiently small constant \(c_1(\eta)>0\), put \(b=\lfloor c_1 F\rfloor\), and retain those completions with at least \(4b\) triangles. The losses are at most \(4bN\le4c_1 mP\), so \(\gg_\eta mP\) triangles remain. Also \(F\ge n^{3\eta}L\), hence \(b\gg n^\eta\) with ratio tending to infinity.

At each retained completion use its triangles as vertices, joining two if their private triples are disjoint. A vertex misses only \(O_\eta(n^\eta)\) other vertices by property 2. Select greedily a maximal collection of pairs in this graph with degrees at most \(b\). If \(t\) triangles occur at this completion, fewer than \(b+O_\eta(n^\eta)+1\) have final degree less than \(b\), since any two such vertices must already be joined or forbidden. So we obtain \(\gg tb\) pairs.

Each chosen pair supplies an edge on six private points. We keep multiplicities, obtaining a six-uniform multihypergraph \(H\) on \(B\). Every valid blackout contained in \(B\) is independent in \(H\), since the two rectangles in a pair would give the same visible set. We have
\[
 \begin{split}
 |H|&\gg_\eta m PF,\qquad \Delta_1(H)\ll_\eta PF,\\
 \Delta_2(H)&\ll_\eta n^\eta P,\qquad
 \Delta_3(H)\ll_\eta F,\qquad
 \Delta_4(H)\ll_\eta n^\eta,\qquad
 \Delta_5(H)+\Delta_6(H)\ll 1.                                \tag{3}
 \end{split}
\]
Here \(\Delta_s\) is the maximum number of edges containing \(s\) prescribed points. The first line follows from property 1 and the degree bound \(b\) on each triangle. For two points on one triple, property 2 gives \(O_\eta(n^\eta b)\) comparisons. On opposite triples choose the first triangle through its point in \(O_\eta(P)\) ways, then apply property 2 with the other point and the now known completion. For three points on a single triple there are at most \(b\) choices. A split of two and one costs \(O_\eta(n^{2\eta})\) by two uses of property 2. For four points split as two and two the first triangle fixes the completion, which determines the second rectangle with its two given points. For three and one the first triangle is fixed, and property 2 applies to the second. For at least five points each assignment to triples determines both rectangles.

## Recording an independent set

Use the [elementary reduction for independent sets](arbitrary_cut_containers.md#a-small-record-that-determines-a-container). It applies to arbitrary fixed rank. Indeed, although the cited statement stops at rank four, the induction there uses at each rank only \(a=2^{-r-3}\), the inequalities
\[
               2^{r-1}a\le 1/4,\quad
               (2a+1)\kappa_r\le1/8,\quad
               \kappa_r\le a\kappa_{r-1}/2
\]
and the recursion \(C_r=C_{r-1}+2a+1\). The same choices give ranks five and six. Thus if \(|H|\ge c_0 mD\), \(\Delta_j(H)\le D\tau^{j-1}\), \(m\tau\ge1\), and \(\tau\) is small enough depending on \(c_0>0\), membership queries to an independent set allow us to remove a fixed fraction of \(B\) outside that set with \(O(m\tau)\) affirmative answers.

Take
\[
   \alpha_0=n^{-3/5+\eta},\qquad
   D=C_\eta PF,\qquad
   \tau=\frac{K_0}{\alpha N}
                 \max\{1,(\alpha_0/\alpha)^2\}.
\]
We have \(m\tau\ge K_0\) and \(\tau\le n^{-\eta}L^{-2/5}\) uniformly. For the two-point bound in (3),
\[
      \frac{D\tau}{n^\eta P}
       = C_\eta\,n^{6/5-\eta} L^{3/5}
                         \max\{\alpha^2,\alpha_0^2\}\to\infty.
\]
For the other bounds it suffices to use just \(\tau\ge K_0/(\alpha N)\). This gives
\[
 \frac{D\tau^2}{F}\ge C_\eta n^{2/5}L^{1/5},\qquad
 D\tau^3\ge C_\eta\alpha^2 n^{8/5} L^{4/5}\gg n^\eta,\qquad
 D\tau^5\ge C_\eta .
\]
Choose the constant \(C_\eta\) large, then \(c_0=c_0(\eta)\) small, and apply the reduction.

Fix a target density \(\zeta\in[n^{-2/3+\eta},1)\) and start with the whole grid. At each step make the choices in the construction deterministic. While the density exceeds \(\zeta\), remove the excluded points and repeat on the new set. With a bounded number of steps in each dyadic density interval, the total number of affirmative answers is bounded by
\[
         s_0=C'_\eta K_0
              \left(\log(2/\zeta)+(\alpha_0/\zeta)^2\right) .     \tag{4}
\]
The first term counts all density scales. The second follows by summing a geometric progression on the scales below \(\alpha_0\). Record only the set of points queried affirmatively. It suffices to replay the whole process because a queried point is in the independent set exactly when recorded. The argument also works if a point is queried more than once. The original independent set lies in the final set of at most \(\zeta N\) points.

For a valid \(k\)-set with a record of size \(s\), its record is part of the \(k\)-set. Once chosen it leaves at most \(\binom{\lfloor\zeta N\rfloor}{k-s}\) ways to complete the set. If \(s_0\le k\), it follows that
\[
 \frac{V_k}{\binom Nk}\le
    \sum_{s\le s_0}\binom ks
          \frac{\binom{\lfloor\zeta N\rfloor}{k-s}}
               {\binom{N-s}{k-s}}
      \le\sum_{s\le s_0}\binom ks (2\zeta)^{k-s},                \tag{5}
\]
since \(s_0=o(N)\) by (4). The last inequality follows by multiplying the factors in the quotient, with a zero numerator when the final set is too small.

## Choosing the density

For (1), fix \(\eta=1/200\) and take
\[
           \zeta=\exp(-a\min(k/K_0,L))
\]
with an absolute \(a>0\) sufficiently small. Then \(\zeta\ge\alpha_0\), and (4) gives \(s_0\le k/4\) once \(k/K_0\) exceeds a sufficiently large absolute constant. Increasing this constant further ensures \(\log(1/\zeta)\ge8\). The right side of (5) is at most \(2^k(2\zeta)^{3k/4}\), giving (1). For the bounded range of \(k/K_0\ge1\), use monotonicity and \(J_{\lceil K_0\rceil}\gg K_0\) from [the product probability argument](square_counts.md#the-probability-at-prescribed-sizes).

For (2), let \(k/(K_0 L)\to\infty\). Fix any \(0<\eta<1/100\) and take
\[
           \zeta=\max\{n^{-2/3+\eta},
                         \alpha_0\sqrt{K_0 L/k}\}.
\]
Now \(s_0=O_\eta(K_0 L+k/L)=o(k)\). Equation (5) gives \(J_k\ge k\log(1/\zeta)-o_\eta(kL)\). In the second entry in the maximum,
\[
         \alpha_0\sqrt{K_0 L/k}=n^\eta L^{3/10} k^{-1/2}.
\]
It follows that
\[
   J_k\ge k\min\left(\tfrac23 L,\tfrac12\log k\right)
                -\eta kL-o_\eta(kL).
\]
Since \(\eta\) was arbitrary, this proves (2).
