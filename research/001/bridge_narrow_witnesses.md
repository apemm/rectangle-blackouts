# Small denominators when both endpoints are available

12 December 2026

For a short side and a distant diameter, I prove a global saving complementary to [the large-denominator estimate](bridge_diameter_graph.md). This uses both far endpoints. Counting one endpoint alone would allow the parabola in [the distant-angle example](bridge_distant_angles.md#sharpness-and-scope).

Fix \(\kappa=10^{-9},\ a=\kappa/10000,\ 0<\nu\le a/100,\ 0<e<\nu/2\). Let \(S\) be a set of at most \(h^{1+e}\) points of the row strip in distinct columns of an interval of length \(O(h^2)\). We use the terminology and eligibility condition of [the projection corollary](bridge_diameter_graph.md#how-many-columns-can-receive-many-projected-rows).

**Theorem.** Except for at most \(h^{1-a/3}\) columns depending only on \(S\), every eligible column \(v\) receives at most \(3h^{1-\nu}\) distinct projected rows from mixed comparisons having all the following properties.

* The private side runs from a pinned point \(P\) to the point in column \(v\). The diameter has both endpoints in \(S\).
* The span \(l\) exceeds \(h^{1.90}\) and the side has horizontal length less than \(l/5\).

There is no restriction on denominators. The pin list can be any subset of \(S\) plus a bounded number of extra points, with distinct columns. In particular the exceptional columns are independent of those extra points.

## A narrow interval of witnesses

Here is the needed variant of role B in [the distant-angle proof](bridge_distant_angles.md). Let \(H\) be large. Let the witnesses \((q,c)\) lie in a horizontal interval of length \(O(H)\) with \(1\le c\le H\), at most one per column. Let a list of starts \((p,b)\) have distinct columns, with their rows in the same strip, and fix one gap \(0<|r|\le H^{0.01}\). For each start count witnesses with \(|q-p|\ge H^{1.98}\) for which there is an integer \(s\), \(|s|\le H\), with
\[
                    r(q-p-r)+s(c-b-s)=0.                    \tag{1}
\]
At most \(H^{0.01}\) starts can have at least \(H^{1-10^{-6}}\) witnesses each.

Indeed, otherwise discrete convexity gives \(k=4096\) distinct starts with at least \(H^{0.90}\) common witnesses. If there are \(m\) starts the average degree on the \(O(H)\) witnesses is \(\gg m H^{-10^{-6}}\), tending to infinity, so averaging the falling factorials gives \(\gg_k H^{1-k10^{-6}}\) common witnesses. Translate the witness interval near zero. All relevant start coordinates are \(O(H^2)\) by (1).

Apply the [common-witness determinant calculation](bridge_distant_angles.md#common-witnesses-lie-on-an-algebraic-curve) in role B with these \(k\) starts, using \(t_i=2s_i-c+b_i\). It needs only \(|q|=O(H^2)\), \(|c|,|t_i|=O(H)\) and distinct radicands
\[
                     t_i^2=(c-b_i)^2+4r(q-p_i-r).
\]
The start columns need not lie in a short interval for this step. We obtain \(\gg_k H^{0.71}\) witnesses on a fixed curve of bounded degree. Upon substituting \(q\) from the equation for each \(t_i\), the nonlinear components in \((c,t_i)\) have \(O_k(H^{2/3})\) points. A line \(c=c_*\) has at most \(O(H^{0.505})\) possibilities because \(t_i^2\) varies over an interval of length \(O(|r|H)\), giving \(O(1+\sqrt{|r|H})\) choices of the integer \(t_i\). Thus a common list of affine functions \(t_i=A_i c+B_i\) holds on \(\gg_k H^{0.71}\) witnesses. Their heights \(c\) are distinct. They give a common quadratic or linear graph \(q=F(c)=\alpha c^2+u c+w\).

For \(\alpha\ne0\) this contradicts the [quadratic congruence bound](bridge_distant_angles.md#how-many-tuples-can-follow-these-curves). Interpolating through three points gives denominator \(m_0\le H^{O(1)}\). The preimage of the witness interval has at most two pieces of length \(O(\sqrt{m_0 H})\) and integrality restricts the arguments to \(H^{o(1)}\) classes of moduli at least \(\sqrt{m_0}\). Only \(H^{1/2+o(1)}\) heights result. In the linear case the witness count forces \(|u|\ll H^{0.29}\), by the range of \(q\) and the distinct integer heights. Comparing coefficients as in equation (5) of the distant-angle proof gives
\[
                  p_i=w-r+u b_i-r u^2.
\]
Thus \(|q-p_i|\le H|u|+|r|(1+u^2)=o(H^{1.98})\), a contradiction. This proves the variant.

## Splitting the old columns

By the projection corollary we may omit both the large-denominator comparisons and the scales \(D=h^{2-d}\) with \(d\ge4\nu\). The Gaussian divisor bound used there for those scales needs no denominator hypothesis. Thus \(0<|r|=|v-P_x|\ll h^{4\nu}\) and the distance from \(P\) to either endpoint of the diameter is \(\gg h^{2-4\nu}\).

Partition the abscissas into intervals of length \(h\) and call an interval sparse if it contains fewer than \(h^{1-10^{-8}}\) old points. Since the diameter has horizontal length at most \(2h\), the total number of ordered old pairs with at least one endpoint in a sparse interval is \(O(h^{2-10^{-8}+e})\). Indeed for each fixed other endpoint there are at most six possible sparse intervals. For each gap use the midpoint lines and richness \(B=h^{1-3\nu}\) as in the projection corollary. This gives at most
\[
       O\left(h^{4\nu}\left(
           h^{2-10^{-8}+e}/B+h^{4-2\cdot10^{-8}+2e}/B^3
       \right)\right) \le h^{1-10^{-9}}
\]
exceptional columns. Elsewhere these pairs contribute \(O(h^{1-2\nu})\) rows since the near pin fixes the gap.

There are at most \(h^{10^{-8}+e}\) nonsparse intervals. Suppose at least \(h^{1-\nu}\) distinct rows at one remaining column arise with both old endpoints in such intervals and one primitive denominator at most \(h^\kappa\). Pigeonhole the near pin among \(O(h^\nu)\) choices, the orthogonal map and orientation among \(O(h^{2\kappa})\) choices, and the interval of its first endpoint among the nonsparse intervals. For the chosen data there are at least \(h^{1-10^{-7}}\) rows. We use the orientation convention in [the change of variables](bridge_mixed_rotations.md#rescaling-to-a-right-angle), swapping endpoints before selecting the interval if necessary. A first endpoint gives at most two rows.

Fix the resulting gap, map and interval, and choose just one such start per contributing target column. The starting columns are distinct at this gap. Apply that change of variables with \(H=\lceil20h^{1+\kappa}\rceil\), including its common vertical translation. The new gap is nonzero and \(O(h^{4\nu+\kappa})\), and the distances are \(\gg h^{2-4\nu}\). The witnesses are the scaled first endpoints in the chosen interval, of horizontal extent \(O(H)\), independent of the starts. The preceding variant applies, since
\[
      h^{1-10^{-7}}/2\ge H^{1-10^{-6}},\qquad
                     h^{2-4\nu}/O(1)\ge H^{1.98}.
\]
At most \(H^{0.01}\) target columns occur for the fixed data. The total over all intervals, gaps and maps is \(O(h^{10^{-8}+e+4\nu+2\kappa} H^{0.01})<h^{0.02}\).

Combining the exclusions with the \(h^{1-a/2}\) columns of the projection corollary proves the theorem. The power saving is uniform in all near choices. This argument concerns a large load from three already exposed points. The other parts of the conditional cost are treated in [the joint two-sided estimate](bridge_two_sided_mixed.md).
