# Repeated incompatible demands in every residue, with a solution by changing rows

12 December 2026

The [signed graph](component_signed_graph.md) requires every frequent sign at an edge to be respected by its endpoint colors. One can weaken this test by choosing, for each column, just one residue modulo four of the proposed rows and counting only the frequent demands on that residue. Here is a legal example where **even this weaker test fails at every occurrence of a prescribed row**. The [local color test](component_color_test.md) still succeeds. In this example it helps to choose an interval of rows as well as a residue.

Throughout, a frequent demand can mean a fixed positive multiple of \(h\) distinct ordinary rows with ordinary partners. Thus the example also works at the smaller threshold \(h^{1-2d}\) of the signed graph. This concerns the sufficiency tests themselves. There is no assertion of a high-rate component.

## A varying height in one column residue

Use the [two-sided example](owner_two_sided_example.md) with its prime \(p\equiv1\bmod4\), height \(h=101p+1\), rows \(a=50p+1,\ b=a+11p\) and balanced cut \(\pi\), which agrees with \(Q(y)=\binom y2\bmod2\) outside \(O(1)\) exceptional rows. In particular \(\pi(a+jp)=j\bmod2\) at every row of this form in the strip. The specified columns at step \(t\in\mathbb Z\) are \(tp+j\), with the following fixed rows \(Y_j=a+pz_j\).
\[
\begin{array}{c|rrrrrrrr}
 j   &0&2&6&8&20&22&26&28\\ \hline
 z_j &0&2&-6&-4&11&13&5&7
\end{array}
\]
Add one further specified point
\[
                    (tp+1,\ a+\epsilon_t p)
\]
where \(\epsilon_t=+1\) if the least nonnegative residue of \(t\) modulo \(p\) is below \(\lfloor p/2\rfloor\), and \(-1\) otherwise. Use row one or \(h\) at every other column according to the actual color \(Q(x)\), as in that example. Take just the specified points for the list \(S\) and their columns for \(F\) in the enlarged block. The two height choices at residue one are distinct from the eight fixed heights. Every specified height is constant on a column residue **modulo \(p^2\)**.

The earlier horizontal blockers and two-sided bans continue to work, since all the specified points used in their proof are unchanged. The total number specified on a block is still \(O(h)\).

## Legality

Every row used is one modulo \(p\). At a tilted right angle the product of the horizontal changes is divisible by \(p^2\). Thus one other vertex has the column residue of the turn modulo \(p\). A fixed specified residue would give a horizontal leg. At an unspecified residue, the two points would be at opposite extremes, so the fourth point is outside the strip. Suppose the turn is at the varying residue. If the other leg goes to a different residue then the first horizontal change is divisible by \(p^2\), forcing equal heights. If all three columns have the varying residue, both vertical changes are equal to the same signed \(2p\). The horizontal changes \(kp,lp\) must satisfy \(kl=-4\). This would require both a preceding and a following opposite sign within four steps of the turn. Each constant run of signs has length at least ten for large \(p\), which excludes this. In particular there are no tilted triples with their fourth point in the strip.

For vertical rivals the previous proof applies to chords with an extreme endpoint, chords joining distinct specified residues and horizontal chords in any one specified residue. The only new case has horizontal difference \(kp\ne0\) and vertical difference \(\pm2p\). An integral length must be divisible by \(p\), giving a difference of two squares equal to four with the smaller square positive. This is impossible.

For a mixed comparison write \(U=B-A,\ V=D-C,\ J=C+D-A-B\). We need
\[
  |U|=|V|,\quad U\cdot J=0,\quad J\ne0,\quad V\ne\pm U
\]
and both components of \(J\) even. The four private columns are distinct. The vertical changes of \(U,V\) have the same parity, and \(U_y,V_y,J_y\) are multiples of \(p\).

If \(p\mid U_x\), then \(p\mid V_x\). The possible absolute vertical changes divided by \(p\) are \(0,2,101\). Different values of matching parity require a difference of positive squares equal to four after dividing the length equation by \(p^2\). For equal values, the zero case gives parallel chords. At two both chords have endpoints at the varying residue and midpoint height \(a\). At 101 both run between the extreme rows. The last two cases give \(J_y=0\), hence \(J_x=0\), which is excluded.

Otherwise orient \(V\) so \(U_x\equiv V_x\bmod p\). In fact \(U_x\equiv V_x\bmod p^2\), since
\[
        (U_x-V_x)(U_x+V_x)=V_y^2-U_y^2,\qquad p\nmid U_x+V_x.
\]
Also \(p^2\mid J_x\) by perpendicularity. It follows that \(C_x\equiv A_x\) and \(D_x\equiv B_x\) modulo \(p^2\). Thus each matched pair has either the same height or the two extremes, including at the varying residue where only equal heights are possible. As \(J_y=(C_y-A_y)+(D_y-B_y)\) is even and \(h-1\) is odd, either both matched pairs have equal heights within each pair or both pairs use opposite extremes. In the first case \(V_y=U_y\), hence \(V_x=U_x\) by the orientation. In the second case \(V_y=-U_y\), and again \(V_x=U_x\). If \(U_y\ne0\) in this second case then both chords run between the extremes, so \(J_y=0\) and \(J_x=0\). If \(U_y=0\) the chords are parallel. This excludes every mixed comparison. In particular the equal midpoint height of \(a-p,a+p\) and \(a,a\) causes no extra case, because the differing heights in the varying residue cannot occur in one matched pair.

These are the same singleton tests as for the original example, proving legality.

