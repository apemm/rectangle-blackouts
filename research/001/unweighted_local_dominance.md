# A single unweighted equivalent under a local restriction

For a board of height \(h\) count a column as exceptional if it is a singleton in an even row, numbering rows from one. Write \(a_h^{(\delta)}(m)\) for the number of optimal labeled blackouts with the following property.

> Every interval of at most \(h\) columns contains at most \(\delta h\) exceptional columns.

There is no weight on any column, and every balanced row partition is included. The two rows at a double can be arbitrary.

**Theorem.** There are absolute \(\delta>0,\ b>0\) such that at every sufficiently large fixed \(h\), as \(m\to\infty\),
\[
             a_h^{(\delta)}(m)\sim C_h^{(\delta)}m^{q_h}
                                     (\lambda_h^{(\delta)})^m . \tag{1}
\]
The constant is positive. In the restricted singleton graphs the unique maximum is primitive, in the parity partition, and contains the constant row-one history. Every other partition has log rate below the odd-only log rate by at least \(br/h\), where \(r\ge1\) is the smaller count of odd rows in its two classes. Other components at parity lose at least \(b/h^2\). Moreover
\[
  \log\lambda_h^{(\delta)}-P_h(0)
       =\exp\!\left\{-\left(\frac{41}{3\pi^2}+o(1)\right)
                                                \log^2 h\right\} \tag{2}
\]
as \(h\to\infty\), where \(P_h(0)\) is the log rate with only odd rows in the parity partition.

The point in proving (1) is the comparison with cuts differing from parity on very few rows. The [constant-weight proof](constant_singleton_weight.md) absorbs the choice of some even rows by their small weight. At weight one, we instead use tilted triples with one prescribed point and two random odd points, and count separately the prescribed points that lie on a common line in the chosen directions.

## Setup and the first two estimates

Write \(a=\lceil h/2\rceil\), \(L=2(1+\lfloor(h-1)^2/4\rfloor)\), and \(s_h(n)\) for the count of odd-only words in the parity partition. In a balanced cut \(\pi\), color zero contains \(a-r\) odd rows and color one contains \(r\le a/2\). At most \(r\) even rows have color zero. At the level of singleton words, let \(X\) consist of even letters of color one and \(H\) of even letters of color zero, identifying the letters with their positions. Write \(S=X\cup H,\ u=|X|,\ v=|H|,\ k=u+v\). For the moment prescribe their positions and their actual rows. Count odd letters on the other sites. Denote by \(U\) the number of these partial words extending to a legal word with the prescription.

The first bound, from (3) of the constant-weight proof, is
\[
 U\le a^{-k}s_h(n)\exp\{C k-c r(n-h)/h\}.                      \tag{3}
\]
The second, for \(r<h/40\), uses blocks of \(h\) columns, allowing a shorter last block. Write \(u_i,v_i\) for the block counts, \(d_i=(u_i+v_i)/h,\ \theta_i=\max_j d_j/(1+|i-j|)^2,\ T_i=\log(1/\theta_i)\). If \(k=0\) all terms weighted by these counts are zero. Since \(\theta_i\le\delta\), taking \(\delta\) small enough allows (4) there to give
\[
 U\le a^{-k}s_h(n)\exp\{C k-c\sum_i u_i T_i^2\}.               \tag{4}
\]
These estimates count only odd letters in the experiment, so the fixed even rows cost nothing here. The first detects pairs of odd letters whose other diameter is an owned vertical pair. The second targets odd triples completing at \(X\) in an odd row of color zero. Both use the four- and six-letter geometric tests retained off \(S\).

## A third estimate for the other even letters

Fix a large absolute \(M\), then a much larger absolute integer \(Y\). Use all coprime odd \(p,q\in[M,Y]\), with the two perpendicular lines of slopes \(q/p,-p/q\), also allowing reflection in a horizontal line. Keep distinct line directions only. From left to right retain each point of \(H\) if it is not collinear with any earlier retained point in these directions. Call the retained set \(J\), of size \(w\). For any desired constant \(A>0\) we can choose \(M,Y\), then a number \(\eta>0\), then \(\delta>0\), so for \(r<\eta h\) we have
\[
       U\le O_h(1)\,a^{-k}s_h(n)\exp\{C k-Aw\}.                 \tag{5}
\]
The absolute \(C\) here can be fixed before \(A\). The factor depending only on \(h\) deals with the ends.

Take \(P=(x,b)\in J\) far enough from both ends, at least \(4Yh\) columns. Choose \(\sigma\in\{1,-1\}\) pointing to the longer half of the strip from \(b\). Require odd black points
\[
       B=P+(p g,\sigma qg),\qquad
       D=P+(-q l,\sigma pl)
\]
with positive odd \(g,l\) and \(qg,pl\in[h/16,h/8]\). Put \(E=B+D-P\). All rows fit. The row of \(E\) is even. Keep only pairs for which the following conditions hold.

