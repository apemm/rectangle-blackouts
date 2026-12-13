# Terminal extension with no blanks for an arbitrary exceptional set

12 December 2026

Write \(c_0(y)=\binom y2+wy+z\bmod2\), and suppose that the actual cut \(c\) differs from \(c_0\) on \(r=O((\log h)^C)\) rows, with fixed \(C\). Keep all owners of \(c\), and let \(t\) be any quadratic time phase.

**Theorem.** In the [vacancy bridge](vacancy_bridge.md), keep the past and the independent experiment on the first \(L\) new columns, including its designated deletions. Assume the small initial crossing loads there. For sufficiently large \(h\) one can choose the first block jointly with a continuation to \(1^L\) with **no further deletions**. The same holds for an entrance by reflection.

This removes the terminal blanks for all exceptional sets in the [earlier ending proposition](vacancy_endings.md). The initial crossing estimates still have their own hypotheses and costs. The theorem does not assert that an arbitrary already chosen word in the first block can be continued.

I use the counts of [the excursion proof](excursion_end.md) and [the three-copy argument](excursion_three.md), changing the first branch to an **ascent**. This choice makes the common height in the difficult mixed comparison bound the deterministic separation. I give the changes for all tests below. The [mixed ascent lemma](excursion_mixed_ascent.md) is used in two of the cases.

## Parameters and choices

As in the excursion proof, continue the independent length-\(L\) blocks with heights \(\lceil h/2^j\rceil\) down to a height \(H\) between \(h^{1/100}\) and \(2h^{1/100}\). Append one extra length-\(L\) random block at that height. Keep the clock, and put column zero immediately after this block. Choose
\[
      h^{1/4}\le A\le 2h^{1/4},\qquad t(x)=c_0(A+x),
\]
with all rows within \(20H^2\) of \(A\) ordinary. The clock fixes one residue modulo four, and the exceptional rows remove \(O(rH^2)\) choices.

