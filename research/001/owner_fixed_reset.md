# Owner triangles after resetting the errors outside a fixed cover

13 December 2026

At a single reference error, trying a row of the phase color leaves every other error in place. In particular a distant pair with an error at one end may rule out that row. Here we try changing **all** the errors outside a fixed union \(K\) of intervals, including errors of the actual color alone. A distant pair then needs to reach \(K\) to rule out a row, apart from completions in the exceptional rows of the cut. This gives a bound on the owner tests prescribing at least one new letter.

Two issues remain even with this bound. A triple of unchanged letters may force the old color at a column we intend to change. Also, after finding the columns with too many row bans, putting their old letters back would change the tests at the other columns. We make only the first estimate here.

## The experiment

Use a balanced cut \(\pi\) with all its remote owners, and a reference coloring
\[
 c_0(y)=Q(y)+wy+z,\qquad Q(y)=\binom y2\bmod 2 .
\]
Assume there are \(O(G)\) exceptional rows, where \(\pi\ne c_0\) and \(G=(\log h)^2(\log\log h)^2\). All other rows are ordinary. Take
\[
 L=2(1+\lfloor (h-1)^2/4\rfloor),\quad
 \nu=10^{-16},\quad e=\nu/1000,\quad
 \tau=e/20,\quad \sigma=e/10^5,\quad \gamma=10^{-11}.
\]
Work in an interval \(I\) of \(L\) columns with margins of \(2L\) on each side. All descriptions below include the margins. The same estimates hold for a fixed multiple of \(L\) with the same margins.

Let \(Y\) be the original legal singleton word, with \(\Gamma_i=\pi(Y_i)\). Use a phase
\[
                 T(i)=Q(i)+u i+\beta(i)
\]
with a common slope bit \(u\) and at most \(h^{e/3}\) changes of the bit \(\beta\). Let \(M\) contain every column where \(c_0(Y_i)\ne T(i)\) or \(\Gamma_i\ne T(i)\), with \(|M|\le h^{1+e/3}\). Allow additional columns in \(M\) within this budget. Choose \(K\) to be a union of intervals of lengths at least \(h\), of total length at most \(h^{1.80}\), containing both columns at every change of \(\beta\). We use this choice throughout the experiment.

* At the columns \(J=M\setminus K\) use new letters in
\[
                        R_i=\{y:\pi(y)=c_0(y)=T(i)\}.
\]
* At all other columns keep the original letter. Write \(\Gamma'_i=T(i)\) on \(J\) and \(\Gamma'_i=\Gamma_i\) elsewhere.

