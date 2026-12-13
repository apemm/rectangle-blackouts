# Stabilizing distant owner tests by counting the second points

13 December 2026

Here is a second way to obtain a stable region. It allows arbitrary first heights and, in one form, arbitrary moduli. The cost is a smaller budget for the second points. These may be just a subset of the exposed list. This distinction is useful for [projections with a marked endpoint](owner_separated_marks.md).

Use the notation of [the stable-interval theorem](owner_stable_intervals.md), with \(0<\delta<.01\), \(|S|\le h(\log h)^6\), and initial intervals of total length at most \(h^{2-\delta}\). Restrict the ordered pairs under consideration to any family with second points in \(S_2\subseteq S\). As before we count distinct rows and the projection rule can add the whole radius-\(h\) neighborhood. Let the threshold be \(R=h/(\log h)^a\), with any fixed \(a\ge0\), or a fixed positive constant times this quantity.

**Theorem.** In each of the following cases the entire iteration lies in a union of intervals of length at least \(h\) and total length \(O(h^{2-\delta/4})\).

1. There are no arithmetic restrictions and \(|S_2|=o(R\log\log h)\).
2. For some \(0<\theta<1\), at every target at most \(\exp((\log h)^\theta)\) moduli can occur, and \(|S_2|=o(R(\log h)^{1-\theta})\).
3. The threshold is a fixed positive fraction of \(h\), the number of moduli per target is bounded, and \(|S_2|=o(h\log h)\). The order of the budget here is sharp for partial lists by [the many-modulus example](owner_scale_examples.md).

In parts 2 and 3 one can count just moduli from groups of size at least \(h^{.95}\) as in the stable-interval theorem. Different targets may use different moduli. For example, with a fixed positive fraction of \(h\) as threshold, the second part handles \(O(h(\log\log h)^2)\) possible second points for any fixed \(\theta\) in the hypothesis.

## Reducing to a bounded number of moduli at each column

Write \(L=\log\log h\). For all but \(O(h^{.72})\) columns \(v\), there is a list of at most \(W\) moduli at \(v\) such that the following is true. Discard fewer than \(R/10\) projecting pairs there. All remaining pairs use the listed moduli and have distinct second points. We can take
\[
       W=\exp(C\log h/L)\quad\text{in part 1},\qquad
       W=\exp((\log h)^\theta)\quad\text{in part 2}.
\]
Here \(C\) is a sufficiently large fixed constant. In part 3 take \(W\ge1\) equal to the constant bound. The lists and discarded pairs are fixed before the retained set is chosen.

In parts 2 and 3 simply delete the small groups and repeated second points using the two exceptional sets of the stable-interval proof with thresholds \(R/40\). The powers there are unchanged. In part 1 use the two Cauchy estimates of [modulus concentration](owner_modulus_concentration.md) with the intermediate threshold there set to \(R_0=R/40\). More explicitly, omit targets receiving \(R_0\) small-group projections or, on any containing large progression, \(R_0\) projections with small gcd with the progression modulus. At each remaining target with any large-group projections choose one containing large progression and discard just the pairs with small gcd relative to it. The surviving second points are all distinct by the recovery of the first point. Targets without large-group projections can discard everything.

