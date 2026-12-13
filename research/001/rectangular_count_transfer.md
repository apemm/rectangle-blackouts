# Counting below the quadratic scale by the axis problem

Let \(A_k(h,m)\) count labeled axis-valid blackouts of size \(k\) and \(V_k(h,m)\) count labeled valid blackouts with tilted rectangles included. We give a range in which the two counts have the same logarithm up to \(o(m)\), and a separate calculation for boards with two black points in every column.

**Theorem 1.** Put \(H=\log h\), \(D=\log(h^2/m)\). Uniformly for
\[
 h\le m,\qquad D\ge30\sqrt{H\log H},\qquad
 K=\left\lfloor\exp\left(\frac{D^2}{20H}\right)\right\rfloor,
 \qquad 0\le k\le mK^{1/3},
\]
we have
\[
                       \log V_k(h,m)=\log A_k(h,m)+o(m).         \tag{1}
\]
In particular for any fixed \(0<\delta\le1\) and \(h\le m\le h^{2-\delta}\), this holds for \(k\le m h^{\delta^2/61}\) once \(h\) is large. The axis count is the number of bipartite graphs on the labeled rows and columns with \(k\) edges and no cycles of lengths four and six, by the [axis criterion](../../papers/extremal/sections/sec2_prelim.tex).

The [axis transference estimate](axis_transference.md) permits a small number of deletions to obtain one blackout. For (1) we must recover the exact size and account for how many starting graphs can give the same answer. We will use extra columns containing \(K\) points each so that any \(m\) retained columns have at least \(k\) points. Choosing their order is the geometric step of the proof.

## A permutation estimate

