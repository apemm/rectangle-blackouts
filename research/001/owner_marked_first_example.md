# A marked first point with many unmarked partners

13 December 2026

The [two examples for stable intervals](owner_scale_examples.md) test projections against a prescribed phase. Here the colors at a target and all its partner columns can be chosen together. The old list itself passes the singleton tests with blanks and the remote owners of the cut. The number of points off the phase is only \(O(h)\).

## Statement

Use the quadratic coloring \(Q(n)=\binom n2\bmod 2\) both as row cut and as reference time phase. Call a point \((x,y)\) marked if \(Q(y)\ne Q(x)\). For an ordered pair
\[
         A=(i,u),\qquad B=(i+r,u+s),\qquad rs\ne0,
\]
and a proposed target \(v\), count a row \(y\) against the bits \(c_v,c_{v+r}\) when
\[
 \begin{gathered}
 |v-i|\ge h^{1.99},\quad r(v-i)+s(y-u)=0,\quad
                 y,y+s\in[1,h]\cap\mathbb Z,\\
                 Q(y)=c_v,\qquad Q(y+s)\ne c_{v+r}.
 \end{gathered}                                                 \tag{1}
\]
Use distinct rows. In the enlargement rule, retain a column and its radius-\(h\) neighborhood when it has at least \(\xi h\) such rows from pairs with both points already retained, where \(\xi=10^{-10}\).

**Proposition.** Fix \(0<\delta<.01\). At arbitrarily large heights there is a legal list of \(O(h\log h)\) points with distinct columns and \(O(h)\) marks, on which the following happens. A prefix of length at most \(h^{2-\delta}\) grows to length \(\gg h^2\), even if the bits are chosen separately at each target and in each round to minimize the count. In the pairs witnessing this conclusion every second point is unmarked. For the reference bits \(c_x=Q(x)\), every witness used has a marked first point.

The arbitrary-bit assertion counts both pairs starting at marks and pairs with two unmarked points. Changing a bit to resolve a conflict of the first kind can produce conflicts of the second kind. We do not claim that pairs starting at marks alone suffice against every assignment.

The construction concerns the enlargement rule for a fixed list. No choice of replacement heights at old source points is allowed in that rule. I do not claim that the list extends to a legal word with no blanks, that it comes from a leading component, or that a label has no return.

## Columns and heights

Take a large prime \(q\equiv1\bmod4\), put \(h=40q\), and set
\[
 D=1024,\qquad R_0=\lceil h^{1-\delta}\rceil,\qquad
 R=2^jR_0\quad(j\ge0,\ R\le h/10^{24}).
\]
The cut is balanced since \(4\mid h\). There are arbitrarily large such primes, by the prime divisors of \(4(p_1\cdots p_n)^2+1\) for any finite list of odd primes. The scales are nonempty at sufficiently large \(h\), with the last one greater than \(h/(2\cdot10^{24})\).

For each \(R\) take indices \(t\in[R/4,R/2)\) in two classes,
\[
           t\equiv1\pmod{2D}\quad(\mathrm A),\qquad
           t\equiv D+2\pmod{2D}\quad(\mathrm B).
\]
These intervals of indices are disjoint across scales. Any two indices differ by at least \(D-1\), including across their boundaries. At this scale write
\[
          b=\lfloor h/(10^4R)\rfloor,\qquad
          W=\lceil\sqrt b\rceil,\qquad
          \lceil b/2\rceil\le k\le b,\quad r_k=4k+2 .
\]
In particular \(b\ge10^{20}\) and \(b=O(h^\delta)\). At each \(t\) use the cluster of points
\[
              (tq,u_t),\qquad
              (tq+r_k,u_t+s_t)\quad\text{for all these }k,
\]
where \(s_t=2q\) in A and \(s_t=4q\) in B. Each scale has \(O(Rb)=O(h)\) points.

Starting at height \(h/2\), allocate disjoint consecutive blocks of \(4W\) rows in increasing order of \(t\), with the \(W\) of the corresponding scale. Independently choose \(u_t\) uniformly from the rows congruent to zero or one modulo four in its block. There are \(2W\) choices. The block left endpoints are multiples of four. All blocks fit in \([h/2,h/2+q/4)\). Indeed there are at most \(R\) indices at each scale and \(W\le 2\sqrt{h/(10^4 R)}\). Hence the total required length is at most
\[
             \frac{8\sqrt h}{100}\sum_R\sqrt R
                   \le \frac{32\sqrt h}{100}\sqrt{h/10^{24}}
                   <q/4 .
\]
In particular the bases increase strictly and all points lie in the strip.