1. The three new columns are off \(S\) and distinct from one another and \(x\).
2. The even row of \(E\) has color one.
3. Neither \(B\) nor \(D\) lies on a line of the chosen directions through a different member of \(J\).

If \(B,D\) occur and the odd letter at the column of \(E\) has color zero, the triangle has a white completion with an axis rival. Combine these requirements into one forbidden event, with no particular row specified at the replacement column beyond color zero.

For fixed \(p,q\) there are initially \(\gg h^2/(pq)\) pairs. Condition 1 removes \(O_Y(\delta h^2+h)\). Each column condition is linear in \(g,l\) with at least one nonzero coefficient, and the nearby interval of length \(O(Yh)\) has \(O_Y(\delta h)\) sites of \(S\). Condition 2 removes \(O_Y(rh)\), since at most \(r\) even levels have the wrong color. For condition 3 it is enough to consider other retained points within \(O_Y(h)\) columns, since all slopes have magnitude at least \(1/Y\). There are \(O_Y(\delta h)\) such points. Each of their lines intersects a given leg line at most once unless it coincides with that line. Coincidence is excluded by the greedy choice of \(J\). Thus the loss is \(O_Y(\delta h^2)\). Choose \(\eta,\delta\) small after \(Y\). At least a fixed fraction of the initial pairs remain. Each pair of prescribed points determines its retained center by condition 3, and then its directions and multipliers uniquely. Even one of the points determines the retained center and its leg under the fixed rule for \(\sigma\), by the side of \(x\) it occupies.

Use the uniform odd law outside \(S\). Impose the ordinary geometric exclusions off \(S\) and then these new events successively. At a given site the new events have load \(O_Y(\delta)\) before pinning. Indeed there are \(O_Y(\delta h)\) possible centers nearby and \(O_Y(h)\) parameter choices per center when any of the three columns is fixed. Each event needs two specified odd letters. Now force the two endpoints of the next event. Earlier events with either of those prescribed endpoints in common have at most \(O(h/M)\) choices of the other endpoint per pin, since the center and direction are fixed and one primitive vertical component is at least \(M\). An earlier event cannot have both endpoints pinned compatibly. The only other earlier events incident to the pins have a replacement site there and still require two random letters. Their mass is \(O_Y(\delta)\). Thus earlier incident events cost \(O(1/M)+O_Y(\delta)\). Ordinary events touching the pins cost \(h^{-1+o(1)}\) by Bound B of [the insertion proof](odd_singleton_dominance.md), with distances \(O_Y(h)\) in place of \(h\), which only changes the implicit constant in the product bound there.

First condition on the earlier restrictions disjoint from the two sites and then prescribe the endpoints at cost \(a^{-2}\). The conditional local lemma, with charges twice the probabilities, gives probability at least \(1/2\) of satisfying all the remaining earlier restrictions after pinning, for our choices of \(M,\delta,h\). Under all these restrictions the replacement letter has probability at most \(2r/a\) of being of color one, by the same conditional lemma applied to the extra single-site event. Its site is distinct from the two pins. Thus the new event has conditional probability at least \(c'/h^2\), with \(c'>0\) absolute. As always, dividing by the probability of satisfying the incident exclusions before pinning can only increase this lower bound.

The resulting cost in the negative logarithm per interior member of \(J\) is at least
\[
                  c''\sum_{\substack{M\le p,q\le Y\\
                                    p,q\ {\rm odd},\ (p,q)=1}}
                                      \frac{1}{pq}.
\]
This tends to infinity with \(Y\) at fixed \(M\) by odd-divisor inclusion-exclusion. At most \(8Yh+2\) retained points were left out at the ends. Restoring erased letters in the ordinary geometric experiment costs at most \(\exp(Ck)\) in reciprocal probability, as in (5) of [the cost calculation](even_singleton_cost.md). This proves (5).

## Summing the placements at weight one

For \(1\le r<\eta h\) take the geometric mean of (3), (4), (5). After allowing the \(u\) even letters of color one at most \(h^u\) values, the bound for fixed \(H\) with its rows and fixed \(X\) positions is
\[
 O_h(1)\,s_h(n)\exp\{-c_1r(n-h)/h-Aw/3\}
         (C_1/h)^v C_1^u \exp\{-c_1\sum_i u_iT_i^2\}.          \tag{6}
\]
Here \(c_1,C_1\) are absolute, independent of \(A,Y,\eta,\delta\). The three bounds can use separate conditional experiments.

For fixed \(H\) and block counts \(u_i\), the choice of positions of \(X\) costs at most \(\exp(F)\) where \(F=\sum_{u_i>0}u_i\log(eh/u_i)\). By smoothing, as in (6) of the constant-weight proof,
\[
             F\le\sum_i u_i(1+T_i)+C_2(u+v).
\]
Choose \(\delta\) small enough that for \(T\ge\log(1/\delta)\),
\[
           \log C_1+7(1+T+C_2)-c_1T^2\le-1 .
\]
The logarithm of the cost of \(X\), including the last two factors involving \(u_i\) in (6), is at most \(-6F-u+7C_2v\). Summing \(\exp(-6F)\) independently over \(0\le u_i\le h\) costs at most \(\exp(O(nh^{-6}))\) for \(n\ge h\), since each nonempty block has \(u_i\log(eh/u_i)\ge\log(eh)\). Thus the remaining cost of \(H\), including its letters, is
\[
                         (C_3/h)^v\exp(-Aw/3)
\]
with \(C_3\) independent of \(A\).

