# What it takes to prevent the return of a label

12 December 2026

Fix a balanced row cut and a singleton component of rate at least \(\lambda_Q\), at sufficiently large height. In [the blank construction](component_blank_returns.md) one removes a few retained occurrences of either row of a proposed label. Here I try to change the letters at these positions while preserving their colors. The only obstruction that survives is a **nearly full set of row bans from very long projections**, close to the occurrence to be changed.

Use the notation of [component insertion](component_insertions.md) and [the heavy-row count](component_heavy_rows.md). On a block of length \(5L\) we have a retained set \(F\), a middle interval \(I\) of length \(L\), and an old list \(S\) of at most \(h(\log h)^6\) points. The set \(F=F(S)\) is computed before an individual insertion is attempted. Write
\[
 \gamma=10^{-4},\qquad \sigma=\zeta/1000,\qquad
                     \epsilon_0=\tau/1000.
\]
In particular \(0<\epsilon_0\ll\sigma\ll\zeta\ll\gamma\). Say a row is available at \(v\) if it is ordinary and has the original actual color \(\Gamma_v\).

## The list of obstructed columns

Use only ordered pairs \(A,B\) in the intersection of the list \(S\) and the retained columns \(F\). Write \(B-A=(r,s)\) with \(rs\ne0\). For a proposed row \(y\) at \(v\), let this pair ban the row if
\[
 \begin{gathered}
    |v-A_x|\ge h^{2-\gamma},\qquad
    r(v-A_x)+s(y-A_y)=0,\qquad
    1\le y+s\le h,\\
                        \pi(y+s)\ne\Gamma_{v+r}.
 \end{gathered}                                                   \tag{1}
\]
Use only frames in the inspected region. The fourth point is \((v+r,y+s)\). Here \(|r|\le h^\gamma\). In the applications \(v\) is within \(3h\) of \(I\) so the short partner column is present. Call \(v\) obstructed if fewer than \(h^{1-\sigma}\) available rows survive these bans. Write \(V\) for the set of such columns within \(3h\) of \(I\). It depends only on the common old list, record and retained set. In particular the label has not been specified.

**Theorem.** On a positive fraction of the blocks on a typical path, a single choice of the old list works as follows for every proposed label. Apart from \(o(h^2)\) sites \(x\in I\), allowed to depend on the label, it can be inserted at \(x\) on a return with **no blanks** if every retained horizontal blocker at \(x\) is at distance greater than \(h^{0.13}\) from \(V\). The singleton colors off \(x\) are preserved.

Consequently a label with no return requires \(\gg h\) obstructed columns, even \(\gg h\) of them separated by more than \(h\). A retained occurrence of one of the two label rows must lie within \(h^{0.13}\) of each of these separated columns. Indeed every horizontal blocker is within \(h\) of \(x\). Take a maximal subset of \(V\) near such occurrences separated by more than \(h\). Intervals of radius \(3h\) about this subset must cover all but \(o(h^2)\) sites of \(I\).

## Preparing the candidate site

Use the enlarged set of simultaneous requirements of [the sparse recoloring proposition](component_recoloring.md). Impose the following additional restrictions on \(x\).

1. Take \(x\notin F\) and omit the first and last \(2h\) columns of \(I\). Use the [prescribed-pair exclusions](component_pair_sites.md) apart from the horizontal test. Also omit \(x\) when an endpoint of the other diameter of a tilted rectangle with vertical diameter equal to this double has column in \(F\). This costs \(O(|F|h^{o(1)})\), by factoring a sum of two squares.
2. Let \(Z\) consist of all retained sites giving a horizontal obstruction to the label. Require \(|Z|\le(\log h)^7\). Require the distances of \(x\) from \(Z\) and from the columns of \(S\) to exceed \(h^{0.3}\). Each proposed row occurs at most \(O(h(\log h)^5)\) times by the block choice of the blank construction. Each occurrence blocks at most \(h\) positions. Thus the average of \(|Z|\) is \(O((\log h)^5)\), and the distance conditions also exclude \(o(h^2)\) sites.
3. Require the whole interval \([x-3h,x+3h]\) to miss the thick exceptional intervals of [the interval estimate](interval_core.md), using \(\nu\) from component insertion. Include its moderate opposite-pair estimate down to the cutoff in (1), at threshold \(h^{1-\gamma/4}\) per dyadic scale. Use the **long horizontal leg** for this cutoff, splitting the last scale if necessary. The span is comparable to that length and the estimates hold up to constant factors. For distances below the cutoff the number of resulting two-pin row bans is \(O(h^{1-\gamma/4+o(1)})\). The interval estimate permits the enlargement since its exclusions are of length at least \(h\).
4. For every dyadic \(D\ge h\) up to a constant times \(h^2\), require
\[
    |S\cap[x-100D,x+100D]|\le h^{\epsilon_0}D/h,\qquad
    |F\cap[x-100D,x+100D]|\le D h^{-\zeta/2}.
\]
Count columns in these expressions. Summing over \(x\) and the scales bounds the cost by
\(O(h^{1-\epsilon_0}|S|\log h + h^{\zeta/2}|F|\log h)=o(h^2)\).

