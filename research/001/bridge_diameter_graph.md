# Large denominators force a sparse graph of possible diameters

12 December 2026

The remaining mixed comparison in [the joint proof](bridge_joint.md) has a nearly vertical side \((r,s)\) and a distant diameter \(V\) of the same length. I count the possible diameters before imposing the midpoint condition. The obstruction to a dense graph is quite specific. Many common neighbors of several points must lie on lines at distance \(|r|\) from all those points. On a line the spacing of the lattice points controls one of the two denominators in [the rotation argument](bridge_mixed_rotations.md).

## A graph for a fixed horizontal gap

Fix \(0<\kappa\le 1/100\), put \(a=\kappa/10000\), and take \(0\le e\le a/10\). Let \(S\) be any set of at most \(h^{1+e}\) lattice points. The horizontal extent of \(S\) need not be bounded. Fix an integer \(r\) with \(1\le |r|\le h\). Join two points with displacement \(V\) if
\[
                   |V|^2=r^2+s^2,\qquad |s|\le h
\]
for an integer \(s\), and both rational orthogonal maps taking \((r,s)\) to \(V\) have primitive denominators greater than \(h^\kappa\). The primitive denominator is the least positive integer clearing all four matrix entries. The minimum is independent of the signs of \(s,r\) and \(V\), since sign changes are integral orthogonal maps.

**Theorem.** For sufficiently large \(h\), uniformly in these data, the number of ordered edges is at most \(h^{2-a}\).

In fact any \(k=1024\) distinct centers \(P_i\) have
\[
                   O_k(h^{1-\kappa}+h^{0.84})                     \tag{1}
\]
common neighbors. I prove this first.

## Common neighbors outside the lines

If a common neighbor exists all the centers and neighbors lie in a box of side \(O(h)\), by translation and the norm bound. Write \(P_i=(p_i,b_i)\). For a common neighbor \(Q=(q,c)\) choose integers \(s_i\) with
\[
          s_i^2=(q-p_i)^2+(c-b_i)^2-r^2=:F_i(q,c).
\]
There are only \(h^{o(1)}\) neighbors at which any \(s_i\) vanishes, by the sum of two squares bound. Put aside also the points on all lines at distance exactly \(|r|\) from every \(P_i\).

