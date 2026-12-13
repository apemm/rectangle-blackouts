# Recoloring a sparse set of retained columns

12 December 2026

Use [component insertion](component_insertions.md), with
\(\nu=10^{-16}, e=\nu/1000,\ \zeta=\nu/2,\ \tau=e/100\). All constants can be decreased together as there. A block of length \(5L\) has middle interval \(I\) of length \(L\) and has the full exterior margins. Keep the same owner graph. A placement here is intended to give a return to the same singleton component \(C\), with no blanks.

## A test on the retained set alone

**Proposition.** For a typical block of a leading path one can choose the common retained set \(F\), \(|F|\le h^{2-\zeta}\), with this additional property. Take any \(x\in I\) and any label at \(x\), even if \(x\in F\). Take any set
\[
       P\subseteq F\setminus\{x\},\qquad
       |P|\le h^{\tau/10},\qquad
       \operatorname{dist}(p,I)\le h\quad(p\in P).
\]
Keep \(F\setminus(P\cup\{x\})\) at its original letters. Prescribe an arbitrary singleton in each column of \(P\), allowing either actual color, and replace the letter in column \(x\) by the proposed double. All other sites of the block are to be filled with ordinary singletons of their original actual colors.

There is a filling with the original exterior if and only if the following tests hold.

