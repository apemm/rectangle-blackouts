# Excursions with three copies at every turn

12 December 2026

This variation of [the excursion argument](excursion_end.md) keeps a common parity of \(x+y\) on all unit-slope branches. It is useful for the mixed comparisons. The hypotheses on \(H,c_0,t,r\) and the length-\(L\) blocks are unchanged. Take \(A\asymp h^{0.56}\), still requiring \(t(x)=c_0(A-x)\) and ordinary rows within \(20H^2\) of \(A\). A further \(o(h^{0.56})\) candidate starting heights may be excluded. Below I give the changes to the proof of the preceding proposition.

Begin with row \(A-x\) on \(0\le x<A\) as before. Every turn has **three** copies of the extremal row. The first and third copies belong to the regular unit-slope branches and only the middle one counts as an extra letter. The full branches now have
\[
       x=C_n+\sigma B,\qquad
       C_n=\begin{cases}
        A+nP &\sigma=+1,\\
        A+P+nP &\sigma=-1,
       \end{cases}
       \qquad P=2(h+1),\quad n\ge0.
\]
Here \(B\) is the row. The extra ones are at columns \(A+nP\) and the extra \(h\)'s at \(X_i=A+h+1+iP\). Every regular point has \(x+B\equiv A\bmod 2\). Keep at least \(L+1\) deterministic letters before the terminal constant join. On the extra random block use \(2\le Y\le H\) ordinary with
\[
 c_0(Y)=t(v),\qquad v+Y\not\equiv A\pmod2.
\]
These determine \(v-Y\equiv A+2w-1\bmod 4\). For definiteness, take its lift \(A+2w-1\bmod8\) at even \(v\), and \(A+2w+3\bmod8\) at odd \(v\). This permits one class modulo eight per position. There is one more restriction below, leaving \(\gg H\) rows in that class at every position. One may discard a further \(o(H)\) rows per position. Choose independently and uniformly on the remaining rows.

**Claim.** The vertical, triangle, hidden rectangle and six-point estimates of the excursion argument remain valid, with vanishing loads at all random sites.

The deterministic legality argument uses only the chain, absence of immediate reversals and the distance across a turn. These conditions still hold. The estimates \(A^2\gg hH\), \(A\gg H^2\) used for triples remain valid with ratios tending to infinity. The exclusion for one random point and two deterministic points now has \(j_1=1\), which gives the same contradiction \(s=2Y\) in its last case. Vertical contacts are confined to the first descent because \(2\sqrt{Hh}=o(A)\). The hidden rectangle and six-point proofs apply with the new column formulas, since neither proof requires the reference clock on a full branch. The signed turn convention and all variables of (1) in that note are unchanged.

## Owner comparisons

For three random points, a new replacement still lies on the initial descent within \(O(H^2)\) of the cut. For two random points the following exceptions have total load \(H^{-1+o(1)}\) by the arithmetic counts in the preceding proof.

* The missing height is exceptional.
* The replacement column uses an exceptional row or is an extra copy.
* The deterministic black point is an extra copy.

Here the shifted bases and period preserve every sign and size condition of the count. In particular the first full descent has base \(A+2(h+1)\), so its affine continuation to any row \(2e-Y\) with \(e\le h\), \(Y\ge 2\), has positive column. At an exceptional replacement column on the initial descent the parity exclusion is unchanged. The extra positions still form a bounded number of progressions. The proof counts these cases geometrically before using the color of a regular branch.

Outside this list let the random turn be \((v,Y)\), the other random point \((v+a,Y+b)\), the deterministic black point \((x,B)\), and \(W=(x+a,B+b)\). Thus
\[
                        a(x-v)+b(B-Y)=0 .
\]
Since \(a,b\) have the same parity and \(x+B\) and \(v+Y\) have opposite parity, both \(a,b\) are even. Consequently the sum of the two random row colors is \(a/2\bmod2\). On a single affine branch the reference colors of the heights at two columns separated by \(a\) also differ by \(a/2\bmod 2\). This suffices for the rectangle identity even if the branch differs from the original clock. The deterministic black point need only have its **reference** color used in the identity, irrespective of its actual color. Thus if \(x,x+a\) are on the same branch, the replacement is safe. If \(x+a<0\), then \(x\) must be on the initial descent by \(|a|\le 3H\) for \(x\ge A/2\), and the original reference clock still applies.

