# Owner tests across a cut

I use the [quadratic slope estimate](quadratic_slope.md) to treat triangles with an axis rival. The aim is to continue the past in one quadratic phase even if the original future changes phase.

Fix a cut of the rows \(\pi\) at distance \(r=O(G)\) from \(c_0\), where \(G=(\log h)^2(\log\log h)^2\) and \(R=G/h\). Use the definition of \(g\) in the slope estimate. An ordinary row is one on which the actual and reference colors agree. The word length is \(n\), and \(h\) is sufficiently large and fixed first. Only cuts before columns \(x\) at distance at least \(10h^2\) from the ends are considered. The past consists of columns strictly before \(x\).

**Proposition.** In a component of rate at least \(\lambda_Q\), outside an exponentially small fraction of length-\(n\) paths, all but \(O(nh^{-0.0002})+O_h(1)\) cuts have the following property. One can choose a quadratic clock \(t\) and designate at most \(h^{1.02}\) future columns for deletion. None is within \(h^{0.4}\) of the cut. Each interval of length \(h^{0.48}\) contains at most \(h^{0.02}\) designations. In the next \(L=2(1+\lfloor(h-1)^2/4\rfloor)\) columns use the independent uniform law on the ordinary rows with \(c_0(y)=t(v)\), apart from those deletions. All crossing tests involving a tilted triangle and a remote owner can be excluded by events of load at most \(\eta\) at every future site. Here \(\eta>0\) is an arbitrary fixed constant, and load is the sum of event probabilities over events involving the site. No exclusion is required entirely on fixed sites.

More precisely, count a triangle by its three required black points and the column of its remaining corner. The latter needs a singleton of color opposite the corner to cause an axis rival. Where its color is known, the event need not prescribe that singleton. We can therefore use events on just the future black points of the three. All triangle comparisons here are contained in the past and the next \(L\) columns. Other local tests are handled separately in [the connection argument](vacancy_bridge.md).

## Marked positions and phase boundaries

Start with the [product cover](bridge_products.md) and (1), (2) of the slope estimate. These properties are available with an exponentially small exception. The products have \(O(nR)+O_h(1)\) free positions, including bad intervals, short pieces and all misplaced letters. There are \(O(nR/h)+O_h(1)\) endpoints of long pieces. Add markers for every actual exceptional row used anywhere in the word. We may assume these additional markers number at most \(nh^{-0.99999}+O_h(1)\). Indeed, in the product experiment the probability at each site is \(O(G/h)\), and the binomial upper tail for this threshold costs \(\exp(-\Omega(nh^{-0.99999}\log h))\). This absorbs the product-cover comparison cost \(O(n(\log h)^4/h)\).

Use blocks of \(h^2\) for the majority slopes, as in that theorem. Mark also every position of \(g\) not matching the majority of its block. Ignore the final incomplete block and its neighborhood by an end loss \(O_h(1)\). The total number of marks, including the free positions, is \(O(nh^{-0.99999})+O_h(1)\). We may record the entire set of marks, the long-piece endpoints and phases, the block slopes and all changes of block slope for a cost at most
\[
                 \exp(O(n h^{-0.99999}\log h)+O_h(1)).
\]
This is \(\exp(o(n h^{-1+0.0001})+O_h(1))\) as \(h\) grows. In applying upper bounds we sum over records under the original independent product laws. We never condition on a marker being correct.

Discard cuts within \(5h^2\) of a change in majority slope, at cost \(O(nR)+O_h(1)\) by (2) of the slope proof. Also discard cuts for which, at some dyadic scale \(h\le D\le 4h^2\), the \(10D\)-neighborhood contains more than
\[
      h^{0.005}D/h\ \text{marks},\qquad
      h^{0.005}D/h^2\ \text{long-piece endpoints}.               \tag{1}
\]
Use a dyadic list starting at \(h\) and ending at the first scale at least \(2h^2\). The costs are \(o(nh^{-0.0002})+O_h(1)\) by double counting. Finally discard cuts within \(h^{0.99}\) of any mark, at the same order of cost. The cut is now inside a long piece, with no endpoint within \(2h\) by (1). Choose its phase as \(t\) for the new letters. The slope of this piece is its block majority, since \(g\) is unmarked at the cut and both adjacent letters agree with the phase.

## Which tests can occur?