All restrictions are compatible with the asserted loss. Membership of a candidate \(Z\) need not be known from \(S\). We shall sum over *all* possible lists of its allowed size.

## Choosing which sites to change

It suffices to solve the tests on the retained letters and proposed double, with the required missing colors, by [sparse recoloring](component_recoloring.md). Fix \(x,Z\) as above, with \(Z\) disjoint from the \(h^{0.13}\)-neighborhood of \(V\). Start with the old list \(S\). During the moment below add to it at most \(5k\) actual original points, where
\[
                        k=\lceil(\log h)^9\rceil .
\]
Call the enlarged list \(S'\). At this prefix form \(P\) by starting at \(Z\) and adjoining every site of \(S'\cap F\) within \(h^{0.11}\) of the set so far, until no more are reached. There are \(O(h^{\epsilon_0})\) such sites within \(2h\) of \(x\). Hence every chain travels less than \(h^{0.12}\) from its starting site, and cannot leave that range of \(2h\). In particular \(P\subseteq F\cap I\) misses \(V\), has size at most \(h^{\tau/10}\) and is at distance greater than \(h^{0.2}\) from \(x\). No supplied point kept fixed in \(F\setminus P\) is within \(h^{0.11}\) of a site in \(P\).

Choose independent letters in \(P\) from the available rows remaining after (1) for the **original list \(S\)**. Their atoms are at most \(h^{-1+\sigma}\). The other retained sites keep their original letters and \(x\) receives the proposed double. No test entirely on fixed letters can fail. This follows from item 1 above and \(Z\subseteq P\), using that the colors at \(P\) have not changed. Every test still to be imposed on the retained instance has a black requirement in \(P\).

## One factor for the retained instance

