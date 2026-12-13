# A common entropy charge with occupied columns near the center

13 December 2026

The [two-endpoint comparison](common_reference_charge.md) charges a fixed wrong reference letter against the count with a common set of constraints. Here I allow retained letters close to the charged sites. The estimate for the two-endpoint term needs an occupancy bound only on the supplied points of the current moment. The entropy comparison itself needs bounds on the actual common constraints after fixing the retained letters. I state these steps separately.

Write \(Q(y)=\binom y2\bmod 2\). The actual row cut \(\pi\) agrees off \(h^{o(1)}\) exceptional rows with \(c_0(y)=Q(y)+wy+z\). An ordinary row is one where they agree. Use the full owner graph and singleton columns. Fix
\[
                          0<\eta<10^{-5}.
\]
All estimates are for sufficiently large \(h\) with \(\eta\) fixed.

## The conditional comparison

Consider a product of independent uniform letters on ordinary rows of specified actual colors. The probabilities of allowed letters are between \(1/h\) and \(3/h\). A list \(\mathcal E\) consists of exclusions requiring between one and six exact letters apiece. Use the [capped loads](common_reference_charge.md#the-same-comparison-for-capped-loads)
\[
 Z_i=\sum_y\Pr(Y_i=y)
   \min\left\{1,\sum_{E\in\mathcal E\ {\rm requiring}\ (i,y)}
                                   \Pr(E\mid Y_i=y)\right\}.
\]
No substitution of a ban on \(y\) for the original tests is needed. Denote avoidance of the list by \(G\).

Let \(X\) be a set of centers whose original letters \((x,a_x)\) are fixed outside the product. On
\[
                    I_x=[x-10h^{1+3\eta},x+10h^{1+3\eta}]
\]
use a reference phase \(T(i)=Q(i)+\alpha i+\beta\). Assume \(c_0(a_x)\ne T(x)\). The following are the other local hypotheses.

* All but \(O(h^{8\eta})\) positions of \(I_x\) are product variables of color \(T(i)\), and the whole interval is present. In particular there are \(O(h^{8\eta})\) centers there.
* \(\max_i Z_i\le 1/100\), and for each center \(\sum_{i\in I_x}Z_i\le h^{1-25\eta}\).
* The average in (1) below is \(o(1)\), uniformly over the centers.

At \((x,a_x)\) take \(\delta=1\) when \(a_x\le h/2\), and \(\delta=-1\) otherwise. Use coprime positive integers \(p,q\) with \(p\) even and \(q\) odd, in the ranges
\[
       h^{1-15\eta}\le p\le h^{1-14\eta},\qquad
       h^{1-17\eta}\le q\le h^{1-16\eta}.
\]
Use positive \(g,j\equiv 2\bmod4\) with \(h/16\le qg,pj\le h/8\), and form
\[
 U=(pg,\delta qg),\quad V=(-qj,\delta pj),\quad
 B=(x,a_x)+U,\quad C=(x,a_x)+V,\quad W=(x,a_x)+U+V.
\]
Require ordinary heights at \(B,C,W\) and product columns of the indicated phase at all three. These are the candidate pairs \(B,C\) for this center. Each leg flips the bit \(c_0(y)+T(i)\), as one coordinate is 2 modulo 4 and the other is 0 modulo 4. Thus \(B,C\) are allowed letters, and the missing point \(W\) would have color opposite to its column. A legal filling with the old center cannot match the pair.

For each candidate let \(H(B,C)\) be the sum of the conditional probabilities of tests in \(\mathcal E\) requiring both endpoint letters, conditional only on these letters. The required average is
\[
              \operatorname{mean}_{B,C}\min\{1,H(B,C)\}=o(1).
                                                                  \tag{1}
\]
Then
\[
      \Pr(\text{all candidate pairs avoided}\mid G)
                  \le \exp(-c_\eta |X|\log^2 h).                 \tag{2}
\]
The statement compares counts with fixed data. In an application to an upper bound on old words one must use common tests that are necessary for those words.

### Proof of the comparison

The three columns are distinct and at distance \(O(h^{1+3\eta})\) from \(x\), in fact at most \(h^{1+3\eta}\) for large \(h\). Both multiplier ranges have \(\gg h^{14\eta}\) entries. At a fixed direction the exceptional heights and excluded columns cost a vanishing fraction of the candidates, since each restriction either removes a multiplier or removes one multiplier at a time for a fixed value of the other. The [coprime reciprocal sum](sparse_reference_charge.md#a-family-of-restrictions-from-one-center) on the displayed ranges is \(\gg_\eta\log^2 h\). Thus each center has \(\gg_\eta h^2\log^2 h\) distinct candidates. A specified endpoint determines its role, primitive direction and one multiplier, leaving \(O(h^{17\eta})\) choices. Its probability under uniform candidate choice is \(O(h^{-2+17\eta})\).

As in the earlier comparison, discard pairs shared by two centers. With displacement \(d\ne0\) between centers, such a pair satisfies \(d\cdot(U+V)=|d|^2\). For fixed direction this nontrivial linear equation costs a fraction \(O(h^{-14\eta})\) per other center. Only \(O(h^{8\eta})\) other centers are close enough. The discard is negligible.

The expected sum of the two inner minima defining \(Z_i\) at the exact endpoints is
\[
           O\left(h^{-1+17\eta}\sum_{i\in I_x} Z_i\right)
                                            =O(h^{-8\eta}),
\]
using the lower bound on the allowed atoms. Discard pairs at which either minimum or \(\min(1,H(B,C))\) exceeds \(1/40\). By (1) this again costs a vanishing fraction. At a surviving pair the raw conditional sums for compatible tests requiring just one of the two letters are bounded by the two unsaturated minima. For those requiring both, use \(H(B,C)\).

List the surviving pairs as new events after the original exclusions. The new probability sum at a site is \(O(h^{8\eta}h h^{17\eta}h^{-2})=o(1)\), counting all centers that could use the site and all possible heights there. After pinning the next pair the sum for earlier pairs meeting exactly one prescribed endpoint is \(O(h^{8\eta+17\eta-1})=o(1)\), with no exact duplicates. By the capped-load induction of the earlier comparison, avoiding any sublist increases probabilities on at most six sites by at most two. Indeed the maximum capped load is at most \(1/100+o(1)\). Condition first on earlier avoidances disjoint from the two sites, which leaves their pair probability unchanged. After prescribing the pair, the disjoint conditioning increases the remaining incident bounds by at most two. Thus with probability at least \(1/2\) all earlier incident avoidances also hold. The conditional probability of the pair given all earlier avoidances is at least \(1/(2h^2)\). Multiplication proves (2).

## An occupancy estimate for one factor of (1)

Here \(\mathcal E\) comprises any subset of the usual geometric, vertical and owner exclusions on the product variables and retained letters. The singleton colors are prescribed, so an owner triangle requires the three black letters and a known mismatch at the fourth column. The charged center itself is **omitted** from black prescriptions in the common tests. Other deleted positions are treated the same way. Only tests with distinct private singleton columns need be counted.

In an expansion at one center let the currently supplied retained points be a legal partial list of singletons, at most one per column and separate from the product variables. For dyadic \(D\) from \(h\) up to a sufficiently large constant times \(h^2\), assume
\[
      \#\{\text{supplied points within }100D\text{ of }x\}
                                  \le C h^\eta D/h .            \tag{3}
\]
Legal consistency is used only to allow at most one complete supplied triple of a tilted rectangle at a given shared point. Equivalently one may merge those complete witnesses for a fixed remaining prescription. Use \(3/h\) as an upper weight per unsupplied letter other than the two prescribed endpoints. This includes original retained letters yet to be exposed, using their independent atom bounds. Incompatible choices have weight zero.

**Factor bound.** For (1), the conditional cost of one factor at such a prefix is \(O(h^{-4\eta})\). More precisely, outside an \(O(h^{-4\eta})\) fraction of candidate pairs determined using the supplied list, the sum of the upper weights for compatible tests requiring both is \(O(h^{-4\eta})\). On the discarded fraction use the cap one. If there are no further retained letters to expose, this proves (1) itself under (3). Otherwise it bounds one expansion with the indicator of the old event left in the expectation, as in [the two-sided argument](bridge_two_sided.md). It does not replace the moving moment or the selection of a successful retained set.

### Preliminary estimates and discards

Write \(\Delta=|B_x-C_x|\). We have \(h^{1+\eta}/16\le\Delta\ll h^{1+3\eta}\). Moreover
\[
       \gcd(pg+qj,qg-pj)\mid g^2+j^2 .
\]
Indeed, taking the linear combinations with coefficients \((g,-j)\) and \((j,g)\) gives \(p(g^2+j^2)\) and \(q(g^2+j^2)\). For a tilted rectangle through both points the shorter horizontal gap is at most \(h\) by the bound \(h^2\) on the product of the horizontal leg lengths. Thus every such rectangle is in \(I_x\), since the other leg has horizontal length at most \(\Delta+h\). If \(B,C\) are adjacent the primitive perpendicular has vertical step at least \(\Delta/(g^2+j^2)\), leaving \(O(1+h(g^2+j^2)/\Delta)=O(h^{34\eta})\) choices. If diagonal they give \(h^{o(1)}\) choices by the sum of two squares bound.

The number of supplied points in \(I_x\) is \(O(h^{8\eta})\) by (3). Discard candidate pairs sharing a tilted rectangle with one such point \(Z\). Set \(d=Z-(x,a_x)\ne0\). If \(Z\) is the turn the condition is \(d\cdot(U+V)=|d|^2\). If the turn is \(B\), the condition is \((d-U)\cdot(V-U)=0\), quadratic in \(g\) with nonzero quadratic coefficient at fixed \(p,q,j\). With turn \(C\) it is quadratic in \(j\) at fixed \(p,q,g\). This covers any three corners. Each costs \(O(h^{-14\eta})\) of the multiplier pairs per direction and point. The total fraction discarded is \(O(h^{-6\eta})\).

In a mixed comparison with nonvertical private side \(U'\), private diameter \(V'\) and twice the vector between their midpoints \(H'\), we have
\[
     U'\cdot H'=0,\qquad |U'|=|V'|,\qquad
     |U'_x H'_x|\le 2h^2,\qquad
                       \big||U'_x|-|V'_x|\big|\le h .
\]
If \(|U'_x|\le 2h\), the two endpoints \(B,C\) must be on different chords and \(|H'_x|\le2\Delta+O(h)\). Otherwise \(|H'_x|\le h\) and the four private points form two horizontal groups of width \(O(h)\) separated by \(|U'_x|+O(h)\). Then \(|U'_x|=\Delta+O(h)\). In either case every private point is in \(I_x\). Discard pairs in any mixed comparison with the remaining two letters supplied. There are \(O(h^{16\eta})\) choices of supplied pairs and \(h^{1+o(1)}\) possible mixed shapes per pair by the [two-prescribed-point count](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation). This is negligible compared with the candidate count.

Use also the larger neighborhood of radius \(T_*=h^{1+100\eta}\) about \(x\), containing \(O(h^{200\eta})\) supplied points. Discard any candidate with an endpoint \(P=B\) or \(C\) belonging to a tilted rectangle together with two supplied points. I bound the number of possible \(P\)'s. For two supplied points in the larger neighborhood the count is \(O(h^{1+400\eta+o(1)})\) by the elementary two-point count, with at most \(O(h)\) choices of perpendicular length for an adjacent pair.

Otherwise one supplied point is outside the larger neighborhood. Use dyadic horizontal span \(D\gg T_*\). Put \(J_D=C_1h^2/D,\ M_D=O(h^\eta D/h)\) for the short horizontal gap bound and the supplied count in range. The rectangle has a pair of points at each end and \(P\) belongs to the end near \(x\).

* If the short partner of \(P\) is supplied it lies in \(I_x\). Choosing it, one far point and the signed short gap costs \(O(h^{8\eta} M_D J_D)\) choices. These data determine both horizontal changes up to roles, and the two vertical changes up to divisor counts by factoring their product. The translation is fixed by the supplied point.
* Otherwise both supplied points are at the far end. They give \(O(M_D J_D)\) choices. Perpendicular translation has horizontal step at least a constant times \(D/h\), since its horizontal extent is of order \(D\) and its vertical change is at most \(h\). Thus at most \(O(1+h^{1+3\eta}h/D)=O(h^{1-97\eta})\) possibilities for \(P\) per far pair lie in the required horizontal range. Each abscissa fixes the height up to roles.

Here \(M_D J_D=O(h^{1+\eta})\). Counting \(O(h^{17\eta})\) candidate pairs through each discarded \(P\) gives a discarded fraction
\[
          O\left(h^{-1+417\eta+o(1)}+h^{-79\eta+o(1)}\right)
                                             =o(h^{-4\eta}) .
\]
All estimates include the dyadic sums in the \(h^{o(1)}\) factors.

### Costs on the remaining pairs

No vertical rival uses \(B,C\), since their horizontal separation exceeds \(h\). An owner triangle or hidden rectangle through both has no further supplied letter by the first discard. This costs at most \(O(h^{-1+34\eta+o(1)})\) after one charge. A mixed comparison with no other supplied point costs \(h^{-1+o(1)}\) by the two-point estimate. With one other supplied point, that point has \(O(h^{8\eta})\) choices and the fourth point has \(O(1)\) choices by the line-circle calculation of the same estimate. There is still one charge.

For a six-private-point test denote the shared point by \(W'\). Suppose \(B,C\) belong to the same rectangle. Its third private letter is unsupplied, and \(W'\) is in \(I_x\). The other rectangle through \(W'\) has total weight at most \(h^{200\eta+o(1)}\), as follows.

* Without supplied points use \(h^{2+o(1)}\) shapes and three charges. With one supplied point use \(O(h^{1+\eta})\) choices of that point, \(O(h^{1+o(1)})\) choices of the rectangle through it and \(W'\), and two charges.
* With two supplied points in the larger neighborhood, use \(O(h^{400\eta})\) pairs and one charge. Three specified corners give boundedly many rectangles. For a supplied short partner and one distant point one can use \(O(h^{8\eta})\) choices for the short partner of \(W'\) and \(O(h^{1+\eta})\) choices for the far point. When both supplied points are at the far end use \(O(M_D J_D)\). These cases also have one charge. In this split, when a point is outside the larger neighborhood, the short partner is either supplied and lies within \(h\) of \(W'\), or both supplied points are at the far end.
* Three supplied private points cost at most one by legality or merging.

The \(O(h^{34\eta+o(1)})\) choices for the first rectangle and its remaining charge therefore suffice.

When \(B,C\) belong to different rectangles, put \(N_P(W')\) equal to the sum for a rectangle through \(P,W'\), charging the two other private letters unless supplied. For either \(P=B,C\) at most one of these two letters is supplied by the last discard. We have
\[
 \begin{split}
       \sum_{W'}N_P(W') &\le h^{200\eta+o(1)},\\
       \sum_{|W'_x-x|\ge T_*/2}N_P(W')&\le h^{8\eta+o(1)}.
 \end{split}
\]
With neither supplied use \(h^{2+o(1)}\) shapes and two charges. For one supplied in the larger neighborhood use \(O(h^{200\eta})\) possibilities and \(O(h^{1+o(1)})\) rectangles through that point and \(P\), then one charge. For a supplied point outside it use \(O(M_D J_D)\) shapes up to divisor factors by choosing the supplied point and short horizontal gap, then one charge. For the second sum the span is \(\gg T_*\). A supplied point is either the short partner of \(P\), with \(O(h^{8\eta})\) choices, or at the far end, with the same \(O(M_D J_D)\) shape bound.

If \(|W'_x-x|< T_*/2\), choose \(P\) with \(|W'_x-P_x|\ge\Delta/2\). All rectangles through \(P,W'\) then lie in the larger neighborhood. With no supplied point there are at most \(h^{1+o(1)}\) choices and two charges. With one supplied point, choosing it determines the rectangle up to boundedly many roles. Hence
\[
                    N_P(W')\le h^{-1+200\eta+o(1)} .
\]
Multiply by the first sum bound for the other endpoint, allowing both choices of \(P\). For \(|W'_x-x|\ge T_*/2\), there are at most \(O(h^2/T_*+h^{o(1)})\) rectangles through \(P,W'\) by the primitive perpendicular or diagonal count. At least one charge gives \(N_P(W')\le h^{-100\eta+o(1)}\). Multiply by the second sum bound. Products of the full nonnegative sums upper bound the required products, since in an allowed test all private columns are distinct. This proves the factor estimate.

## What cancels in a comparison of counts

Here is a sufficient criterion making precise the role of the phase transitions. Fix the common data, including a retained set \(K\) and **its actual letters**, the common product alphabets, and a further set \(A\) of deleted positions including \(X\). On the old side prescribe the old letters of \(A\). On the new side use independent ordinary alphabets on \(A\) with specified colors. No other colors change. Assume the comparison hypotheses above including (1), for the common tests on the original product variables. These common tests can include all constraints across phase boundaries that remain unchanged.

Suppose every new test not already common either prescribes at least one letter in \(A\) or is an owner test with its missing column in \(A\). Require all completely fixed tests to pass. On the enlarged product assume the full list of tests with a free prescription has maximum capped load at most \(1/100\). For each \(x\in A\) assume, in addition, that the sum of product probabilities of the extra tests with missing column \(x\) and **no** prescribed letter in \(A\) is at most \(1/8\). This last bound uses actual probabilities after substituting the retained letters. An owner demand forcing the wrong color from three fixed letters would violate the completely fixed test.

The new word count is at least the common product size times
\[
                        \Pr(G)\exp(-O(|A|)).
\]
Indeed first remove tests prescribing a letter in \(A\), one column at a time. Reinstating each such group costs a factor at least \(1-2/100\) by the one-site induction for capped loads. For the remaining extra tests remove the groups by missing column, then restore them. At each restoration the conditional probability sum is at most \(2/8\), by the conditional bound on at most six sites. The extra alphabet sizes at \(A\) can be dropped for this lower bound. The old count is at most the same common product size times \(\Pr(G)\) times (2). In particular **no estimate of \(\Pr(G)\)** is needed.

For example, take cyclic legal singleton words at a fixed sufficiently large height, with the same owner graph on both sides and the complete cyclic tests. Let \(J=(\log\log h)^2,\ L_2=\log\log h\). Suppose a family of such length-\(n\) words has descriptions as above, with
\[
           |A|\ll nJ/h+O_h(1),\qquad
           |X|\ge c_0' n/(hL_2)-O_h(1) \quad(c_0'>0).
\]
Suppose there are at most \(\exp(O(nJ\log h/h)+O_h(1))\) descriptions **apart from the actual retained letters**. This budget allows locations and old letters of \(A\), a bounded number of choices per such site, and locations of a union of \(O(n/h)\) intervals, by the binomial bound. Descriptions must include all other information needed to specify the two experiments. For a fixed description, summing over retained letters costs no multiplicity on the new side, since the outputs have these very letters in \(K\). Summing the comparison over descriptions gives a fraction at most
\[
        \exp\left(-\Omega_\eta\left(
            \frac{n\log^2 h}{hL_2}\right)+O_h(1)\right)
\]
of all legal cyclic words. Here \(J L_2=o(\log h)\). Such a family cannot account for the growth rate of a maximal recurrent component along its returning lengths, by Perron theory at fixed height.

This criterion is conditional. In particular a sparse list of reference errors alone does not give the hypotheses on the common loads, on forced colors, or on the extra tests with a changed missing color. The factor estimate does not by itself produce a retained set stable under further owner projections.


## Summed loads for a genuinely sparse retained set

There is a setting in which the local sum hypothesis follows by averaging. Consider an interval of length \(O(h^2)\) with the necessary margins, also of length \(O(h^2)\). Assume the **actual** retained set of singletons is legal and has \(O(h^\eta D/h)\) points within \(O(D)\) of any site at dyadic \(D\ge h\). In particular it has \(O(h^{1+\eta})\) points. The other black letters used in tests are ordinary independent variables of the prescribed colors. Deleted positions are allowed, with tests prescribing such a letter omitted. Keep a specified color at each column for missing-corner checks. Assume a common reference slope \(\alpha\), with the actual colors agreeing with \(Q(i)+\alpha i+\beta\) except for \(O(h^{1+\eta})\) positions, where \(\beta\) is piecewise constant with \(O(h^\eta)\) jumps. The actual cut still has \(h^{o(1)}\) exceptional rows.

The total product probability of the singleton tests that prescribe at least one variable letter, even before capping, is
\[
                              O(h^{1+4\eta+o(1)}).             \tag{4}
\]
This refers to geometric tests and the owner and vertical tests, with their indicated color requirements. It gives no bound on the maximum at a single variable. To prove it we can count all possible shapes with the required supplied points and charge \(3/h\) for each remaining prescription.

For two points at horizontal distance \(d\), the number of tilted rectangles through them is at most \(h^{o(1)} h^2/\max(h,d)\), using the diagonal count, or the perpendicular step for an adjacent pair. At a fixed point summing this bound over all other retained points costs \(h^{1+\eta+o(1)}\), by the occupancy hypothesis and dyadic summation. The same estimate holds at a fixed possible common point, omitting any coincident retained point.

Vertical rivals with one point supplied cost at most \(h^{o(1)}\) per such point. For a horizontal gap at most \(h\), factoring the difference of squares gives divisor choices of the vertical change. With two variable points, for fixed gap the number of assignments before color tests is at most \(h^{1+o(1)}\), allowing translation. If the two columns follow the same reference phase, the opposite vertical endpoints have equal reference colors by the rectangle identity. A ban then needs one endpoint in an exceptional row, giving at most \(h^{o(1)}\) translates. The unrestricted estimate is needed for only \(O(h^{2+\eta})\) ordered column pairs within distance \(h\), by choosing an exceptional column or crossing a jump. These counts give at most \(h^{1+\eta+o(1)}\) after charging the variable points.

For owner triangles with two supplied letters use the preceding sum for two points and charge once, giving \(h^{1+2\eta+o(1)}\) in all. With one supplied letter use \(h^{2+o(1)}\) rectangles at a point and two charges. With none supplied, an exceptional missing row gives \(O(h^{4+o(1)})\) choices including the horizontal translate, and hence cost \(h^{1+o(1)}\). For an ordinary missing row, either a column fails its indicated phase or one of the two short horizontal pairs crosses an intercept jump, by the [rectangle identity](owner_two_sided.md#what-the-marks-imply). In either case one corner is in a list of \(O(h^{1+\eta})\) columns, including the distance-\(h\) neighborhoods of the jumps. Use \(O(h)\) heights and \(h^{2+o(1)}\) shapes there, then three charges.

For four-point tests use the [one- and two-point counts](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation). With zero supplied points use \(h^{2+o(1)}\) shapes, \(O(h^3)\) translates and four charges. One supplied point leaves \(h^{2+o(1)}\) shapes and three charges. Two allow \(h^{1+o(1)}\) shapes and two charges. With three supplied points some two must be within horizontal distance \(O(h)\) of each other. For hidden rectangles this follows from the two short pairs. In the mixed case either the two chords have width \(O(h)\), or the private points lie in two groups of width \(O(h)\) as in the proof above. Thus there are \(O(h^{2+3\eta})\) possible triples, and each leaves boundedly many choices and one charge.

Finally, let \(A_i(W')\) denote the total weight of tilted rectangles based at \(W'\) with exactly \(i\) of the three private points supplied. The following inequalities suppress \(h^{o(1)}\) factors.
\[
\begin{gathered}
 \sup A_0\ll h^{-1},\qquad \sup A_1\ll h^{-1+\eta},\qquad
 \sup A_2\ll h^{2\eta},\qquad \sup A_3\le1,\\
              \sum A_2\ll h^{1+2\eta},\qquad
              \sum A_3\ll h^{2+3\eta}.
\end{gathered}
\]
For \(A_0,A_1\) use respectively the one-point shape count and the occupancy sum at the fixed common point. For \(A_2\), at least one supplied point is within \(h\) of \(W'\) or the two supplied points are within \(h\) of each other. There are \(O(h^{1+2\eta})\) choices and one charge. For its sum instead choose two supplied points first and use the two-point sum over retained partners. For \(A_3\) use legality at \(W'\), and for its sum count triples with two nearby points. The total number of possible \(W'\) is \(O(h^3)\). These bounds give (4) on summing all products except \(A_3^2\), which has no variable prescription.

In particular the sum of the capped loads is at most six times (4). A collection of \(h\)-separated centers with \(\sum_{i\in I_x}Z_i>h^{1-25\eta}\) has size at most \(h^{32\eta+o(1)}\), since each variable belongs to \(O(h^{3\eta})\) such intervals. If the distance between centers is instead greater than \(h^{1-5d}/2\), multiply the bound by \(O(h^{5d})\). The total is negligible compared with \(h/\log\log h\) for small \(d\).

In applying this observation, a bound on an exposed sublist in place of the actual retained set does not imply (4) for the actual experiment. Also, a long dense retained interval plainly violates the occupancy hypothesis. The maximum-load and missing-corner hypotheses are separate even in the sparse setting.
