# Freezing exceptional columns for the six-point comparisons

12 December 2026

This extends [the sparse estimate](bridge_six_sparse.md) using the [pair propagation lemma](bridge_pair_closure.md). The exceptional positions can keep their actual original letters if we leave out one specified family of very long triangles. In this statement all private points of either rectangle are required to be in distinct columns across the six points. Owners and four-point tests are separate.

The [distant-angle application](bridge_six_closed.md) supplies the omitted family in a second step.

## Statement

Sample the same independent word of length \(n\), with point probabilities at most \(3/h\). Test legality with the same margins as in [the near-cut proof](bridge_six_near.md). In particular, any list of points from a legal word has at most one tilted rectangle with three points of the list and a given completion \(W\). We take eligible cuts before column \(x\) at distance at least \(10h^2\) from either end. One may restrict to a prescribed interval of at most \(2h^2\) future columns, for example the first \(L\) columns, testing configurations whose required future positions all lie in the interval. Earlier points can be anywhere in the past. Longer constant multiples work with the corresponding margins.

At a cut, keep the past and a set \(F\) of future columns with their actual letters. The remaining future columns are free. For every free \(v\), take the capped load
\[
 Z_{xv,F}=\frac3h\sum_{y=1}^h\min\left(1,
          \sum_{E\ {\rm prescribing}\ (v,y)}(3/h)^{s(E)-1}\right)
\]
over distinct free prescriptions matching the kept letters, with \(s(E)\) the number of prescribed free letters. Include the six-point tests from two tilted rectangles meeting at a common unprescribed point \(W\). We may include tests on just free letters as well as tests meeting either set of kept letters. As before the cap is implemented by individual row bans wherever the inner sum reaches one. Tests with all letters kept are excluded by legality.

Omit a six-point test if one of its two triangles has the following form. Its rectangle has horizontal span greater than \(h^{1.90}\). Its short horizontal pair at one end consists of a free point \(V\) and a point \(P\) in \(F\), while the third private point \(Q\) is in the past at the other end. The fourth corner is \(W\). Both the case with \(P,Q\) adjacent and the case with \(P,Q\) opposite are omitted. No other omission is necessary in the result below.

**Theorem.** Fix \(\eta>0\). The joint probability of legality and at least \(nh^{-0.0002}\) eligible cuts where no \(F\) of size at most \(\lceil h^{0.06}\rceil\) gives \(Z_{xv,F}\le\eta\) at every free site is at most
\[
                         \exp(-n h^{-1+0.0001})
\]
for sufficiently large \(h\). One may prescribe in advance an arbitrary initial subset of at most \(h^{0.03}\) future columns at each cut, even depending on the word, and require \(F\) to contain it. The probability bound is simultaneous over those initial subsets.

Thus there is a reduction to controlling near-frozen triangles. It does not by itself give an exit in the full transfer graph. In particular the omitted tests cannot be dropped from a validity argument.

## A sequence of exposures at one cut

Put \(t=\lceil h^{0.06}\rceil\) and \(k=100000\). Begin with the moving cut method of [the four-point proof](bridge_cut_dispersion.md), discarding branches having no legal completion. Let \(S\) be the previously exposed letters before choosing a cut. In geometric estimates at this cut use as old pins only members of \(S\) in the past. Keep the initial availability exclusions for proximity and occupancy, with sufficiently large absolute constants in the neighborhood radii. One further exclusion will be given below. The total old budget throughout is at most \(n h^{-1+0.0001}\) up to a fixed constant.

At a failing cut begin with an initial set of at most \(h^{0.03}\) frozen positions. At every stage with at most \(t\) frozen positions there must be a heavy free column by failure. We make \(t\) trials at this cut. In each trial use the \(k\)-th moment at a candidate free column. Freeze it at its actual row only if a full-cost condition interrupts the expansion. The last section gives the precise rule. If a position already belongs to \(S\), its row is known when needed. A position of \(S\) still free for the bridge is always charged as a free variable, regardless of its known original value.