On each progression use the last selection estimate of that proof with cap
\[
                         H=R_0^2/(4|S|\Delta_h)
\]
when \(S\) is nonempty, with \(\Delta_h\) the largest divisor count up to the length of the working interval. Except on the indicated exceptional set, fewer than \(R_0\) pairs at the target are in moduli of multiplicity at most \(H\), since otherwise they provide the forbidden selection. Here multiplicity is computed on the surviving pairs. Discard them. The number of remaining moduli is at most \(|S|/H\ll (\log h)^{12+2a}\Delta_h\), as required by the [elementary divisor bound](owner_projection_growth.md#growth-with-just-the-new-columns). Taking the threshold \(R_0\) in the preceding Cauchy estimates changes their powers only by \(o(1)\).

## Choosing the distance scale

In fact, given the reduction above, the sufficient conditions we will use are
\[
       \log F=o(\log h),\qquad
       |S_2|=o(R\log h/\log F),\qquad
       F=C_0(2+Wh/R),
\]
with \(C_0\) a sufficiently large absolute constant. We may assume \(0<R\le h\). These conditions hold in all three parts. Use the grid
\[
        D_j=h^{2-\delta/2} F^{8j}\le h^{2-\delta/3},
                           \qquad j=0,1,\ldots .
\]
There are \(\gg_\delta\log h/\log F\) grid points. In particular \(1+|S_2|/R\) is of smaller order than their number.

Call a scale \(D\) bad for the middle range if some nonexceptional column \(v_D\) has at least \(R/4\) distinct rows from the surviving pairs at distances \(D\le |v_D-i|< FD\). Use the whole permitted old list for this definition. For each bad scale choose \(\lceil R/4\rceil\) such rows and one pair per row, and let \(E_D\subseteq S_2\) be their second points. They are distinct and lie within \(2FD\) of \(v_D\).

If \(D_1<D_2\) are bad, a common second point has its first point for the larger step within \(3FD_1\) of \(v_{D_1}\), since the short gap is \(O(h^{.01})\). For each of the at most \(W\) moduli \(q\) at \(v_{D_2}\) this gives \(O(FD_1/q)\) possible first points in the prescribed residue. Each contributes at most \(O(hq/D_2)\) different rows by the primitive horizontal factor bound. The rows selected at the larger step were distinct. Thus
\[
               |E_{D_1}\cap E_{D_2}|\ll h W F D_1/D_2 .
\]
For each \(D_2\) summing over earlier scales gives \(O(h W F^{-7})\le R/20\) by the choice of \(C_0\). Each bad scale therefore requires at least \(R/5\) new second points. At most \(5|S_2|/R\) scales are bad for this reason.

## Controlling the larger distances without a logarithmic loss

Let \(K_*\) be the initial interval cover together with the radius-\(h\) neighborhoods of the exceptional columns. At scale \(D_j\) include also the radius-\(h\) neighborhoods of all columns with at least \(R/4\) members of \(S_2\) within distance \(2D_j\). Write \(K_j\) for this union including \(K_*\). We need a local control on these new intervals even when \(F\) is a constant.

Mark every \(\lfloor R/8\rfloor\)-th second point of \(S_2\) in increasing order of columns. Write \(n_0\) for the number of these auxiliary marks. It is \(O(|S_2|/R)\), and every interval containing \(R/4\) second points contains a mark. Use their columns as a starting set. At scale \(D_j\) take a maximal subset \(C_j\) of the preceding set at mutual distances greater than \(D_j\), starting from the auxiliary marks for \(j=0\). Each original mark is within \(\sum_{l\le j}D_l<2D_j\) of a member of \(C_j\). Thus \(K_j\setminus K_*\) is covered by the intervals of radius \(5D_j\) about \(C_j\). In particular
\[
              |K_j|\ll h^{2-\delta}+h^{1.72}+n_0 D_j
                                  \ll h^{2-\delta/4}.
\]

For \(c\in C_j\) let \(l_j(c)\) be the distance to a nearest other member of \(C_j\), or infinity if there is none. Then
\[
       \sum_j\sum_{c\in C_j}
          \min\{1,F D_j/l_j(c)\}\ \ll\ n_0 .                  \tag{1}
\]
To see this, append one further scale with separation the larger of \(F^8\) times the last scale and twice the length of the working interval. At that scale at most one point remains. For every directed nearest-neighbor edge at step \(j\), charge its summand to the endpoint first removed from the nested sets, breaking ties arbitrarily. An endpoint can be charged at most three times at one scale, since only its two neighbors in the linear order can choose it. If that endpoint disappears at step \(k>j\), both endpoints were still present at step \(k-1\), so their distance exceeds \(D_{k-1}\). Its charge for \(j=k-1\) is at most one. Charges for \(j<k-1\) are at most \(F^{1-8(k-1-j)}\) per edge. Summing backwards proves (1).

It follows that except at \(O(n_0)\) scales the inner sum in (1) is less than \(1/2\). At any such scale
\[
                      \sum_{c\in C_j}D_j/l_j(c)<1/(2F).
\]
We can choose one of these scales which is also good for the middle range.

## Closing the iteration

Fix this \(j\) and put \(K=K_j,\ D=D_j\). At any \(v\) whose radius-\(h\) neighborhood is not in \(K\), the discarded pairs cost less than \(R/10\). The range below \(D\) gives fewer than \(R/4\) surviving pairs since their second points are distinct and within \(2D\). The middle range gives fewer than \(R/4\) rows by goodness.

It remains to bound rows projected over distance at least \(FD\) with first points in \(K\). First points in \(K_*\) give \(O(hW|K_*|/(FD))=o(R)\) by thickness, since \(|K_*|=O(h^{2-\delta}+h^{1.72})\). For each covering interval of radius \(5D\) about \(c\in C_j\), there are \(O(D/q)\) possible first columns per modulus. If \(|v-c|\le FD/2\) it contributes nothing when \(F>10\). Otherwise the translation length is at least \(|v-c|/2\) for \(F>20\). Its contribution is therefore
\[
                        O(hW D/|v-c|).
\]
Among contributing intervals a center nearest to \(v\) in the **whole** set \(C_j\), if it contributes, costs \(O(hW/F)\). For each other contributing center, \(l_j(c)\le2|v-c|\) by using that nearest center, whether or not it contributes. Hence the total from the covering intervals is \(O(hW/F)\) by (1) at the chosen scale. This is at most \(R/5\) for large enough \(C_0\). No such \(v\) can reach the threshold. All subsequent rounds are confined to \(K\), even if the permitted subfamily is thinned differently at each round.

There is a quantitative gap to the typical block estimates. At a fixed fraction threshold the unrestricted argument here uses \(o(h\log\log h)\) possible second points. The [small-divisor refinement](owner_small_divisors.md) permits a small constant times \(h\log\log h\log\log\log h\) for a subquadratic cover. When the second point must be marked, the [current estimate](sparse_reference_charge.md) gives \(O(h(\log\log h)^2)\) outside its interval cover. When the **first** point is marked it does not give even this budget on the second points. Also a rule which adds new columns already at \(h^{1-\eta}\) lost rows can fail by [the growth example](owner_projection_growth.md).
