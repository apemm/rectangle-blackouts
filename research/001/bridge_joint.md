# Joint freezing for the geometric tests

12 December 2026

The six-point estimate is useful only if the other tests can keep the same letters. Here I combine it with the four-point tests except for one part of the mixed comparisons. The owner tests are a separate problem.

Use the [full six-point estimate](bridge_six_closed.md), including the margins, product experiment, legal-word requirement, constants \(0<\epsilon\le10^{-6}\), \(c=\epsilon/1000\), moment order, and initial set of at most \(h^{0.03}\) future columns. Work in the first \(L\) future columns. Keep the actual original letters at the frozen positions \(F\) and all past positions. The remaining variables are free. Use the same cap over distinct free prescriptions as for the six-point tests, now including the four-point tests in that cap. A test with no free prescriptions is settled by the original word. Let the horizontal span be the difference between the leftmost and rightmost **private** abscissas in a mixed test. The private chords are the side \(U\) and diameter \(V\) as in [the four-point proof](bridge_cut_dispersion.md).

**Proposition.** The conclusion of the full six-point estimate holds for the joint cap over six-point comparisons, hidden tilted rectangles and mixed comparisons, with just the following omission. Omit a mixed test when all of the following hold.

* Its horizontal span \(l\) exceeds \(h^{1.90}\), and \(|U_x|<l/5\).
* The two endpoints of \(V\) are in the past. One endpoint of \(U\) is a frozen future letter and the other is a free future letter.
* Both primitive denominators of the two rational orthogonal maps from \(U\) to \(V\) exceed \(h^{\epsilon/100}\), as defined in [the rotation estimate](bridge_mixed_rotations.md).

In particular, for the listed tests apart from the omission, a cut fails if some allowed initial set has no enlargement to \(|F|\le\lceil h^{0.06}\rceil\) with every free capped load at most a given fixed \(\eta>0\). The event of legality and at least \(n h^{-c}\) failing cuts has probability at most \(\exp(-n h^{-1+c})\). This does not assume independence of the successful choices for different families.

## Pin counts

Use one sequence of trials as in [selective freezing](bridge_six_freezing.md). A stop freezes a new column at its actual letter. The old list at a cut consists only of previously exposed **past** letters. In a prefix there are at most \(H_0=h^{0.061}\) additional pins, including future letters in \(F\) and past letters exposed in this sequence. A future letter exposed in an earlier sequence but currently free is charged as a free variable. Use \(D=h^{1+\beta}\) for dyadic spans \([D,2D)\) above \(h^{1.02}\), \(J=C h^{1-\beta}\) and \(M=O(h^{\beta+0.002})\) for the short horizontal gap bound where applicable and the count of old pins in range. The stronger occupancy estimate with exponent \(\epsilon/40\) is retained at the largest scales. All bounds on counts allow divisor factors and \(O(\log h)\) sums, written \(h^{o(1)}\).