Call an old column spoiled if it is marked, is an endpoint of a long piece or immediately adjacent to one, or belongs to a piece of different slope. In the inspected region a long piece of different slope can have no interior pair of consecutive unmarked positions. Indeed those positions would give \(g\) equal to its slope in a block of the other majority. Short pieces and bad intervals are marked throughout. Thus (1) bounds the spoiled count in neighborhoods of length \(O(D)\) by \(O(h^{0.005}D/h)\). For example every unmarked position in a different-slope piece must be adjacent to a mark or endpoint. There is no spoiled position within \(h^{0.99}/2\) of the cut.

Write the two horizontal leg lengths of a tilted rectangle in increasing order \(q\le d\), so \(qd\le h^2,\ q\le h\). The four columns form two pairs at gap \(q\), allowing the two middle columns to coincide. For each pair, if both columns are ordinary unspoiled old positions in the same piece, the sum of their colors is the sum given by the continuation clock, since a constant change cancels. This also holds for a future pair, and for an unspoiled pair straddling the cut since its old column is in the adjoining piece. Thus the triangle test can only be active if at least one of the following holds.

* Some past column is spoiled or a gap-\(q\) pair crosses a long-piece endpoint in the past.
* The missing corner is in an exceptional row.

Indeed otherwise the sum of the four singleton colors in the four columns with multiplicity is zero in \(\mathbb F_2\), by the [rectangle identity](periodic_protected_components.md#the-periodic-anchors) for \(t\) and \(c_0\). The three required points are ordinary and the missing corner has the same color as its column's singleton. We can keep all cases listed above, even those giving no actual conflict.

If all three black points are old and the missing column is new, it is within \(h\) of the cut because a horizontal neighbor is at gap \(q\). At the original cut the missing point has the same actual color as the original singleton there, by legality. Thus using the chosen phase is safe at every unmarked future site in this range. Delete the marked sites there, at cost \(O(h^{0.005})\), none near the cut. This deals with the tests having no new prescribed point.

## The load before pinning letters

Fix a future column \(v\) required to be black in the triangle. Count shapes by horizontal span, putting spans at most \(2h\) into the first scale \(D=h\). At larger scales use \([D,2D]\). Put \(J=O(h^2/D)\) so \(q\le J\) at every scale. Once the horizontal legs are fixed, the two vertical changes have \(h^{o(1)}\) possibilities by factoring \(qd\). A vertical translate is still free.

In the first alternative above we may charge a past column \(i\) which is spoiled or within \(J\) of a piece endpoint. In the relevant neighborhood their number is
\[
           O\big(h^{0.005}(D/h+JD/h^2)\big)
                      = O(h^{0.005}D/h).
\]
Here and below constants in the neighborhoods can be enlarged by an absolute factor in (1). If \(i\) is not the short neighbor of \(v\), choosing \(q\) determines \(d\) up to a bounded number of choices, giving \(O(h^{1.005+o(1)})\) shapes. If it is this neighbor, its distance from the cut is at most \(J\). The lack of spoiled positions near the cut and the absence of a piece boundary within \(2h\) imply that this possibility requires \(D=O(h^{1.01})\). The value of \(q\) is fixed by \(i,v\) and there are \(O(D)\) choices for \(d\). The number of shapes is therefore \(O(h^{1.025+o(1)})\). The first alternative costs at most \(O(h^{1.025+o(1)}h/h^3)\) per site, counting the translations and the weights \(3/h\) per required letter, old or new. Only triples on three distinct columns need be counted.

For the second alternative, the ordinary shape count is \(h^{2+o(1)}\) by choosing the two vertical changes and factoring their product. The missing row leaves only \(r\) translations. Its cost is \(r h^{-1+o(1)}\).

## A moment bound with the past fixed progressively

For a cut \(x\) and a future \(v\) sum the weights \((3/h)^s\) of matching candidates, where \(s\ge1\) of the three black points are future points, and the other prescribed points must occur in the past. Merge identical one-letter prohibitions at \(v\). One may use the two alternatives above to decide which tests to retain, using only the record and the shape. This is an upper bound on the required load whenever the record is correct.

Apply the [moving cut argument](bridge_cut_dispersion.md#moving-the-cut), with its old pins \(S\), \(k=100000\), \(m=\lfloor n h^{-1+0.0001}\rfloor\) moments and at most \(2k\) fresh pins within a moment. Retain its initial availability conditions for \(S\). Thus at long scale \(D=h^{1+\beta}\) there are at most \(M_D=O(h^{\beta+0.002})\) pins in range. Here long means \(D>h^{1.02}\), and all shorter dyadic scales have \(O(h^{0.022})\) pins. At long scales the short neighbor of \(v\), if a past pin, is fresh since \(J=O(h^{0.98})\). We bound the cost of each expanded factor, allowing the exclusions below to depend on \(S\) but not on the fresh pins. Merging one-letter tests permits us to charge a row just once when several already fixed pairs give it. Tests not yet fixed can be bounded by the union sum.

With no pins the preceding shape estimate applies. With one pin on a short scale or a fresh near pin, the pin fixes translation, so the first alternative costs at most
\(O(h^{0.022+1.025-2+o(1)})\). In the second alternative the difference of the pinned and missing heights is fixed for each of \(r\) choices. This determines a vertical leg or a signed sum of the two vertical legs. Thus only \(O(rh^{1+o(1)})\) shapes per pin remain. With one far pin on a long scale, the column of the pin, \(v\) and \(q\) fix \(d\) up to bounded choices. Both alternatives together cost \(O(M_D J h^{-2+o(1)})\).

With two pins the two points and the column \(v\) determine at most \(h^{o(1)}\) completions. Indeed for adjacent vertices the third column fixes the other horizontal displacement, and for opposite vertices the sum of two squares bound applies. Thus short scales cost at most \(h^{-1+0.044+o(1)}\). If one pin is the short neighbor of \(v\) in a long rectangle, use exactly the [near and far pin exclusion](bridge_six_near.md#the-second-rectangle-with-nonlocal-w) for the second rectangle there. It uses only the two pinned points, \(v\) and the fourth point, with no restriction on that fourth point apart from geometry. It costs \(h^{-0.01+o(1)}\), after excluding \(o(nh^{-0.0002})\) cuts. For completeness, below \(\beta=0.9\) there are at most \(O(k M_D)\) pairs. Above that scale fix the gap \(q\le J\) between the near pin and \(v\). With the far pin old, the near pin must lie on a perpendicular line through that far pin or through its translate by the short vector. Different target rows give distinct slopes, and the rich-point bound with \(O(M_D h)\) lines and richness \(h^{0.99}\), summed over gaps, gives exactly the stated exclusion. Two fresh pins cost \(O(k^2 h^{-1+o(1)})\).

It remains that the two pins form the far pair. If either is fresh, the number of choices is \(O(k\min(M_D,J))\ll h^{0.502}\). With both old, at \(\beta<0.49\) there are \(O(M_D^2)\ll h^{0.984}\) pairs. At the remaining scales we use two exclusions.

1. Exclude any cut where at least \(h^{0.99}\) far-pair projections from \(S\) occur at a column \(v\) in the first \(1+h^{0.4}\) future positions. Each old first point has \(O(J)\) possible partners. Each such pair translates along a primitive perpendicular in at most \(O(h)\) ways in the strip, since its vertical step is nonzero. A projected column costs at most \(1+h^{0.4}\) cuts. Thus at each remaining scale the number excluded is
\[
       O(|S|Jh^{1.4-0.99})=o(n h^{-0.0002}/\log h)
\]
since \(J=O(h^{0.51})\).
2. For a fixed remaining cut the number of old pairs in range is \(O(M_D J)\ll h^{1.002}\). Each again gives \(O(h)\) projections. Designate as exceptional every future column beyond the near range with at least \(h^{0.99}\) such projections at some scale. There are at most \(O(h^{1.012}\log h)\) such columns. In any interval of length \(h^{0.48}\) the count is only \(O(h^{0.012}\log h)\), because the perpendicular translation has horizontal step at least a constant times \(D/h\) to achieve span comparable to \(D\) in the strip. Hence it meets that interval at most once for large \(h\).

For a column not thus designated the remaining two-pin cost is \(O(h^{-0.01+o(1)})\). All the bounds including dyadic sums are at most \(h^{-0.003}\) per factor for large \(h\).

The column exception list in the second exclusion is recomputed from the old pins at each step. If more than \(h^{1.015}\) future columns have load greater than \(\eta\), or more than \(h^{0.015}\) in any interval of length \(h^{0.48}\) do, or any column in the near range does, one such column lies outside this list, regardless of the current pins. Hence on the event that at least \(n h^{-0.0002}\) cuts have this failure, the moving moment expansion can always use a bad column outside the list at at least half those cuts, just as in [the sparse six-point estimate](bridge_six_sparse.md). There are at most \(L\) columns to try per cut, and the factor \(h^{-0.003k}\) absorbs this, the inverse cut fraction, and \(\eta^{-k}\). The joint probability of this many failures for a fixed record is at most \(\exp(-n h^{-1+0.0001})\). Summing over records and covering products is harmless by the recording cost above. Deleting the actual heavy columns and the previously designated marked columns therefore suffices. Deleting additional future columns cannot introduce any violation into this list, since the owner set stays fixed. This proves the proposition.
