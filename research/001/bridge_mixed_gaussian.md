# A Gaussian divisor count for mixed comparisons

12 December 2026

This gives an elementary substitute for the [integral-point argument](bridge_mixed_integral.md). It also applies without a lower bound on the span.

**Lemma.** Put a side of vector \(U\) at \(A\) and a diameter of vector \(V\) at \(C\), with integer coordinates and \(R=C-A\ne0\). Assume
\[
             |U|=|V|,\qquad U\ne\pm V,\qquad
             H=2R+V-U\ne0,\qquad U\cdot H=0 .
\]
All displacements have size at most a fixed power of \(h\). Given \(R\) and the positive content \(g=\gcd(U_x,U_y)\), there are at most \(h^{o(1)}\) choices of \(U,V,H\). The same holds given \(R\) and a single prescribed nonzero component of \(U\).

Identify integer vectors with Gaussian integers. Take a primitive integer direction \(\alpha\) on the line of \(U+V\). By equality of norms, \(U-V\) is perpendicular to \(U+V\), and neither vector vanishes. Hence there are nonzero rational integers \(m,n\) with
\[
              U+V=m\alpha,\qquad U-V=i n\alpha.
\]
Both multipliers are integral since the two directions \(\alpha,i\alpha\) are primitive. Similarly \(H=i t U/g\) with \(t\) a nonzero rational integer. Inserting these expressions into \(2R=H+U-V\) gives
\[
               4gR=i\alpha\big(t(m+i n)+2gn\big).             \tag{1}
\]
Thus \(\alpha\) divides a specified nonzero element \(4gR\) of \(\mathbb Z[i]\). There are only \(h^{o(1)}\) possible divisors including associates. For instance their norms divide \(|4gR|^2\), and for each such norm the number of representations by two squares is bounded by four times its divisor function.

For each \(\alpha\) the Gaussian integer \(D=4gR/(i\alpha)\) is fixed. Its imaginary part equals \(tn\ne0\), giving only \(h^{o(1)}\) signed factorizations. Then \(m=(\Re D-2gn)/t\) determines everything else. Conditions such as integrality after division by two can only reduce the count. A prescribed nonzero component of \(U\) fixes \(g\) up to the divisors of that component, completing the proof.

For the short-side problem, \(A\) is the pinned near point and the target column fixes \(U_x\), while one old far endpoint fixes \(R\). Both signs of the horizontal gap are allowed. The lemma bounds the possibilities even before requiring the remaining diameter endpoint to be pinned. The same calculation applies in the long-side case when the target lies on the side and the two given points are its other endpoint and one endpoint of the diameter.

## Limits of the argument

Without the content or a comparable restriction, one fixed \(R\) need not give a subpower bound. Take
\[
              R=(1,0),\qquad U=(j^2,j),\qquad V=(j^2,-j),
              \qquad H=(2,-2j).
\]
Then \(g=j\), \(U\cdot H=0\), and all the hypotheses hold for positive \(j\). For \(2\le j\le\lfloor\sqrt h\rfloor\) all four private columns are distinct and the configurations fit vertically after translation, including the side's translate by \(H/2\). Another limit is that the calculation does not bound the number of old first endpoints \(C\) that can contribute when \(A,U_x\) are fixed.
