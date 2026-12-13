# A row-pair formula for every size and a strict counting comparison

Fix \(h\ge4\). The formula below counts blackouts of every size at every width \(m\ge4\). It uses one matrix for each graph on the rows, with no order of the exceptional columns to specify. Empty columns give a useful counting theorem. At any positive weight per empty column, the largest growth rate comes from the empty pair set. More strongly, adding even one prescribed row pair to the local tests strictly decreases the growth rate. This last assertion only compares nested sets. Different balanced cuts have incomparable pair sets.

Write \(F\) for the set of pairs of rows occupied together in a column, and call that column the owner of the pair. A multicolumn below means a column containing at least two black points. Put \(W=1+\lfloor(h-1)^2/4\rfloor\), \(L=2W\), and \(q=\lfloor h^2/4\rfloor\).

## The graph determines the columns of size at least two

Use only simple graphs \(F\) in which every edge belongs to a unique maximal clique. Let \(\mathcal B(F)\) be the maximal cliques of size at least two and set
\[
 b_F=|\mathcal B(F)|,\qquad e_F=\sum_{B\in\mathcal B(F)}(|B|-1).
\]
The empty graph is allowed. Every valid board has such a graph, and the multicolumns are exactly the members of \(\mathcal B(F)\), each once.

Indeed, the row-column incidence graph has no 4- or 6-cycle by the [axis test](../../papers/enumeration/sections/sec2_setup.tex). Thus every edge has one owner and every triangle has all three edges in the same owner. Fixing an edge of a clique puts every further vertex in its owner. Conversely, the columns given by these cliques once each have neither a repeated pair nor a triangle owned by three different columns. This checks both forbidden cycles. Singletons and empty columns have no effect on this argument. In particular \(b_F\le e_F\le q\) by the [row bound](../../papers/extremal/sections/sec3_rowbound.tex).

## One matrix and a polynomial

Use letters \(\varnothing,\{1\},\ldots,\{h\}\) and the members of \(\mathcal B(F)\). Start with an empty history and no cliques used. A state stores the last at most \(L\) letters and the subset of cliques already used. Do not allow a repeated clique. Append one letter at a time, testing every new window of at most \(L+1\) letters as follows.

1. Reject a hidden tilted rectangle and reject any two tilted rectangles with the same nonempty presentation.
2. For a tilted rectangle showing one or two points, reject an axis rival. At a single white point \((x,r)\) check whether some black row in column \(x\) is adjacent to \(r\) in \(F\). For a vertical pair check membership of the pair in \(F\). For a horizontal pair check for a common black row in the two columns. For an oblique pair check whether both other corners of the axis box are black.

All checks use rectangles contained in the window. The pair set used in the two remote tests is the final \(F\), even for a pair whose owner comes later. Every tilted rectangle has span at most \(W\). Two with a common displayed point have joint span at most \(L\). A hidden rectangle is impossible in these dimensions by the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex). Together with the axis test these observations prove necessity and sufficiency for histories that use every clique. No blank padding is imposed at the actual ends.

Let \(A_F(t)\) put weight \(t\) on empty transitions, one on every other transition, and sum weights for coinciding entries. Write \(u_F\) for the start row and \(v_F\) for the indicator column of states with all cliques used. Define
\[
 D_{h,m}(t)=\sum_F t^{q-e_F}u_F A_F(t)^m v_F .
 \tag{1}
\]
Then
\[
 [t^j]D_{h,m}=\#\{\text{valid boards of size }m+q-j\},\qquad
 f(h,m)=m+q-\operatorname{ord}_0 D_{h,m},\qquad
 a_h(m)=[t^{\operatorname{ord}_0 D_{h,m}}]D_{h,m}.
 \tag{2}
\]
Each board has one final pair set and one path, with size \(m+e_F-z\) if it has \(z\) empty columns. All sizes from zero to the maximum occur by revealing black points.

One can compute the last two answers without polynomials. Store a pair (minimum cost, number attaining it), take the smaller minimum under addition and sum counts on ties, and add costs and multiply counts under multiplication. The zero element is \((+\infty,0)\). Empty transitions cost one, the initial graph costs \(q-e_F\), and all other steps cost zero. Repeated squaring takes \(\exp(O(h^2\log h))\log(2m)\) arithmetic operations. This is an arithmetic bound, since the counts can require linearly many bits in the width. Indeed, there are at most \(2^{\binom h2}\) graphs, \(2^q\) clique subsets, and at most \(\sum_{i=0}^{L}(h+1+q)^i\) histories per graph. This gives a uniform finite evaluation without knowing the threshold.

