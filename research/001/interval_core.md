# Thick intervals for the old-letter exclusions

12 December 2026

I revisit [the two-sided estimate](bridge_two_sided.md) with the aim of keeping a union of relatively few intervals. Most exclusions can be made on whole intervals of length at least \(h\). Short intervals need to be kept only when a pin could be near the tested column. The main ingredients are to count a complete opposite pair before considering its companion rectangle, and then to group shifts by the width of that companion.

## Statement

Fix \(0<e<\nu/2,\ 0<\nu\le 10^{-4}\). On an interval of \(O(h^2)\) columns, including fixed-factor margins, take a list \(S\) of at most \(h^{1+e}\) old points, at most one per column. All exclusions are computed on that list alone. In a test at \(v\), pins may be any subset of \(S\) together with at most \(h^\nu\) additional points. They have distinct columns, none at \(v\). Use the one-factor estimates and the merging of original and new prescriptions as in the two-sided proof, with weights or atom bounds \(3/h\).

There is a union \(I_0\) of intervals of length at least \(h\), of total length at most
\[
                      h^{2-\nu+e+o(1)},                         \tag{1}
\]
with these properties.

* At \(v\notin I_0\), if no pin is within horizontal distance \(h^{0.11}\) of \(v\), the geometric tests have conditional one-factor cost at most \(h^{-0.001}\). These are all hidden rectangles, mixed comparisons, and six-point tests. As in the earlier proof use legality of the pins, or merge complete first rectangles at any fixed common point when applying the estimate.
* At the same \(v\), among owner triangles with the two non-target black points supplied as pins, the same bound holds apart from the case where both pins form the opposite short horizontal pair and the span exceeds \(h^{1.99}\). This makes no use of colors.
* With the small parameters of [the mixed estimate](bridge_two_sided_mixed.md) and at most \(h^{\nu/100}\) additional points, the no-near-pin condition can be dropped at the cost of a further list of **fine** exclusions, of size \(O(h^{1.4})\) for the near and far projection below, and the weaker bound \(h^{-\nu/4}\) for the joint cost. The mixed exclusions themselves can be included in \(I_0\) at these parameters.

As usual one can enlarge the ambient interval by \(O(h)\) at the ends to take thick neighborhoods. The estimate concerns conditional factors in the product-law calculation. It neither assumes every original letter is already supplied nor bounds the actual load of an arbitrary fixed word.

For the omitted owner projections a useful sufficient condition, proved below, is that the retained old points for this part of the test lie in a union of intervals of length at least \(h\) and total length \(h^{2-\delta}\), with \(0<\delta<1\). This covers spans at least \(h^{2-\delta/4}\), with further thick exclusions. The two ranges quoted here need not overlap.

## Basic exclusions and projection counts

Use the occupancy exclusions of the two-sided proof, with a constant enlargement so that in every fixed bin of length \(D\) containing a passing point all old candidates on that scale in the bin and its working margins number \(O(h^\nu D/h)\). For a dyadic horizontal span in \([D,2D)\), \(D=h^{1+\beta}\), put
\[
                M=O(h^{\beta+\nu}),\qquad
                J=C h^{1-\beta}.
\]
The second is the bound on the short horizontal gap of a tilted rectangle or one of the narrow widths in the mixed estimates. All spans through \(2h\) may be grouped into the first scale \(D=h\). The occupancy exclusions have the thickness and total length in (1). For example mark a whole length-\(D\) bin if its enlarged neighborhood fails the occupancy test, and count the old points in all enlarged bins with bounded overlap. Near \(v\) the counts of pins within fixed multiples of \(h\) or \(h^{1.02}\) are respectively \(O(h^\nu)\) and \(O(h^{0.022})\). The \(h^\nu\) additional pins already fit these bounds.

