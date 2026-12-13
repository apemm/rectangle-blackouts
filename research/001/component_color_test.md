# A local test using only colors and distant projections

12 December 2026

The [obstructed-site theorem](component_obstructed_sites.md) preserves the original actual colors while repairing a row. Here I allow simultaneous changes of color. The new sufficient condition for insertion has Boolean variables. The test at a vertex is a cardinality condition on a union of row bans, so its clauses need not have length two.

Fix the full owner graph, a component of rate at least \(\lambda_Q\), and a sufficiently large height. Use the same \(5L\) block, middle \(I\), original colors \(\Gamma\), exposed list \(S\) of size at most \(h(\log h)^6\), and retained set \(F=F(S)\) as in the obstructed-site proof. Use the constants \(\tau,\nu,\zeta\) of [component insertion](component_insertions.md), and in **this** note put
\[
       d=\tau/10^4,\quad b=d/100,\quad D_0=h^{2-d},\quad J_0=\lceil h^d\rceil .
\]
These are fixed powers. In particular \(10d\ll\zeta\). For an interval \(J\), write \(J^{+r}\) for all columns at distance at most \(r\) from it.

## The test

Use every ordered pair of points \(A,B\) at columns of \(S\cap F\), with \((r,s)=B-A\), \(rs\ne0\). A projection onto \(v\) records the two rows \(y,y+s\) if
\[
    |v-A_x|\ge D_0,\qquad r(v-A_x)+s(y-A_y)=0,\qquad
             y,\ y+s\in[1,h]\cap\mathbb Z .                    \tag{1}
\]
The partner column is \(v+r\), with \(|r|\le J_0\). Let \(D\) be the columns in \(I^{+4h}\) receiving at least \(h^{1-d}\) projections before testing any colors, counting ordered pairs. Two useful bounds are
\[
              |D|\le h^{1+2d+o(1)},\qquad
              |D\cap J|\le h^{3d+o(1)}\quad (|J|\le 10h).       \tag{2}
\]
Indeed there are \(O(|S|J_0)\) ordered pairs to use. Each gives at most \(h\) projected columns in all. Its primitive vertical component in absolute value is at least \(h^{1-d}\), since the horizontal displacement in (1) is at least \(D_0\) and the vertical displacement of the translation is at most \(h\). Thus its projected columns are separated by at least \(h^{1-d}\), giving (2).

Fix a label and a position \(x\in I\). Write \(Z\) for its horizontal blockers in \(F\). Choose the leftmost column in each of \([x-4h,x-3h]\) and \([x+3h,x+4h]\) at distance greater than \(2h^{0.2}\) from \(D\). This is possible by (2). Write \(J_x\) for the interval between the two chosen columns. Form
\[
     C_x=D\cap J_x,\qquad
     T_x=Z\ \cup\ \bigcup_{v\in C_x}[v-J_0,v+J_0].
\]
Intervals of columns are intersected with the integers. In the theorem \(T_x\subset I\), \(x\notin T_x\), and \(|T_x|\le h^{5d}\). Some sites of \(T_x\) may be outside \(F\). The following are all the conditions.

* Choose singleton colors \(c_v\) on \(T_x\). Use \(c_v=\Gamma_v\) elsewhere, except for the double at \(x\).
* Keep the original letters on \(F\setminus T_x\) and prescribe the label at \(x\). Any tilted triple of these points completing in a column \(w\in T_x\) requires \(c_w\) equal to the actual color of its missing row.
* At every \(v\in C_x\) require at least \(h^{1-b}\) ordinary rows \(y\) with \(\pi(y)=c_v\) for which **every** projection (1) at that row satisfies \(\pi(y+s)=c_{v+r}\). An empty family of projections at a row imposes no condition there.

All projections for this last test use the same old list. In particular the rows of independent replacement letters have not been chosen.

**Proposition.** On a positive fraction of the blocks of a typical path, a common list works simultaneously for all labels. For each label outside \(o(h^2)\) choices of \(x\), solvability of the test implies a return with that label, with no blanks. One may use the same list as in the obstructed-site theorem by imposing both requirements together.

In particular, if all the source pairs in (1) have \(4\mid s\), there are at most \(h^{1/2}\) distinct values of \(s\) per target, and the forced colors on each connected interval of \(T_x\) agree, then the test succeeds. Indeed use a constant color on each such interval. For each fixed \(v\), the step \(s\) can vary. Discarding all \(y\) with some \(y+s\) exceptional cannot be justified by counting the exceptional rows alone. The stated restriction on the shifts ensures that the exceptions remove only \(O(h^{1/2}G)=o(h)\) rows and \(c_0(y+s)=c_0(y)\) for all others. Here \(G=(\log h)^2(\log\log h)^2\). This special case allows arbitrary horizontal periods.

## Simultaneous choices

We use the [sparse recoloring theorem](component_recoloring.md) with one harmless extension. A prescribed site can be outside \(F\), provided it is removed from the unretained variables. In its notation replace \(I_{\rm fixed}\) by \(F(S)\cup P\cup\{x\}\). The changed sites are still counted in the list \(D\) of that proof. The set size bound in the early-stage calculation is unchanged up to a constant. Every test involving an added prescribed black point uses an additional pin, and changes at a missing column are already included in the color-change estimates. The candidate locations there were summed over the entire enlarged interval. This proves the same result for a prescribed set \(P\) of at most \(h^{\tau/10}\) sites in \(I\), including the sites outside \(F\). The retained-instance test uses the prescribed colors even at columns with no fixed letter.