At any factor a configuration with \(j\) pinned letters costs \(O(h^{j-4})\), where a newly exposed past letter costs its probability. With three pins only the number of distinct target rows is needed, since the already witnessed rows can be charged once by the cap. This is a pointwise upper bound before the remaining past letters are exposed. A free column \(v\) being tested is never a pin. For spans at most \(h^{1.02}\) the nearby old count is \(O(h^{0.022})\), since an old pin must be in the past. The shape estimates [at one factor](bridge_cut_dispersion.md#one-factor-in-a-moment) give \(O((1+H_0)^3 h^{-1+o(1)})\) for all short tests. For longer tests use the following three cases.

### Hidden rectangles

The two horizontal clusters have widths at most \(J\). A pin in the cluster of \(v\) is additional, by the no-old-pin neighborhood of the cut. With no pins or with one additional pin the bounds are \(O((1+H_0) h^{-1+o(1)})\). With one old far pin the horizontal lengths have \(O(J)\) choices and the vertical changes are given by factoring their product. Thus the cost is \(O(MJ h^{-3+o(1)})\). With two pins there are
\[
             O(M\min(M,J)+H_0(M+H_0))
\]
pairs and divisor counts per pair since the column of the third point is fixed. This suffices after paying \(h^{-2}\).

With three pins including an additional far pin there are \(O(H_0^2(\min(M,J)+H_0))\) choices. With two old far pins use only the pin \(P\) near \(v\) and one old \(Q\) far from it. At spans up to \(h^{1.90}\) the cost is \(O(H_0 M h^{-1+o(1)})\ll h^{-0.037+o(1)}\). Beyond this the possible rows are a subset of the projected rows in the [long near-frozen triangle proof](bridge_six_closed.md#the-long-near-frozen-triangles) if \(P\) is frozen. They use the same stops. If \(P\) is a past point the \(h^{0.915}\) rich-line exclusion in the selective freezing proof gives the bound \(O(H_0 h^{0.915-1+o(1)})\). This use of the right-angle bound is only for already pinned letters.

### Mixed comparisons with a long side

For \(|U_x|\ge l/5\), apply [the long-side estimate](bridge_long_side_freezing.md). It costs at most \(h^{-0.003}\) away from its stops and contributes at most \(h^{0.012+o(1)}\) stops on any prefix. These can be added to the initial seeds. The bound allows arbitrary additional pins within the stated budget.

### Mixed comparisons with a short side

Use the geometry in [the long midpoint proof](bridge_long_mixed.md). The chords themselves are the clusters. The side has horizontal width at most \(J\), the diameter at most \(2h\). A near pin is additional or is one of \(O(h^{0.002})\) old pins close to the cut. Absorb the latter in the \(O(H_0)\) count of near choices. At zero or one pin, as before the cost is
\[
                  O((1+H_0)h^{-1}+M hJ h^{-3})h^{o(1)} .
\]
With two pins on different chords the bounds in the long midpoint proof give
\[
             O\big(H_0(M+H_0)(h^{2/3}+J)h^{-2+o(1)}\big).
\]
Here \(J\) is used when the near chord is the diameter, and the curve estimate when it is the side. If the two pins form one chord it must be the far chord. With at least one additional far pin use \(O(H_0(M+H_0))\) pairs. With two old far pins use \(O(MJ)\) pairs for a side, or \(O(M\sqrt{hJ})\) tests up to divisor factors for a diameter by grouping far points into intervals of length \(h\), exactly as in the long midpoint proof. The vectors are given by the norm up to divisor factors and \(v\) fixes the midpoint displacement. All these counts suffice after division by \(h^2\).

There are three pins left to consider. If a far pin is additional, then given this pin and the near pin with the target abscissa, the near-side case gives \(O(h^{2/3+o(1)})\) completions and the near-diameter case gives \(O(Jh^{o(1)})\) completions. For the near diameter with large \(J\), instead use the other far pin, which lies within \(J\) of the additional one if that chord is the side. The number of pin triples in this case is \(O(H_0^2(\min(M,J)+H_0))\). Thus both costs after division by \(h\) are small.

Suppose both far pins are old. For a near side or equal horizontal widths, at spans up to \(h^{1.90}\) we have at most \(O(H_0 M h^{o(1)})\) distinct rows. For a near side this uses the [integral-point estimate](bridge_mixed_integral.md) with one far endpoint and the near endpoint fixed. For a near diameter of signed horizontal width \(r\), choose one far endpoint and determine the near vector as follows. When the two horizontal widths have equal magnitude, fixing the far endpoint gives only boundedly many choices as in the long midpoint proof. Otherwise use the smaller of the pair count \(O(H_0 M^2)\) and the count \(O(H_0 J h^{o(1)})\) of target rows, the latter by factoring \(U_y^2-V_y^2=r^2-U_x^2\ne0\). Thus in the unequal case we only need the bound \(O(H_0\min(M^2,J)h^{o(1)})\ll h^{0.73+o(1)}\), which applies at larger spans too.

At larger spans a past near pin \(P\) in either remaining case is within \(J\) of the cut. Apply the [two-old-endpoint exclusion](bridge_long_mixed.md#both-far-endpoints-old-and-one-near-endpoint-pinned) with richness \(h^{0.915}\) instead of \(h^{0.99}\). Its cost as a fraction of cuts is, at each scale,
\[
       O\left(\frac{J^2}D
                   (M^2 h^{-0.915}+M^4 h^{-2.745})\right) h^{o(1)}
                                 =o(h^{-c}/\log h),
\]
since \(\beta\ge0.9-o(1)\). The remaining cost per factor is \(O(H_0 h^{-0.085+o(1)})\).

For a frozen near pin in a diameter of signed vector \(V=(r,s)\), choose the direction of the far side to have \(U=(r,-s)\) in the equal-width case. With \(P=(p,b)\) the frozen endpoint, \(Q=(q,a)\) the far endpoint in this convention, we have
\[
                  r(q-p)-s(a-b-s)=0 .
\]
This is role B of [the distant-angle theorem](bridge_distant_angles.md) with start \((p+r,b)\), gap \(-r\), change \(s\), and the same \(Q\). Use \(h^{2-\delta}=D/C'\) with a sufficiently large absolute \(C'\) throughout the large-span cases. Then \(|r|\le h^\delta\) and \(|q-p-r|\ge h^{2-\delta}\), with \(\delta\le0.11\). For a fixed gap the shifted starts are still in distinct columns and have the same interval lengths. Hence the proof of the [local interruption bound](bridge_six_closed.md#local-counts-at-every-length) applies, counting the original starting point as predecessor. If the side is near, the [rotation argument](bridge_mixed_rotations.md) applies except for the precise omission in the proposition. The old sets used in both arguments have size at most \(h^{1-\delta+\epsilon/20}\) by the strengthened occupancy condition. The shift and the constant changes in \(D\) are harmless for that reason.

## Combining the estimates

Stop on any of the old direct stopping conditions, or when the union of the near-frozen projections just treated, including the earlier right-angle projections, gives at least \(h^{1-\epsilon/10}\) target rows. For the latter stops, the rotation argument and the translated-interval proof apply to the union. In any interval of length \(1\le U_0\le h^{0.38}\) there are at most \(h^{6\epsilon}\sqrt{U_0}\) such targets. Each has at least \(h^{\delta-0.3\epsilon}\) predecessors within distance \(h^\delta\) at some selected scale. These estimates hold on every prefix by using only the then available witnesses at each stop and allowing the final list for upper bounds. In particular the fixed-gap transformation of a diameter does not require putting two points in a single column in any application of the determinant estimate.

The [combination of the propagation rules](bridge_six_closed.md#combining-two-propagation-rules) now works with the same exponents. The extra directly counted stops are absorbed by the \(h^{0.03+o(1)}\) basic seeds. All chains stay within \(O(h^{0.36})\) of one of those seeds. The estimate at length \(h^{0.38}\) suffices for these neighborhoods, the tripled intervals of length \(O(h^\delta)\) and the groups with at most \(\lceil h^{0.06}\rceil\) descendants. In the large-gap computation the exponent \(6\epsilon+0.3\epsilon-\delta/2\) is negative at \(\delta\ge40\epsilon\). Thus the total number of interruptions is still \(o(h^{0.06})\). Outside interruptions the sum of the factor estimates is bounded by \(h^{-\epsilon/20}\) for large \(h\). The same moment and moving-cut argument proves the proposition.

The remaining geometric question in this approach is to bound the additional interruptions when both changes of direction have large denominator. Even a complete affirmative answer there would leave the owner tests and the two ends of the path to check before using the result for the leading pole.


The subsequent [two-sided proof](bridge_two_sided_mixed.md) treats all primitive denominators with a larger budget on the retained positions. Its conclusion is used in [component replacement](component_replacement.md).
