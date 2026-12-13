# A distance-dependent bound on the number of projection moduli

13 December 2026

Write \(X=\log h\) and \(L=\log X\). In [the selection of a distance scale](owner_scale_selection.md) the unrestricted argument pays for all the divisors of a number of order \(h^2\) at every scale. Near distance \(h^2\) only a few of these divisors can occur together at a typical target. This changes the second-point budget from \(o(hL)\) to a small constant times \(hL\log L\), if the desired conclusion is an interval cover of length \(o(h^2)\).

## The projection operation

Use a working interval of length \(O(h^2)\) and a list \(S\) of at most \(h(\log h)^6\) points in distinct columns, with heights in \([1,h]\). Take any family of ordered pairs
\[
                     A=(i,u),\qquad B=(i+r,u+s)\in S,
                    \qquad A\in S,\quad rs\ne0 ,
\]
with all second points in \(S_2\subseteq S\). A projection onto column \(v\) gives a row \(y\) when
\[
       r(v-i)+s(y-u)=0,\qquad 1\le y,y+s\le h,\qquad
                 |v-i|\ge c h^{1.99},                         \tag{1}
\]
for a fixed \(c>0\). In particular the modulus \(q=|s|/\gcd(|r|,|s|)\) divides \(v-i\). Count distinct rows. A fixed fraction threshold \(R=\kappa h\) with \(0<\kappa<1\) is used throughout. Retain a column and its radius-\(h\) neighborhood whenever there are at least \(R\) rows from pairs with both points retained. The operation can be iterated with arbitrary further restrictions, including color tests, since we bound the unrestricted operation.