Use the candidate restrictions of [the earlier argument](component_obstructed_sites.md#preparing-the-candidate-site) with the following adjustments.

* Omit the first and last \(6h\) sites of \(I\) and every \(x\) within \(2h^{0.3}\) of any site of \(D\). This costs \(o(h^2)\) by (2). Keep all the earlier distance restrictions and the bound \(|Z|\le(\log h)^7\). In particular \(T_x\) has the stated size and distance greater than \(h^{0.3}\) from \(x\).
* Use the thick intervals of [the geometric estimate](interval_core.md) with its original parameter \(\nu\) and use the occupancy conditions on \(S,F\) from the earlier argument with exponent \(d/1000\) in place of \(\epsilon_0\). Require these bounds with fixed larger margins to allow distances up to \(5h\) from \(x\).
* For the **opposite-pair** counts on \(S\) alone, impose the additional thick exclusions of that argument with its occupancy exponent \(d/20\), old-list excess \(d/100\), and cutoff \(D_0\). These are permitted since \(|S|\le h(\log h)^6\). At any \(v\) within \(5h\) of a surviving \(x\), the total two-supplied-point bans from opposite pairs below the cutoff are at most \(h^{1-d/4+o(1)}\), before imposing any colors. This use of a second parameter only concerns the initial list \(S\). The number of additional pins in a later moment need not fit that smaller occupancy bound.

The total cost remains \(o(h^2)\). At a prefix of a repair moment let \(S'\) include up to \(5k\) further points, \(k=\lceil h^{8d}\rceil\). Start \(P\) at \(T_x\) and include sites of \(S'\cap F\) by closure at distance \(h^{0.11}\) as before. There are \(O(h^{8d})\) sites added. Even a chain of all of them travels less than \(h^{0.12}\). Thus \(P\cap D=C_x\) by the choice of the ends. In particular \(|P|<h^{\tau/10}\) and all its sites are far from the double. No fixed supplied point is within \(h^{0.11}\) of a site of \(P\).

At \(v\in P\) start with ordinary rows of color \(c_v\). Delete the bans due to **all** ordered opposite pairs in \(S\cap F\) calculated with the chosen colors. For shorter opposite pairs use only genuine perpendicular translations, with nonzero long leg and three distinct prescribed columns. The target is never one of the source points. For the long pairs this leaves at least \(h^{1-b}\) rows by the Boolean test on \(C_x\), and at least \(h/2-O(G)-h^{1-d}\) elsewhere. The other pairs delete at most \(h^{1-d/4+o(1)}\) rows. For a missing column at \(x\) test both colors. Such a column cannot occur for (1) because \(v\) is too far away. Thus we can use atoms \(2h^{-1+b}\) at all the repaired sites. Only actual fixed source points need be used for shorter projections. Deleting additional bans in the upper bound does not hurt the estimate.

## Conditional loads and the Boolean union

Keep the remaining letters of \(F\setminus P\) fixed. Every test without a prescription in \(P\) passes. Geometric tests use only the surviving fixed letters. The original tests involving the double were imposed apart from the removed blockers. For owner triangles, the only possible change without a prescription in \(P\) is the missing color. In a changed column in \(T_x\) this is exactly the second condition of the Boolean test. This explains why it is valid to use the actual retained letters in that condition even though only \(S\) is exposed in the moment.

The factor argument of [the retained-instance proof](component_obstructed_sites.md#one-factor-for-the-retained-instance) has the following changes.

1. The enlarged set \(F\cup T_x\) is used for unexposed or resampled columns. The \(O(h^{5d})\) new sites fit all density bounds \(O(D' h^{-\zeta/2})\) at scales \(D'\ge h\). For both label points in a first rectangle its third private point may now be in \(T_x\setminus F\). For this reason also discard \(x\) for which another endpoint of that diameter in a column of \(D^{+J_0}\) is possible. For each label this costs at most \(h^{1+3d+o(1)}\) sites by (2) and the divisor bound. The other double estimates use just occupancy and the distance from the double.
2. In the two-supplied-point owner test all old opposite pairs have already been addressed in the alphabets. An opposite pair with an additional point, including a point of the double, costs at most \(O((5k+2)\min(M,J)+(5k+2)^2)\) choices per scale, where \(M=O(h^{\beta+\nu})\) and \(J=O(h^{1-\beta})\) for \(D'=h^{1+\beta}\). This is at most \(h^{0.501+o(1)}\). The near and far two-pin case still uses absence of a near pin at the largest spans. At most one supplied point uses the previous bound with \(O(h^{8d})\) local pins and \(O(h^{8d}D'/h)\) in range. That estimate never assumed anything about the colors.
3. All remaining estimates, including the geometric tests with the enlarged pin count, work because \(8d<\nu\). The loss for increasing the atom bound is at most \(O(h^{6b})\). Summing over \(O(h^{8d})\) possible targets gives a cost less than \(h^{-\zeta/6}\) for large \(h\).

Fix the candidate \(Z\) and a witnessing Boolean assignment, leaving the indicator of the hypotheses and of failure of every allowed repair inside the moment. Neither depends on the successively enlarged revealed list. Recompute \(P\) at every factor. This is legitimate even if the assignment was chosen using the unknown original word, since we sum over all possibilities. The extra expense is at most \(2^{h^{5d}}\) per \(Z,x\) and label. The \(k\) factors with \(k=\lceil h^{8d}\rceil\) more than absorb this. The same weighted iteration of the different moment orders therefore proves the proposition.

This argument permits changes of color only on a small set. It does not assert that the simultaneous color test always has a solution. A forced color from a retained triple can still conflict with the choices needed to leave many rows after projection.
