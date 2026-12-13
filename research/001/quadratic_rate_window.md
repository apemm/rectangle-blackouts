# The remaining row partitions and the frequency of phase changes

Use the [quadratic rigidity theorem](quadratic_cut_rigidity.md). Write \(c_0(y)=\binom y2+wy+z\bmod2\) for a closest quadratic coloring to the balanced cut \(\pi\), and \(r=d_Q(\pi)\) for the number of exceptional rows, where \(c_\pi\ne c_0\). Let \(\lambda_Q\) be the protected rate on \(c(y)=\binom y2\bmod2\) with a single quadratic time phase \(t(x)=\binom x2+ux+v\bmod2\). Its four shifts have the same rate by translation. Put
\[
        G=(\log h)^2(\log\log h)^2,\qquad R_2=G/h .
\]
All comparisons of singleton words use the full set of remote owners.

**Theorem.** There are absolute \(b,C>0\) such that along any sequence with \(r=o(h)\),
\[
           \log\rho_\pi\le \log\lambda_Q+C R_2-b r/h .          \tag{1}
\]
Consequently, with \(R_h^*=\max_\pi\rho_\pi\),
\[
 \log\lambda_Q\ \le\
 \liminf_{m\to\infty}\frac{\log a_h(m)}m
 \ \le\ \limsup_{m\to\infty}\frac{\log a_h(m)}m
 \ \le\ \log R_h^*\ \le\ \log\lambda_Q+O(R_2).                  \tag{2}
\]
Only partitions with \(r\le C'G\) can reach \(\lambda_Q\) for a sufficiently large absolute \(C'\). This gives at most \(\exp(O((\log h)^3(\log\log h)^2))\) candidate partitions, and the others together contribute at most an \(O_h(\exp(-cR_2 m))\) fraction of the optimum count at each sufficiently large fixed height.

There is also a statement about the trajectory. With an exponentially small exceptional fraction as \(m\to\infty\) at such fixed heights, the optimum board has the following property. Except for at most \(C'' R_2 m\) starts of length-\(h\) intervals, the singleton columns in the interval agree with a quadratic time phase in the coloring \(c_0\), with at most \(\delta h\) errors. Here \(\delta>0\) is a sufficiently small fixed number. Doubles can be ignored in measuring the errors. The phase may change between intervals. This estimate controls the frequency of departures, without assuming that a single phase wins globally.

## The reference process

Fix \(r=o(h)\). We need estimates with small costs at the ends of intervals. In a single phase allow every row with \(c_0(y)=t(x)\) at column \(x\). The [periodic phase proof](periodic_protected_components.md) removes the remote-owner tests for the cut \(c_0\) itself. Write \(s_t(l)\) for the number of words obeying its remaining four- and six-letter geometric conditions on an interval of length \(l\), including the appropriate shift of \(t\). The [long support estimate](long_support_tail.md) gives
\[
             \log s_t(l)\le l(\log\lambda_Q+O(R_2))+o(h),       \tag{3}
\]
uniformly in \(l\). It includes the comparison between the two quadratic row patterns up to color exchange. A bound exponential in \(h^2\) as an end factor would be insufficient. We also have \(\log\lambda_Q=\log(h/2)+o(1)\) by the protected phase estimate.

## The penalty within a run

Fix a sufficiently small absolute \(\delta>0\). Call a length-\(h\) word bad if no phase agrees with its \(c_0\)-colors outside \(\delta h\) positions. By [quadratic local stability](quadratic_local_stability.md), the number of bad legal words in cut \(\pi\) is at most \((h/2)^h\exp(-\gamma h)\) for an absolute \(\gamma>0\). The bound there, which can charge exceptional rows as well, is strong enough for this definition. Every word with no bad interval and length \(l\ge h\) has a unique phase valid on all its length-\(h\) windows since two distinct phases differ on at least half the overlap up to a bounded error.

