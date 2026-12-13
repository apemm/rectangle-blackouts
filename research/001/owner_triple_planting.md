# Correcting an error in the actual color

13 December 2026

An exceptional row can have the right reference color and the wrong actual color. The [pair argument](owner_planting.md) misses this case. I use three letters completing in the corrected column, and count the possible collisions with other completions there.

## Theorem

Take the notation and assumptions of [pair planting](owner_planting.md#statement), except that the condition on the old letter at a center is replaced by
\[
                       \pi(Y_x)\ne T_x(x)=\pi(Y'_x).              \tag{1}
\]
In particular \(\rho\ge\lambda_Q\), the spacing is \(h^{1-\sigma}\), and the original actual colors differ from the chosen phase at most \(h^{8\eta}\) times on \(I_x\). Use
\[
 \nu=10^{-16},\quad e=\nu/1000,\quad \eta=e/1000,\quad b=\eta/10,
 \qquad \sigma=b/10,\qquad L_2=\log\log h.
\]
For at least \(cn/(hL_2)\) centers with at most \(n\sqrt{\log h}/h\) changes in total the number of possible original singleton words is at most
\[
                 O_h(1)\rho^n\exp(-c_1 n\log^2 h/(hL_2)).        \tag{2}
\]
For at least \(2s_*\) centers and at most \(C s_*\) total changes, \(s_*=\lfloor nh^{-1-.13b}\rfloor\), the bound is
\[
                     O_h(1)\rho^n\exp(-c_2s_*\log^2 h).          \tag{3}
\]
Here \(c,C>0\) are fixed. Both estimates also hold with the long-piece phases instead of the local agreement condition. The second word need only be legal.

## The triples

At \(x\) take a potential missing point \(W=(x,a)\) with \(h/3\le a\le 2h/3\). Use coprime positive \(p,q\) with \(p\) even and
\[
        h^{1-15\eta}\le p\le h^{1-14\eta},\qquad
        h^{1-17\eta}\le q\le h^{1-16\eta}.
\]
Exclude square \(p^2+q^2\). For positive multiples of four \(g,j\) with \(qg,pj\in[h/16,h/8]\), put
\[
 U=(pg,qg),\qquad V=(-qj,pj),\qquad B=W+U,\quad F=W+V,\quad D=W+U+V .
\]
Use the black triple \(B,F,D\). Its four columns including \(x\) are distinct and in \(I_x\), and all heights are in the strip. The triple determines \(W\), the legs by their signs and the parameters by reduction. Before any color tests there are \(\asymp_\eta h^3\log^2 h\) triples by the [coprime reciprocal sum](sparse_reference_charge.md#a-family-of-restrictions-from-one-center). Removing square norms costs a negligible fraction since for a fixed \(q\) there are only \(h^{o(1)}\) such \(p\), by factoring \(q^2\).

The pairwise horizontal distances of the three black points are between \(h^{1-3\eta}/16\) and \(O(h^{1+3\eta})\). A prescribed pair occurs in at most \(h^{o(1)}\) triples for given \(x\). Diagonals use the sum of two squares bound. For a side the signed horizontal displacement to \(W\) is given, so perpendicularity fixes the other coordinate. A point occurs in \(O(h^{1+34\eta})\) triples. For \(D\), choose \(g,j=O(h^{17\eta})\) and \(q\). Its column fixes \(p\) and its height fixes \(a\). For \(B,F\) the column likewise fixes one primitive component given the multipliers. A vertical rival using two new points is impossible. The sides have nonsquare squared lengths and the diagonal has horizontal extent greater than \(h\).

## Tests using at least two of the new letters

Take a legal word \(Z\). A raw triple is hit if it creates a forbidden configuration using at least two new black letters, the other black letters being original in \(Z\) outside the three columns. For owner triangles using exactly two new letters count all geometric triangles regardless of color. For three, omit the intended triangle, the only one possible. Its color will be correct in the editing family. Write \(H_x\) for the fraction hit.

I give a one-factor bound \(O(h^{-4\eta})\) for \(H_x\). This is a pointwise majorant by a sum of nonnegative terms requiring at most four additional original letters, of the stated total cost after paying \(3/h\) per such letter. Retain the indicator of original legality. In a block with fixed-factor margins use any supplied list \(S\) of at most \(h^{1+b}\) original letters consistent with legality. Require the [occupancy condition](owner_charge_occupancy.md#an-occupancy-estimate-for-one-factor-of-1) at \(x\), namely \(O(h^\eta R/h)\) points of \(S\) within \(100R\) on dyadic scales from \(h\) up to the block length. Thus \(O(h^{8\eta})\) are in \(I_x\), and \(O(h^{200\eta})\) in the larger neighborhood of radius \(T_*=h^{1+100\eta}\), even with constant enlargements. There will be one more exclusion for the common corner \(W\).

### Discarded triples

Each two candidate points lie together in at most \(O(h^{34\eta+o(1)})\) tilted rectangles. For \(B,F\) the coordinate gcd divides \(g^2+j^2\) by taking linear combinations with coefficients \((g,-j)\) and \((j,g)\). A primitive perpendicular has vertical step at least \(|B_x-F_x|/(g^2+j^2)\). For the other pairs the corresponding step is \(p\) or \(q\). Diagonals again cost divisor counts. All these rectangles lie within \(o(T_*)\) of \(x\), by the horizontal product bound for a side and the length for a diagonal.

Discard candidates with two of their points in a tilted rectangle with a third supplied point. Choose the supplied point in the larger neighborhood, a rectangle through it in \(h^{2+o(1)}\) ways by factoring the product of the vertical changes, then the candidate through a pair. This costs \(O(h^{2+200\eta+o(1)})\) triples. Also discard candidates with one of their points in a tilted rectangle with two supplied points. The [point count for pairs](owner_charge_occupancy.md#preliminary-estimates-and-discards) bounds the number of such points in \(I_x\) by
\[
      O\big(h^{1+400\eta+o(1)}+h^{2-96\eta+o(1)}\big).
\]
Indeed two local supplies give the first term. At span \(R\gg T_*\) put \(J_R=O(h^2/R)\), \(M_R=O(h^\eta R/h)\). A supplied near point and a distant point cost \(O(h^{8\eta} M_R J_R h^{o(1)})\) choices. Two distant points cost \(O(M_R J_R)\) pairs, each allowing \(O(1+h^{2+3\eta}/R)\) positions along a perpendicular within the horizontal range. Multiplication by the one-point multiplicity still leaves discarded fraction \(o(h^{-4\eta})\).

Discard mixed comparisons with at least two new points and all remaining points supplied. When the supplied points are within the larger neighborhood, choose one of them. The [one-point mixed bound](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation) gives \(h^{2+o(1)}\) shapes and the two new points then cost only divisor counts.

For the distant case write \(U'\) for the side, \(V'\) for the diameter and \(H'\) for twice the displacement of their midpoints. Then
\[
 U'\cdot H'=0,\qquad |U'|=|V'|,\qquad |U'_x H'_x|\le 2h^2.
\]
At span \(R\gg T_*\), if \(|U'_x|>2h\), both chords are long, with horizontal lengths of order \(R\) differing by \(O(h^2/R)\) by equal squared length. Thus the two groups at the ends have widths \(O(h^2/R)\), too small to hold two new points. The new points cannot be at opposite ends either. If \(|U'_x|\le2h\), the chords are separated by a horizontal distance of order \(R\) and \(|U'_x|=O(h^2/R)\). The new pair must form the diameter. There are \(O(M_R J_R)\) choices of the distant supplied side. Its midpoint perpendicular has primitive horizontal step \(\gg R/h\) since the doubled displacement of midpoints is integral with nonzero vertical coordinate \(O(h)\). A vertical side is impossible with singleton letters. The doubled midpoint of the near chord has \(O(1+h^{2+3\eta}/R)\) choices, its vector only divisor counts. Again the discarded fraction suffices.

### Remaining four-point and owner costs

An owner triangle using two new points costs \(O(h^{-1+34\eta+o(1)})\) after the remaining charge. The same bound works for hidden rectangles including those using three new points. With two new points and no supplied old letter a mixed comparison costs \(h^{-1+o(1)}\) by the [two-point bound](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation). Three fixed points leave boundedly many possibilities by the line-circle argument there. This handles three new points with one charge, or two new points with one local supply and one charge. For one distant supply the new pair is the diameter. Its norm leaves divisor counts of side vectors, each of which fixes the remaining letter given the supplied endpoint.

### Private points in two tilted rectangles

Let \(W'\) be the common point. Start with all cases except three new private points in the same rectangle. If one rectangle uses two new points, its third private point is unsupplied by the first discard, costing \(3/h\), and \(W'\) is local, within \(o(T_*)\). The second rectangle without any new point costs at most \(h^{300\eta+o(1)}\) at this \(W'\). With zero or one supply use \(h^{2+o(1)}\) shapes through a point or \(|S|h^{1+o(1)}\) through it and a supply, with three or two charges. With two local supplies use \(O(h^{400\eta})\) choices and one charge. With a distant supply use either a local short partner and a distant point, or two distant points within a short gap, costing \(O(h^{200\eta}|S|+ \sum_R M_R J_R)\) choices and one charge. Three supplies cost at most one since two different triangles claiming the same completion are forbidden. If instead the second rectangle uses one new point, its other two private points cannot both be supplied by the second discard. With one supplied use \(O(|S|)\) choices and one charge. With none use \(h^{1+o(1)}\) shapes and two charges. In all cases the first rectangle's \(O(h^{34\eta+o(1)})\) choices and its charge suffice.

If the rectangles use one new letter each, use the [two sums for \(N_P(W')\)](owner_charge_occupancy.md#costs-on-the-remaining-pairs) for either new point \(P\). This counts the rectangle through \(P,W'\) charging each unsupplied private point. At most one of the other two is supplied. Thus
\[
 \sum_{W'} N_P(W')\le h^{200\eta+o(1)},\qquad
 \sum_{|W'_x-x|\ge T_*/2}N_P(W')\le h^{8\eta+o(1)}.
\]
The first sum uses at most \(O(h^{200\eta})\) local supplies with one remaining charge, and \(O(M_R J_R h^{o(1)})\) choices per large scale for a distant supply. In the second a local supplied short partner must be within \(h\) of \(P\), costing \(O(h^{8\eta})\) choices. Neither sum needs both new points far apart.

For \(|W'_x-x|\ge T_*/2\), the pointwise bound \(N_P(W')\le h^{-100\eta+o(1)}\) follows from the primitive perpendicular or diagonal count and at least one charge. Multiply by the second sum for the other new point. Otherwise use the more distant of the two new points from \(W'\) horizontally. This distance is at least \(h^{1-3\eta}/32\), so every rectangle through the two specified points stays within \(O(T_*)\) by the horizontal product bound or diagonal length. Hence \(N_P(W')\le h^{-1+200\eta+o(1)}\) there, using the local supply count with one charge or the two-point count with two charges. Multiply by the first sum, allowing both choices of the more distant point.

### A second completion at the intended corner

With all three new private points in one rectangle, it remains to bound the number of heights \(a\) for which another triple claims \(W=(x,a)\). Here is the extra exclusion promised above. Ignore at most \(h^{.98}\) columns at which more than \(h^{.99}\) heights have a complete supplied triangle. To justify this count restrict first to \(x\)'s satisfying occupancy. At horizontal spans below \(h^{11/8}\), one point of the supplied triangle lies within \(h\) of \(x\) by the horizontal product bound. The other two are within \(2h^{11/8}\). This costs \(O(h^{3/4+3\eta})\) triples per \(x\). At larger spans the [weighted line count](owner_six_unary.md#counting-possible-completions) on all of \(S\) gives at most
\[
               O\big(h^{5/8}(|S|^{4/3}+|S|)\log h\big)<h^{1.96}
\]
triples over all \(x\). Indeed each long line has weight at most the number of signed short gaps since equal short vectors based on the line would hide a rectangle. This proves the exclusion.

With incomplete supplied triangles at \(W\), sum the costs over **all** possible heights. With no supplies there are \(h^{3+o(1)}\) choices and three charges. With one supply near \(x\) on the short pair, choose it within \(h\) and then the long horizontal change, costing \(O(h^\eta h^{2+o(1)})\) before two charges. With one supply in the other pair choose it and the short gap in \(O(M_R J_R)\) ways per scale. Here use \(R=h,J_R=O(h)\) for spans below \(2h\). The height of the supply fixes vertical translation after factoring the horizontal product. With two supplies use \(O(h^\eta |S|)\) choices if one is on the short pair with \(W\), and \(O(M_R J_R)\) per scale otherwise. The columns of the two supplies and \(x\) give the fourth column up to roles. The vertical changes then cost divisor counts and one charge remains. Thus the cost summed over \(a\) is \(O(h^{2\eta+o(1)})\) for the incomplete cases. Since each \(a\) has the same number of raw candidates, the resulting fraction, including the complete cases, is \(O(h^{-.01})\). This finishes the factor bound.

## Exceptional words

Use the [larger records](owner_planting.md#records-for-the-intermediate-words) for all words reached during editing. In addition to the [one-letter estimate](owner_planting.md#a-letter-chosen-at-one-column), require these two conclusions on every \(h^{1-\sigma}\)-separated list, apart from \(O_h(1)\) centers at the ends.

* At most \(O(n h^{-1+\sigma-b/4}+n h^{-1-\eta/3})\) centers have \(H_x>h^{-\eta}\).
* At most \(O(n h^{-1-.0001})\) centers have more than \(h^{1.2}\) raw triples with at least two endpoint letters already present.

Each assertion costs at most \(\lambda_Q^n\exp(-nh^{-1+b/10})\) exceptional words with the larger records, for large \(h\) and then large \(n\).

For the first assertion work on blocks of length \(L\) with \(10L\) margins under any independent product of atom bound \(3/h\). Fix a separated list of size \(O(h^{1+\sigma})\). At every prefix of at most \(h^{1+b}\) supplies, occupancy fails at only \(O(h^{1+b+\sigma-\eta}\log h)\) list sites by double counting. With the further \(h^{.98}\) exceptions this is \(o(h^{1-\eta/3})\). On legality and at least \(h^{1-\eta/3}\) failures multiply the indicator by
\[
                2h^{-1+\eta/3+\eta}\sum_{x\ \mathrm{remaining}} H_x .
\]
This is at least one as a multiplier on the event. Expand a single factor, retaining the event, paying the independent atoms of newly required original points, and recompute all exceptions. Its summed cost is \(O(h^{\sigma+\eta/3+\eta-4\eta})\). Iterate \(\lfloor h^{1+b}/4\rfloor\) times. This gives probability \(\exp(-\Omega_\eta(h^{1+b}\log h))\), including the choice of the separated list.

For the second assertion use \(h^{1+.001}\) supplies and exclude centers with more than \(h^{.01}\) supplies on \(I_x\). The loss is \(O(h^{1+.001+3\eta+\sigma-.01})\) by spacing. For each other center the expected cost of the count of raw triples with two specified matches, summed over the choices of those two roles, is at most
\[
 O(h\log^2 h+h^{.01}h^{1+34\eta}/h+h^{.02+o(1)}).
\]
Use the total, one-point and two-point bounds respectively with two, one or zero fresh charges. On \(h^{.999}\) failures use the sum over remaining centers multiplied by \(2h^{-.999-1.2}\), with total cost \(O(h^{-.18})\). Iterating \(\lfloor h^{1+.001}/2\rfloor\) times gives the analogous probability bound with exponent \(1+.001\).

For either assertion with supply exponent \(1+t\), a fraction \(h^{-t/4}\) of failing blocks gives \(\gg nh^{-2-t/4}\) disjoint enlarged failures. The product bound after choosing these blocks beats the record cost as in the [pair calculation](owner_planting.md#the-extra-tests-when-two-letters-are-planted). Counting every separated site in failing blocks gives the stated global losses. The stronger second estimate permits discarding the neighbors of its failed centers too.

## Increasing the number of matches

Put \(A=\{i:Y_i\ne Y'_i\}\). Make the initial removals of [the pair proof](owner_planting.md), including centers with more than \(h^{8\eta}\) sites of \(A\) on \(I_x\). They leave a set \(X\) of size \(s=\lfloor cn/(2hL_2)\rfloor\) or \(s=s_*\), respectively. Record \(A\), its old letters, \(X\) and the chosen local phases. Start editing at \(Y'\). Never change a site of \(A\).

Use the raw triples for which \(W\) is ordinary of color \(T_x(x)\) and the three black letters are ordinary at columns outside \(A\) with current actual colors agreeing with \(T_x\). All three assigned bits are correct because both legs have coordinates divisible by four. Ordinariness concerns the proposed heights only. Of the current endpoint letters only their actual colors enter this definition. The family is unchanged throughout the edits. Each center has \(\gg_\eta h^3\log^2 h\) triples. For every direction a forbidden column removes at most one multiplier given the other, against \(\gg h^{14\eta}\) choices in each range. At most \(2h^{8\eta}\) columns are lost and each surviving shape has \(\gg h\) ordinary choices of the shift. No triple matches at the start, since it would also match in \(Y\), forcing the opposite of the old color at \(x\).

Take a current word outside the three exceptional sets with \(j_0\le s\log^2 h\) matching triples. Drop the centers failing the hit estimate and those within \(30h^{1+3\eta}\) of any center failing the two-match estimate. This costs \(o_h(s)+O_h(1)\) centers by separation and the displayed losses. Drop the hits. Also discard individually blocked endpoints. A point belongs to \(O(h^{1+38\eta})\) candidates across the family by spacing. The one-letter estimate thus costs at most
\[
 O\big(h^{1+38\eta}n(h^{1-\nu/5}+h^{1-e/5})\big)=o_h(s h^3)
\]
triples. The surviving assignments are legal since actual colors do not change and the owner test at \(W\) passes by (1).

Avoid all columns of current matches, costing \(O(j_0h^{2+38\eta})\) triples. At each remaining center \(x\) avoid creating any other match with one or two newly assigned letters. Include the candidate itself in these restrictions if one or two of its letters are already present. Only \(O(h^{3\eta+\sigma})\) centers can overlap.

1. With one assigned point the other match needs two old letters. At each overlapping center, including \(x\), at most \(h^{1.2}\) raw triples already have two matches. For each, the prescribed point occurs in \(O(h^{1+34\eta})\) candidates at \(x\).
2. With two assigned points the other match needs one old letter. Each overlapping center has \(O(h^{1+3\eta})\) possible old points of the word, each in \(O(h^{1+34\eta})\) triples. Its two outstanding points fix a candidate at \(x\) up to divisor counts.

These losses total \(o(h^3)\) per center. A match using all three assigned points is unique since the triple determines its completion. Thus every surviving edit changes exactly three letters and increases the match count by exactly one.

Each word below this cutoff has at least \(c_3 s h^3\log^2 h\) such edits unless exceptional. A word at level \(j_0+1\) has at most \((j_0+1)h^3\) incoming edits for the fixed description, by specifying the last match and restoring the letters. Applying the [backwards count](owner_planting.md#counting-backwards) through \(\lfloor c_4s\log^2 h\rfloor\) levels with \(0<c_4<\min(1,c_3/2)\) now proves (2) and (3). The number of descriptions is unchanged and the three exceptional terms at each level have the same bound as before.

## Consequence for both kinds of error

Use the [source alternative](owner_source_alternative.md) with the definition of error enlarged to
\[
            c_0(Y_v)\ne T(v)\quad\hbox{or}\quad \pi(Y_v)\ne T(v).
\]
The same two owner obstructions suffice, at the same spacing and count thresholds. Indeed the geometric and vertical estimates there are unchanged. At an actual-only error without either obstruction the ordinary alternatives of reference phase are individually legal after the same discards. Every such substitution corrects the actual color. Use the [simultaneous changes](owner_individual_changes.md#allowing-the-actual-color-to-change) with just those lists and apply (3). For a set containing both types take the more numerous type and halve the counting threshold. The pair proof still applies to all reference errors.

This extension charges sites that can be corrected. It leaves open the case where the rest of the word forces the original actual color through an unchanged triangle.