Every expanded factor can expose at most five further past letters. Throughout this list there are at most \((5k+2)t\le h^{0.061}\) further pins, called additional pins. These include both the newly exposed past letters and all currently frozen future letters. The old list does not change during a list of \(t\) positions. Known future letters enter the geometric pin counts only when frozen. Later I will bound the number of steps which must be allowed full cost. It is important that the bounds are valid using the *final* union of additional pins on a branch.

For a long span \([D,2D)\), \(D=h^{1+\beta}\), meaning a span greater than \(h^{1.02}\), the short gap is at most \(J=O(h^{1-\beta})\). Use
\[
      M_D=O(h^{\beta+0.002}),\qquad K=O(h^{1.002}),\qquad
      H=O(h^{0.061})
\]
for the old count in range \(O(D)\) of the cut, all pins in the region, and all additional pins plus the old pins within \(O(h^{1.02})\) of the cut, respectively. Constants in radii may be enlarged by fixed factors. The occupancy bounds give these estimates. We suppress \(h^{o(1)}\) from divisor estimates, dyadic sums and constant choices of roles. For the first rectangle use scale \(D'=h^{1+\alpha}\), short gap bound \(J'\).

## Counting the first rectangles

As in the near-cut proof, the second rectangle is the one prescribing the free column \(v\). For the first one put \(A_i(W)\) equal to the number of possibilities with \(i\) pinned private points, times \(h^{i-3}\), and put \(A=\sum_i A_i\). Factors of three from new prescriptions are absorbed in constants. For \(i=2\), a superscript \(d\) indicates that a pinned point is diagonally opposite \(W\), and \(o\) that the pins are opposite one another. These bounds are unchanged by the extra pins,
\[
\begin{aligned}
 A_0&\ll h^{-1},\qquad A_3\le1,\qquad
 \sup(A_1+A_2^d)\ll K/h,\\
 \sum_W A_1&\ll K,\quad \sum_W A_2^o\ll K^2/h,\quad
 \sum_W(A_2+A_3)\ll K^2.
\end{aligned}                                                     \tag{1}
\]
Indeed use the shape count at one vertex, the fixed-norm bound on a diagonal, \(O(h)\) rectangles per pair up to divisor factors, and the fact that a triple includes a diagonal. The bound \(A_3\le1\) uses legality.

