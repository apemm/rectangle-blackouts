# Projection densities of large blackouts

I keep the full distribution of the numbers of black points on parallel lines in the [projection argument](square_projection.md). Two consequences follow.

* The universal constant \(2.63008\ldots\) in that argument admits a strict reduction. I give a one-dimensional minimum for the new bound. The obstruction is that perpendicular projections of a single distribution have a common sum of second moments after rescaling, whereas the optimal line densities for the different angles do not.
* If the black points become uniformly distributed in the square, the bound becomes
\[
 \limsup_{n\to\infty}
 \frac{m(\log n)^{1/3}}{n^{4/3}}
 \le \left(\frac{15\pi^2}{2(53\log 2-29)}\right)^{1/3}
 =2.12291\ldots .                                                     \tag{1}
\]
Here \(m\) is the number of black points. It suffices that the point distributions become uniform after averaging over the eight symmetries. This result does not assert that optima are uniformly distributed.

The power of \(n\) has not changed. The main result below is a bound that depends on the limiting spatial distribution.

## A finite inequality using all line counts

Let \(N=n-1\), where \(n\ge4\). Consider \(m>0\) black points in a valid blackout. Write \(\mu_n\) for the probability measure that puts mass \(1/m\) at each point after dividing the coordinates by \(N\) and shifting the center to the origin. Replace this measure by its average over the eight symmetries.

For each ordered coprime positive pair, call the larger coordinate \(i\) and the smaller \(j\). Both orders occur in the final sum when \(i>j\). Put
\[
 s=i+j,\qquad S=Ns+1,\qquad q=\frac{Nj}{S},\qquad b=1-2q.
\]
This normalization counts the full integer range of the line coordinate. Project \(\mu_n\) to
\[
                   z=\frac{N}{S}(iy-jx).
\]
The possible values are centers of the \(S\) consecutive intervals of length \(1/S\) partitioning \(I=[-1/2,1/2]\). Spread the mass at each center uniformly over its interval and denote the resulting probability density by \(f\). Define
\[
 a_q(z)=1+\mathbf1_{\{|z|< b/2\}},\qquad
 U_f(t)=\int_I a_q(z)(f(z)-t)_+\,dz,\qquad
 G_{q,\epsilon}(f)=\frac12\int_0^\infty (U_f(t)-\epsilon)_+^2\,dt .
\]
Values of densities at the finitely many endpoints do not matter. Write \(G_q=G_{q,0}\). Then
\[
              n^2-m\ \ge\ \sum_{\rm ordered\ pairs}
                    \frac{m^3}{S^2}G_{q,4S/m}(f).                    \tag{2}
\]
The axis term of the preceding argument can also be added on the right.

To see this, first work in one orientation of the actual board. For the two equal-sign cases use the strips of the projection proof. In unscaled coordinates these are \(iy-jx\le(i-j)N\) and \(iy-jx\ge0\). In either strip, take triples with all their points in it. Their two legs have directions \((i,j),(-j,i)\), with both multipliers positive in the first strip and both negative in the second. Their fourth point has horizontal coordinate between those of the two ends and line coordinate \(iy-jx\) equal to that of the second end, which ensures the fourth point lies inside. The other two sign cases follow by rotating the board. As before, every counted triangle consumes a different white point. If the original ordered pair had its larger coordinate second, a reflection exchanges the roles.

Each line of the first direction occurs once or twice according to \(a_q\). Indeed the doubled lines have integer coordinates from 0 to \((i-j)N\) inclusive, exactly \(bS\) consecutive central bins. On a line with \(l\) points the first ranks in a given strip are \(0,\ldots,l-1\). Thus for the density \(f_0\) of the actual orientation the number of entries with first rank at least \(k\) is exactly \(mU_{f_0}(kS/m)\). Each second rank occurs at most \(2S\) times. The sum of second ranks over any \(T\) entries is at least \((T-2S)_+^2/(4S)\), by filling ranks from zero. Sum this over \(k\ge1\) to count products of ranks.

For \((k-1)S/m\le t<kS/m\) the decrease of \(U_{f_0}\) from \(t\) to \(kS/m\) is at most \(2S/m\), since \(\int_I a_q\le2\). Integrating over these intervals therefore gives the equal-sign lower bound
\[
           \frac{m^3}{4S^2}\int_0^\infty (U_{f_0}(t)-4S/m)_+^2\,dt.
\]
The same bound holds with the rotated density for the opposite signs. Average the whole inequality over board symmetries. The functional is convex in the histogram because the positive part and the squared positive part are convex and nondecreasing. Both averages of densities give \(f\). This proves (2). In particular averaging did not require a fractionally colored board to satisfy any rectangle condition.

