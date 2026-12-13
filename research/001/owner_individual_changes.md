# Simultaneous substitutions at widely separated letters

13 December 2026

The [pair planting argument](owner_planting.md) needs simultaneous changes. Here I obtain them from **individual** substitutions preserving the actual color. On a typical path of maximum rate, only \(o_h(n/(h\log\log h))+O_h(1)\) separated reference errors can each have at least \(h^{1-10^{-7}}\) legal alternatives of their current actual color. The [last section](#allowing-the-actual-color-to-change) gives a version with both colors. The alternatives are tested with every other letter of the word held fixed.

The main issue in combining substitutions is a six-point comparison. Its two triangles can each require just one changed letter. At large distances the changed letter may have an old neighbor a single column away. For that case I discard the rows coming from lines containing many exposed points, then count the collisions that are left.

## Statement

Use a balanced cut with all its remote owners. Assume its greatest recurrent singleton rate \(\rho\) is at least \(\lambda_Q\), and use the notation and separation \(\sigma\) of the [planting theorem](owner_planting.md#statement). Write \(L=2(1+\lfloor(h-1)^2/4\rfloor)\) and \(L_2=\log\log h\). The words are legal singleton words of length \(n\) at fixed sufficiently large height. By a list at \(v\) I mean **different** letters from the original, each of the original actual color and individually legal there. There is no restriction on their reference colors.

**Simultaneous substitution.** Fix \(c>0\). Except for at most
\[
              O_h(1)\lambda_Q^n
                        \exp(-n(\log h)^2 L_2^2/h)
\]
words, the following holds. Given a set of at least \(c n/(hL_2)\) columns separated by at least \(h^{1-\sigma}\), each with a list of size at least \(h^{1-10^{-7}}\), one can make simultaneous legal changes from those lists at \(\lfloor c n/(10hL_2)\rfloor\) columns, leaving all other letters fixed.

**Consequence.** For every fixed \(c>0\), among the words having this many individually flexible columns (at least \(cn/(hL_2)\) before the reduction), separated as above and each an error \(c_0(Y_x)\ne T(x)\) on a long piece, the count is at most
\[
               O_h(1)\rho^n
                       \exp(-c' n(\log h)^2/(hL_2))              \tag{1}
\]
for some \(c'>0\). Indeed the simultaneous word meets the difference budget in the long-piece version of the planting theorem. This also holds for the local phases and neighborhoods in its first version. In a component of rate \(\rho\) the exceptional probability therefore tends to zero exponentially at fixed sufficiently large \(h\). We need no assumptions on which other components maximize the rate.

## A local assertion

Work in a length-\(L\) block with margins of \(2L\) on both sides. In the central block fix a set \(V\) of columns separated by \(h^{1-\sigma}\). Thus \(|V|=O(h^{1+\sigma})\). Use independent letters on the enlarged block of atom at most \(3/h\). Put
\[
          u=10^{-7},\qquad e_0=10^{-9},\qquad \xi=10^{-8}.
\]
Except on a set of product probability \(\exp(-\Omega(h^{1+e_0}\log h))\), if the original word is legal and the lists on \(V\) have sizes at least \(h^{1-u}\), simultaneous substitution is possible at all but \(O(h^{1-\xi})\) of them. This assertion is uniform in the lists and even in the choice of \(V\).

Here is the cost used to prove the assertion. Discard any template requiring two distinct black points in the same column. For every remaining local test choose at least two of its black prescriptions at columns in a set \(V'\subseteq V\) to be new. Use the **original letters** for all its other black roles, even in \(V'\). Include all owner triangles regardless of the missing color. Keep every resulting forbidden assignment of the new letters, omitting repetitions. Tests with fewer than two new letters will be handled by individual legality.

Cover this family of assignments by nonempty subassignments. A subassignment covers each forbidden assignment containing it. Charge \(h^{-(1-u)j}\) for a subassignment specifying \(j\) new letters. Write \(Z(V')\) for the least total charge of a cover. If we draw one letter independently from each list, the expected number of matched subassignments is at most this charge. Revert one column of every matched subassignment. The remaining changes are legal. In fact any violation with at least two remaining changes in black roles would give one of the original forbidden assignments, now with all its new letters still present. Its covering subassignment cannot have survived. The unchanged colors and individual tests handle every other violation.

## Exclusions in the cost calculation

Let \(S\) be a supplied list of at most \(h^{1+e_0}\) original letters on the enlarged block, consistent with legality. Exclude from \(V\) the following sites. Each exclusion uses \(S\) only.

* Use the dyadic occupancy exclusion with at most \(O(h^u D/h)\) points within distance \(100D\) at each scale \(D\ge h\). This loses \(O(h^{1+e_0+\sigma-u}\log h)\) sites by spacing, counting each supplied point at most \(O(1+D/h^{1-\sigma})\) times per scale.
* Use the first weighted exclusion of [the two-sided proof](bridge_two_sided.md#exclusions-depending-on-the-old-list), with radius \(O(h^{1.02})\) and richness \(h^{.80}\). Its length at each scale is \(O(h^{1.90+o(1)})\) and on a union of intervals of length at least \(h\) the spacing converts this into \(O(h^{.90+\sigma+o(1)})\) exclusions.
* Use the fixed-gap second-rectangle exclusion with radius \(O(h)\) and richness \(h^{.40}\) of [the interval proof](interval_core.md#the-large-second-scale-in-the-six-point-estimate). This costs \(O(h^{.811+\sigma})\) sites by the same spacing argument. We need it only for gaps of magnitude \(O(h^{.01})\).
* Use the exceptional targets for a pinned horizontal side in [the mixed proof](bridge_two_sided_mixed.md#the-side-at-least-l5-horizontally). The common squarefree-part calculation removes \(O(h^{.04}\log h)\) sites. Use the union over all dyadic spans where this exclusion is needed.

The remaining set \(V'\) omits \(o(h^{1-\xi})\) sites. A fixed number of additional supplied letters within a moment is allowed below, as in the cited bounds. At a root \(v\in V'\), ignore any supplied point in its column when the new letter is used. Elsewhere a point known as an original letter never removes the numerical charge for a new choice in that column.

I claim a one-factor upper bound for \(Z(V')\) of
\[
                              h^{1-.0001}.                       \tag{2}
\]
More precisely, at the current supplied list there is a pointwise upper bound on legal words by a sum of nonnegative terms requiring at most four additional original letters per term. Charging their independent atom bounds gives (2). The list of supplied points may include a fixed number of additional points beyond those used in the exclusions. The definition of \(Z\) does not depend on the supplied list.

For the calculations first charge \(3/h\) per new requirement and per unexposed original requirement. At the end the change of numerical charge costs at most \(h^{6u}\). Pin refers only to an original letter already supplied. The factor estimates below are per root \(v\), summed at the end over \(V'\). They use the same merging as in the two-sided proof. In particular one can charge just a single new letter to cover all assignments with that letter, and when all three private originals of one triangle are pinned there is at most one such triangle at a specified completion. When all but one of a triangle's letters are pinned and the remaining one is new, repeated witnesses for that new point at the same completion require only one charge.

## Up through four black letters

The axis tests are automatic in the singleton language with this owner graph. A vertical alternative to a nonvertical chord with two changed letters costs \(O(h^{-1+\sigma+o(1)})\). There are \(O(h^\sigma)\) other columns of \(V'\) within range. At a fixed nonzero horizontal distance \(d\le h\), factor the difference of the squared length and squared vertical change as \(d^2\), allowing \(h\) vertical translates.

For an owner triangle ignore the missing color. At horizontal span comparable to \(D\ge h\) put \(J=O(h^2/D)\), using \(D=h\) for shorter spans. The two horizontal legs have product of magnitude at most \(h^2\), so the shorter has length \(O(J)\), with the constant in \(J\) enlarged if necessary. Fix two new columns including \(v\). If their distance exceeds \(2J\), there are \(O(J)\) horizontal leg choices since the short leg and the two roles determine the other leg. If their distance is at most \(2J\), spacing implies \(D=O(h^{1+\sigma})\), so even \(O(D)\) choices cost \(O(h^{1+2\sigma})\) over all such nearby columns. The first case costs \(O((1+D/h^{1-\sigma})J)=O(h^{1+\sigma})\) choices. With no pin, factoring the product of the legs and allowing \(h\) translates gives cost \(h^{-1+2\sigma+o(1)}\) after three charges. With a pin, the two new columns and the pin's column determine the legs up to roles. The pin fixes the vertical translate. There are \(O(h^u D/h)\) pins and \(O(1+D/h^{1-\sigma})\) other new columns in range. For \(D>h^{1.02}\) the two new columns are in the two different short pairs. Thus for each pin one new column is within \(O(J)\) of it. If the pin is near \(v\) there are \(O(h^u)\) choices of pin. Otherwise there are \(O(1)\) choices of the other new column per pin. In both cases this costs at most \(h^{-1+u+\sigma+o(1)}\) with two charges. For \(D\le h^{1.02}\) even the product of the two counts suffices.

For hidden rectangles use [the two-sided counts](bridge_two_sided.md#one-factor) with at most two pins. For mixed comparisons use [the two-pin and earlier counts](bridge_two_sided_mixed.md#common-estimates), including the horizontal-side exclusion above. There is no three-pin case, since at least two letters are new. These bounds cost at most \(h^{-.01+o(1)}\). In the exceptional horizontal-side calculation the \(O(h^u)\) near pins have at most \(O(h^{.98})\) old far partners each, or a bounded number of additional partners. The \(h^{1+o(1)}\) choices per pair therefore suffice after the two charges. The counts here do not use any exclusion of columns close to a pin.

## Two triangles with a common completion

Write \(W\) for the common point. Choose a triangle having a new letter at \(v\) as the second triangle, writing \(j\) for the number of pins on its two other private points. We may choose the root afresh in a term since we are bounding a **sum over all changes**, with any cover permitted. The following cases give a covering calculation.

* If a triangle with a new letter has \(j\le1\), use it as second. These are precisely the local and nonlocal \(j=0,1\) calculations in [the two-sided proof](bridge_two_sided.md#one-factor). The sum at \(v\) costs at most \(h^{-.003}\). To clarify the exclusions needed here, the local sum of complete first triangles of span at most \(O(h^{1.02})\) uses occupancy. For larger spans use the first weighted exclusion, giving the bound \(h^{.822+o(1)}\) for the number of local completions in (1) there. The sharper bound (2) there is used only at \(j=2\). For nonlocal \(W\) the proof at \(j\le1\) uses only occupancy, the total pin budget and legality. These are bounds by weighted counts of assignments. A sum over additional new roles just uses the same atom bounds as for unrevealed original letters.
* Otherwise each triangle contains one new letter and two pins. A short triangle of span at most \(h^{1.02}\) gives only \(O(h^{.044+o(1)})\) possible rows at its new column, by choosing the pin pair and factoring the horizontal product. Charge those rows alone. For spans between \(h^{1.02}\) and \(h^{1.99}\), with a pin in the short pair at \(v\), the number of rows is \(O(h^{.99+2u+o(1)})\) by occupancy at both scales. With both pins in the opposite pair use the [interval projection estimate](interval_core.md#basic-exclusions-and-projection-counts) through this range. It removes at most \(O(h^{.514+o(1)})\) targets per scale, and otherwise costs \(O(h^{.997+o(1)})\) rows. Remove those targets when forming \(V'\) as well. This is still \(o(h^{1-\xi})\) exclusions. These arguments need only the column of the new letter and the two original pins.
* At span above \(h^{1.99}\), suppose one triangle has both pins in the opposite pair. Here \(|W_x-v|=O(h^{.01})\). At a given \(W\) the fixed-gap exclusion gives \(O(h^{.40})\) possible rows at \(v\), merging repetitions. The sum over these \(W\) of the other triangle count with its charge is at most \(h^{.034+o(1)}\), by the \(A_2\) estimate in [the large second scale calculation](interval_core.md#the-large-second-scale-in-the-six-point-estimate). Thus the total at \(v\) is \(O(h^{-1+.40+.034+o(1)})\).

There is one case left. Both triangles have span above \(h^{1.99}\). In each, the new point at \(v\) has a nearby pin \(P\), and \(W\) has a nearby pin \(Q\). Both short gaps have size at most \(C h^{.01}\). The points \(P,Q\) are joined by a long side or are diagonally opposite. Given \(W,Q\), the point \(P\) lies on one of the two lines through \(W\) and \(Q\) perpendicular to \(W-Q\). It is joined by a long leg to the point on that line.

Take all lines containing at least \(h^{.90}\) supplied points. Their number is \(O(h^{.21})\), even just by counting unordered pairs on the lines. At \(v\) cover with individual row bans every proposal for which the long leg at \(P\) lies on such a line. Given \(P\) and the line direction, the new row is determined by perpendicularity of the short leg from \(P\) to the new letter. There are \(O(h^u)\) choices of \(P\), so this costs only \(O(h^{-1+.21+u})\) per column. Do this for either triangle.

Among the remaining triangles at any fixed \(W\) there are \(O(h^{.01})\) choices of \(Q\) by its column, then at most \(2h^{.90}\) choices of \(P\). Those three points determine the fourth up to boundedly many roles. At fixed \(v\), the second triangle has at most \(O(h^{1+e_0+u+o(1)})\) choices by choosing \(P,Q\) and factoring. Multiplication and the two new-letter charges give
\[
             O(h^{1+e_0+u+.91-2+o(1)}).
\]
The distinction between the two counts matters. The count at fixed \(W\) is over **all** other new columns at once.

This proves (2) after summing over \(V'\), allowing the change of numerical charges. All the estimates by individual row bans use just pins. A count involving unseen original letters means a sum of terms with the corresponding exact requirements, paid for when those letters are exposed. Thus no choice of a minimum cover from unobserved data is needed in the expansion.

## From a factor to actual words

Fix \(V\). Keep the indicator of original legality and of the event that no \(V'\) omitting at most \(h^{1-\xi}\) members has \(Z(V')\le h^{1-\xi}\). At every prefix of exposed letters choose \(V'\) by the exclusions above. On this event multiply by \(h^{-1+\xi}\) times the pointwise majorant in (2), which is at least one after that normalization. Expand one factor, keep the original indicator in every term and add its newly required original letters to \(S\). Under the product law the total coefficient including those atom costs is at most \(h^{-.00009}\). Prune prefixes inconsistent with legality. Repeat for \(\lfloor h^{1+e_0}/4\rfloor\) steps. Since \(V'\) is recomputed after every factor, in fact the estimates with **no** additional pins suffice.

The resulting probability bound absorbs the union over \(V\), which has cost \(\exp(O(h^{1+\sigma}\log h))\). This proves the local assertion by the cover argument, losing at most \(2h^{1-\xi}\) changes. It is important that the event in the iteration only concerns costs of covering tests, without any conditioning on the existence or choice of the lists.

Now partition the word into consecutive blocks of length \(L\) and ignore the bounded number at the ends. Under a covering product, failure on a fraction \(h^{-e_0/4}\) of blocks supplies \(\gg n h^{-2-e_0/4}\) disjoint enlarged intervals of failure. The block selection costs at most \(\exp(O(n/h^2))\). The local estimates therefore give a loss \(\exp(-\Omega(nh^{-1+3e_0/4}\log h))\) at fixed sufficiently large \(h\), for large \(n\). This absorbs the [product cover and rate comparison](bridge_products.md). The initial exceptions in the cover give the exception stated in the theorem.

On a remaining word, failed blocks together contain \(O(n h^{-1+\sigma-e_0/4})+O_h(1)\) separated columns. The further loss in the successful blocks is \(O(nh^{-1-\xi})\). Both are negligible compared to \(cn/(hL_2)\). Take the largest of the three classes of successful blocks by index modulo three, measuring by number of changes. In these blocks changes in different blocks are more than \(L\) apart. Thus no local test sees both. The local cover argument permits **any subset** of the changes it leaves, since a black role at any other site was allowed to be original. This gives the required number for sufficiently large \(n\). Finitely many smaller \(n\) can be absorbed by the \(O_h(1)\) prefactor. This proves the result.

## Allowing the actual color to change

Put \(d=b/50\) and \(z=b/200\), with \(b,\sigma=b/10\) as in the planting theorem. At each error column now allow **either actual color** in the list, but require at least \(h^{1-z}\) individually legal alternatives, still with all other letters fixed. The number of words with at least \(cn/(hL_2)\) such error columns separated as in the theorem is at most
\[
        O_h(1)\rho^n \exp(-c_*s_*\log^2 h),\qquad
                      s_*=\lfloor n h^{-1-.13b}\rfloor .        \tag{3}
\]
The conclusion covers both versions of the phases. This is weaker in rate than (1).

Thin the given columns greedily to spacing \(R=h^{1+d}\). Each chosen column removes \(O(h^{d+\sigma})\) candidates by the old spacing. Since \(d+\sigma=.12 b\), at large \(h\) and then large \(n\) this leaves at least \(20s_*\) columns. Keep exactly that many in a set \(U\).

A new difficulty is that the color at a missing corner \(w\in U\) can change, while a single black letter \(v\in U\) also changes in the same tilted triple. Before applying the local assertion discard from each list at \(v\) every row that could participate in such a triple with the other two black letters original, regardless of any color test. For a given \(w\ne v\), write \(D=|w-v|\ge R\). One horizontal leg has magnitude at least \(D/2\), the other at most \(2h^2/D\), since the product is at most \(h^2\). The displacement between \(w\) and \(v\) either gives the long leg or gives the signed sum of the legs. Hence there are \(O(h^2/D)\) column patterns within range. For each, the two original letters and the roles are fixed. Perpendicularity is quadratic in the new height at a turn, and linear with nonzero coefficient at a neighbor of the turn. Thus only boundedly many rows have to be discarded. With the spacing of \(U\) this costs
\[
                       O(h^2\log h/R)=o(h^{1-z})
\]
per column. The remaining lists have at least \(h^{1-u}\) members.

Use the same local cover for tests with at least two new black letters, ignoring the missing color condition in the owner count as before. In this application include **all** geometric owner triangles in that cover. For tests with no new black letter a change of the missing color alone is covered by the individual legality at \(w\). For just one new black letter use individual legality there if the missing color did not change, and the preceding discard if it did. All other tests with fewer than two new letters hold by positivity or individual legality. Thus the same reversion rule works for any subset of the changes finally selected.

The losses from end blocks, failing blocks and local reversion above are \(o_h(s_*)+O_h(1)\). After the selection modulo three we may take precisely \(2s_*\) simultaneous changes. Apply [the smaller-set estimate](owner_planting.md#a-smaller-set-of-changes) to these changes. This proves (3).

The bound concerns the size of a separated subset of errors with many individually available rows in a maximizing component. It allows an error whose letter can only be changed by moving some of its neighbors. It also does not count errors in the actual color alone when the reference color is correct.
