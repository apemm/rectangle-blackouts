# Iterating the projection test one column at a time

13 December 2026

In the earlier [examples of quadratic growth](owner_marked_first_density.md), keeping a column also keeps its neighbors. Here a column that receives many bans is kept by itself. Thus if two new columns form a source pair, **both** must have received the required number of bans. Under a bound on the number of eligible pairs I get a power saving even with the present budget for the total number of marks and whichever endpoint is marked.

## Statement

Use \(h\) rows and a working interval of \(O(h^2)\) columns. The old list \(S\) consists of at most \(h(\log h)^6\) points in distinct columns. A permitted ordered pair has
\[
          A=(i,u),\qquad B=(i+r,u+s),\qquad rs\ne0.
\]
It projects one row \(y\) onto a target column \(v\) if
\[
     r(v-i)+s(y-u)=0,\qquad y,y+s\in[1,h]\cap\mathbb Z,\qquad
                              |v-i|\ge h^{1.99}.                 \tag{1}
\]
The pair may be subject to additional restrictions. The primitive vertical modulus \(q=|s|/\gcd(|s|,|r|)\) divides \(v-i\). Discard pairs with no projection. Thus \(q\ge h^{.99}\) and \(|r|\le h^{.01}\).

Fix \(0<\kappa<1\) and \(0<\delta<.01\). Let \(K_0\) be a union of intervals of length at least \(h\) with total length at most \(h^{2-\delta}\). It is the initial set of retained columns. Call pairs touching \(K_0\) seed pairs. Every other permitted pair must have at least one endpoint in a specified set of \(M\) marked points outside \(K_0\). Assume that the number of permitted nonseed pairs is at most \(he^{2a}\), where
\[
 X=\log h,\qquad 10\log X\le a,\qquad
                         a^2(1+M/h)=o(X).
\]
No bound on the number of seed pairs is needed beyond the size of the list.

**Theorem.** Starting at \(K_0\), adjoin any column with at least \(\kappa h\) distinct projected rows from permitted pairs already having both endpoints retained. Do not adjoin neighboring columns automatically. After arbitrarily many steps, even the union of the radius-\(h\) neighborhoods of the retained columns has length
\[
                         O(h^{2-\delta/5}).                     \tag{2}
\]
In particular this allows \(M=O(h(\log\log h)^2)\) and up to \(h\exp(2(\log h)^{.4})\) nonseed pairs. It permits both orders of marked endpoint together. One sufficient condition on the marks for the pair bound is that every interval of length \(10h^{.01}\) contain at most \(e^a\) marks outside the seed. Indeed for either choice of the other endpoint there are at most that many marked neighbors, and \(2|S|e^a\le he^{2a}\). Neither the pair bound nor this local condition is assumed for an arbitrary leading component.

## A bound on distant projections

Let \(\mathcal P\) be any family of at most \(h e^{2a}\) pairs satisfying (1). For a distance \(D\ge h^{1.99}/4\) let \(K\) be a union of intervals each of length at least \(h\). Suppose
\[
                           |K|\le De^{-200a}.
\]
At most \(O(h e^{-36a})\) columns receive \(h e^{-a}\) distinct rows from pairs of \(\mathcal P\) with first column in \(K\) and distance \(D\le |v-i|<2D\).

Select \(\lceil h e^{-a}\rceil\) such rows at every receiving column and one witnessing pair per row. At fixed \(v\) and modulus \(q\) there are \(O(|K|/q)\) first columns, since \(i\equiv v\bmod q\) and \(q\le h\). Each has only one first height. With \(g=\gcd(|r|,|s|)\), the displacement
\[
                 |y-u|=\frac{|r|}{g}\frac{|v-i|}{q}
\]
permits \(O(hq/D)\) rows, including both signs. Thus each modulus contributes \(O(he^{-200a})\) selected rows.

