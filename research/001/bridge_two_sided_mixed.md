# All mixed comparisons with old letters on either side

12 December 2026

I use the setting of [the two-sided estimate](bridge_two_sided.md) and the parameters of [the narrow interval bound](bridge_narrow_witnesses.md). The latter parameters are much smaller than those needed for the six-point argument. The new estimate includes the omitted case of [the earlier joint argument](bridge_joint.md). It uses a larger exceptional set and has a different conclusion about the positions kept.

**Proposition.** Take \(S\) with \(|S|\le h^{1+e}\) on an interval of length \(O(h^2)\), including the margins. Enlarge the exceptional set in the two-sided estimate by at most \(h^{1-a/4}\) columns. At every remaining \(v\), for every subset of these old pins and at most \(K=O(1)\) additional pins, the one-factor conditional cost of all mixed comparisons is at most \(h^{-\nu/2}\). This is uniform over the kept positions, decided before the factor, including the case where every exceptional column is kept at its original value. As there, the pins are in distinct columns different from \(v\). Only the column set \(S\) with its old heights is used to choose the enlargement.

A comparison has a side \(U\), a diameter \(V\), and twice the displacement of their midpoints \(H\), with
\[
           |U|=|V|,\quad V\ne\pm U,\quad H\ne0,\quad U\cdot H=0.
\]
There are four private points in distinct columns. At \(j\) pins charge \(O(h^{j-4})\) per configuration. At three pins count only the distinct rows already forbidden at \(v\). This is the cap of the two-sided proof, and its argument for unrevealed kept letters applies. Allow \(h^{o(1)}\) factors for divisors, the bounded choices of roles and the dyadic sums. When a power as small as \(\nu\) matters, take \(h\) sufficiently large after all parameters.

## Common estimates