**Theorem.** Fix \(0<\delta<.01\) and an initial set covered by intervals of length at least \(h\), total length at most \(h^{2-\delta}\). There are constants \(\epsilon>0,\ c_*>0\) such that, if
\[
                       |S_2|\le c_* h L\log L,
\]
every round together stays in a fixed union of intervals of length at least \(h\), of total length at most
\[
                   h^2\exp\big(-\tfrac12 X^{1-\epsilon}\big).
                                                               \tag{2}
\]
For any fixed \(C_*\), if \(|S_2|\le C_* h L\), the total length can instead be bounded by \(h^{2-\delta'}\) for some \(\delta'>0\) depending on the fixed parameters. Neither assertion requires restrictions on the source heights, the moduli or the first endpoints beyond the hypothesis on \(S\).

The [construction with a marked second point](owner_marked_second_example.md) shows that the order \(hL\log L\) for (2) is best possible for some fixed \(\kappa\), even on a partial list passing the rectangle tests. The threshold in this statement is for a repair rule on a specified list.

## Counting small divisors

Let
\[
        X^{1-\epsilon}\le b\le \delta X/2,\qquad
        w=\log(X/b),\qquad D=h^2 e^{-b}.
\]
We will take \(\epsilon\) a sufficiently small absolute constant. Uniformly over positive integers \(m=O(h^2)\), the number of divisors of \(m\) at most \(e^{40b}\) is
\[
                           \exp(O(bw/L)).                      \tag{3}
\]
In fact set \(\sigma=2w/L\). The number is at most
\[
                   e^{40b\sigma}\prod_{p\mid m}(1-p^{-\sigma})^{-1}
\]
by weighting by \((e^{40b}/d)^\sigma\). The primes through \(\sqrt X\) contribute \(O(\sqrt X\log L)\) to the logarithm of the product, since \(\sigma\gg 1/L\). For larger primes, \(p^{-\sigma}\le e^{-w}=b/X<1/2\). There are only \(O(X/L)\) prime factors above \(\sqrt X\), by taking logarithms of their product. Their contribution is \(O(b/L)\), and the first term is negligible for \(\epsilon<1/4\). This proves (3).

## The reduction at a fixed distance

Restrict momentarily to pairs projecting at distance at least \(D\). For these pairs
\[
             h e^{-b}\le q\le h,\qquad |r|\le e^b.
\]
Set \(R_0=R/40\). Away from \(O(h e^{-10b})\) targets we can discard fewer than \(R/10\) such pairs per target and have both properties below.

* All remaining pairs at a given target have distinct second points.
* They use at most \(W_b=\exp(Cbw/L)\) different moduli there, with a fixed absolute \(C\) chosen sufficiently large.

Here are details. There are at most \(N\le h e^{2b}\) pairs to consider. Group them by \((q,i\bmod q)\) and call a group large at size \(h e^{-5b}\). There are at most \(e^{7b}\) large groups. First partition the target interval into bins of length \(\lceil h e^{24b}\rceil\). Two distinct targets in the same bin share at most \(h e^{-4b}\) pairs from smaller groups. Indeed the common modulus divides the target difference, and its complementary divisor is at most \(2e^{25b}\). By (3) there are at most \(e^b\) possibilities for sufficiently small \(\epsilon\), as \(w\le\epsilon L\). The first residue is prescribed. This restriction to one bin avoids paying the full divisor count at the smallest values of \(b\).

Recall that a collection of sets of size at least \(R_0\) in a universe of size \(N\), with pairwise intersections at most \(H_0\) and \(NH_0\le R_0^2/2\), has size at most \(2N/R_0\). This follows by Cauchy on multiplicities, as in [the concentration proof](owner_modulus_concentration.md). Apply this to the pairs from smaller groups with \(H_0=h e^{-4b}\). In each bin only \(O_\kappa(e^{2b})\) targets receive \(R_0\) such pairs. Their total count is \(O_\kappa(h e^{-22b}+e^{2b})\). Every remaining target with \(R_0\) or more pairs belongs to the progression of a large group.

Work globally on any such progression \(v\equiv j_0\bmod q_0\). When \(\gcd(q,q_0)<h e^{-40b}\), a pair can project at only
\[
                   O(1+h^2\gcd(q,q_0)/(q q_0))=O(h e^{-38b})
\]
targets on the progression. Over all large progressions at most \(O_\kappa(h e^{-29b})\) columns receive \(R_0\) or more such pairs on one of their progressions. For a remaining target choose a containing large progression and remove the pairs with small gcd. Among all the pairs with larger gcd capable of projecting onto this progression, each second point determines its first point. In fact two possible first columns would be congruent modulo \(\gcd(q,q',q_0)\ge h e^{-80b}\), since both match \(j_0\) in the respective divisors of \(q_0\). Their distance is at most \(2e^b<h e^{-80b}\).

On a given progression, two distinct targets with a shared second point now have both \(q,q_0\) dividing their difference \(m\) in absolute value. The reduced numerator and denominator of \(q/q_0\) are divisors of \(m\) at most \(e^{40b}\). Thus (3) gives a bound \(V_b=\exp(C_1 bw/L)\) for the number of possible common moduli. It is crucial that this step uses the recovered first point. A second point by itself does not prescribe a modulus.

For that progression and each target where possible select \(R_0\) or more of the remaining second points, with at most
\[
                     H_1=R_0^2/(4|S|V_b)
\]
selected per modulus. We can take \(S\ne\varnothing\). Any two selections have intersection at most \(H_1 V_b\). Cauchy gives \(O(|S|/R_0)\) such targets per progression, hence \(O_\kappa(e^{7b}(\log h)^6)\) in all. Exclude these targets. At all others discard the moduli of multiplicity at most \(H_1\), costing fewer than \(R_0\) pairs. At most \(|S|/H_1\le W_b\) moduli remain for large \(h\). Together with the option to discard everything at targets receiving fewer than \(R_0\) pairs this proves the reduction. All the exceptional counts fit \(O_\kappa(h e^{-10b})\) since \(b\le .005X\).

For distances below \(D\) use just [the repeated second-point estimate](owner_stable_intervals.md#two-small-exceptional-sets) for all of (1). Outside \(O(h^{.06})\) targets the excess over one pair per second point is below \(R_0\). Include this additional exception in the same allowance.

## A grid of varying ratios

Increase \(C\) if necessary, and decrease \(\epsilon\) so that \(16C\epsilon<1/2\) and the preceding uses of (3) hold. Start with \(b_0=\delta X/2\), and at each step take
\[
       w_j=\log(X/b_j),\quad D_j=h^2 e^{-b_j},\quad
       F_j=\exp(2C b_j w_j/L),\quad
       b_{j+1}= b_j(1-16C w_j/L).
\]
Thus \(D_{j+1}=D_j F_j^8\). Keep the scales through the last \(b_j\ge X^{1-\epsilon}\). Both \(F_j\) and \(W_{b_j}\) decrease and \(F_j\) exceeds any fixed power of \(X\) uniformly. Since
\[
          w_{j+1}-w_j=-\log(1-16C w_j/L)
                     \in[16Cw_j/L,32Cw_j/L],
\]
going from \(w_0=\log(2/\delta)\) to more than \(\epsilon L\) takes \(\Theta_\delta(L\log L)\) steps.

Call \(j\) bad if a nonexceptional column \(v_j\) has at least \(R/4\) distinct rows from the reduced list at that scale, at distances from \(D_j\) through \(F_jD_j\). This test uses the whole permitted list. At a bad scale take one pair per row for \(\lceil R/4\rceil\) such rows. Their second points form a set \(E_j\) of the same size. For two bad scales \(i<j\), any common second point is within \(2F_iD_i\) of \(v_i\). Its first point at scale \(j\) is within \(3F_iD_i\) there. For each of the at most \(W_{b_j}\) moduli at \(v_j\) the first column is fixed modulo \(q\), giving \(O(F_i D_i/q)\) choices. Each contributes \(O(hq/D_j)\) different rows since \(|y-u|=|r|\,|v_j-i'|/(gq)\) with \(g=\gcd(|r|,|s|)\) and first column \(i'\). Thus
\[
              |E_i\cap E_j|\ll h W_{b_j} F_i D_i/D_j .
\]
Summing over \(i<j\) costs \(o(h)\). Indeed \(D_i/D_j=\prod_{l=i}^{j-1}F_l^{-8}\) and \(F_i\ge F_j\). Every bad scale needs at least \(R/5\) new second points. Hence some scale is good for small enough \(c_*\).

For the power saving when \(|S_2|\le C_*hL\), stop instead at \(b_j\ge X e^{-w_*}\). Here \(w_*\) is a fixed constant so large that \(\log(w_*/w_0)>32C(1+5C_*/\kappa)\). Since \(w_{j+1}/w_j\le1+32C/L\), there are more than \(5C_*L/\kappa\) steps. Again some scale is good.

## An invariant cover

Fix a good scale and suppress its subscript. Take \(K\) to be the union of the initial cover, the radius-\(h\) neighborhoods of the exceptional columns at this scale, and the radius-\(h\) neighborhoods of every column with at least \(R/4\) second points in \(S_2\) within distance \(2D\). The last union has length \(O(D |S_2|/R)\) by choosing disjoint equal-radius intervals first. Hence
\[
                  |K|\ll h^{2-\delta}+h^2 e^{-10b}
                           +D |S_2|/R\ll D(1+L\log L).
\]
This implies (2), or the power saving with \(\delta'=e^{-w_*}/2\).

If the radius-\(h\) neighborhood of \(v\) is not contained in \(K\), the short range below \(D\) costs fewer than \(R/4+R_0\) pairs, since their second columns are within \(2D\) of \(v\). At larger distances the discarded pairs cost less than \(R/10\) and the middle range gives fewer than \(R/4\) rows. Beyond \(FD\), for each surviving modulus there are \(O(|K|/q)\) possible first columns in \(K\), by thickness, and \(O(hq/(FD))\) rows per first column. This yields \(O(hW_b|K|/(FD))=o(h)\). Thus \(v\) never reaches the threshold. This proves the theorem.

The gain here concerns only distant projections. For a typical block the present [sparse disagreement estimate](sparse_reference_charge.md) gives \(O(hL^2)\) marked second points outside the thick intervals. The gap between that budget and \(hL\log L\) cannot be settled merely by counting all such points against the projection rule at every fixed fraction threshold.
