# Freezing long mixed comparisons when the side is long

This note treats the mixed tests of [the first moving-cut estimate](bridge_cut_dispersion.md) in the setting of [freezing the six-point tests](bridge_six_freezing.md). It gives a bound on stops that can be added to the other seed counts there. It does **not** treat short-side mixed tests with a long midpoint displacement.

## Statement

Fix an initially available cut, the old past pins, and a prefix of at most \(t=\lceil h^{0.06}\rceil\) trials as in the freezing proof. At all times there are \(O(h^{0.061})\) additional pins, consisting of frozen letters and newly exposed past letters. The old pins have distinct columns, there is at most one pinned letter per column throughout, and the old list is fixed during these trials. Use \(D=h^{1+\beta}\) for a dyadic span scale \([D,2D)\) above \(h^{1.02}\), and
\[
        J=C h^{1-\beta},\qquad M=O(h^{\beta+0.002}),
        \qquad H_0=O(h^{0.061}).
\]
Here \(0.02-o(1)\le\beta\le1+o(1)\), \(M\) bounds old pins within \(O(D)\) of the cut, and \(H_0\) bounds the additional pins. No old pin is within \(h^{0.99}\) of the cut. We can take \(C\) a sufficiently large absolute constant. All counts allow factors \(h^{o(1)}\) from divisors, dyadic sums and bounded choices of roles. In particular, abscissas can be measured from the cut when bounding coefficients by powers of \(h\).

Use the capped load on distinct free prescriptions, with letter weights \(3/h\), as in the freezing proof. A factor prescribing a free letter at \(v\) has four private points in distinct columns. The private side is at least a fifth of the horizontal span in absolute horizontal length. The two private chords have equal length, are nonparallel, and their midpoint displacement is nonzero and perpendicular to the side.

**Proposition.** There are stopping conditions using only pins known before the current factor such that the following hold.

1. Without a stop the sum of the expansion weights for this factor is at most \(h^{-0.003}\). A newly prescribed past letter is charged its independent probability, and a free letter retains its numerical weight.
2. If a stop freezes its column immediately, at most \(h^{0.012+o(1)}\) distinct columns can stop this way on a prefix. This bound is uniform over the other stopping rules, provided the above budgets hold.

In particular these stops can all be treated as seeds. No restriction on how far they lie from an earlier frozen point is needed.

## Geometry and the inexpensive cases

Orient the side \(U=B-A\) and diameter \(V=D_1-C\) from the pair far from \(v\) to the pair containing \(v\). Write \(D_1\) for the near endpoint of the diameter to distinguish it from the span scale. Put
\[
  A=(X,Y),\quad C=(X+r,Z),\quad B_x=X+u,\quad
       (D_1)_x=X+u+s,\quad b=Z-Y .
\]
Indeed the horizontal midpoint displacement is \(O(h^2/D)\) by perpendicularity, and the absolute horizontal chord lengths differ by \(O(h^2/D)\) by equality of lengths. Thus the two pairs have nonzero signed gaps \(r,s\) with \(|r|,|s|\le J\). In particular the partner of \(v\), when pinned, must be additional. Far old pins are within \(O(D)\) of the cut and in their presence \(u>0\).