Thus every prescribed black letter outside \(K\), whether new or kept, has **both** colors equal to the phase. The column colors \(\Gamma'\) are fixed before any new heights are chosen.

In a tilted rectangle name one corner \(W\) and prescribe the other three as black. Use this test if \(\pi(W_y)\ne\Gamma'_{W_x}\). This is the owner triangle test in the [relative obstruction list](segment_width.md#relative-obstructions). Match all kept prescriptions against \(Y\). Require distinct columns for the three black points and allow \(W\) to have the same abscissa as one of them. Take the distinct nonempty assignments \(B\) of new letters from these tests. For \(v\in J\cap I\) set
\[
 Z_v=\frac3h\sum_{y\in R_v}\min\left(1,
       \sum_{B\ni(v,y)}(3/h)^{|B|-1}\right).                     \tag{1}
\]
In particular, when two kept letters suffice to ban a row in \(R_v\), that row contributes \(3/h\) just once. Other summands in (1) account for tests involving two or three new letters.

**First estimate.** In any component of rate at least \(\lambda_Q\), outside an exponentially small fraction of paths at each sufficiently large fixed \(h\), the following holds on all but \(O(nh^{-e/4})+O_h(1)\) starts of \(I\) on a path of length \(n\). Simultaneously for all descriptions above, the columns with
\[
                              Z_v>h^{-\nu/10}                    \tag{2}
\]
are covered by \(O(h^{1-\tau})\) intervals of length \(h\). In fact any list of such columns at spacing at least \(h^{1-\sigma}\) has size \(O(h^{1-\tau})\). At every remaining target at most \(h^{1-\nu/10}/3\) rows can be banned by two kept letters.

The assertion concerns only the assignments in (1). It makes no assertion that the set of columns satisfying (2) can be added to \(K\) without affecting the other loads.

## What we need at one column

Fix a description and work under a product of independent original letters with atoms at most \(3/h\). Keep the indicator of legality and of agreement with the description throughout the calculation. A list \(S\) of at most \(h^{1+e}\) original points has been supplied, with at most one per column. Only those in kept columns can act as pins. Each other required kept letter costs its atom, and each new letter has the numerical charge \(3/h\), including the target. This last rule applies even if the old letter at that column is already supplied.

We show that the sum of charges for a pointwise upper bound on one factor \(Z_v\) is at most \(h^{-\nu/2}\), off a union of intervals of lengths at least \(h\) and total length
\[
                         h^{2-\nu+e+o(1)}.                       \tag{3}
\]
The intervals use only the description and \(S\). For a row already ruled out by two pins we use the cap in (1). For all other rows take the sum over witnesses. Each term prescribes at most two additional original letters. Distinct private columns justify charging separate atoms. This gives the same expansion as in the [two-sided owner estimate](owner_two_sided.md#what-the-marks-imply).

Exclude the \(10h^{1.02}\)-neighborhood of \(K\), of total length \(O(h^{1.82})\) since there are at most \(h^{.80}\) intervals. We may enlarge intervals beyond the block at the ends. Use also the [occupancy exclusions](interval_core.md#basic-exclusions-and-projection-counts) for \(S\) and \(M\). Thus at every dyadic scale \(D\ge h\) through a constant times \(h^2\) the number of points of either list within \(100D\) of \(v\) is \(O(h^\nu D/h)\). Indeed, mark whole length-\(D\) bins whose enlarged neighborhoods fail this count. The enlarged bins have bounded overlap, so the excluded length per scale is \(O((|S|+|M|)h^{1-\nu})\), as allowed by (3).

At horizontal span in \([D,2D)\) put \(D=h^{1+\alpha}\), \(B_D=O(h^{\alpha+\nu})\), \(J_D=C h^{1-\alpha}\), grouping all spans up to \(2h\) at \(D=h\). The shorter horizontal leg has magnitude at most \(J_D\), since the absolute product of the horizontal leg changes equals that of the vertical leg changes and is at most \(h^2\). It also has magnitude at most \(h\). The short pair containing the proposed point \(V=(v,y)\) therefore stays outside \(K\) and on one piece. The other two corners form the opposite pair.

Suppose first that \(W_y\) is ordinary. On any lattice rectangle the sum of \(c_0(y)+Q(x)+ux\) over the four points is zero modulo two. Indeed the two second differences of \(Q\) add to the dot product of the perpendicular legs modulo two. Consequently a conflict requires that the opposite pair contain a site of \(M\cap K\) or cross a change of \(\beta\). Otherwise both short pairs have constant intercept within the pair, every prescribed point has its reference color, and \(\pi(W_y)=T(W_x)=\Gamma'_{W_x}\). In particular at spans at most \(2h^{1.02}\) there is no such conflict.

## Fewer than two pins

We give the counts since one must apply the phase test **after** the proposed changes. We allow \(h^{o(1)}\) factors for divisor bounds, role choices and sums over scales. For given signed horizontal leg changes the vertical changes have only divisor choices. A prescribed point then fixes the whole translation once its role is given.

With no pin and \(W_y\) ordinary we are at a scale \(D>h^{1.02}\). Choose a site of \(M\) on the opposite pair and the short gap, or choose a boundary and both offsets from it. There are
\[
                       O(B_D J_D+h^{e/3}J_D^2)
\]
choices of horizontal changes. Allow \(h\) vertical translates and pay three charges. The resulting bound is \(O(h^{-1+\nu+o(1)}+h^{-.04+e/3+o(1)})\). With \(W_y\) exceptional, choose two vertical changes, factor their product for the horizontal changes, and use \(O(G)\) translates, giving \(h^{-1+o(1)}\) after the charges.

A pin in the opposite pair costs \(O(B_D J_D)\) shapes up to divisor factors, as its column and the short gap fix both horizontal changes. It fixes the translation, so the cost is \(h^{-1+\nu+o(1)}\). There are \(O(h^\nu)\) choices of a pin in the pair of \(V\). With an ordinary missing row use the preceding horizontal count for no pins, now with the translation fixed and two charges. With an exceptional missing row the height difference between that pin and \(W\) prescribes a signed vertical change or a sum of two changes in \(O(G)\) ways. This gives \(O(Gh)\) choices of vertical changes, then divisor choices and no further translation. All these costs are smaller than \(h^{-.03}\) for large \(h\).

## A near pin and an opposite pin

Write \(P=(p,b)\) for the pin in the pair of \(V\), and \(Q_*=(q,c)\) for the opposite pin. The fourth point \(W\) is opposite as well. Through span \(h^{2-\gamma}\) we have \(O(h^\nu B_D)\) choices of the two pins per scale. The three given columns determine the horizontal legs up to roles, and the vertical translation is fixed after factoring. Thus the row charge over these scales is at most \(h^{-\gamma+2\nu+o(1)}\).

At larger spans write \(r=v-p,\ s=y-b\). We have \(0<|r|\le C h^\gamma\) and \(|q-p|\ge h^{2-2\gamma}\). The two possibilities are
\[
\begin{array}{ll}
 r(q-p)+s(c-b)=0,& W=Q_*+(r,s),\\
 r(q-p-r)+s(c-b-s)=0,& W=Q_*-(r,s).
\end{array}                                                     \tag{4}
\]
For an ordinary \(W_y\) the abscissa \(q\) lies within \(h\) of \(K\), by the opposite-pair condition. This enlarged set has length at most \(3h^{1.80}<h^{1.91}\). Apply the [distant angle bound](owner_six_unary.md#angles-with-the-distant-points-in-a-short-union-of-intervals) at each signed gap and role. Outside fewer than \(h^{10\gamma}\) choices of \(p\) for that gap and role, fewer than \(h^{1-5\gamma}\) different \(Q_*\) can occur. Each gives at most two rows. The excluded columns are \(p+r\).

For an exceptional \(W_y=z_*\), use the [fixed-height argument](owner_six_unary.md#a-related-owner-estimate). Indeed (4) gives \(q=p-(z_*-c)(c-b)/r\) or \(q=p+r-(c-z_*)(z_*-b)/r\). For a fixed gap, role and \(z_*\), different target columns give different curves, as seen by evaluating at \(c=z_*\). Two meet in at most two points. Selecting \(\lceil h^{1-5\gamma}\rceil\) witnesses at each rich target and applying Cauchy's inequality to their multiplicities in \(S\) gives \(O(|S|h^{-1+5\gamma})\) such targets. The estimate uses \(h^{2-10\gamma}\gg |S|\).

In both cases the number of excluded targets, summed over roles, heights when needed and gaps, is less than \(h^{.1}\). Put their radius-\(h\) neighborhoods in (3). The cost at the remaining columns is \(O(h^{-4\gamma+o(1)})\) by the cap.

## Two opposite pins

At spans through \(h^{1.99}\) use the [opposite-pair calculation](interval_core.md#basic-exclusions-and-projection-counts). Here are the counts. For \(\alpha<.49\) there are \(O(B_D^2)\) ordered pairs, each giving at most one row. At \(.49\le\alpha\le.99\), in each surviving bin the relevant list has \(O(B_D)\) pins, and there are \(O(B_D J_D)\ll h^{1+\nu}\) ordered pairs. Write a pair as
\[
                  (i,a),\quad(i,a)+g(p_0,q_0),\qquad
                  g>0,\quad \gcd(|p_0|,|q_0|)=1 .
\]
Order it so that the first point translates to \(V\) along the long leg. Then \(|q_0|\gg D/h\) and \(|q_0|\mid v-i\). Group by \((|q_0|,i\bmod |q_0|)\). The second point in a group has \(O(1+J_D/|q_0|)\) possible first columns. Hence a group has size \(O(h^{.99+\nu})\). Two distinct targets share only divisor counts of groups, since the modulus divides their difference. Their common pairs therefore number at most \(h^{.99+\nu+o(1)}\). Cauchy's inequality with threshold \(h^{.997}\) leaves \(O(h^{1+\nu-.997})\) exceptional columns per bin, since \(1.99+2\nu<2(.997)\). There are \(O(h^{.51})\) bins per scale. Thickening these exceptions by \(h\) fits (3), leaving cost \(h^{-.003+o(1)}\) or smaller.

Above span \(h^{1.99}\) the horizontal translation distance is at least \(h^{1.99}/2\), and the short gap is at most \(C h^{.01}\). For an exceptional missing height each of the \(O(|S|h^{.01})\) ordered pairs projects to only \(O(G)\) columns in total. The vertical step of the primitive perpendicular is nonzero. Exclude columns receiving at least \(h^{.99}\) such projections, at most \(h^{.02+e+o(1)}\) columns.

For an ordinary missing height, the first source column \(i\) lies within \(h\) of \(K\). At one modulus and first residue there are at most \(O(h^{.81})\) such columns, since \(|q_0|\gg h^{.99}\) and the enlarged intervals have lengths at least \(h\). There are \(O(h^{.01})\) possible second columns per first. As before, distinct targets share at most \(h^{.82+o(1)}\) pairs. Use Cauchy's inequality on the whole block with threshold \(h^{.99}\) and \(O(|S|h^{.01})\) sources. The same bound \(O(h^{.02+e})\) on the number of exceptional columns follows. This is the [interval part of the sparse disagreement estimate](sparse_reference_charge.md#intervals-covering-the-other-marks). There are no remaining sparse marked sources outside that part, because every such letter is among the new letters.

Thicken both final lists by \(h\). We obtain (3) and a cost at most \(h^{-\nu/2}\) after summing all cases. In particular the argument never assumed that the original letters in \(J\) already had the proposed colors.

## Recovering the assertion on paths

Fix any list \(V_0\subset J\cap I\) at the stated spacing. It has size \(O(h^{1+\sigma})\). Under an independent product take the event that the original is legal, the description holds, and at least \(h^{1-\tau}\) members of \(V_0\) satisfy (2). At any prefix of the expansion the exclusions (3) meet only
\[
             O(h^{1-\nu+e+\sigma+o(1)})=o(h^{1-\tau})
\]
members, since each interval has length at least \(h\). Multiply the event indicator by
\[
          2h^{-1+\tau+\nu/10}
                 \sum_{v\in V_0\ \mathrm{not\ excluded}} Z_v .
\]
This only increases the indicator on the event. Expand one factor as above, keeping the original indicator. Charging the atoms for the new original prescriptions gives total multiplier
\[
                     O(h^{\sigma+\tau+\nu/10-\nu/2}).
\]
This is a negative power. Recompute the exclusions after adding the at most two newly prescribed original letters to \(S\). Incompatible branches give zero. The numerical weights for new choices in (1) do not expose any original letters. Iterating \(\lfloor h^{1+e}/2\rfloor\) times bounds the event probability by \(\exp(-\Omega(h^{1+e}\log h))\). This is the [single-factor iteration](owner_six_unary.md#using-the-estimate-in-a-moment), with no arbitrary extra pins.

We can take the union over the separated lists, the phases, \(M\) and \(K\). There are at most \(h^{.80}\) intervals in \(K\) after merging overlaps. Thus the logarithm of the number of choices is
\[
              O((h^{1+\sigma}+h^{1+e/3}+h^{.80})\log h),
\]
which is absorbed. We never have to specify the original heights at the beginning. In counting a test, agreement with \(Y\) at the prescribed kept points is sufficient, and the bounds above use only necessary conditions on the colors. This is why the calculation works even if the description was selected from the completed word.

If more than \(nh^{-e/4}\) starts fail, we can take \(\gg n h^{-2-e/4}\) disjoint enlarged intervals of failure. Under each product their probabilities multiply. Choosing the starts costs \(\exp(O(n h^{-2-e/4}\log h)+O_h(1))\) by the binomial bound, and the negative exponent from the failures has magnitude \(\gg n h^{-1+3e/4}\log h\). Apply the [product comparison](bridge_products.md#applying-the-cover). This proves the separated assertion on paths. A maximal separated list covers all failures by intervals of radius \(h^{1-\sigma}\), giving the claimed cover by length-\(h\) intervals.

## Application and limitations

The [sparse disagreement cover](sparse_reference_charge.md#intervals-covering-the-other-marks) gives the intended choice of \(K\) and \(O(h(\log\log h)^2)\) remaining marks on any required fixed fraction less than one of the enlarged blocks. For clarity about the common slope, use the [majority slope estimate](quadratic_slope.md) as in [component replacement](component_replacement.md#choosing-the-common-exceptional-set). Discard blocks meeting a change in majority slope. Include in \(M\) the sites outside long pieces, errors of either bit and the long pieces of the other slope. The total number added by those other pieces is \(O(nG/h)+O_h(1)\), since each pair of consecutive reference matches there gives an incorrect slope bit. Extend the majority phase across the gaps and include the ends in the cover. The pieces of the other slope can be covered in full at cost \(O(nG/h)+O_h(1)\) including their length-\(h\) end enlargements, by the bound on the number of long pieces. The initial cover has total length \(O(n h^{-.24}(\log h)^5)+O_h(1)\), leaving room for these additions when averaging to get \(h^{1.80}\) locally. The bounds on \(|M|\) and the number of boundaries follow by the same averaging and [the heavy-row estimate](component_heavy_rows.md#a-logarithmic-loss-for-actual-color-disagreements). Thus we can impose the first estimate at the same time.

A column satisfying (2) may still have many legal proposals. Conversely, even if every load in (1) is small, there can be a test with no new black prescription. Three kept letters may complete at a column whose actual color was changed, in a row of the old color. This is precisely the [zero-prescription owner obstruction](owner_two_sided.md#a-change-of-color-with-all-three-black-points-kept). We have also kept the color experiment fixed throughout. Restoring letters at the bad columns could supply new old pairs or change a missing color. Finally the result counts owner triangles only. The other geometric tests and the vertical alternatives have to be satisfied in the same word for a simultaneous substitution.
