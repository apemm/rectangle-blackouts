# Inserting the double after the two rows have been cleared

13 December 2026

In the [lattice construction](owner_lift_return.md), a column residue far from the special offsets has just the two extreme rows available as fillers. We can use these residues for an insertion. The useful choice near the new residue is row one to the left of the double and row \(h\) to the right. Thus all points near the new residue form a chain, even though the rows at the special offsets can vary.

## The statement

Use the [lattice construction](owner_lift_return.md) with \(J=32\cdot43\), \(H_j=10^8\cdot100^j\), \(h=Np+1\), \(Y(n)=1+pn\), and
\[
       p>100N^2,\qquad N=4A+1,\qquad A=400\cdot43H_J.
\]
The index of a point means its \(n\), and its offset is its column modulo \(p\). Distances between offsets are circular modulo \(p\). The cut has \(\pi(Y(n))=n\bmod 2\). Put \(L=2(1+\lfloor(h-1)^2/4\rfloor)\).

Start with a legal singleton word with the full remote owners of the cut. At each special offset all indices are in
\[
                        [A-44H_J,A+44H_J]
\]
and have one parity, which can depend on the offset. All other offsets are background and use only indices \(0,N\). Take
\[
                      \alpha=A+a,\qquad \beta=A+b,\qquad -2\le a\le86,\quad a\text{ even},\quad b=121.
\]
On the insertion interval the intended index at offset zero is \(A+z_t\) with \(z_t\) even in \([-100,100]\) and \(z_t\ne a\). At offset one take \(A+1121\), and at the other special offsets use the indices as in the lattice construction. Legality of the changes at the special offsets is a separate hypothesis. The proof works for any two indices \(\alpha,\beta\) in \([A-10^5,A+10^5]\) of opposite parity, so also for \(A,A+21\) if those two indices have been cleared.

Choose \(x\) with offset \(c_*\) at distance more than \(2N^2\) from every special offset. This is possible with the offsets in the construction, all of which are between 0 and \(R\ll N^2\), by taking \(c_*=3N^2+R\bmod p\). Suppose neither \(\alpha\) nor \(\beta\) occurs in \([x-2L,x+2L]\). Set
\[
               D=\{c:\operatorname{dist}(c,c_*)\le N^2\}.
\]
At columns of offsets in \(D\) in this interval, put index 0 to the left of \(x\), index \(N\) to its right, and the double \(Y(\alpha),Y(\beta)\) at \(x\). Make no other changes.

**Claim.** This gives a legal insertion with the owner of the pair \(\{Y(\alpha),Y(\beta)\}\) now at \(x\). All other owners stay remote. In particular, if the initial word returns to its old states on both sides, the adjustment of the extreme rows and the insertion do not change those states outside their finite support and the memory of the tests.

## The local comparisons