For spans at most \(h^{1.02}\) the [short-span estimates](bridge_cut_dispersion.md#one-factor-in-a-moment) apply with \(O(h^{0.022})\) available pins. The two-pin estimate needed here is at most \(h^{1.02+o(1)}\) completions per pair. For pins on different chords choose the remaining horizontal length and factor the difference of norms, using the equal-length rule below. For a pinned chord the other vector follows by norm, and at most \(O(h)\) vertical translations remain. Three fixed points give boundedly many choices by intersection of a circle and a line. Together with the zero- and one-pin shape counts this saves at least \(h^{0.90}\) in the normalized cost.

For longer spans \(l\in[D,2D)\) put \(D=h^{1+\beta}\), \(J=C h^{1-\beta}\), with \(C\) a sufficiently large absolute constant and \(0.02-o(1)\le\beta\le1+o(1)\). The eligibility test at \(v\) gives
\[
            M=O(h^{\beta+\nu}),\qquad B=O(h^\nu)
\]
pins within \(O(D)\) and \(O(h)\) respectively. Both include the additional pins. Far points can lie on either side of \(v\) in different tests. Within one test reflect horizontally when needed.

The [long-side](bridge_long_side_freezing.md#geometry-and-the-inexpensive-cases) and [long midpoint](bridge_long_mixed.md#costs-at-a-remaining-cut) shape counts at zero and one pin give
\[
               O((1+B)h^{-1}+M hJ h^{-3})h^{o(1)}.
\]
With two pins on different chords one horizontal length is specified. At equality of absolute horizontal lengths orient both vectors from their pins. Then \(V=(z U_x,-z U_y)\), \(z=\pm1\), by nonparallelism. Writing \(R\) for the diameter pin minus the side pin gives
\(U\cdot(2R+V-U)=0\). This equation is quadratic or linear in \(U_y\), and an identity in the linear case would force \(H=0\). This justifies the bounded count at equality.

## The side shorter than \(l/5\) horizontally

Here the chords are the two clusters, with \(|U_x|\le J,\ |V_x|\le2h\). With two pins on different chords the [midpoint proof](bridge_long_mixed.md#costs-at-a-remaining-cut) gives
\[
               O(BM(h^{2/3}+J)h^{-2+o(1)}).
\]
With both on the far chord it gives
\(O(M(J+\sqrt{hJ})h^{-2+o(1)})\). In the latter estimate the side has at most \(J\) horizontal choices up to constants. For a far diameter the count in a block of length \(h\) with \(b\) possible far pins is bounded both by \(b^2\) and by \(hJ\), up to divisor factors, by factoring the horizontal midpoint displacement. Sum their geometric mean over enlarged blocks.

With three pins and a near side, an additional far pin gives \(O(BK h^{2/3+o(1)})\) rows by the same curve bound. With two old far endpoints and \(l\le h^{1.90}\), [the Gaussian divisor bound](bridge_mixed_gaussian.md) gives \(O(BM h^{o(1)})\) rows. At larger spans use [the narrow interval theorem](bridge_narrow_witnesses.md), excluding its \(h^{1-a/3}\) columns. Its \(3h^{1-\nu}\) row bound is already summed over those spans.

With a near diameter of horizontal width \(|r|\ne |U_x|\) each near pin permits \(O(Jh^{o(1)})\) rows by the nonzero difference of squares, which suffices. At equality an additional far pin has \(O(\min(M,J))\) possible partners, giving \(O(BK\min(M,J))\) triples. For two old far pins fix \(r\) including sign. There are at most \(|S|\) ordered sides with that signed horizontal displacement. Each fixes the possible near diameter vector up to signs. The near pin lies on a specified line perpendicular to the side, by the midpoint equation. At a given near point distinct rows give distinct directions for fixed \(r\), on orienting the side to have horizontal displacement \(r\). Exclude the translates by \(r\) of the abscissas of points incident to at least \(h^{0.995}\) distinct lines. By the [rich-point estimate](bridge_long_mixed.md) this costs
\[
       O(h^{0.98}(|S|h^{-0.995}+|S|^2h^{-2.985}))\le h^{0.986}
\]
columns over all gaps, since \(|r|\ll h^{0.98}\). Outside this list there are at most \(O(B h^{0.995})\) rows.

## The side at least \(l/5\) horizontally

The near and far pairs each have width at most \(J\), and each pair has one point on each chord. With two pins the bound apart from a complete pinned chord with \(U_y=0\) is
\[
          O((M\min(M,J)+BM)J h^{-2+o(1)})
                       \le h^{-0.018}
\]
by the long-side proof. With three pins and an additional far pin there are \(O(BK\min(M,J))\) triples. With a pinned complete chord at three pins and \(U_y\ne0\), the near endpoint and the far point of its chord suffice up to divisors, since the norm gives the other vector and \(v\) fixes \(H\). Hence at \(\beta<0.92\) the three-pin cost is \(O(BM h^{-1+o(1)})\).

For the remaining cases I explain the use of the [source counts](bridge_long_side_freezing.md). There is no prefix bound on the total number of near pins here. Instead, whenever considering many possible bad columns, select only \(t=\lceil h^{0.04}\rceil\) of them and one datum at each.

For a horizontal side the exceptional two-pin case and the three-pin case both use a pinned complete chord. If its far endpoint is additional the two-pin cost is \(O(BK h^{-1+o(1)})\). For an old far endpoint \(Q\) and near pin \(P\), one must have
\[
                  |v-P_x|\,|v-Q_x|\ \text{a square}.
\]
This is (1) in the long-side proof, also valid after horizontal reflection. For each \(P,Q\) at this \(v\) there are \(O(h^{1+o(1)})\) two-pin completions, or boundedly many rows when both far pins are fixed by their columns, since the gap fixes the other far column. Thus \(\beta<0.92\) is inexpensive here too.

For the remaining scales, \(J=O(h^{0.08})\). Exclude any column allowing **some** \(1\le r\le J\) and one fixed side of the column with at least \(h^{0.98}\) old points \(Q\) on that side satisfying \(r|v-Q_x|\) square. For two different columns and a fixed side the chosen gaps give fixed squarefree parts \(d,d'\), so the common count is at most \(h^{o(1)}\) by
\[
                       d z^2-d' z'^2=\pm(v-v')\ne0
\]
and the [norm bound](bridge_long_side_freezing.md#lines). Among \(t\) such columns the union of the lists would have at least \(t h^{0.98}-t^2 h^{o(1)}>|S|\) members. Thus fewer than \(t\) per side and scale are excluded. Outside the exclusions multiply \(h^{0.98}\) by \(O(B)\) possible near pins, giving the desired estimates.

For a nonhorizontal side with three pins, two old at the far end, orient as in [the three-pin argument](bridge_long_side_freezing.md#three-pinned-points-with-a-nonhorizontal-side). Treat each choice of far direction, pinned chord and equality or inequality of horizontal lengths separately. Exclude \(v\) if **some** near pin \(P\), even one outside the old list, gives \(h^{0.98}\) distinct target rows. Work in a fixed interval of length \(D\) from a partition at this scale. Select \(t\) such columns in one class in this interval if possible and fix one such \(P\) at each. Each source is the ordered old far pair, of signed gap \(r\) with \(0<|r|\le J\).

* At equality, (2) of that proof gives \(r(v'-v)=(p'-p)(p'+p-Y-Z)\) for two uses of a source, with \(p,p'\) the heights of the two chosen near pins and \(Y,Z\) the far heights. Here \(p'\ne p\). Thus \(Y+Z\) and the first target row \(Y+Z-p\) are determined by the chosen data and \(r\). Only \(O(tJ)\) rows at a selected column can come from shared sources.
* At inequality the common-source estimate (3) there gives \(h^{2/3+o(1)}\) shared sources per fixed \(r\) and two selected data. A source and datum give boundedly many rows. Thus at most \(O(tJ h^{2/3+o(1)})\) rows at one column come from shared sources.

Consequently each such column would require \(\gg h^{0.98}\) private sources. In applying this argument it is important to use a **local** budget. In any interval with an eligible column all relevant old points lie among \(O(M)\) points by its eligibility test with enlarged radii. The number of possible sources there is \(O(MJ)\ll h^{1+\nu}\), contradicting \(t h^{0.98}\ll MJ\). Thus there are fewer than \(t\) exclusions per such interval, or \(O(t h^{0.08})\) overall per scale and class. The surviving row count is \(O(B h^{0.98})\).

All estimates used with strict power slack absorb the scale sum. The exceptional set for mixed comparisons is dominated by the narrow interval theorem. Together these facts give the proposition.

## A simultaneous consequence

For any eligible \(v\) outside all the lists the sum of the conditional costs for hidden, mixed and six-point tests is at most \(h^{-\nu/3}\). A joint cap is at most the sum of separate caps. Thus one can run the same moment with a single decision on which original letters are kept. There is no omission according to the primitive denominators or whether a pin is in the past.

The following quantifiers explain one application. Fix disjoint consecutive blocks of length \(h^2\), each with margins of \(O(h^2)\) for the full tests. At a block take a rule that, given the already exposed list in it and its margins, fixes which original positions to keep, including all the exceptional columns there. One may also take one of \(h^{O(1)}\) specified rules. Any positions beyond the block can be kept. In an independent product with atoms at most \(3/h\), except for probability \(\exp(-n h^{-1+e/3})\), a legal word admits such a choice with small geometric loads at all free columns in all but an \(O(h^{-e/4})\) fraction of blocks. Here a block is tested separately, with small meaning at most a fixed \(\eta>0\). The initial and final incomplete margins cost \(O_h(1)\) blocks. A choice can depend on the word through the existence of a list, but the rule at a given list cannot read unexposed values.

Indeed on a block failing for every list of at most \(h^{1+e}\) pins, start with the empty list and choose a bad free column. Multiply the event indicator by
\[
              \eta^{-k}\sum_v Z_v^k
\]
and expand, preserving the indicator, with \(k\) fixed sufficiently large compared with \(1/\nu\). For each factor at most five more letters are exposed. The bound just proved with \(K=5k\) makes the coefficient sum per iteration at most \(h^{-10}\), including the choice of column. Repeat \(\lfloor h^{1+e}/(5k)\rfloor\) times, updating the list and applying the rule anew. For a polynomial list of rules one can also sum over a failing rule at each iteration by increasing \(k\). This last version produces one list passing every specified rule. Independent blocks with disjoint margins now give the stated exponential estimate by selecting a constant fraction of any failed blocks at bounded spacing and summing over at most \(2^{O(n/h^2)}\) choices. The [product comparison](bridge_products.md) applies at leading rates.

In particular choosing only the exceptional sites and the exterior as kept positions permits replacement of all but \(h^{2-\nu+e+o(1)}\) columns of a block for the geometric tests. Any independent replacement laws with atoms at most \(3/h\) are allowed. Replace each row whose conditional sum in the cap reaches one by the single event banning that row. For smaller sums use the individual events, with repetitions removed. All variables then have load at most \(\eta\). Twice the event probabilities are valid local lemma parameters for \(\eta<1/30\), since every event meets at most six variables. The original word takes care of tests on kept positions alone. This result does not yet handle the owner tests or assert a completely clean terminal interval.