With \(j\) pinned private points the ordinary weight is \(O(h^{j-4})\) per configuration. At \(j=3\) we need count only distinct target rows, by the cap. Indeed, a row already witnessed by three pins needs only its single-letter ban. For the other rows bound the remaining terms by the union sum. The zero-pin and one-pin counts from [the first estimate](bridge_cut_dispersion.md#one-factor-in-a-moment) give
\[
 O\left(h^{-1}+H_0h^{-1}+(M+H_0)hJ h^{-3}\right)h^{o(1)}.
\]
For the one-pin count, a near pin fixes translation in all shapes. For a far pin the two columns determine the chord length horizontally up to \(O(J)\) choices. If on different chords, choosing \(U_y\) and then \(V\) by norm fixes the displacement unless \(U_y=0\), when \(O(h)\) displacement choices replace the sum over \(U_y\). If on the same chord its horizontal length is fixed. For \(U_y\ne0\) the possible vertical midpoint displacements have step at least of order \(D/h\). For \(U_y=0\) use the fixed norm or factor \(U_x^2-V_y^2=V_x^2\) and allow \(O(h)\) displacements.

With two pins the number of pin pairs is at most
\[
  O\big(M\min(M,J)+H_0(M+H_0)\big).
\]
When they belong to different chords, the column \(v\) fixes one horizontal chord length and leaves \(O(J)\) choices for the other. The difference of squares gives divisor counts when the lengths differ. At equality orient the vectors for this calculation from the pins, let \(R\) be the diameter pin minus the side pin and put \(V=(e U_x,-e U_y)\), \(e=\pm1\). The equation \(U\cdot(2R+V-U)=0\) is quadratic in \(U_y\) for \(e=1\) and linear for \(e=-1\). An identically zero linear equation would give coincident midpoints. With one complete chord and \(U_y\ne0\), its norm determines the other vector up to divisor counts and \(v\) fixes the horizontal midpoint displacement, hence also the vertical one. These cases cost
\[
 O\big((M\min(M,J)+H_0(M+H_0))J h^{-2+o(1)}\big)
                  \ll h^{-0.018+o(1)}.
\]
Only a pinned complete chord with \(U_y=0\) is deferred.

With three pins and an additional far pin the number of triples is
\[
           O\big(H_0^2(\min(M,J)+H_0)\big)\ll h^{0.624}.
\]
Three assigned points give at most two completions by intersecting a line and a circle. Thus it remains to discuss three pins with both far points old.

## A horizontal side

Take \(U_y=0\). The midpoint condition gives \(r=-s\), and when the far endpoint of a pinned complete chord is old,
\[
               r>0,\qquad V_y^2=4r(u-r).
\]
If instead both pins on the chord are additional, there are \(O(H_0^2)\) pairs and \(O(h)\) possibilities per pair up to divisor factors. Even with a third additional pin the earlier triple estimate suffices.

For the remaining case let \(P\) be the pinned near endpoint and \(Q\) the old endpoint of its chord. The target \(v\) lies on the other chord. We have
\[
                  r=|v-P_x|,\qquad
                  v-Q_x=u-r,\qquad
                  r(v-Q_x)\ \text{is a square}.                \tag{1}
\]
Stop at the scale if the number of such pairs \((P,Q)\) satisfying (1) exceeds \(h^{0.99}\), counting both choices of the pinned chord. Otherwise two pins cost at most \(h^{0.99}h^{1+o(1)}h^{-2}\). Three pins cost at most \(h^{0.99}h^{o(1)}h^{-1}\), since the other far column is specified by \(Q_x,r\) and the roles. Thus both save \(h^{-0.01+o(1)}\).

For a fixed \(Q,v\), the squarefree part of \(r\) in (1) is fixed. Hence there are at most \(O(\sqrt J)\) choices of \(P\). Each stopped column uses at least \(R_0\gg h^{0.99}/\sqrt J\) distinct old pins. Two different columns \(v,v'\) have at most \(O(H_0^2)h^{o(1)}\) such pins in common. Indeed choose the two near pins from the final additional list, fixing \(r,r'\), and write \(d,d'\) for their squarefree parts. Then
\[
             d l^2-d'(l')^2=v-v'\ne0 .
\]
This has only divisor counts in the polynomial box by the norm estimate below. Each solution gives at most one \(Q\).

If there are \(m\) such stops, trim each set to the same integer size \(R_0\) of the stated order. Cauchy's inequality on the multiplicities of the \(M\) old pins yields
\[
              (mR_0)^2\le M(mR_0+m^2 H_0^2 h^{o(1)}).
\]
The second term is absorbable since \(M H_0^2=o(R_0^2)\), using the powers of \(h\) above. Thus \(m\ll M/R_0\ll h^{0.012}\), since \(M\sqrt J\ll h^{1.002}\). The calculation uses the final union of additional pins but the stopping condition uses only the current ones.

## Three pinned points with a nonhorizontal side

Now \(U_y\ne0\) and both far points are old. The remaining pin \(P\) is near. For fixed \(P,v\), choose the far endpoint of \(P\)'s own chord. This fixes its chord vector. There are only divisor counts for the vector of the other chord. The column \(v\) then fixes the horizontal midpoint displacement, hence the vertical one. This gives \(O(H_0 M)h^{o(1)}\) possibilities. At \(\beta<0.92\) this costs at most \(h^{-0.017+o(1)}\) after division by \(h\). Assume henceforth
\[
                         \beta\ge0.92,\qquad J\ll h^{0.08}.
\]

Work separately at each scale, for each choice of the near pinned chord, and for \(s=r\) or \(s\ne r\). The case \(s=-r\) is impossible since the horizontal midpoint displacement would vanish and the side is nonhorizontal. Stop when the number of distinct target rows in any of these classes reaches \(h^{0.99}\). This gives the required saving otherwise. To count stops, **a source is the ordered far pair \(A,C\)**. The universe has size at most \(O(MJ)\ll h^{1.002}\).

### Equal horizontal lengths

For \(s=r\), nonparallelism gives \(V_y=-U_y\), so with \(p=P_y\),
\[
                 ru=(p-Y)(p-Z),\qquad y_v=Y+Z-p.                \tag{2}
\]
Indeed the two near heights sum to \(Y+Z\), and perpendicularity gives the product equation. For a fixed \(v\) a source determines the column of \(P\) and hence at most one row \(y_v\). If the source serves a second stopped column \(v'\), then \(u'-u=v'-v\), because \(s=r\) at both. Subtracting (2) gives
\[
               r(v'-v)=(p'-p)(p'+p-Y-Z).
\]
Thus \(p'\ne p\), and \(Y+Z\) is fixed by \(r,v,v',p,p'\). At one stop the number of rows from reused sources is at most \(O(Jt H_0^2)=o(h^{0.99})\) even with all the final pins. Each stop therefore uses \(\gg h^{0.99}\) private sources, giving \(O(h^{0.012})\) stops.

### Unequal horizontal lengths

I claim that for fixed \(r\), two different data \((v,P)\), \((v',P')\) in the same choice of pinned chord can share at most
\[
                             h^{2/3+o(1)}                        \tag{3}
\]
sources. Here \(v=v'\) is allowed if the pins differ. The proof is given below.

Assuming this claim, the number of rows at one stop coming from a source shared with any different data among the stops, including different pins at this same stop, is at most
\[
          O\big(J H_0^2(t+1)h^{2/3+o(1)}\big)
                         \le h^{0.929+o(1)} .
\]
Each source with one datum fixes three points and gives only boundedly many rows. At each stop choose one witness per target row. All but \(o(h^{0.99})\) of these rows use sources private to a single datum. Thus \(\gg h^{0.99}\) sources are consumed at each stop and again there are \(O(h^{0.012})\) stops. All arguments apply to arbitrary prefixes of the trials. Summing over the scales and roles proves the proposition once (3) is established.

## Proof of the common-source bound

Put \(w=p-Y\), and write
\[
      \alpha=r+s,\qquad \delta=s-r,\qquad
      T=2(Z-Y)+V_y-U_y=2b+V_y-U_y .
\]
In this section \(\alpha\delta\ne0\). Perpendicularity gives \(\alpha u+T U_y=0\), and equality of the chord lengths gives
\[
                    4(ru+b U_y)=\delta^2+(T-2b)^2 .           \tag{4}
\]
For the second datum use the same variables with \(w'=w+k\), \(u'=u+l\), where \(k=p'-p\) and \(l=B'_x-B_x\) are fixed. The old height difference \(b\) is unchanged.

**Pin on the side.** Here \(U_y=w\ne0\), and eliminating \(T\) yields
\[
          F=(\alpha u+2bw)^2-4(ru+bw)w^2+\delta^2w^2=0 .        \tag{5}
\]
Its discriminant as a quadratic in \(u\) is
\[
       4w^2\left(4r^2 w^2+4\delta\alpha wb-\delta^2\alpha^2\right).
\]
The parenthesis is not a rational square in \(w,b\), since its degree in \(b\) is one. Hence (5) is irreducible over \(\mathbb Q(w,b)\). Two translated equations can have a common root over an algebraic closure of this field only if they are equal after normalization to monic. Compare their linear coefficients in \(u\),
\[
             4wb/\alpha-4rw^2/\alpha^2 .
\]
The second coefficient uses \(w+k,\alpha'\) and adds \(2l\). The coefficients of \(wb\) and \(b\) give \(\alpha=\alpha'\) and \(k=0\), then \(l=0\). This would be the same datum since it fixes both near columns and the pin height.

**Pin on the diameter.** Here \(U_y=w+b-T\). Put
\[
           \gamma=4r-\alpha,\qquad C_0=4bw-\delta^2 .
\]
Equation (4) gives \(T^2=4ru+C_0\), and perpendicularity gives \((w+b)T=\gamma u+C_0\). Thus
\[
              F=(\gamma u+C_0)^2-(w+b)^2(4ru+C_0)=0.           \tag{6}
\]
If \(\gamma\ne0\) the discriminant in \(u\) is
\[
       4(w+b)^2\left(\delta^2(w+b)^2+
                     \gamma\alpha((w-b)^2+\delta^2)\right).
\]
The parenthesis cannot be a rational square. As a polynomial in the independent coordinates \(w+b,w-b\), its constant and both square coefficients are nonzero, and it cannot be the square of an affine form. This gives irreducibility as above. The linear coefficient after making (6) monic is
\[
              2C_0/\gamma-4r(w+b)^2/\gamma^2.
\]
The coefficients of \(b^2,wb,w\) give successively \(\gamma^2=(\gamma')^2,\ \gamma=\gamma'\), and \(k=0\). Then \(l=0\). If \(\gamma=0\), (6) is linear with rational root
\[
                  u=-\frac{C_0((w-b)^2+\delta^2)}{4r(w+b)^2}.
\]
The root has a genuine pole on \(w+b=0\). Two such roots can agree after translation only if \(k=0\), then \(l=0\), since \(\gamma=0\) determines \(s\). A linear equation and an irreducible quadratic cannot share a field root.

Thus in each case the resultant in \(u\) of the two equations is a nonzero polynomial in \(w,b\) of absolutely bounded degree. Each common source gives an integral point on its zero set in \([-h,h]^2\). A point determines \(u\) up to at most two choices, even when \(\gamma=0\), since then \(w+b=0\) would give \(C_0=-4w^2-\delta^2\ne0\) and no solution. This recovers \(A,C\).

### Curved components

A bounded-degree real plane curve, with its line components removed, has \(O(h^{2/3})\) integral points in this square. Here are details to make uniformity clear. Factor without repeated components. Discard univariate irreducible factors of degree greater than one, which have no real zeros. For any remaining nonlinear irreducible component \(f(x,y)=0\) cut at the abscissas \(x\) of its intersections with the square boundary and with the zero sets of
\[
    f_x,\quad f_y,\quad
        f_{xx} f_y^2-2f_{xy}f_x f_y+f_{yy} f_x^2 .
\]
These are boundedly many cuts by the plane curve intersection bound. Equivalently, eliminating \(y\) by the determinant resultant with each polynomial gives a nonzero polynomial in \(x\) of bounded degree whenever the two have no common factor. Since \(f\) has no vertical factor each cut contains boundedly many points. The first two derivatives cannot be divisible by \(f\). If the last expression is divisible by \(f\), any regular real arc with \(f_y\ne0\) has identically zero second derivative and would give a line component. In that case there are only the already counted points with \(f_y=0\).

Between cuts the simple real roots in \(y\) give boundedly many monotone, strictly convex or concave arcs by implicit differentiation. On each arc consecutive integral points ordered by \(x\) have distinct difference vectors by strict change in secant slopes. Those of length at most \(h^{1/3}\) number \(O(h^{2/3})\), and the same holds for the longer ones by total length \(O(h)\). This proves the curved bound.

### Lines

A line with two integral points in the box has a parametrization by one integer variable with affine integral \(w,b\) and polynomially bounded coefficients, using one point and a primitive direction. It suffices to count parameters of size \(O(h)\). We use the following elementary bounds.

* If an integral polynomial \(Q(t)\) of degree at most two with polynomially bounded coefficients is not the square of a real affine polynomial, the number of \(|t|\ll h\) with \(Q(t)\) a square is \(O(h^{1/2+o(1)})\). For a quadratic \(at^2+bt+c\) complete the square to get \((2at+b)^2-4a y^2=b^2-4ac\). A zero right side would force \(a<0\) under the hypothesis and gives at most one parameter. Otherwise use the norm bound below. For \(at+b\), divide out \(g=\gcd(|a|,|b|)\) and write \(y=kz\), where \(k\) is the least positive integer with \(g\mid k^2\). Then \((k^2/g)z^2=(a/g)t+b/g\). The left coefficient must be coprime to \(|a|/g\) or no solution exists. Thus \(z\) belongs to \(h^{o(1)}\) residue classes modulo \(|a|/g\) by the bound for square roots of a unit. For each sign the range of \(z\) has length \(O(\sqrt{h|a|/g})\), by taking square roots of an interval in \(z^2\). This proves the assertion, and the constant case is immediate.
* For a nonzero integer \(d\) and a nonzero integer \(N\), the norm equation \(x^2-dy^2=N\) has at most \(h^{o(1)}\) solutions when all quantities are polynomially bounded. For positive square \(d\) use factorization. Otherwise move square factors of \(d\) into \(y\), then divide by the common divisor of \(x,y\), with only divisor counts for the choices. For a primitive solution let \(n\) be the resulting right side. Then \(x/y\) modulo \(|n|\) is a square root of the squarefree coefficient, since \(y\) is invertible modulo \(|n|\). At primes dividing the coefficient there is no root at exponent two or more. Unit squares have at most four roots per prime power. Consequently there are \(h^{o(1)}\) residue classes, with one class at modulus one. For two solutions in one class the quotient of their \(x+y\sqrt d\)'s lies in \(\mathbb Z[\sqrt d]\) and has norm one, by multiplying by the conjugate. For negative squarefree \(d\) there are at most four such units. For positive nonsquare \(d\) the distinct absolute values in a class differ by factors greater than two, since a positive unit \(v>1\) of norm one has \((v+v^{-1})/2\) integral and at least two. Absolute values are bounded above and below by powers of \(h\), using the nonzero norm. This proves the bound, as in [the periodic calculation](periodic_protected_components.md#one-point-of-each-chord-in-the-anchor).

In (5) the quantity
\[
           4r^2 w^2+4\delta\alpha wb-\delta^2\alpha^2
\]
must be an integer square by the discriminant, since \(w\ne0\). On a line with nonconstant \(w\), its restriction is negative at the real parameter where \(w=0\). On a line with constant nonzero \(w\) it is nonconstant linear. Thus the first bound applies.

For (6) with \(\gamma\ne0\), the quantity
\[
              \delta^2(w+b)^2+\gamma\alpha((w-b)^2+\delta^2)
\]
is also an integer square. This follows directly from
\[
          (\gamma T-2r(w+b))^2
             =4r^2(w+b)^2-\gamma\alpha C_0,
\]
using \(\gamma T^2-4r(w+b)T+\alpha C_0=0\), so no exception at \(w+b=0\) is necessary. If \(\gamma\alpha>0\), every nonconstant line gives a quadratic with positive leading coefficient and positive minimum, never an affine square. If \(\gamma\alpha<0\) and \(w+b\) varies, the value where \(w+b=0\) is negative. If \(w+b\) is constant the expression is negative at large real parameters.

Finally let \(\gamma=0\). Put \(a=w+b,\ c=w-b\). We have \(a\ne0\), \(C_0=a^2-c^2-\delta^2\) and \(aT=C_0\). Hence \(a\mid c^2+\delta^2\). On a line \(a=a_0+a_1 t,\ c=c_0+c_1t\) with \(a_1\ne0\), this gives
\[
       a\mid (a_1c_0-c_1a_0)^2+a_1^2\delta^2\ne0,
\]
so only divisor counts occur. If \(a\) is constant, \(c^2=a(a-T)-\delta^2\) with \(|T|\le2h\), and the linear square bound applies to \(T\). Each \(c\) gives at most one point. All line components therefore contribute at most \(h^{1/2+o(1)}\) points. Together with the curved estimate this proves (3).