Suppose at least \(h^{0.84}\) points remain. Apply the determinant argument of [the distant-angle estimate](bridge_distant_angles.md#common-witnesses-lie-on-an-algebraic-curve), with the following details for this surface. Choose a prime \(\ell\asymp_k h^{0.065}\) for which a positive fraction of the remaining points have no \(s_i\) divisible by \(\ell\). Indeed take one prime from each of \(100k\) successive dyadic intervals starting at \(h^{0.065}\) by Bertrand's postulate. Each nonzero \(s_i\) loses at most sixteen primes. For each pair \(q,c\) modulo \(\ell\) there are at most \(2^k\) possible vectors of roots. Hence one residue vector of all coordinates contains \(\gg_k h^{0.71}\) points.

The polynomials \(F_i\) are pairwise nonassociate irreducibles over the rationals. Each homogenized conic is nonsingular since \(r\ne0\), and the centers are distinct. Their square classes are independent, so one can change each root's sign separately in the function field, by the argument in the distant-angle estimate. In particular the functions
\[
          s_i q^j c^l,\qquad j,l\ge0,\quad j+l<d=64,\quad 1\le i\le k
\]
are linearly independent over the rationals. There are \(N=k d(d+1)/2=2129920\) such columns, with entries bounded by \(O_d(h^d)\).

Every maximal square minor on our residue class is divisible by \(\ell^E\) with
\[
                E\ge (2\sqrt2/3)N^{3/2}-2N.
\]
To see this, expand each root about one selected point as a series in the two increments of \(q,c\). At each degree we divide by twice the corresponding root at that point, a unit modulo \(\ell\). Truncating at degree \(E\) suffices modulo \(\ell^E\), since the two increments are divisible by \(\ell\) and the residue of the root fixes its lift. By multilinearity only different monomials can contribute to the determinant. The first \(N\) degrees in two variables, with multiplicity, have sum at least the displayed bound. Here \(0.065 E>d N\), so the absolute size bound on a minor forces it to be zero for large \(h\).

A nontrivial rational linear relation results on all these points. Multiply by the other sign conjugates and use the equations for \(s_i^2\). The result is a nonzero polynomial in \(q,c\) of degree bounded in terms of \(k,d\) alone. All the selected points lie on it.

Off the line components there are \(O_{k,d}(h^{2/3})\) integral points, by the [convex arc argument](bridge_distant_angles.md#the-two-parabolas). On any line containing at least two of the points, write \(Q=Q_0+tD\) using one of them and a primitive integer direction \(D\). Put \(A=|D|^2\), \(B=D\cdot(Q_0-P_i)\), and \(C=|Q_0-P_i|^2-r^2\). Then
\[
               (At+B)^2-A s_i^2=B^2-AC .
\]
If the right side is nonzero there are \(h^{o(1)}\) integer solutions by the [elementary norm bound](bridge_long_side_freezing.md#lines). All data are polynomially bounded, including \(t\). The right side is zero precisely when the distance of \(P_i\) to the line is \(|r|\). Thus for every line still under consideration some index gives the norm bound. This contradicts the size \(\gg_k h^{0.71}\) of the residue class.

## Restoring the lines

A line at distance \(|r|\) from all centers has one of at most \(\binom k2\) directions. The centers are on two parallel lines, so some two determine that direction. For each direction the distance to \(P_1\) leaves at most two lines.

Take a primitive direction \(D=(u,v)\) on one such line containing two or more neighbors. Let \(m=|D|\). The unit tangent and unit normal are \(D/m\) and \((-v,u)/m\). For any of its neighbors the displacement \(Q-P_i\) has normal projection \(\pm r\), hence tangent projection \(\pm s_i\). Moreover \(m\) is integral since
\[
               |\det(D,Q-P_i)|=|r|m
\]
makes \(m\) rational, and \(m^2\) is an integer. The signed unit vectors therefore give one of the two orthogonal maps with denominator at most \(m\). Every counted edge requires \(m>h^\kappa\). Consecutive lattice points on this line are at least that far apart, so the line contains \(O(1+h^{1-\kappa})\) neighbors in the box. Together with the off-line estimate this proves (1).

## Passing to all edges

Write \(M=|S|\) and \(E_0\) for the ordered edge count. If \(E_0>h^{2-a}\), the average degree is at least \(h^{1-a-e}\). The average common count over ordered distinct \(k\)-tuples is at least
\[
                (1-o(1))\frac{E_0^k}{M^{2k-1}}
              \ \ge\ (1-o(1))h^{1-ka-(2k-1)e}.
\]
Indeed sum the falling factorials of the degrees, which by discrete convexity are minimized when the degrees differ by at most one, and divide by \((M)_k\). Since \(ka+(2k-1)e<\kappa/2\), this contradicts (1). This gives the theorem.


## How many columns can receive many projected rows?

Take \(0<\nu\le a/100,\ e<\nu/2\). Use the list \(S\) on an interval of length \(O(h^2)\), with distinct columns. At a tested column \(v\), suppose that for every dyadic \(h\le D\ll h^2\) there are at most \(O(h^\nu D/h)\) points of \(S\) within \(100D\). We may additionally use a fixed number of points. These bounds hold for any selected subset. Consider the short-side case of the joint proof with \(v\) an endpoint of the side, the other endpoint \(P\) pinned, and both far endpoints \(Q,R\) from \(S\). Impose the two large denominators in the theorem. Count distinct projected rows at \(v\).

**Corollary.** Outside at most \(h^{1-a/2}\) columns determined by \(S\) alone, the total at spans above \(h^{1.90}\) is at most \(h^{1-\nu}\), for large \(h\). The exceptional list works simultaneously for every choice of the additional pins, even one made separately for each test column.

Use a dyadic span \([D,2D)\) with \(D=h^{2-d}\). The short side has \(|r|\ll h^d\) by the midpoint equation, and \(|s|\le h\). Hence the column \(v\) permits \(O(h^\nu)\) near pins in the chosen list, and the number of old far endpoints is \(O(h^{1-d+\nu})\). For \(d\ge4\nu\), fix one near pin and one far endpoint. The [Gaussian divisor bound](bridge_mixed_gaussian.md) gives at most \(h^{o(1)}\) choices. Summing these scales costs at most \(h^{1-2\nu+o(1)}\) rows.

For smaller \(d\) use all signed gaps \(1\le |r|\ll h^{4\nu}\). For each fixed gap use the entire set \(S\) without regard to scale. An ordered edge in the theorem and either choice of \(s\) specify the line of possible near points
\[
                (r,s)\cdot(Q+R-2P-(r,s))=0.
\]
There are at most \(2h^{2-a}\) distinct lines. At a given \(P\), distinct target rows give distinct directions since \(r\ne0\). The [rich-point estimate](bridge_long_mixed.md) therefore shows that at most
\[
         O\big(h^{2-a}/B+h^{4-2a}/B^3\big),\qquad B=h^{1-3\nu},
\]
points in the entire plane have \(B\) or more distinct rows. For each such point exclude just the column \(P_x+r\) if integral. Summing over gaps costs
\[
                 O(h^{1-a+7\nu}+h^{1-2a+13\nu})<h^{1-a/2}.
\]
Outside the list the \(O(h^\nu)\) near pins give \(O(h^{1-2\nu})\) rows in these scales together, since each near pin fixes its own gap. This proves the corollary.

This count uses the actual far endpoints only. A bound on the projections of two already exposed endpoints is used in a conditional moment, with the unrevealed endpoints still charged their probabilities. The corollary does not give a bound of \(h^{0.06}\) on the number of frozen letters in the joint proof. To use the saving without that restriction I use [two-sided estimates](bridge_two_sided_mixed.md).
