# A product formula inside one component, including the periodic case

12 December 2026

Fix a balanced row cut and impose the tests for its entire owner graph, including when some labels are omitted. Write \(q=\lfloor h^2/4\rfloor\) and \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). Take any recurrent component \(C\) of the full singleton graph, with matrix \(M\) and Perron root \(\lambda\). Use the convention of a row for the start and a column for the end of a walk. Write \(\ell,r\) for its positive left and right Perron vectors, with \(\ell^\top r=1\).

Let \(E\) be a subset of the \(q\) cross pairs. Define the matrix \(B_E(m)\) by counting legal paths from one full history of \(C\) to another, appending \(m\) columns. The initial history consists of \(L\) singletons. The appended columns contain exactly one double for each member of \(E\) and otherwise singletons. The final \(L\) columns must be singletons. In particular \(B_\varnothing(m)=M^m\). For a label \(f\), let \(D_f\) count paths appending that double followed by \(L\) singletons, between the same sets of states. Put
\[
               d_0=L+1,\qquad
            \kappa_f=\lambda^{-d_0}\ell^\top D_f r .
\]
The positive tests in the [segment formula](segment_width.md#relative-obstructions) are imposed with the owner graph held fixed. The matrices count words, without multiplicity from choosing how to delete a point.

## The path formula

For \(s=|E|\ge1\), entrywise at fixed height,
\[
     \boxed{\displaystyle
      B_E(m)=m^s\left(\prod_{f\in E}\kappa_f\right)M^m
                                 +O_h(m^{s-1}\lambda^m).}       \tag{1}
\]
If any member of \(E\) lacks a return to \(C\), the left side is identically zero. Conversely every set of individually returning labels can be used together. For fixed positive boundary vectors \(a,b\) this gives
\[
         \frac{a^\top B_E(m)b}{m^{|E|}a^\top M^m b}
                        =\prod_{f\in E}\kappa_f+O_{h,a,b}(1/m).
\]
In particular taking \(a=\ell,\ b=r\) gives the single equivalent with base \(\lambda\) and leading constant \(\prod\kappa_f\) for every returning set. These statements allow arbitrary period.

To prove this, remove one point from each double. The result is a legal singleton path with the original endpoints, by positivity. A walk between vertices of a single strongly connected component cannot leave that component. Thus every intervening complete singleton history in the original path also belongs to \(C\). In particular any nonzero entry of \(D_f\) has a positive entry of \(M^{d_0}\) in the same location. Deleting all extra points except the one belonging to \(f\) shows that \(B_E(m)\) vanishes if that label cannot return. Conversely a positive entry of \(D_f\) gives a return by closing through \(C\). A one-label return gives such an entry, using full singleton histories and, if necessary, prolonging the singleton parts inside \(C\). Thus the returning labels are exactly those with \(\kappa_f>0\), and their returns can be concatenated using internal paths.

Two doubles at distance at most \(L\) occur in only \(O_h(m^{s-1})\) possible choices of labeled positions. For fixed positions deterministically deleting one specified point per label is injective, since the doubles are known. The remaining word has at most \(O_h(\lambda^m)\) choices by the positive Perron vector. These nearby placements therefore fit the error in (1).

For all other placements write \(R(z)=(I-zM)^{-1}\). The generating matrix is exactly
\[
            \sum_{\sigma}
                R(z)\,z^{d_0}D_{\sigma_1}R(z)
                             \cdots z^{d_0}D_{\sigma_s}R(z),
                                                                  \tag{2}
\]
summing over all orders of \(E\). After each double the next \(L\) singleton columns restore a full history. No forbidden template can see across that history without touching a tested window, by the frame bound.

Let \(p\) be the period. Label the cyclic classes by residues \(c(i)\bmod p\), increasing by one on every edge. For \(\omega^p=1\) put \(\Delta_\omega=\operatorname{diag}(\omega^{c(i)})\). The peripheral eigenvalue \(\lambda\omega\) is simple with projector
\[
          P_\omega=\Delta_\omega r\ell^\top\Delta_\omega^{-1}.
\]
The support inclusion for \(D_f\) proved above gives
\[
   \Delta_\omega^{-1}D_f\Delta_\omega=\omega^{d_0}D_f,\qquad
   P_\omega\,(\lambda\omega)^{-d_0}D_f P_\omega
                                    =\kappa_f P_\omega .
\]
In (2) the coefficient of \((1-z\lambda\omega)^{-s-1}\) is therefore \(s!(\prod\kappa_f)P_\omega\). Lower pole orders on this circle contribute \(O_h(m^{s-1}\lambda^m)\), and poles farther away have exponentially smaller coefficients up to fixed polynomial factors. Now
\[
    s!\binom{m+s}{s}=m^s+O_h(m^{s-1}),\qquad
    \sum_{\omega^p=1}(\lambda\omega)^m P_\omega
                                  =M^m+O_h(\theta^m)
\]
for some \(\theta<\lambda\). This proves (1). The scalar ratio follows from \(a^\top M^m b\gg_{h,a,b}\lambda^m\).

With nonnegative fixed \(z_f\) give each occurrence of \(f\) weight \(z_f/m\). We obtain
\[
 \frac{\displaystyle\sum_E a^\top B_E(m)b
                  \prod_{f\in E}(z_f/m)}{a^\top M^m b}
       =\prod_f(1+z_f\kappa_f)+O_{h,a,b,z}(1/m).               \tag{3}
\]
After normalizing the numerator to a probability distribution, the used-label indicators converge jointly to independent Bernoulli variables with probabilities \(z_f\kappa_f/(1+z_f\kappa_f)\). The same ratio limit holds with a fixed final state and any strictly positive initial vector, since the lower bound for the denominator then follows from the positive left Perron vector. This ratio has no dependence on the residue class of the length, even if both counts in it do.

## Size and number of positive factors

In the stationary Perron measure on \(C\), write \(\mu_y\) for the marginal probability of a singleton in row \(y\). For \(f=\{a,b\}\) there is an exact interpretation
\[
 \kappa_f=
   \Pr\bigl(y_0=a,\ \text{adding }(0,b)\text{ is permitted}\bigr)
  =\Pr\bigl(y_0=b,\ \text{adding }(0,a)\text{ is permitted}\bigr).
                                                               \tag{4}
\]
Indeed a specified path of length \(d_0\) from \(i\) to \(j\) has probability \(\ell_i r_j\lambda^{-d_0}\). Deleting the point in row \(b\) from each single insertion gives exactly the paths of the first event, since the initial history and the \(L\) following letters cover every affected frame. Deleting the other point proves the second expression. In particular
\[
  0\le\kappa_f\le\min(\mu_a,\mu_b),\qquad
       \sum_f\kappa_f\le \tfrac12\lceil h/2\rceil .
\]

For components of rate at least \(\lambda_Q\) at large fixed height, use the parameters \(\nu,e,\zeta,\tau\) of [component insertion](component_insertions.md). Write
\[
                      D_h=h^{2-2\zeta}+h^{1+e}.
\]
By the [horizontal estimate](horizontal_retained.md) and the common insertion interval of that proof, at most \(O(D_h)\) factors can vanish. In fact, apart from at most \(O(D_h)\) labels, we have
\[
                        \kappa_f\ge
                    \exp(-O(h^{2-\tau/8})).                    \tag{5}
\]
This bound only uses the powers in the existing insertion argument. We include details to make its uniformity over components and labels explicit.

In the two-stage argument take the load threshold \(\eta=h^{-\tau/6}\), for sufficiently large \(h\). This still works in the moment estimate. At \(k=\lceil h^{2\tau}\rceil\) the factor
\[
             h^{O(1)+2h^\tau}\eta^{-k}h^{-k\tau/2}
                                \le h^{-k\tau/4}
\]
absorbs the same unions and preserves the stated exponential exception. For each typical block of length \(5L\), at most \(O(D_h)\) labels fail the sufficient horizontal test, while the others have at least \(h^2/8\) eligible positions in its middle interval.

Take an interval with its margins in the stationary Perron process. At any sufficiently large fixed height the probability of a typical block is at least \(1/2\). To see this, take paths of length \(n\) first. At fixed height the exponential exception for the number of paths remains negligible in the stationary measure by the explicit path probabilities used in (4). Average over all interior blocks and use stationarity and the typical-block assertion of component insertion. If several lists work on the block, fix any witnessing choice, using only the finite data of the block and its margins. On typical blocks the expected number of labels failing the horizontal criterion, counted as zero on the other blocks, is \(O(D_h)\). Thus, apart from \(O(D_h)\) labels, each specified \(f=\{a,b\}\) succeeds on a typical block with probability at least \(1/4\).

For such a successful original path and an eligible \(x\), the number of distinct legal fillings of the block, including the prescribed double, is at least
\[
        (h/2-O(G))^{5L-|F|-1}\exp(-O(L\eta)),
                         \qquad |F|\le h^{2-\zeta}.              \tag{6}
\]
Indeed each ordinary alphabet has size at least \(h/2-O(G)\). At either stage the local lemma lower bound on the avoidance probability is the product of \(1-2p\) for the events of probabilities \(p\) after the capped bans. Each \(p\le\eta\), and the sum of \(p\)'s is at most the number of variables times \(\eta\). The second-stage estimate is uniform over every successful first-stage assignment. This proves (6).

Use paths long enough that the changed block is separated by more than \(L\) from both ends. Remove the point in row \(b\) at \(x\) after each successful filling. This gives an output singleton path in \(C\) with the same endpoints, hence the same original stationary weight, and the event of (4) holds at \(x\). For a given output and specified \(x\), the number of possible original paths is at most
\[
                         h(h/2+1)^{5L-1}.
\]
Every exterior letter is unchanged, and inside the block all actual colors except the one at \(x\) are unchanged. Given \(f,x\), deleting \(b\) loses no information about the filling. No record of \(F\) is required for the preimage bound.

Sum the weighted input-output pairs over \(x\). The ratio of the lower bound in (6) to the preimage bound is at least
\[
         \exp(-O(hG+h^{2-\zeta}\log h +h^{2-\tau/6}))
                            \ge \exp(-O(h^{2-\tau/8})).
\]
The output weight counted over possible \(x\)'s is bounded by \(L\kappa_f\) before multiplying by the preimage bound. On the input side the mass of successful blocks is at least \(1/4\), with \(h^2/8\) choices of \(x\) on each. This proves (5).

## Consequences for boards without endpoint weights

Write \(\rho_\pi\) for the maximum singleton root of the chosen cut, and take \(C\) attaining it. Denote by \(s_C\) the number of its labels with \(\kappa_f>0\). Application of (1) with a strictly positive start vector and a single prescribed final state gives, for each \(0\le s\le s_C\),
\[
                N_{h,m+s}(m)\gg_h m^s\rho_\pi^m .             \tag{7}
\]
Here \(N\) counts all valid boards at the stated size. Choose any fixed \(s\) returning labels. Count paths as above of length \(m-L\), writing the initial history in the first \(L\) columns. The paths give distinct boards. The actual labels are distinct and from a bipartite graph, so the axis incidence tests hold. The virtual owner tests imply all the required tests for the actual owners. The Perron lower bound for the column sum holds in every residue class.

For the counts \(B_\pi(m,d)\) of [the vacancy bridge](vacancy_bridge.md), now requiring all \(q\) labels, one obtains a higher polynomial power than in the original bridge estimate. Assume \(\rho_\pi\ge\lambda_Q\), sufficiently large \(h\), and fixed \(d\ge b_h=\lceil 2h^{1.02}\rceil\). Then
\[
              \boxed{\displaystyle
         B_\pi(m,d)\gg_{h,d} m^{s_C+d-b_h}\rho_\pi^m ,
                     \qquad q-s_C=O(D_h).}                     \tag{8}
\]
Indeed choose an exit from a specific state of \(C\) to the constant history with \(b'\le b_h\) blanks. In the long prefix ending at that state use all \(s_C\) returning labels, as in (7). Only after the exit use the remaining \(q-s_C\) labels on their individual constant-history returns. These terminal words have bounded length at fixed height. All \(q\) labels are used once, and all tests are imposed with the same owner graph. Erase \(d-b'\) additional singleton points from distinct positions of the long prefix away from its first and last \(L\) columns. This gives \(\gg_{h,d}m^{d-b'}\) choices. The word identifies the erased columns inside the prefix, allowing at most \(h^{d-b'}\) reconstructions, and revealing these points preserves validity. This proves (8).

In particular taking a maximizing cut gives the largest singleton base in (7) and (8), and \(s_C=q-o(q)\). These results do not imply that this component supports all labels at zero vacancies, or that every term of the unrestricted optimum count has the same periodic multiplier. Formula (1) concerns a fixed component with both ends inside it.


The later [heavy-row estimate](component_heavy_rows.md) improves the exceptional count in (5) and (8) to \(O(h(\log\log h)^2)\). The [blank return construction](component_blank_returns.md) also improves the vacancy threshold and the polynomial power in (8). For the full count with finite ends and several possible components see [the component formula](component_chain_formula.md).
