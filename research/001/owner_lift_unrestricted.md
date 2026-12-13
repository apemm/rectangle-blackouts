# Inserting any missing pair when most columns use the extremes

13 December 2026

The [insertion on lattice rows](owner_lift_double.md) has a version that does not require lattice rows at all. A fixed set of heights allows very few relative positions for a tilted triple or a side competing with a diameter. This lets us leave a small set of columns untouched and use the two extremes everywhere else.

## Statement

Take a legal singleton word on the strip \([1,h]\) with **even** height and the full remote owners of a two-part row cut. As usual let
\[
               W=1+\lfloor(h-1)^2/4\rfloor,\qquad L=2W .
\]
In a block \([v-3L,v+3L]\) suppose there are \(M\) points strictly between the extreme rows, using \(d\) distinct rows. Fix \(\delta>0\) and suppose
\[
                              M(d+1)^2\le h^{2-\delta}.           \tag{1}
\]
Take any cross pair \(\{a,b\}\) such that neither of its **nonextreme** rows occurs in \([v-2L,v+2L]\). Either extreme row may occur as often as desired.

**Proposition.** For all sufficiently large \(h\), at all but \(O_\delta(h^{2-\delta/2})\) choices of \(x\) in \([v-L,v+L]\), the pair can be inserted at \(x\). Its owner is then at \(x\), with the other owners still remote. Apart from the double, the only permitted changes we need are switches between rows one and \(h\) in \([v-2L,v+2L]\). In particular the singleton word on both sides can remain unchanged, as can every old nonextreme point. The exceptional choices of \(x\) may depend on the pair.

For the [full singleton example](owner_first_lift.md), \(M=O(h)\) and \(d=O(1)\), uniformly over blocks. Indeed there are a fixed number of special residues modulo \(p\asymp h\), each using a fixed number of indices. Thus the proposition permits every cross pair except possibly those meeting one of the \(O(1)\) occupied interior rows. This leaves only \(O(h)\) pairs unaccounted for. In particular all pairs of nonlattice rows are covered, and so is a pair with one lattice row and one nonlattice row whenever the lattice row is absent or extreme. The statement applies again after any legal adjustment clearing the relevant rows, provided (1) still holds. It does not give such an adjustment for an arbitrary occupied row or show that a leading component has blocks satisfying (1).

## The possible relative columns

A shape in the following list specifies its black points by rows and relative columns, up to horizontal translation. It records the fourth column of a triple as well. For each fixed assignment of the black rows to the named roles of one shape, the number of possible relative column lists is
\[
                              O_\epsilon(h^\epsilon)              \tag{2}
\]
for every \(\epsilon>0\), uniformly in the assignment. We use the elementary divisor bound for nonzero integers of magnitude \(O(h^2)\). For example, to bound the number of divisors of \(n\) by \(O_\gamma(n^\gamma)\), use \(j+1\le 2^j\le p^{\gamma j}\) for all sufficiently large primes \(p\) with \(p^j\Vert n\). The finite product of \(\sup_{j\ge0}(j+1)/p^{\gamma j}\) over the remaining primes is finite.

1. **A tilted triple.** Given the turn and its two neighbors, the signed horizontal changes \(k,l\) satisfy \(kl=-rs\) for their nonzero vertical changes \(r,s\). This gives (2), including the fourth column at displacement \(k+l\) from the turn.
2. **A nonvertical diameter with a vertical alternative and nonzero vertical change.** Write \(k>0\) for its horizontal span and \(r\ne0\) for the vertical change. Its integral length \(\ell\) satisfies \((\ell-k)(\ell+k)=r^2\). Either sign of the horizontal displacement is allowed. The restriction to \(r\ne0\) is important.
3. **A side against a diameter, with the private side nonvertical.** Write \(U=B-A\) for the private side, \(V=D-C\) for the private diameter and \(J=C+D-A-B\). The common segment is the translate of \(U\) by \(J/2\) at the midpoint of \(V\). Consequently
\[
       |U|=|V|,\qquad U_x\ne0,\qquad U\cdot J=0,\qquad
                       J\ne0,\qquad V\ne\pm U .
\]
The row assignment fixes \(U_y,V_y,J_y\). If \(V_y^2-U_y^2\ne0\), factor
\[
                 (U_x-V_x)(U_x+V_x)=V_y^2-U_y^2 .
\]
For each possibility \(J_x\) is determined by perpendicularity. Otherwise \(V_x=\pm U_x\) and \(U_y\ne0\), since two horizontal chords would be parallel. Also \(J_y\ne0\), since \(J_y=0\) would force \(J_x=0\). Hence
\[
                           U_x J_x=-U_y J_y\ne0 ,
\]
which again gives (2). Knowing \(U_x,V_x,J_x\) determines the four columns up to translation. In particular, this count allows both points at the new column to be private endpoints in different chords. It also allows a horizontal private side or a vertical private diameter.

