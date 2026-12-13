# Counting tilted triangles by projection

For the square of side \(n\), I get
\[
 \boxed{\displaystyle
 \limsup_{n\to\infty}\frac{f(n,n)(\log n)^{1/3}}{n^{4/3}}
 \le
 \left(\frac{3\pi^2}{2(\log(2+\sqrt2)+1-\sqrt2)}\right)^{1/3}
 =2.63008\ldots .}                                                    \tag{1}
\]
The key is to allow two overlapping strips of pivots, with opposite orientations in the two strips. A point in the overlap contributes twice. If few points lie in the overlap, the remaining points lie on fewer lines. I use both bounds at every rank.

## A finite inequality

Let \(n\ge4\), \(N=n-1\), and let \(m\) be the size of a valid blackout on \(\{0,\ldots,N\}^2\). A valid blackout makes the visible corner sets of distinct rectangles distinct. Write \(w_+=\max(w,0)\). For each ordered pair of positive coprime integers \(i,j\), put
\[
 \begin{gathered}
 s=i+j,\qquad A=N\max(i,j)+1,\qquad J=N\min(i,j)+1,\\
 S=A+J=Ns+2,\qquad q=J/S,\qquad M=(m-4S)_+,\\
 g(q)=\frac23\left(\frac{1+\sqrt q}{1+2\sqrt q+2q}\right)^2.
 \end{gathered}
\]
If \(d_x,e_y\) are the numbers of black points in column \(x\) and row \(y\), then
\[
 \sum_{(x,y)\text{ black}}(d_x-1)(e_y-1)
   +\sum_{\substack{i,j\ge1\\(i,j)=1}}g(q)\frac{M^3}{S^2}
 \ \le\ n^2-m.                                                        \tag{2}
\]
Only finitely many summands are positive.

By the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex), a rectangle in this grid cannot have all four points black. For the axis case, the two rectangles on its two columns, a third row and each of the original rows have the given rectangle as their symmetric difference. For every right triangle of black points whose fourth corner is inside the board, the fourth point is therefore white. Two such triangles with the same completion would give two rectangles with the same singleton visible set. The rectangles would have to coincide, and the common white point would determine the same three black points. This proves that at most \(n^2-m\) triangles can be counted in total. The first term of (2) counts those with axis-parallel legs.

## Which triangles to count

For a tilted triangle write its pivot as \(P\) and its two other points as
\[
 X=P+u(i,j),\qquad Y=P+v(-j,i),
 \qquad u,v\in\mathbb Z\setminus\{0\}.
\]
There is a unique choice of positive coprime \(i,j\), since one leg has positive slope and the other negative slope. First consider \(u,v\) of the same sign. We may assume \(i\ge j\). Indeed the reflection \((x,y)\mapsto(N-x,y)\) exchanges the two directions, with new parameters \((j,i)\) and multipliers \((v,u)\).

Use the integer coordinate \(z(x,y)=iy-jx\), constant on lines in direction \((i,j)\). Count the following triples of black points, with **all three points** in the indicated strip.

| Signs of \(u,v\) | Strip |
|---|---|
| \(+,+\) | \(U=\{z\le(i-j)N\}\) |
| \(-,-\) | \(V=\{z\ge0\}\) |

The fourth point \(F=X+Y-P\) has first coordinate between those of \(X\) and \(Y\), since the two horizontal increments have opposite signs. Also \(z(F)=z(Y)\). In \(U\), the second coordinate of \(F\) is at least that of \(P\) and is at most
\[
 \frac{(i-j)N+jN}{i}=N.
\]
In \(V\), it is at most that of \(P\) and is at least zero, since \(iy_F=z(Y)+jx_F\). Thus all counted triangles have a completion inside the board.

For opposite signs, rotate the board by \((x,y)\mapsto(y,N-x)\). The new multipliers are \((v,-u)\) in the same positive and negative slope directions. The same-sign argument on this rotated board now counts triangles disjoint from the first family. It suffices to prove a lower bound \(g(q)M^3/(2S^2)\) for the same-sign family, uniform over all placements of the black points.

## Two bounds on the ranks

Form a list of black points in \(U\) and a separate list in \(V\). The combined list has \(m+c\) entries, where \(c\) counts the black points with \(0\le z\le(i-j)N\). For each entry let \(r\) and \(t\) be its numbers of black neighbors within its own strip in the first and second directions, respectively, with signs as in the table. Each entry is the pivot of \(rt\) counted triangles. Even in the overlap the two entries count disjoint triangles, since their signs differ.

In either strip a line in the first direction contributes each rank \(r=0,1,\ldots\) at most once. There are at most \(A\) such lines per strip, since the possible \(z\) range from \(-jN\) to \((i-j)N\) in \(U\) and from 0 to \(iN\) in \(V\). On the two parts outside the overlap, there are at most \(J\) lines each. For \(k\ge1\) let \(T_k\) count the entries of rank \(r\ge k\). Thus
\[
 T_k\ge\max\{m+c-2Ak,\ m-c-2Jk,\ 0\}.                                 \tag{3}
\]
For the second bound, take just the \(m-c\) entries outside the overlap. On each first-direction line their ranks are still distinct.