Take \(N\ge m\) labeled columns on the \(h\) rows, passing the axis test. Order an injection of the \(m\) physical columns into the \(N\) labels uniformly at random. Use the four- and six-point exclusions of [the segment argument](axis_transference.md#which-supports-must-we-remove). These ensure validity when combined with the axis test. For each forbidden set of points in the physical grid, normalize it by moving its leftmost column to zero. Keep all row coordinates unchanged. Denote the set of different normalized supports by \(\mathcal S\).

For \(S\in\mathcal S\) write \(P(S)\) for the probability of containing every point of \(S\) as a black point. This probability is the same at every horizontal translation in the grid. Define
\[
                              \Phi=\sum_{S\in\mathcal S}P(S).
\]
For each placement write the event as the disjoint union of all assignments of its occupied columns to specific different labels that witness it. Call these the assignment events. There are at most six columns per assignment. The sum of all assignment probabilities is at most \(m\Phi\), and the sum for events using any fixed physical column is at most \(6\Phi\), since each normalized support has at most six such translations.

Fix \(0<\eta<1\). Discard from the label pool every label whose incident assignment probabilities sum to more than \(\eta\). At most \(6m\Phi/\eta\) labels are lost. Suppose the remaining size \(N'\) is at least \(m\) and at least \(0.99N\). For the uniform injection into these \(N'\) labels every remaining assignment of \(j\le6\) columns has probability increased by the factor \((N)_j/(N')_j\le2\) for large \(N\). Here \((n)_j\) is the falling factorial. Thus the new sums at each physical column and each label are at most \(12\Phi\) and \(2\eta\) respectively.

For sufficiently small absolute \(\Phi,\eta\), at least
\[
                              (N')_m \exp(-O(m\Phi))             \tag{2}
\]
injections avoid every assignment. We give the probabilistic details. Join two assignments if they share a physical column or an image label. Conditioning on avoiding any collection of nonneighbors cannot increase the probability of an assignment \(E\). Indeed extend the injection to a random permutation by adding dummy positions. To force \(E\), visit its specified positions in order and swap the required label into each position. The resulting permutation is uniform conditional on \(E\), since at each step every forced arrangement has the same number of preimages among arrangements satisfying the earlier requirements. Any nonneighbor that held before these swaps still holds afterward. Hence the probability of avoiding the collection conditional on \(E\) is at most its unconditional probability. This proves the stated direction of conditioning.

The sum of neighbor probabilities is at most \(6(12\Phi+2\eta)\), which we take below \(1/4\). Give an assignment of probability \(p_E\) the weight \(2p_E\). Its neighboring factors \(1-2p_F\) have product at least \(1/2\). By induction on the size of a conditioning collection, the conditional probability of \(E\) given avoidance of that collection of other events is at most \(2p_E\). First condition on avoidance of the nonneighbors, which costs nothing by the swap argument. The conditional probability of avoiding the neighbors as well is at least their product of factors by the induction hypothesis applied successively. This proves the bound. Multiplying the resulting avoidance probabilities and using \(\sum_E p_E\le2m\Phi\) gives (2). The same induction applies to independent variables when nonneighbor events use disjoint variables.

## Controlling all column positions by one average

Suppose \(m\le N\le 2m\) and that the axis graph has maximum column degree at most \(B\) and maximum row degree at most \(C Bm/h\) for a fixed \(C\). Before applying (2), permute the rows uniformly. For each \(j\)-point support, \(j\le6\), the probability over both permutations is \(O_C((B/h)^j)\). This is the forest exposure in [the transference proof](axis_transference.md#relabeling-a-graph-with-large-degrees). A cycle among the prescribed points is impossible. Otherwise each new vertex of a rooted forest must fall in the neighborhood of its parent, at conditional cost \(O_C(B/h)\).

Use \(G\ll\log^2(2h)\) as in that proof. For \(m\le h^2/2\), the number of normalized supports of each size is at most the corresponding count on the \(h\)-by-\(2m\) grid divided by \(m\). Indeed each admits at least \(m\) different translations there, and normalization recovers the original shape. Consequently the bounds (4) of that proof give
\[
          \mathbb E_{\rm rows}\Phi
          \ll_C B^4\left(\frac{m\log(2h)}{h^2}+h^{-1+o(1)}\right)
                       +B^6\,\frac{mG}{h^2}.                    \tag{3}
\]
Doubling \(m\) changes \(G\) by at most a constant factor. This simultaneous bound on the average score is useful because the row permutation can be chosen before the column injection. In particular no event in (2) has to use a row as one of its resources.

## Making room for the extra columns

In Theorem 1 we have \(K\gg H^{45}\), \(K\le h^{1/20}\) and \(D\ge20\log K\). Set
\[
       r_0=\lfloor h/\sqrt K\rfloor,\qquad
       c_0=\lfloor m/\sqrt K\rfloor,\qquad u=\lfloor m/K^2\rfloor .
\]
We need an auxiliary axis graph on \(r_0\) rows and \(c_0+u\) columns, with every column of degree \(K\) and maximum row degree \(O(Km/h)\). Here is how to get it from the [integer sphere construction](axis_transference.md#two-families-of-axis-graphs).

Write \(H'=\log r_0\) and \(D'=\log(r_0^2/(c_0+u))\). We have \(D'=D-\tfrac12\log K+O(1)\ge0.96D\) for large heights. Thus \(D'/\sqrt{H'}\to\infty\), and \(K\le\exp((D')^2/(16H'))\). Use that construction with \(K\) indices in place of its \(t\). Its proof of the number of columns uses only the upper bound on \(t\), so it still gives at least \(c_0+u\) columns. More explicitly, it uses rows \((i,y)\) with \(0\le i<K,\ 0\le y<N_0=\lfloor r_0/K\rfloor\) and columns \((b,d)\) with points \((i,b+id)\). Each available direction \(d\) supplies \(\lfloor N_0/2\rfloor\) choices of \(b\). Use the smallest number of directions supplying the required columns, cutting down the last group if necessary. A row occurs at most once for each direction. The number of directions is \(O(1+K(c_0+u)/r_0)=O(Km/h)\), as required.

Now begin with any of the \(A_k(h,m)\) incidence graphs. Vacate \(2r_0\) rows and \(2c_0\) columns of smallest degrees on their respective sides, erasing their incident edges. This costs at most
\[
                   l\le 2r_0 k/h + 2c_0 k/m
                         \le 4 k/\sqrt K\le4m K^{-1/6}
\]
edges. Use at most \(r_0\) vacated rows to split high-degree row vertices into vertices of degree at most \(\lceil Km/h\rceil\). Use at most \(c_0\) vacated columns to split columns to degree at most \(K\). Indeed the required numbers of extra vertices are at most \(kh/(Km)\) and \(k/K\), respectively. Splitting partitions the incidences at a vertex and preserves girth at least eight, since a new short cycle would project to a closed trail containing an old short cycle.

On the other \(r_0\) vacated rows and \(c_0\) vacated columns, together with \(u\) new columns, use the auxiliary graph above. Retain exactly \(l\) edges in its first \(c_0\) columns (possible since \(c_0K\ge l\)) and all \(uK\) in its new columns. This component shares no vertices with the retained original graph. We now have \(N=m+u\) columns, \(k+uK\) edges and the two degree bounds of (3) with \(B=K\). The auxiliary graph also shows that the original count is positive by itself for all sizes in Theorem 1, since \(c_0K\ge mK^{1/3}\) for large heights and we may use subsets.

This transformation can be made deterministic by ordering the choices. For a given resulting graph there are at most \(\exp(o(m))\) possible starting graphs. It suffices to name the vacated vertices and record which ones are clones, their original vertices and the \(l\) erased edges. This makes it possible to discard the auxiliary component and merge the clones. The logarithm of the number of records is
\[
               O((r_0+c_0+l+1)\log h)=o(m)
\]
by \(K\gg H^{45}\) and \(m\le h^2\).

## Recovering the exact size and the count

By (3) we have \(\mathbb E_{\rm rows}\Phi=O(K^{-12})\), since \(\log K\le D/20\le H/20\). At least half of the \(h!\) row permutations have \(\Phi=O(K^{-12})\). For each of them take \(\eta=K^{-4}\). The number of discarded labels is \(O(mK^{-8})<u/2\). In particular \(N'\ge m\). By (2) the number of successful injections is at least
\[
                     (N)_m\exp(-o(m)).
\]
Indeed the logarithmic cost of replacing \((N)_m\) by \((N')_m\) is at most \(O(u\log(2m))=o(m)\).

Exactly \(u\) columns have been omitted and each contained at most \(K\) points. The remaining \(m\) columns have between \(k\) and \(k+uK\) points. Trim them to exactly \(k\), preserving validity. For a fixed resulting board, a row permutation and a column injection, the forgotten information comprises at most \(uK\) trimmed points and at most \(uK\) points on the omitted columns. There are at most \(\exp(O((1+uK)\log h))=\exp(o(m))\) possibilities, and each choice determines the extended graph. Thus the map onto its image has multiplicity at most
\[
                          h!(N)_m \exp(o(m)).
\]
Every starting graph gave at least \(h!(N)_m\exp(-o(m))\) choices. The lower bound in (1) follows, and the upper bound is immediate from \(V_k\le A_k\).

## Requiring the same number in every column

Fix an integer \(t\ge2\). Let \(R_t(h)\) be the greatest width of an axis-valid graph having \(t\) points in each column, and \(W_t(h)\) the corresponding width including tilted rectangles. These widths concern exact column sizes. In particular \(W_2\) imposes the full presentation tests, with the row graph free to be any triangle-free graph. It differs from the window parameter in [the extremal paper](../../papers/extremal/sections/sec4_windows.tex).

**Theorem 2.** For fixed \(t\) we have
\[
 W_t(h)\gg_t \min\big(R_t(h),h^2/\log^2(2h)\big),\qquad
 W_t(h)\sim R_t(h)\quad\text{if }R_t(h)=o(h^2/\log^2 h).          \tag{4}
\]
The second implication is conditional on the size of the axis extremal function. In both statements the smaller widths follow by taking contiguous subgrids.

To prove this, let \(R=R_t(h)\), so \(R\le q_h/(t-1)\), \(q_h=\lfloor h^2/4\rfloor\), by the [row bound](../../papers/extremal/sections/sec3_rowbound.tex). Also \(R\ge h\) for large \(h\), for example by the integer sphere construction. Start with a graph of width \(R\). For a large \(J\) split rows to maximum degree \(\lceil Jt R/h\rceil\) using at most \(h/J\) new vertices. Choose \(h\) vertices uniformly from this enlarged row set and keep all columns whose \(t\) rows are retained. Each column is lost with probability at most \(t/J\), so we can retain \(N\ge (1-t/J)R\) full columns.

Apply the permutation argument to these labels. Formula (3) still holds for \(N>2m\) when the row degree bound is \(O(BN/h)\), because the forest exposure divides by \(N-O(1)\) when assigning a column. Here \(B=O_t(J)\). With \(J\) sufficiently large and fixed, choose \(m=\lfloor c_t\min(R,h^2/\log^2(2h))\rfloor\) for a sufficiently small constant \(c_t>0\). Then \(m\le N/2\) and (3) gives a row permutation of arbitrarily small fixed score \(\Phi\) by taking \(c_t\) small, then \(h\) large. Taking \(\eta\) small and \(\Phi\) sufficiently small in terms of it, (2) gives the first assertion.

In the second case take \(J\to\infty\) slowly enough that the right side of (3) tends to zero uniformly for \(m\le R\). For example use \(B=O_t(J)\) and replace \(mG\) there by a constant times \(R\log^2(2h)\). If an upper bound on the resulting mean is \(\gamma=o(1)\), take \(\eta=\sqrt\gamma\) (using \(\gamma>0\)). The discarded fraction is at most \(6\sqrt\gamma\) for a suitable row permutation. We can take \(m=\lfloor(1-t/J-7\sqrt\gamma)R\rfloor\). Equation (2) gives the lower bound, and \(W_t\le R_t\) gives the reverse bound.

## Two black points in every column

Let \(D_2(h,m)\) count all valid boards with two points in each column, and \(P_h=\binom h2\).

**Theorem 3.** For \(h\le m\) we have the following logarithmic estimates.
\[
\begin{aligned}
 \log D_2(h,m)&=m\log P_h+o(m) &&(m=o(h^{3/2})),\\
 \log D_2(h,m)&=m\log q_h+o(m)
       &&(h^{3/2}=o(m),\quad m=o(h^2/\log^2 h)).
\end{aligned}                                                   \tag{5}
\]
When \(h^{1+\epsilon}\le m=o(h^{3/2})\) for a fixed \(\epsilon>0\), the first estimate refines to
\[
       \log D_2(h,m)
           =m\log P_h-\left(\frac43+o(1)\right)\frac{m^3}{h^3}. \tag{6}
\]
These are the counts of optima under the two-point cap per column in their respective ranges. The optimum without that cap can be larger.

For the lower bounds first take independent row pairs, one per column, each uniform among all \(P_h\) pairs. Alternatively we can sample uniformly from the \(q_h\) pairs crossing a fixed balanced bipartition of the rows. In either model a prescribed \(j\)-point support is all black with probability \(O(h^{-j})\) for \(j\le6\). A column with two prescribed points has probability \(O(h^{-2})\) and one with more has probability zero.

Use one event per geometric support, joining events that use any common column. By the normalized shape bound from (3), the sum of event probabilities incident to a fixed column is at most
\[
                           O(mG/h^2+h^{-1+o(1)}).
\]
This argument needs only the support probabilities, so applies to the independent choices as well. Repeated pairs are additional bad events with load \(O(m/h^2)\) per column. In the unrestricted model three pairs forming a triangle have probability \((h)_3/P_h^3\), giving load \(O(m^2/h^3)\). In the balanced model these events are impossible. These tests cover the axis obstructions, since the axis graph of doubles has distinct pairs and no triangle exactly when its incidence graph has no four- or six-cycle.

In the respective ranges of (5) the maximum load \(\lambda\) is \(o(1)\). The conditional probability induction used in (2) applies with weights \((1+O(\lambda))p_E\), since every event meets at most six columns. For instance take \(1+24\lambda\) as the multiplier for sufficiently small \(\lambda\), because the product of neighboring factors is at least \(1-6\lambda(1+24\lambda)\). Hence the log probability of avoiding all events is at least \(-(1+o(1))\sum_E p_E=-o(m)\). This proves both lower bounds. It also gives \(D_2(h,m)\ge q_h^m\exp(-O(m))\) through \(m\le c h^2/\log^2 h\) for a sufficiently small fixed \(c>0\) by using the factor two instead.

The first upper bound in (5) is immediate. For (6) the unrestricted triangle events have mean
\[
               \mu=\binom m3\frac{(h)_3}{P_h^3}
                        \sim\frac{4m^3}{3h^3}.
\]
The other event probabilities sum to \(o(\mu)\) since \(m\ge h^{1+\epsilon}\). Thus the lower bound in (6) already follows.

For the matching upper bound avoid just the triangle events, ordered arbitrarily. At an event \(E\), let \(F\) denote avoidance of the earlier events using none of its columns. Then \(\Pr(E\mid F)=p_E\). For any earlier neighbor \(E'\),
\[
                 \Pr(E\cap E'\mid F)\le (1+o(1))\Pr(E\cap E').
\]
Indeed first condition on avoiding those events of \(F\) disjoint from the union, which has no effect. The remaining avoidance factors have product \(1-o(1)\) by the same conditional probability bound, since the union uses at most six columns. If two triangles share one column the probability of both is \(p_E^2\), by conditioning on the common pair and using row symmetry. For two shared columns it is \(O(h^{-5})\), since the shared pairs must meet in exactly one row and the two further columns must each be the closing pair. Thus
\[
             \sum_{E'\sim E}\Pr(E\cap E')
                         \ll m^2 h^{-6}+m h^{-5}=o(p_E).
\]
Subtract these possible intersections from \(\Pr(E\mid F)\) to bound the probability of \(E\) and avoidance of earlier neighbors given \(F\). Dividing by the conditional probability of avoiding those neighbors only increases the bound. Hence each successive conditional occurrence probability is at least \((1-o(1))p_E\). Multiplying avoidance probabilities gives an upper bound \(\exp(-(1-o(1))\mu)\) and proves (6).

### A short counting argument above \(h^{3/2}\)

For completeness, here is a direct triangle-container argument giving the other upper bound in (5). It uses the fingerprint idea in [Balogh, Morris and Samotij, The method of hypergraph containers](https://arxiv.org/abs/1801.04584). We show why the endpoint \(h^{3/2}=o(m)\) suffices without an extra logarithm.

The ground set consists of \(P_h\) possible row pairs. The \(m\) distinct pairs of a board form a triangle-free graph \(I\) on the rows. Maintain a set \(U\) of available pairs, initially the ground set, and an auxiliary graph \(J\) on \(U\), initially empty. Its edges join pairs which cannot both belong to \(I\) because a third pair forming a triangle was selected earlier. Keep a record \(F\subset I\) of the selected pairs. Break ties throughout by a fixed order.

Fix \(\xi>0\) and continue while \(|U|>q_h+\xi h^2\). If \(J\) has a vertex of degree at least \(\lceil\sqrt h\rceil\), take one of maximum degree. Otherwise take a pair belonging to the most triangles in the row graph \(U\). In both cases call the chosen pair \(v\) and discard it from \(U\). If \(v\notin I\), do nothing else. If \(v\in I\), record \(v\) in \(F\). In the high-degree case discard all its \(J\)-neighbors as well. In the triangle case join the two remaining pairs of each triangle through \(v\) by an edge in \(J\). Always drop the \(J\)-edges incident to discarded vertices.

At termination \(I\subseteq F\cup U\), and the final \(F\) determines \(U\), since each query of \(v\) during the procedure can be answered by membership in \(F\). At most \(P_h/\lceil\sqrt h\rceil\) records arise in the high-degree case. In the other case a selected pair adds \(\gg_\xi h\) new \(J\)-edges. Indeed the sum of the numbers of common neighbors over row edges in \(U\) is at least
\[
                  \sum_i d_i^2-h|U|
                       \ge4|U|^2/h-h|U|\gg_\xi h^3
\]
where \(d_i\) are the row degrees. The link of \(v\) is a matching, and no two different choices of \(v\) insert the same edge since two pairs determine their third pair. Hence the maximum degree in \(J\) never exceeds \(\lceil\sqrt h\rceil\). At most \(O(P_h\sqrt h)\) edges can ever be added, by charging each one to its first endpoint discarded or counting it at termination. Thus \(|F|\le C_\xi h^{3/2}\).

For \(j=|F|\), place these pairs in \(j\) specified column positions and fill the others from \(U\), allowing repetitions for an upper bound. The resulting bound is
\[
 D_2(h,m)\le
      \sum_{j\le C_\xi h^{3/2}}\binom mj P_h^j(q_h+\xi h^2)^{m-j}
          \le (q_h+\xi h^2)^m\exp(o_\xi(m))
\]
when \(h^{3/2}=o(m)\), since \(P_h/(q_h+\xi h^2)\) is bounded and the largest possible \(j\) is \(o(m)\). Letting \(\xi\) decrease to zero proves (5). The two limits in (5) leave the transition constants at \(m\asymp h^{3/2}\) undetermined.

## The transition range as a graph count

There is one further consequence of the method. Fix \(t\ge2\), and let \(D_t(h,m)\) and \(A^{(t)}(h,m)\) denote the full and axis counts with every column of size exactly \(t\). In the height and width range of Theorem 1 we also have
\[
                      \log D_t(h,m)=\log A^{(t)}(h,m)+o(m).
\]
To see this, repeat the regularization on the rows only. Vacate \(2r_0\) rows of smallest degree and remove the whole of every column meeting them. There are \(l'\le 2r_0 tm/h=O_t(m/\sqrt K)\) such columns. Use at most \(r_0\) of the vacated rows to split high-degree rows as before. On the remaining \(r_0\) vacated rows put \(l'+u\) columns of degree exactly \(t\), replacing the \(l'\) discarded columns in their original positions and adding the extra \(u\). Use the auxiliary construction with \(O_t(c_0+u)\) columns, retaining any \(t\) points per required column. The fixed factor in the width changes \(D'\) by \(O_t(1)\), which does not affect the estimates. The degree bounds, record size and permutation proof remain the same, and no trimming is needed.

In particular, if \(T(h,m)\) counts triangle-free graphs with \(m\) edges on \(h\) labeled vertices, then
\[
          \log D_2(h,m)=\log\big(m!\,T(h,m)\big)+o(m)
                       \qquad(h\le m=o(h^2/\log^2 h)).
\]
The preceding argument gives this through \(m\le h^{7/4}\). Above that, the upper bound from the fingerprint calculation applies to the axis count \(m!\,T(h,m)\) itself, and the balanced construction gives the matching logarithmic lower bound for \(D_2\). Thus even at \(m\asymp h^{3/2}\) the order-\(m\) correction to the logarithm comes entirely from the ordinary triangle-free graph count.
