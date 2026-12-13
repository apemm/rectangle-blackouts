# The single counting equivalent at an absolute positive weight

12 December 2026

For a saturated board give every even-row singleton weight \(z\) and every other column weight one. Let \(A_h(m,z)\) be the sum of the weights at width \(m\), with rows numbered from one. Write \(q=\lfloor h^2/4\rfloor\). The [odd singleton theorem](odd_singleton_dominance.md) gives a single equivalent for \(0\le z\le c/h\). We prove that the upper endpoint can be taken independent of \(h\).

**Theorem.** There are absolute constants \(z_0>0,\ b>0\) such that for every sufficiently large fixed \(h\) and all \(0\le z\le z_0\), the parity cut has a unique leading singleton component. It is primitive and contains the constant history in row one. If \(\lambda_h(z)\) is its rate, then
\[
              A_h(m,z)\sim C_h(z)m^q\lambda_h(z)^m
                      \qquad (m\to\infty).                       \tag{1}
\]
Both functions are positive and real analytic near the interval. Every other balanced cut has rate at most \(\lambda_h(0)\exp(-b r/h)\), where \(r\) is the smaller number of odd rows in either part of that cut. For every component outside the boundary component of the full parity singleton graph, its weighted rate is at most \(\lambda_h(0)\exp(-b/h^2)\).

Here \(z_0\) can be very small. The proof does not establish (1) at \(z=1\). The new step is to treat two kinds of even letters differently. Even letters in the minority color of the odd rows admit many forbidden triples. The other even letters are few enough in the alphabet to pay for them from a penalty for changing the cut.

## Tests on the odd letters

Put \(a=\lceil h/2\rceil\) and \(N=2(1+\lfloor(h-1)^2/4\rfloor)\). The singleton graph uses the last \(N\) letters as history and tests remote owners against every pair of rows in different parts. Use the [protected sea theorem](protected_sea_primitivity.md). The number of legal odd words for the parity cut is denoted by \(s_h(n)\), of rate \(\lambda_h(0)\). In the independent uniform odd law its forbidden geometric events have load \(h^{-1+o(1)}\) at each column. The load is the sum of probabilities of the events using that letter. These events prescribe four or six black points and are forbidden for every cut. They exclude a hidden tilted rectangle, four private black points of a side and diagonal comparison, or six private black points in a pair of tilted rectangles with one common corner.

We use the conditional local lemma from the protected sea theorem. If each event concerns at most six independent variables and the loads are sufficiently small, charges twice the event probabilities work. Conditioning on avoidance of any list of events, the probability of also avoiding any additional list is at least the product of one minus the charges of the additional events. In particular, restoring tests that involve any one of \(k\) erased letters costs at most \(\exp(O(k))\) in reciprocal probability when the loads are bounded by a sufficiently small constant. We may restore them before or after counting the fillings of the erased columns by independent uniform odd letters.

## A penalty proportional to the number of exceptional odd rows

Fix a balanced cut \(\pi\) with colors zero and one. Choose color zero to contain at least as many odd rows as color one, so the odd counts are \(a-r,r\). The number of even rows with color zero is
\[
                   |\pi^{-1}(0)|-(a-r)\ \le\ r .                  \tag{2}
\]
For odd \(h\) it can be \(r-1\) or \(r\). The case \(r=0\) is the parity cut.

For \(r>0\) we find \(\gg rh\) distinct templates \((u,v,d)\) for two black points at \((x,u),(x+d,v)\), with \(u,v\) odd and \(0<d\le h\). Each realizes an integral black diameter whose other diameter is vertical and has endpoints in opposite colors. Its use is forbidden by the full owner test. All these vertical endpoints lie in the strip and have a common integer column between the two prescribed columns.

Partition the odd rows by their residues one and three modulo four. In each residue class choose a majority color and let \(e_i\) count the other rows. Put \(e=e_1+e_3\). If \(e\ge r/100\), take all pairs \(s<t\) of opposite colors in the same residue class. Each class has at least \(h/5\) rows, so this gives \(\gg rh\) pairs. Use
\[
                       u=v=(s+t)/2,\qquad d=t-s .
\]
The midpoint row is odd and the vertical endpoints are \(s,t\).

