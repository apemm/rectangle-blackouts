# Owner tests with old points on either side

12 December 2026

Use the notation of [the one-sided projection estimate](owner_progressions.md). At first consider a fixed interval \(I\) of length at most \(L\), with a margin of \(2L\) on each side. In the load estimates count only triangles with a required black point in \(I\), so all their vertices are in the enlarged interval. Take
\[
  0<\epsilon\le10^{-6},\qquad
  c=\epsilon/1000,\qquad e=\epsilon/200,\qquad \nu=\epsilon/20.
\]
Suppose a proposed actual singleton color pattern \(\Gamma_i\) is given throughout this interval and its margins. Let \(u\) be one bit, \(t(i)=Q(i)+ui\). Mark the indices
\[
  \Gamma_i+t(i)\ne\Gamma_{i+1}+t(i+1)
\]
and the sites of original letters in exceptional rows. Colors and \(t\) are taken modulo two. The entire set of marks is \(B\), and we assume \(|B|\le h^{1+e}\). The common phase need not have the same intercept in different pieces.

A kept column retains its original letter and must have actual color \(\Gamma_i\). A free column has the ordinary alphabet of color \(\Gamma_i\). The sets can depend on the original word. In each owner test the three black points are the prescriptions. The fourth corner gives a test only if its actual row color differs from \(\Gamma\) at its column. When a free position \(v\) is among the prescriptions, use the capped load of [the two-sided estimate](bridge_two_sided.md). This counts a banned row only once, using weight \(3/h\), when two kept points already give a ban.

Here are the two estimates.

1. For this first estimate require a refinement of the marks. Off a set \(E\) of at most \(h^{1+e}\) sites containing all exceptional letters, assume \(\Gamma+t\) is constant on each piece of a partition with at most \(h^e\) internal boundaries. Given a list \(S\) of at most \(h^{1+e}\) old points with at most one per column, exclude at most \(h^{2-\nu+e+o(1)}\) columns of \(I\). Off those columns the conditional cost in one expanded factor of the owner load is at most \(h^{-\epsilon/2}\). The conclusion holds for all subsets of the list and \(O(1)\) additional pins. The exclusion set uses only \(S,B,E\), the boundaries and the cut of the rows.
2. With the same bound on \(S\), for **projections** from the short horizontal pair opposite \(v\) at horizontal distance at least \(h^{2-\gamma}\), where \(5\epsilon\le\gamma\le0.02\), no local density exclusion is needed. Here both opposite points are kept, and the point paired with \(v\) is the missing one. Exclude the \(4h^\gamma\)-neighborhood of \(B\), at most \(h^{7\epsilon+7\gamma}\) arithmetic progressions and at most \(h^{1.2\epsilon+\gamma}\) other sites. The same conditional cost bound holds elsewhere. The progressions depend only on \(B\). Each has step at least \(h^{1-\gamma-\epsilon/5}\). The neighborhood can be omitted if the missing column's difference from \(t\) is known to equal that of \(v\). For exceptional missing rows only the scattered sites are needed.

In the second estimate distance means the absolute horizontal change of the long leg. If all points of \(S\) are at least \(h^{2-\gamma}\) from \(v\), all opposite pairs from \(S\) are at these distances, since one endpoint translates onto \(v\). There is no dependence here on which subset of \(S\) will be retained. In neither statement are arbitrary numerical rows assigned to unexposed kept letters. Each newly required kept letter costs its independent atom, at most \(3/h\), as in the other moving moment estimates. The passage to assertions about actual words is given below.

In particular, take \(\Gamma\) equal to the original actual colors. At a position where \(g_i=u\) and there are no original exceptional letters throughout a neighborhood of radius \(h^{1-\delta}\), with \(0<\delta<1-\gamma\), the near pair has equal \(\Gamma+t\) for every projection at the stated distance. More generally it suffices to have equal offsets from \(t\) at the target and missing columns, even if these are specified by a different continuation. The far-side condition used in the projection proof is simply a mark between its endpoints or at either endpoint.

## What the marks imply