On the extra random block use ordinary rows \(2\le Y\le H\) with \(c_0(Y)=t(v)\) at column \(v<0\), requiring \(v+Y\) of parity opposite to \(A\). Thus
\[
                    v+Y\equiv1-2w-A\pmod4.
\]
Choose its two lifts modulo eight according to the parity of \(v\), using \(1-2w-A\bmod8\) for even \(v\) and \(5-2w-A\bmod8\) for odd \(v\). Apply one additional restriction in the peak count below, which leaves \(\gg H\) choices. Choose independently and uniformly on the final sets. This suffices for the [height-block estimates](vacancy_bridge.md#decreasing-the-height), since the largest atom is \(O(1/H)\) in this last block. No earlier block can reach a deterministic letter.

Begin with \(a(x)=A+x\) at \(0\le x\le h-A\), and follow by full descents to one and ascents to \(h\), with each turning height repeated **three** times. The first and third copies are regular points of their branches. The middle copy is extra. Put \(P=2(h+1)\). At row \(B\), regular columns satisfy
\[
 x=C+\sigma B,\qquad
 \begin{cases}
 C=-A,\quad \sigma=+1 &\text{on the initial ascent},\\
 C=(n+1)P-A,\quad \sigma=\pm1,\quad n\ge0
                                      &\text{on the full branches}.
 \end{cases}                                                       \tag{1}
\]
In the second line a descent precedes the corresponding ascent. All regular points have \(x+B\equiv A\bmod 2\). The extra peaks are at \(X_i=h+1-A+iP\), and the extra valleys at \((i+1)P-A\). Keep the deterministic sequence for more than \(L\) columns, finish a descent to one, then append \(L\) ones. The deterministic legality proof of [the excursion](excursion_end.md#the-end-of-the-word) applies unchanged. It uses the chain in coordinates \(S=x+y,T=x-y\), the flat steps at the extrema, and the horizontal distance across any extremum. In particular every vertical alternative across a valley would extend below the strip, and similarly at a peak.

## Vertical rivals and triangles with a single random point

For a vertical rival with a random point \((v,Y)\), the distance \(d=x-v\) to the deterministic point is at most \(2\sqrt{Hh}=o(h)\), so \(B=A+x\) is on the initial ascent. Both black letters match the reference clock. Some endpoint of the alternative diameter must therefore be exceptional. For that height \(e\) set \(D=A+v\). Then
\[
                       d^2=4(D+d-e)(Y-e).
\]
If \(D=e\), then \(d=4(Y-e)\), so \(B=e+d\le4H<A\), impossible. Otherwise the nonzero integer \(D+d-e\) divides \((D-e)^2\). This gives \(H^{-1+o(1)}\) load at \(v\), including all \(e\).

No tilted triple with a single random point and two deterministic points can complete inside the strip. To see this, if the random point is the turn, one deterministic height is below \(Y\) and is at horizontal distance at least \(h\). Thus the other horizontal distance is at most \(H\) by perpendicularity. Its deterministic height is at most \(A+H\), so the vertical product is \(O(AH)=o(h)\), impossible.

Suppose instead that the turn is at column \(p\ge0\) of height \(B\), and the other deterministic point is at \(q\) of height \(B'\). Write \(u=p-v\), \(D=|p-q|\), \(s=|B-B'|\). Perpendicularity gives
\[
                        uD=|B-Y|s,\qquad s\le D .
\]
In particular \(B>Y\), since heights at most \(H\) have column at least \(h\), and \(u\le B-Y\). If both points lie on the same regular branch, the perpendicular through its turn has slope \(1\) or \(-1\), contradicting the parity of \(v+Y\). Otherwise \(s<D\) because there is a flat step between the columns.

For \(q>p\) we have \(B'<B\), and the lower boundary at the completion gives \(s\le Y-1\). If \(p<h/2\), then \(B=A+p\) and \(q\) must be after the first peak, so \(D\gg h\). But then \(uD\le (A+p)H\), impossible since \(u\ge p+1\). For \(p\ge h/2\) we have \(D\le2H\). For \(q<p\) we have \(B'>B\), so \(p\) is at or after the first peak, \(B\ge h-A\), and both columns are within \(O(A)\) of that peak. Indeed \(p\le u\le h\) and earlier heights above \(h-A\) require \(q\ge h-2A\). Thus in both remaining cases
\[
           1-O(A/h)\le \frac{u}{B-Y}=\frac{s}{D}
                                  \le 1-\Omega(1/A),
\]
using \(B\le p+A\). This contradicts \(A^2=o(h)\).

A triple with two random points must turn at a random point, since a deterministic turn would lie between their heights at distance at least \(h\) from both. Also a hidden rectangle is impossible across the join. Two deterministic points would give an excluded triple. Three random points can only complete in rows at most \(2H\) and within \(O(H^2)\) columns, by the local span at height \(2H\). There the deterministic heights are at least \(A\).

## Triangles with two random points

Use the notation of [(1) in the excursion count](excursion_end.md#a-count-for-two-random-points). The random letters are \((v,Y),(v+a,Y+b)\) and the deterministic point is \((x,B)\). For \(\epsilon=0\) the first point turns, and for \(\epsilon=1\) the other turns. Then
\[
     a(x-v)+b(B-Y)=\epsilon(a^2+b^2),\qquad
     W=(x+(1-2\epsilon)a,\ B+(1-2\epsilon)b).                      \tag{2}
\]
Here \(ab\ne0,\ |b|<H\). Necessarily \(B>2H\), since the horizontal distance to lower deterministic points exceeds the largest possible vertical product. At \(x\ge h/2\) we have \(|a|\le2H\). On a full branch of index \(n\), \(|a|\ll H/(n+1)\).

### Exceptional cases

Use the [congruence count](excursion_end.md#a-count-for-two-random-points) to include all cases in which \(W\) has exceptional height, its column uses an exceptional row or extra copy, or the deterministic black point itself is an extra copy. The following details check the changes of sign and translation for the ascent.

* For exceptional height \(e\), let \(E=e-Y\), \(C'=C+\sigma e-v\), using (1). As in the earlier proof, (2) becomes
  \[
       a C'+b E=b(b+\sigma a)\quad\text{or}\quad
       a C'+b E=a(a-\sigma b)
  \]
  according to the turn. We have \(E\ne0\). On a full branch \(C'>0\), while \(C'\pm\sigma E\) are odd by the parity of \(v+Y\). Thus the count applies. On the initial ascent \(C'=0\) would give \(x-v=\pm b\) and \(A-H\le e\le A\), contrary to ordinariness. The two signed exclusions again hold by parity. Use the direct factorizations for this one branch as in [the fixed-height case](excursion_end.md#the-owner-load), allowing arbitrary \(a\).
* For an exceptional replacement column \(X\ge0\), meaning a column with an exceptional letter or an extra copy, continue the branch of the black point affinely to \(X\) and call its continued row \(e\). If \(x<h/2\), the replacement cannot reach the peak. Indeed this would require \(X-x\gg h\) positive, and the distance from the turn to \(x\) exceeds \(|a|\), contradicting \(a^2\le Hh\). For \(x\ge h/2\), \(X\) is within \(2H\) of \(x\), so a change of branch can occur only near a peak, since \(B\) near a valley would be \(O(H)\) at distance \(\gg h\). Consequently \(e\) is either the exceptional row or within \(O(H)\) of \(h\). There are \(O(r+1)\) choices of column types, allowing the bounded number of neighboring branches per type. For \(C'=X-v,\ E=e-Y\), use
  \[
       a C'+bE=a(a+\sigma b)\quad\text{or}\quad
       a C'+bE=b(b-\sigma a).
  \]
  We have \(C'>0\), \(E\ne0\), and \(C'\pm\sigma E\) odd, since the affine continuation has the same parity as its branch. Use the same count on full branches and direct factorization on the initial branch.
* At an extra black point only a peak \(X_i\) is possible. The circle count and reduced fraction estimate of the excursion proof apply to \(C'=X_i-v,\ E=h-Y\), since \(X_i\gg (1+i)h\).

Thus the exceptional cases have load \(H^{-1+o(1)}\) per site, without using any clock identity beyond the initial ascent. For three random black points a new replacement column is within \(O(H^2)\) of the cut, in the clear part of the initial ascent. Its owner estimate is the ordinary one from the vacancy bridge.

### Peak crossings

Outside those exceptions orient from the random turn, so \(\epsilon=0\). Then \(a,b\) have equal parity, and both are even by the dot product modulo two since \(x+B\) has parity opposite to \(v+Y\). On a single regular affine branch the reference colors between \(x\) and \(x+a\) change by \(a/2\bmod2\), the same change as on the random clock from \(v\) to \(v+a\). Thus the rectangle identity excludes an owner conflict. For \(x+a<0\) the point \(x\) must be on the initial ascent and the original clock applies.

A crossing of branches can occur only near a peak by the same distance estimates as above. Write \(j=|x-X_i|<|a|\) and \(B=h+1-j\). Then
\[
                  |b|/|a|=(x-v)/(B-Y)\ge 1-O(A/h).
\]
Since \(|a|\le2H\), a ratio less than one is impossible. Equality contradicts the opposite parity of \(x+B\) and \(v+Y\). Hence \(|b|>|a|\). In particular \(a<0\) would send the missing corner above \(h\). With \(a=mk>0,\ b=-nk,\ (m,n)=1\), we obtain
\[
       D=n(h+1)-m(X_i-v)=nY+(n-m)j,\qquad
       1\le j<mk,\quad 1\le m<n,\quad nk<Y .
\]
This is exactly the [peak restriction](excursion_three.md#removing-the-small-denominators), with the same peak increment \(P=2(h+1)\). For \(n\le\sqrt H\) remove at the turn column all rows satisfying
\[
                   n<D/Y<\min(n+m,5n/4).
\]
That proof leaves \(H/128-O(\sqrt H+r)\) or more rows in the chosen residue modulo eight. For \(n>\sqrt H\) its count gives \(O(H\log H)\) candidates at either random column. Hence all remaining owner loads are \(o(1)\).

## Six-point comparisons

Use the [six-point count](excursion_end.md#six-point-supports). A crossing requires one deterministic black point in each triple. In fact two deterministic points in a triple are impossible, and an entirely random triple would put the common corner below height \(2H+1\), hence the other deterministic point below \(4H+1\) at distance \(\gg h\), impossible by (2).

The divisor argument at a fixed \(v\) needs the nonvanishing of
\[
                      b\big(Y+2\epsilon b+\sigma(C-v)\big).
\]
It holds on **every** branch of (1) by parity, also when \(v\) is near \(-A\). The split at \(n=\sqrt H\) still gives \(H^{5/2+o(1)}\) candidates. For fixed common corner \((w_0,e)\) the earlier count uses one initial branch and \(O(1)\) full branches, since \(|a|\le2H\) at all full branches. For the zero coefficient \(w_0-C-\sigma e=0\), the turn column would satisfy \(p_0=C-2B+Y\) with \(\sigma=-1\). This contradicts \(p_0+Y\not\equiv A\bmod2\), even on the first full descent. The other cases therefore give \(H^{1+o(1)}\) candidates just as before. The four prescribed random letters pay \(O(H^{-4})\) and the six-point load tends to zero.

## Mixed comparisons

Use the notation in [the mixed pair estimates](excursion_mixed_pairs.md#geometry). In particular \(J\) is the difference of endpoint sums of the private diameter and the private side, with nonzero \(J\) perpendicular to the side. Both its coordinates are even. The [mixed ascent lemma](excursion_mixed_ascent.md) rules out every case with one random private point, and every case with one random point per chord and a deterministic point on the initial ascent.

**Three random points.** The proof for [three random points](excursion_mixed_pairs.md#three-random-points) is unchanged. In its first case a deterministic endpoint of height at most \(3H\) now has column at least \(h\). In its second case the single diameter endpoint at \(x=O(H^2)\) has height \(A+O(H^2)\). The inequalities use only \(A\gg H^2\).

**Two on the same chord.** Write \(U\) for the side vector and \(V\) for the diameter vector in the original coordinates. On a single regular branch use [the same-chord parity proof](excursion_mixed_pairs.md#two-random-points-on-one-chord), interchanging \(S\) and \(T\) in the residue computation. Indeed for random chord \((d,\delta)\) and deterministic chord of absolute horizontal length \(u\) we have \(d^2+\delta^2=2u^2\). If \(d\) is odd then \(u\) is odd and \((d+\delta)/2\equiv2\bmod4\), so its square plus the square of \((d-\delta)/2\) cannot equal \(u^2\bmod8\). If \(d\) is even, then \(u,(d+\delta)/2,(d-\delta)/2\) are all even, and the two midpoint displacements in \(S,T\) are odd. A deterministic side is then impossible by perpendicularity, and a random side would require the two half-vector coordinates to have equal 2-adic valuation, impossible for a Pythagorean pair.

Suppose the diameter has the two random points. Then \(|U_y|\le2H\), since the common chord has midpoint height at most \(H\). Also \(|J_x|\ge|U_x|\), so \(|U_x|^2\le4Hh\). Two deterministic points on one chord have the same parity of \(x+y\), so they cannot include exactly one extra copy. Two extras are too far apart. If they belong to different regular branches, they are on either side of a single extremum. Their columns are at least \(h-o(h)\). Perpendicularity now gives \(|U_x|=O(H)\) since \(|J_x|\gg h\), and \(|J_y|\le2h\). But \(|U_y|\le |U_x|-1\) at a turn, while
\[
                   |J_x|/|J_y|\ge 1-O(A/h)
\]
by the starting column \(h+1-A\) of the first middle peak and the bound on \(|U_x|\). Here \(J_y=0\) is impossible by perpendicularity. This contradicts \(|U_y|/|U_x|=|J_x|/|J_y|\).

Suppose instead that the side contains the two random points. Write \(U=(d,\delta)\), \(d>0\). Then \(d^2\le2Hh\), and \(|V|=O(\sqrt{Hh})\). As before only two regular points on opposite sides of a single turn need be considered. By projection of either point on the random side, \(d(h-o(h))\le Hh\), giving \(d=O(H)\). A valley is impossible since \(|J_y|=O(H)\) there and \(|J_x|\gg h\). At a peak use the [peak count](excursion_mixed_pairs.md#two-random-points-on-one-chord) with \(X_i=h+1-A+iP\). It gives \(O(H\log H)\) choices of \(i,d,\delta\) from
\[
                    d(X_i-v)+\delta h=O(H^2)
\]
at either required random column \(v\), and \(h^{o(1)}\) possibilities per choice. This is load \(H^{-1+o(1)}\).

**One per chord, both deterministic points beyond the initial ascent.** Orient both chords from random to deterministic. Here use the coordinates \(S,T\). With random side point \((v,Y)\) and random diameter point \((v+d,Y+s)\) in the original coordinates, write
\[
 D=(d+s,d-s),\qquad E=\text{displacement of the deterministic endpoints}
\]
from side to diameter in the new coordinates. Let \(U=(u,p)\) be the side vector and \(V=U+E-D\) the diameter vector in these coordinates. Then
\[
      J=D+E,\qquad |E-D|^2=4U\cdot D=-4U\cdot E>0.
\]
We have \(u,V_S\gg h\) and \(p,V_T\ge-A\). Also \(E\) has both coordinates weakly of the same sign since the deterministic graph is a chain.

If \(p>3A\), then \(E_S,E_T\le0\) since \(U\cdot E<0\). By equality of lengths and nonparallelism, \(V_S>u\) or \(V_T>p\), using \(V_S>0\) and \(V_T\ge-A\). In the first case \(d+s<E_S\) and perpendicularity forces \(d-s>-E_T\). In the second case \(d-s<E_T\) and \(d+s>-E_S\). Thus \(|d|\le H\) and \(|E|=O(H)\). As in the mixed ascent lemma,
\[
        |\det(D,E)|\le
       \frac{|D|\,|U\cdot E|+|E|\,|U\cdot D|}{|U|}
                         \ll H^3/h<1.
\]
The determinant vanishes, forcing \(E=-D\), impossible.

If \(p\le3A\), then \(-v\le4A\) since the deterministic \(T\) is at least \(-A\). Thus \(d<4A\), and \(U\cdot D>0\) gives \(d\ge-O(H)\) as \(u\gg h\). The deterministic side point has \(T=O(A)\), hence is at the middle peak or within \(O(A)\) columns after it on the first full descent. In particular \(u=O(h)\). Now
\[
                   |E|=O(\sqrt{hA})=o(h)
\]
by the squared-length identity. The two deterministic points have equal parity of \(x+y\), so they cannot be one regular point and one extra, and two extras are too far apart. Thus both are on the first full descent. There \(E_S=0\), so perpendicularity gives
\[
              |D_S|\le |p|\,|J_T|/u
                  \ll A^{3/2}/\sqrt h=o(1).
\]
Hence \(D_S=0\). The coordinate \(p\) is odd by the opposite prescribed parities of a regular point and a random point. Therefore \(J_T=0\), contradicting \(J\ne0\). This finishes all mixed comparisons.

## Assembly

At each extra-block variable the new loads tend to zero. None of the exclusions needed to specify the deterministic end conditions the random letters on the outcome of a geometric test. The independent row sets were chosen first, with atoms \(O(1/H)\). Tests prescribing no deterministic private letter, apart from the possible owner replacement, are covered by the ordinary height-block counts. The deterministic tail itself is legal, including every owner. Apply the same twice-probability local lemma as in the vacancy bridge to all blocks jointly. This proves the asserted terminal extension.
