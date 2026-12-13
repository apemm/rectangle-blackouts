# Two-sided old pins for hidden rectangles and six-point tests

12 December 2026

This is a deterministic form of [the near-cut proof](bridge_six_near.md). The center of each estimate is the free column \(v\) being tested. Old letters can lie on either side. No continuation in a particular phase is needed.

## Statement

Fix \(0<e<\nu/2,\ 0<\nu\le10^{-4}\). Consider an interval of \(O(h^2)\) columns and a list \(S\) of at most \(h^{1+e}\) points in the strip with at most one per column. The interval may include fixed-factor margins to contain all prescribed letters of the tests. There is a set \(D(S)\) of at most
\[
                      h^{2-\nu+e+o(1)}
\]
columns depending only on \(S\), with the following property.

At a column \(v\notin D(S)\), take any subset of \(S\) and any additional list of at most \(K\) points, for a fixed constant \(K\). The selected points together are the pins. Require distinct columns, no pin in column \(v\), and consistency with a legal original word with the usual margins. In particular, a completion point \(W\) admits at most one tilted rectangle with three pinned private vertices. Legal consistency is only needed for this last condition.

**Proposition.** For hidden tilted rectangles and six-point comparisons together, the conditional cost at \(v\) of one expanded factor of the capped load is at most \(h^{-0.003}\) for large \(h\). Unrevealed kept letters use independent laws with atoms at most \(3/h\), while free prescriptions retain their numerical weights \(3/h\). The set of kept positions may have arbitrary size and geometry, as long as membership is decided before expanding the factor. In particular one can keep the whole set \(D(S)\) at its actual original letters and expose at most five new letters per factor on demand. The estimate applies also after other positions have been kept, with the same bounds on pins.

Here the capped load at \(v\) is
\[
       \frac3h\sum_y\min\left(1,\sum_{E\ {\rm prescribing}\ (v,y)}
                                     (3/h)^{s(E)-1}\right),
\]
where the sum is over distinct free prescriptions matching the kept letters and \(s(E)\) counts free letters including \(v\). Conditional cost refers to a nonnegative pointwise majorant expanded under the current pins, charging each newly required kept letter its atom. It does not assert a deterministic load bound after *all* kept values have been supplied. If other conditions are imposed on the word, keep their indicator unevaluated in the moment iteration.

## Exclusions depending on the old list

First exclude \(v\) if, at any dyadic \(D\ge h\) up to a constant times \(h^2\), the number of old points within \(100D\) exceeds \(h^\nu D/h\). Include a scale comparable to \(h\) and enlarge constants in radii as needed. Summing incidences costs \(O(|S|h^{1-\nu}\log h)\) columns. At every remaining \(v\), within \(O(h)\) there are \(O(h^\nu)\) pins, and within \(O(h^{1.02})\) there are \(O(h^{0.022})\). These counts include the constant number of additional pins. At a long scale \([D,2D)\), \(D=h^{1+\alpha}\), covering spans above \(h^{1.02}\), write
\[
     J=O(h^{1-\alpha}),\qquad M_D=O(h^{\alpha+0.002}),\qquad
                 0.02-o(1)\le\alpha\le 1+o(1).
\]
A tilted rectangle at this scale has a pair at each end of horizontal width at most \(J\) by the bound \(h^2\) on the product of the horizontal leg lengths. The number \(M_D\) bounds pins within \(O(D)\) of \(v\).

For the further exclusions below partition the candidate columns into intervals of length \(D\), using a fixed partition at each scale. Ignore an interval if all its columns already failed the initial occupancy test. In each remaining interval all relevant old points are among \(O(M_D)\) points, by the presence of at least one initially passing column and the enlarged radii. The extra exclusions work with all of these old points and do not depend on which subset will be kept.

Use the elementary rich-point estimate of [the mixed proof](bridge_long_mixed.md) and its weighted form (1) in [the near-cut proof](bridge_six_near.md). I record the details of their application since the two sides of the column are now treated symmetrically. As usual estimates on counts allow \(h^{o(1)}\) factors for bounded roles, divisor bounds and dyadic scales.

