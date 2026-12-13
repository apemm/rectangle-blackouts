# A sparse insertion theorem with no bound on the number of rows

13 December 2026

For even height the [insertion proof using the two extreme rows](owner_lift_unrestricted.md) can be made independent of the number of different old heights. I use the span to split the geometric tests. In a short interval containing too many old points it is cheaper to keep the whole interval. At a long span I count one horizontal length or use proximity to a fixed letter. Neither step needs uniform spacing of the old points.

## Theorem

Write \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). Let a legal singleton word with the full owners of a two-part row cut have \(M\) letters strictly between rows 1 and \(h\) in
\[
                             I=[v-3L,v+3L].
\]
Call these \(M\) letters the interior points. Suppose \(h\) is even, and let \(\{a,b\}\) be a cross pair neither of whose nonextreme rows occurs in \([v-2L,v+2L]\). The two extreme rows may occur without restriction.

For every \(\epsilon>0\), at all but
\[
                          O_\epsilon(Mh^{2/3+\epsilon})          \tag{1}
\]
sites \(x\in[v-L,v+L]\) one may insert the double \(\{a,b\}\) while leaving every interior point unchanged. All other changes are between rows 1 and \(h\) in \([v-2L,v+2L]\). Thus \(M\le h^{4/3-\delta}\), for any fixed \(\delta>0\), suffices for insertion at a fraction tending to one. There is no bound on the number of distinct heights and no spacing hypothesis.

Only relative tests with full owners are used. If the original word is a part of a path in one recurrent component with complete histories unchanged before and after the middle interval, this gives the corresponding label on a return. In particular if \(C\) contains, for each pair, some such block with its two rows absent as required and \(M\le h^{4/3-\delta}\), all its insertion factors are positive. The blocks may depend on the pair.

## What has to be protected