## The cost of deviating from the best histogram

For \(0<q<1/2\), set
\[
 u=\frac1{1+2\sqrt q+2q},\qquad v=(2+1/\sqrt q)u.
\]
Let \(f_*\) be \(u\) on the center of length \(b\) and \(v\) on the two tails of total length \(2q\). This is a probability density. Write \(D=\tfrac12\int_I|f-f_*|\). I claim that
\[
 G_{q,\epsilon}(f)\ge
      g(q)+\frac{2}{15}D^3-2\epsilon,\qquad
 g(q)=\frac23\left(\frac{1+\sqrt q}{1+2\sqrt q+2q}\right)^2.          \tag{3}
\]
In particular the unique minimizer at zero error is \(f_*\). This applies to arbitrary probability densities.

Indeed \(U_*(t)=2b(u-t)_++2q(v-t)_+\). Direct integration gives
\[
 \tfrac12\int U_*^2=g(q),\qquad
 2\int_0^u U_*=\int_0^v U_*,\qquad
 \int_0^\infty U_*=bu^2+qv^2\le2.
\]
For the first identity one may integrate the two linear pieces, with values \(2bu+2qv,2q(v-u),0\) at \(0,u,v\). Use
\[
 \tfrac12(U_f-\epsilon)_+^2
 \ge \tfrac12 U_*^2+U_*(U_f-U_*-\epsilon).
\]
In expanding \(U_f-U_*\), the linear terms from the tangent to \((f-t)_+\) at \(f_*\) integrate to zero. Their coefficient at \(z\) is
\(a_q(z)\int_0^{f_*(z)}U_*(t)\,dt\), constant by the second identity.

The remaining terms are nonnegative. On a region of length \(\ell\) where \(f_*=w\) and \(a_q=a\) are constant, consider just those \(z\) with \(f(z)<w\). For \(f(z)<t<w\) the remainder from the positive part is \(t-f(z)\), and \(U_*(t)\ge a\ell(w-t)\). Its integrated contribution is at least
\[
 \frac{a^2\ell}{6}\int_{\rm region}(w-f)_+^3\,dz
 \ \ge\ \frac{a^2}{6\ell}\left(\int_{\rm region}(w-f)_+\,dz\right)^3.
\]
Sum this over the center and the union of the tails. The two deficits add up to \(D\). By Hölder the sum is at least
\[
 \frac{D^3}{6(\sqrt b/2+\sqrt{2q})^2}\ge \frac{2D^3}{15}.
\]
This proves (3).

## A strict universal bound

Put \(x_n=\int x^2\,d\mu_n=\int y^2\,d\mu_n\). Reflection gives \(\int xy\,d\mu_n=0\). Write
\[
 d(q)=(1-q)^2+q^2,\qquad
 V(q)=\int z^2 f_*(z)\,dz=\frac{u b^3+v(1-b^3)}{12}.
\]
Use the continuous extensions of \(g,V\) at 0 and \(1/2\). The variance of the histogram in (2) is
\[
 \int z^2 f(z)\,dz=
       ((1-q-1/S)^2+q^2)x_n+\frac1{12S^2}.
\]
Since \(4z^2\in[0,1]\), total variation gives \(D\ge4|d(q)x_n-V(q)|-O(1/S)\). Define
\[
 B= \min_{0\le x\le1/4}
 2\int_0^{1/2}\left[g(q)+\frac{128}{15}|d(q)x-V(q)|^3\right]dq .
\]
Then
\[
 \limsup_{n\to\infty}\frac{f(n,n)(\log n)^{1/3}}{n^{4/3}}
             \le \left(\frac{\pi^2}{2B}\right)^{1/3}.                \tag{4}
\]
This improves the projection bound strictly. Indeed \(V(0)/d(0)=1/12\) and \(V(1/2)/d(1/2)=1/6\). No \(x\) makes the continuous error term vanish everywhere. Compactness makes the minimum of the integrated error positive.