These are the only shapes needed for the protection argument. The other tests will be checked directly.

## Two sets of protected columns

For each old nonextreme point of the block, assign it in turn to each black role of each shape. Assign the other black rows arbitrarily from the \(d\) old interior rows and the four rows \(1,h,a,b\). For shape 3 require at least one other black role to use one of \(1,h,a,b\). This loses no test with a changed private point. Thus at most two rows are freely chosen from the old interior rows, including in a triple for which only the fourth column changes. For each possible list of relative columns, mark every column on the list, including the fourth column for a triple. This step ignores the actual letters in the other columns. Let \(G\) consist of the marked columns and the \(M\) starting columns. By (2),
\[
                        |G|\ll_\epsilon M(d+1)^2h^\epsilon .
\]
If a shape involving an old nonextreme black point could be affected by a change, every column on its list is protected, even if it uses a proposed new row elsewhere.

For each column of \(G\), repeat the marking operation using just the rows \(1,h,a,b\) in **all** black roles. That column can play any black role of the shape. Let \(G'\) be the union of \(G\) and the newly marked columns. Then
\[
             |G'|\ll_\epsilon M(d+1)^2 h^{2\epsilon}
                        \ll_\delta h^{2-\delta/2}
\]
on taking \(\epsilon=\delta/4\). A shape on just these four rows cannot have a black point in a column of \(G\) and another at \(x\notin G'\).

Take \(x\in[v-L,v+L]\setminus G'\). Leave every column of \(G\) and every column outside \([v-2L,v+2L]\) unchanged. At the remaining columns put row one on the left of \(x\), the double at \(x\), and row \(h\) on the right. All points in these remaining columns form a chain in the coordinatewise order.

## Verification

We use the [relative obstruction tests](segment_width.md#relative-obstructions). Each local configuration involving a changed column lies in \([v-3L,v+3L]\) since its span is at most \(L\). If it uses \(x\) it lies in \([v-2L,v+2L]\). A possible remote vertical side is always treated through the row graph, without imposing any distance bound on its owner.

The axis tests hold since the bipartite graph has each pair once, including the pair now at \(x\). In particular there is neither a repeated pair nor a triangle with three owners.

A nonvertical black diameter with a vertical alternative cannot have an extreme endpoint. Its length would exceed its vertical change and one of the proposed endpoints would be outside the strip. Thus the only new possibility uses a point at \(x\) and an old interior point in another column. Their vertical change is nonzero by the absence condition on \(a,b\). This is shape 2, which would put \(x\) in \(G\). Old diameters are already tested against all owners, including the pair just inserted. This accounts for the vertical private side omitted from shape 3.

Every tilted triple involving an old nonextreme point, together with its fourth column, lies in \(G\) whenever it meets the modified part of the block. Thus these triples and the singleton colors at their fourth columns are unchanged. A tilted triple on just the extreme rows cannot be completed in the strip, since shifting a full-height leg by the other leg sends an endpoint out. A remaining new triple must therefore use \(x\). It cannot have a black point in \(G\) by the definition of \(G'\), and all its black points then lie in the chain. A tilted right angle in a chain is impossible since, up to signs, its legs have both coordinates positive. Consequently no new tilt is created. This preserves uniqueness and whiteness of the fourth points, the one-corner tests with the axis owners, and the absence of hidden tilted rectangles.

It remains to exclude a new side against a diameter. A configuration of shape 3 involving an old interior point cannot have any changed point by the definition of \(G\). On just the two extreme rows the two vertical chord changes have equal parity since \(J/2\) is integral. The only magnitudes are zero and the odd number \(h-1\), so they agree. If both chords are horizontal they are parallel, and if both traverse the strip then \(J_y=0\), forcing \(J=0\). This is where we use even height.

A configuration using \(x\) and no old interior point has rows from \(1,h,a,b\), so \(G'\) excludes any protected black point. All private points are then in the chain. Orient both \(U,V\) with nonnegative coordinates. Equal lengths and \(V\ne\pm U\) imply \(U-V\) has strictly opposite coordinate signs. The coordinates of \(J\) have weakly opposite signs by perpendicularity. One of \(J\pm(U-V)\), which are the two vectors \(2(C-A)\) and \(2(D-B)\), has strictly opposite signs. This is impossible in the chain.

Two competing sides in the same class or two competing diameters in the same class would give a hidden rectangle, already excluded. This completes the local tests and proves the proposition.
