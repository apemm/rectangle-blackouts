# Counting square blackouts up to the construction scale

Write \(V_k=V_k(n,n)\) for the number of labeled valid blackouts of size \(k\) on the \(n\)-by-\(n\) grid. We count all Euclidean rectangles. Let
\[
 N=n^2,\qquad L=\log n,\qquad
 K_0=n^{6/5}L^{-2/5},\qquad K_1=n^{6/5}L^{-1/5},
 \qquad J_k=\log\binom Nk-\log V_k .
\]
A zero count has infinite deficit \(J_k\). The deficit is the negative log probability that a uniformly chosen \(k\)-set is valid. Here and below all asymptotics are as \(n\to\infty\).

**Theorem.** Let \(M_4,M_6\) be the numbers of distinct four- and six-point obstructions specified below. We have
\[
             M_4\asymp n^4 L^3,\qquad M_6\asymp n^6 L^2 .         \tag{1}
\]
For \(k\to\infty,\ k=o(K_0)\),
\[
        J_k=(1+o(1))\left(M_4(k/N)^4+M_6(k/N)^6\right).          \tag{2}
\]
For absolute positive constants \(c,C\) and \(K_0\le k\le cK_1\),
\[
             c\,k(k/K_0)\le J_k\le C\,k(k/K_0)^5 .               \tag{3}
\]
Consequently for \(1\le k=o(K_1)\),
\[
                        \log V_k\sim \log\binom Nk .
\]
The whole range \(k\le c K_1\) is attainable, giving another proof of the known lower bound at the square. The lower bound in (3) follows from [a separate square container estimate](square_records.md), which continues above this range of sizes. The upper estimate on \(J_k\) counts many different constructions by thinning random sets. The counts do not identify the largest \(k\) for which \(V_k>0\).

For example, almost every \(k\)-set is valid when \(k=o(n/L^{3/4})\), and the valid proportion tends to zero when \(k/(n/L^{3/4})\to\infty\). At \(k=\lfloor t n/L^{3/4}\rfloor\) for any fixed \(t>0\) the proportion is \(\exp(-t^4 M_4/(n^4L^3)+o(1))\). These follow from (1), (2), and monotonicity of the probability by deleting uniformly chosen points. The six-point term first becomes comparable to the four-point term at \(k\asymp n\sqrt L\).

## The two hypergraphs

For \(n\ge4\) form two simple hypergraphs on the \(N\) points.

* \(H_4\) contains the corner set of every rectangle and the four private points in every mixed comparison. The two common points are a side of one rectangle and a diagonal of the other.
* \(H_6\) contains the six private points in every comparison of two rectangles with one common point.

Set \(M_j=|H_j|\), merging duplicate descriptions. Validity is equivalent to independence in both graphs. Indeed, no fully hidden rectangle can occur on a valid square of this size. For a tilted rectangle this is the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex). For an axis rectangle, take the two rectangles formed by its columns, a third row and each of its two rows. Their symmetric difference is the original rectangle. Private points of a comparison cannot all be black. Conversely, for a pair sharing two corners in the same role the private points themselves form a rectangle. A collision between disjoint rectangles requires both hidden, and all other collisions are covered by the listed tests. See also [the square deletion argument](../../jis/sections/appC_square.tex).

Let \(\Delta_s(H)\) denote the maximum number of edges containing any fixed \(s\) points. We use
\[
\begin{array}{c|ccccc}
 &1&2&3&4&5\\ \hline
 H_4&O(n^2 L^3)& n^{1+o(1)}& O(1)&1&\\
 H_6&O(n^4 L^2)& O(n^3 L)& O(n^2 L)& O(n)&O(1).
\end{array}                                                     \tag{4}
\]
We justify these bounds and (1) together.

### The six-point events

A given corner lies in \(O(n^2L)\) rectangles by summing \(O((n/d)^2)\) leg choices over \(O(d)\) primitive directions of sup norm \(d\). Two prescribed points lie in \(O(n)\) rectangles, by perpendicular translation of a side or the circle on a diameter. Three determine the rectangle. For one pinned private point, first choose its rectangle and the common point, then the other rectangle. The same calculation for two or three pinned points on one private triple gives the corresponding bounds in (4). For one on each triple, fix the rectangle through the first, hence the shared vertex, and use the two-point bound on the second. For two pins on the first and one on the second we similarly get \(O(n^2)\). With two pins on each, the first pins give \(O(n)\) rectangles, then the common vertex fixes the remaining rectangle. Three on one triple determine its common vertex, leaving the pertinent bound for the other. This proves the row of (4) for \(H_6\), and \(M_6\ll n^6L^2\).