If \(e<r/100\), the two majority colors differ, since otherwise \(e=r\). Use odd \(s\le h/2\) and odd \(j\le h/20\), with vertical endpoints \(s,s+10j\). Their residue classes differ. Before removing exceptions there are at least \(h^2/250\) pairs for large \(h\), and at most \(eh/10\) meet an exception since each row can play either role for a fixed \(j\). The remaining \(\gg h^2\) pairs give
\[
                     u=s+2j,\qquad v=s+8j,\qquad d=8j ,
\]
of diameter length \(10j\). In both constructions the template recovers the pair. We use only the indicated left-to-right ordering.

In either family a given odd row occurs in at most \(2h\) templates. Make a graph on templates, joining two that use a common prescribed row. Greedy coloring uses at most \(4h+1\) colors. Keep the largest \(\lfloor\eta h\rfloor\) color classes, or all classes if fewer, for a sufficiently small fixed \(\eta>0\). This keeps \(\gg_\eta rh\) templates, each row now occurring in at most \(\eta h\) of them. Use all their translates in the word. Their combined load at a column is at most \(2\eta h^2/a^2\le 8\eta\).

Order the translated tests arbitrarily. Even after imposing all the ordinary geometric exclusions and any preceding pair exclusions, the next pair has probability at least \(c_1/h^2\) of occurring, with \(c_1>0\) absolute. Indeed, first condition only on exclusions avoiding its two letters. Pin those letters at probability \(a^{-2}\). No distinct earlier test can have both prescribed points in common. At most \(4\eta h\) compatible earlier tests share one point, contributing at most \(4\eta h/a\) in total after pinning. For the geometric tests the total probability touching the pins is \(h^{-1+o(1)}\) by Bound B in the [odd singleton proof](odd_singleton_dominance.md), which applies to distinct columns of distance at most \(h\). Hence the conditional local lemma still applies and the probability of satisfying all remaining exclusions is bounded below by an absolute constant. Dividing by the probability of the remaining exclusions before pinning only increases the lower bound.

Let \(S\) be a fixed set of \(k\) positions for even letters. Keep only ordinary geometric and pair tests with all prescribed letters off \(S\). The number of partial odd words satisfying them is at most
\[
         a^{-k}s_h(n)
              \exp\bigl(-c_2 r(n-h)/h+C k\bigr)
                        \qquad(n\ge h).                         \tag{3}
\]
Indeed on all \(n\) sites the translated tests number at least a constant times \(rh(n-h)\). The chain rule gives the negative exponent above. Removing the tests touching \(S\) costs \(\exp(O(k))\) by the conditional local lemma, and forgetting the letters there divides the count by \(a^k\). The constants in (3) are absolute. For \(r=0\) use (3) without the pair tests or the negative term.

If \(r\ge h/40\), allowing at most \(h^k\) choices of even letters and summing with weights \(z^k\) gives a factor at most \((1+2e^C z)^n\) in addition to the penalty in (3). This proves the desired rate bound for these cuts for a sufficiently small absolute \(z_0\).

## The two kinds of even letters

Assume \(r<h/40\). Split \(S\) into disjoint sets \(X,H\). At \(X\) the even letter has color one, and at \(H\) it has color zero. Put \(u=|X|,\ v=|H|\), so \(k=u+v\). Divide the word into \(J=\lceil n/h\rceil\) consecutive blocks of length \(h\), with the final block possibly shorter. Write \(u_i,v_i\) for the two counts in block \(i\) and set
\[
      d_i=(u_i+v_i)/h,\qquad
      \theta_i=\max_j\frac{d_j}{(1+|i-j|)^2},\qquad
      t_i=\log(1/\theta_i)
\]
when \(\theta_i>0\). If \(S\) is empty put \(t_i=0\). Fix a sufficiently small absolute \(\delta>0\) and put \(T=\log(1/\delta)\).

