# Charging disagreements at rows that prevent insertion

12 December 2026

Write
\[
    G=(\log h)^2(\log\log h)^2,\qquad R=G/h,\qquad
                       J_h=(\log\log h)^2.
\]
Use the full singleton graph of the balanced row cut \(\pi\) with all its owner tests. Let \(C\) be any recurrent component of rate at least \(\lambda_Q\). We work at a sufficiently large fixed height. Write \(q=\lfloor h^2/4\rfloor\).

**Theorem.** There are sets of rows \(D\subset H\) with
\[
                    |D|=O(J_h),\qquad |H|=O((\log h)^6)
\]
such that every cross pair avoiding \(D\) and having at least one endpoint outside \(H\) has an insertion on a return through \(C\). In particular the number \(s_C\) of individually returning labels satisfies
\[
                     q-s_C=O(h(\log\log h)^2).                 \tag{1}
\]
For the labels in the assertion there is a common block and retained set, with at least \(h^2/8\) possible insertion columns per label in the middle interval of length \(L\). This last conclusion holds on a fraction bounded below by an absolute constant of the blocks of a typical path. The sets \(D,H\) for these individual blocks may vary.

There are two different estimates here. A union bound over the lists used in the proof of [component insertion](component_insertions.md) suffices for the number of rows occurring frequently on the retained set. For a row that could prevent insertion even when the other row is rare, the [horizontal test](horizontal_retained.md) requires many occurrences of the wrong actual color for the clock. We charge a logarithm squared for each such occurrence in a sparse region.

## A logarithmic loss for actual color disagreements

Use the long pieces from [the product cover](bridge_products.md) on a word of length \(n\). On each such piece write \(T(x)\) for its quadratic phase, and \(\Gamma_x=\pi(y_x)\) for the actual color. Let \(M\) contain the positions outside long pieces, those with \(c_0(y_x)\ne T(x)\), and all letters in exceptional rows where \(\pi\ne c_0\). These definitions imply \(x\in M\) whenever \(\Gamma_x\ne T(x)\).

We may assume outside an exponentially small fraction of paths that
\[
             |M|\ll n(\log h)^5/h+O_h(1).                       \tag{2}
\]
The product cover gives the bound for the first two types with \(G\) in place of \((\log h)^5\). For the last type use \(r=O(G)\) exceptional rows. Under a covering product the probability per site is \(O(G/h)\), and the binomial tail above \(n(\log h)^5/h\) costs at most \(\exp(-\Omega(n(\log h)^5/h))\). This absorbs the comparison cost \(O(n(\log h)^4/h)\) in the logarithm.

Put \(A=h^{1.06}\). Let \(U\) consist of the sites in long pieces such that

* \(\Gamma_x\ne T(x)\),
* \(x\) is at distance at least \(10A\) from either end of its piece,
* the interval of radius \(10A\) about \(x\) contains at most \(h^{0.30}\) members of \(M\).

We claim that outside an exponentially small exception
\[
                       |U|\ll n J_h/h+O_h(1).                  \tag{3}
\]
This includes a disagreement caused by an exceptional letter with \(c_0(y_x)=T(x)\). The argument does not need to know which row gave the disagreement.

