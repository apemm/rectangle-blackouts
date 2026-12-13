# Passing from independent columns to leading components

Fix \(h\) sufficiently large and let \(n\) denote the length of a singleton word. All owner tests use the complete balanced cut \(\pi\). Write \(G=(\log h)^2(\log\log h)^2\) and \(R=G/h\). Use the [quadratic rate comparison](quadratic_rate_window.md) and its notation \(\lambda_Q,c_0,r\). Here \(c_0\) is a closest quadratic coloring and \(r\) counts its exceptional rows in the actual cut. Take \(r=O(G)\), with a fixed implied constant. Every cut with singleton growth at least \(\lambda_Q\) satisfies this condition. Constants below can depend on that implied constant.

**Proposition.** For all sufficiently large \(n\) at this height, apart from at most
\[
                  O_h(1)\lambda_Q^n\exp(-Rn)
\]
legal words, the singleton language is covered by
\[
                       \exp(O(nR\log h))
\]
products of sets of rows. Each product has all \(h\) rows available at \(O(nR)\) positions. Elsewhere it has the \(h/2+O(1)\) rows with \(c_0(y)=t(x)\), where the clock \(t\) follows a quadratic phase on consecutive runs. The cover only bounds the number of words. A typical word of a covering product need not be legal.

It follows that a property whose failure has probability at most
\[
                   \exp(-n h^{-1+\epsilon})                     \tag{1}
\]
under independent choices with all point probabilities at most \(3/h\), for any fixed \(\epsilon>0\), holds outside an exponentially small fraction of the paths in every component of rate at least \(\lambda_Q\). In particular the [four-point dispersion estimate](bridge_cut_dispersion.md), with [all mixed comparisons](bridge_long_mixed.md), holds there. One can use the same statement after reversing time. The passage to a leading component does not require an invariant independent-letter approximation to its Perron measure.

## Counting the positions outside a phase