For an ordinary missing row the quadratic rectangle identity requires a short horizontal pair meeting a mark in its closed column interval. Indeed, otherwise at each black point the reference color equals \(\Gamma\). The two ends of either short horizontal pair have the same value of \(\Gamma+t\), so the remaining point has reference and actual color equal to \(\Gamma\) too. This argument uses the actual colors at the kept sites, including when they differ from the pure clock. If the pair containing \(v\) consists of \(v\) and the missing point, the sole reason for a mark needed on that pair is a change of \(\Gamma+t\) between its endpoints. Neither original row there needs to be inspected.

Use only this necessary mark condition or an exceptional missing row in the counts below. Thus in all estimates under independent laws we impose no conditioning on whether the marks are correct. For every configuration take the union over the at most four choices of which of the other two required points are kept. An as-yet unexposed required kept letter and a free prescription both have the same upper weight \(3/h\). If a column is already pinned but might instead be free, sum the case of a pinned original letter and the distinct case of a free prescription charged its weight. This gives a common bound for all later choices of the kept set. In taking a cap at the specified point, first count just the distinct rows already forced by two supplied pins. For the remaining rows one may sum probabilities without the cap.

## The first estimate

Use all exclusions of [the two-sided geometric proof](bridge_two_sided.md#exclusions-depending-on-the-old-list). Add the same occupancy exclusion for \(B\cup E\), so that at each surviving \(v\) and each dyadic \(D\) from \(h\) up to the first scale above \(2h^2\) the number of marks within \(100D\) is \(O(h^\nu D/h)\). This costs \(O((|B|+|E|)h^{1-\nu}\log h)\) positions by double counting. Exclude also positions within \(h^{0.99}\) of any mark or site of \(E\), and within \(h^{1.04}\) of any piece boundary.

Take a horizontal span scale \([D,2D)\), putting all shorter spans up to \(2h\) in the first scale \(D=h\). Write \(D=h^{1+\beta}\), and \(J=C h^2/D\) for the bound on the short horizontal gap. The pinned count in range is \(M=O(h^{\beta+\nu})\). All counts allow constants and divisor factors \(h^{o(1)}\).

At spans below \(2h^{1.02}\), an ordinary missing row requires a site of \(E\) among the four columns, since no piece boundary is in range. At larger spans, the pair containing \(v\) cannot meet a mark since \(J\ll h^{0.98}\). For the opposite pair either a column is in \(E\) or it crosses a piece boundary. We count the following cases.

* With no pinned prescriptions and an ordinary missing row, if the opposite pair has a site of \(E\), the two horizontal changes have \(O(h^\nu(D/h)J)\) choices. Indeed, choose that site and the short gap. If the opposite pair crosses a boundary at a larger scale there are \(O(h^e J^2)\) choices, by choosing the boundary, the distance of the first endpoint and the gap. In each case the vertical changes cost divisor counts, and there are \(O(h)\) translations. The cost after multiplying by \(h^{-3}\) is at most \(h^{-0.039+o(1)}\). A site of \(E\) on the pair containing \(v\) fixes its gap and allows \(O(D)\) choices of the other change. This possibility occurs only at spans \(O(h^{1.01})\), and gives \(O(h^{\nu+0.01}h^{1.01}h^{-2+o(1)})\).
* With no pin and an exceptional missing row, choose the two vertical changes and factor the product. There are \(O(G)\) translations and the cost is \(h^{-1+o(1)}\).
* With one pin in the opposite pair, choosing its column and the short gap gives both horizontal changes up to roles. The cost is \(O(MJ h^{-2+o(1)})\). A pin on the pair of \(v\) has \(O(h^\nu)\) choices. At short spans this fixes the gap, leaving \(O(h^{1.02})\) choices for the other change. At longer spans an ordinary missing row needs the opposite pair to meet a mark, giving \(O(h^\nu(D/h)J)\) choices for that change per pin. An exceptional missing row and the pin leave a signed vertical change or sum of changes determined in \(O(G)\) ways, hence \(O(Gh^{1+o(1)})\) possibilities. All these counts suffice after multiplying by \(h^{-2}\).
* With two pinned prescriptions, one in the pair of \(v\) and one on the other side, use the last rich-line exclusion of the two-sided proof. Below \(\beta=0.90\) there are \(O(h^\nu M)\) pairs. At larger spans each of \(O(h^\nu)\) near pins gives at most \(O(h^{0.915}+1)\) distinct rows. Two pins and the third column give divisor counts by perpendicular projection or by the sum of two squares bound for the diagonal.

For the two pins forming the opposite short pair, a source can project to at most \(O(h)\) columns because its primitive perpendicular has a nonzero vertical step. When \(\beta<0.49\) we need count only \(O(M^2)\) pairs. For \(\beta\ge0.49\) partition \(I\) into intervals of length \(D\). In one interval containing a surviving column all relevant old points lie among \(O(M)\) points. At most \(O(M\min(M,J))=O(h^{1+2\nu})\) ordered old pairs are relevant. Exclude columns where at least \(h^{1-\epsilon}\) of those pairs project. This costs at most \(O(h^{1+2\nu+\epsilon})\) columns per interval, or \(O(h^{1.51+2\nu+\epsilon})\) per scale. An additional pin in that pair costs at most \(O(\min(M,J)+1)\) choices per additional pin. This proves the first estimate after summation, since all the two-pin counts are multiplied by \(O(1/h)\).

## Projections beyond the long-distance cutoff

This part has no hypothesis on \(E\) or piece boundaries. Use only the number of marks \(B\). With distance at least \(h^{2-\gamma}\), the short gap is at most \(h^\gamma\). At a column outside the stated neighborhood of \(B\), the opposite pair must meet a mark unless the missing row is exceptional. This also holds whenever the two near columns have equal \(\Gamma+t\).

With zero pins the count for an ordinary missing row is at most
\[
                 O\bigl(|B| h^{2\gamma} h^{1+o(1)}\bigr)
\]
before the weight \(h^{-3}\), by choosing a mark, the short pair abscissas and the vertical translation, with divisor choices for the vertical changes. For an exceptional missing row use the earlier unpinned estimate. With one pin in the opposite pair, there are \(O((|S|+1) h^\gamma)\) pairs of abscissas, a cost at most \(O(h^{-1+e+\gamma+o(1)})\). With two pins including one additional pin, use \(O(h^\gamma)\) pairs.

With two old pins, all scales together have \(N=O(h^{1+e+\gamma})\) possible ordered sources. Each gives at most one projected row at a fixed \(v\). With exceptional missing row each source gives only \(O(G)\) columns in total, so fewer than \(h^{1.1\epsilon+\gamma}\) columns have \(h^{1-\epsilon}\) such sources.

With an ordinary missing row write the ordered source as \(A,A+g(p,q)\) in primitive form. The target belongs to \(A+\mathbb Z(-q,p)\), which forces \(|q|\ge h^{1-\gamma}\). Group sources by \((|q|,A_x\bmod |q|)\). Count only sources with an intervening mark, endpoints included. Retain a group for consideration if it has at least \(h^{1-3\epsilon-\gamma}\) sources. Such a group has at least \(h^{1-3.1\epsilon-2\gamma}\) distinct first columns. These are more than \(2h^\gamma\) apart, so the marks used by different first columns are distinct. Choosing a common signed offset by pigeonhole, at least \(h^{1-3.2\epsilon-3\gamma}\) of the marks lie in one translate of the group's residue class.

Consequently we may generate a list without using any of the supplied heights in \(S\). For all moduli between \(h^{1-\gamma-\epsilon/5}\) and \(h\), retain every class containing at least \(h^{1-3.2\epsilon-3\gamma}\) marks in the enlarged interval. Take all translates by integers of absolute value at most \(h^\gamma\) and restrict to \(I\). As each pair of marks has a difference with only divisor counts of moduli, this gives
\[
         O(h^{2e+6.4\epsilon+7\gamma+o(1)})
                                       \le h^{7\epsilon+7\gamma}
\]
progressions. Outside the list two different target columns \(v,v'\) have at most \(h^{1-3\epsilon-\gamma+o(1)}\) common eligible sources, since \(q\mid v-v'\) and only the small groups remain. Multiplying this quantity by \(N\) gives \(o(h^{2-2\epsilon})\). The [Cauchy bound on source multiplicities](owner_progressions.md#an-estimate-for-previously-revealed-points) gives \(O(N/h^{1-\epsilon})\) columns outside this list supporting at least \(h^{1-\epsilon}\) such sources. Together with the exceptional missing-row bound these are the scattered sites. This proves the second estimate.

## Consequences for original words

To make the quantifiers explicit, consider a leading component of the owner graph for the fixed cut, of rate at least \(\lambda_Q\). Except on an exponentially small fraction of length-\(n\) paths, the following statements hold for all but \(O(nh^{-c})+O_h(1)\) choices of the left end of \(I\), for any fixed length at most \(L\). Use the color pattern \(\Gamma\) equal to the actual colors of the original path on the whole inspected interval. The estimates also hold for a fixed pure phase of the local majority slope on the entire interval, always requiring the kept letters to have the proposed colors. Fix \(\eta>0\).

* For every compatible kept set at once, the capped owner load from tests with a free prescription is at most \(\eta\) off a common list of at most \(h^{2-\nu+2e}\) columns. This list may depend on the original path.
* For the projections of the second estimate, off the stated neighborhood of \(B\) and the progressions generated by \(B\), at most \(h^{1.3\epsilon+\gamma}\) columns have more than \(\eta h\) banned rows. One may count all projections from eligible original pairs prior to choosing which points to retain. With a pure phase one omits the neighborhood. With exceptional missing row alone, omit both the neighborhood and the progressions.

Here the first assertion by itself does not give a contiguous interval on which everything can be changed. Its uniformity does let one keep the entire exceptional list for resampling at the original colors. Further tests besides the owner tests still have to be imposed.

For the proof, use the product cover and the block slope estimate, with the same end exclusions as in [the one-sided owner proof](bridge_owners.md). The original exceptional letters number at most \(nh^{-1+c/4}+O_h(1)\) outside an exponentially small exception, by the binomial tail under each covering product. Record their positions, the block slopes and the wrong bits. These records cost \(\exp(O(nh^{-1+c/4}\log h)+O_h(1))\), and determine the original actual colors once one reference bit is specified. Indeed \(g\) gives all differences of the reference colors, and every indicated exceptional site flips the color. Near changes of majority slope discard the interval. Double counting also allows us to require at most \(h^{1+e}\) marks and \(h^{1+e}\) sites of \(E\), and at most \(h^e\) piece boundaries, on the entire enlarged interval. These requirements cost \(o(nh^{-c})+O_h(1)\) exclusions of left ends.

To check the last claim in detail, the total number of reference wrong bits, free positions of the cover and positions in short or bad pieces is \(O(nG/h)+O_h(1)\). The number of boundaries of long pieces is \(O(nG/h^2)+O_h(1)\). Add to \(E\) the exceptional sites and all free positions. In a different-slope long piece every other site is adjacent to a free position, an endpoint or a wrong bit, since two consecutive agreeing sites there would give the wrong slope. Include these positions in \(E\) too. This gives \(O(nh^{-1+c/4})+O_h(1)\) sites for the count over intervals away from slope changes. The same total bound holds for the marks of the actual colors. Mark and boundary counts for a pure phase are no larger, taking \(E\) just the original exceptional sites. The original product decomposition and the records suffice for these choices. In particular we need not condition any letters on having the indicated colors.

Use the moving moment argument with \(k=\lceil10^5/\epsilon\rceil\), \(m=\lfloor n h^{-1+c}/(2k)\rfloor\). At the start of a step the total number of previously exposed letters is at most \(nh^{-1+c}\). They are now allowed to be on either side of the target. Exclude left ends where more than \(h^{1+e}\) of them lie in the enlarged interval, costing \(O(n h^{c-e})=o(nh^{-c})\). Apply the respective deterministic exclusion with this old list. Each \(k\)-th moment introduces at most \(2k\) additional pins. An actual failure must have a witness off the deterministic list, which is strictly smaller than the permitted number of failures for sufficiently large \(h\). In the second estimate the progressions and the neighborhood are fixed by the records, with only the scattered sites recomputed at the start of each step. The same argument can be applied to the exceptional missing-row subfamily separately.

At a retained target the nonnegative factor expansion before conditioning costs at most \(h^{-\epsilon/2}\) for any prefix. One can use the common union over kept and free roles described above, including all compatible choices at once. For a fixed original word, this upper bound uses a cap on the entire union of prescriptions before taking moments. In the expansion, prescribed rows already accounted for by a pair of supplied pins contribute only their unit ban times \(3/h\). For all other rows use the union sum, even when exposing the new letters leads to duplicate prescriptions. The original indicators of legality and of the chosen records remain inside the iteration. Exactly as in [the moving calculation](owner_progressions.md#from-revealed-points-to-actual-words), the sum of multipliers in one step is at most \(2 h^c L\eta^{-k}h^{-k\epsilon/2}\le h^{-100}\), decreasing \(\eta\) by a fixed factor if needed. Thus \(m\) steps absorb all recording costs and the comparison with \(\lambda_Q^n\). This gives the two assertions.

## A change of color with all three black points kept

Let \(K\) be the set of kept columns in an original legal word. A test with no free black point is dangerous **exactly** when an original triangle has all three black columns in \(K\) and its remaining column \(v\) changes actual color. Indeed the missing row has the original singleton color at \(v\), since the original triangle passes the owner test. If the new color is opposite then that row is white and produces the owner conflict. A column of \(K\) cannot itself have changed color. This criterion is valid even when a triangle has coincident middle abscissas.

In particular, if one wants to keep every original letter of \(K\), the minimal correction to the proposed colors for these zero-prescription tests is to restore the original color at each changed \(v\) with such a triangle. This correction is determined by \(K\) and the original word. It does not recursively create more zero-prescription requirements, as no new point has been kept. The other owner tests must still be checked at the resulting colors. Here is an upper bound on how many corrections a sparse set can cause.

**Proposition.** For a set \(F\) of columns of the enlarged interval, let \(X_I(F)\) count distinct abscissas \(v\in I\) occurring as the missing corner \(W\) of a tilted rectangle for which

* the other three points are present in the original word,
* the point \(z\) neighboring \(W\) along a short horizontal pair has column in \(F\).

Take \(0<\zeta\le1/4\). For any prescribed family \(\mathcal F\) of at most \(\exp(h^{1+\zeta/10})\) sets, each of size at most \(h^{2-\zeta}\), we have
\[
             X_I(F)\le h^{2-\zeta/2}
                     \quad\text{for all } F\in\mathcal F .       \tag{1}
\]
The family may be specified separately for each interval and each covering product, before exposing the independent letters. Under such a product the probability of any failure on the interval is at most
\[
                   \exp(-\Omega_\zeta(h^{1+\zeta/5}\log h)).
\]
For the leading paths, except for an exponentially small fraction, (1) holds on all but \(O(nh^{-c'})+O_h(1)\) intervals \(I\), with any fixed \(0<c'<\zeta/5\), using the witnessing product of the cover.

We also have the following versions for smaller sets with no need to specify a family. Except for an exponentially small fraction of paths, on all but \(O(nh^{-c})+O_h(1)\) intervals, simultaneously
\[
 \begin{array}{ll}
       X_I(F)\le h^{1.73} &\text{for every } |F|\le h^{1.02},\\
       X_I(F)\le h^{1.57} &\text{if also every interval of length }
                              h\text{ contains at most } h^{0.02}
                              \text{ sites of }F .
 \end{array}                                                      \tag{2}
\]

There is no restriction on the other two original points. For example, if one keeps the entire past and the columns \(F\) in the future, only an additional \(h\) future columns have to be considered, since a past short neighbor is within \(h\) of the cut. For a block with original letters kept on both sides use \(2h\) instead. Thus the estimate includes the corrections forced jointly by two old letters and one newly retained letter, whenever the near letter is the latter or lies outside the block.

### Proof

Fix one interval and one set \(F\) under a product law with atoms at most \(3/h\). Use a moment expansion in which each step sums a majorant for the number of successes. Maintain a list \(S\) of all supplied original points, with
\[
  |S|\le h^{1+a},\qquad
   a=\zeta/5\ \text{for (1)},\qquad a=0.04\ \text{for (2)}.
\]
No hypothesis on the heights or the colors in the list is needed.

At each scale \(D=h^{1+\beta}\) as in the first estimate, with spans up to \(2h\) grouped into the first scale, put \(J=C h^2/D\) for the bound on the short horizontal gap. For this scale partition \(I\) into intervals of length \(D\), with a possible shorter last interval. For one such interval let \(B_0\) be the number of pins in it and in its \(3D\) margins. Let \(Z\) be the number of positions of \(F\) in the same range. All relevant corners for that interval are within these margins, and \(\sum B_0=O(|S|)\) by bounded overlap.

Order the far pair \(P,Q\) so that \(Q-P=W-z\). Thus \(z,Q\) form a diagonal. Split witnesses according to which of \(z,P,Q\) have already been supplied as pins. In each interval and case we may always pay \(O(D)\) as a deterministic upper bound for the number of distinct successful columns, exposing no new letters in that case. When the alternative bound below is smaller, use its specified majorant instead. The choice can be made before inspecting any new letter. All counts below allow \(h^{o(1)}\) factors from divisors, bounded roles and scales.

**At least two pins.**

* With all three points supplied there are at most \(B_0^2 h^{o(1)}\) columns, since \(z,Q\) fix the rectangle up to divisor counts. Indeed the integer vector of the other diagonal has the same squared length, so the sum of two squares bound applies. There are also \(O(B_0 J)\) columns since \(W\) is within \(J\) horizontally of \(z\). The cap thus gives cost at most
\[
             \min(D,B_0^2,B_0 J)h^{o(1)}
                \le B_0\min(\sqrt D,J)h^{o(1)}
                \le B_0 h^{2/3+o(1)} .
\]
The last inequality follows by separating \(D\le h^{4/3}\) and \(D>h^{4/3}\).
* With \(P,Q\) supplied there are \(O(B_0\min(B_0,J))\) choices of the ordered pair. Its perpendicular through \(P\) has nonzero vertical step and hence admits \(O(h)\) choices of \(z\) in the strip, each charged \(3/h\). Taking the interval cap gives exactly the same upper bound as with three pins.
* With \(z\) and one far pin supplied, choose the two pins and the signed short gap. These determine both horizontal changes, and the vertical translation is given after factoring their product to find the vertical changes. The remaining point costs \(3/h\). With the cap this gives
\[
            \min(D,B_0^2J/h)h^{o(1)}
               \le B_0\sqrt{DJ/h}\,h^{o(1)}\ll B_0 h^{1/2+o(1)} .
\]

For the sparsest case in (2) we have \(Z=O(h^{\beta+0.02})\). With three supplied points only \(Z B_0\) choices of \(z,Q\) are possible. Thus the cost is at most \(B_0\min(Z,J)h^{o(1)}\le B_0 h^{0.51+o(1)}\). With \(P,Q\) supplied the perpendicular admits at most one \(z\) per column, hence cost \(O(B_0 J Z/h)=O(B_0 h^{0.02})\).

**At most one pin.**

* With no pin choose \(z_x\in F\), the two vertical changes, their factored horizontal product and the height of \(z\). This costs \(O(|F|h^{o(1)})\) over the whole scale after paying \(O(h^{-3})\).
* With just \(z\) pinned its row is given. This costs \(O(|S|h^{o(1)})\) after paying \(O(h^{-2})\).
* With one far pin, choose that pin, \(z_x\in F\) and the signed short gap. Both horizontal changes are then given, and the vertical translation is fixed by the pin after choosing among divisor counts of vertical changes. The cost is \(O(|S||F|J h^{-2+o(1)})\le |F|h^{a+o(1)}\).

On summing, the total cost per step for (1) is at most
\[
                      \big(h^{5/3+\zeta/5}
                               + h^{2-4\zeta/5}\big)h^{o(1)}.
\]
In (2) the respective exponents are \(1.04+2/3+o(1)\) and \(1.04+0.51+o(1)\). Each bound saves a fixed power on the asserted threshold. On the event that the count exceeds its threshold, multiply the event indicator by the sum of successes divided by that threshold, then use the majorants above, keeping the event inside the expectation. The total multiplier per step is at most \(h^{-\Omega_\zeta(1)}\) in (1), with an absolute saving in (2). This is true for every prefix, including when a cap is used without exposing any letters.

After \(\lfloor h^{1+a}/4\rfloor\) steps, exposing at most three new letters each time, the probability is at most \(\exp(-\Omega_\zeta(h^{1+a}\log h))\). This absorbs the union in (1) and the \(\exp(O(h^{1.02}\log h))\) choices of \(F\) in (2). If at least \(nh^{-c'}\) left ends fail, one may select \(\gg n h^{-2-c'}\) with disjoint enlarged intervals, up to a bounded end loss. Under the product law these failures are independent. Since \(c'<a\), the resulting exponential loss absorbs the binomial choice of the intervals and the product-cover comparison costs. Take \(c'=c\) for (2). This proves the proposition.

The number of forced color corrections is subquadratic. The estimate does not imply that the corrected colors satisfy the original hypothesis on the number of marks. In particular it cannot be iterated by treating corrections as further kept sites without an additional argument.
