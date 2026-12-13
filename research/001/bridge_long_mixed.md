# The remaining mixed tests at a cut

12 December 2026

**Theorem.** The proposition of [Choosing many cuts](bridge_cut_dispersion.md) holds with *all* its mixed tests, dropping the condition on \(|U_x|\) at large spans. Thus every ordinary four-point test can be included at once.

I use the same notation, in particular \(D\) for a dyadic length and \(J=C_0h^2/D\) with a sufficiently large constant. References to old pins mean members of \(S\), and fresh pins are exposed during the current moment. I extend the list of available-cut exclusions and prove that each additional one-factor cost stays below \(h^{-0.003}\) with room to spare. This suffices for the same iteration. The proof does not cover tests involving six prescribed points or ownership.

## Geometry

We need only spans \(d\in[D,2D)\) with \(d>h^{1.02}\), \(|U_x|<d/5\). Since \(|V_x|\le |U_x|+h\), the chord midpoints differ horizontally by order \(D\). Thus \(|H_x|\asymp D\), \(U_y\ne0\), \(|U_x|\le J\), \(|V_x|\le 2h\), using \(U\cdot H=0\). The chords are the two clusters. Call the chord of the tested future column \(v\) near and the other far. A pinned past partner in the near chord must lie within \(2h\) of the cut. Hence it has at most \(O(h^{0.002})\) choices by the local occupancy bound, and must be fresh if its distance to \(v\) is at most \(J\). Here \(D>h^{1.02}/2\), so \(J<h^{0.99}\) eventually.

I give two auxiliary bounds for the cases where both clusters have prescribed letters.

## One endpoint specified on each chord

Suppose the near chord is the side, whose pinned endpoint \(P\) is at horizontal distance \(r>0\) to the left of \(v\). Fix also one far endpoint \(B\), with \(B-P=(a,b)\). Then the number of possible mixed tests is \(O(h^{2/3+o(1)})\).

Orient the chords from \(P,B\) respectively. Write \(U=g(i,j)\), \(H=t(-j,i)\), where \(i,j\) are coprime, \(gi=r\), \(g>0\). For each of the \(h^{o(1)}\) choices of \(g,i\), the equation \(|U+H-2(B-P)|=|U|\) reads
\[
 (i^2+j^2)t^2+4(aj-bi)t+4(a^2+b^2-g(ia+jb))=0.                 \tag{1}
\]
Each integer solution with \(|j|\le h,\ |t|\le 2h\) fixes the two chords.

For completeness I count the integer solutions by the elementary convex-arc argument. Put \(F(j)=(ia+jb)(g(i^2+j^2)-(ia+jb))\). The roots in \(t\) are
\[
            \frac{-2(aj-bi)\pm2\sqrt{F(j)}}{i^2+j^2}.
\]
When \(b\ne0\), \(F\) is cubic, and otherwise it is a quadratic with nonzero leading and constant terms because \(|a|\asymp D\gg r\). In either case \(F\) is not a square in \(\mathbb R(j)\). In particular neither branch agrees with a line on an interval. Each branch where \(F>0\) has only boundedly many zeros of its first or second derivative. Indeed, clearing denominators gives an expression \(A+B\sqrt F\) for polynomials of bounded degree, whose vanishing forces \(A^2-FB^2=0\). This last polynomial is nonzero, since otherwise \(A=B=0\) and the branch would be linear. The zeros of \(F\) itself add at most three abscissas.

Splitting at these points gives boundedly many monotone, strictly convex or concave arcs, each of length \(O(h)\) inside the box. Consecutive lattice points along an arc give distinct integer differences by strict monotonicity of the secant slopes for consecutive intervals. The differences of length at most \(h^{1/3}\) number \(O(h^{2/3})\), and the longer differences number \(O(h^{2/3})\) by the length bound. This proves the claim.

## Both far endpoints old and one near endpoint pinned

Suppose the past partner \(P\) in the near chord is specified, with \(v-P_x=r\). Treat two cases here.

* The near chord is the side.
* The near chord is the diameter and \(|V_x|=|U_x|\).

In both cases \(r\le J\). I claim that after discarding \(o(nh^{-0.0002})\) further cuts, there are fewer than \(h^{0.99}\) distinct target rows at \(v\) for these tests with both far points old, for each \(P,r,D\) with \(D\ge h^{1.49}\).

Partition the cuts into intervals of length \(D\). Ignore intervals with no cut satisfying the initial occupancy bounds. In each remaining interval all possible old far pins lie within \(10D\) of one such cut, so their number is at most \(M_D\). Fix \(r\) and enumerate ordered pairs of these pins. Their chord vector determines the other vector up to \(h^{o(1)}\) representations of its squared length. For each assignment of vectors and roles consistent with \(r\), the condition \(U\cdot H=0\) places \(P\) on a line perpendicular to \(U\), since the near midpoint is \(P\) plus half the oriented near vector. Thus the list has at most \(N=M_D^2 h^{o(1)}\) distinct lines. Different target rows at the same \(P\) imply different line directions within either case. In the first case \(U=(r,y_v-P_y)\). In the second orient both chords to the right, giving \(U=(r,P_y-y_v)\) since \(V\ne\pm U\). It is enough to bound points on at least \(R=h^{0.99}/2\) distinct lines.

