# Two prescribed cells of one double in a two-sided moment

Fix one column \(d\) and two different cells \(A=(d,a)\), \(B=(d,b)\) in it. Every other column has at most one black point. Use the tests of the [segment formula](segment_width.md#relative-obstructions) with the full balanced owner graph of the cut. The present estimate concerns templates whose prescribed support contains **both** \(A,B\). In particular, a tilted triangle whose missing point lies in column \(d\) and whose three black points are elsewhere is a separate issue. Both colors occur in a label column, so every such triangle has an axis rival.

Use the [two-sided geometric exclusions](bridge_two_sided.md#exclusions-depending-on-the-old-list) for the ordinary old list \(S\) and a column \(v\ne d\) passing the exclusions. There are at most \(h^{1+e}\) old sites in the enlarged interval, and the occupancy and rich-point bounds are taken with the parameters of that proof. Keep any subset of the old sites and \(O(1)\) further prescribed sites. Delete column \(d\) from these lists, even if its original singleton is known. Treat \(A,B\) as two additional prescribed points. The site \(v\) is free.

**Proposition.** The conditional cost of one expanded factor of the capped load at \(v\), for the stated repeated-column templates, is at most \(h^{-0.002}\) at large heights. No enlargement of the old exclusions is needed. The bound is uniform in \(d,a,b\). In particular the two rows can be sampled before this calculation. It assumes nothing about legality after adding the double. It does require the usual independent upper atoms \(3/h\) when revealing unexposed original letters, and a weight \(3/h\) for each specified free letter.

The estimate concerns only tests with \(v\) among their free prescriptions. It cannot by itself rule out a test prescribed entirely at the added double and the kept sites. In the proof, \(h^{o(1)}\) factors include divisor counts, the dyadic sums and fixed role choices.

## The vertical diameter

Two corners of a tilted rectangle in one column must be opposite. The other diameter has the same midpoint and length. A specified vertical diameter therefore leaves only \(h^{o(1)}\) possibilities by the sum of two squares bound.

This handles a hidden tilted rectangle using \(A,B\). For two tilted rectangles with two common points in the same role, the four private points themselves form a rectangle. Indeed for common sides the private sides are translates along the perpendicular, and for common diagonals the two private diagonals have equal length and midpoint. If \(A,B\) are repeated in this private rectangle, the rectangle is tilted or axis-aligned. The latter would need a second repeated column and is impossible. The tilted case again gives only \(h^{o(1)}\) possibilities. In all these cases even the number of possible rows at \(v\) is at most \(h^{o(1)}\), hence cost at most \(h^{-1+o(1)}\) by the cap.

The following form also allows a vertical diameter with one known end and one unknown end. Measure signed heights relative to its midpoint. Write its ends as \((d,\pm s)\) and the other ends as \((d\pm r,\pm t)\), with signs on the second pair taken in opposite combinations if needed. Then
\[
                     r^2=(s-t)(s+t).
\]
The two factors are nonzero integers even for a half-integral midpoint, since each is a signed difference of corner heights. Knowing \(r\ne0\) and the absolute height of **any one** corner therefore determines the rectangle up to divisor choices, provided its central column \(d\) is fixed.

## Axis comparisons

For a one-point display, suppose both prescribed label points are among the three tilted black points. Apply the vertical-diameter count. Otherwise the owner comparison uses the second label point at the column of the missing corner. The first label point is a tilted black point in that same column. The vertical diameter has one known end, and \(|v-d|\) supplies \(|r|\), so the second count gives \(h^{o(1)}\) rows. A displayed vertical pair leaves a nonvertical diagonal, which cannot require both label cells. This uses the final graph to supply a possible remote owner as in the segment formula.

For a displayed horizontal pair the black tilted corners are necessarily the vertical diameter \(A,B\). The remaining prescriptions are two points of a common height in the other two columns. Once \(v\) is one of them, its partner's column is specified. If that partner is pinned, only one row is possible. Otherwise there are \(h\) row choices each charged twice at \(3/h\). The cost is \(O(1/h)\), including if the partner was kept but has not yet been exposed.

For an oblique display, the two complementary black axis points have the same abscissas as the two displayed corners. The multiset of the four prescribed abscissas is exactly that of the tilted rectangle. A repeated column therefore makes \(d\) its vertical diameter column. Since the display is oblique at most one of the two displayed points lies in column \(d\). At least one end of the vertical diameter is thus a known black point there, and the other columns are \(d\pm r\). The second count applies. Every case has conditional cost at most \(h^{-1+o(1)}\).

## A side and a diameter

For a mixed comparison let \(U\) be the private side, \(V\) the private diameter, and \(H\) twice the displacement of their midpoints. We have
\[
             |U|=|V|,\qquad U\cdot H=0,\qquad
                           H\ne0,\quad V\ne\pm U.
\]
Here both rectangles are tilted. In particular the private side has neither a vertical nor a horizontal direction. If \(A,B\) belong to a single chord it must be \(V\). There are \(h^{o(1)}\) choices for the vector \(U\). Placing one of its endpoints at abscissa \(v\) fixes \(H_x\), and perpendicularity fixes \(H_y\). The row cap suffices.

Otherwise orient \(U,V\) from the two label points. Translate the horizontal origin to \(d\) and write \(U=(r,s), V=(q,t)\), with \(U\) starting in row \(a\). The two remaining abscissas are nonzero and distinct, since they must use two singleton columns. With \(\Delta=b-a\), we obtain
\[
    r^2+s^2=q^2+t^2,\qquad
                    r(q-r)+s(t-s+2\Delta)=0.                 \tag{1}
\]
For given \(r,q\), the nonzero \(s\) divides \(r(q-r)\), and then \(t\) is determined. If both other endpoints are outside the label and the site other than \(v\) is pinned, the cost for spans at most \(2h^{1.02}\) is at most \(O(h^{0.022-1+o(1)})\) by the occupancy bound at \(v\). If the other site is not pinned there are \(O(h^{1.02})\) choices for it and each prescription costs \(O(h^{-2})\).

At larger horizontal span \(l\in[D,2D)\), the difference \(q-r=H_x\) satisfies \(|r(q-r)|\ll h^2\) by (1). Also \(|q^2-r^2|\le h^2\), so \(|r|\gg D\) and \(|q-r|\ll h^2/D\). Both endpoints outside the label lie within \(O(h^{0.98})\) of \(v\). Even allowing one pin at each such column, the resulting number of target rows is \(O(h^{0.98+o(1)})\). This proves the required saving.

The direct argument for vertical \(V\) avoids a boundary issue. Translating \(V\) onto the midpoint of \(U\) need not leave a vertical rival in the row strip. For instance take \(h=13\), \(V\) from \((0,1)\) to \((0,11)\), the common chord of vector \((6,8)\) centered at \((0,6)\), and the private side \(U\) obtained by translating this chord by \((-4,3)\). All these points are in the strip, whereas the translated vertical endpoint in row \(14\) is outside. A horizontal translation puts the example inside the board. The estimate above does not use the availability of such a rival.

## Two tilted rectangles with one common point

Call the common point \(W\), and the rectangle prescribing the target at \(v\) the second rectangle. Private points are the three other corners of each. Outside \(d\) all six private abscissas must be distinct, since no private cell is repeated. There are three ways to assign the label points. In particular, the two rows at \(d\) are not charged as two independent unexposed letters.

For use below, group the second horizontal spans below \(2h^{1.02}\) as short. At such a span the number of available pins within range is \(O(h^{0.022})\). For a longer scale \([D,2D)\), \(D=h^{1+\beta}\), write
\[
               M=O(h^{\beta+\nu}),\qquad
               J=C h^2/D=O(h^{1-\beta}).
\]
These bound the number of pins near \(v\) within \(O(D)\) and the short horizontal gap. In either case the pins include the bounded set of artificial points. Within \(O(h)\) of \(v\) there are \(O(h^\nu)\) pins. We use the following consequences of the two-sided geometric exclusions.

1. Two supplied private points in a tilted rectangle with the other private point at \(v\) permit only \(h^{o(1)}\) completions per pair. For adjacent supplied points the third column fixes the horizontal displacement of a perpendicular translate, and then its vertical displacement. For opposite supplied points use the sum of two squares bound.
2. At a long scale, if one supplied point is in the short pair of \(v\) and the other is far, below \(\beta=0.90\) they give at most \(O(h^\nu M)h^{o(1)}\) rows at \(v\). At larger scales they give at most \(O(h^\nu(h^{0.915}+1))h^{o(1)}\). This is the [last rich-line exclusion](bridge_two_sided.md#exclusions-depending-on-the-old-list). It permits arbitrary near points, and additional far points cost only a bounded number of rows per near point.
3. If \(W\) is the short neighbor of \(v\), both far supplied points are old, and \(\beta\ge0.45\), then for fixed \(W\) at most \(O(h^{0.33})\) rows are possible. Indeed the gap from \(W\) to the target is fixed, \(|W_x-v|\ll h^{0.55}\), and the fixed-gap perpendicular-line exclusion applies. The same signed gap and line determine the whole short vector. When one far point is additional, at most \(O(\min(M,J)+1)\) pairs per such point need be counted since the other column is within \(J\) of it.

**Both label points in the second rectangle.** They form its vertical diameter. At fixed \(v\) the possible target rows number only \(h^{o(1)}\). Drop the entire first comparison and ban each such row, at cost \(h^{-1+o(1)}\).

**Both label points in the first rectangle.** Its vertical diameter leaves only \(h^{o(1)}\) choices for \(W\). Drop the last requirement of the first rectangle after fixing \(W\). In the second rectangle let \(j\) be the number of supplied private points besides the target.

* At \(j=0\) choose the two signed vertical changes and factor their product. With \(W\) fixed, the cost is \(h^{2+o(1)}O(h^{-3})\).
* At \(j=1\) the point and \(W\) together with column \(v\) determine divisor choices of rectangles as in item 1. The cost is \(O(h^{1+e}h^{-2+o(1)})\).
* At \(j=2\) on a short span use the \(O(h^{0.044})\) pairs. On a long span with one point in the short pair of \(v\), use item 2. Otherwise \(W\) is the short neighbor of \(v\). Below \(\beta=0.45\) use \(O(M^2)\) pairs, and above that use item 3, including the bound with an additional far point. All these row counts suffice after multiplying by \(3/h\).

**One label point in each rectangle.** Write \(A\) for the first and \(B\) for the second. For the other private point \(C\) of the second rectangle, if it is supplied, drop all requirements of the first rectangle. At short spans count \(O(h^{0.022})\) possibilities for \(C\). At longer spans if one of \(B,C\) is near \(v\) use item 2. Otherwise \(B\) is an additional far point, so there are \(O(\min(M,J)+1)\) choices for \(C\). In each case use item 1 and charge only the row bans at \(v\).

Suppose \(C\) is not supplied. For each \(W\) let \(P(W)\) bound the cost of the first rectangle with \(A\) prescribed. The other two private points may be supplied or unsupplied. Count a rectangle with \(i\) of those two supplied at cost \(O(h^{i-2})\) for \(i=0,1\). If any first rectangle at this \(W\) has **both** supplied, charge one for that case regardless of the number of witnesses. This is a pointwise upper bound. All such witnesses give the same remaining prescription for a fixed second rectangle. No uniqueness assertion about tilted completions after adding the double is needed.

For a fixed \(W\) there are \(O(h)\) rectangles containing \(A,W\), by the adjacent and diagonal counts. Thus \(P(W)=O(1)\), and its term at \(i=0\) is \(O(1/h)\). Compatibility between the two rectangles may be dropped in the numerical count, after assigning supplied sites and charging atoms only to genuine configurations with distinct unsupplied columns.

Put \(R=|v-d|>0\). When the target and \(B\) are opposite in the second rectangle, there are at most \(h^{1+o(1)}\) choices by taking the target row and using the diagonal count. When adjacent and \(R\ge h^{0.01}\), the other absolute horizontal change is at most \(h^2/R\), so there are at most \(h^{1.99+o(1)}\) choices. Here the row of \(B\) fixes vertical translation. The same argument at short spans gives \(O(h^{1.02+o(1)})\) choices even when \(R\) is smaller. Multiplying by \(P(W)\) and \(O(h^{-2})\) for \(C\) and the target suffices in all these cases.

It remains that \(R<h^{0.01}\) and the second span is long. Now \(B\) and the target form the near pair, with \(W\) at distance comparable to \(D\) from \(d\). This has two consequences.

* In the first rectangle \(A\) and \(W\) are opposite, or they are adjacent along a side of horizontal length comparable to \(D\). Their total number of rectangles is at most \(O(J+h^{o(1)})\), by the diagonal count and the bound on the other horizontal change in the adjacent case. Thus the \(i=1\) term of \(P(W)\) is \(O(h^{-0.02+o(1)})\). Together with the \(i=0\) term this suffices even with \(h^{2+o(1)}\) second rectangles.
* In the \(i=2\) case one of the two supplied points of the first rectangle besides \(A\) lies within \(O(h)\) of \(A\). Indeed the first span is at least the separation of \(A,W\), and \(W\) cannot be the short neighbor of \(A\). This near supplied point has \(O(h^\nu)\) choices since \(d\) is within \(h^{0.01}\) of \(v\). The last supplied point has \(O(h^{1+e})\) choices. Three private corners determine the remaining corner, so only \(O(h^{1+e+\nu})\) different \(W\)'s need be counted. For each, \(B,W\) and the abscissa \(v\) determine the second rectangle up to divisor choices. After charging \(O(h^{-2})\) for \(C\) and the target this gives \(O(h^{-1+e+\nu+o(1)})\).

This completes the repeated-column estimate. The two different pins at the same abscissa were never treated as distinct independent singleton columns, and no original legality condition was applied to an artificial row. Separate arguments are necessary for tests with only one prescribed label point, for tests with no free prescription, and for finding an admissible location for each required label.