For each \(v\in P\) count the capped load as in [the two-sided proof](bridge_two_sided.md). In a factor use the supplied original points of \(S'\) only when retained and fixed, and charge \(3/h\) for each unrevealed original point used. Give every required new letter weight at most \(h^{-1+\sigma}\). In bounds first made with \(3/h\), increasing this weight costs at most \(h^{6\sigma}\) per factor, including for a single row ban. If a previously exposed original column is being resampled, it is a new letter and still carries the new weight.

* For geometric tests using at most one label point the first estimate of [the interval argument](interval_core.md) gives \(h^{-0.001}\) before this increase. The no-near-pin condition holds also for the label. The extra list has at most \(5k+1<h^\nu\) points. A completed pinned first triangle at a specified common point is counted only once, as in the insertion proof.
* For tests requiring both label points use [the repeated-column calculation](bridge_double_late.md). Its axis, mixed, hidden and two-label second rectangle cases use no fine exclusions. A first rectangle with both label points and a third black private point in \(F\) is impossible by item 1. For one label point in each rectangle, if the other nontarget private point of the second rectangle is supplied, a near pin at spans above \(h^{1.90}\) is impossible. At smaller spans use the short count or \(O(h^\nu M)\) for a near and a far point as in that proof. When both pins are far, the label fixes one of the pair leaving \(O(\min(M,J)+1)\) choices for its partner. When that nontarget point is unsupplied the horizontal distance to \(x\) exceeds \(h^{0.2}\), so only the direct large-distance count there is needed. These estimates give at least the same \(h^{-0.001}\) bound.
* Vertical rivals with a supplied other point cost \(O(h^{-1+\nu+o(1)})\), since the fixed gap gives divisor choices of rows. For an unsupplied point use \(O(h^{1-\zeta/2})\) columns of \(F\) within range, \(O(h^{1+o(1)})\) choices of heights per column by the same factorization allowing translation, and charge twice.
* In an owner triangle with two supplied points besides \(v\), the interval estimate and item 3 above cover everything except opposite pairs at distance at least \(h^{2-\gamma}\). For these pairs the label is too close to be a source. Also \(v+r\ne x\) since \(|r|\le h^\gamma<h^{0.2}\). A pair entirely in \(S\) gives no ban left by (1). Each added pin has only \(O(h^\gamma)\) partners. These cases cost \(O(k h^{\gamma-1})\) in the original weights.
* In an owner triangle at span of order \(D\ge h\), the short horizontal length has \(O(J)\) choices with \(J=O(h^2/D)\). With neither of the two other black points supplied choose one opposite black column in \(F\) in \(O(Dh^{-\zeta/2})\) ways. This and the short length fix both horizontal changes up to roles. Factoring their product leaves divisor choices, then \(O(h)\) vertical translates. Three charged letters give \(O(h^{-\zeta/2+o(1)})\). With a supplied opposite point there are \(O(h^{\epsilon_0}D/h)\) choices for that point, \(O(J)\) lengths, no translation and two charges. With a supplied short neighbor of \(v\), the gap is fixed, leaving \(O(Dh^{-\zeta/2})\) choices of the required opposite column per neighbor and two charges. There are \(O(h^{\epsilon_0})\) supplied neighbors. At spans below \(h\) the same estimates work with \(D=h\). They need no mark assumption. A missing point in the double column is tested for either color as in the insertion proof.

The estimates bound the sum of conditional weights for a single factor by \(h^{-\zeta/4}\) per target after the increased weights and all dyadic sums. In particular the sum over \(P\) is at most \(h^{-\zeta/5}\).

## Updating the repair set inside a moment

Here the ordering of the choices matters. For a fixed block and record suppose that **every** old list fails at least one of the simultaneous requirements, including now the repair assertion. At a given \(S\) an earlier failure is treated exactly as before. For a failure of repair fix one of the \(O(h^2)\) labels, \(x\) and a possible \(Z\). Their joint cost is at most \(\exp(O((\log h)^8))\). Keep the indicator that these data satisfy the hypotheses for this \(S\), but no allowed repair on the retained set works.

At each prefix, the particular \(P=P(S')\) is one permitted repair set. The event in the indicator implies that, for this \(P\), at least one capped load exceeds a fixed \(\eta<1/30\). Otherwise replace saturated row sums by single bans and use the local lemma with twice the event probabilities. Consequently we may multiply the indicator by
\[
                         \eta^{-1}\sum_{v\in P} Z_v(P)
\]
as an upper bound, where \(Z_v(P)\) denotes the capped load, unrelated to the starting set \(Z\). Expand a single factor, exposing at most five new original letters. At the next prefix recompute \(P\), leaving \(S,F,x,Z\), the alphabets from (1) and the failure indicator fixed. The single-factor bound applied at every node gives a multiplier at most \(h^{-k\zeta/6}\) after \(k\) factors. This method does not raise one fixed load to the \(k\)-th power. The unrevealed product letters are charged only when exposed, leaving the indicator inside the successive upper bounds.

After summing over the data, this costs at most \(h^{-k\zeta/7}\). For the earlier requirements use their original moment order and multipliers. In the outer list iteration these orders can differ. At a node sum the applicable multipliers, with a factor \(h^{c j}\) for a step of order \(j\), taking a fixed \(c>0\) sufficiently small compared to both savings. The weighted sum is at most one. Append the revealed letters of the step to \(S\) and continue until the sum of moment orders first exceeds \(h(\log h)^6/10\). Each order is \(o(h)\), so the list stays within its budget. The resulting probability is at most \(\exp(-\Omega(h(\log h)^7))\). This absorbs the local records and passes to the leading paths by [the heavy-row argument](component_heavy_rows.md). The prescribed-pair and full-block row count estimates, which hold simultaneously over the required lists, are imposed separately as there.

Thus a single successful list gives the claimed repairs. Once the retained instance is solved the sparse recoloring theorem supplies the rest of the block with its original exterior. This proves the theorem. It does not prove that \(V\) is small. It requires a nearly complete family of bans at a site before that site can interfere with this argument.