* All geometric, vertical and other [positive templates](segment_width.md#relative-obstructions) with all black prescriptions in the retained letters, altered singletons, double and exterior pass.
* For any tilted rectangle whose three required black points are already supplied there, the missing point has the actual color of its column's final singleton. If the fourth column is \(x\), no such triple is allowed.

In the second condition even a column still to be filled has a prescribed color. The test covers the owner triangle regardless of whether the missing point will later be chosen black. The only tests that need checking anew are local to the retained part of the block and the proposed changes. Templates wholly unchanged already hold in the original word. No new all-supplied obstruction can meet the exterior, since the changed columns are more than \(L\) from either end of the block. Thus the condition uses the old retained letters, the new proposals, and the original actual singleton colors in the block. In particular it needs no row values for the other columns.

The assertion is simultaneous over all such choices. We may use the block and list from [the logarithmic improvement](component_heavy_rows.md), including its positive fraction of typical blocks. In that version one must include the new requirements when selecting the successful list. This gives in particular the following criterion. Start with the placement that would return with blanks at just the [horizontal blockers](component_blank_returns.md). At most \(O((\log h)^5)\) such sites are needed for one placement. If they can be assigned rows, allowing changes at further retained sites within the stated budget, so as to pass these tests, the label returns with no blanks. No colors at unretained neighbors have to be altered.

## Proof

Necessity follows from positivity with the full owner graph fixed. For an owner triangle, a missing row of the other color gives the remote axis comparison, and a fourth black corner would give a hidden rectangle. In column \(x\) the new double contains both colors, so a triangle completing there is forbidden in every case.

For sufficiency use the same product experiment, records and exclusions \(F(S)\) as in component insertion, with \(S\) the supplied list at the beginning of a step. Write
\[
   D=P\cup\{x\},\quad I_{\rm fixed}=F(S)\cup\{x\},\qquad
   A=\{v\text{ inside the block}:v\notin I_{\rm fixed},\
                                 \operatorname{dist}(v,D)\le h^\tau\}.
\]
Then \(|A|\le 2|D| h^\tau=O(h^{1.1\tau})\). At the first stage choose the letters of \(A\), testing only prescriptions using fixed sites and \(A\) with at least one letter of \(A\). At the second choose the other unretained letters, testing all prescriptions with at least one such late letter. These stages can leave a changed site immediately next to another retained site. The early set simply omits the retained sites. Every early target is more than \(L\) from the exterior since \(h+h^\tau<L\) at large heights. At both stages a free row has weight \(3/h\) and belongs to the ordinary part of the original actual color. A newly required original letter costs its independent atom.

In the factor expansion remove any exposed original letters at \(D\) from the pin counts, and use the proposed letters there as additional pins. Keep the full old list in the upper bounds defining the exclusion set. The new pins include the early letters in the second stage and all newly exposed original letters within the step. We may use up to \(h^{3\tau}\) additional pins. There is just one repeated column. We claim that at a tested free column \(v\) the conditional factor costs at most \(h^{-\tau/2}\), including all possible changes in colors at the specified \(D\).

* For geometry apply the [two-sided](bridge_two_sided.md) and [mixed](bridge_two_sided_mixed.md) estimates, and the [repeated-column estimate](bridge_double_late.md) for supports requiring both cells at \(x\). As in component insertion, for the full set of additional pins sum over subsets of at most six, losing \(O(h^{18\tau})\). Count completed first triangles at a common point by a unit indicator when their remaining prescriptions coincide. This step does not assume legality of the artificial pins. All estimates here have more than the claimed saving.
* For a vertical rival touching \(D\) at a prescribed black point, \(v\) fixes the horizontal gap. A given pin permits only divisor choices of rows at \(v\), by factoring the square of the gap. The number of choices of the pin is at most \(|D|+1\). For vertical rivals not prescribing a changed point the original estimate applies, because the remote owner graph is unchanged.
* An owner triangle can use the ordinary [two-sided owner estimate](owner_two_sided.md) whenever its four columns, with multiplicity, avoid \(D\). In this case the original actual colors and record still apply. A test using two supplied black points besides the target has its row bans bounded without any color restriction by the two-pin part of that proof, or by the repeated-column estimate. The same subset cost is allowed here. It remains to treat triangles where at most one of the other two black points is supplied.

For these last cases choose a column \(d\in D\) used by the triangle. Abscissas may coincide. If a changed column is used by a required black point, choose such a \(d\) and one of its at most two points. The fourth column need not enter the count at all. Since we treated cases with two supplied points, the other required point besides \(v\) and the chosen pin is unsupplied. A tilted rectangle has short gap at most \(h\) and the product of its two horizontal leg lengths is at most \(h^2\). If \(v,d\) lie in different short pairs, choosing the short length determines the other length up to roles and signs. There are \(O(h)\) choices, with divisor counts of vertical changes and a fixed translation. This costs \(h^{-1+o(1)}\).

If \(v,d\) form a short pair, their gap is fixed. At the late stage it exceeds \(h^\tau\), so the other gap has \(O(h^{2-\tau})\) choices. At the early stage the other required point lies in \(I_{\rm fixed}\cup A\), of size \(O(h^{2-\zeta})\), and its column fixes the other gap up to bounded roles. After charging for two letters these costs are \(h^{-\tau+o(1)}\) and \(h^{-\zeta+o(1)}\).

Finally suppose \(d\) is the missing column and all required columns avoid \(D\). With no pins besides the independent target, the same counts work. The extra \(O(h)\) vertical translations are paid for by a third required letter. At the early stage if \(v,d\) form the short pair, both opposite positions are inside \(I_{\rm fixed}\cup A\). With one supplied opposite pin, \(v,d\) in the same short pair determine the remaining horizontal length with that pin's column. This costs \(O((h^{1+e}+h^{3\tau})h^{-2+o(1)})\). For \(v,d\) in different short pairs use the original count. At spans at most \(2h^{1.02}\) there are \(O(h^{0.022})\) supplied pins and \(O(h)\) lengths per pin. At longer scales \(h^{1+\beta}\), a pin near \(v\) has \(O(h^\nu)\) choices and \(O(h)\) possible lengths. A far pin has \(O(h^{\beta+\nu})\) choices and \(O(h^{1-\beta})\) possible short gaps. Each count costs an additional \(O(h^{-2+o(1)})\).

The last cases, which used the entire additional list, are summed over \(O(h^{\tau/10})\) choices of \(d\). In particular \(h^{-\tau+o(1)}\) becomes at most \(h^{-0.9\tau+o(1)}\). These cases require no sum over subsets of supplied pins. This proves the claim.

Take \(k=\lceil h^{2\tau}\rceil\) as before. The new union over \(x\), labels, sets \(P\), assignments to \(P\), early assignments when testing the late stage, and target sites, has size at most
\[
                            h^{O(1)+O(h^{1.1\tau})}.
\]
This is before multiplying by the \(k\)-th moment. With \(\eta=h^{-\tau/6}\), the conditional coefficient sum of one step is at most
\[
             h^{O(1)+O(h^{1.1\tau})}\eta^{-k}h^{-k\tau/2}
                                    \le h^{-k\tau/4}.
\]
The \(5k\) exposures in a step, early sites and proposed pins together fit within \(h^{3\tau}\). This union is allowed to use the current \(F(S)\). In particular \(P\) can be selected only after the retained set and its actual letters are known, because the moment tests **all** such subsets and proposals. No test in these moments needs a hypothesis that the already supplied letters pass the two conditions of the proposition. The relaxed bound for triangles at \(D\) and the merging of completed first triangles are important here.

Iterate with the original indicator of failure for every old list, updating \(S\) only after a step. With the [logarithmic list budget](component_heavy_rows.md) of \(B=\lfloor h(\log h)^6\rfloor\), the \(\lfloor B/(5k)\rfloor\) steps give \(\exp(-\Omega_\tau(h(\log h)^7))\) before the union over records. This suffices for the product comparison as there. We can include every earlier simultaneous requirement from component insertion in the union. For a successful list the actual loads at both stages are at most \(\eta\). Apply the local lemma with twice the event probabilities after replacing saturated row sums by single bans, first on the early sites and then for the chosen early assignment. All tests with no free prescriptions hold by the hypotheses. The altered block has the original exterior, so the same closing argument gives a return. This proves the proposition.

## The finite tests with colors still to be chosen

Here is one way to use the proposition without fixing the altered colors first. Give each \(p\in P\) a row variable \(z_p\in[1,h]\). With \(x\) and the other retained letters prescribed, every geometric or vertical test on this small instance is a forbidden tuple of specified row values
\[
                         \bigvee_{p\in J}(z_p\ne y_p).
\]
Use the same convention for the positive axis tests. The empty disjunction means immediate failure. For an owner triangle with missing corner \((w,y)\), a match of the three black prescriptions instead implies
\[
                              \pi(z_w)=\pi(y)
\]
if \(w\in P\). For \(w=x\) disallow the match, and otherwise use the known singleton color at \(w\). This is a finite list of constraints equivalent to the test in the proposition. The list can contain higher arity conditions.

Consider specifically projections from an ordered pair of fixed retained points \(A,B\) on a short horizontal leg. Put \(B-A=(r,s)\) and let the translated points be \((v,y)\) and \((v+r,y+s)\), where \(v\in P\). If \(z_v=y\) is proposed, such a projection prescribes the color at \(v+r\). Among the projections using \(v\) as the target, the demands for a given neighbor contradict one another precisely when their missing rows have different colors, provided that neighbor is a freely colored singleton. For each fixed signed \(r\) these contradictions are intersections of **different** perpendicular lines at \((v,y)\). Coincident lines would specify the same shift, since \(r\ne0\) and the slope determines \(s\). Demands at different neighbors do not by themselves conflict. A color selected this way must also satisfy the other constraints of the finite instance.

## A return in a row of the original word

An alternative way to exclude some of the projected demands uses repeated occurrences of the same row. The following statements concern just the projections indicated, not the other requirements of the proposition. They are deterministic.

Suppose the original legal word has row \(a\) at \(v\), and write
\[
           (r,s)=g(p,q),\qquad
           g>0,\quad \gcd(|p|,|q|)=1,\quad pq\ne0.
\]
Consider a proposed height \(a+d\). The projection from \(A,B\) into this row has the form \(A+l(-q,p)\). If \(p\mid d\), the same line passes through
\[
                     (v',a),\qquad v'=v+qd/p.                \tag{1}
\]
Assume the two points \(A,B\) are unchanged from the original word. If the following hold, the projection does not ban the proposed value.

* The actual original row at \(v'\) is \(a\), and the abscissas \(v'\) and \(v'+r\) are in the original word.
* The height \(a+s\) is in the strip and has the same actual color as \(a+d+s\).
* The original singleton color at \(v'+r\) is the proposed singleton color at \(v+r\).

Indeed the translate with multiplier \(l-d/p\) has its first endpoint at \((v',a)\). If this multiplier is nonzero, the three black points of the original word force the color at \(v'+r\) to be \(\pi(a+s)\). If it is zero, the point \(B\) itself gives that color. This proves the assertion. The second condition is automatic if \(d\) is a multiple of four and the two missing heights are ordinary and in the strip. It need not hold when a translated endpoint would leave the strip.

In particular a full progression of occurrences protects against several different moduli at once. Suppose on an interval \(J\) all columns in a given class modulo \(m\) have row \(a\), including \(v\). At these occurrences assume the same neighboring colors at the offsets \(r_i\) of a finite list of vectors \(g_i(p_i,q_i)\), also using those colors for the proposed neighbors of \(v\). Put
\[
              b=\operatorname{lcm}\left(
                4,\ \frac{|p_i|m}{\gcd(m,|q_i|)}
                                      \text{ for all }i\right).
\]
Every multiple \(d\) of \(b\) with \(a+d\) in the strip, all \(v+q_i d/p_i\) in \(J\), and the required strip and color conditions on the missing rows, survives all these projections. In fact \(p_i\mid d\) and \(m\mid q_i d/p_i\) for every \(i\), so (1) applies. For example if the strip conditions hold throughout an interval of \(T\) allowed displacements and all missing starting heights are ordinary, deleting displacements for which some missing height is exceptional costs at most the number of vectors times the number of exceptional rows. This gives at least
\(\lfloor T/b\rfloor\) choices before those deletions when \(T\) is the number of consecutive integers in the interval. If one also requires the new value to differ from the old one, discard zero.

There is a constraint on changes of modulus. Two residue classes of steps \(m,m'\) in \([h^{1-\alpha},h]\) sharing at least \(h^{1-\alpha}\) positions in an interval of length \(O(h^2)\) satisfy
\[
   \operatorname{lcm}(m,m')\ll h^{1+\alpha},\qquad
   \gcd(m,m')\gg h^{1-3\alpha},\qquad
             m/\gcd(m,m')\ll h^{2\alpha}.                     \tag{2}
\]
This follows from the spacing of their intersection. If the \(k\) moduli \(|q_i|\) and \(m\) are linked by a tree of such overlaps, then
\[
                    b\le 4\prod_i |p_i|\,(C h^{2\alpha})^k .
\]
To see this, start with \(m\) and take successive greatest common divisors along the tree, parents first. The current common divisor divides a parent. Adding its child can reduce the common divisor by at most the parent divided by its greatest common divisor with the child, bounded in (2). All \(m/\gcd(m,|q_i|)\) divide \(m\) divided by the final common divisor. Taking the least common multiple proves the bound.

One cannot replace the tree cost by an absolute factor on the basis of overlap alone. For example put \(h=2^k\) and take
\[
                   m_j=2^{k-\lceil j\log_2 3\rceil}3^j,
               \qquad 0\le j\le\lfloor k/\log_2 3\rfloor.
\]
Every step belongs to \((h/2,h]\). Consecutive moduli are related by replacing a factor 2 or 4 by a factor 3, so their zero residue classes have \(\gg h\) common sites in a length-\(h^2\) interval. The initial and final moduli have greatest common divisor at most two. Thus a bound on the number of distinct steps, a short connecting tree, or different information on where the actual row occurs would be needed to ensure small \(b\). Even a large number of occurrences on a class does not imply the full progression hypothesis used above.
