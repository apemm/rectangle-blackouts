# An integral-point bound for a short side and a distant diameter

12 December 2026

The [Gaussian divisor proof](bridge_mixed_gaussian.md) now proves the same bound without a span hypothesis. I keep the elliptic argument here as an independent derivation.

I sharpen the curve estimate in [the long mixed proof](bridge_long_mixed.md) from \(h^{2/3+o(1)}\) to \(h^{o(1)}\) when one endpoint on each chord is fixed. The nonsingular curve involved here has rational 2-torsion.

**Lemma.** Let \(P\) be one endpoint of the private side \(U=(r,s)\), and \(B\) one endpoint of the private diameter \(V\), in a mixed test with long midpoint displacement. Assume \(r\ne0\) is fixed, \(B-P=(a,b)\) with \(|a|>|r|\), and all coordinates and displacements are polynomially bounded in \(h\). Then the number of possible \(s\) and other endpoints is at most \(h^{o(1)}\), uniformly for fixed polynomial bounds.

Write \(U=g(i,j)\) in primitive form with \(g>0\), and \(H=2(B-P)+V-U=t(-j,i)\) for twice the displacement between midpoints. We have \(t\ne0\). There are only \(h^{o(1)}\) choices of \(g,i\) since \(gi=r\). The length condition gives
\[
            (tj+2a)^2+(ti-2b)^2=4g(ia+jb).                  \tag{1}
\]
If \(b=0\), the right side is a fixed nonzero integer. The divisor bound for representations by two squares determines the two terms up to \(h^{o(1)}\) choices, then \(t,j\) follow.

For \(b\ne0\), treating (1) as a quadratic in \(t\) shows that
\[
              F(j)=(ia+jb)\big(g(i^2+j^2)-ia-jb\big)
\]
is an integer square. Indeed the discriminant is \(16F(j)\). The linear and quadratic factors have no common root, since at the root of the linear factor the other equals \(g(i^2+j^2)>0\).

### Nonsingular case

Suppose \(b^2+4r(a-r)\ne0\), so the quadratic has distinct roots. Write \(L=gb\) for the leading coefficient of \(F\). The change \(X=Lj,\ Y=L\sqrt{F(j)}\) gives a monic integral cubic on the right of \(Y^2\) with an integral root \(-gia=-ra\). Translating this root to zero gives
\[
                      Y^2=Z^3+A Z^2+C Z ,
             \qquad C(A^2-4C)\ne0.
\]
All coefficients are polynomially bounded. By [Aguirre, Lozano-Robledo and Peral, Proposition 1.1](https://alozano.clas.uconn.edu/wp-content/uploads/sites/490/2014/01/ALP-2-23-07.pdf) the rank is at most \(\omega(A^2-4C)+\omega(C)-1\), where \(\omega\) counts distinct prime divisors. In particular the power of two indexed by the rank is \(h^{o(1)}\).

To apply the integral-point theorem on a short Weierstrass model, put \(z=9Z+3A\), \(y=27Y\). This maps integral points injectively into those of
\[
       y^2=z^3+27(3C-A^2)z+27(2A^3-9AC).
\]
The rank is unchanged, and the new discriminant \(\Delta\) is a nonzero polynomially bounded integer. By [Alpöge and Ho, Theorem 1.1](https://arxiv.org/pdf/1807.03761), the number of integral points is at most a constant times \(2^{\mathrm{rank}}\) times \(C_0^{\omega(\Delta)}\) for an absolute constant \(C_0\). This is \(h^{o(1)}\) by the divisor estimate. Each \(j\) leaves at most two choices of \(t\).

### Singular case

If \(b^2+4r(a-r)=0\), then
\[
              F(j)=g(ia+jb)(j-b/(2g))^2 .
\]
The possible root \(j=b/(2g)\) causes no difficulty. Otherwise \(g(ia+jb)=ra+bs\) is a rational square, hence an integer square \(z^2\). Substitute \(j=(z^2-ra)/(gb)\) in
\[
         t=\frac{-2(aj-bi)\pm2(j-b/(2g))z}{i^2+j^2}.
\]
For each sign this is a nonzero proper rational function of \(z\) with numerator of degree three and denominator of degree four. Reduce to coprime integer polynomials \(N,D\) over the rationals, taking a common scaling so the ratio is unchanged. Their coefficients are polynomially bounded by fixed-degree elimination, and \(\deg D\ge1\). For integral \(z,t\), \(D(z)\ne0\) divides \(N(z)\), so divides the fixed nonzero resultant \(\operatorname{Res}(N,D)\). This resultant is polynomially bounded. Each of its \(h^{o(1)}\) signed divisors gives boundedly many possible \(z\). This proves the lemma.

## Consequences and a limit

If a set of \(M\) old points supplies the far diameter, the number of target rows at this \(P,r\) is at most \(M h^{o(1)}\). Thus a contribution of \(h^{1-\delta-\epsilon}\) rows needs at least \(h^{1-\delta-\epsilon-o(1)}\) distinct old endpoints. With \(M\le h^{\beta+o(1)}\) this rules out a large load even after summing over \(h^{0.061}\) possible near pins at \(\beta\le0.90\).

For \(\beta=1\), no analogous power saving for a single \(P,r\) follows from the mixed equations alone. For example take \(P=(0,1)\), \(r=1\), and integers \(s\equiv1\bmod 8\) in \([0.3h,0.4h]\). Put
\[
                 U=(1,s),\quad V=(s,1),\quad
                 H=\tfrac{s-1}{2}(-s,1).
\]
Include both old points \(P+(U+H\pm V)/2\). The coordinates are integral and their rows are in the strip. The two prospective common points at the far end of the side translate, \(P+H/2\) and \(P+H/2+U\), also lie in the strip. Distinct \(s\) give disjoint pairs of columns, since the two abscissas at \(s\) are centered at \(1/2-s(s-1)/4\) with half-width \(s/2\), and the center moves by more than the sum of successive half-widths at a step of eight. Thus \(O(h)\) points in distinct old columns allow \(\Omega(h)\) target rows at this one \(P\). The example asserts only the equations and column condition. It does not certify legality of the old set. A further argument must control many \(P\)'s together or use additional legality properties.