* For an ordered old pair forming the short edge at the far end, the possible first near endpoints \(P\) lie on a line perpendicular to this pair through its first endpoint. The shift from \(P\) to the second near endpoint equals the oriented far edge. Retain each line and shift only once. There are \(N\ll M_D\min(M_D,J)\) such pairs of line and shift, with multiplicity \(\lambda\ll\min(M_D,J)\) per line. Indeed each shift is fixed by its signed horizontal length at a given direction, and the far endpoint off the line determines its shift by projection. The number of points supporting at least \(R\) pairs is bounded by \(O(N/R+N^2\lambda/R^3)h^{o(1)}\) when \(R/\lambda\) grows as a power. This follows by dyadically grouping multiplicities and applying the usual unweighted line incidence bound.
* For \((d,p)=(1.02,0.80)\), and also for \((d,p)=(0.75,0.62)\) at \(\alpha\ge0.27\), exclude columns \(v\) with any such point \(P\) within horizontal distance \(O(h^d)\) at richness \(R=h^p\). This costs, as a fraction of an interval of length \(D\), at most
\[
             O\left(\frac{h^d}{D}
              \left(\frac{N}{h^p}+\frac{N^2\lambda}{h^{3p}}\right)\right)
                       h^{o(1)} .
\]
  The larger exponent in these cases is at most \(-0.10+o(1)\), obtained at \(\alpha=1/2\) in the second choice. For the first choice the radius may be a fixed multiple of \(D\) at its smallest scale.
* At scales indexed by \(\beta\ge0.45\) for the second rectangle use the same lines with a *fixed* signed short gap. Then \(N\ll M_D,\lambda=1\), since the second far column is fixed by the first and the gap. For each gap up to \(J\) in absolute value, exclude columns \(v\) within \(O(h^{0.75})\) of a point on at least \(h^{0.33}\) lines. Summing over gaps costs fractions with exponents at most \(0.75-\beta+0.002-0.33\) and \(0.75+0.004-0.99\), both at most \(-0.028+o(1)\).
* Finally, consider the situation in which the near pair is \(P,(v,y)\) with \(P\) pinned, and another pinned point \(Q\) is far. Use \(\beta\ge0.90\) here. At each fixed nonzero signed gap \(r=v-P_x\), \(P\) belongs to a perpendicular to \((r,s)\) through \(Q\) or \(Q-(r,s)\), where \(s=y-P_y\). Include all old \(Q\) and all \(s\), giving at most \(O(M_D h)\) lines. Distinct target rows at \(P\) have distinct directions. Exclude \(v\) if a point \(P\) at the specified gap is incident to at least \(h^{0.915}\) of these lines. For each point and gap there is just one such \(v\). Even charging \(O(J)\) columns per point per gap costs a fraction of at most
\[
             O\left(\frac{J^2}{D}
             \left(\frac{M_Dh}{h^{0.915}}+
                   \frac{M_D^2 h^2}{h^{2.745}}\right)\right) h^{o(1)}
                      \ll h^{-0.64+o(1)} .
\]

Summing these further fractions over scales in the ambient interval enlarged by a constant times \(h^2\) costs \(O(h^{2-0.028+o(1)})\), smaller than the stated budget. One can also keep the initial occupancy neighborhoods separate from all further exclusions.

## One factor

For a configuration of \(a\) private points with \(j\) pins charge \(O(h^{j-a})\). At \(a-1\) pins count only distinct witnessed target rows. For six-point tests call the rectangle containing \(v\) the second one and write \(W\) for the unprescribed common point. With its two other private points pinned and \(W\) fixed, repeated witnesses for the same target height are counted just once. One can then multiply by the whole first-rectangle expression at \(W\), dropping incompatibilities. Alternatively drop all conditions on the first rectangle and pay \(3/h\) for each possible target row, by the cap. These are the two merging rules in the near-cut proof. They are valid with the new shapes of the kept sets because they use only the equality of free prescriptions and of as-yet unexposed requirements.

For hidden rectangles the unpinned count is \(h^{3+o(1)}\) by choosing the vertical leg changes, factoring their product and fixing vertical translation. One pin removes the vertical translation. On short spans there are \(O(h^{0.022})\) possible pins, and two pins with the abscissa of a third vertex give divisor choices. On long spans, a near pin has \(O(h^\nu)\) choices, and for one far pin the columns of it and \(v\) leave \(O(J)\) possible horizontal leg pairs, hence only divisor factors per such choice. Two pins have \(O(M_D\min(M_D,J)+h^\nu M_D)\) choices up to constants, by the short gap for two far pins. With three pins discard one far pin and bound the number of target rows using the near pin and the other far pin. Below \(\beta=0.90\) this gives \(O(h^\nu M_D)\) choices up to divisor factors. Otherwise the last exclusion gives \(O(h^\nu(h^{0.915}+K))\) targets. All costs are at most \(h^{-0.01+o(1)}\).