There is also a smaller denominator bound. Let \(S_F(t)\) be the local history matrix allowing only singleton and empty transitions, on full legal length-\(L\) histories of those letters. The width series for one summand of (1) has denominator dividing
\[
             \det(I-z S_F(t))^{b_F+1}.
 \tag{3}
\]
Arrange states by the subset used. Within any diagonal block, \(L\) steps flush all old multicolumns and starting symbols. Only \(S_F\) can contribute a cycle. Equivalently expand paths into \(b_F+1\) unmarked runs joined by \(b_F\) clique steps, sum each run by its resolvent and then sum the orders. Initial terms of widths less than four may be removed as a polynomial. At \(t=0\) only balanced complete bipartite graphs survive (1), and (3) uses only full singleton histories.

## A pattern that detects exactly one pair

For any pair \(e\) of distinct rows there is a word of empty and singleton columns, zero outside a block of width at most \(h\), passing the local tests with pair set \(F\) exactly when \(e\notin F\). The tests here apply on the whole infinite strip. Use zero-based coordinates.

If \(e=\{r,r+2j\}\), place black points \((-j,r+j),(j,r+j)\). The two points are the horizontal diameter of a tilted square. Its vertical diameter is the only vertical presentation that can use both black points. They cannot by themselves make a collision between two tilted rectangles, and an axis rival at two distinct columns would need black points in addition to the two used by the tilted rectangle.

For an odd gap, orient the rows, reflecting vertically if needed, so \(e=\{r,r+d\}\) with \(d>0\) odd and \(r+3<h\). This is possible except for \(h=4,\ e=\{1,2\}\). Subtract \(r\) from the row coordinates for the display. Put black points at
\[
  P=(0,d),\quad A=(1,1),\quad B=(-2,2),\quad C=(-1,3).
 \tag{4}
\]
The last three complete at \((0,0)\), which tests \(e\). The squared lengths of the three pairs of disjoint segments are
\[
 (1+(d-1)^2,2),\quad (4+(d-2)^2,8),\quad(1+(d-3)^2,10).
\]
No pair is equal for odd \(d\). Two different rectangles sharing exactly two corners and having black complements would need such an equality, since each complementary segment has the length of the common segment. Sharing only one corner would require six black points. A vertical two-point presentation from a tilted rectangle would require an oblique or horizontal integral diameter of even horizontal displacement. Here that displacement must be two. The equation \(4+y^2=z^2\) forces \(y=0\), and neither pair at distance two in column is horizontal.

For completeness, the three dot products of the two legs in each triple containing \(P\), with pivots in the displayed order of the triple, are
\[
\begin{array}{c|ccc}
PAB&d(d-3)&d+2&8-d\\
PAC&d^2-4d+2&2d&8-2d\\
PBC&2+(2-d)(3-d)&d&2-d .
\end{array}
\]
The only extra right angle is at \(P\) for \(d=3\), completing at \((-1,0)\). This tests the same pair. In the exceptional four-row case take \((0,2),(1,0),(2,3),(3,2)\). The disjoint squared lengths are \((5,2),(5,8),(9,10)\). The two right angles complete at \((0,1)\) and \((3,1)\), testing \(\{1,2\}\) both times. Again neither pair separated by two columns is horizontal. This proves the assertion.

## A single term at positive vacancy weight

For \(t>0\), let \(\lambda_F(t)\) be the spectral radius of \(S_F(t)\). One has
\[
 F\subsetneq F' \quad\Longrightarrow\quad \lambda_{F'}(t)<\lambda_F(t).
 \tag{5}
\]
The comparison holds for arbitrary pair tests, without assuming either graph is an owner graph. For every admissible owner graph \(F\),
\[
 u_FA_F(t)^m v_F \ \sim\
       C_F(t)\,m^{b_F}\lambda_F(t)^m,\qquad C_F(t)>0 .
 \tag{6}
\]

Here are the details of the boundary and insertion arguments. For singleton and empty histories, revealing a black point preserves legality. The two-tilted test is hereditary by symmetric difference. A local axis rival on two different columns would likewise have caused a collision before deletion. If the earlier tilted presentation had just one corner, that axis rectangle would have had three black corners, impossible with only singletons and blanks. A vertical presentation that was a singleton before deletion already had a black partner in its own column, so the same pair supplied the singleton test. At a singleton any black partner after deletion was already present. A hidden rectangle is excluded throughout. This proves heredity for this alphabet and arbitrary \(F\).