Use the three kinds of shapes of [the earlier proof](owner_lift_unrestricted.md#the-possible-relative-columns). The letters in a shape are either fixed interior points, in roles called old below, or have rows chosen from \(B=\{1,h,a,b\}\). Call the latter roles free. Overcounting is harmless. Protect the \(M\) old columns. In addition protect the following columns for shapes with at least one old role.

* For a tilted triple, protect the columns of the three black points and the column of the fourth point.
* For a nonvertical diameter with vertical alternative and nonzero vertical change, protect the two black columns if there is a free role.
* For a mixed comparison with nonvertical private side, protect the four private columns if there is a free role. The other chord, the private diameter, may be vertical.

Only shapes within the block need consideration. Two free roles can be in one column. A prescribed old role always gives an actual point, including its column and height. There is no requirement that the free roles already have the indicated heights.

Let \(G\) be the set of protected columns. I claim
\[
                              |G|\le M h^{2/3+o(1)}.            \tag{2}
\]
Throughout, \(h^{o(1)}\) includes constants and any fixed number of applications of the elementary divisor bound, uniformly on positive integers \(O(h^4)\). I use the following counts.

1. Fixing all the heights of a shape and one column leaves \(h^{o(1)}\) choices, by the three factorizations of the earlier proof. For a mixed comparison with private side \(U\), private diameter \(V\) and twice the displacement of their midpoints \(J\), these use
   \[
                 |U|=|V|,\qquad U\cdot J=0,\qquad
                         U_x\ne0,\quad J\ne0,\quad V\ne\pm U.
   \]
   If the difference of the squared vertical changes vanishes, factor \(U_xJ_x=-U_yJ_y\ne0\).
2. A vector with the length of a specified nonzero chord has \(h^{o(1)}\) possibilities by the sum of two squares bound. For example its Gaussian integer divides the squared length, so counting divisors in the Gaussian integers gives this bound. Each rational prime has at most two nonassociate prime divisors there and their exponents are at most twice its rational exponent.
3. In a tilted triple with three old roles, fix the hypotenuse of its right angle. The turn doubled minus the sum of the hypotenuse endpoints has the length of that hypotenuse. Thus two specified points in the correct roles leave \(h^{o(1)}\) possibilities. This case is needed when only the fourth column changes.
4. In a mixed comparison with three old roles, one chord has both ends old. Given it, choose the vector of the other chord by item 2. One height on that chord belongs to \(B\), so both heights and \(J_y\) are fixed up to bounded choices. Then \(U_x\ne0\) fixes \(J_x\), and the positions follow, whether the known chord was the side or the diameter.

In particular shapes with one old role cost only \(Mh^{o(1)}\) columns by item 1. This includes the only diameter test that needs further consideration.

## Short spans

Take \(D=\lceil h^{4/3}\rceil,\ R=\lceil h^{2/3}\rceil\). For a triple include its fourth column in measuring span, and for a mixed comparison use the four private points. For spans at most \(D\), use consecutive bins of length \(D\), with the two adjoining bins included in each enlarged bin. Any such shape with an old point in the central bin is in the enlarged bin.

If an enlarged bin has more than \(R\) old points, protect it in full. This costs \(O(DM/R)\) by bounded overlap. In all other enlarged bins together there are \(O(MR)\) pairs to consider. With two old roles use item 1 for a chosen pair, assigning the remaining black heights from \(B\). With three old roles choose the old pair in item 3 or 4. All the columns cost \(O(DM/R)+MRh^{o(1)}\).

## Long spans

Protect the columns within \(100R\) of every old point, at cost \(O(MR)\). The remaining long shapes have span \(\Delta>D\). Treat only shapes with two or more old roles.

In a tilted rectangle the product of the absolute horizontal leg lengths is at most \(h^2\). One is at least \(\Delta/2\), so the four points split into two pairs of horizontal widths at most \(2R\). If each pair contains an old point we have already protected every column. Otherwise both old points belong to one pair. There are \(O(MR)\) choices for this pair because old columns are distinct. The last black height is from \(B\). Apply item 1.

For a mixed comparison orient the chords to the right, using either orientation for a vertical diameter. If \(U_x\ge\Delta/5\), then
\[
       |U_x-V_x|\le 5h^2/\Delta,\qquad |J_x|\le10h^2/\Delta .
\]
The first bound follows from norm equality, the second from perpendicularity. Taking sums and differences shows that corresponding endpoints of the two chords form two pairs of horizontal widths at most \(8R\). As for a tilted rectangle, either all columns are already protected, or there are just two old roles in the same pair. The latter give \(O(MR)\) choices followed by item 1.

It remains that \(U_x<\Delta/5\). Then \(V_x\le U_x+h<\Delta/4\) for large \(h\). Subtracting the two half-widths from \(\Delta\) gives a lower bound on the horizontal separation of the midpoints, so \(|J_x|\ge\Delta\) and
\[
                    1\le U_x\le 2h^2/\Delta\le2R.
\]
Here the diameter can be much wider than the side. Use the following alternatives.

* If both side endpoints are old, there are \(O(MR)\) choices for the side. The diameter has a free role. Choose its vector by item 2 and a free height from \(B\). Then \(J_y\) and \(J_x\) determine its position.
* If one side endpoint is old, its partner is already within \(2R\) of an old point. If the diameter is entirely old, all four columns are protected. Otherwise choose the old side endpoint, the signed side width and the free side height, with \(O(MR)\) choices. The diameter again has a free role, so the preceding argument applies.
* If neither side endpoint is old, both diameter endpoints are old. Choose the side width and the two free heights with \(O(R)\) choices. Choose the diameter vector by item 2 and anchor one of its endpoints at an old point in \(M\) ways. This fixes the whole diameter. Again \(J_y\) and then \(J_x\) determine the side.

These counts prove (2). Merely using the bound \(V_x=O(h)\) to choose an old pair on the diameter would lose the saving in the last case.

## Insertion

Use the [second protection and chain argument](owner_lift_unrestricted.md#two-sets-of-protected-columns). For each site of \(G\), take all three shapes through that site as a **black** role, using only \(B\) for all black heights. Include their columns as well as \(G\) in \(G'\). Item 1 gives \(|G'|\le Mh^{2/3+o(1)}\). Choose \(x\) outside \(G'\). In the middle \(4L+1\) columns keep \(G\), and elsewhere in that interval use row one to the left of \(x\), the double at \(x\) and row \(h\) to its right.

Indeed no shape touching an old point can newly fail. In particular the fourth column of an old tilted triple was protected before the second enlargement. A new vertical alternative involving an old interior point and the double would have nonzero vertical change by the absence condition. A nonvertical chord touching an extreme cannot admit a vertical alternative. The only remaining geometric tests have black rows in \(B\). On the extremes alone a tilted triple cannot complete in the strip, and a horizontal chord cannot compete with a full-height chord by parity since \(h\) is even. Any remaining test involving \(x\) has no protected black point by the choice of \(x\), so its black points lie in the chain. This excludes tilted triples and mixed comparisons as in the earlier proof. The full owners handle the axis comparisons throughout. The power in (1) follows.

This is a statement about the actual interior points of a word. Using just the size of an exposed list in place of \(M\) would drop conditions contributed by other letters. In particular a high-rate path does not yet have the required sparse block by the projection estimates alone.