For the six-point count put \(A_i(W)\) equal to the number of first rectangles using \(i\) pinned private points times \(h^{i-3}\). Write \(A=\sum_i A_i\). All pins together number \(O(h^{1+e})\). The global bounds (1) from [selective freezing](bridge_six_freezing.md#counting-the-first-rectangles) therefore hold with the same looser \(O(h^{1.002})\) budget. In particular \(A_3\le1\) by legality. The following local bounds hold whenever \(|W_x-v|\le C h^{1.02}\), for a suitable constant \(C\),
\[
       A_0\ll h^{-1},\quad A_1(W)\ll h^{-0.97},\quad
       \sum_{W_y} A_2(W)\ll h^{0.024},\quad
       \sum_{W\ {\rm local}} A_3(W)\ll h^{0.822}.                 \tag{1}
\]
For a short first rectangle every relevant pin is local. For a long one its far pins lie within \(O(D)\) of \(v\), and any near partner of \(W\) is among the \(O(h^{0.022})\) local pins. One far pin costs \(O(J)\) shapes, either by the long-leg perpendicular step or the diagonal bound. Two far pins have \(O(M_D J)\) choices, and a local and another pin have \(O(h^{0.022+1.002})\) choices. The two pins and \(W_x\) suffice up to divisors. For three pins use \(O(h^{0.066})\) short triples. For long triples, at each local pin the first weighted exclusion permits \(O(h^{0.80})\) distinct shifts. If a far point is additional, there are \(O(K(\min(M_D,J)+K))\ll h^{0.502}\) choices. This proves (1).

On the smaller region \(|W_x-v|\ll h^{0.75}\),
\[
                      \sum_W A_3(W)\ll h^{0.622}.               \tag{2}
\]
Indeed for \(\alpha<0.27\) use \(O(h^{0.022} M_D^2)\ll h^{0.566}\). Otherwise the near partner of \(W\) is within \(O(h^{0.75})\) of \(v\), giving \(O(h^{0.002})\) choices, and the second weighted exclusion allows \(O(h^{0.62})\) shifts per partner. This replaces the use of a bounded number of fresh partners in the earlier argument.

For completeness let \(j\) be the number of pinned private points of the second rectangle. If \(W\) is local and \(j=0\), the \(O(h^2)\) second shapes up to divisor factors each fix \(W_x\), so (1) suffices after paying \(h^{-3}\). For \(j=1\) there are at most \(O(h^{0.022+1.02}+M_DJ)\) possibilities up to divisors. Indeed a short or near pin and \(W_x\) fix the horizontal legs, while for a long far pin one can choose the short gap. Use \(A(W)\ll h^{0.024}\) and pay \(h^{-2}\).

For \(j=2\) on a short span there are only \(O(h^{0.044})\) pin pairs. For a long span with a near pin drop the first rectangle altogether. The same near and far projection count as for hidden rectangles bounds the distinct target rows. With both pins far, \(W\) is near \(v\). At \(\beta<0.45\) there are \(O(M_D^2)\ll h^{0.904}\) pairs and each determines the rectangle up to divisors. Above this scale \(W_x\) is within \(O(h^{0.55})\) of \(v\). The fixed-gap exclusion gives \(O(h^{0.33})\) target rows per \(W\), including \(O(K)\) choices with a far additional pin at fixed gap. By the first merging rule and (1), (2), the cost is at most
\[
              O\big(h^{-1+0.33}
                   (h^{0.55+0.024}+h^{0.622})\big)
                    \ll h^{-0.048}.
\]

If \(W\) is not local then \(|W_x-v|\) is comparable to the long second span. The nonlocal proof in [the near-cut argument](bridge_six_near.md#the-second-rectangle-with-nonlocal-w) uses only the total pin budget, the \(O(J)\) possible shapes at fixed \(W,v\), legality and the local counts for the second rectangle. In detail the \(j=0\) cost from \(A_1,A_2,A_3\) is \(O(J h^{2.004-3})\ll h^{-0.016}\), and \(A_0\) costs \(O(h^{-1})\). At \(j=1\) the term where the two first pins form a diagonal costs \(O(J h^{2.004-3})\) by the same fixed-\(W\) count. With a far second pin all other first terms have supremum \(O(h^{0.002})\) and there are \(O(M_DJ)\) second rectangles. With a near second pin use the three-column argument, which for a specified pin gives a set with divisor counts per abscissa for \(W\). Summing the other first terms over this set costs \(O(h^{1.984})\), as there. In that calculation short first rectangles use intervals of length \(h^{1.02}\) and the bound \(\min(B^3,h^{1.02})\le B h^{0.68}\) with \(B\) pins in each tripled interval. Long first rectangles with a close pin use at most \(O(h^{1.002+0.98})\) abscissas, and otherwise a pair of close far pins gives the same bound on their total after normalization. Crucially the possible near second pins now number \(O(h^\nu)\), giving cost \(O(h^{-0.016+\nu})\) after paying \(h^{-2}\). Finally \(j=2\) here requires a near pin and has already been counted by projection.

This proves the proposition, including the dyadic sums. In a moment of fixed order \(k\), the choice \(K=5k\) covers the letters exposed within that moment. The geometric estimate does not give a terminal interval free of retained letters. A separate argument is needed if the bridge must end in such an interval.