Retain also the first weighted exclusion in [the old-list argument](bridge_two_sided.md#exclusions-depending-on-the-old-list), of radius \(O(h^{1.02})\) and richness \(h^{0.80}\). Its proof uses the weaker \(O(h^{\beta+0.002})\) in-range budget. Its total cost is below \(h^{2-0.09+o(1)}\), and the radius already suffices.

Suppose now the two supplied points of a tilted triangle are the short pair at the other end of a rectangle from \(v\). They may be old or additional. Their short horizontal gap is at most \(J\). An ordered pair gives at most one row in the specified column \(v\), by perpendicular translation. An additional pin in that pair costs at most
\[
            O\big(h^\nu\min(M,J)+h^{2\nu}\big)
                                  \le h^{0.501+o(1)}
\]
pairs per scale. Below \(\beta=0.49\), even all ordered pairs cost only \(O(M^2)\le h^{0.981}\).

Consider \(0.49\le\beta\le0.99\) and a length-\(D\) bin as above. The number \(N\) of available ordered old pairs is \(O(MJ)\ll h^{1+\nu}\). Write an ordered pair as \(P,P+g(p,q)\), \(g>0\), \((p,q)=1\). To reach the other end, an integer multiple of \((-q,p)\) must have horizontal displacement of order \(D\), with vertical displacement at most \(h\), so \(|q|\gg D/h\). Group sources by
\[
                   (|q|,P_x\bmod |q|).
\]
Inside one group, each **second** point has only \(O(1+J/|q|)\) choices of first column, since those columns belong to one residue class and lie within \(J\). The group size is thus
\[
         O(M(1+J h^{-\beta}))\ll h^{\max(\beta,1-\beta)+\nu}
                                  \le h^{0.99+\nu}.
\]
Two different targets \(v,v'\) have at most \(C_*=h^{0.99+\nu+o(1)}\) common sources. Indeed \(|q|\mid v-v'\), allowing only divisor counts of groups.

Let \(R=h^{0.997}\). A list of \(t\) columns with at least \(R\) sources each satisfies
\[
                      t^2 R^2\le N(tR+t^2 C_*),
\]
by selecting exactly \(\lceil R\rceil\) witnesses at each column and applying Cauchy to their multiplicities, with rounding absorbed. As \(NC_*=o(R^2)\), this gives \(O(N/R)\) columns. Summing over \(O(h^{1-\beta})\) bins gives at most \(h^{0.514+o(1)}\) columns on any scale. Put their radius-\(h\) neighborhoods in \(I_0\). This argument, with the same proof, works for \(\beta\le 1-\gamma\) at threshold \(h^{1-\gamma/4}\) whenever \(10\nu\le\gamma\le0.01\).

If instead one pin is the short neighbor of \(v\), the second pin may be arbitrary. At long spans \(l>h^{1.02}\) with \(\beta<0.90\) the row count is \(O(h^\nu M)h^{o(1)}\), since the two pins and the third column leave at most divisor choices. At \(\beta\ge0.90\) this case needs a pin within \(O(h^{0.10})\) of \(v\), excluded by hypothesis. For short spans the count of candidate pin pairs is at most \(O(h^{0.044})\). This proves the stated owner conclusion and handles hidden rectangles with three pins, since a hidden rectangle has a short neighbor at \(v\).

For later use the short-neighbor restriction can be removed off a list of \(O(h^{1.4})\) fine sites. For each \(\beta\ge0.9\), bin, and signed gap \(0<|r|\le J\), use the last rich-line exclusion of the two-sided proof, with threshold \(h^{0.915}\). With a near point \(P\) and a far old point \(Q\), the possible \(P\)'s lie on the perpendiculars to \((r,s)\) through \(Q\) or \(Q-(r,s)\), for \(|s|\le h\). There are \(O(Mh)\) lines. At a fixed \(P,r\), distinct target heights have distinct directions. A rich point costs just **one** target column \(v=P_x+r\). Hence the total excluded globally for this scale is at most
\[
       O\left(h^{1-\beta}J
         \left(Mh/h^{0.915}+M^2 h^2/h^{2.745}\right)\right)
                         \le h^{1.28+o(1)} .
\]
Outside it each of the \(O(h^\nu)\) near pins gives at most \(O(h^{0.915}+h^\nu)\) target rows up to divisor factors. The additional far points are included in the second term.

## The large second scale in the six-point estimate

The common point of the two tilted rectangles is \(W\). Call the rectangle containing \(v\) the second. Use \(A_i(W)\) from [the two-sided expansion](bridge_two_sided.md#one-factor), with the charge \(h^{i-3}\) per first rectangle having \(i\) pins, \(A=\sum_i A_i\). In particular \(A_3\) can be capped at one by merging all complete first witnesses for a fixed second prescription.

For a second rectangle with both other private points pinned, we have already bounded all cases except an opposite pair at \(\beta>0.99\). Indeed the cap allows dropping the first rectangle and charging \(3/h\) per distinct target row. In the remaining case,
\[
                           |W_x-v|\le C h^{0.01}.
\]
We record two thick exclusions.

**First rectangle.** For a long first span of order \(D_1=h^{1+\alpha}\), put \(M_1=O(h^{\alpha+\nu}),\ J_1=C h^{1-\alpha}\). Its near partner \(P\) of \(W\), when pinned, has \(O(h^\nu)\) choices in the neighborhood of \(v\). For the two old far pins, use lines and shifts as in [the two-sided proof](bridge_two_sided.md#exclusions-depending-on-the-old-list). An ordered short pair gives one line for \(P\), perpendicular to that pair through its first point, and one oriented shift \(W-P\). Merge identical line-shift combinations. There are at most
\[
                         N_1\ll M_1\min(M_1,J_1)
\]
of them in the scale bin. Group the shifts by the signed horizontal coordinate, in intervals of width \(\lceil C h^{0.01}\rceil\). Each group has at most \(O(M_1 h^{0.01})\) combinations, with multiplicity at most \(O(h^{0.01})\) per line, because a direction and a signed horizontal component determine the entire shift.

Exclude the radius-\(C'h\) neighborhood of every point incident to at least \(R_1=h^{0.55}\) combinations in any one group, taking \(C'\) large enough to include \(v\) when this point is \(P\). The weighted incidence estimate applied separately to the groups, then summed, gives at most
\[
    \left(\frac{N_1}{R_1}
           +\frac{N_1 M_1 h^{0.02}}{R_1^3}\right) h^{o(1)}
\]
such points per bin. After multiplying by \(h/D_1\) the exponents are at most \(0.5+2\nu-0.55\) and \(1+3\nu+0.02-1.65\), so the total cost fits (1). For fixed \(P,v\), only a bounded number of groups can now contribute, since \(|W_x-v|\le C h^{0.01}\). A far additional point gives \(O(h^{0.501})\) choices of far pairs as before. At short first spans simply count the \(O(h^{0.066})\) triples. Thus
\[
                    \sum_{|W_x-v|\le C h^{0.01}} A_3(W)
                                      \le h^{0.551+o(1)}.       \tag{2}
\]

**Second rectangle.** For a fixed nonzero signed short gap of magnitude \(O(h^{0.01})\), there are at most \(|S|\) ordered old pairs with that gap. They give lines for \(W\) as above, with coincident lines merged. Exclude radius-\(C'h\) neighborhoods of points incident to at least \(h^{0.40}\) such lines. By the unweighted rich-point estimate the number of centers over all these gaps is
\[
              O\big(h^{0.01}(|S|h^{-0.40}+|S|^2h^{-1.20})\big)
                                                    \le h^{0.811}.
\]
At fixed \(W,v\) each line fixes the target row. With an additional far point there are only \(O(h^\nu)\) pairs at that exact gap.

For \(A_0,A_1,A_2\) use (1) of the two-sided proof, which only uses the occupancy exclusions for these three terms. Thus
\[
           \sum_{|W_x-v|\le C h^{0.01}}(A_0+A_1+A_2)(W)
                              \le h^{0.034+o(1)} .
\]
Multiplying this and (2) by \(O(h^{0.40}/h)\) gives the desired bound with power slack. Here one counts each second target at a specified \(W\) just once before summing the first expression, by the first merging rule of that proof.

All other six-point counts and the hidden counts with at most two pins use just the occupancy exclusions, the first weighted exclusion of radius \(O(h^{1.02})\), and the near and far projection already treated. In particular the nonlocal \(W\) calculation uses only \(O(h^\nu)\) near pin choices. In the local estimate for \(\sum A_3\) at radius \(O(h^{1.02})\), an additional far endpoint permits \(O(h^{0.501})\) pairs as above. The \(h^\nu\) additional points therefore obey all these bounds with the same slack. No radius-\(h^{0.75}\) exclusions are used.

## Mixed comparisons

With no pin within \(h^{0.11}\) of \(v\), use [the two-sided mixed count](bridge_two_sided_mixed.md) without its additional exclusions. At a span above \(h^{1.90}\), any of its expensive three-pin cases has a near point within \(J=O(h^{0.10})\) of \(v\). This includes a near side, a near diameter of the same horizontal width as the side, and either near endpoint for a long side. The two-pin horizontal exception with a long side has the same requirement. For an unequal near diameter the nonzero difference of squares still gives \(O(Jh^{o(1)})\) target rows per near pin. At lower spans with three pins and a near side, use the Gaussian divisor argument for either type of far pin. With a near diameter of equal width one near and one far endpoint suffice up to boundedly many choices, by the equal-width calculation. With a horizontal side use \(O(h^\nu M)\) pairs for a complete pinned chord, as there. All the estimates at zero, one and two pins already allow these in-range counts.

More explicitly, the largest normalized powers in the remaining long-span estimates are \(O(h^{-0.02+2\nu+o(1)})\) from the long-side pair sum, \(O(h^{-0.49+\nu+o(1)})\) from two far diameter pins, \(O(h^{-0.02+\nu+o(1)})\) from the unequal near diameter, and \(O(h^{-0.10+2\nu+o(1)})\) from a complete pinned chord at the lower spans. These are more than sufficient. The geometric estimates together give at most \(h^{-0.001}\).

For the version allowing near pins, take the parameters of the two-sided mixed estimate. Include the radius-\(h\) neighborhoods of its \(h^{1-a/4}\) extra columns in the thick list, using the notation there, with \(\nu<a/4\). When up to \(h^{\nu/100}\) additional points are permitted, sum that fixed-count bound over the subsets of at most four additional points actually used in one factor, splitting a cap by subadditivity before summing. The cost remains \(O(h^{-\nu/2+4\nu/100})\). Together with the geometric and projection estimates this proves the second version.

## A separate tail estimate for owner projections

Suppose all retained old points relevant to the opposite pair lie in a set \(K_0\) contained in intervals of lengths at least \(h\), total length at most \(h^{2-\delta}\). For spans at least \(h^{2-\delta/4}\) use the same grouping by primitive \(|q|\) and the first residue. Here \(|q|\gg h^{1-\delta/4}\) and the signed horizontal gap is \(O(h^{\delta/4})\). Every residue class has at most \(O(h^{1-3\delta/4})\) members of \(K_0\), by summing length divided by step and one extra point per interval. Thus every group contains at most \(O(h^{1-\delta/2})\) sources. There are at most \(N=O(|S| h^{\delta/4})\) ordered sources globally. If \(0<10e<\delta\), the Cauchy estimate above with richness \(R=h^{1-\delta/20}\) has \(NC_*\ll h^{2+e-\delta/4+o(1)}=o(R^2)\), hence leaves at most
\[
                       h^{\delta/4+e+\delta/20+o(1)}
\]
exceptional columns, which can be thickened as before. This estimate can use \(K_0\) fixed by the current list prior to the moment. It does not apply without an interval cover of the stated size or when the old budget exceeds the indicated slack. In particular the tail calculation alone does not fill the gap between the two owner ranges for a set built from (1).
