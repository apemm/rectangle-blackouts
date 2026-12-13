# Sparse disagreements of both colors

12 December 2026

I use the long pieces, phases \(T\), actual coloring \(\pi\), reference coloring \(c_0\), exceptional-row count \(r\), and set \(M\) of [the heavy-row estimate](component_heavy_rows.md). Write
\[
  G=(\log h)^2(\log\log h)^2,\qquad J_h=(\log\log h)^2,\qquad
                          A=h^{1.06}.
\]
On a long piece a site belongs to \(M\) when at least one of the two bits \(c_0(y_x),\pi(y_x)\) differs from \(T(x)\). This includes every occurrence of an exceptional row. Outside long pieces all positions are in \(M\).

**Theorem.** On paths of length \(n\) in a component of rate at least \(\lambda_Q\), except for an exponentially small fraction as \(n\) grows at sufficiently large fixed height, the number of sites \(x\in M\) satisfying both conditions below is \(O(nJ_h/h)+O_h(1)\).

* The site is in a long piece at distance at least \(10A\) from either end.
* At most \(h^{0.30}\) sites of \(M\) lie within \(10A\) of \(x\).

The implied constant in the main term is absolute. The estimate for \(\pi(y_x)\ne T(x)\) is already in the heavy-row proof. The additional case is
\[
                   c_0(y_x)\ne T(x),\qquad \pi(y_x)=T(x).      \tag{1}
\]
This is the set of positions called \(H\) in [the slope argument](quadratic_slope.md#keeping-track-of-the-cost-of-misplaced-letters). The letter there must be exceptional.

## Fixed data and centers

Use (3) and (4) of the slope argument. Fix the bad starts, long-piece phases and misplaced sets \(X,H\). Write \(E\) for the sites outside the long pieces together with \(X,H\). The product law on the other sites is uniform in the reference alphabets, independently. It is subject to avoidance of the ordinary four- and six-point geometric exclusions with prescribed sites off \(E\) and frames inside one piece. The estimate summed over the fixed data, restoring the row counts on \(E\), is
\[
                       \lambda_Q^n\exp(O(nG/h)+O_h(1)).
                                                               \tag{2}
\]
In particular (2) includes the weight \((C_1r/h)^{|H|}\) used in the sum. We can specify all letters of \(H\) for the estimates below, since the number of choices used in obtaining (2) is already \(r^{|H|}\). Our bounds hold uniformly for those choices fulfilling (1).

Choose as centers all \(x\in H\) satisfying the end condition and with at most \(h^{0.30}\) members of \(E\) in that neighborhood. This is a choice from the fixed data. Since \(E\subset M\) it suffices to bound the number of these centers. Denote it by \(u\).

## A family of restrictions from one center

At a center \((x,a)\) choose \(\delta=1\) for \(a\le h/2\) and \(-1\) otherwise. Take coprime positive integers \(p,q\) with \(p\) even, \(q\) odd, and
\[
                       h^{0.19}\le p,q\le h^{0.20}.
\]
Use the two legs
\[
            U=(pg,\delta qg),\qquad V=(-qj,\delta pj),
\]
with \(g,j\) positive and congruent to two modulo four, \(qg,pj\in[h/16,h/8]\). Put \(B=(x,a)+U,\ C=(x,a)+V,\ W=(x,a)+U+V\). All heights are in the strip, and all columns lie within \(O(h^{1.01})<A\) of the center.

The bit \(c_0(y)+T(z)\) is one at \((z,y)=(x,a)\). The two legs each have one coordinate two modulo four and the other zero, so the bit is zero at \(B,C\) and one at \(W\). Require the columns of \(B,C,W\) to be outside \(E\), and the row of \(W\) to be ordinary. The corresponding forbidden event requires the exact letters \(B,C\) and an ordinary letter at the abscissa of \(W\). These three columns are distinct. The letter there would have actual color \(T(W_x)\), opposite to \(\pi(W_y)\). Thus \(W\) is white and the triangle at the prescribed center has an owner rival. We do not require the actual letters at \(B,C\) to be ordinary.

The two-point prescriptions at \(B,C\) will be chosen to keep their intersections small. For each proposed direction use the two supporting lines at its center, considering only the portions whose columns lie within \(2A\) of the center. Distinct centers with overlapping portions are within \(4A\), so any center has at most \(h^{0.30}\) such neighbors. The directions of all endpoint lines at a given center are distinct, since their signed slopes distinguish the two types and the ratios are reduced. First discard any direction with a line coincident with a line of another such center. A line coincident across two centers has to pass through both. This removes at most \(h^{0.30}\) directions per center.

Then forbid using as a prescribed endpoint any intersection with another surviving line portion of a different center. On a single line there are
\[
                    O(h^{0.30}h^{0.40})=O(h^{0.70})
\]
such intersections. Lines of the same center only meet at that center, which is not an endpoint. After these removals any possible prescribed point in the strip identifies a unique center and direction, including which of \(B,C\) it is.

For each surviving direction there are still \(\gg h^2/(pq)\) choices of \((g,j)\). Indeed there are \(\gg h/q\) and \(\gg h/p\) choices initially, both \(\gg h^{0.80}\). The intersection exclusions remove a vanishing fraction from both lists. The columns of \(B,C\) avoid \(E\) after deleting \(O(h^{0.30})\) further choices from each list. At fixed \(g\) the restrictions \(W_x\notin E\) and \(W_y\) ordinary remove \(O(h^{0.30}+r)\) choices of \(j\), again a vanishing fraction. In particular a coincidence \(W_x=x\) was discarded.

The surviving reciprocal sum over directions is \(\gg\log^2 h\). To see this on a dyadic box \([P,2P)\times[Q,2Q)\) in the given range, there are \((1/4+o(1))PQ\) pairs of the required parity. The fraction of these removed by a common odd divisor is bounded above by \(\sum_{d\ge3,\ d\ {\rm odd}}d^{-2}+o(1)<1\), by counting multiples with prescribed parity. The error in the count is \(O((P+Q)\log h+\min(P,Q))=o(PQ)\). Losing up to \(h^{0.30}\) further directions to coincidences is negligible compared with \(PQ\ge h^{0.38}\). Each of the \(\gg\log^2h\) dyadic boxes therefore contributes a positive absolute constant. This gives \(\gg h^2\log^2h\) events per center. No two have the same prescribed pair, since either endpoint identifies its center, direction and multiplier.

## Conditional estimates

At any column, the probability sum of the new events using that column in any of their three roles is \(o(1)\). If there is any contributing center then all such centers are within \(2A\) of it, giving \(O(h^{0.30})\) choices. There are \(O(h^{0.40})\) directions per center, and at a given column of \(B,C\) or \(W\) there are \(O(h)\) possible multiplier pairs per direction, since one multiplier determines the other in the last case. Each event has probability \(O(h^{-2})\). This proves the claim with room to spare.

List all the geometric exclusions first, followed by the new events in any order. The conditional local lemma with parameters twice the probabilities applies by the small loads, using the [geometric pin estimates](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation). In particular conditioning on avoidance of any sublist increases the probability of a condition on at most six independent sites by at most two, as in the slope argument.

Each new event has probability at least \(c h^{-2}\) conditional on avoiding everything listed before it. For details, first condition only on avoidance of the earlier events disjoint from the two exact endpoint prescriptions in their variables. This preserves the independent probability of prescribing both endpoints, at least \(h^{-2}\). After prescribing these points, the following are upper bounds before conditioning on that disjoint avoidance.

* An exceptional letter in column \(W_x\) has probability \(O(r/h)\).
* Compatible geometric exclusions meeting the two prescribed sites have total remaining probability \(h^{-1+o(1)}\) by the pin estimate. None is completely prescribed.
* Earlier new events touching a prescribed site only in the ordinary-letter condition, with neither exact letter prescribed there or at the other pinned site, have total remaining probability \(O(h^{-0.30})\) by the same per-column count as before. Both of their exact letters are still to be paid for.
* If an exact requirement matches one of the two pins, the center and direction are determined by construction. There are \(O(h^{1-0.19})\) choices of the other multiplier, each requiring at least one more exact letter. A second exact match would be the event currently being considered, by uniqueness. These events cost \(O(h^{-0.19})\).

The disjoint avoidance increases each of these remaining bounds by at most two, since the disjoint family is independent of the two pins. Thus the prescribed pair has conditional probability at least \(1/2\) of also meeting its ordinary-letter requirement and avoiding the earlier incident events. Restoring the conditioning on those avoidances divides this lower bound by a probability at most one. This proves the claimed lower bound.

The extra factor for avoiding the new events is at most \(\exp(-c' u\log^2 h)\) for an absolute \(c'>0\). This is uniform over the specified letters at the centers. Multiply (2) by this factor with \(u\ge C nJ_h/h\), using \(C\) sufficiently large. The result is exponentially smaller than \(\lambda_Q^n\) at fixed \(h\), since \(J_h\log^2 h=G\). The earlier discarded paths already satisfied the exponential estimate of the slope proof. Applying also the actual-disagreement estimate of the heavy-row proof proves the theorem.

## Intervals covering the other marks

Use (2) of the heavy-row proof to impose \(|M|=O(n(\log h)^5/h)+O_h(1)\). Cover every point outside a long piece, every site within \(10A\) of a long-piece end, and every site whose radius-\(10A\) neighborhood has more than \(h^{0.30}\) marks. The cover may be taken to consist of intervals of length at least \(h\), of total length
\[
                 O\big(n h^{-0.24}(\log h)^5\big)+O_h(1).
\]
Indeed the positions outside long pieces are unions of bad intervals and short pieces. Enlarging at their ends and the long-piece ends by \(O(A)\) costs \(O(n A G/h^2)+O_h(1)\) by the piece count. For the last condition use fixed bins of length \(\lceil A\rceil\), taking a whole bin if its enlarged neighborhood contains that many marks. The enlarged bins have bounded overlap, so their cost is \(O(A |M| h^{-0.30})\).

In particular on any required fixed positive fraction less than one of the blocks of length \(O(h^2)\) with fixed-factor margins, the marked sites are covered by a union of intervals of length at least \(h\) and total length at most \(h^{1.80}\), together with \(O(hJ_h)\) individual sites. The same is true for ordinary locations where the reference slope changes, on including all piece boundaries in the interval part. Here the fraction is by sliding the left end, and the constant in the individual-site count can depend on that fraction. This follows by averaging both estimates and allowing a margin \(h\) for whole intervals at the ends. The conclusion holds simultaneously with requirements costing a vanishing fraction of the blocks.

As one application, fix \(0<\gamma\le 10^{-3}\) in the opposite-pair projection of [the interval estimate](interval_core.md), at horizontal translation distance at least \(h^{2-\gamma}\). With primitive vertical component \(|q|\gg h^{1-\gamma}\), every residue class of first points modulo \(|q|\) has \(O(h^{0.80+\gamma})\) positions within \(O(h^\gamma)\) of this interval part, by summing length divided by step and one per interval. The signed short gap has size \(O(h^\gamma)\), hence these sources contribute at most \(O(h^{0.80+2\gamma})\) ordered pairs per group. With a total old list of size at most \(h(\log h)^6\), there are \(O(h^{1+\gamma}(\log h)^6)\) sources globally. Distinct target columns thus share at most \(h^{0.80+2\gamma+o(1)}\) of the sources near the interval part, since their primitive modulus divides the column difference. The Cauchy estimate of the interval proof shows that only \(O(h^{0.01+\gamma}(\log h)^6)\) target columns have \(h^{0.99}\) such sources. This calculation is independent of the actual row values of the old list. It does not bound projections from the \(O(hJ_h)\) remaining marked sites.
