# Counting saturated boards by the components they visit

12 December 2026

The [component product formula](component_label_product.md) separates the labels that can be inserted in the interior of a long run. Here I use it on whole boards, with the actual two ends and with no assumption of irreducibility. The leading coefficient is a **positive** sum. In particular there is a criterion for its degree that does not use cancellations of complex poles.

For a given height \(h\ge4\) put \(q=\lfloor h^2/4\rfloor\), and use the usual memory \(L\). Use unordered balanced row cuts once each and labeled boards. At all sufficiently large widths, every optimum has all \(q\) cross pairs of one such cut once each as doubles and is otherwise singleton. Use the [positive local tests](segment_width.md#relative-obstructions) of that full owner graph even on a word in which some labels have temporarily been erased.

## The record of a board

Project the board to a singleton word by keeping the smaller row of every double. This is deterministic and preserves legality. Read its length-\(L\) histories at times \(L,\ldots,m\), the time being the column just read. They form a path in the full singleton graph. The test as each new column arrives includes all frames ending there. In particular, unprescribed corners and finite ends are included. Each strongly connected component is visited in at most one interval of times.

Call a visit from time \(a\) through time \(b\) long when \(b-a\ge3L\). For large \(m\) there is a long visit since there are only finitely many components. Let \(\rho\) be the **greatest Perron root among the long visits**. Keep the ordered list
\[
                    T=(C_1,\ldots,C_t)
\]
of all long visits with that root. Include the cut in the data of \(T\). The list is nonempty and \(\rho>0\). A transient singleton vertex without a loop cannot have a long visit.

Write \(U_i=\{f:\kappa_{i,f}>0\}\) for the labels admitting a return to \(C_i\), using its own insertion factors and Perron vectors. Set
\[
              U=\bigcup_i U_i,\qquad s=|U|,\qquad
              E=\{\text{all cross pairs}\}\setminus U .
\]
Delete the higher point of every double of \(U\), preserving each column and the projection. In the \(i\)-th recorded visit keep the states at times \(a_i+L\) and \(b_i-L\), called \(u_i,v_i\), and remove from the record the intervening walk of length
\[
                         n_i=b_i-a_i-2L\ge L .
\]
I call this walk the interior. The exterior record \(\sigma\) consists of the remaining word pieces, with these \(t\) gaps and the endpoint histories specified, and the list \(T\). Store neither the lengths \(n_i\) nor the times \(a_i,b_i\). Write \(d=d(\sigma)\) for the number of columns outside the interiors, so \(m=d+\sum_i n_i\). The first \(L\) columns are included in \(d\).

Three facts make this a finite-state construction.

1. Every double at a time \(j\) with \(a_i<j\le b_i-L\) has label in \(U_i\). Delete all other extra points. The history just before \(j\) and the one \(L\) singleton steps afterwards are precisely the projected states in \(C_i\). The positive tests still hold. This gives a nonzero isolated insertion matrix entry for that label. In particular, after erasing \(U\), the two recorded histories at each gap are pure singleton histories, with no residual labels in the interior.
2. To generate the records, it suffices to generate words with exactly the labels of \(E\) once each and a legal projected path with list \(T\). Cut the specified interiors out as above. Equivalently leave a gap at each pair of indicated states that can be joined inside \(C_i\) in some length at least \(L\). Retain exactly \(L\) steps of each recorded visit before its gap and \(L\) steps after. The neighboring states of the visit, if present, must be outside \(C_i\). Impose the finite beginning and end tests as usual. Any singleton fillings of length at least \(L\) joining these states work. Their consecutive histories stay in \(C_i\), and every frame meeting a join is checked by the transfer on one side or the other. The list \(T\) is unchanged. This also proves that the partition into pieces is recovered from the filled projected word.
3. For fixed \(T\) the number of exterior records at length \(d\) is \(O_h(B^d)\) for some \(B<\rho\), with a constant allowed for small \(d\). Indeed all other visits with root at least \(\rho\) have bounded length. There are only finitely many visits, so apart from a bounded number of columns, all walks in the exterior use matrices of strictly smaller radius. The residual label positions and identities cost at most a fixed polynomial in \(d+1\), by projection. Choose \(B\) strictly between the largest smaller root and \(\rho\), absorbing all polynomial factors. For \(\rho=1\) and no smaller positive root the exterior lengths are bounded.

For item 2, it is harmless to define the exterior family using words with the labels \(E\) alone even before showing a full board exists. At long enough admissible interior lengths the product formula below gives a simultaneous insertion of all of \(U\).

## Constants

Use positive left and right Perron vectors \(\ell_i,r_i\) of \(C_i\), normalized by \(\ell_i^\top r_i=1\). Let \(p_i\) be the period and \(g=\gcd(p_1,\ldots,p_t)\). For a record choose \(b'_i\) to be the residue modulo \(p_i\) of a walk from \(u_i\) to \(v_i\) in \(C_i\). Define
\[
\begin{aligned}
   W_T(j)&=\sum_{\substack{\sigma\\d(\sigma)+\sum_i b'_i\equiv j\bmod g}}
        \rho^{-d(\sigma)}\prod_i r_i(u_i)\ell_i(v_i),\\
   K_T&=\sum_{\phi}\prod_{i=1}^t
       \left(s_i!\prod_{\phi(f)=i}\kappa_{i,f}\right),
     \qquad s_i=|\phi^{-1}(i)|.
\end{aligned}
\]
The second sum assigns each \(f\in U\) to exactly one \(i\) with \(f\in U_i\), and includes the empty assignment when \(s=0\). It is strictly positive. The first sum converges exponentially by item 3. It can be computed by finite matrices. Group by the finitely many endpoint histories and visit orders, count exterior records by \(d\bmod g\), and evaluate the resulting rational series at \(1/\rho\). One may use a separator symbol at each gap, storing the two histories and checking the existence of the internal walk. All choices of visit boundaries are determined on the projected word with the specified gaps, so no multiplicity from nondeterministic witnesses should be included. Only the labels in \(E\) need a used-label index in this calculation.

Let \(A_T(m)\) count the full saturated boards with this projected list. Put
\[
                          D_T=s+t-1 .
\]
Then at fixed \(h\), on every residue \(j\bmod g\),
\[
 \boxed{\displaystyle
 A_T(m)=\rho^m m^{D_T}
           \left(\frac{gK_T}{D_T!}W_T(j)+O_h(1/m)\right).}       \tag{1}
\]
If \(W_T(j)=0\), there are no boards of this type on the residue, even at lower polynomial order.

## Proof of (1)

First count only placements for which the \(s\) erased labels are all inserted in the interiors, with the last \(L\) columns of each interior still singleton. For any assignment \(\phi\), at the fixed lengths and fixed record the exact multiplicity is
\[
                   \prod_i (B_{\phi^{-1}(i)}(n_i))_{u_i v_i},
\]
using [the matrix for a return](component_label_product.md#the-path-formula). The actual words agree with the recorded pure histories at each joint, and the canonical projection of any such internal path must stay in its component. Conversely cutting at the indicated times gives this product. Placement within \(L\) of another double in the same interior was allowed in that matrix.

For permitted lengths in component \(i\) the leading term of its factor is
\[
       \rho^{n_i}p_i r_i(u_i)\ell_i(v_i)\,
                 n_i^{s_i}\prod_{\phi(f)=i}\kappa_{i,f}.
\]
For \(s_i>0\) the error is \(O_h(\rho^{n_i}(1+n_i)^{s_i-1})\). For \(s_i=0\) it is exponentially smaller by the periodic Perron theorem. Outside the required length residue the matrix entry is identically zero by deletion. Finitely many initial length exceptions to reachability cause no problem with these bounds.

For \(N=m-d\) the needed power sum at \(N\equiv\sum b'_i\bmod g\) is
\[
    \sum_{\substack{\sum n_i=N,\ n_i\ge L\\ n_i\equiv b'_i\bmod p_i}}
           \prod_i n_i^{s_i}
       =\frac{g\prod_i s_i!}{(\prod_i p_i)D_T!}\,N^{D_T}
                          +O_h((1+N)^{D_T-1}).                \tag{2}
\]
For a direct proof, the series for one factor is obtained by applying \((z\,d/dz)^{s_i}\) to \(z^{n_{i,0}}/(1-z^{p_i})\), where \(n_{i,0}\) is the first allowed length. At each \(p_i\)-th root \(\omega\) the leading coefficient in powers of \(1-z/\omega\) is \(s_i!\omega^{b'_i}/p_i\) at order \(s_i+1\). Only the common \(g\)-th roots can attain order \(s+t\). Their sum gives (2). When \(D_T=0\) the congruence sum is exactly one at sufficiently large allowed lengths. Replacing any factor by an error term loses at least one power, with the sole-factor exponential error sufficient in this last case.

The \(p_i\)'s cancel. Sum the records and replace \((m-d)^{D_T}\) by \(m^{D_T}\) with a relative scale error \(O_h((1+d)/m)\) for \(d\le m/2\). The remaining tail is exponentially small by item 3. This gives the main term.

If \(s>0\), a placement omitted so far has some erased label in the exterior or among the last \(L\) steps of an interior. For fixed record and lengths there are \(O_h((d+1)m^{s-1})\) choices for the erased positions and identities. For each, the projected interior words and the record determine the full board. There are \(O_h(\rho^{m-d})\) such words and \(O_h(m^{t-1})\) length choices. Summing using item 3 gives the error term in (1). If \(s=0\) there were no omissions. Every board, even an omitted one, gives a record with the required residue under deletion. This proves the vanishing claim.

## The asymptotic on any width

Take \(P\) to be the least common multiple of the component periods in the finite set of graphs, or any common multiple. At residue \(j\bmod P\), among lists with \(W_T(j)>0\) first maximize \(\rho\) and then \(D_T\). Call these maxima \(\rho_j,D_j\). Set
\[
                C_j=\sum_{T\ {\rm attaining\ both}}
                       \frac{g_T K_T W_T(j)}{D_j!}.
\]
There is a contributing list at each residue by eventual saturation. Thus for all \(h\ge4\), as \(m\to\infty\) at fixed height,
\[
               a_h(m)=\rho_j^m m^{D_j}(C_j+O_h(1/m)),
                \qquad j=m\bmod P,\qquad C_j>0 .              \tag{3}
\]
All calculations here allow ties between cuts. For large \(h\) every \(\rho_j\ge\lambda_Q\) by the [full-count lower bound](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count), so smaller components need only occur inside exterior records. In particular [the row count](component_heavy_rows.md) shows the exceptional label set entering the exterior calculation has size \(O(h(\log\log h)^2)\) in every leading list. This generalizes the residue conclusion by separating the factors that come from insertions and from visits to more than one maximizing component.

For the proposed equivalent \(C_h m^q\rho_h^m\) it is necessary and sufficient that the bases agree, the degrees all equal \(q\), and the displayed positive sums \(C_j\) agree. In terms of realizable leading lists the degree condition is
\[
             \max_{T:\rho=\rho_j,\ W_T(j)>0}
                              (t-1-|E|)=0.                    \tag{4}
\]
There is no assumption of a unique component in this test. If a list of two or more components of globally maximal singleton rate has a nonempty exterior family and covers every label, it gives degree above \(q\) on some residue. Conversely if the globally maximal components admit every label, no two in a single cut communicate, and they are primitive, (1) gives the single equivalent directly. The conditions in (4) and equality of the leading constants still require information about the graphs for a conclusion uniform in height.


The [finite difference check](check_component_chains.py) verifies the leading coefficient of (2) in 288 examples by multiplying integer sequences directly. It tests the cancellation of periods in the length sum. It does not establish the component hypotheses for any particular strip.