For the lower bound take the common point in the middle third in both coordinates. At each dyadic \(d\le n/100\) there are \(\gg d^2\) primitive positive directions \((i,j)\) with \(d\le i,j<2d\) for large \(d\), by the union bound over common divisors. Use legs \(a(i,j), b(-j,i)\) with positive \(a,b\le n/(20d)\). There are \(\gg n^2 L\) rectangles through this point. For any first rectangle, only \(O(n)\) of the second rectangles share another vertex. Any six private points have at most ten descriptions by an unordered division into two triples, since each triple determines its fourth point. This gives \(M_6\gg n^6L^2\).

### The four-point events

Use \(A(m)=r_2(m)/4\), where \(r_2\) counts signed ordered representations by two squares. For represented numbers,
\[
                 A(m)=\prod_{p\equiv1\bmod 4}(1+v_p(m)).
\]
For odd \(d\) write \(\rho(d)\) for the number of square roots of \(-1\bmod d\), including \(\rho(1)=1\), and set \(\rho(d)=0\) for even \(d\). We use the elementary estimates of [the phase calculation](phase_cost_comparison.md#arithmetic-for-the-mixed-comparisons),
\[
 \sum_{d\le X}\rho(d)/d=\pi^{-1}\log X+O(1),\qquad
 \sum_{g\le X} A(g^2)\ll X\log(2X),\qquad
 \sum_{\substack{i,j\le X\\(i,j)=1}}A(i^2+j^2)\ll X^2\log(2X).  \tag{5}
\]
Those estimates concern only the arithmetic of the vectors. No row coloring is imposed here.

Orient the black side \(U=g(i,j)\), where \((i,j)=1\), and let \(T=l(-j,i)\) be a nonzero translate to the common side. Write \(V\) for the private diameter of length \(|U|\) nonparallel to \(U\). Its center is the midpoint of the common side. At a given dyadic \(d\le n\), take \(\max(|i|,|j|)\in[d,2d)\), allowing the axes separately at \(d=1\). Both \(g\) and \(|l|\) are at most \(n/d\). The number of possible vectors \(V\) is at most \(4 A(g^2)A(i^2+j^2)\). By (5) the total number of mixed shapes up to translation at this scale is at most \(O(n^2\log(2d)\log(2n/d))\). Summing gives \(O(n^2L^3)\). A prescribed point fixes translation, proving the first bound of (4) for \(H_4\) and the upper bound of (1). The ordinary rectangles are within these bounds.

Three pinned points leave \(O(1)\) choices per assignment of their roles. If the side is specified, the diameter center lies on the perpendicular bisector of the side and a known circle. If the diameter is specified, with midpoint \(P\), a given endpoint \(Q\) of the side imposes \(U\cdot(P-Q)=|U|^2/2\) on a vector of known length. Two pins on the same chord leave \(n^{o(1)}\) vector choices and \(O(n)\) perpendicular translations. For pins on different chords use the [two-pin divisibility calculation](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation) after exchanging coordinates to make the pins' horizontal separation nonzero. The only additional case is a vertical side. Then \(T\) is horizontal. For each \(T\) the relation \(4U\cdot R=|2T-2R|^2>0\), where \(R\) is the difference of the pinned points, fixes \(U\) since the vertical component of \(R\) must be nonzero. This gives (4) also for the four-point events.

## A matching four-point count

Fix a dyadic \(R\in[n^{1/3},n^{1/2}]\) and put \(G=\lfloor n/(100R)\rfloor\). Take primitive \(i,j\in[R,2R)\), \(g=2s\) with \(1\le s\le G\), and \(1\le l\le G\). For every nonparallel \(V\) of the prescribed length its two coordinates are even since \(|U|^2\equiv0\bmod4\). Thus the common side and the private diameter have the same integral midpoint and the diameter endpoints are integral. Placing the first side endpoint in the middle third of the square keeps all six points inside. No endpoint of the private side belongs to the diameter since each is farther than \(|U|/2\) from the new midpoint. The two rectangles therefore share exactly the two required corners. The four private points have only bounded multiplicity since assigning them to their roles recovers \(U,T,V\). Their directions recover the dyadic scale. We prove
\[
       \sum_{\substack{R\le i,j<2R\\(i,j)=1}}\
       \sum_{1\le s\le G} A(s^2(i^2+j^2))
                         \gg R^2G L^2 .                         \tag{6}
\]
This gives \(\gg n^4L^2\) configurations at each scale after allowing \(l\) and translation, with the parallel choices negligible. There are \(\gg L\) scales, proving the claim.

Let \(Z=n^{1/100}\) and \(D=i^2+j^2\). A primitive sum of squares has no prime factor \(3\bmod4\), and at most one factor of two. Hence \(A(D)\) counts its odd divisors. Since \(A(s^2)=\sum_{e\mid s}\rho(e)\), the factorization in (5) implies
\[
     A(s^2D)\ \ge\
       \sum_{\substack{d\le Z,\ d\mid D\\d\ \mathrm{odd}}}
       \ \sum_{\substack{e\le Z,\ e\mid s\\(e,D)=1}}\rho(e).
\]
Indeed on primes of \(D\) retain just \(A(D)\), and use the other primes for the second sum.

Take coprime \(d,e\le Z\) with \(\rho(d)\rho(e)>0\). To count the primitive pairs, require \(i\) invertible modulo \(d\) and \(j/i\) a square root of minus one. Modulo each prime \(p\mid e\) require \(i^2+j^2\not\equiv0\). The fraction of residue pairs modulo \(de\) satisfying this is
\[
       \beta=\frac{\rho(d)}{d}\frac{\varphi(d)}{d}
                       \prod_{p\mid e}(1-1/p)^2 ,
\]
since the prohibited pairs at a split prime are two lines. No common divisor of \(i,j\) shares a prime with \(de\). There are at least \(c\beta R^2\) admissible primitive pairs, uniformly in \(d,e\). Indeed the unrestricted residue count is \(\beta R^2(1+o(1))\) by summing over residue classes. For each \(2\le a\le n^{1/20}\) coprime to \(de\), the corresponding count with \(a\mid i,j\) is at most \((1+o(1))\beta R^2/a^2\) uniformly, since \(a de/R=o(1)\). Summing costs at most \((3/4+o(1))\beta R^2\). The larger common divisors cost \(O(R^2n^{-1/20}+R\log R)=o(\beta R^2)\) even without the residue conditions. Indeed \(\varphi(d)/d\ge1/d\) and \(\prod_{p\mid e}(1-1/p)^2\ge e^{-2}\), so \(\beta\ge Z^{-4}\).

There are at least \(G/(2e)\) choices of \(s\). Thus it suffices to prove
\[
 \sum_{\substack{d,e\le Z\\(d,e)=1}}
      \frac{\rho(d)\rho(e)}{de}
          \frac{\varphi(d)}d\left(\frac{\varphi(e)}e\right)^2
                                      \gg \log^2 Z .
\]
Choose \(d,e\) independently with probabilities proportional to \(\rho(k)/k\) on \(1\le k\le Z\). Each prime \(p\) has probability at most \(2/p\) of dividing one draw, by \(\rho(pk)\le2\rho(k)\). Only primes \(1\bmod4\) occur. Hence
\[
            \Pr((d,e)>1)
             \le 4\sum_{j\ge1}(4j+1)^{-2}
             \le 4(1/25+1/20)<1/2.
\]
Also \(\mathbb E\sum_{p\mid de}1/p=O(1)\), so with positive absolute probability the draws are coprime and this sum is bounded. Both totient ratios are then bounded below by a positive constant. Now apply (5) to the normalizing factor. This proves (6).

## The probability at prescribed sizes

First choose each point independently with probability \(p=o(n^{-4/5}L^{-2/5})\). Put \(\mu=M_4p^4+M_6p^6\). We claim the probability of avoiding all edges is
\[
                         \exp(-(1+o(1))\mu).                    \tag{7}
\]
List the six-edges first and the four-edges next. Conditional on avoiding earlier edges, a given edge \(E\) appears with probability at most \(p^{|E|}\) by the elementary positive correlation of increasing events in a product law. For completeness this correlation follows by induction on the variables, first conditioning on the last one and then using the nonnegative covariance of two increasing functions on a two-point space.

For the converse first condition on the earlier avoidances whose vertices are disjoint from \(E\), and prescribe its points. No earlier edge is then completely prescribed by the order and simplicity of the lists. Earlier edges meeting \(E\) now have combined probability \(o(1)\) by (4). In detail the bound before imposing the disjoint avoidances is at most
\[
       \sum_{j=4,6}\sum_{s=1}^{j-1}
                   \binom{6}{s}\Delta_s(H_j)p^{j-s}=o(1).
\]
Conditioning on disjoint avoidances can only decrease each summand by the same correlation argument. Thus the probability of the edge after all preceding avoidances is at least \((1-o(1))p^{|E|}\), uniformly. Taking the product of sequential avoidance probabilities proves (7).

Now take \(p=k/N\) with \(k\to\infty,\ k=o(K_0)\), so \(\mu=o(k)\). If \(\mu\to0\), inclusion-exclusion through pairs gives the probability of a violation as \((1+o(1))\mu\) also at exactly \(k\) points. Indeed a fixed edge has probability \((k)_j/(N)_j=(1+o(1))p^j\) with falling factorials. Disjoint pairs cost at most \(\mu^2\), and intersecting pairs, ordered with the later edge pinned first, cost \(o(\mu)\) by the same degree sum because selection without replacement gives at most \(p\) per additional point.

Otherwise work along a subsequence with \(\mu\) bounded below. Take \(\epsilon\to0\) with \(\epsilon^2 k\gg 1+\mu\) and \(\epsilon^2k/(1+\mu)\to\infty\). Apply (7) at \((1\pm\epsilon)p\), for which the corresponding means are \((1+o(1))\mu\). By the binomial tail bound, the probabilities of falling on the wrong side of \(k\) are \(\exp(-\Omega(\epsilon^2 k))\), negligible compared with (7). The uniform \(k\)-set avoidance probability is decreasing in \(k\). Thus the upper-density experiment gives its lower bound up to the negligible tail, and the lower-density experiment gives its upper bound by dividing by one minus that tail. This proves (2) on every subsequence.


We also need the bound \(J_{\lceil K_0\rceil}\gg K_0\). Use \(p=\gamma K_0/N\) with a small absolute \(\gamma>0\). The degree sum in the proof of (7) is at most \(C\gamma^5+o(1)<1/2\). Thus each conditional edge probability is at least \(p^{|E|}/2\) and by (1) the product of the avoidance probabilities is at most \(\exp(-c\gamma^6 K_0)\). The binomial size is at most \(\lceil K_0\rceil\) with probability tending to one, giving the bound by monotonicity.

## Counting sets near the construction size

For \(K_0\le k\le cK_1\) take
\[
          x=k/K_0,\qquad p=(k/N)\exp(Ax^5)
\]
with \(A\) a sufficiently large absolute constant and then \(c\) sufficiently small that \(p\le n^{-79/100}\), since \(x^5\le c^5 L\). Form a random set by independent selection with probability \(p\). Delete one point of each selected four-edge and one point of the union of each pair of distinct selected six-edges sharing two or more vertices. All these choices may be made before any deletions. The expected number of deletions is at most
\[
 M_4p^4+M_6\sum_{s=2}^5\binom{6}{s}\Delta_s(H_6)p^{12-s}
                                                    =o(Np).
\]
Indeed after division by \(Np\) the powers of \(n\) at the upper endpoint for \(p\) are \(-0.37\) for the first term and \(-0.11,-0.32,-0.53,-0.74\) respectively in the sum, up to log factors. This step uses no independence between the deletion decisions.

By concentration of the set size and Markov's inequality, with probability at least \(1/2\) the remaining set has at least \(Np/2\) vertices and spans at most \(C n^6 L^2p^6\) six-edges. These edges are linear, meaning that two distinct edges share at most one vertex. The upper bound on their average degree can be taken to be
\[
              D=C' n^4 L^2p^5=C'x^5\exp(5Ax^5) .
\]
We use the independence bound of [Duke, Lefmann and Rödl, *On uncrowded hypergraphs*](https://onlinelibrary.wiley.com/doi/abs/10.1002/rsa.3240060208) for a linear six-uniform hypergraph. With \(v\) vertices and average degree at most \(D\), for sufficiently large \(D\), it gives an independent set of size at least \(c_0v(\log D/D)^{1/5}\). One can pass from average to maximum degree by keeping the half of the vertices of degree at most twice the mean, and the bounded-degree case follows by greedy selection. The constants are absolute.

We therefore obtain a valid set of size at least
\[
       c_1 Np (\log D/D)^{1/5}
           \ge c_2 K_0 (A x^5)^{1/5} \ge k
\]
by the choice of \(A\). The original random set contains a valid \(k\)-set with probability at least \(1/2\). A given \(k\)-set has probability \(p^k\) of being contained. The union bound gives \(V_k\ge p^{-k}/2\), hence
\[
           J_k\le k\log(\mathrm e Np/k)+\log 2\ll kx^5 .
\]
This proves the upper bound in (3). For \(k=o(K_1)\) the right side is \(o(kL)\) in the range just considered. Below \(K_0\), either apply (2), or use monotonicity together with \(J_{\lceil K_0\rceil}=O(K_0)\) when \(k\) is comparable to \(K_0\). For bounded \(k\) a direct union bound suffices. This proves the claimed logarithmic asymptotic.

The argument only constructs sets of size at most a small constant times \(K_1\). It does not locate or count the optimizers. Its upper bound on \(J_k\) still differs from the [lower bound](square_records.md) by up to a factor of order \((k/K_0)^4\).
