# Mixed tests with a prescribed rational change of direction

12 December 2026

This note uses [the distant-angle theorem](bridge_distant_angles.md) to bound propagation from a frozen point in one of the long mixed comparisons. The side is at the near end, the private diameter is at the far end, and **both** the orientation preserving and orientation reversing changes of direction are useful. The conclusion applies uniformly to a polynomially growing range of denominators.

## Setting

Fix \(0<\epsilon\le10^{-6}\), and put \(\kappa=\epsilon/100\). At a single scale let \(0\le\delta\le0.11\) and let \(S\) be a set of at most \(h^{1-\delta+\epsilon/20}\) old points in the row strip. A near side goes from \(P=(p,b)\) to \((v,b+s)\) with
\[
             U=(r,s),\qquad r=v-p,\qquad 0<|r|\le h^\delta .
\]
Take a far diameter with oriented endpoints \(Q=(q,c), Q+V\) both in \(S\), each with horizontal distance at least \(h^{2-\delta}\) from \(P\) on the same side. We count only tests with
\[
              |U|=|V|,\qquad V\ne\pm U,\qquad
              U\cdot(2(Q-P)+V-U)=0.                          \tag{1}
\]
The starting points are a list with at most one point per column. The list may be chosen using the old points.

There are two rational orthogonal matrices taking \(U\) to \(V\), one of each sign of determinant. Write the two possible formulas as
\[
   V=\frac1n
     \begin{pmatrix}a&-d\\ d&a\end{pmatrix} U,\qquad
   V=\frac1n
     \begin{pmatrix}a&d\\ d&-a\end{pmatrix} U,                 \tag{2}
\]
with \(n>0,\ a^2+d^2=n^2,\ \gcd(a,d,n)=1\). The parameters can differ between the two formulas. Call the test covered if either formula has \(n\le h^\kappa\). Swapping the diameter endpoints changes the signs of \(a,d\) and preserves the denominator. In the second formula we require \(n+a\ne0\) for the proof and can always swap to arrange it. In the first formula \(n-a\ne0\) follows from \(V\ne U\).

**Proposition.** Take at most \(O(\log h)\) scales as above with their respective old sets and the same list of starting points. For every interval of columns \(I\) of length \(1\le L\le h^{0.38}\), the number of target columns \(v\in I\) with at least \(h^{1-\epsilon/10}\) distinct target rows \(b+s\) over all covered tests is at most
\[
                            h^{6\epsilon}\sqrt L.             \tag{3}
\]
For each such column at one of the scales there are at least \(h^{\delta-0.3\epsilon}\) distinct contributing starting points within distance \(h^\delta\) of the column. When the tests are used to grow a set of frozen positions these starting points can be required to be previously frozen, by counting only witnesses available at each step.

## Rescaling to a right angle

Write \(A=q-p\) and \(B=c-b\). Equation (1) is
\[
                      2(rA+sB)=r^2+s^2-U\cdot V .
\]
For the first formula in (2) it gives
\[
                  2n(rA+sB)=(n-a)(r^2+s^2).
\]
Set \(P'=2nP,\ Q'=2nQ\), and set \(r'=(n-a)r,\ s'=(n-a)s\). We obtain
\[
      r'(Q'_x-P'_x-r')+s'(Q'_y-P'_y-s')=0,                    \tag{4}
\]
which is exactly role B of the distant-angle theorem.

For the second formula the dot product is \((a(r^2-s^2)+2drs)/n\). Hence
\[
                 2n(rA+sB)=(n-a)r^2+(n+a)s^2-2drs.
\]
Set
\[
        P'=(2np-2ar,\ 2nb-2dr),\qquad Q'=2nQ,\qquad
        (r',s')=(n+a)(r,s).
\]
Again (4) holds. Indeed its left hand side divided by \(n+a\) is
\[
         2n(rA+sB)+2ar^2+2drs-(n+a)(r^2+s^2)=0.
\]
In both cases \(Q'\) depends only on \(Q\) and the chosen matrix. At fixed gap and matrix the transformation of the starting columns has slope \(2n\) and a constant translation. For fixed \(P,Q,r\) and matrix at most two distinct \(s\) can arise, since (4) is quadratic in \(s'\) and the multiplier of \(s\) is nonzero.

In particular the swapped vectors \(V=(e s,f r)\) with \(e,f=\pm1\) are covered at \(n=1\). Direct substitution gives
\[
         (s-B-kr)^2=(B+kr)^2+2r(A-r/2),\qquad k=(e+f)/2,
\]
consistent with the two substitutions above.

## Literal bounds for the change of height