Use the [relative obstructions](segment_width.md#relative-obstructions). A tilted rectangle has span at most \(L/2\), and a comparison of two intersecting tilted rectangles has span at most \(L\). Thus any such local test involving \(x\) lies inside the cleared interval. We also check tests meeting changed extreme rows even when they do not involve \(x\).

The row graph of owners has each pair just once and is bipartite. Hence there is no repeated pair or triangle of owners, which excludes the axis comparisons. For a single shared corner of a tilted and an axis rectangle the test is that the missing corner of a black tilted triple has no black point at its column joined to it by an owner edge. For two shared corners we must check vertical alternatives and the side versus diagonal comparison below, which includes horizontal and oblique shared segments. Two sides in the same class or two diagonals in the same class already give a hidden rectangle. A hidden axis rectangle would repeat a pair, and a hidden tilted rectangle would give a tilted triple. We will show that all the old tilted triples with fourth point in the strip are unchanged and that no new one is made. This also gives the test for two tilted rectangles sharing just one corner.

We use one elementary fact about a chain, a set totally ordered by the coordinatewise order. A tilted right angle in a chain is impossible since both nonaxial legs point along vectors with coordinates of like sign, up to reversal. For a mixed comparison let \(U=B'-A'\), \(V=D'-C'\) be the private side and the private diameter, and put \(J'=C'+D'-A'-B'\). The necessary conditions are
\[
             |U|=|V|,\qquad U\cdot J'=0,\qquad
             J'\ne0,\qquad V\ne\pm U.                           \tag{1}
\]
Indeed the common segment is a translate of \(U\) by \(J'/2\) with midpoint that of \(V\). If the four private points belong to a chain, orient both vectors with nonnegative coordinates. Then \(U-V\) has strictly opposite signs in its coordinates, and \(J'\) has weakly opposite signs. One of \(J'\pm(U-V)\) has strictly opposite signs. These two vectors are \(2(D'-B')\) and \(2(C'-A')\) in some order, a contradiction.

### Vertical alternatives

A nonvertical black chord with an extreme endpoint admits no vertical alternative in the strip. The length would exceed the vertical change, putting a vertical endpoint outside the strip. So a new case must use the double and a special point. The vertical change is a nonzero multiple of \(p\) because the two rows have been cleared. The positive horizontal span \(k\) is prime to \(p\). An integral length \(\ell\le Np\) would force \(p^2\) to divide one of the two positive factors \(\ell-k,\ell+k\), since \(p\nmid 2k\). Both are smaller than \(p^2\).

### Tilted triples

A nonaxial leg between the two extremes prevents completion in the strip. Indeed, going along the other leg would shift both extremes by the same nonzero vertical change. At a turn the product of the two horizontal changes is divisible by \(p^2\). If both are multiples of \(p\), all points including the fourth have one offset. At an affected background offset other than \(c_*\), a nonzero vertical change would traverse the strip. At \(c_*\) any triple using the double belongs to the chain of altered columns, and every other triple there uses only the extremes.

Otherwise one leg has horizontal change divisible by \(p^2\), and the other has horizontal change of magnitude at most \(N^2\) by perpendicularity. The first leg stays on one offset. If this is special, the entire rectangle avoids \(D\) by the distance assumption. If it is background, its nonzero vertical change must involve the double. Its offset is \(c_*\), so the whole rectangle uses offsets in \(D\), again giving a chain for the black triple.

This proves both assertions needed about triples. No old triple with fourth point in the strip could have met \(D\), even in its fourth column, and no such triple now meets \(D\). In particular the new local owner at \(x\) cannot conflict with a tilted triple there. Elsewhere the remote edge test already included its pair.

### Mixed comparisons on single offsets

First let \(p\mid U_x\), allowing \(U_x=0\). By (1) also \(p\mid V_x\), so each chord stays at one offset. Consider a comparison meeting a changed point. If the two offsets agree, then the changed background offset uses just the two extreme rows or else one chord uses the double. In the latter case the private points lie in the chain at \(c_*\). With only extremes the possible vertical magnitudes are zero and \(Np\). They must have the same parity since the midpoint sums of the two chords agree modulo two in each coordinate, as \(J'\) is twice an integral translation. Thus either both are horizontal or both traverse the strip. In the latter case \(J'_y=0\) and \(U_x\ne0\) imply \(J'_x=0\).

Suppose the offsets differ. If \(U_x=0\), the chord \(U\) is the double itself. Then \(J'_y=0\) forces the index sum on \(V\) to be \(\alpha+\beta\), which is odd. At a special offset the sum is even and at another background offset it is \(0,N\) or \(2N\), all different from \(\alpha+\beta\).

Otherwise, for unequal vertical magnitudes write \(m=U_x/p,\ n=V_x/p\). Then
\[
                         0<|(m-n)(m+n)|\le N^2 .
\]
Both factors have magnitude at most \(N^2\), so \(0<|m|<p\). Perpendicularity and \(p\mid J'_y\) give \(p\mid J'_x\). The latter is twice the offset difference modulo \(p\), which is impossible.

For equal nonzero vertical magnitudes a comparison using a chord between extremes would force both chords to traverse the strip, already excluded. A chord using the double has vertical magnitude divided by \(p\) in
\[
                         \{\alpha,\beta,N-\alpha,N-\beta,|\alpha-\beta|\}.
\]
The first four are larger than \(88H_J\) and smaller than \(N\). The last is odd and smaller than \(N\). None occurs at another offset, where special differences are even and at most \(88H_J\), and background differences are zero or \(N\) in magnitude. Two horizontal chords are parallel. This finishes the case, including a vertical private diameter.

### Mixed comparisons between offsets

Suppose \(p\nmid U_x\). Orient \(V\) so \(p^2\mid U_x-V_x\), possible since the squared horizontal spans are congruent modulo \(p^2\) and prime to \(p\). Perpendicularity gives \(p^2\mid J'_x\). Thus \(A',C'\) agree in offset and \(B',D'\) agree in another offset.

For equal vertical magnitudes the orientation gives \(U_x=V_x\) and \(V_y=-U_y\ne0\). Hence
\[
                       A'_y+C'_y=B'_y+D'_y .
\]
If a point of the double occurs, the index sum on its offset is \(\alpha,\beta,N+\alpha,N+\beta\) or \(\alpha+\beta\). The last possibility allows both black points at \(x\) in the sum. In fact the private points are distinct in a side versus diameter comparison of two different rectangles. The first four sums are far from the special interval \([2A-88H_J,2A+88H_J]\), and the last is odd. No such sum is \(0,N\) or \(2N\). If only a changed extreme occurs, the index sum on its offset belongs to \(\{0,N,2N\}\), again disjoint from the special interval. Two background pairs without the double can give only two full-height nonhorizontal chords, already excluded.

For unequal vertical magnitudes,
\[
            0<|(U_x-V_x)(U_x+V_x)|\le N^2p^2 .
\]
The first factor has magnitude at least \(p^2\), so \(|U_x+V_x|\le N^2\) and \(|U_x|\ge(p^2-N^2)/2\). Perpendicularity yields
\[
                  |J'_x|\le 2N^2p^2/|U_x|<p^2 .
\]
Thus \(J'_x=0\) and \(U_y=0\) by (1). This is precisely the case where an axis rectangle can compete with a tilted one.

If there is no point of the double in the comparison, one of the matched offsets is a background offset containing a changed point. Since \(U\) is horizontal, both offsets have to be background. Consequently \(V\) traverses the strip, contrary to the required agreement of vertical parities. If the double occurs, \(U\) cannot use it since its two rows are absent elsewhere. Therefore \(V\) joins the double to another offset.

Translate the columns so that \(x=0\) and reverse both vectors if needed so that \(C'\) is at 0. Write \(d\) for the column of \(D'\). The columns of \(A',B'\) are then \(t,d-t\) since the midpoint columns agree. We have \(p^2\mid t\) from \(p^2\mid U_x-V_x\), and
\[
                  4t(t-d)=p^2\Delta^2,\qquad
                         \Delta=V_y/p\ne0 .
\]
It follows that \(t-d\) has the same sign as \(t\) and magnitude at most \(N^2/4\). The two columns \(t,d-t\) are on opposite sides of the double and both have offsets in \(D\). Since they are within the cleared interval, they carry opposite extremes. This contradicts \(U_y=0\) and completes the proof.

The last step explains the choice of different extreme rows on the two sides. For example, take the allowed case \(a=0\) and put \(n=\alpha=A\). With a constant low row near the double, the chord joining the point of index \(n\) to a low point at displacement \(3np/4\) has length \(5np/4\). Two low points at displacements \(-np/4,np\) give a horizontal side with the same length and midpoint column. Translating that side to row \(Y(n/2)\) gives a valid common segment, so this constant choice would fail.
