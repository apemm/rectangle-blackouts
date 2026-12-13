# Charging a wrong reference color against a common system of constraints

12 December 2026

I give a local comparison for the pressure approach to [the sparse disagreement estimate](sparse_reference_charge.md). The point is to allow an arbitrary *common* family of exclusions, for example those that remain after freezing parts of the original word. It suffices to control its loads and one additional average. I also give the old-list estimate for this average. This does not prove that a single freezing rule gives all the necessary bounds.

## The comparison

Use the actual cut \(\pi\), reference coloring \(c_0\) and time phase \(T\) of the sparse disagreement estimate. Suppose that at most \(h^{o(1)}\) rows are exceptional. Fix
\[
             0<\tau<10^{-3},\qquad 0<\eta<\tau/20 .
\]
Letters on a set of columns are independent, uniform on the ordinary rows of the prescribed actual colors. Each allowed atom lies in \([1/h,3/h]\). Some columns may have been deleted from this experiment. Let \(\mathcal E\) be any common list of exclusions on these variables, each prescribing between one and six exact letters, whose probability sum at each site is at most \(h^{-\tau}\). Impossible prescriptions are omitted. A single-letter ban introduced by capping also counts as one event. Suppose the reduced list used for this comparison is necessary for the old words being upper bounded. Capping a row into a ban merely for constructing new words need not preserve this hypothesis.

Take a set of centers \(X\) with fixed original letters \((x,a_x)\), outside the variables, such that \(c_0(a_x)\ne T(x)\). All columns at distance \(\le 10h^{1+2\eta}\) of each center lie on its phase. All but \(O(h^{\eta/4})\) of them are variables with actual color given by the phase. Require that there are \(O(h^{\eta/4})\) centers in this neighborhood as well.

At each center form the following pairs of prescribed endpoints \(B,C\). Use the directions, signs and congruences of the sparse disagreement proof, but take
\[
 \begin{split}
    h^{1-5\eta/4}&\le p\le h^{1-\eta},\\
    h^{1-2\eta}&\le q\le h^{1-7\eta/4}.
 \end{split}
\]
The coprime \(p,q\) have \(p\) even and \(q\) odd. With \(\delta\) pointing toward the longer vertical half, write
\[
   U=(pg,\delta qg),\qquad V=(-qj,\delta pj),\qquad
   g,j\equiv 2\pmod4,\qquad h/16\le qg,pj\le h/8.
\]
Put \(B=(x,a_x)+U,\ C=(x,a_x)+V,\ W=(x,a_x)+U+V\). Use only choices with \(B,C,W\) in three variable columns of the indicated colors and all three rows ordinary. Here at \(W\) the column must have the phase color, so the point \(W\) itself has the opposite color. This follows since \(c_0(y)+T(i)\) at a point \((i,y)\) changes by one under each leg. A simultaneous match of the two endpoint letters forces an owner conflict at \(W\) in the original word.

For a candidate \(B,C\), let \(H(B,C)\) be the sum of conditional probabilities of the exclusions in \(\mathcal E\) requiring **both** exact letters, after prescribing them and before any avoidances. Assume that, at each center,
\[
                   \operatorname{mean}_{B,C}\min(1,H(B,C))=o(1).       \tag{1}
\]
The mean uses the candidates just described, without imposing any exclusions from \(\mathcal E\). Then, conditional on avoiding \(\mathcal E\), the probability of avoiding all the indicated pairs from \(X\) is at most
\[
                        \exp(-c_\eta |X|\log^2 h).                    \tag{2}
\]
In particular this is a log loss in the count of old fillings relative to the common experiment. It applies to the reference disagreement alone. A wrong actual color on a reference-correct exceptional row would require a different charge.

### Proof

The three abscissas are distinct and within \(O(h^{1+\eta})\) of the center. Both multiplier ranges have length \(\gg h^\eta\). At a fixed direction the excluded columns and exceptional rows cost a vanishing fraction of choices, by fixing one multiplier and solving for the other, or discarding single multipliers for \(B,C\). The reciprocal sum of \(1/(pq)\) over directions is \(\gg_\eta\log^2h\) by the same dyadic coprime count as in the sparse disagreement proof. Thus there are \(\gg_\eta h^2\log^2 h\) candidates per center, all distinct there since the endpoints determine their primitive directions.

Remove all pairs also arising at another center. If \(d\ne0\) is the displacement from this center to that other point, then
\[
                           d\cdot(U+V)=|d|^2.
\]
At each direction this removes at most a fraction \(O(h^{-\eta})\) per other center, because the two perpendicular directions span the plane. Any other center sharing these points is within the stated neighborhood. This leaves a \(1-o(1)\) fraction of the pairs.