Every base has \(Q(u_t)=0\). Its time color is zero in A and one in B. All upper points are unmarked. Indeed the column change is two modulo four, and the row change is two in A and zero in B. Thus only the B bases are marked, of which there are \(O(\sum_R R)=O(h)\).

## Legality before filling any blanks

We verify the same tests on the specified subset as in [the first scale example](owner_scale_examples.md#one-eligible-modulus-at-any-target-many-over-the-block). All offsets \(r_k\) are \(o(\sqrt q)\), uniformly over the scales. Two points in different clusters have horizontal distance at least \((D-2)q>h\). All vertical differences are less than \(5q\).

**Tilted triangles.** The two legs at the turn cannot both join different clusters since the product of their horizontal lengths would exceed the product of the absolute vertical changes. The leg in one cluster must join a base to an upper point, since a horizontal leg is excluded. Its vector, up to orientation, is \((r_k,s_t)\). The other leg necessarily goes to a different cluster, since two nonhorizontal legs within one cluster would have positive slopes.

By perpendicularity and primality of \(q\), since \(0<r_k<q\) the other horizontal change is a multiple of \(q\). The second leg therefore joins points at the same offset in their two clusters. It must have negative slope. Between two bases this is impossible since the bases increase, and the same applies between two upper points of the same type.

Two upper points of different types differ in height by more than \(7q/4\). They have the same index \(k\) within their respective clusters. If \(R'\) is the larger of their scales, then \(k\le h/(10^4R')\) and their indices \(t\) differ by at most \(R'\). The absolute vertical change required by perpendicularity is at most
\[
           (2k+1)R'\le 2h/10^4+R'<q.
\]
This rules out the last possibility. In particular there is no hidden rectangle or six-point comparison.

**Vertical alternatives.** An intercluster chord is longer than \(h\). Within one cluster a chord of vertical change \(s_t\) has squared length \(s_t^2+r_k^2\), strictly between \(s_t^2\) and \((s_t+1)^2\) for sufficiently large \(q\). A horizontal chord between upper points has length divisible by four, so the two ends of a vertical alternative have equal \(Q\)-color.

**Mixed comparisons.** Let \(U=B-A\) and \(V=E-C\) denote the private side and private diameter, and let \(J=C+E-A-B\). The necessary conditions include
\[
             |U|=|V|,\qquad U\cdot J=0,\qquad
                        J\ne0,\qquad V\ne\pm U .
\]
An intracluster chord and an intercluster chord cannot have equal norms. Two intracluster chords of equal norm are parallel. Indeed horizontal ones are short, the two nonhorizontal types have lengths \(2q+o(1),4q+o(1)\), and within one type the length determines \(k\).

For two intercluster chords orient each to the right. Equality of norms and perpendicularity give
\[
   |U_x-V_x|\le \frac{25q}{2(D-2)},\qquad
   |J_x|\le\frac{50q}{D-2}.
\]
The first bound gives equality of the differences of cluster indices, since horizontal coordinates are \(tq+o(q)\). The second gives equality of their sums. Thus the chords have the same starting cluster and the same ending cluster. In particular \(q\mid J_y\) and \(U_y\equiv V_y\bmod q\).

If \(q\nmid U_x\), then \(q\mid J_x\), hence \(J_x=0\). Here \(U_y\ne0\), since the change in base height is strictly between zero and \(q/4\) while all added heights are multiples of \(q\). Therefore \(J_y=0\), a contradiction. Otherwise equality of norms implies \(q\mid V_x\), and both horizontal changes are exactly the common difference of cluster indices times \(q\). Nonparallelism forces \(V_y=-U_y\). This would require twice the change in base height to vanish modulo \(q\), also impossible.

This verifies legality for every outcome of the independent choices.

## The projections at arbitrary colors

For each \(R\) and each multiple \(T\) of eight in \([R,2R]\), take \(v=Tq\). Put \(a=1\) in A and \(a=2\) in B. The pair from a base to its upper point with index \(k\) gives
\[
               y_{t,k}=u_t-(2k+1)(T-t)/a,\qquad
               y_{t,k}+2a q .                                   \tag{2}
\]
The horizontal distance is at least \(Rq/2\gg h^{2-\delta}>h^{1.99}\) for sufficiently large \(h\). The absolute shift in (2) is at most \((2b+1)2R\le4h/10^4+2R\). Both rows lie in the strip. By the choices of \(t\) and \(T\), \((T-t)/a\) is an odd integer for either type.

Fix all the bits \(c_v,c_{v+r_k}\). For a row of color \(c_v\), an A pair causes conflict when \(c_{v+r_k}=c_v\), and a B pair causes conflict when \(c_{v+r_k}\ne c_v\). One type therefore has a set of at least \(b/4\) favorable values of \(k\). Fix this type and set of indices. It has \(m\ge R/(9D)\) choices of \(t\) for large \(h\), since the interval has length \(R/4\) and the step is \(2D\). Every favorable \((t,k)\) has probability \(1/2\) of producing a row of color \(c_v\), because the displacement is odd and the two possible base residues are zero and one modulo four. The expected count with multiplicity is at least \(mb/8\). For the reference bits, \(Q(v)=0\) and \(Q(v+r_k)=1\), so B supplies all the witnesses.

## Counting equal rows

We bound the expected number of coincident pairs in (2) before testing colors and allowing all \(k\)'s in the display defining \(b\). Different \(k\)'s at the same \(t\) always give distinct rows. For fixed \(k\), as \(t\) runs through the chosen type, the left ends of the translated blocks in (2) form an arithmetic progression of step
\[
                 p_k=8W+\frac{2D}{a}(2k+1).
\]
Indeed the two types alternate, so consecutive members of one type are two blocks apart. We have \(Db\le p_k\le5Db\), and these steps are distinct.

Fix \(k,k'\) and write \(d=\gcd(p_k,p_{k'})\). Rows at different times can coincide only if their translated block starts differ by at most \(4W\). The possible differences lie in one residue modulo \(d\), giving at most \(1+8W/d\) choices. At a fixed difference there are at most \(1+md/(Db)\) pairs of times, since the index in the first progression is determined modulo \(p_{k'}/d\) and determines the second index. Each pair at different times has coincidence probability at most \(1/(2W)\) by independence. We may overcount by including same-time pairs in the upper bound on the number of time pairs, while using the probability estimate only for the different-time pairs.

For \(X=5Db\),
\[
    \sum_{k,k'}\gcd(p_k,p_{k'})
       \le\sum_{1\le i,j\le X}\gcd(i,j)
       \le\sum_{d\le X}d\lfloor X/d\rfloor^2
       \le X^2(1+\log X).
\]
There are at most \(b\) indices \(k\). Expanding the three factors above and summing gives an upper bound on expected coincidences of
\[
        5b^2+\frac{4mb}{D}
              +\frac{25Dmb}{2W}(1+\log(5Db))<.01mb .             \tag{3}
\]
Indeed \(b/m=O(h^{-1+2\delta})\) uniformly in \(R\), \(4/D<.004\), and \(25D(1+\log(5Db))/(2\sqrt b)<.001\) for \(b\ge10^{20}\), as seen at the lower endpoint and by monotonicity.

Let \(Z\) be the number of distinct conflicting rows from our chosen type and favorable indices. Subtracting the number of coincident pairs is sufficient to pass from multiplicities to distinct rows. Thus \(\mathbb E Z\ge mb/8-.01mb\). Changing one independent base choice changes \(Z\) by at most \(b\), because only that block's rows are replaced. Consequently
\[
                     \Pr(Z<mb/20)\le \exp(-.008m).
\]
For instance, expose the \(m\) choices one at a time in the conditional expectation martingale. Each increment has conditional mean zero and lies in an interval of length at most \(b\). Its conditional exponential moment at parameter \(s\) is at most \(\exp(s^2 b^2/8)\), since the second derivative of the log moment is the variance under exponential weighting, at most \(b^2/4\). Iterating and optimizing the negative tail gives the bound \(\exp(-2(.065)^2m)\), which suffices.

This beats the \(2^{b+1}\) possible assignments and the \(O(h)\) targets and scales combined, since \(m\gg h^{1-\delta}\) and \(b=O(h^\delta)\). Some single outcome therefore works simultaneously. It supplies at least
\[
                        mb/20\ge h/(360\cdot10^4 D)>\xi h
\]
distinct rows, using \(b\ge h/(2\cdot10^4R)\).

## Growth

Use the prefix from zero through \(R_0q\) as the initial retained set. Its length is at most \(h^{2-\delta}\) at sufficiently large heights. At scale \(R\) every source point needed is before \(Rq\). The targets from that scale are spaced by \(8q=h/5\) and begin and end within \(8q\) of \(Rq\) and \(2Rq\) respectively. Their radius-\(h\) neighborhoods therefore extend the prefix through \(2Rq\) in one round, irrespective of the bits chosen at those targets. Iterating yields length \(\gg h^2\).

The number of marks by itself cannot replace a bound on the second points in [the scale-selection theorem](owner_scale_selection.md), even when all the reference-phase conflicts start at marks. The proof uses a small fixed fraction of the rows and does not reach the nearly complete coverage required for an obstruction to the local color test.