Fix one selected pair of modulus \(q\). Among the other selected pairs at \(v\), consider those of modulus \(q'\) with
\[
                    {\rm lcm}(q,q')\le (D/h)e^{42a}.
\]
Both moduli are at least \(D/h\), so the numerator and denominator of \(q'/q\) in lowest terms are at most \(e^{42a}\). The \(O(e^{84a})\) possible moduli together contribute \(O(h e^{-116a})\) rows. Consequently each receiving column supplies \(\gg h^2e^{-2a}\) ordered pairs of witnesses with larger least common multiple. Any one ordered pair occurs at most \(O(1+he^{-42a})\) times, since both residues are prescribed and the two distance conditions restrict the column to an interval of length at most \(4D\). The universe of ordered pairs has size at most \(h^2e^{4a}\). Division gives the bound.

## Distance from a small set of columns

If \(|S|<\kappa h/100\), the [repeated second point estimate](owner_stable_intervals.md#two-small-exceptional-sets) already confines every activation to \(O_\kappa(h^{.06})\) exceptional columns. Otherwise place centers at every \(\lfloor\kappa h/100\rfloor\)-th column of \(S\) in order. Let \(d(v)\) be distance to the nearest of these \(O_\kappa(X^6)\) centers. Take all indices
\[
       D_j=h^{2-\delta/2}\exp(500ja),
           \qquad 0\le j\le n,\qquad D_j\le h^{2-\delta/4}.
\]
Thus \(n\gg_\delta X/a\). Assign each nonseed pair to one of its marked endpoints, called its anchor. A pair is active once both endpoints have been retained.

There are two exceptional sets \(E_0,E_1\) depending only on the input.

1. We have \(|E_0|\le h^{.8}\). Any newly retained \(v\notin E_0\) with \(d(v)\ge D_0/2\) received at least \(\kappa h/2\) distinct rows from nonseed pairs.
2. We have \(|E_1|\le h e^{-30a}\). For any \(1\le j\le n\), a newly retained \(v\notin E_0\cup E_1\) with \(d(v)\ge D_j/2\) received at least \(\kappa h/2\) distinct rows from nonseed pairs with anchor at distance at least \(D_{j-1}\) from the centers.

A reception at activation uses only already active pairs. For the first claim discard the exceptional targets of the repeated second point estimate with repeat allowance \(\kappa h/100\). At \(d(v)\ge D_j/2\) the sources at distance below \(D_j/4\) have their second points in a center-free interval about \(v\), since \(|r|\le h^{.01}\). Thus they cost less than \(\kappa h/20\) rows for every \(j\).

The first columns of seed pairs lie within \(h\) of \(K_0\), a set of length \(O(h^{2-\delta})\) covered by intervals of length at least \(h\). Use the [modulus concentration theorem](owner_modulus_concentration.md#consequence-for-intervals-of-retained-sites) with threshold \(\kappa h/10\) and with list exponent smaller than \(\delta/10\). Outside at most \(h^{.72}\) columns this many rows from seed pairs at distances at least \(D_0/4\) would require length at least \(D_0 h^{-\delta/10-o(1)}/8\) in that cover. This is impossible. These two exceptional sets give \(E_0\).

For the second claim the first columns of nonseed pairs anchored at distance less than \(D_{j-1}\) are in a union of length \(O_\kappa(X^6D_{j-1})\) about the centers. At distances at least \(D_j/4\) use the preceding bound on distant projections for all dyadic ranges starting at \(D_j/4\). The length hypothesis holds by the ratio of successive \(D_j\). Take \(E_1\) to be the union of the exceptions over all \(j\) and ranges. There are \(O(X^2)\) applications. Outside \(E_1\) these pairs cost \(O(Xhe^{-a})=o(h)\) rows at those distances. This proves both claims, uniformly over the order of retention.

## Counting active pairs

A given pair can project onto at most one column of an interval of length \(10h^{.01}\), by the lower bound on \(q\). Thus in any such interval there are at most \(2e^{2a}/\kappa\) newly retained columns outside \(E_0\) with \(d(v)\ge D_0/2\). Indeed use the first claim and all \(h e^{2a}\) nonseed pairs. A second point alone need not satisfy this uniqueness in a short interval.

At any time, among the active nonseed pairs with anchor at distance at least \(D_1\), those touching an exception number at most
\[
        O_\kappa(h^{.8}h^{.01}+h e^{-30a}e^{2a})\le h e^{-20a}
                             =:b .                              \tag{3}
\]
For \(E_0\) use the bound on \(|r|\). For the remaining pairs touching \(E_1\), the other endpoint is outside \(E_0\), was newly retained since this is a nonseed pair, and lies at distance at least \(D_0/2\). Thus we may use the short interval bound just obtained. Both orientations have been allowed.

Let \(P_j\) count the active nonseed pairs with anchor distance at least \(D_j\). Let \(m_j\) count the marked points whose distances are in \([D_j,D_{j+1})\), and look at a fixed time in the process. For \(1\le j<n\) I get
\[
        P_j-P_{j+1}\le b+\frac{4m_j}{\kappa h}P_{j-1}.          \tag{4}
\]
For each possible anchor in the layer, the other endpoints are all within \(h^{.01}\) of it and at distance at least \(D_j/2\) from the centers. Apart from (3), each required at least \(\kappa h/2\) receptions from the family counted in \(P_{j-1}\), by the second claim. This family may only have grown since the activation. A single pair can supply only one of these columns. Each column can serve in at most two orientations for the given anchor. This proves (4).

## A run of layers with few marks

At most \(100M/(\kappa h)\) indices have \(m_j>\kappa h/100\). Since \(a^2(1+M/h)=o(X)\), some \(t=\lceil4a\rceil\) consecutive layers ending at \(j=l-1\) have \(m_j\le\kappa h/100\), with \(l-t\ge1\) and \(l\le n\).

Suppose there is a first new retention outside \(E_0\cup E_1\) at distance at least \(D_l/2\) from the centers. Take the counts **just before** this step. We have \(P_l\le b\) by (3), since every such anchor is itself a newly retained column at the indicated distance. The second claim requires \(P_{l-1}\ge\kappa h/2\).

However, throughout the run, (4) gives
\[
                      P_j\le b+P_{j+1}+.04P_{j-1}.
\]
Starting at \(P_l\le b\) and going backwards gives
\[
         P_j\le 2^{l-j+1}b+.2P_{j-1}\qquad(l-t\le j\le l).
\]
Indeed substitute the bound at \(j+1\), move \(.2P_j\) to the left and use \(2^{l-j}\ge2\). Now iterate forward, using \(P_{l-t-1}\le he^{2a}\), to obtain
\[
        P_{l-1}\le 2^{t+2}b+.2^t he^{2a}=o(h).
\]
This contradicts the requirement for the step. The reasoning applies also to simultaneous rounds by ordering the retentions in each round arbitrarily.

## Recovering a power saving

Simply adjoining the neighborhoods of all of \(E_1\) would lose (2). Instead use (3) once more. Throughout the process \(P_l\le b\), since its anchors must be exceptional. Outside this family, all active first points are in the \(h\)-neighborhood of \(K_0\) or within \(D_l+h\) of a center. The latter set has length \(O_\kappa(X^6 h^{2-\delta/4})\). For \(d(v)\ge h^{2-.21\delta}\), the latter first points have distance at least \(h^{2-.21\delta}/2\) from \(v\). By modulus concentration again, with threshold \(\kappa h/4\) and list exponent smaller than \(\delta/100\), outside \(h^{.72}\) exceptions that many rows from those points would require length at least \(h^{2-.21\delta-\delta/100-o(1)}\), an impossibility. At such \(v\) outside \(E_0\) the first claim requires at least \(\kappa h/2\) rows from nonseed pairs. The extra \(b\) pairs do not suffice.

This argument bounds the retained set by the seed, \(E_0\), the last \(h^{.72}\) exceptions and the intervals of radius \(h^{2-.21\delta}\) about the centers. The gap \(.25-.21-.01>0\) suffices in the last comparison, and \(.21>.20\) absorbs the logarithmic factor in the number of centers. Enlarging all these sets by \(h\) gives (2).

## Scope

The proof needs the number of possible nonseed pairs, or an upper bound on the number that can ever be active. The latter suffices because the distant projection estimate and (3) may be applied to the final active family of a proposed iteration. Every earlier step still uses only pairs from that family. This observation does not by itself bound its size.

The theorem applies to projections with an extra incompatibility test whenever all eligible nonseed pairs meet the marks. It does not automatically apply after adding old columns for other geometric tests, or when the column's neighbors must also be retained. In particular (4) charges activations of the other endpoint. Keeping even a short interval about an activation can change that calculation. The [fixed list failures](owner_first_lift.md) also allow the original list to be kept everywhere from the outset. The theorem here concerns how much of that list may become necessary under one specified rule.
