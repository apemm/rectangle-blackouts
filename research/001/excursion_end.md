# An excursion from the low strip to the boundary

12 December 2026

I consider the end of the [vacancy bridge](vacancy_bridge.md) for a cut with \(r=O((\log h)^C)\) exceptional rows relative to \(c_0(y)=\binom y2+wy+z\bmod2\). Keep the owner tests of the actual cut, and write \(t\) for the quadratic time phase.

**Proposition.** The descent in height can be followed by a deterministic word ending in \(1^L\), with no blank at the terminal join. At this join the loads of vertical rivals, triangles with owner rivals, hidden rectangles and six-point comparisons are \(o(1)\) per random site. This statement leaves the mixed four-point comparison at the join to be treated separately. It does not change the initial crossing argument.

Here \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). I use the [same positive tests](segment_width.md#relative-obstructions) as in the vacancy bridge. In particular for a tilted right triangle of black points with fourth corner \(W\) inside the board, the owner test forbids an occupied replacement column of actual color opposite the row of \(W\). A vertical rival requires two differently colored rows on the alternative vertical diameter.

## The end of the word

Continue the schedule of length-\(L\) height blocks down to
\[
                   h^{1/100}\le H\le 2h^{1/100}.
\]
Use one more independent block of length \(L\) at height \(H\), immediately before column zero. Earlier blocks have the same ordinary alphabets as in the vacancy bridge. Its proof uses comparability of successive heights and loads \(O((1+r)H_j^{-1+o(1)})\) at the local scale \(H_j\), which still suffice throughout. All tests touching the deterministic part are contained in it and this last extra block, by the span bound.

Choose an integer \(A\asymp h^{4/5}\) so that
\[
       t(x)=c_0(A-x),\qquad
       [A-20H^2,A+20H^2]\ \text{has no exceptional row}.
\]
The first condition fixes a residue modulo four, and the second discards only \(O(rH^2)\) integers. At \(v<0\) in the extra block use the ordinary \(Y\le H\) with \(c_0(Y)=t(v)\) and \(v+Y\) of parity opposite to \(A\). This is one residue class modulo four with at most \(r\) exceptions. The atom bound is \(O(1/H)\).

Start the deterministic part with
\[
                   a(x)=A-x,\qquad 0\le x<A.
\]
Follow this by full branches \(1,\ldots,h\) and \(h,\ldots,1\) in alternation. At a turn the extremum occurs twice, once per branch. If necessary insert two extra copies of the extremum between the branches so the next branch again agrees with \(t\) under \(c_0\). In fact the reversed reference sequence beginning at the extremum is the continuation of the clock if the two neighboring heights at the turn have different colors. If they have the same color it is the complement of the continuation, corrected by the two-column delay. This follows directly from the two-letter runs of the clock. Only the extra copies can disagree with the reference clock. Let \(j_1,j_h\in\{0,2\}\) be these delays. The full branches have column formulas \(x=C_n+\sigma B\) for row \(1\le B\le h\), with
\[
 \begin{array}{ll}
 \sigma=+1,& C_n=A+j_1-1+nP,\\
 \sigma=-1,& C_n=A+j_1+2h+j_h-1+nP,
 \end{array}\qquad P=2h+j_1+j_h,\quad n\ge0.
\]
Each extra position also occurs at a fixed offset modulo \(P\). Follow complete branches for at least \(L+1\) columns before finishing in row one and appending \(L\) ones. No random point can interact with this final constant join.

The deterministic part passes all tests. The unit steps cannot reverse sign without an intervening flat step, so there is no tilted triple. Indeed its leg slopes would have to be \(1,-1\) and the turn would have to be the middle column. The [chain argument](periodic_protected_components.md#the-periodic-anchors) excludes mixed comparisons. A chord on one branch has irrational length. For endpoints on different branches there is an intervening extremum. Across row one the horizontal distance is at least \(B+B'-1\) for endpoint heights \(B,B'\), larger than \(2\sqrt{(B-1)(B'-1)}\), the maximum for a vertical alternative in the strip. Reflect the strip at an upper turn. A black point in an extreme row cannot have a vertical rival with any other point in a different column. This includes all extra positions and the terminal ones.

In the rest of the proof the bounds \(h^{o(1)}\) are also \(H^{o(1)}\). They cover divisor bounds for nonzero integers of polynomial size in \(h\).

## Vertical rivals and tilted triples

A vertical alternative involving a random point \((v,Y)\) and a deterministic point \((x,B)\) requires \(x-v\le 2\sqrt{Hh}\), so the latter point is on the initial descent. Both black points match the reference clock. By the quadratic rectangle identity, some endpoint height \(e\) of the alternative must be exceptional. Set \(D=A-v\), \(d=x-v\). Then
\[
                 d^2=4(D-e-d)(Y-e).
\]
If \(D=e\) the other endpoint is \(5Y-4D<1\). Otherwise the nonzero factor \(D-e-d\) divides \((D-e)^2\). There are \(r h^{o(1)}\) possibilities for \(d,Y\) at \(v\), giving load \(H^{-1+o(1)}\).

**No tilted triple with two deterministic points and one random point is possible if its completion is on the board.** Write the random point as \((-u,Y)\), \(u\ge1\), and the deterministic points in columns \(p<q\) with heights \(B_p,B_q\). The latter have chord slope of absolute value at most one.

If the turn is random, the deterministic heights straddle \(Y\), and the lower is at a column at least \(A-H\). The higher has to be on the initial descent, since \((A-H)^2>hH\). It is therefore the first point, and \(p+u\le 2H\) since the vertical product is at most \(AH\). Also \(q\le AH\), so the lower point is within \(H+O(1)\) columns of the first valley. Put
\[
 a=p+u,\quad b=q+u,\quad T=A+u-Y,\quad s=Y-B_q>0 .
\]
Perpendicularity gives \(ab=(T-a)s\). Since \(b=T+O(H)\) and \(a,s=O(H)\), we get \(|a-s|T=O(H^2)\) and \(a=s\). But this gives \(b=T-a\), whereas \(q\ge A-B_q\) gives \(b\ge T+s\).

If the turn is deterministic at \(p\) or \(q\), its horizontal distance from the random point is at most the vertical distance. Every column \(x\ge A\) has \(a(x)\le x-A+1\), so the turn lies on the initial descent. Two points of that descent would require \(v+Y\equiv A\bmod2\) by perpendicularity. Hence the turn is at \(p<A\) and \(q\ge A\). We must have \(B_p>Y\) by the distance condition. Perpendicularity and the lower boundary on the completion now give \(0<s=B_p-B_q\le Y-1\). Across the valley \(q-p\ge B_p+B_q-1\ge B_p\), so \(a=p+u\le s\). Again \(q\le p+AH\), and \(B_q=A-O(H)\) puts it on the first ascent. Thus
\[
              a(2B_p-s+j_1-1)=(B_p-Y)s .
\]
Since \(B_p\gg H^2\) we obtain \(2a=s\). Substitution gives \(s=2Y+j_1-1\), impossible.

If two points are random and the third deterministic, the turn must be random. A deterministic turn would need a height between the two random heights and would have horizontal distances at least \(A-H\).

These facts exclude a hidden rectangle across the join. Indeed one with at least two deterministic points would contain an excluded triple. Three random points can only complete in rows at most \(2H\) and within span \(O(H^2)\), by the parallelogram identity and the shape bound at height \(2H\). The initial descent is too high there.

## A count for two random points

Fix the column \(v<0\) of one required random letter. Write the two points as \((v,Y),(v+a,Y+b)\), with \(ab\ne0\) and \(|b|<H\). For the third point \((x,B)\) use \(\epsilon=0\) for the turn at the first random point and \(\epsilon=1\) for the other. Then
\[
 a(x-v)+b(B-Y)=\epsilon(a^2+b^2),\qquad
 W=(x+(1-2\epsilon)a,\ B+(1-2\epsilon)b).                     \tag{1}
\]
The height \(B\) exceeds \(2H\), since at lower heights the large horizontal distance makes perpendicularity impossible. At \(x\ge A/2\), \(|a|\le 3H\), by \(|a|(x-\text{turn column})\le H B\) and \(B\le x+A\). On a full branch with index \(n\ge1\) this improves to \(|a|\ll H/n\).

The following elementary congruence count is useful. For each \(1\le Y\le H\) let \(E=e-Y\ne0\), where \(e\) is fixed and of polynomial size. Let \(C_n=C+nP\), now absorbing fixed translations such as \(-v\) into \(C\). Consider solutions with \(0<|a|,|b|\le 3H\) of
\[
        a C_n+bE=F(a,b).
\]
In the first two cases below suppose \(C_n\ne0\), with \(C_n+\tau E\ne0\) in the first case and \(C_n-\tau E\ne0\) in the second.
\[
        F=a(a-\tau b),\qquad b(b+\tau a),\qquad a^2+b^2,
                     \qquad \tau=\pm1.                           \tag{2}
\]
In each case the number of solutions, summed over \(Y\), is \(H^{1+o(1)}\) at most. Here all parameters are in polynomial boxes, as they are for every application below.

For fixed \(Y\), the determinant on any three rows \((a,b,F)\) vanishes modulo \(P\), and is \(O(H^4)=o(P)\). If the pairs \((a,b)\) span two dimensions then \(F=\alpha a+\beta b\) exactly on all solutions, with rational coefficients of polynomial height. If they span only a line, one may still choose such coefficients provided the scale along that line is unique. For clarity, in this last case let \((a,b)=k(a_0,b_0)\) with coprime \(a_0,b_0\). If \(F(a_0,b_0)\ne0\), two different nonzero scales \(k,l\) would make \(P\) divide \(kl(k-l)F(a_0,b_0)\), of absolute value \(O(H^5)<P\). If \(F(a_0,b_0)=0\), the displayed exclusions on \(C_n\) make a solution impossible.

For the circle case completion of squares and the sum of two squares bound give \(h^{o(1)}\) possibilities. For the other cases factor after shifting the two independent linear factors by rational constants. A nonzero product gives \(h^{o(1)}\) possibilities by the divisor bound after clearing denominators. For a zero product we have two lines, each fixing one of the original factors. Their constants may depend on \(Y\). Each pair determines \(n\) uniquely.

* For \(F=b(b+\tau a)\), fixing \(b\) gives \(a\mid b(b-E)\). The zero case \(b=E\) would imply \(C_n=\tau E\). Fixing \(b+\tau a=k\) gives \(a\mid k(k-E)\). If \(k=E\), then \(C_n=0\), and if \(k=0\), then \(C_n=\tau E\).
* For \(F=a(a-\tau b)\), fixing \(a-\tau b=k\) gives \(a\mid k E\), with \(k=0\) excluded by \(C_n+\tau E\ne0\). Fixing \(a\) gives \(b(E+\tau a)=a(a-C_n)\). The coefficient of \(b\) cannot vanish, by the same exclusion. If there are two possible \(b\)'s the rational number \((E+\tau a)/P\) has reduced denominator at most \(6H\). As \(Y,a\) vary, all these rationals lie within \(O(H/P)\) of \(e/P\), so there is at most one by separation of fractions. Write \(J\ne0\) for the common value of \(E+\tau a\). Now \(a\) determines \(Y\), and \(a\mid bJ\) gives at most \(O(H\gcd(|a|,|J|)/|a|)\) nonzero choices of \(b\). Summation costs \(H^{1+o(1)}\), since \(\sum_{k\le 3H}\gcd(k,|J|)/k\ll \tau_0(|J|)\log(3H)\), where \(\tau_0\) is the positive divisor count.

This proves the count.

## The owner load

If three random points have a deterministic replacement, its column is in the first \(O(H^2)\) positions of the descent by the span bound at height \(2H\). It has ordinary row and agrees with the clock. The only possible owner conflict requires an exceptional height of \(W\). The standard triangle count of the vacancy bridge gives \(H^{-1+o(1)}\) load including that case. We have already disposed of triples with fewer than two random points.

Consider (1). The actual color of the replacement is the clock color unless its column uses an exceptional row or an extra copy. By the rectangle identity an owner conflict thus requires the row of \(W\) to be exceptional, or the replacement column to be among those exceptions to the clock, or the deterministic black point itself to be an extra copy. All these conditions can be counted without prescribing any random replacement.

First let the deterministic black point lie on a full branch with base constant \(C_n^*\) from the column formulas above, and let \(W\) have prescribed exceptional row \(e\). Set \(E=e-Y\ne0\), \(C_n=C_n^*+\sigma e-v\). Substitution in (1) gives
\[
 a C_n+bE=
 \begin{cases}
 b(b+\sigma a)&\epsilon=0,\\
 a(a-\sigma b)&\epsilon=1.
 \end{cases}
\]
Here \(C_n>0\) and \(C_n-\sigma E=C_n^*+\sigma Y-v>0\). Also \(C_n+\sigma E=C_n^*+\sigma(2e-Y)-v>0\), using \(A\gg H\) and the starting column of the first full descent. Thus (2) applies.

For the initial descent substitute \(C^*=A,\ \sigma=-1\), without a period index. The same exclusions hold, with two qualifications. Vanishing of \(C=A-e-v\) would put \(x\) within \(H\) of \(v\) and \(e\) within \(H\) of \(A\), where there are no exceptional rows. Also \(C+\sigma E=0\) would imply \(v+Y\equiv A\bmod2\). Here \(|a|\) may exceed \(3H\), but the two exact equations factor directly. In the first equation \((b+\sigma a)b=a C+bE\) implies \((C-\sigma b)\mid b(b-E)\), hence this nonzero denominator divides \(C(C-\sigma E)\). A zero denominator would itself contradict the exclusions. In the second equation \(b(E+\sigma a)=a(a-C)\) gives a divisor of \(E(E+\sigma C)\) in the same way. This costs \(h^{o(1)}\) per \(Y,e\).

Next fix a replacement column \(X\) belonging to a marked type, meaning an occurrence of a given exceptional row or an extra copy. In the deterministic word its possible locations comprise the initial occurrence, if any, and \(O(1)\) arithmetic progressions of step \(P\). For each cut at \(v\) the initial branch requires some care if \(|a|\) is large.

* If \(x<A/2\) and \(X\ge A\), then \(X>x\). The turn lies at least \(|a|\) to the left of \(x\), since both random columns are negative and the other random column is to the right of the turn. This would give \(|a|^2\le HA\), contrary to \(X-x\ge A/2\).
* If \(X<A\) and \(x\ge A\), then \(|a|\le 3H\) and the black point is within \(3H\) of the first valley. Its low height and large horizontal distance make perpendicularity impossible. A similar argument excludes \(x<A\le X\) for \(x\ge A/2\).

Thus for \(x<A\) and \(X\) marked we have \(X<A\), so \(e=A-X\) is exceptional and \(E=e-Y\ne0\). Set \(C=X-v\). Substituting \(x=X-(1-2\epsilon)a\) gives
\[
 a C+bE=
 \begin{cases}
 a(a+\sigma b)&\epsilon=0,\\
 b(b-\sigma a)&\epsilon=1,
 \end{cases}                                                 \tag{3}
\]
where \(\sigma=-1\). The required exclusions are \(C\ne0,\ C-\sigma E\ne0,\ C+\sigma E\ne0\) with the respective signs in (2). In fact \(C-\sigma E=A-Y-v>0\), and \(C+\sigma E\ne0\) by parity. Use the same fixed-coefficient factorizations.

For \(x\ge A\) on a full branch we have \(|a|\le3H\). A marked \(X\) near any valley, within \(5H\) of row one in the word, is again impossible by the height and distance bounds. Otherwise for each marked type and each branch within distance \(3H\) use the affine continuation of its row formula to \(X\). Its value there is a fixed integer \(e\), independent of the period index. If \(X\) is on the same branch this is the exceptional row itself. Crossing to another branch or an extra copy is possible only near a peak, in which case \(e=h+O(H)\). There are only \(O(1)\) choices per type. In all cases \(E=e-Y\ne0\), and \(C_n=X-v\) satisfies \(C_n>|E|\), since full branches occur with \(x\ge B+A-O(1)\). Equation (3) and (2) finish this case.

Finally let the black point itself be an extra copy. Only a copy in row \(h\) is possible. For fixed copy type write \(C_n=x-v,\ E=h-Y\). For \(\epsilon=1\) use the circle equation in (2). For \(\epsilon=0\) the ratio \(-a/b=E/C_n\) ranges over an interval of length \(O(H/h)\) for each \(n\), hence takes at most one rational value of denominator at most \(H\). This fixes \(Y\). There are \(O(H/(1+n))\) choices of \(a\), each determining \(b\), and \(n=O(H)\).

The total per \(v\) is \(H^{1+o(1)}\) tests, including the factors \(r\). The two prescribed random letters cost \(O(H^{-2})\). This proves the stated owner bound.

## Six-point supports

Each of the two tilted rectangles has three black private points and one common corner \(W\). The triple exclusions imply at least two random points per rectangle in a crossing support. If one triple is all random then the height of \(W\) is at most \(2H\), so any deterministic point in the other triple has height at most \(4H\). Such a low point would be at distance at least \(A-4H\) from the random positions, impossible in (1). Thus we need only the case of one deterministic point per triple.

First count triples of type (1) at a fixed \(v\), without any owner restrictions. There are at most \(H^{5/2+o(1)}\). For the initial descent and all regular branches with \(n\le\sqrt H\), fix \(Y,b\) and the branch. Equation (1) becomes
\[
       (\sigma a+b) B=bY+\epsilon(a^2+b^2)-a(C_n^*-v).
\]
Here \(C_n^*\) denotes the branch base, with \(A\) for the initial descent. Evaluating the right side at \(a=-\sigma b\) gives
\(b(Y+2\epsilon b+\sigma(C_n^*-v))\ne0\).
Hence \(\sigma a+b\) is nonzero and divides this integer, leaving \(h^{o(1)}\) choices.

On branches with \(n>\sqrt H\), \(0<|a|\ll\sqrt H\). For fixed \(Y,a,b\) the number of possible \(n\) is at most
\[
         1+O\left(\frac{H\,\gcd(|a|P,|\sigma a+b|)}
                       {|a|\,|\sigma a+b|}\right).
\]
Indeed \(n\ll H/|a|\) and the preceding equation imposes a linear congruence. The gcd divided by \(|\sigma a+b|\) sums to \(h^{o(1)}\) over \(b\) at fixed \(a\), by the harmonic divisor estimate. Summing the first term costs \(O(H^{5/2})\) and the second \(H^{2+o(1)}\). For extra copies the stronger count in the owner argument already applies.

Now fix \(W=(w_0,e)\). Write the second triple's turn as \((p_0,Y)\), its other random point as \((p_0+d,Y+s)\), and the deterministic point as \((x,B)\). Thus
\[
 d=w_0-x,\qquad s=e-B,\qquad
              d(x-p_0)=-s(B-Y).
\]
The initial descent is one possible branch. For all other branches \(|d|\le 3H\) by the distance bound, so only \(O(1)\) branches or extra positions need consideration. An extra position fixes \(d,s\) and gives at most \(H\) choices of \(Y,p_0\). On a regular branch put \(c=w_0-C_n^*-\sigma e\), giving \(d=c+\sigma s\). If \(c=0\), positivity of \(x-p_0\) and \(B-Y\) forces \(\sigma=-1\) and \(p_0=C_n^*-2B+Y\). On the initial descent this contradicts the random parity. On later descents it contradicts \(p_0<0\).

For \(c\ne0\) sum over \(0<|s|<H\), skipping \(d=0\). The condition \(d\mid s(B-Y)\) leaves at most
\[
                  1+\frac{H\gcd(|c|,|d|)}{|d|}
\]
choices of \(Y\), each determining \(p_0\). The harmonic divisor estimate up to the polynomial bound on \(|d|\) gives \(H^{1+o(1)}\) possibilities in total. The four random columns in a support must be distinct. The load at \(v\) is therefore
\[
                         H^{5/2+1-4+o(1)}=H^{-1/2+o(1)} .
\]

All calculations use the original coordinate colors and the independent variables, with no conditioning on geometric exclusions. The displayed bounds can therefore be combined with a separate mixed estimate using the local lemma of the vacancy bridge.
