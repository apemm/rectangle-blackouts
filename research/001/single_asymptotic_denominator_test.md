# A polynomial gcd test for the single counting asymptotic

Fix \(h\ge4\) and let \(a_m=a_h(m)\) count the optimal blackouts. The eventual equality theorem and the finite-end marked transfer graph give a rational series \(A(z)=P(z)/Q(z)\) over \(\mathbb Q\) for these counts up to finitely many initial terms. Reduce the fraction and take \(Q(0)=1\). The denominator includes the contributions of **all** balanced partitions after summation and cancellation. Let \(r\) be its smallest positive real zero. It is the radius of convergence: the coefficients are eventually nonnegative and the saturated counts have a finite nonnegative transfer representation. Put \(d=\operatorname{ord}_r Q-1\). All of these quantities can be found using real polynomial arithmetic. [Finite transfer](row_pair_series.md)

Form the two polynomials
\[
 G=\gcd(Q,Q',\ldots,Q^{(d)}),\qquad
 H=\gcd_{\mathbb Q(r)[z]}\!\left(G(z),\ z^{\deg G}G(r^2/z)\right).    \tag{1}
\]
When \(d=0\) use \(G=Q\). Take \(H\) monic. Then
\[
 a_m\sim C_h m^{q_h}r^{-m}\quad(C_h>0)
 \quad\Longleftrightarrow\quad
 d=q_h\quad\hbox{and}\quad H(z)=z-r.                                 \tag{2}
\]
If (2) holds,
\[
 C_h=\frac{1}{q_h!}\lim_{z\to r}(1-z/r)^{q_h+1}\frac{P(z)}{Q(z)} .
\]
Thus a reduced scalar denominator suffices to decide the one-term question at a specified height. The gcd test uses no common multiple of the periods and needs no complex root isolation.

To prove it, \(|A(t\zeta)|\le A(t)\) for \(|\zeta|=1,\ 0<t<r\), up to a bounded initial polynomial if one was removed. Thus no pole on \(|z|=r\) has order greater than \(d+1\). The roots of \(G\) are precisely the poles of order at least \(d+1\), and \(r\) is a simple root of \(G\). All its roots have modulus at least \(r\). A common root \(\alpha\) in (1) puts both \(\alpha\) and \(r^2/\alpha\) among these roots, forcing \(|\alpha|=r\). Conversely a root on that circle has \(r^2/\alpha=\overline\alpha\), also a root since \(G\) has real coefficients. It follows that \(H\) consists of the simple factors of the top-order poles on the circle. Lower-order poles there are harmless for a leading equivalent.

Partial fractions now give a sum of distinct unit phases at order \(m^d r^{-m}\). Each coefficient at that order is nonzero because the fraction was reduced. If a finite sum of distinct unit phases converges to a constant, every nonconstant coefficient must vanish: multiply by the inverse of that phase and take Cesàro means. Hence one leading constant occurs precisely when \(H=z-r\), and matching the proposed power also requires \(d=q_h\). The coefficient at the real pole is positive by the nonnegative coefficients. This establishes (2); identifying \(C_h\) with the boundary weight times a specific product of insertion rates requires a separate geometric argument.

## A four-row certificate modulo seven

For four rows the certified reduced denominator has \(r\) a root of the irreducible factor \(g_{20}\), of multiplicity five. In the notation of the coefficient file \(G=g_{11}g_{20}g_{21}\) up to a nonzero constant. Its degree is 52. I checked (1) by the following small computation in \(\mathbb F_7[z]\):
\[
 g_{20}(4)=0,\qquad
 \gcd\!\left(G(z),z^{52}G(2/z)\right)=z+3 ,
\]
where \(2=4^2\bmod7\). For reproduction, multiply the three factors with exponent five in the linked coefficient file, reducing modulo seven. If the coefficients of \(G\) in ascending order are \(b_0,\dots,b_{52}\), reverse \((b_i2^i)_{i=0}^{52}\) to get the ascending coefficients of the second polynomial. Apply the ordinary Euclidean algorithm and normalize the answer to be monic. [Four-row coefficient file](../../papers/enumeration/anc/four_row_gf.txt)

Because \(g_{20}\) is the minimal polynomial up to scalar and its leading coefficient is a unit modulo seven, specialization \(r\mapsto4\) is valid for these inputs. Both polynomials retain degree 52. The rank of their Sylvester matrix over the number field is at least its rank after specialization: a minor nonzero modulo seven was already nonzero over the number field. As an independent check, Gaussian elimination gave rank 103 for the 104-by-104 Sylvester matrix modulo seven. Thus the original gcd has degree at most one. The root \(r\) gives degree at least one. This independently certifies absence of a second leading phase, using the paper's identification of the positive root and its reduced denominator. The four-row single equivalent itself was already proved in the paper. [Four-row growth theorem](../../papers/enumeration/sections/sec5_four.tex)

## Certifying the gcd over a finite field

The reduction modulo seven is an instance of a complete certificate for a specified height. Let \(F\in\mathbb Z[z]\) be the primitive irreducible polynomial of \(r\). Clear the rational denominators in \(G\). At any prime \(p\) avoiding the leading coefficients of \(F,G\) and the constant coefficients of both, choose a root \(a\) of \(F\bmod p\) in \(\mathbb F_p\). The degree of
\[
 \gcd_{\mathbb F_p[z]}\!\left(G(z),z^{\deg G}G(a^2/z)\right)
\]
is an upper bound for \(\deg H\). Consequently a linear gcd proves the absence of a second leading phase over the complex numbers. For this statement \(r\) must already be identified as the smallest positive pole and the reduced denominator must be certified.

At every such specialization the Sylvester matrices retain their size. Any minor vanishing in \(\mathbb Q(r)\) vanishes after specialization: write the minor as a polynomial in \(r\), then use divisibility by \(F\) and exclude the cleared denominators. Conversely take one nonzero minor of maximal rank. Its polynomial representative and \(F\) have a nonzero integer resultant after denominators are cleared. Away from prime divisors of this integer it is nonzero at **every** root of \(F\bmod p\). Hence all eligible specializations outside finitely many primes recover \(\deg H\) itself.

There are infinitely many primes where \(F\) has a root. For completeness, if only finitely many primes divided its nonzero integer values, take their product \(b\), and an integer \(t\) with \(c=F(t)\ne0\). The integer \(F(t+bcn)/c\) is \(1\bmod b\), and its absolute value grows without bound. A prime divisor of this quotient contradicts the choice of \(b\). Thus whenever the single leading phase exists, a one-prime certificate of the kind used at height four exists. The argument gives no small uniform prime or uniform control of the degree \(d\).

There is also a version entirely over rational polynomials. Put
\[
 U(x)=\operatorname{Res}_z\!\left(G(z),z^{\deg G}G(x/z)\right).
\]
Up to a nonzero scalar it is the product of \(x-\alpha\beta\) over ordered pairs of roots of \(G\), counted with multiplicity. At \(x=r^2\), both roots must be on the circle of radius \(r\), so \(\beta=\bar\alpha\). Every such root of \(G\) is simple. The multiplicity of \(r^2\) in \(U\) therefore **counts** the distinct leading phases, including the positive real phase. In particular, simplicity of this real root and \(d=q_h\) together decide (2).

## How several recurrent components can give one constant

There is a positive interpretation before reducing the denominator. In the trimmed finite-end saturated graph let \(R\) be the greatest spectral radius on an accepting path and \(K\) the largest number of components of radius \(R\) occurring on one such path. These components include their used-label sets. For a chain \(\gamma=(C_1,\ldots,C_K)\) of that maximal length, let \(\delta_i\) be the period of \(C_i\), and \(g_\gamma=\gcd(\delta_1,\ldots,\delta_K)\).

Separate an accepting walk at its first entrance \(x_i\) and last exit \(y_i\) in each \(C_i\). Keep the exterior and the connecting pieces, including their edges crossing the component boundaries, in a tuple \(b\). Write \(t_b\) for their total length and \(W_b\) for their multiplicity including endpoint weights. No other critical component occurs in these pieces. Choose cyclic class indices \(j_i\) advancing by one on an edge. Let \(v_i,u_i\) be the right and left Perron vectors, normalized by \(u_i v_i=1\). Define
\[
 \ell_b=t_b+\sum_i(j_i(y_i)-j_i(x_i))\pmod {g_\gamma},\qquad
 w_b=W_b R^{-t_b}\prod_i v_i(x_i)u_i(y_i).
\]
The sum of the \(w_b\) converges since the connecting pieces have only subcritical internal states. The leading expansion is
\[
 \frac{a_m}{m^{K-1}R^m}=
 \frac1{(K-1)!}\sum_\gamma g_\gamma
       \sum_{\substack{b:\ \ell_b\equiv m\bmod g_\gamma}} w_b +o(1).     \tag{3}
\]
For fixed \(b\), the internal times \(n_i\) satisfy prescribed residues modulo \(\delta_i\) and have sum \(m-t_b\). The generating function for those allocations, after the fixed residues are removed, is \(\prod_i(1-z^{\delta_i})^{-1}\). Its poles of order \(K\) are precisely the \(g_\gamma\)-th roots of unity. On an admissible residue this gives leading factor \(g_\gamma m^{K-1}/((K-1)!\prod_i\delta_i)\). Cyclic Perron asymptotics multiply it by \(\prod_i\delta_i\) and the displayed vector entries. Bounded internal times lose one allocation dimension for \(K\ge2\); for \(K=1\) the sole internal time tends to infinity. Subcritical connector lengths have an exponentially decreasing tail after scaling by \(R^{-t_b}\), so the fixed-connector computation can be summed. Shorter critical chains disappear on this scale. This proves (3) and gives \(K-1=d,\ R=1/r\) from the positive average.

In particular, if every maximal chain has gcd one, its term in (3) is constant even when individual components are periodic. Distinct chains can also contribute weights that sum to a constant. The criterion in (2) checks the aggregate. A primitive component with all insertions is one way to obtain the proposed degree and a single constant.

One local sufficient test for primitivity uses the ambient singleton language. If a legal singleton in a returning word can be duplicated, with both old endpoint histories preserved, the component has two paths between the same states whose lengths differ by one. Closing them with the same return gives period one. A one-label return can serve the same purpose if the double can be replaced by its two singleton endpoints in succession: projecting onto one endpoint gives the shorter path. The ability to return a label alone supplies two projections of the *same* length and supplies no such period change. Proving an all-height assertion about maximal components, or proving the two polynomial identities in (2) uniformly, remains open.