Call a length-\(h\) interval bad when each phase misses more than \(\delta h\) positions of \(c_0\). Use a maximal disjoint family of \(j\) bad intervals, as in [the estimate over unrestricted words](quadratic_rate_window.md#unrestricted-words). The other \(j+1\) pieces contain no bad interval. On every piece of length at least \(Kh\), for a fixed sufficiently large \(K\), fix its common phase. Call \(k\) the total number of mismatches to these phases on the long pieces. There is no requirement on the short pieces.

We need the following weighted version of the proof of (4) in the rate comparison. On a piece of length \(l\ge Kh\) insert the factor \(\exp(u+v)\), where \(u,v\) count its two kinds of mismatches \(X,H\). Its upper bound remains
\[
                        s_t(l)\exp(O((1+r)l/h)+\zeta h)          \tag{2}
\]
for any fixed small \(\zeta>0\), choosing \(K\) large afterwards. Here \(s_t\) counts legal words entirely in phase for the reference coloring. To check (2), return to the [three estimates on a run](quadratic_rate_window.md#the-penalty-within-a-run). Multiplying by this factor before taking their geometric mean adds one to the constant \(C_0\) multiplying \(u+v\). The entropy cost for the \(X\) positions is bounded there by
\[
 F=\sum_{i:u_i>0}u_i\log(eh/u_i)
          \le \sum_i u_i(1+T_i)+O(u+v).
\]
With \(B=l/h\) and \(\theta_i=\exp(-T_i)\), the negative quadratic term on \(\theta_i\ge B^{-2}\) still absorbs \(7F+O(u)\) up to \(O(v)+O(h\log(2B)/B)\), after decreasing \(\delta\). Indeed \(T_i\ge\log(1/\delta)\), and on the discarded blocks \(u_i(1+T_i)\le h B^{-2}(1+2\log B)\). The retained \(-6F\) pays for summing over the \(u_i\), exactly as there. For \(H\) one may simply sum over its possible positions and at most \(r\) row choices, since the remaining factor is at most \((C/h)^v\). This costs \((1+Cr/h)^l\). In fact the estimate at the \(X\) sites alone, together with the original erasure bound, suffices here. We may drop both negative terms for the exceptional-row penalties. This proves (2). In particular the extra weight requires no change to the arithmetic estimates on triangles.

Choose \(\delta\) first, then take \(\gamma>0\) from [local stability](quadratic_local_stability.md) for this \(\delta\), and \(\zeta\) small compared to \(\gamma\). As in the proof of (5) of the rate comparison, (2) and the uniform end estimate allow a cost
\[
                  \exp(l(\log\lambda_Q+C R)+\gamma h/4)
\]
on each intervening piece, including those of length below \(Kh\) where no weight was inserted. The bad intervals cost at most \(\lambda_Q^h\exp(C Rh-3\gamma h/4)\) each. There are at most \(\binom{n}{j}\) choices of starts. Summing, even with an additional factor \(\exp(\gamma hj/4)\), gives
\[
      \sum_{\text{legal words}}\exp(k+\gamma hj/4)
               \le \exp(n(\log\lambda_Q+C'R)+O_h(1)).
\]
Here one can break ties deterministically in choosing the family and phases. The omitted starts contribute no extra choices. The binomial sum costs at most \((1+\exp(-\gamma h/4))^n\). This proves \(k+hj=O(nR)\) with the claimed exponential exception by choosing a large enough constant.

Give the full alphabet to the bad intervals, all pieces shorter than \(Kh\), and the \(k\) mismatches. These occupy at most \(k+hj+Kh(j+1)=O(nR)+O_h(1)\) positions. A product is recorded by the bad starts, the phases of the long pieces and the free positions. The elementary binomial estimate for subsets of size \(O(nR)\) gives the asserted number for \(n\) sufficiently large.

## Applying the cover

A product has cardinality at most \((h/2)^n\exp(O(nR))\). Also \(\log(h/2)-\log\lambda_Q=O((\log h)^4/h)\) by the [phase cost comparison](phase_cost_comparison.md). The logarithmic cost per column of using every product and comparing with \(\lambda_Q\) is \(O(R\log h+(\log h)^4/h)=o(h^{-1+\epsilon})\). Applying (1) and adding the exceptional words proves the claim. For paths, choosing an initial history costs a height-dependent factor, and the number of paths internal to an irreducible component of radius \(\rho\) is at least a positive constant times \(\rho^n\) at every length by a positive right eigenvector. The same comparison works for the stationary Perron measure since its probability for a path is at most \(O_h(\rho^{-n})\).

For saturated optimal boards, keep the smaller row of each double and erase its other point. This leaves an admissible singleton word for the full owner tests. Indeed the local exclusions are positive in the required points with the owner set held fixed, as in [the segment formula](segment_width.md). There are at most \(\binom n{q_h}h^{q_h}\) ways back for a given projected word. This polynomial and the finite number of cuts are absorbed in the exponential gap by the [full-count lower bound](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count). The other cuts are exponentially negligible by the rate comparison. Thus the result also applies to these projections.

## Vertical diameters at a cut

Here is an additional application in which it suffices to use the cover and independence on disjoint intervals. For all but an \(O(h^{-1/4})\) fraction of cuts in a typical leading path, the last \(h\) letters before the cut belong to a single intervening long piece, with at most \(h^{1/3}\) free positions there. Indeed intervals touching the ends of long pieces, short pieces or bad intervals cost \(O_K(h(j+1))\) starts. The free-position bound costs \(O(nRh^{2/3})=o(nh^{-1/4})\) starts by double counting. Extend this piece's phase to the future, using independent uniform choices with \(c_0(y)=t(x)\).

At any such cut and future column \(v\), count rows in its alphabet which form a forbidden black chord with some past point because the other diameter is vertical with endpoints of opposite actual colors. For any fixed \(\eta>0\), outside an exponentially small exceptional fraction of leading paths, at all but \(O(h^{-1/4})\) cuts this count is at most \(\eta h\) simultaneously for all \(v\). This remains true in the opposite direction.

Indeed every such chord has horizontal extent at most \(h\), so it suffices to inspect the first \(h\) future columns. For given horizontal gap \(d>0\) and past row, the integral length \(l\) and the difference \(b\) in rows satisfy \((l-b)(l+b)=d^2\). Hence there are \(h^{o(1)}\) possible new rows. The free positions can account for only \(h^{1/3+o(1)}\) rows. For the other positions the two rows of the vertical diameter have equal \(c_0\)-color by the [rectangle parity identity](periodic_protected_components.md#the-periodic-anchors). One of them must be exceptional. For fixed \(d,b,l\), designating that exceptional row fixes the past row. Thus, at each nonfree past position independently, the probability of giving even one candidate is at most \(r h^{-1+o(1)}\). At a fixed cut and \(v\) the probability of at least \(\eta h\) forbidden rows is at most \(\exp(-h^{1-o(1)})\) by a binomial tail estimate, since we need \(h^{1-o(1)}\) successful positions. The union over the \(h\) choices of \(v\) preserves this bound.

If more than \(nh^{-1/4}\) of the inspected cuts fail, a greedy selection gives at least \(nh^{-1/4}/(2h)\) with disjoint past intervals. For each fixed product and fixed choice of intervals the probabilities multiply. Summing over the choices, at cost \(\exp(O(n\log h/h))\) by the binomial estimate for spaced starts, gives (1), for instance with \(\epsilon=1/2\). This proves the assertion. The two-free vertical tests wholly in the new alphabet have marginal load \(r h^{-1+o(1)}\) by the same factorization.

These estimates concern geometric four-point tests and vertical rivals. A connection to the boundary still needs the remaining geometric tests and triangles with a remote owner. Controlling those additional loads and constructing the two ends of a return would establish a much stronger conclusion than product coverage.