A specified point at a given center can appear in at most \(O(h^{2\eta})\) candidate pairs. The displacement from the center determines the role, the direction and its own multiplier. Consequently the marginal probability of an exact endpoint under a uniform candidate choice is at most \(O(h^{-2+2\eta})\). Summing the original list probabilities over all columns in the center's neighborhood gives \(O(h^{1+2\eta-\tau})\). Each exclusion matching just one endpoint increases its probability by at most \(h\) when the pair is prescribed. Averaging over candidate pairs, the expected sum of such probabilities is at most
\[
                       O(h^{4\eta-\tau})=o(1).
\]
Together with (1), this permits deletion of a further \(o(1)\) fraction so that the total remaining mass of compatible incident exclusions after prescribing any retained pair is at most \(1/10\).

List the new pair events after the original exclusions. At each site their total probability sum is \(O(h^{\eta/4}h h^{2\eta}h^{-2})=o(1)\). Here all contributing centers lie near one such center. The conditional local lemma with twice the event probabilities applies as in the sparse disagreement proof. For each prescribed pair the additional conditional cost of earlier pairs sharing just one endpoint is \(O(h^{\eta/4+2\eta-1})=o(1)\), and there is no duplicate. First condition on earlier avoidances disjoint from the pair of variables, which does not affect their joint law. This disjoint conditioning increases the remaining incident probabilities after pinning by at most two. Thus the conditional probability of this pair given all earlier avoidances is at least \(1/(2h^2)\), using the union bound for the compatible incident exclusions. Multiplication proves (2).

## An old-list estimate for the two-endpoint term

The next estimate concerns one factor of a moving moment for (1). Use the ordinary geometric, vertical and owner exclusions, with only singleton columns and the full owner graph. Fix \(3\eta<c<0.1\), \(0<\epsilon<\eta/10\). Require no retained letter within \(10h^{1+c}\) of the center. All black prescriptions there are free letters, or the test has been omitted. In particular the fixed center is not used by any test under consideration. Outside the guard, retained prescriptions may be used. Suppose at this prefix the supplied retained points number
\[
                  O(h^\epsilon D/h)
\]
within distance \(100D\) of the center on each dyadic scale \(D\ge h\) through a constant times \(h^2\). The hidden original points used in a factor require independent atoms at most \(3/h\), exactly as in [the two-sided calculation](bridge_two_sided.md). With \(B,C\) fixed, the sum over exclusions prescribing both, charging every other unsupplied letter \(3/h\), is
\[
                        O(h^{-\eta/4}) .                            \tag{3}
\]
This bound is uniform over the candidate endpoints above. Single-letter caps do not contribute to this sum. When the actual tests have been merged or some have been removed, their nonnegative weight is bounded by the unmerged sum.

### Four-point tests and triangles

Write \(\Delta=|B_x-C_x|\). The construction gives
\[
                   h^{1+\eta/3}\le\Delta\ll h^{1+\eta}.
\]
No vertical rival can use these two points. A tilted rectangle through both is local, inside the guard. Indeed its shorter horizontal leg is at most \(h\), so the other horizontal leg is at most \(\Delta+h\). The number of rectangles is \(h^{o(1)}\) for a diagonal, by the norm bound. For adjacent endpoints the primitive perpendicular has vertical step at least \(\Delta/h\), as the nonzero vertical difference is at most \(h\). A horizontal side cannot occur in a tilted rectangle. Thus at most \(O(h^{1-\eta/3})\) rectangles occur, and even a triangle still requires one further free letter.

A mixed comparison through both points is local as well. With side \(U'\), diameter \(V'\) and twice the midpoint displacement \(H'\), one has \(|U'_x H'_x|\le 2h^2\) and \(||V'_x|-|U'_x||\le h\). If \(|U'_x|\le 2h\), the two points must be on different chords, so \(|H'_x|\le 2\Delta+O(h)\). Otherwise \(|H'_x|\le h\), and the endpoints of the two chords form two groups of horizontal width \(O(h)\) with separation \(|U'_x|+O(h)\), forcing \(|U'_x|=\Delta+O(h)\). This proves locality. Apply the [two-prescribed-point count](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation) to get \(h^{-1+o(1)}\) total weight. This argument uses the side and diameter formulation of mixed tests including mixed comparisons with an axis rectangle. An axis rectangle functioning as the translating rectangle has horizontal side in this setting.

### Six private points

Write \(W'\) for the shared point of the two tilted rectangles. If both endpoints belong to the same rectangle, it is local as above, with at most \(O(h^{1-\eta/3})\) possibilities. Its remaining private point is free. For a fixed such \(W'\), the other rectangle contributes at most \(h^{\epsilon+o(1)}\). To see this, without pins there are \(h^{2+o(1)}\) possible rectangles and three charges. In a rectangle using any supplied point the partner of \(W'\) on the short horizontal leg is free. At span of order \(D\) put \(J=O(h^2/D)\) and \(M=O(h^\epsilon D/h)\). The supplied point must be among the two far endpoints. Choosing it and the short horizontal gap takes \(O(MJ)\) choices and determines both horizontal changes up to roles. The vertical changes follow by factoring their product, with translation fixed by \(W'\). Even with both far points supplied there is at least one charge. This proves the claimed bound, hence a cost \(O(h^{-\eta/3+\epsilon+o(1)})\) for this case.