Call \(W\) close to the future if \(W_x\ge x-C h^{1.02}\) for a sufficiently large constant \(C\). This includes every point in the future interval and the whole region within \(O(h^{1.02})\) of a free \(v\). In this region
\[
           A_1(W)\ll h^{-0.939},\qquad
           \sum_{W_y} A_2(W_x,W_y)\ll h^{0.063}.               \tag{2}
\]
For a short first rectangle all pins are among the \(H\) points counted above. In a long one a close partner of \(W\) is also among these points. For one far pin a known long leg leaves \(O(J')\) choices for the other leg since the least nonzero vertical step is \(\gg D'/h\), and a known diagonal leaves divisor choices. All old far pins are within \(O(D')\) of the cut since \(D'>h^{1.02}/2\). Thus \(A_1\ll(Hh+M_{D'}J')/h^2\). For \(A_2\) with one of the \(H\) pins, there are at most \(O(HK)\) pairs. Two far old pins must be a short pair, giving \(O(M_{D'}J')\) choices. Two prescribed vertices and the abscissa of a third give at most divisor counts, proving (2).

### A cumulative set of possible completions

For any branch prefix form a set \(\mathcal U\) of points close to the future which can be completions \(W\) using three pins in the first rectangle. Use all old past pins and current additional pins. The set increases with the pins. There is a decomposition into two types, allowed to overlap.

* The first type comes from a long first rectangle with both far pins old. A near pin \(P\) is among the \(H\) points. The pair at \(P,W\) is a perpendicular translate of the old far pair. Include all such outputs, retaining the identity of the starting pin and its scale.
* Short rectangles give \(O(H^3)\) outputs. Long ones with an additional far pin give \(O(H^2(\min(M_{D'},J')+H))\) outputs. Indeed choose the near and additional far pins and then the other far pin within the short gap. These make the second type, of size \(O(h^{0.624})\) up to \(h^{o(1)}\).

At each scale the old far pairs generate at most \(N\ll h^{1.004}\) line-shift pairs with multiplicity \(\lambda\ll h^{0.502}\) on a single line, by the projection argument in [the near proof](bridge_six_near.md#lines-and-a-few-further-cut-exclusions). The incidence count on any \(H\) points is at most
\[
          O\left(N+H\lambda+(NH)^{2/3}\lambda^{1/3}\right) h^{o(1)}
                                    \ll h^{1.004+o(1)}.         \tag{3}
\]
To see this split by dyadic multiplicity \(b\), and apply the ordinary point-line bound to at most \(N/b\) distinct lines with weight \(2b\). The ordinary bound follows by summing the rich-point estimate of [the mixed proof](bridge_long_mixed.md) or by the same planar drawing argument. Each incidence determines one shift output. Hence \(|\mathcal U|\ll h^{1.004}\) including both types, uniformly for the final list of pins.

We include in the second type a few more points to deal with two first pins, one close and one far. For \(W\) close to the future, if this part of \(A_2(W)\) exceeds \(h^{-0.02}\), at some long scale and some close pin \(P\) there are at least \(h^{0.91}\) distinct old far pins \(Q\) up to role, for large \(h\). Indeed two additional pins alone cost \(O(H^2/h)\), and there are only \(H\) choices of \(P\). Three specified corners fix the fourth up to bounded roles. Thus \(\alpha\ge0.90\). All these \(Q\) lie on a line perpendicular to \(PW\) through either \(P\) or \(W\), choosing one role. There are \(O(K^2/h^{1.82})\ll h^{0.184}\) such rich lines by counting pairs on them. For each line and \(P\), if the line passes through \(W\), project \(P\) onto the line. If it passes through \(P\), \(W\) is on the perpendicular through \(P\) at nonzero horizontal distance at most \(J'\ll h^{0.10}\). Thus including all these candidates adds \(O(h^{0.345})\) points to the second type. Define this enlargement by the rich lines and all potential \(P\), so it too is monotone.

## One factor away from the expensive steps

The counts below concern a single expansion under its current pins. Use the cap and the merging rules of the near proof. In particular, one may bound a class of tests just by \(3/h\) times the number of target rows it can prescribe when the pins already determine the second rectangle. For identical unpinned prescriptions on both free and as-yet unrevealed past points, keep only one witness. Then each newly prescribed past letter costs at most \(3/h\) in expectation, while every free letter has that numerical weight already. We describe exceptional conditions depending only on pins available *before* this factor. If any holds, one can stop expanding the moment at this step, as explained below.

Let \(j\) count pinned private points on the second rectangle. First suppose \(d=|W_x-v|\le C_1 h^{1.02}\). Then \(W\) is close to the future.

* With \(j=0\), a second shape specifies \(W_x\), so (2) and the \(O(h^2)\) shape count handle \(A_0,A_1,A_2\) after paying \(h^{-3}\). For \(A_3\), let \(\Gamma(v)\) be \(h^{-3}\) times the number of second rectangles using any \(W\in\mathcal U\) and prescribing a private vertex in column \(v\), with no pin conditions. Allow full cost at a step if \(\Gamma(v)>h^{-0.01}\). Since a specified \(W\) allows \(O(h^2)\) shapes summed over \(v\), even the final \(\sum_v\Gamma(v)\ll h^{0.004}\). Thus this can stop at most \(h^{0.014+o(1)}\) trials, since stopped trials freeze distinct columns.
* With \(j=1\), the positions of the pin, \(v\) and \(W_x\) determine both horizontal leg changes, hence their vertical counterparts up to divisors. For pins among \(H\) this gives \(O(Hh^{1.02})\) choices of second rectangles. For a remaining old pin the span is long and its distance to \(v\) is of order \(D\), so choosing the short leg length suffices, giving \(O(M_D J)\) choices. Use \(A(W)\ll h^{0.063}\) and pay \(h^{-2}\).

For \(d>C_1h^{1.02}\), the two vertices are at opposite ends of a long rectangle, so \(d\asymp D\). The following bounds apply whether \(W\) is in the past or future.

* With \(j=0\), at fixed \(W\) there are \(O(J)\) choices of shape up to divisors. Thus (1) gives \(O(J h^{2.004-3})\ll h^{-0.016}\) for \(A_1,A_2,A_3\), and \(A_0\) is handled by all shapes and their \(O(h)\) translations in height.
* With \(j=1\), for \(A_2^o\) use the same \(O(J)\) count at \(W\), summing over possible pins automatically since each shape has only boundedly many roles. This costs \(O(J K^2 h^{-3})\). For the other terms a pin far from \(v\) gives \(O((M_D+H)J)\) choices and the supremum bound \(O(h^{0.002})\) suffices. A near pin lies among the \(H\) points. For a fixed pin the possibilities have at most \(h^{o(1)}\) points \(W\) per column by the three-column argument. Before paying \(h^{-2}\), \(A_0,A_1\) cost \(O(h+K)\) per pin. For \(A_2^d,A_3\) split the first rectangles here only at \(h^{1.12}\). Above this length, if there is a close first pin there are \(O(Kh^{0.88})\) possible abscissas for \(W\) and the supremum is \(O(h^{0.002})\). Otherwise two pins must be far partners, so the sum of \(A_2^d\) even over all \(W\) is \(O(Kh^{0.88})\) by the pair bound. Below this length group the abscissas into intervals of length \(\lceil h^{1.12}\rceil\). With \(B\) pins in the tripled interval we have \(\sum B\ll K\). The \(A_2^d\) sum per interval is \(O(Bh^{0.12})\) by fixing the opposite pin. For \(A_3\) use \(\min(B^3,h^{1.12})\le B h^{2.24/3}\), by legality. Thus even after multiplying by \(H\) for the near second pin, all costs are \(O(h^{-0.05})\) or smaller up to divisor factors.

### Two pinned points in the second rectangle

A short span gives \(O(H^2)\) pin pairs with divisor choices at fixed \(v\). Here and whenever the two pins determine the second rectangle up to divisor choices, we can use a bound by the number of target rows without any first-rectangle factor. Take a long span next.

If there is a near pinned partner \(P\) of \(v\), the other pin \(Q\) is far. With \(Q\) additional there are \(O(H^2)\) choices. At spans at most \(h^{1.90}\) the \(O(HM_D)\) choices with \(Q\) old also suffice, costing \(O(h^{-0.037})\). For larger spans and \(Q\) old, a future \(P\) belongs to the omitted family. A past \(P\) must be additional, since its distance to the cut is at most \(J<h^{0.99}\). Apply the last available-cut exclusion in [the near proof](bridge_six_near.md#lines-and-a-few-further-cut-exclusions), with richness \(h^{0.915}\) in place of \(h^{0.99}\). Specifically at fixed nonzero gap \(r=v-P_x\), the point \(P\) lies on a line perpendicular to \((r,s)\) through \(Q\) or \(Q-(r,s)\), where \(s\) is the vertical increment from \(P\) to the target. Distinct target rows require distinct directions. The standard rich-line estimate on \(O(M_D h)\) lines, summed over gaps and cuts, loses a fraction at most
\[
              \frac{J^2}{D}
                    \left(\frac{M_D h}{h^{0.915}}+
                         \frac{M_D^2h^2}{h^{2.745}}\right) h^{o(1)}
                            \ll h^{-0.63+o(1)}.
\]
For instance at \(\beta=0.9\) the second exponent is \(-0.641\), and it decreases thereafter. This leaves \(O(H h^{0.915})\) targets, sufficiently few.

If the two pins instead form the far pair and one is additional, there are \(O(H(\min(M_D,J)+H))\ll h^{0.563}\) choices. Suppose both are old. The point \(W\) is close to the future. There are \(O(M_D\min(M_D,J))\ll h^{1.004}\) second pairs, each giving just one \(W\) up to roles since the target column is fixed. For any \(W\in\mathcal U\), charge only the distinct target rows from this whole class. Allow full cost at a step whenever there are at least \(h^{0.99}\) such rows at the current \(v\), summed over all scales. This condition will be counted below. Away from this condition their cost is \(O(h^{-0.01})\).

For \(W\notin\mathcal U\) there is no \(A_3\) term. Equations (1) and (2) control \(A_0,A_1\). Short first rectangles give \(A_2\ll H^2/h\), while long ones with a close pin give \(O(h^{-0.02})\) by the rich-line enlargement above. With both first pins far, if one is additional there are \(O(h^{0.563})\) choices, again sufficient after paying \(h^{-1}\) for the remaining first point.

This leaves two old far pins on each rectangle. The rich-point count in [the sparse proof](bridge_six_sparse.md#two-first-pins) works unchanged. For clarity, the old first pairs give \(T(W)\) distinct line-shift pairs through \(W\). Repeated shifts at a fixed \(W\) require the same remaining letter, so need be counted only once. If \(T(W)<h^{0.99}\), the total cost is \(O(h^{1.004+0.99-2})\). Otherwise there are at most \(h^{0.014+o(1)}\) such \(W\) and their summed \(T(W)\) is at most \(h^{1.004+o(1)}\) by the weighted incidence estimate. At each given \(W\) the second gap is fixed, so only \(O(M_D)\) old second pairs are possible. This suffices for \(\beta\le0.986\) as the cost is \(O(h^{1.004+0.988-2})\). At larger scales the target is within \(O(h^{0.014})\) of a rich \(W\). Allow full cost at all such columns. There are at most \(h^{0.028+o(1)}\) of them, using only the old list.

These estimates prove that on any step not allowed full cost the conditional expansion of a factor costs at most \(h^{-0.003}\), uniformly including all scale sums.

## Bounding the number of full-cost steps

The conditions involving \(\Gamma\) and the rich \(W\) of the two-old-pair estimate have already been counted. It remains to count steps with \(h^{0.99}\) distinct rows from second pairs translating to \(W\in\mathcal U\). Use the final lists of pins for upper bounds. For each such step choose a common class of at least \(R=h^{0.99-o(1)}\) different target rows, splitting by the type of \(W\) and dyadic scales. Retain one witness per row, including its original starting pin for the first type. Write the old second pair as \(B,C\), with \(C-B=g(p,q)\) primitive after removal of \(g\). The target has the form \(B+t'(-q,p)\) and \(|q|\gg h^\beta\).

By [the source reuse calculation](bridge_pair_closure.md#reuse-of-a-source), at \(\beta\le0.95\) at most \(h^{0.014+o(1)}\) steps can occur. Indeed \(M_D^2\ge R\) forces \(\beta\ge0.493-o(1)\), the intersections of the sets of sources for any two columns have size at most \(h^{0.952+o(1)}\), and the total universe has size \(h^{1.004+o(1)}\). Apply Cauchy to source multiplicities as there. This argument does not require \(W\) to be in the future.

At \(\beta>0.95\), for a source used again at another chosen column \(v'\) we have \(q\mid v-v'\). For a fixed column \(v\) there are at most \(t\) such \(v'\) to try and only divisor choices for \(q\). The target row differs from \(W_y\) by a multiple of \(q\), with \(O(h^{0.05})\) choices. For the second type of \(\mathcal U\) this gives at most \(O(t h^{0.624+0.05})=o(R)\) distinct rows from reused sources. For the first type at \(\alpha\le0.70\), choose the original starting pin among \(H\), and \(W_x\) within \(O(h^{0.05})\) of \(v\). This fixes the first gap and gives \(O(h^{0.702})\) first sources, each specifying \(W_y\). Thus at most \(O(t H h^{0.05+0.702+0.05})=o(R)\) rows come from reused sources. Each such step consumes at least \(R/2\) unshared sources, so these steps also number at most \(h^{0.014+o(1)}\).

All remaining full-cost steps have \(\beta>0.95,\alpha>0.70\) in the first type. The chosen starting pin lies within \(O(h^{0.30})\) columns of the target. If it is in the past, the target is within that distance of the cut. If it is frozen in the future it belongs to an earlier chosen column. Only full-cost steps are used to add frozen positions after the initial set. Tracing back through their starting pins therefore ends at an initial column, the cut, or a previously counted full-cost step. The number of choices of these starting locations is at most \(h^{0.03+o(1)}\). Along a prefix with at most \(t\) additions, every such descendant is within \(O(h^{0.36})\) of a starting location. Within one such interval each old source of second scale \(\beta>0.95\) gives at most one target column since its horizontal translation step is \(\gg h^{0.95}\). Dividing the source count by \(R\) gives at most \(h^{0.014+o(1)}\) additions per starting location. The full-cost steps together number at most \(h^{0.044+o(1)}\). This bound applies to every prefix, using only exposures made up to that point.

## Iterating at the same cut

Here is the precise branching argument. Write \(E\) for the event in the theorem, and maintain its indicator throughout. The initial set may depend on the word. At a chosen failing cut sum over all initial sets of the stated size, retaining on a branch the event that this initial set admits no successful extension of size at most \(t\). This costs at most \(\exp(O(h^{0.03}\log h))\) choices. Reveal the actual letters there by partitioning into their possible values. This incurs no extra multiplier on the sum of conditional probabilities.

At the start of a trial, on the maintained event at least one free \(v\) has \(Z_{xv,F}>\eta\). Multiply the indicator by
\[
                        \eta^{-k}\sum_{v\ {\rm free}} Z_{xv,F}^{\,k}.
\]
For each \(v\) expand its factors successively, testing the full-cost conditions before each factor, on the pins exposed so far. If at any stage such a condition holds, stop the trial, bound the remaining factors by \(3\) apiece using the cap, and freeze that column at its actual letter. This is a full-cost trial. If the expansion reaches the end without a stop, **do not freeze the chosen column**. There is no need for distinct columns in successful moment expansions. In both cases retain the newly exposed past pins for later trials at this cut. Unrevealed past letters remain independent under the background product law when calculating the coefficients of the pointwise majorants. The maintained event itself is always left inside the unevaluated conditional probabilities.

Run \(t\) trials. Branches can never exhaust the freezing budget, since stopped trials have distinct columns, counted by the prefix bound above. Indeed at most \(h^{0.03}+h^{0.044+o(1)}<t\) columns can be frozen in any prefix. The estimates for additional pins use the whole bound \(t\) on trials. Notice that the choice of stopping before expanding a factor depends only on exposed letters. A stopped branch need not certify a large *actual* load at its column. What matters is that its stopping condition is covered by the deterministic prefix bound.

For either type, the sum over candidate columns and \(\eta^{-k}\) cost at most \(O(h^2)\eta^{-k}\) per trial. A completed trial has the extra factor \(h^{-0.003k}\) by the one-factor bound. For a stopped trial sum over the at most \(k\) stopping depths and use \(k3^k\) instead. Summing over binary strings of trial types costs at most \(2^t\). Even after paying for the initial sets, the total multiplier of the child probabilities after \(t\) trials is at most \(h^{-100t}\) for sufficiently large \(h\).

Finally apply the outer moving-cut iteration with
\[
                m=\left\lfloor
                     \frac{n h^{-1+0.0001}}{(5k+2)t}
                   \right\rfloor .
\]
There are at most \((5k+2)t\) newly exposed letters per iteration, including the initial set. Recompute available cuts from the enlarged \(S\). On \(E\) at least \(nh^{-0.0002}/2\) failing cuts are available, so averaging over the cuts costs at most \(2h^{0.0002}\) per iteration. Iterating and bounding the last conditional probabilities by one gives at most \(h^{-90tm}\le\exp(-n h^{-1+0.0001})\) for sufficiently large \(h\). When there are no eligible cuts the event is empty. Otherwise \(n\ge20h^2\), so the floor causes no problem.

The selective freezing rule is useful here. Freezing after every completed moment as well would allow new starting locations for the propagation chain, and the count of full-cost trials would no longer follow from the estimate above.