A change of branch can occur only at a peak. Indeed if \(x<A/2\) and \(x+a\ge A\), then \(a>0\) and \(x-v>a\), contrary to \(a^2\le HA\). Otherwise the bound \(|a|\le 3H\) applies to a crossing, and at a valley we would have \(B=O(H)\) at horizontal distance \(\gg A\), impossible.

For a peak at \(X_i\) the black point has \(B=h+1-j\) where \(j=|x-X_i|\) satisfies \(1\le j<|a|\). Since \(x-v>B-Y>0\) we have \(|b|>|a|\). If \(a<0\), then \(b>0\) and \(B+b>h\). Thus a branch crossing must have
\[
 x=X_i-j,\quad a=mk,\quad b=-nk,\qquad
        1\le m<n,\quad (m,n)=1,\quad k\ge1,\quad nk<Y,\quad j<mk .
\]
Write
\[
     D=n(h+1)-m(X_i-v)=nY+(n-m)j .                                \tag{1}
\]
In particular
\[
      n< D/Y < n+(n-m)m/n\le \min(n+m,5n/4).
                                                                       \tag{2}
\]

## Removing the small denominators

At a fixed turn column \(v\), every possible pair \(m,n\) above satisfies
\[
 \left|\frac{n-2im}{m}-\frac{X_0-v}{h+1}\right|
                                  \ll H^2/h .
\]
Distinct reduced fractions with denominators at most \(H\) are separated by at least \(1/H^2\). Hence there is at most one reduced fraction, fixing \(m\), the progression of \(n\) with step \(2m\), and the value of \(D\) in (1). Use the full set of candidates before any row restrictions in this argument.

For \(n\le\sqrt H\) discard all \(Y\) satisfying (2). To see that many remain, work on \(H/4\le Y\le H\) and put \(R=D/H>0\) if there are candidates. The variable \(D/Y\) ranges in \([R,4R]\). If \(m<R\), the removed intervals have length at most \(m\) and left endpoints spaced by \(2m\). Their union covers length at most \(3R/2+m/2\le 2R\), by periodizing the length-\(m\) intervals. If \(m\ge R\), at most two left endpoints can matter since \(n>m\), and each interval has length at most \(n/4\le R\). Thus at least length \(R\) remains. The inverse map has absolute derivative at least \(H/(16R)\), so the remaining real intervals have total length at least \(H/16\). There are \(O(\sqrt H)\) intervals, so each residue modulo eight retains at least \(H/128-O(\sqrt H)\) integers before removing exceptional rows.

For \(n>\sqrt H\), fix **either** prescribed random column. At the turn use (1). At the other column \(v'=v+mk,\ Y'=Y-nk\), replace (1) by
\[
     n(h+1)-m(X_i-v')=nY'+(n-m)j+(n^2+m^2)k .
\]
The right sides are \(O(H^2)\), so the same reduced-fraction argument applies at the fixed column. At each \(n\) there is at most one \(i\). For each \(k\le H/n\) either equation fixes \(j\bmod n\) by coprimality, and then fixes the required random row once \(j\) is chosen. Since \(0<j<mk\), the total number of candidates is at most
\[
 \sum_{\substack{\sqrt H<n\le H\\ n\text{ in the progression}}}
       O\left(\frac Hn+\frac{mH^2}{n^3}\right)=O(H\log H).
\]
For the second sum, bound its first term using \(m<n\) and compare the remainder with an integral at step \(2m\). Two independent random letters have cost \(O(H^{-2})\). This finishes the owner estimate.

The preceding proof assumes only \(H\asymp h^{1/100}\) and the stated row restrictions. In particular it imposes no condition on which rows are exceptional. As in the original excursion argument, the mixed comparisons at the join require their own estimate.