For \(n\ge8N\) a second upper bound on the number of partial odd words compatible with the given \(X,H\) is
\[
         a^{-k}s_h(n)
               \exp\left(C k-c_3\sum_{i:\,t_i\ge T} u_i t_i^2\right).
                                                                    \tag{4}
\]
We explain exactly how to apply the [target triple proof](local_phase_departures.md). The reference alphabet at all ordinary sites is the set of odd rows. Use the ordinary geometric exclusions off \(S\). In a block with \(t_i\ge T\) take targets only at columns in \(X\). At each such missing column use only odd missing rows \(y_0\) of color zero in \([h/3,2h/3]\). At least \(h/6-O(1)-r\gg h\) choices remain, and an actual singleton in \(X\) has the opposite color. A target triple is thus forbidden by the prescribed owner set. All three black rows prescribed by the target are odd since the legs have coordinates divisible by four. Their colors in \(\pi\) are immaterial.

The count and load estimates in that proof need a small \(\theta_i\) only at the **source** of a target. To spell this out, put \(Y_i=\theta_i^{-1/12}\). The possible triples at such a source have span \(O(hY_i)\), with primitive directions \((a',b')\) satisfying
\[
             Y_i^{3/4}\le a'\le Y_i,\qquad
             Y_i^{1/4}\le b'\le Y_i^{1/2}.
\]
The two multipliers are multiples of four with vertical displacements of magnitude between \(h/16\) and \(h/8\). The smoothing gives \(O(h\theta_iY_i^3)\) members of the entire \(S\) in that range, regardless of how full another block is. Discarding triples meeting \(S\) loses at most an \(O(\theta_iY_i^4)\) proportion at each direction. Thus \(\gg h^3 t_i^2\) distinct triples remain per source. At any column the combined load of contributing sources with \(Y\le Y_i<2Y\) is \(O(Y^{-7})\), since all are within \(O(hY)\) of any one such source. The sum over dyadic \(Y\ge\delta^{-1/12}/2\) can be made arbitrarily small.

The same proof after forcing one target uses the ordinary geometric estimates with three pins, the same load bound when an earlier target shares one point, and at most \(O(h\delta^{1/48}+h^{o(1)})\) compatible earlier targets sharing two points. Each of the latter requires one more specified odd letter. Thus every successive target has conditional probability \(\gg h^{-3}\) after all ordinary exclusions off \(S\) and earlier target exclusions. This uses only the geometric and triple tests. The pair tests of (3) play no part in this experiment. The chain rule and the same erasure argument give (4).

Take the geometric mean of the two upper bounds (3) and (4), both necessary for the partial word to extend. The experiments establishing the two bounds are separate. By (2) the even letters have at most \(h^u r^v\) fillings. Consequently the total weight at fixed \(X,H\) is at most
\[
 s_h(n)\exp(-c_4 r(n-h)/h)
       (C_4 z)^u(C_4 z r/h)^v
       \exp\left(-c_5\sum_{i:\,t_i\ge T} u_i t_i^2\right).           \tag{5}
\]
A zero base to exponent zero is taken as one. All constants are absolute and positive.

## Summing the positions for a fixed \(H\)

Fix \(H\) including the actual positions, then fix the counts \(u_i\). The choices of \(X\) cost a factor at most \(\exp(F)\) with
\[
             F=\sum_{i:u_i>0}u_i\log(eh/u_i).
\]
The key bound is
\[
             F\le\sum_i u_i(1+t_i)+C_6(u+v).                    \tag{6}
\]
Indeed \(u_i\log(h\theta_i/u_i)\le h\theta_i\), and
\(\sum_i\theta_i\le\sum_i\sum_j d_j/(1+|i-j|)^2\le C_6\sum_j d_j\).
In particular (6) pays for the loss of targets near \(H\).

