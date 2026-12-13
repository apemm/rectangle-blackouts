# Six-point tests with no nearby pin

12 December 2026

The estimates for [two-sided pins](bridge_two_sided.md) exclude columns in dense regions. For tests using only distant pins a much shorter list works, with no density assumption. This distinction is useful when asking how far a new frozen interval can start from any previous one.

**Proposition.** Fix \(0<\gamma\le 0.01,\ 0<e\le0.01,\ 0<\sigma\le0.01\). Put
\[
                 R=h^{2-\gamma},\qquad J=C h^\gamma.
\]
On an interval of \(O(h^2)\) columns with margins, take at most \(h^{1+e}\) old points \(S\), at most one per column. There is a set of at most
\[
                          h^{\,2e+3\gamma+2\sigma+o(1)}          \tag{1}
\]
target columns determined by \(S\) alone. Outside it, at any free target \(v\) the six-point tests for which **all current pins of the test** have horizontal distance at least \(R\) from \(v\) have conditional one-factor cost at most \(h^{-\sigma}\) in the capped moment argument. The bound is uniform over a subset of the old list and any bounded number of additional pins, all with the legal-completion condition from the earlier proof.

If no kept position lies within \(R\) of \(v\), the estimate includes every six-point test there. If there are nearby retained positions, the statement only applies to the specified part of the factor expansion. In particular a newly exposed point close to \(v\) is a near pin at the next factor. The classification is by the pins before expanding the current factor.

## The only expensive case

Use the [two merging rules](bridge_six_near.md#expansion), the same first-rectangle weights \(A_i(W)\), and let \(j\) be the number of pins in the second rectangle, whose private point in column \(v\) is being tested. The common point is \(W\). Write \(M=O(h^{1+e})\) for the total pin budget. In this proof counts allow \(h^{o(1)}\) factors. Restrict the pin list at the tested column to the distant pins when bounding this part of the expansion.

First suppose \(|W_x-v|\ge R/2\). The second rectangle has a short horizontal leg of size at most \(J\), and \(W,v\) are in opposite clusters. At given \(W,v\) there are \(O(J)\) shapes up to divisor factors by choosing this short leg, since the horizontal displacements determine the product of the two vertical changes. There are no two pins in the second rectangle since one would be near \(v\). With \(j=0\) the \(A_0\) term costs \(O(h^{-1})\) by the shape count, and the other terms cost \(O(J M^2 h^{-3})\) by their global sums in (1) of [selective freezing](bridge_six_freezing.md#counting-the-first-rectangles). With \(j=1\), if the two first pins form a diagonal their total first weight is \(O(M^2/h)\), giving the same \(O(J M^2 h^{-3})\). The remaining first weights have supremum \(O(1+M/h)\). A specified second pin and \(v\) belong to different clusters, so \(O(MJ)\) possibilities for that rectangle suffice and its contribution is \(O(MJ(1+M/h)h^{-2})\).

Now let \(|W_x-v|<R/2\). Any pin on the first rectangle lies at distance at least \(R/2\) from \(W\), hence belongs to the far pair of a rectangle of short gap at most \(J\). Likewise all pins of the second rectangle are far from \(v\). In particular \(A_3=0,\ A_0\ll h^{-1}\) and \(A_1\ll M J h^{-2}\). For \(A_1\) a known long leg forces the perpendicular vertical change to be a multiple of an integer of order at least \(R/h\), and a diagonal leaves only divisor choices. At fixed \(W_x\),
\[
                        \sum_{W_y} A_2(W)\ll M J/h
\]
because the two first pins are a close pair and their positions and \(W_x\) determine the first rectangle up to divisor counts.

For \(j=0\) sum this last estimate and the two earlier estimates over the \(O(h^2)\) second shapes, each fixing \(W_x\), then multiply by \(h^{-3}\). The result is \(O(h^{-1+e+\gamma})\). For \(j=1\) there are \(O(MJ)\) second rectangles as in the opposite-cluster calculation for a prescribed pin and \(v\), and \(A\ll h^{e+\gamma}\) suffices. This costs \(O(h^{-1+2e+2\gamma})\).

For \(j=2\) there are at most \(O(MJ)\) second rectangles. Each is given by two far points whose horizontal gap is at most \(J\), with the target abscissa fixing the translate. Thus \(A_0,A_1\) cost at most \(O(h^{-1+2e+2\gamma})\). Only \(A_2\) remains. If one second pin is additional, at most \(O(J)\) possibilities suffice since there are boundedly many additional pins. Likewise an additional first pin, at fixed \(W\), leaves \(O(J)\) possibilities. All terms with an additional pin therefore cost \(O(MJ^2 h^{-2})\). The only remaining case has **two old far pins on each rectangle**, with \(W\) and both unpinned private points near \(v\).

## Counting the exceptional targets

For an ordered first pair make a line perpendicular to the pair through the first endpoint, and retain its oriented shift. A possible \(W\) lies on this line and the other near endpoint is \(W\) plus the shift. Count each identical line and shift once since repeated witnesses prescribe exactly the same remaining point, even when it is a retained letter not yet exposed. From all of \(S\) this gives at most \(N\ll M J\) line-shift pairs, with multiplicity at most \(O(J)\) per line since the signed horizontal shift determines the shift at fixed direction. Let \(T(W)\) count line-shift pairs incident at \(W\).

At
\[
                   B=h^{1-e-\gamma-2\sigma},
\]
the number of points with \(T(W)\ge B\) is
\[
           \ll (N/B+N^2J/B^3)h^{o(1)}
                   \ll h^{2e+2\gamma+2\sigma+o(1)}
\]
by the [weighted incidence estimate](bridge_six_near.md#lines-and-a-few-further-cut-exclusions). The second term is smaller since \(N J=o(B^2)\). Exclude every column within \(J\) of the abscissa of one of these points. This gives (1).

Else the remaining case costs at most \(O(MJ B h^{-2+o(1)})\le h^{-2\sigma+o(1)}\), by summing over the second far pairs and charging both unpinned letters. This proves the proposition.

## A sliding interval consequence

At a fixed \(v\) there is a second sufficient condition requiring no rich-point test. Write \(m_v\) for the number of old pins in the relevant horizontal range, which can be taken as the union of the two intervals of distances between \(R\) and \(5h^2\) from \(v\). In the two-old-pair case there are at most \(O(m_v J)\) possibilities on each side, so even the ordinary sum is \(O(m_v^2 J^2 h^{-2})\). In particular if \(m_v\le h^{1-\gamma-2\sigma}\) this case is negligible. All other cases have already been bounded. This works simultaneously for every sliding choice of retained subset subject to that count.

Consequently if a sequence of such expansions adds a column due solely to the no-near-pin part at cost above \(h^{-\sigma}\), its column must belong to the list (1) and must see more than \(h^{1-\gamma-2\sigma}\) old retained points in that range. The list can be made using the final union of the old points on a prefix, since the line-shift test is monotone. For \(2e+3\gamma+2\sigma<\nu\), there are fewer than \(h^\nu\) such columns per interval of length \(O(h^2)\), provided the bound \(h^{1+e}\) on the old union holds there.

This consequence alone does not bound the growth of a retained component around those columns. In particular an occupied region could in principle acquire many new pins close to a first exceptional site.