## Opposite signs on every residue

Let \(v=tp\) in the middle interval \(I\), or within \(2p\) of it. Take \(k\in[p,2p)\) integral and \(y=a-k\). For each \(e\in\{-1,+1\}\), whenever \(\epsilon_{t-ek}=e\), use the specified pair at columns
\[
                     (t-ek)p,\quad (t-ek)p+1 .
\]
The side has vector \((1,ep)\), and its translate by \((ekp,-k)\) is perpendicular. Its projected rows at \(v,v+1\) are \(y,y+ep\), both in the strip. The distance is at least \(p^2\ge h^{2-d}\) for sufficiently large \(p\), and these source columns are in the enlarged block.

For each sign \(e\) and each chosen residue of \(y\) modulo four there are \(\gg p\) such \(k\). Indeed the sign restriction is a cyclic interval of length at least \(\lfloor p/2\rfloor\) among the \(p\) consecutive indices. Discarding exceptional target or partner heights costs only \(O(1)\) choices. Now \(Q(y+p)\) and \(Q(y-p)\) are opposite because \(2p\equiv2\bmod4\). Thus at every residue chosen for \(v\), both possible colors of \(v+1\) are demanded on \(\gg h\) distinct rows each. These two lists need not overlap. This last distinction is essential.

## An assignment retaining many rows at once

Use the exact color test for the label \(\{a,b\}\) away from the preliminary excluded sites. No original triple forces a color. Also avoid the nine specified residues for the proposed label column \(x\), at cost \(O(h)\) sites in \(I\). An added point with two specified points could give a tilted triple only if the two specified points have the same column residue. They would have to form a nonhorizontal leg from the turn, and the other column is in another residue. Thus their gap would be a multiple of \(p^2\), forcing equal heights. For two added points together with a specified point discard the vertical-diameter exceptions as in the earlier example, of size \(O(h^{1+o(1)})\). Hence the forced colors of the test cause no further restriction here.

Every source has \(|r|\le J_0<p-28\) and \(p\mid s\). Its two points lie in the same step \(i\) of the construction, at distinct specified residues \(j,l\). The equation \(r(v-A_x)+s(y-A_y)=0\) implies \(v\equiv j\bmod p\). The target and partner columns are \(tp+j,tp+l\) in a common step \(t\). Thus the color choices can be made separately for each step. It suffices to give them for all nine positions of that step. Every required partner of a column in \(C_x\) belongs to \(T_x\), and one uses the assignment only on \(T_x\).

Choose a sign \(E\) for step \(t\) as follows. If \(t\) is within \(p/100\) of any index having sign \(-1\), take \(E=-1\). Otherwise take \(E=+1\). Use colors \(Q(Y_j)\) on fixed residues and \(Q(a+Ep)\) at the varying residue. A source step \(i\) with \(\epsilon_i=E\) has exactly these defining heights. To make all projections from such steps compatible it suffices to choose target rows congruent modulo four to the defining height, removing only exceptions for the target and partner. This also handles all projections between two fixed residues, irrespective of the source sign.

It remains to avoid projections involving the varying residue at a source step \(i\) with \(\epsilon_i=-E\). Write \(Y_j^-=Y_j\) on the fixed residues, \(Y_1^-=a-Ep\), and at each target \(tp+j\) propose
\[
                         y=Y_j^- - u,\qquad |u|\le p/10 .
\]
Require \(u\equiv0\bmod4\) on a fixed residue and \(u\equiv2\bmod4\) on the varying residue. Thus \(y\) has the desired congruence in both cases. In either orientation, for a projection between the varying residue and a fixed one \(l\) at such a source step, perpendicularity requires
\[
                         t-i=\frac{z_l+E}{l-1}\,u.              \tag{3}
\]
Here \(l\) is the fixed residue, which may itself be the target. This identity uses the actual would-be source height \(Y_j^-\) at the target residue, not the height defining its color.

Take \(u\equiv1\bmod R\) also, where \(R\) is the least common multiple of the odd positive integers through 27. A nonintegral ratio in (3) then gives no integer \(i\), since every denominator divides \(R\). The integral possibilities from the table are
\[
\begin{array}{c|c|c}
 E& l & (z_l+E)/(l-1)\\ \hline
 -1 & 0,2 & 1,1\\
 +1 & 0,2,6 & -1,3,-1 .
\end{array}
\]

* If \(E=-1\), restrict \(u\) to an interval of length at least \(p/20\) inside \([-p/10,p/10]\) with \(\epsilon_{t-u}=-1\). Such an interval exists by the distance condition and the lengths of the sign runs. Every integral possibility in (3) then contradicts \(\epsilon_i=-E\).
* If \(E=+1\), restrict \(|u|\le p/1000\). Every possible \(i\) in (3) is within \(3p/1000\) of \(t\) and has sign \(+1\). Again this contradicts the required source sign.

The simultaneous congruences on \(u\) select one class modulo \(4R\) in each case. There remain \(\gg p\) choices, all giving rows in the strip. There are only a bounded number of possible shifts \(s\), so removing all \(y\) that are exceptional or have some exceptional \(y+s\) costs \(O(1)\) more choices. Each target therefore retains \(\gg h\) compatible ordinary rows, exceeding \(h^{1-b'}\) for every fixed \(b'>0\) at sufficiently large heights.

Consequently the exact color test escapes this obstruction by a simultaneous choice for every site. The incompatible signs persist even after fixing each residue modulo four. They do not force an insufficient number of rows at any of those sites.