The coordinate \(ix+jy\) shows there are at most \(Ns+1\le S\) lines in the second direction. Hence each rank \(t\) occurs at most \(2S\) times in the combined list, including repetitions of points. Among the \(T_k\) entries in (3), the sum of their \(t\)'s is at least
\[
 \sum_{\ell=0}^{T_k-1}\left\lfloor\frac{\ell}{2S}\right\rfloor
 \ \ge\ \frac{(T_k-2S)_+^2}{4S}.
\]
For the last inequality, bound each summand below by \((\ell+1-2S)_+/(2S)\).

Summing in \(k\) counts \(\sum rt\). If \(M=0\) the desired estimate is immediate. Otherwise, for \(k-1\le x<k\) we have
\[
 (T_k-2S)_+\ge\max\{M+c-2Ax,\ M-c-2Jx,\ 0\},
\]
because \(2A+2S\le4S\) and \(2J+2S\le4S\). Integrate on each such interval and put \(v=Sx/M,\ u=c/M,\ p=1-q=A/S\). The result is
\[
 \sum rt\ge\frac{M^3}{4S^2}I_q(u),\qquad
 I_q(u)=\int_0^\infty
   \max\{1+u-2pv,\ 1-u-2qv,\ 0\}^2\,dv.                                \tag{4}
\]

## Eliminating the overlap size

Put \(b=1-2q=p-q\). If \(u\ge b\) then the second line in (4) is never larger than both the first line and zero. In this range \(I_q(u)=(1+u)^3/(6p)\) is increasing. This includes every \(u\ge0\) when \(b=0\).

For \(0\le u\le b\) and \(b>0\), the two lines meet at \(v=u/b\) with height \(1-u/b\). Integrating first the steeper line and then the shallower one gives
\[
 I_q(u)=\frac{(1+u)^3}{6p}+\frac{b(1-u/b)^3}{6pq}.
\]
Its derivative vanishes precisely when \(1-u/b=\sqrt q(1+u)\). The derivative increases from a negative to a positive value, so the minimum occurs at
\[
 u=\frac{b(1-\sqrt q)}{1+b\sqrt q}.
\]
Consequently
\[
 \min_{u\ge0} I_q(u)
 =\frac{4p^2}{3(1+b\sqrt q)^2}
 =\frac43\left(\frac{1+\sqrt q}{1+2\sqrt q+2q}\right)^2
 =2g(q).
\]
The formula also holds for \(q=1/2\), by the increasing case. Combining (4) on the original and rotated boards proves (2).

## The leading constant

Let \(G(t)=g(\min(t,1-t))\) for \(0\le t\le1\), and write \(\overline G=\int_0^1G(t)\,dt\). With \(w=1+2\sqrt t\),
\[
 \begin{aligned}
 \overline G
 &=2\int_0^{1/2}g(t)\,dt\\
 &=\frac23\int_1^{1+\sqrt2}
       \frac{w^3+w^2-w-1}{(1+w^2)^2}\,dw\\
 &=\frac23\left[\frac12\log(1+w^2)+\frac{1-w}{1+w^2}\right]_1^{1+\sqrt2}
 =\frac{\log(2+\sqrt2)+1-\sqrt2}{3}.
 \end{aligned}
\]

The function \(G\) is bounded and monotone on each half of its interval. Thus \(\sum_{a=1}^{r-1}G(a/r)=r\overline G+O(1)\) by upper and lower sums. Möbius inversion gives
\[
 \begin{aligned}
 \sum_{s\le Z}\frac1{s^2}
   \sum_{\substack{1\le i<s\\(i,s)=1}}G(i/s)
 &=\sum_{d\le Z}\frac{\mu(d)}{d^2}
   \sum_{r\le Z/d}\frac{r\overline G+O(1)}{r^2}\\
 &=\frac6{\pi^2}\overline G\log Z+O(1).
 \end{aligned}
\]
Here \(\sum_{d\ge1}\mu(d)/d^2=1/\zeta(2)\) and \(\sum_{d\ge1}(\log d)/d^2\) converges.

On any sequence with \(m\ge c_0 n^{4/3}(\log n)^{-1/3}\) for fixed \(c_0>0\), take \(Z=n^{1/3}/\log n\). Uniformly for \(2\le s\le Z\) we have \(S=(1+o(1))ns,\ M=(1-o(1))m\). Also \(q=\min(i,j)/s+O(1/(Ns))\), and \(g\) is uniformly continuous and bounded away from zero. In (2), keep only these directions. Since \(\log Z\sim(\log n)/3\), this yields
\[
 n^2\ge\left(\frac{2\overline G}{\pi^2}+o(1)\right)
                  \frac{m^3\log n}{n^2}.
\]
This implies (1). Sequences on which the normalized sizes tend to zero already satisfy the bound.