Take \(B=6\). Choose \(z_0>0\) small enough that for all real \(t\ge0\),
\[
      \log(C_4z_0)+(B+1)(1+t+C_6)
                       -c_5t^2\mathbf1_{\{t\ge T\}}\le-1.
\]
This is possible since the supremum of the terms after the logarithm is finite. The range \(t<T\) includes all the dense blocks left out of (4). Then for \(0<z\le z_0\), (6) gives
\[
       F+u\log(C_4z)-c_5\sum_{i:\,t_i\ge T}u_i t_i^2
                \le -B F-u+(B+1)C_6 v .                        \tag{7}
\]
The resulting weight bound holds at \(z=0\) by continuity.

The sum of \(\exp(-BF)\) over all \(u_i\) is at most \((1+O(h^{1-B}))^J=\exp(O(nh^{-B}))\). Indeed for every integer \(1\le j\le h\), \(j\log(eh/j)\ge\log(eh)\). We can sum independently over \(0\le u_i\le h\) as an upper bound. Combining (5) and (7), dropping the factor \(\exp(-u)\) for now, and summing over \(H\) gives
\[
             s_h(n)\exp\!\left(-c_4 r(n-h)/h
                         +C_7 z rn/h+O(nh^{-B})\right).          \tag{8}
\]
For \(1\le r<h/40\), shrink the absolute \(z_0\) so that \(C_7z_0<c_4/2\). Since \(h^{-B}=o(1/h)\), (8) proves the desired gap, uniformly over the other cuts.

## Parity outside the boundary component

For \(r=0\) there are no letters of type \(H\). When \(k=u\ge n/(4N)\), retain the factor \(\exp(-u)\) in (7). The weight of all these words is at most
\[
                    s_h(n)\exp(-n/(4N)+O(nh^{-6})).             \tag{9}
\]
This estimate includes words meeting the boundary component.

For \(k\le n/(4N)\) use the [individual exceptions bound](polynomial_phase_loss.md) for the constant odd phase and only words whose full histories miss \(C_c\), where \(c\) is the parity coloring. For clarity, in a word of length \(n\ge8N\) one can take at least \(n/(2N)\) disjoint length-\(N\) test blocks with end margins \(N\). Erasing \(k\) positions leaves at least \(n/(4N)\) such blocks intact. The retained geometric tests on the remaining columns give the uniqueness of a common completion for two fixed triples used in the moment bound there, even if the completion column is erased. The two competing triples would already have a forbidden support consisting only of their private black points. Thus (6) in that proof, with moment order \(\lfloor h^{1/2-\epsilon/2}\rfloor\), bounds the fraction missing the boundary at all intact blocks by \(\exp(-c_\epsilon n h^{1/2-\epsilon/2}\log h/N)\). The logarithmic cost of restoring the erased sites, their locations and their letters is \(O(n\log h/N)\). With \(\epsilon=1/8\) the relative bound is at most \(\exp(-n h^{-3/2-\epsilon})\) for large \(h\), also with weights since \(z_0\le1\).

Together with (9) this gives the second rate gap in the theorem. In passing to components one may forget the first history on any path, at a multiplicative cost bounded in terms of \(h\). For \(z>0\) the component through the constant history contains the odd-only leading component and has rate at least \(\lambda_h(0)\). Its self-loop makes it primitive, so it is the unique maximum. At \(z=0\) the positive transitions on the recurrent part are precisely the odd-only transitions.

## From the singleton graph to the counting equivalent

The [odd singleton insertion proof](odd_singleton_dominance.md) gives, for every parity edge, a path from the constant history to itself using that double once and only odd singletons otherwise. All these paths have positive weight throughout the interval. The other balanced cuts have strictly smaller singleton rates by the estimates above. Thus the proof of equations (7) and (8) of that note applies on the whole new interval. Each ordered list of \(q\) distinct doubles contributes \(q+1\) singleton resolvents. Taking their leading projections gives a positive pole of order \(q+1\), the only one of that order on the leading circle, and summing over the \(q!\) orders cancels the coefficient factor \(1/q!\). This gives (1) with the same constant formula as there. At fixed \(h\) the strict spectral gaps give analytic continuation of the simple leading eigenvalue and its projection locally along the interval, including zero. Positivity and uniqueness on the interval identify the local branches. No uniform radius of analytic continuation in \(h\) is needed.