For given \(J\), every point of \(H\setminus J\) lies on one of the chosen lines through a point of \(J\), in one of at most \(r\) even levels of color zero. A line in one of these directions meets a given row at most once. Thus there are at most \(C_Y r w\) candidate points. Even ignoring all restrictions, the sum over subsets of these candidates costs at most \((1+C_3/h)^{C_Y r w}\le\exp(w)\) when \(\eta\) is small enough after \(Y\). Choosing the retained points from the \(n\) positions and at most \(r\) rows each then costs at most
\[
                  \left(1+(C_3r/h)\exp(1-A/3)\right)^n .
\]
Choose \(A\) initially so that \(C_3\exp(1-A/3)<c_1/2\). This proves the required loss \(br/h\) by (6), as \(h^{-6}=o(1/h)\).

For \(r\ge\eta h\) use (3) alone. There are at most \(\delta n+O(h)\) even positions. The choices of these positions, their letters and the factor in (3) beyond the negative exponent cost at most \(\exp(O(\delta\log(1/\delta))n+o_h(n))\) as \(n\to\infty\) at fixed height, by the binomial bound and \(h/a\le2\). Taking \(\delta\) smaller after \(\eta\) leaves the required loss here too. This argument uses the parameters in the order \(A,M,Y,\eta,\delta,h,n\).

## The parity component, the degree, and the rate

For parity \(r=0\) all exceptional letters lie in \(X\). For \(k\ge n/(4L)\) use (4) and the same \(F\) summation with \(v=0\), keeping \(\exp(-u)\). This gives at most \(s_h(n)\exp(-n/(4L)+O(nh^{-6}))\) words. For \(k\le n/(4L)\) use the [individual exceptions estimate](polynomial_phase_loss.md) on words missing the restricted boundary component. To justify this restriction, each tested block there that is untouched by the exceptional positions consists of \(L\) odd letters. The successful extension on both sides uses only odd letters, so joins it to the constant history in the restricted graph as well. The same missing-component moment bound therefore holds. The choices of the exceptional positions and letters are absorbed as in the last part of [the absolute-weight argument](constant_singleton_weight.md). This gives a loss at least \(b/h^2\) outside the boundary component in the restricted parity graph.

The interval test has memory at most \(h\le L\). Use it also in histories containing doubles, assigning a double zero exceptional sites. The constant loop and all the [odd-only insertion paths](odd_singleton_dominance.md) survive. The leading singleton root is simple and primitive, so the \(q_h+1\) leading projections in the finite-end product give (1), with the same formula (7) of that proof using the restricted matrices. In particular no periodic multiplier occurs.

For (2) the separated blocks with a single \(2\) used for the lower bound in [the cost calculation](even_singleton_cost.md) all obey the interval restriction. Their union also obeys it for sufficiently large heights because the centers are \(3L\) apart. For the upper bound use the same small and large groups as in that calculation. For a large group of size \(j\), every \(\theta_i\le\delta\). Thus the logarithmic cost of its internal positions, of the exceptional letters, and of the erased tests, less the target cost, is at most
\[
             C_4 j+\sum_i j_i(C_4 T_i-c_2 T_i^2)
\]
by (8) there and the following position count. Decreasing \(\delta\) once more makes this at most \(-2j\) without any weight on the letters. The small groups already give the sharp constant at weight one. Summing as there proves (2).

## Why the unrestricted count needs another argument

The local restriction deletes a genuine return in the full parity component. Starting and ending with \(1^L\), use \(h\) letters alternating \(2,1\), ending with a \(1\) if a further letter is needed. This is legal. There is no vertical rival involving row one, and a pair of twos has equal parity. For a tilted triple there are just two rows, so any nonhorizontal legs meet at the unique point on one of the two levels. Both horizontal distances are one by perpendicularity. A pivot on row two gives the fourth point in row zero. A pivot on row one gives a point in row three in the pivot column, of the same parity as its singleton. The remaining four- and six-point tests are excluded by the [Lipschitz chain argument](periodic_protected_components.md#the-periodic-anchors). Hence this excursion is available in the full graph. It violates the local restriction.

The restricted leading component is a proper subgraph of the full parity component through \(1^L\). Strict Perron comparison in the latter gives a strictly larger rate there. All label returns are still available, so (1) counts an exponentially small fraction of the unrestricted optimal boards at fixed height. This identifies a class on which all three parts of the leading-pole argument hold at weight one. For the original count it remains to control components that allow intervals with a positive fraction of even letters.