Use the weighted counting bound (3) and the fixed-data estimate (4) of [the quadratic slope proof](quadratic_slope.md#keeping-track-of-the-cost-of-misplaced-letters). In that notation the sets \(X,H\) mark incorrect reference letters, classified according to whether their actual color is wrong or right. Here \(H\) in that citation denotes a set of positions, unrelated to the row set of the theorem. Fix the bad starts, long-piece phases, \(X,H\), and also fix a candidate list \(U\) of size \(u\). We may require that the density and end restrictions above hold with \(M\) replaced by
\[
                 M'=\{\text{positions outside long pieces}\}
                                      \cup X\cup H\cup U .
\]
These are necessary for the actual list since \(M'\subseteq M\). We need no record of the other exceptional letters.

Retain the reference geometric tests of the slope proof off \(M'\). The sum for the old data before choosing \(U\) was at most \(\lambda_Q^n\exp(O(nR)+O_h(1))\). For a fixed choice of \(U\) we can erase its extra sites in the geometric tests at an additional cost \(\exp(O(u))\). Indeed reinsert independent reference letters and restore the omitted tests by the erasure estimate there. One can then allow all \(h\) choices at each extra site, with at most a constant ratio to the reference alphabet size. The important factor \((C_1r/h)^{|H|}\) in the fixed-data estimate is unchanged since a wrong actual color cannot be in that set. When we relax the letters at \(U\) in this count, we still impose the following exclusions, which are necessary in the original words.

### A family of forbidden triples

For each \(x\in U\) use the [target triples](local_phase_departures.md#target-triples) with the common scale \(Y=h^{0.04}\). Choose coprime positive \(a,b\) with
\[
              Y^{3/4}\le a\le Y,\qquad
                     Y^{1/4}\le b\le Y^{1/2}.
\]
Based at the intended missing point \((x,y)\), take perpendicular legs
\[
                      (ga,gb),\qquad (tb,-ta)
\]
where \(g,t\) are positive multiples of four and \(gb,ta\in[h/16,h/8]\). The three prescribed columns are distinct and within \(O(hY)\) of \(x\), in its piece. Choose \(y\) in the middle third with \(c_0(y)=T(x)\) and \(\pi(y)=c_0(y)\). There are \(\gg h\) choices. All three black points have their reference colors since both coordinates change by multiples of four. The missing row is ordinary and its color differs from the original singleton color at \(x\), so this triple is forbidden for the owner tests.

Discard choices meeting \(M'\) at a prescribed site. For each direction there are \(\gg h/b\) and \(\gg h/a\) choices of the two multipliers. Each prescribed abscissa determines one of them given the other, so the relative cost of the discards is \(O(h^{0.30}Y/h)=o(1)\). The coprime reciprocal sum is \(\gg\log^2 Y\) by the dyadic count of the target-triples proof. Hence each \(x\) gives \(\gg h^3\log^2 h\) prescribed triples. These prescriptions are distinct across all targets, since three corners determine the missing point, and the legs are distinguished by their horizontal lengths and primitive directions.

### The conditional cost of avoiding all targets

For a variable in the reference product off \(M'\), each target site contributes at most \(O(h^2Y^2)\) triples at that variable, by fixing one abscissa, choosing the directions and the other multiplier, and allowing the vertical translation. Thus the probability sum is \(O(Y^2/h)\) per target. If any target meets this variable, every contributing target lies within \(O(hY)\) of that one. There are at most \(h^{0.30}\) of them by the restriction with \(M'\). The combined load is \(o(1)\).

Conditional on avoiding all retained geometric exclusions and any earlier target triples, each next triple still has probability at least \(c_1 h^{-3}\) for an absolute \(c_1>0\). For clarity, first condition on only the exclusions disjoint from the three sites and then prescribe the target. The earlier compatible targets meeting just one prescription still have total remaining load \(O(h^{0.30}Y^2/h)\), since prescribing the height fixes the vertical shift. Two prescribed points give divisor choices on a diagonal, or \(O(h/Y^{1/4})\) possibilities if adjacent, since the primitive perpendicular has vertical component at least \(Y^{1/4}\). Each requires a further letter. No previous target uses all three prescriptions. The compatible geometric events touching the pins cost \(h^{-1+o(1)}\) in all by the [pin estimate](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation). No geometric test is entirely prescribed. Therefore the total remaining probability on the unconditioned free letters is \(o(1)\). Conditioning on the disjoint exclusions increases each of these probabilities by at most two by the conditional local lemma, using the small loads before prescribing. The stated lower bound follows since the target has independent probability at least \(h^{-3}\).

Consequently the additional factor for avoiding all these triples is at most \(\exp(-c_2 u\log^2 h)\). Sum first over the old data as in the slope proof, preserving their weighted bound, and then over choices of \(U\). For any lower cutoff \(u_0\) the total is bounded by
\[
 \lambda_Q^n \exp(O(nG/h)+O_h(1))
         \sum_{u\ge u_0}\binom nu\exp(O(u)-c_2u\log^2h).
\]
For \(u_0=C n J_h/h\), the binomial cost is \(\exp(O(u\log h))\). Take \(C\) sufficiently large. This proves (3) since \(J_h\log^2 h=G\). Here it was essential to apply the targets to the geometric count of the reference pieces. Comparing just with the unrestricted product instead would lose \(O(n\log^4 h/h)\) in the exponent.

## Keeping a list of size \(h(\log h)^6\)

We give the parameter changes for component insertion. Keep the absolute exponents \(\nu,e,\zeta,\tau\) there fixed. In particular, \(\tau\) stays positive independently of the following budget. Instead of using the full allowed number \(h^{1+e}\) of old letters, stop at
\[
                       B=\lfloor h(\log h)^6\rfloor .
\]
The one-factor estimates all apply unchanged. The auxiliary lists of \(h^{3\tau}\) points within a step are unchanged as well.

Use blocks of length \(5L\) with their margins, and middle interval \(I\) of length \(L\) as in component insertion. We can require local records with at most \(C h(\log h)^5\) exceptional sites and marks, and \(C(\log h)^5\) long-piece ends. Here and below \(C\) in numerical bounds can be any sufficiently large absolute constant. Indeed (2), the \(O(nG/h)\) wrong slope bits and the \(O(nG/h^2)\) long-piece ends give these requirements by averaging over block placements, with a loss as small a fixed fraction as desired. The usual exclusions of blocks meeting majority slope changes have vanishing cost. A piece of a different slope has each of its positions next to a wrong bit, a reference error or an end, just as in component replacement. There are at most
\[
                      \exp(O(h(\log h)^6))
\]
such records on an enlarged block by choosing the locations and phase bits.

For a fixed record the insertion iteration still uses \(k=\lceil h^{2\tau}\rceil\) and a multiplier at most \(h^{-k\tau/4}\) at each step. We may take the load threshold \(\eta=h^{-\tau/6}\), since
\[
           h^{O(1)+2h^\tau}\eta^{-k}h^{-k\tau/2}
                                      \le h^{-k\tau/4}.
\]
There are \(\lfloor B/(5k)\rfloor\) steps, giving an exception of probability \(\exp(-\Omega_\tau(h(\log h)^7))\) under an independent product even after summing over the records. This argument tests every possible early assignment as in that proof. A successful list is required for a given record, without prescribing which list must work.

The retained sets \(F(S)\) of that argument still have size at most \(h^{2-\zeta}\). Their number over all records and all lists of at most \(B\) supplied positions with their heights is at most
\[
                         \exp(C_3 h(\log h)^7).                \tag{4}
\]
Thus the prescribed-pair lemma still applies, since its allowed family is larger. In the following estimate we use the smaller count (4).

For a fixed one of these sets \(F\) let \(n_y\) be the number of original occurrences of row \(y\) at its positions. Define
\[
                  H=\{y:n_y>h/64\}.
\]
For any \(k_0\) specified rows the probability under a covering product that all belong to \(H\) is at most
\[
               \binom{|F|}{b}(3k_0/h)^b,\qquad
                             b=\lceil k_0h/64\rceil .
\]
This is zero if \(b>|F|\). Otherwise it is at most \((C_4 h^{-\zeta})^b\), since \(|F|\le h^{2-\zeta}\). Take \(k_0=\lceil C_5(\log h)^6\rceil\) with \(C_5\) sufficiently large in terms of \(C_3,\zeta\). The bound absorbs (4) and the choice of rows, leaving at most \(\exp(-\Omega(h(\log h)^7))\). This proves \(|H|=O((\log h)^6)\) simultaneously for all candidate sets. The use of a prescribed family is necessary. An arbitrary set of retained positions could deliberately select the occurrences of many rows, as in the [sawtooth example](horizontal_retained.md#an-example-with-all-horizontal-positions-blocked).

All the product estimates here pass to a leading path. For instance, failure on any fixed positive fraction of the enlarged blocks yields \(\gg n/h^2\) failures with disjoint margins, which are independent under the covering product. The choice of the blocks costs \(\exp(O(n\log h/h^2)+O_h(1))\), whereas the probability loss is \(\exp(-\Omega_\tau(n(\log h)^7/h))\). This absorbs the product comparison and covers all lists. If the recording rule uses data outside the enlarged interval, take the union over local records first, so that the block failure involves only its own letters.

## From the two counts to returns

It remains to use (3) only where its sparsity condition holds. Discard candidate insertion columns in any of the following sets of the original length-\(n\) word.

* Sites outside long pieces or within \(11A\) of a piece end.
* Sites with more than \(h^{0.30}\) members of \(M\) within distance \(11A\).

The first cost is \(O(nG/h+nA G/h^2)+O_h(1)\) by the product cover. The second is \(O(A |M| h^{-0.30})\), which by (2) is \(o_h(1)n+O_h(1)\). Outside a vanishing fraction of blocks these removals cost \(o_h(h^2)\) positions inside \(I\). A remaining \(x\) has every point within distance \(h\) in the same long piece. Any such position where \(\Gamma\ne T\) must belong to \(U\).

By (3) and averaging, require in addition at most \(C_6 h J_h\) members of \(U\) on the enlarged block. This loses an arbitrarily small fixed fraction of blocks by taking \(C_6\) large enough. All data restrictions and insertion assertions therefore hold together on a fraction bounded below by an absolute constant on a typical path. One can use the same conclusion under the stationary Perron measure since the exceptional fraction of paths is exponential at fixed height.

On such a block fix one successful retained set \(F\). Let \(m_y\) count its occurrences of row \(y\) in \(U\), and set
\[
                      D=\{y:m_y>h/64\}.
\]
Then \(D\subset H\) and \(|D|\le64C_6 J_h\). If \(a,b\) have opposite actual colors, neither is in \(D\), and \(b\notin H\), choose \(x\) among the surviving sites of \(I\) with \(T(x)=\pi(a)\). This has \(h^2/4-o(h^2)\) choices, since the phase is balanced on every four consecutive columns and the number of pieces in range is \(O((\log h)^5)\). The site count here holds for both colors.

As in [the horizontal calculation](horizontal_retained.md#a-sufficient-condition-for-either-orientation), a retained occurrence at \(p\) in row \(a\) that follows the actual clock cannot block \(x\) by an odd \(j=|x-p|/2\). At most \(O(G|F|)=o(h^2)\) positions can be blocked by the remaining exceptional values of \(j\). Every other retained occurrence in row \(a\) that could affect \(x\) is counted by \(m_a\), since \(|x-p|\le h\). Thus the additional cost for this row and **all** occurrences in row \(b\) is at most
\[
                        h(m_a+n_b)\le h^2/32 .
\]
The other exclusions of component insertion have size \(o(h^2)\). This leaves at least \(h^2/8\) possible sites. If instead \(a\notin H\), exchange the roles. Closing through the original histories gives the returns.

Finally at most \(h|D|+|H|^2=O(hJ_h)\) labels fail the stated condition. This proves (1). One may use this smaller exceptional count in the [lower bound for the insertion factors and the vacancy count](component_label_product.md#size-and-number-of-positive-factors). In the proof of the quantitative factor bound use the positive fraction of successful blocks just obtained in place of \(1/2\), and the same decreased \(\eta\) as above. This improves the number of positive factors. It does not remove the possible obstruction from the remaining rows.