Use \(H=\lceil20h^{1+\kappa}\rceil\) and \(\delta'\) determined by \(H^{2-\delta'}=h^{2-\delta}\). For large \(h\) we have \(0\le\delta'\le0.15\), \(0<|r'|\le2h^{\delta+\kappa}\le H^{\delta'}\). The distance of the new columns is at least \(2n h^{2-\delta}-2n|r|\ge H^{2-\delta'}\). The new rows of \(P',Q'\) and \(P'+(r',s')\) fit in the larger strip after translating all rows by \(8\lceil h^{1+\kappa}\rceil\). The old-set cardinality bound suffices since
\[
         H^{1-\delta'}=\frac{h^{2-\delta}}H,\qquad
      h^{1-\delta+\epsilon/20}\le H^{1-\delta'+\epsilon}.
\]
Also \(h^{1-\delta-\epsilon/2}\ge H^{1-\delta'-\epsilon}\). An interval of \(L\) starting columns maps into an interval of length at most \(3n L\le H^{2/5}\). Thus for a fixed matrix and gap the number of starting points in such an interval having at least \(h^{1-\delta-\epsilon/2}\) distinct old witnesses \(Q\) is at most
\[
                       H^{5\epsilon}\sqrt{3n L}
                                  \le h^{5.1\epsilon}\sqrt L       \tag{5}
\]
for sufficiently large \(h\).

## Summing the matrices and gaps

There are \(O(h^{2\kappa})\) choices in (2) by allowing all \(n,a\) and at most two \(d\) for each. At every target column counted in the proposition choose a scale and matrix giving at least \(h^{1-\epsilon/5}\) distinct rows. This is possible even after the logarithmic sum over scales. In that class there is just one possible starting point per signed gap \(r\). Those with fewer than \(h^{1-\delta-\epsilon/2}\) witnesses give at most \(4 h^{1-\epsilon/2}\) target rows altogether. The other starting points give at most \(2h^{1-\delta+\epsilon/20}\) each. At least \(h^{\delta-0.3\epsilon}\) distinct such starting points are required for large \(h\).

At a fixed gap their starting columns belong to \(I-r\), still of length \(L\). Each point counted in (5) gives at most one target column at this gap. Sum (5) over at most \(2h^\delta\) signed gaps and divide by \(h^{\delta-0.3\epsilon}\). Finally sum over scales and matrices. The result is bounded by
\[
           O(\log h)\,O(h^{2\kappa})\, 2h^{5.4\epsilon}\sqrt L
                        \le h^{6\epsilon}\sqrt L .
\]
The argument uses the final list of starting points for the upper count. It only needs the indicated earlier witnesses for the lower count at a target. This proves (3) for a growing list as well.

In the selective freezing argument of [the six-point estimate](bridge_six_closed.md), this class can thus be combined with the near-frozen right-angle interruptions. If their union reaches \(h^{1-\epsilon/10}\) targets, the same pigeonhole estimate \(h^{1-\epsilon/5}\) still holds with the extra two right-angle roles. Use the weaker common predecessor count \(h^{\delta-0.3\epsilon}\). The estimates for large gaps there still hold since \(0.3\epsilon+6\epsilon<40\epsilon/2\), and the short-gap chains use (3) with interval lengths at most \(3h^{0.06+40\epsilon}\). This applies to the conditional three-pin step at an interruption. It does not supply the bounds for the other numbers of pins in a mixed test.

## Arithmetic scope

Let \(n_+,n_-\) be the primitive denominators of the two transformations in (2) and \(N=r^2+s^2\). Then
\[
                              n_+ n_-\mid N.                   \tag{6}
\]
To see this, put \(u=r+is\) and let \(w\) represent the vector \(V\) as a complex number. The two rational complex multipliers are \(w/u\) and \(w/\bar u\). Their product and the product of the first with the conjugate of the second are respectively \(w^2/N\) and \(\bar u^2/N\). Both have denominator dividing \(N\). For an odd prime \(\ell\) dividing \(n_+ n_-\), the two primitive numerator pairs are individually nonzero modulo \(\ell\). Indeed a prime dividing both components of a numerator also divides the corresponding denominator by the norm identity. The two complex products of these numerators, with and without conjugation, cannot both vanish modulo \(\ell\). Otherwise adding and subtracting their real and imaginary parts would make all four pairwise products of components zero. Thus at least one product retains the entire power of \(\ell\) in \(n_+ n_-\). Neither denominator is even by reduction of the primitive norm equation modulo four. This proves (6).

For instance, if \(N\) has no divisor in \((h^\kappa,\sqrt N]\), (6) guarantees coverage. In an uncovered test both primitive denominators exceed \(h^\kappa\). For either numerator pair \(a,d\), neither component is zero, since that would force \(n=1\). The identities \(a^2=(n-|d|)(n+|d|)\) and \(d^2=(n-|a|)(n+|a|)\) therefore give \(\min(|a|,|d|)\ge\sqrt n\). Thus both components grow in either representation. Nothing here controls the full family of those uncovered directions.

A separate sufficient condition works with no restriction on the direction. Suppose at each scale all relevant ordered old pairs have sums in a set of at most \(h^{1-\delta+\epsilon/20}\) points. Then apply (4) directly with \(P'=2P\), \(Q'\) equal to the sum of the old pair, and \((r',s')=(r,s)\). The distance bound holds since the old pair lies on one side of \(P\). The same height and size estimates apply, and a fixed \(Q'\) again leaves at most two \(s\)'s. This yields (3) under the stated bound on sums. I do not have that bound for arbitrary old sets.
