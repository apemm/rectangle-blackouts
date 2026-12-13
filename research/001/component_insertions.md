# Inserting a double on a return to a leading component

12 December 2026

Use the singleton graph of a balanced row cut \(\pi\) with all its owner tests, and let \(C\) be any strongly connected component of radius at least \(\lambda_Q\) at sufficiently large height. A label is a pair of rows of opposite actual colors. A return for a label is a legal walk with one occurrence of this double and otherwise singleton columns, starting and ending at the same full singleton history in \(C\). In the marked transfer this means the same history before and after the owner is used, with the used-label list updated.

**Theorem.** There is an absolute \(\delta>0\) such that for each such \(C\) one may designate at most \(h^{1-\delta}\) rows. Every label avoiding those rows has a return. In particular the possible number of missing labels is \(O(h^{2-\delta})=o(q_h)\). This is unconditional for these components. More precisely there is a common interval of length \(L\) and a common retained set for which every pair, including one using designated rows, can be inserted except for the following two lists of columns.

* At most \(O(h^{2-\delta})\) columns, allowed to depend on the pair.
* The columns forbidden by [the horizontal chord test (2)](component_pair_sites.md#the-exceptional-columns-and-the-exceptional-rows) for the two rows against the retained set.

Outside the lists the substitution can be made at the specified position with the original exterior unchanged. The singleton colors at all other columns are unchanged. The proof allows either point of the double to be removed after substitution. Thus in the same component one may **change just one actual color**, leaving all the other colors fixed, at all but \(O(h^{2-\delta})\) positions of the interval. This statement concerns colors. Many row values can change.

## Two stages

Use [component replacement](component_replacement.md) with the constants
\[
 \nu=10^{-16},\quad e=\nu/1000,\quad \zeta=\nu/2,\quad
                  \tau=e/100,\quad \delta=\nu/10 .
\]
Take a block of length \(5L\), with margins \(2L\) at both ends. The middle \(L\) columns are \(I\). Given a previously exposed list \(S\) of at most \(h^{1+e}\) points and an admissible record, form the set \(F(S)\) of that proof on the whole block, leaving the entire exterior fixed. Write \(K\) for the kept positions, consisting of \(F(S)\) and the exterior. By (1) there, \(|F(S)|\le h^{2-\zeta}\). The possible sets, as the record and list vary, form a prescribed family of size at most
\[
               \exp(O(h^{1+e}\log h))\le\exp(h^{1+\zeta/10}).
\]
In this inequality the list includes the row values of its points. Thus [the prescribed-pair lemma](component_pair_sites.md) applies simultaneously to this family.

Let \(x\in I\) be the proposed column of the double. Use only columns at distance greater than \(h^\tau\) from \(F(S)\). This omits \(O(h^{2-\zeta+\tau})\) positions. Put
\[
               A=\{v:0<|v-x|\le h^\tau\}.
\]
Place the two specified letters at \(x\). The letters in \(A\) are chosen first. The rest of the block off \(K\cup A\cup\{x\}\) is chosen afterwards. At both stages use independent uniform ordinary rows of the original actual color, with atom at most \(3/h\). In the first stage, impose tests whose black prescriptions are all on \(K\cup A\cup\{x\}\) and include a letter in \(A\). In the second, impose tests requiring at least one of the last group of letters. For an owner triangle the missing column has its prescribed color even if chosen later, and every missing row at \(x\) is tested. The separate tests for horizontal and oblique displays use their actual black prescriptions.

At the first stage all the unexposed original letters relevant as kept letters are in the block, since \(I\) has the stated internal margins. A large family of nearly vertical triangles could otherwise give too large a load at the immediate neighbors of \(x\). Their far required letters must lie in \(F(S)\cup A\) for this stage. This is where its size saving is used.

## Making the estimates uniform

I spell out the conditional bounds needed for the two moments. At either stage use the capped load of [the two-sided proof](bridge_two_sided.md), merging identical remaining prescriptions. During a moment the initially revealed \(S\) is fixed. All newly exposed original letters, the prescribed label and, in the last stage, the early letters can be treated as additional pins. Allow up to \(h^{3\tau}\) such points. The label is a pair of points in a single column, so treat tests with both of them separately.

* For a geometric comparison using at most one label point, the bounds in [the two-sided estimate](bridge_two_sided.md) and [all mixed comparisons](bridge_two_sided_mixed.md) still give a cost at most \(h^{-\nu/4}\) off \(F(S)\). To see the extension from fixed additional counts, the budgets \(O(h^\nu)\) near and \(O(h^{\beta+\nu})\) in range already absorb \(h^{3\tau}\). In the cases separated according to additional far pins, each factor with a bounded additional count loses at most \(h^{18\tau}\) by summing the choices of at most six of them. Equivalently choose the subset of additional pins used in the factor, of size at most six, and use the fixed-count bound with just these additional pins. Split a cap by subadditivity before summing the subsets. This last argument works for all the estimates below as well.
* For six private points a completed pinned first rectangle at a given \(W\) costs at most one even if uniqueness was not assumed for the artificial pins. All such witnesses leave the same remaining prescription for a fixed second rectangle. For bounds on sums over \(W\) one may still use the full triple count. All merging steps here discard incompatibilities **after** counting a genuine prescription, hence never require a product of two atom bounds for the same unrevealed letter.
* For a test using both label points use [the repeated-column estimate](bridge_double_late.md), with the same subset argument for additional pins. This also treats the repeated-column oblique and horizontal displays. Where a private side has a horizontal vector and the other private chord is vertical, the norm determines the side up to sign and the column of the target fixes the horizontal position. For a specified vertical diameter the two other columns would be symmetric about \(x\) if this side is horizontal. Its ordinate need not be fixed by the midpoint condition. The two unpinned side points in this case cost \(O(h/h^2)\) at a fixed target, and a supplied other endpoint fixes the ordinate. Thus this case also costs \(O(1/h)\).
* For owner tests with no column at \(x\), apply the first estimate of [the two-sided owner proof](owner_two_sided.md), with \(\epsilon=20\nu\). Use the vertical estimate in [component replacement](component_replacement.md). A vertical rival with one prescribed point at \(x\) has only \(h^{o(1)}\) possible rows at a specified other column by factoring the square of the gap.

In the subset argument an exposed site used as a new prescription is still charged \(3/h\). In a fixed subfamily, additional supplied sites outside the subset cannot be required as original letters, so no uncharged requirement is lost by discarding them for the upper count.

## The owner triangles that see the new column

Consider the remaining cases at a tested free column \(v\), using the four abscissas of the tilted rectangle with multiplicity. If a triangle has two supplied black points besides \(v\), its projected rows were counted **without a color requirement** in the first estimate of the two-sided owner proof. This holds for the near and far projection at a pinned near point and for the opposite pair projection. The additional pins may include the new point. If two of them are the double itself we have already treated the repeated case. Thus this part is small.

Suppose first that \(x\) is occupied by a required black point. When there is no further supplied point, if \(x,v\) lie in different short horizontal pairs their separation fixes the long horizontal displacement up to the choice of the short one and signs. There are \(O(h)\) choices, divisor counts of vertical changes and no remaining translation. This costs \(h^{-1+o(1)}\) for \(v\) and the other black letter. When they are in the same short pair, their gap \(r=|v-x|\) is fixed. In the last stage it exceeds \(h^\tau\), so the other horizontal length has at most \(h^{2-\tau}\) choices. This costs \(h^{-\tau+o(1)}\). In the early stage the other required letter lies in \(F(S)\cup A\), so there are only \(O(h^{2-\zeta})\) choices of its column, each fixing the other horizontal length up to roles. This costs \(h^{-\zeta+o(1)}\).

It remains that \(x\) is the missing column and all three black points are in other columns. When \(x,v\) lie in the same short pair use the same gap bound in the last stage and the same column restriction in the first stage. With no pins there is now a vertical translation, paid for by one more letter. With one supplied point on the opposite pair its column fixes the remaining displacement up to signs and there are at most \(h^{1+e}+h^{3\tau}\) supplied points to use. This costs \(h^{-1+e+o(1)}\).

If \(x,v\) lie in different short pairs, without pins there are \(O(h)\) choices of horizontal lengths up to roles and \(O(h)\) translations, costing \(h^{-1+o(1)}\). With one pin and short span there are at most \(O(h^{0.022})\) pins in range and at most \(O(h)\) choices of lengths. At long spans a pin on the pair of \(v\) has \(O(h^\nu)\) choices, each giving at most \(O(h)\) choices of lengths. For a pin in the other pair use \(O(h^{\beta+\nu})\) choices of pin and at most \(J=O(h^{1-\beta})\) choices of short gap. These last costs after paying for two letters are all at most \(h^{-0.9}\). If the missing column is also a black column of the same rectangle, the case with the prescribed black point at \(x\) already suffices.

Thus, even after the bounded roles and dyadic sums, the one-factor conditional bound for either stage is at most \(h^{-\tau/2}\). The \(h^{-\tau+o(1)}\) estimates here already allowed the full additional list. They are not multiplied by the number of subsets.

## Choosing the list before the double

Use \(k=\lceil h^{2\tau}\rceil\). The cost of one step, given \(S\), is the union of the \(k\)-th moments for a bad load above a fixed \(\eta<1/30\), over all admissible \(x\), all labels, both stages, all free columns and **every assignment of the early letters** for the second stage. No assumption on the legality of this assignment was made in the bounds. The cost is at most
\[
         h^{O(1)+2h^\tau}\eta^{-k} h^{-k\tau/2}
                               \le h^{-k\tau/3}.
\]
At a step at most \(5k\) original points are exposed, well within the \(h^{3\tau}\) budget even with the early letters. As in [the block argument](component_replacement.md#passing-to-actual-words), keep the indicator of the event that every list fails. At each step this is bounded using at least one bad load for the current list. Iterate \(\lfloor h^{1+e}/(5k)\rfloor\) times. The probability at one block and record is at most \(\exp(-\Omega_\tau(h^{1+e}\log h))\). This absorbs the record cost. Combine with the prescribed-pair lemma, then use disjoint enlarged intervals and the product comparison as before. A typical block in \(C\) therefore has one list working for all these requirements. This proof can also include the same-color replacement requirements in the union.

## Closing the walk

Take this common list. For each proposed pair, omit the columns of the prescribed-pair lemma, those within \(h^\tau\) of \(F(S)\), and those of the literal horizontal chord test. This leaves all the tests with no free requirement settled by the lemma or original legality. At a remaining \(x\) the first-stage loads permit a choice by the local lemma with twice the event probabilities as parameters, after replacing all capped rows by single bans. The second-stage loads permit the same step for the chosen early assignment. The two stages cover every remaining test. No blank has been used.

Only \(O(h^{2-\zeta/2})\) columns were omitted apart from the horizontal test. If neither row is heavy in \(F(S)\) that test adds \(O(h^{2-\zeta/2})\) more. The bound on the number of heavy rows proves the theorem with the stated weaker exponent \(\delta\). With \(h\) large there is an ordinary light row of each color. Use that single pair to obtain the assertion about changing one color by deleting the unwanted point, keeping all owner tests in force. Deletion preserves validity by positivity.

The original path in \(C\) is unchanged through full histories before and after the replaced block, and there are more than \(L\) singletons on either side of the double in the block. Close the path back to its starting history inside \(C\). This gives the stated marked return. If one label point is deleted the walk is a singleton walk in \(C\) at the original times. In particular these returns preserve the cyclic classes at the two ends.

A consequence is a positive insertion factor for each available label, even when \(C\) is periodic. Indeed the sum of weights of the isolated insertions between full histories has at least one positive entry between states in \(C\). Pairing with the two positive Perron vectors of \(C\) gives a strictly positive scalar. The proof does not require the maximizing cut or component to be unique.


The [orientation count](horizontal_retained.md) refines the loss to \(O(h^{2-2\zeta}+h^{1+e})\) labels. Its example blocks every site for many specified pairs when the retained set is held fixed. The example does not establish a failure of insertion into a component.


See [the product formula](component_label_product.md) for the resulting path counts, including periodic components.