Every state on a cycle of \(S_F\) lies on a legal bi-infinite word. Preserve its history and turn all other columns into blanks. This connects it both ways to the all-empty history. Thus there is one cyclic component, primitive by the empty loop. The other states are transient. A sufficiently padded detecting word for \(e\in F'\setminus F\) occurs on a closed walk through the empty history for \(F\), and that walk is forbidden for \(F'\). Regard a removed state as having zero incident transitions. The cyclic block for \(F'\) is a subgraph of the cyclic block for \(F\), missing at least one positive edge. Strict Perron comparison gives (5).

Let \(T\) be the unmarked transition matrix on all histories for \(F\), including histories with old cliques, but without the subset coordinate. Repetitions of marks need not be tested by this matrix since it reads only blanks and singletons. Write \(E_B\) for a single step with letter \(B\), with the same geometric checks. Since \(T\) flushes its initial history, it has one simple peripheral eigenvalue \(\lambda=\lambda_F(t)\). Write \(v,u\) for its right and left eigenvectors, normalized by \(uv=1\). Use \(\alpha\) for the initial row and \(\mathbf1\) for the terminal column. A lone multicolumn surrounded by blanks passes the tests even against the full \(F\). Indeed a tilted rectangle uses at most two black points there. If it uses two, they are a vertical diagonal and the visible corners are in two other, empty columns. The vertical diagonal for that presentation is unique. Thus a path through this mark can start and finish at the empty history. It follows that \(uE_Bv>0\) for every \(B\), and both boundary factors are positive.

For any ordering of the \(b_F\) marks, use the resolvent \((I-zT)^{-1}\) before, between and after the matrices \(zE_B\). Its polar part is \(vu/(1-z\lambda)\). The coefficient of the highest pole is independent of the order, and summing the \(b_F!\) orders cancels the factorial from extracting coefficients. This proves (6) with
\[
 C_F(t)=(\alpha v)(u\mathbf1)\prod_{B\in\mathcal B(F)}
                    \frac{uE_Bv}{\lambda}.
\]
Consequently the sum over the balanced owner graphs, with every label required once and blanks allowed, has a single leading equivalent of degree \(q\) for every fixed \(t>0\). Take the largest \(\lambda_F(t)\) among those graphs and sum the corresponding \(C_F(t)\). For the sum over *all* graphs in (1), (5) gives just the empty graph in the leading term. At \(t=1\), the fraction of all valid blackouts with even one multicolumn is exponentially small at fixed height.

## A fixed density of black points

There is also a coefficient version. Let \(N_h(m,k)\) count valid \(k\)-point boards and fix \(0<k/m<1\) in a compact subinterval of \((0,1)\). Set
\[
 R(s)=e^s\lambda_{\varnothing}(e^{-s}),\quad P(s)=\log R(s),
 \qquad P'(s)=k/m .
\]
The last equation has a unique real solution. Uniformly on such compact subintervals,
\[
 N_h(m,k)\sim
 \frac{C_{\varnothing}(e^{-s})}
      {\sqrt{2\pi m P''(s)}}\exp(mP(s)-sk).
 \tag{7}
\]
The same estimate holds for the count with no multicolumns. The relative contribution from the other boards is exponentially small.

To see this, give each black point weight \(e^s\), so the contribution of \(F\) in the total partition sum is \(e^{s(m+e_F)}u_FA_F(e^{-s})^m v_F\). The primitive block for the empty graph is analytic in a neighborhood of any real \(s\), with a simple positive dominant eigenvalue \(R(s)\). Its all-empty loop and a loop through one singleton show that the variance rate \(P''(s)\) is positive. More explicitly, normalize the weighted transitions by the positive right eigenvector and \(R(s)\) to get an irreducible stochastic matrix \(K\). For an edge statistic \(X\) equal to the column size, put \(\mu=\mathbb E X\) in stationarity. Solve
\((I-K)g(i)=\mathbb E[X\mid i]-\mu\)
on the mean-zero subspace. The increments \(X-\mu+g(j)-g(i)\) have zero conditional mean. Their stationary second moment is the limiting variance per step, since the telescoping boundary term is bounded. Differentiating the finite matrix moment generating function twice, using the simple eigenvalue and its spectral gap, gives \(\mu=P'(s)\) and this variance \(P''(s)\). A zero second moment would force the same average on every cycle. The two loops have different averages. Finally
\(\max(1,e^s)\le R(s)\le 1+h e^s\)
by the empty and constant boundary words and the unrestricted alphabet. Convexity gives the limiting slopes zero and one.

For Fourier inversion, at frequency \(\theta\) replace \(s\) by \(s+i\theta\). Equality in the spectral radius bound on the primitive block would force the phase of every edge to be a common phase times the ratio of its endpoint phases, by equality in the triangle inequality for a peripheral eigenvector. The empty loop makes the common phase one and the one-singleton loop forces \(e^{i\theta}=1\). Thus away from zero modulo \(2\pi\) there is a uniform spectral gap. Near zero the exponent after removing the linear term is
\(-mP''(s)\theta^2/2+O(m|\theta|^3)\).
The simple eigenprojection gives the coefficient \(C_\varnothing(e^{-s})\). Integrating over \(|\theta|\le m^{-2/5}\) gives (7), and the rest is negligible by the quadratic bound and the spectral gap. Compactness makes these estimates uniform. By (5), each remaining graph has a smaller exponential rate at the real tilt, which bounds its coefficient after multiplication by \(e^{-sk}\). There are finitely many graphs.

The optimal-size coefficient is different. In the saturated range it requires \(t=0\) and a balanced owner graph. The all-empty loop and both paths used in the insertion proof have zero weight then. In particular (6) cannot be specialized by continuity to prove the conjectured single asymptotic for \(a_h(m)\).