For (4) it suffices to work along sequences on which the normalized size is bounded below by a positive constant and \(x_n\) converges. Retain \(s\le Z=n^{1/3}/\log n\). Then \(4S/m=o(1)\) uniformly, \(S\sim ns\), and \(q=j/s+o(1)\). For continuous \(H\) on \([0,1/2]\) the primitive direction sum satisfies
\[
 \sum_{\substack{\text{ordered pairs}\\s\le Z}}
      \frac{H(j/s)}{s^2}
 =\left(\frac6{\pi^2}\,2\int_0^{1/2}H(q)\,dq+o(1)\right)\log Z.        \tag{5}
\]
Here, as above, \(j\) denotes the smaller coordinate. This follows from the Möbius calculation in the projection proof for piecewise linear functions, then by uniform approximation. Apply (3) in (2), use (5), and note \(\log Z\sim(\log n)/3\).

### A numerical bound with rational endpoints

In particular the right side of (4) is less than \(2.62987\). Here is a reproducible lower sum for the gain in \(B\). Divide the possible \(x\) into 250 intervals \([k,k+1]/1000\) and \(t=\sqrt q\) into 700 intervals \([j,j+1]/1000\), discarding \(q>0.49\) from the nonnegative gain. With \(r,R\) the squared endpoints in a \(t\)-interval, \(d\) decreases there. Write
\[
              12 V=1+b(1+b)(1-u).
\]
Bound \(V\) below by using \(b(R),u(r)\) and above by \(b(r),u(R)\). Let \(\Delta\) be the distance between this interval for \(V\) and \([k d(R),(k+1)d(r)]/1000\), zero if they meet. Round each \(256(R-r)\Delta^3/15\) down to a multiple of \(10^{-12}\). The least of the 250 row sums is \(71971826/10^{12}>1/15000\), at \(k=160\).

The [rational calculation](check_square_density.py) uses this last weaker increment over \(2\int_0^{1/2}g=(\log(2+\sqrt2)+1-\sqrt2)/3\). It bounds the logarithms below by the first 24 terms of the series for \(2\operatorname{arctanh}((x-1)/(x+1))\), and \(\pi\) above by Machin's identity and alternating arctangent sums. It also checks the upper decimal \(2.122918\) for (1).

## A bound for any limiting distribution

On a subsequence with normalized sizes converging to \(C>0\), pass to a further subsequence on which \(\mu_n\) converges weakly to \(\mu\). Let \(\nu_q\) be its projection by \((x,y)\mapsto(1-q)y-qx\). For a measure, use
\[
 U_{\nu_q}(t)=\int_I a_q(z)\,d(\nu_q-t\,dz)_+(z),\qquad
 G_q(\nu_q)=\tfrac12\int_0^\infty U_{\nu_q}(t)^2\,dt,
\]
where the positive part is that of a signed measure. In this notation
\[
                 C^3 \frac{2}{\pi^2}
                      \left(2\int_0^{1/2}G_q(\nu_q)\,dq\right)\le1.   \tag{6}
\]

To justify the limit, the positive mass on any open interval of \(I\) is the supremum of integrals against continuous functions taking values in \([0,1]\) and supported in that interval. Here \(U\) is the sum of the positive mass on all of \(I\) and on the open center interval. Thus \(U\) is lower semicontinuous under weak convergence even when \(q\) varies, by using test functions supported strictly inside the limiting center. For any sequence of directions with \(j/s\to q_0\), the corresponding histograms converge weakly to \(\nu_{q_0}\), since the bin widths and the errors in their linear maps vanish. Fatou's lemma yields
\[
              \liminf G_{q,4S/m}(f)\ge G_{q_0}(\nu_{q_0})
\]
in the retained range. The limiting function of the angle is lower semicontinuous by the same argument. Every continuous minorant of it is a uniform lower bound for the finite coefficients up to \(o(1)\), by compactness and the displayed sequential assertion. Apply (5) to such minorants and take an increasing sequence converging to the limiting function, which proves (6). One may use the minorants \(\min\{k,\inf_t[G_t(\nu_t)+k|q-t|]\}\).

For uniform \(\mu\) the projected density has height \(1/p\) on the center of length \(b\), and falls linearly to zero in the two tails, where \(p=1-q\). Thus, with \(w=(1-pt)_+\),
\[
 U_{\nu_q}(t)=\frac{2bw+qw^2}{p},\qquad
 G_q(\nu_q)=\frac{4b^2/3+bq+q^2/5}{2p^3}.
\]
The angular mean is
\[
 2\int_0^{1/2}G_q(\nu_q)dq=
     \int_{1/2}^{1}\frac{53p^2-41p+8}{15p^3}\,dp
     =\frac{53\log 2-29}{15}.
\]
Inserting this in (6) gives (1).