We claim that for any small fixed \(\zeta>0\), and for \(l\ge Kh\) with \(K\) large enough after \(\zeta\), the number of such words of a given phase is at most
\[
                    s_t(l)\exp(-b_1 r l/h+O(l/h)+\zeta h) .      \tag{4}
\]
The constant \(b_1>0\) and the permissible \(\delta\) are independent of \(K,\zeta\). We detail all adaptations of the [linear-phase proof](optimal_phase_departures.md#allowing-disagreement-within-a-run). A correct letter means \(c_0(y)=t(x)\), including both exceptional and ordinary rows. The product experiment over correct letters uses alphabets of size \(h/2+O(1)\).

Prescribe all \(k\) incorrect letters, including locations and rows. Let \(X\) consist of those where the actual color \(c_\pi(y)\ne t(x)\), and \(H\) the others. Write \(u,v\) for their sizes. Since a position in \(H\) uses an exceptional row, at most \(r\) levels are possible. Retaining only ordinary geometric tests off the incorrect positions gives an upper bound
\[
                 s_t(l)(3/h)^k\exp(C_0 k)
\]
for the number of possible partial words on the remaining columns by the erasure argument. Each of the following three deductions gives a separate additional exponential factor for this same upper bound, allowing a common larger absolute \(C_0\).

**Pairs.** For an exceptional row \(a\) and an ordinary row \(b\equiv a\bmod4\) the two rows have opposite actual colors. Two black points in row \((a+b)/2\) at distance \(|a-b|\) have these rows on their other, vertical diameter. There are \(\gg rh\) distinct templates. Both prescribed letters lie in the protected alphabet for exactly half of the starting residues since the gap is a multiple of four. As in [the scaled detector proof](constant_singleton_weight.md), thin the templates by greedy coloring to retain a constant proportion with at most \(\eta h\) per midpoint row, for a sufficiently small constant \(\eta>0\). Indeed each midpoint row belongs to \(O(h)\) templates by the choice of the first endpoint. In any starting interval of length \(l-h\), each retained template gets at least \((l-h)/2-2\) translates. The pair-forcing estimate there works unchanged with the nonconstant alphabets, since their point probabilities are \(O(1/h)\) and the geometric loads at two pins use only the size of the alphabets. Erasure costs \(\exp(O(k))\). We obtain a factor
\[
                            \exp(-c_1 r(l-h-4)/h).
\]

**Triples completing at \(X\).** Write \(B=l/h\), divide the word into \(h\)-blocks, possibly ending with a shorter one, and let \(u_i,v_i\) be the two occupancies. Put
\[
   \theta_i=\max_j\frac{u_j+v_j}{h(1+|i-j|)^2},
                    \qquad T_i=\log(1/\theta_i).
\]
Omit zero terms if \(k=0\). On blocks with \(\theta_i\ge B^{-2}\), use [the target triples](local_phase_departures.md#target-triples) at every \(X\) site. The missing vertex must be a nonexceptional row of color \(t(x)\) in the middle third of the strip. There are \(\gg h\) choices as \(r=o(h)\). Multipliers divisible by four make all other vertices correct. The color of the actual singleton in the missing column is opposite, as required. The needed span toward the longer side is \(O(h\theta_i^{-1/12})\le O(hB^{1/6})<l/2\) for large \(K\), so the full argument gives a factor
\[
                       \exp\left(-c_2\sum_{\theta_i\ge B^{-2}}
                                              u_i T_i^2\right).
\]

**Triples through \(H\).** Apply the greedy noncollinearity rule of [the third estimate](unweighted_local_dominance.md#a-third-estimate-for-the-other-even-letters), obtaining the retained set \(J\) of size \(w'\). Take fixed coprime primitive components \(p,q\) in \([M,Y]\) with \(p\) even and \(q\) odd. At a retained point \(P\) use legs \((pg,\sigma qg),(-qj,\sigma pj)\) with \(qg,pj\in[h/16,h/8]\), both multipliers congruent to **two modulo four**, and \(\sigma\) pointing to the longer side in height. Each leg has exactly one coordinate equal to two modulo four and the other zero. Hence each changes the bit \(c_0(y)+t(x)\) by one. Both endpoints are correct, and the missing fourth vertex is incorrect. Discard it if its row is exceptional and require the actual correct letter in that column to avoid exceptional rows. Its color then differs from the missing one.

The intersection and pinning argument of the third estimate now applies. For fixed direction there are \(\gg h^2/(pq)\) choices, losing \(O_Y(rh+\delta h^2+h)\) to the missing-row test, incorrect columns, coinciding columns and other retained centers' lines. An endpoint pin determines its center and direction, giving \(O(h/M)\) possibilities for the other endpoint. A replacement pin alone still needs two letters. With the two new endpoints forced, the conditional probability of an exceptional replacement is at most \(O(r/h)\). Summing the coprime reciprocal products of the chosen primitive parity gives an arbitrarily large constant by choosing \(Y\) sufficiently large after \(M\). This yields the third factor
\[
                         \exp(-A w'_{\rm int}),
\]
where \(w'_{\rm int}\) counts the retained positions outside the first and last \(4Yh\) columns. The desired \(A\) is fixed before \(Y\), and then \(\delta\) sufficiently small. The common \(C_0\) multiplying \(k\) is independent of \(A\).

### Summation

Take the geometric mean of these three estimates. Allow \(h^u\) row choices on \(X\). Its positions in the blocks cost at most \(\exp(F)\), \(F=\sum_{u_i>0}u_i\log(eh/u_i)\). We have \(F\le\sum_i u_i(1+T_i)+C(u+v)\) by summing the smoothing kernel. For \(\theta_i\ge B^{-2}\) the negative quadratic term absorbs seven times the corresponding linear bound and all fixed multiples of \(u_i\), by taking \(\delta\) sufficiently small. For other blocks the extra logarithmic cost is \(O(h\log(2B)/B)\) in all, since \(\theta(1+\log(1/\theta))\) increases on \((0,1)\) and \(u_i\le h\theta_i\). Keeping \(-6F\) in the exponent pays for the sum over counts at cost \(\exp(O(l/h))\). The remaining \(H\) factor is at most
\[
                    (C_3/h)^v\exp(-A w'_{\rm int}/3).
\]
Each unretained point lies on a selected line through a retained point at one of \(r\) possible levels. The cost of choosing them is at most \((1+C_3/h)^{O_Y(rw')}\le e^{w'}\). Summing the retained points costs at most
\[
            \exp\{O_Y(r)+ l(C_3r/h)\exp(1-A/3)\}
\]
with \(C_3\) independent of \(A\). As in [the end-cost argument](parity_exclusion.md#keeping-the-end-cost-small), the \(O_Y(r)\) takes care of both end zones. Choose \(A\) initially so the term linear in \(l\) is at most \(c_1 r l/(6h)\). This leaves the claimed penalty from the pair term. The end cost \(O_Y(r)+O(h\log(2B)/B)\) fits within \(\zeta h\) by first choosing \(K\) large and then taking \(h\) sufficiently large. This proves (4).

## Unrestricted words

In a singleton word of length \(n\) choose a maximal collection of \(j\) disjoint bad intervals. All \(j+1\) pieces between them have no bad subinterval. For each piece of length \(l\), (3), (4) and the short-word part of quadratic stability give the upper bound
\[
      \exp\{l(\log\lambda_Q+C_4 R_2-b_1 r/h)+\gamma h/4\}.       \tag{5}
\]
Indeed for long pieces use \(\zeta=\gamma/16\) and allow four phases. For \(0\le l\le K h\) the short-word estimate is \(l\log(h/2)+o(h)\) in the logarithm, and \(|\log(h/2)-\log\lambda_Q|+r/h=o(1)\). Each bad interval instead contributes at most
\[
          \exp\{h(\log\lambda_Q+C_4 R_2-b_1r/h)-3\gamma h/4\}
\]
for sufficiently large \(h\). The choices of the \(j\) starts, even summed over all \(j\le n/h\), cost \(\exp(O(n\log h/h)+o_h(n))\). Since \(\log h/h=o(R_2)\), the resulting log rate bound is (1). More precisely an additional factor \(\exp(-\gamma h j/2)\) remains, apart from a single end factor \(\exp(\gamma h/4)\).

The [last step of the rigidity proof](quadratic_cut_rigidity.md#from-local-structure-to-the-maximum-count) excludes all sequences staying a positive relative distance from the quadratic patterns, with a loss much larger than \(R_2\). Consequently any sequence of cuts with rate at least \(\lambda_Q\exp(-R_2)\) has \(r=o(h)\). Applying (1) to such sequences shows \(r\le (C+1)G/b\) for all sufficiently large heights. This proves the list and rate assertions by increasing \(C'\) if necessary. A choice of a quadratic pattern and at most \(C'G\) exceptional rows gives the stated upper bound on the list size. The lower estimate at all widths in (2) follows from the [unrestricted quadratic return construction](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count). The upper and the exponential exclusion follow by projection from saturated boards to singleton words, which costs only \(O_h(m^{q_h})\) at any fixed height. The loss of \(R_2\) in log rate outside the list can absorb all polynomial factors by decreasing the absolute constant.

Finally, every bad interval intersects a selected one by maximality, so there are at most \(2hj\) bad starts. Taking \(j\) larger than a sufficiently large constant times \(R_2 n/h\) pays for all the \(C_4R_2 n\) error and leaves a loss of order \(R_2 n\). The same projection and the \(O_h(1)\) intervals affected by double columns prove the claimed frequency estimate for the optimal boards.

This still permits several transitions inside a history of length \(2(1+\lfloor(h-1)^2/4\rfloor)\). It does not put every leading component into the boundary component. The transfer product gives a single equivalent under that stronger assertion, as discussed in [the results overview](README.md).