The number of such points is \(O(N/R+N^2/R^3)\). To see this, for \(X\) such points join consecutive points on each line. This gives a simple graph with at least \(RX-N\) edges and at most \(N^2\) pairs of intersecting edge interiors. Sample vertices independently with probability \(p=12/R\), retaining edges with both ends sampled. Removing at most one edge per intersecting pair makes the drawing planar. The elementary planar bound and expectation give
\[
                 p^2(RX-N)\le 3pX+p^4N^2,
\]
which proves the estimate.

Each point costs at most \(r\le J\) cuts. Summing over \(r\), intervals and cases, the fraction discarded at this scale is at most
\[
       O\left(\frac{J^2}{D}
          \left(\frac{M_D^2}{h^{0.99}}+\frac{M_D^4}{h^{2.97}}\right)
                                   h^{o(1)}\right).
\]
Writing \(D=h^{1+\alpha}\) with \(0.49\le\alpha\le1+o(1)\), the exponents are \(0.014-\alpha\) and \(\alpha-1.962\), up to \(o(1)\). This proves the claim including the sum over scales. All discarded cuts depend only on the old pins.

## Costs at a remaining cut

As in the first note, \(j\) pinned letters in a configuration cost \(O(h^{j-4})\), with targets merged for \(j=3\). All counts below allow factors \(h^{o(1)}\). In particular the bounded number of choices for roles has no effect.

With no pins the original shape count applies. With one near pin use the same \(h^{2+o(1)}\) count per prescribed point. With one far pin choose \(U_x\) in \(O(J)\) ways, \(U_y\) in \(O(h)\) ways and \(V\) by norm. Since the column \(v\) and the pinned column belong to different chords, this fixes \(H_x\), hence \(H_y\) since \(U_y\ne0\). The contribution is \(O(M_D hJ h^{-3+o(1)})\).

For two pins on different chords and the side near, use (1). This costs at most \(O(h^{0.002}M_D h^{2/3-2+o(1)})\). With the diameter near, \(V_x\) is fixed, and \(U_x\) has \(O(J)\) choices. If \(|U_x|\ne |V_x|\), factoring \(U_y^2-V_y^2=V_x^2-U_x^2\) determines the vertical components up to divisor counts. At equality the argument with \(V=(eU_x,-eU_y)\) from the first note gives at most two possibilities per sign. The cost here is \(O(h^{0.002} M_D J h^{-2+o(1)})\).

If two pins form a chord it must be the far chord. The vectors follow by norm and the remaining displacement follows from \(v\). If the side is far there are at most \(O(M_D J)\) pairs. For the diameter far there is a stronger count than the crude \(O(M_D h)\). Group potential first far pins into blocks of length \(h\). In a block let \(B_0\) count pins within the block enlarged by \(2h\) on either side. There are at most \(B_0^2\) ordered pairs. Alternatively, their column sum \(s\) has \(O(h)\) choices. After choosing the signed near displacement \(r\) from \(v\) in \(O(J)\) ways we have
\[
                     H_x=s-2v-r=-tj\ne0,\qquad gi=r
\]
with the same primitive notation as in (1), allowing \(i<0\). Factoring these integers determines \(U,H\), and \(V\) follows by norm. The sum \(s\) and \(V_x\) now fix both far columns, so their pinned letters fix the translation. This gives \(O(hJh^{o(1)})\) tests per block. Taking the geometric mean and summing over blocks gives \(O(M_D\sqrt{hJ}\,h^{o(1)})\), since the enlarged blocks have bounded overlap and only pins in range need be counted. Dividing by \(h^2\) gives a saving of at least \(h^{-0.49}\) for large \(h\).

For three pins, if \(D<h^{1.49}\), at most \(O(h^{0.002}M_D^2)\ll h^{0.986}\) triples are possible and each gives boundedly many completions. Otherwise proceed as follows.

* With the side near, its pinned endpoint is fresh. If either far pin is fresh, (1) gives \(O(k^2 h^{2/3+o(1)})\) possibilities. If both are old, the additional exclusion gives at most \(O(k h^{0.99})\) target rows.
* With the diameter near and \(|V_x|\ne |U_x|\), there are at most \(O(h^{0.002})\) choices for its pinned endpoint. For each, \(V_x\) is known and \(O(J)\) choices of \(U_x\) give \(O(Jh^{o(1)})\) possible target rows by factoring the nonzero difference of squares. Here \(J=O(h^{0.51})\).
* With the diameter near and equal absolute horizontal lengths, the near pin is fresh. If either far pin is fresh, the other far column is fixed up to sign by the known horizontal length, and has at most one pinned letter. If both are old, the additional exclusion applies again.

Thus these one-factor costs also save more than \(h^{-0.003}\), including all dyadic sums. The available-cut iteration in the first note proves the theorem.