Suppose the endpoints are on different rectangles. For \(P=B,C\) let \(N_P(W')\) be the sum for a rectangle with \(P\) prescribed and the other two private letters charged unless supplied. We have
\[
  \sum_{W'} N_P(W')\le h^{1+\epsilon+o(1)},\qquad
  \sum_{W':\,|W'_x-P_x|>h} N_P(W')\le h^{\epsilon+o(1)} .
\]
Without a supplied point use \(h^{2+o(1)}\) shapes and two charges. With a supplied point the short partner of \(P\) is in the guard. Choosing one far supplied point and the short horizontal gap gives \(O(MJ)\) choices up to divisor factors, as before. When \(W'\) is the short partner of \(P\), both far points can be supplied and we use no charge. When \(|W'_x-P_x|>h\), the short partner is a private point in the guard, so at least one charge remains. This gives both bounds.

For \(|W'_x-P_x|\ge\Delta/2\), a diagonal admits \(h^{o(1)}\) possibilities, and an adjacent pair at most \(O(h^{1-\eta/3})\) by the primitive-step bound. At least one private point is free, since the short partner of \(P\) differs from \(W'\) and is in the guard. Thus \(N_P(W')\le h^{-\eta/3+o(1)}\). If \(W'\) lies within horizontal distance \(h\) of the other endpoint, the whole rectangle through \(P,W'\) lies in the guard by the bound \(O(\Delta+h)\) on its span. Both private points other than \(P\) are then free and the estimate improves to \(h^{-1-\eta/3+o(1)}\).

For every \(W'\) at least one endpoint \(P\) has \(|W'_x-P_x|\ge\Delta/2\). Use the stronger supremum when \(W'\) lies within horizontal distance \(h\) of the other endpoint, multiplying by the first sum estimate for that other endpoint. Otherwise use the weaker supremum and the second sum estimate. This bounds the sum of the products by \(O(h^{-\eta/3+\epsilon+o(1)})\), proving (3). Products need only be taken for permitted tests whose private positions are distinct singleton columns. The product of the two full sums is an upper bound because the weights are nonnegative.

This is a factor estimate, not a uniform average after revealing all retained letters. To use it in an entropy comparison one still needs a common successful retained set, the small loads of the common constraints, and a lower estimate for the count after restoring the tests that were omitted. In particular the calculation alone does not show how to keep the exterior of a long interval without propagating the projection obstructions.


## The same comparison for capped loads

The small-load hypothesis of (2) can be weakened. For a family \(\mathcal L\) of events prescribing between one and six exact letters apiece, write
\[
 Z_i(\mathcal L)=
 \sum_{y}\Pr(Y_i=y)
 \min\left(1,\sum_{E\in\mathcal L\,:\, E\ \mathrm{requires}\ (i,y)}
                           \Pr(E\mid Y_i=y)\right).
\]
Here the sum is over the positive atoms of the independent variable at \(i\). It suffices that \(Z_i(\mathcal E)\le h^{-\tau}\) for every site. The family itself can be kept intact. In particular a row contributing a saturated summand need not be declared forbidden for the old fillings.

First suppose the maximum of these capped loads for a family is \(z\) with \((1-2z)^{-6}<2\) and \(z<1/2\). For every sublist \(\mathcal J\), avoiding all events in it has positive probability, and conditional on this avoidance every event on at most six sites has probability at most twice its independent probability. Prove these statements by induction on the size of the sublist, starting with the empty list. Take any site \(i\) touched by a nonempty sublist and condition on avoiding the strictly shorter sublist disjoint from \(i\). The variable \(Y_i\) remains independent. For a given value \(y\), each event requiring \((i,y)\) now has conditional probability at most twice its remaining product weight by induction on the family disjoint from \(i\). The chance that any of these events occurs is also at most one. Averaging over \(y\) bounds the chance of any incident event by \(2z\), proving positivity. For an event on at most six sites, delete all incident tests one site at a time. The resulting avoidance is independent of the indicated event, and the ratio of its probability to that of the original avoidance is at most \((1-2z)^{-6}\) by the one-site bound just proved. This closes the induction.

To apply this observation to (2), for a candidate pair use the inner minimum in \(Z_i(\mathcal E)\) at each of its two exact endpoints. The mean of their sum is \(O(h^{4\eta-\tau})\), by the endpoint marginal estimate and the lower bound \(1/h\) on each allowed atom. Drop pairs for which either minimum exceeds \(1/40\), and those with \(H(B,C)>1/40\). Only a vanishing fraction are lost. Neither endpoint minimum of a surviving pair is saturated. Thus all earlier exclusions requiring just one of these exact endpoints have the original small total remaining cost when the pair is prescribed. Use (1) for exclusions requiring both. Adding the earlier new pairs increases the capped loads by at most their uncapped local sums, which tend to zero. The preceding induction therefore gives the factor two for disjoint conditioning used in (2), proving the claim with the original uncapped lists of constraints.
