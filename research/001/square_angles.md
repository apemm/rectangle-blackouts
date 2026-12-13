# A finite right-angle bound on square grids

Write \(m\) for the size of a valid blackout of an \(n\times n\) grid, with \(n\ge4\). This note gives a finite inequality and the asymptotic consequence
\[
 \limsup_{n\to\infty}\frac{f(n,n)(\log n)^{1/3}}{n^{4/3}}
                   \le (3\pi^2)^{1/3}.                         \tag{1}
\]
The [overlapping-strip argument](square_projection.md) improves the leading constant further. It is useful that one can keep a whole half of one line of neighbors and both sides of the other, even at points near the outside of the square.

## The inequality

Use the positive part \(t_+=\max(0,t)\). Define the continuous piecewise linear function
\[
 G(t)=\sum_{a=0}^{d-1}\sqrt a+(t-d)\sqrt d,\qquad
 d=\lfloor t\rfloor,\qquad t\ge0 .
\]
For \(s\ge2\) put \(D_s=4(1+(\lceil n/2\rceil-1)s)\), and define
\[
 E_n(m)=
 \begin{cases}
   m(m/n-1)^2,&m\ge (1+\frac{1+\sqrt5}{2})n,\\
   (m-2n)_+^3/n^2,&\text{otherwise}.
 \end{cases}
\]
Then
\[
 \boxed{\displaystyle E_n(m)+
       \sum_{s\ge2}\varphi(s)D_s
         G\!\left((m/D_s-1)_+\right)^2\le n^2-m.}                \tag{2}
\]
All terms with \(2D_s\ge m\) vanish. The right side is a single budget shared by all directions. Each right triangle on three black points whose fourth corner is inside has a white completion by the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex). For an axis rectangle the same exclusion follows by taking its two columns with a third row paired with each original row. A second such triangle cannot use the same completion, because the two rectangles would have the same visible set. A rectangle with three black points and one white determines the triangle uniquely.

## Tilted triangles

Halve each axis into consecutive intervals as equally as possible. In each of the four resulting parts rotate the board through a multiple of \(90^\circ\) to put the part in the upper left. Fix coprime \(i,j>0\) with \(i+j=s\). Within each part count triangles with pivot \(P\) and other points
\[
         P+x,\ P+y,\qquad x=u(i,j),\quad y=v(-j,i),\quad
         u>0,\quad v\ne0 .
\]
In coordinates starting at one, \(P+x+y\) is coordinatewise at least \(P+y\) and at most \(2\lceil n/2\rceil-1\). Thus all counted triangles have completions inside the board. This argument leaves both signs available for \(v\). There are \(\varphi(s)\) choices of \((i,j)\). No triangle is counted twice since its pivot, part and positive primitive direction are determined.

Let \(r(P)\) count the forward neighbors of \(P\) in the first direction, and \(b(P)\) count the black points including \(P\) on its line in the second direction. Count lines separately in each part. There are at most \(D_s\) of each kind, using the range of their integer perpendicular coordinates. Hence \(\sum_P1/b(P)\le D_s\). Cauchy's inequality gives
\[
 \begin{aligned}
 D_s\sum_P r(P)(b(P)-1)
   &\ge \left(\sum_P\sqrt{r(P)}\sqrt{1-1/b(P)}\right)^2\\
   &\ge \left(\sum_P\sqrt{r(P)}(1-1/b(P))\right)^2 .
 \end{aligned}
\]
Each rank \(r\ge0\) occurs at most \(D_s\) times, once on each first-direction line. The weights \(1-1/b(P)\) are at most one and sum to at least \(m-D_s\). Filling the lowest ranks first bounds the final sum inside parentheses below by \(D_sG((m/D_s-1)_+)\). This proves the tilted contribution of (2).

## Axis triangles

In the bipartite graph of rows and columns let \(d_v\) be the degrees. The number of axis triangles is
\[
                      T=\sum_{uv\in E}(d_u-1)(d_v-1).
\]
By Hölder,
\[
 (Tn^2)^{1/3}\ge
   \sum_{uv\in E}\big((1-1/d_u)(1-1/d_v)\big)^{1/3}
                  \ge m-2n ,
\]
where the two other factors in Hölder use the sums of \(1/d_u\) and \(1/d_v\) over edges.

For the larger branch of \(E_n\), delete vertices of degree at most one until none remain. At every step the difference between edge count and vertex count is at least \(e=m-2n>0\). In particular the remaining graph has \(M>0\) edges and parts of sizes \(X,Y>0\). With degrees now taken in this graph, the arithmetic-geometric mean inequality on the edge products and convexity of \(t\log(t-1)\) on \(t\ge2\) give
\[
                T\ \ge\ M(M/X-1)(M/Y-1).
\]
Indeed the log of the geometric mean is \(M^{-1}\sum_v d_v\log(d_v-1)\), to which one applies Jensen on each part. Put \(z=(X+Y)/2\le n\). Since \(M\ge2z+e\) and \(XY\le z^2\), the last bound is at least
\[
        M\left(1+\frac{M(M-2z)}{z^2}\right)
                         \ge (2z+e)(1+e/z)^2.
\]
The last function has derivative \(2(1+e/z)(1-e/z-(e/z)^2)\). For \(e/n\ge(\sqrt5-1)/2\) it is decreasing on \(0<z\le n\). Its value at \(n\) is \(m(m/n-1)^2\), as claimed. No axis triangle was included among the tilted ones. This proves (2).

## Splitting along a side direction

One can strengthen (2) by using a different split for each direction. Put \(N=n-1\), \(A=1+sN\) and
\[
 T_s(m)=2\sum_{k=0}^{m-1}
       \left\lfloor\frac kA\right\rfloor
       \left\lfloor\frac{m-1-k}{2A}\right\rfloor .
\]
In (2) one can replace the term \(D_sG((m/D_s-1)_+)^2\) inside the sum by
\[
              \max\{D_sG((m/D_s-1)_+)^2,T_s(m)\}.             \tag{3}
\]

Fix \(i,j>0\) coprime, \(i+j=s\), and use coordinates from 0 to \(N\). Count triangles with both legs positive along \(a=(i,j), b=(-j,i)\) in one region, and both negative in its complement. We keep all three points of a triangle in the same region. Since the horizontal increments have opposite signs, the fourth corner stays between the two endpoints horizontally. It remains to check its height.

* If \(i\ge j\), use \(z=iy-jx\) and split at \(z=(i-j)N/2\). In the region at or below this value take both legs positive. The completion has the same \(z\) as the endpoint of the \(b\)-leg, since translating along \(a\) preserves \(z\). Its height is nonnegative by the signs, and is at most \(((i-j)N/2+jN)/i\le N\). In the upper region the two negative legs ensure height at most \(N\) and \(z>(i-j)N/2\) ensures nonnegative height.
* If \(i<j\), use \(z=jy+ix\) and split at \((i+j)N/2\). In the lower region take both legs positive. The completion has the same \(z\) as the endpoint of the \(a\)-leg, so its height is at most \((i+j)N/(2j)\le N\). In the other region use both negative legs. The lower height bound follows from \(z-iN\ge0\).

In the line family on which \(z\) is constant, the split never divides a line. There are at most \(A\) lines, by the range of the integer \(z\). For the perpendicular direction there are at most \(2A\) line pieces, allowing for the split. At each pivot let \(r,t\) count the forward neighbors in the two families with the signs just specified. Across both regions each \(r\)-value occurs at most \(A\) times and each \(t\)-value at most \(2A\) times. The first family here is always the one on which \(z\) is constant.

To minimize the sum of the products match the increasing list of \(r\)'s with the decreasing list of \(t\)'s, by interchanging two entries at a time. The increasing list has entry of index \(k\), starting at zero, at least \(\lfloor k/A\rfloor\). The decreasing list has entry at least \(\lfloor(m-1-k)/(2A)\rfloor\). Their products therefore give at least \(T_s(m)/2\).

Apply the same argument after a quarter-turn of the board. This counts the other two sign patterns since a quarter-turn sends \(a\) to \(b\) and \(b\) to \(-a\). It gives another \(T_s(m)/2\), with no overlap. Taking the better estimate for each direction proves (3).

## The leading constant

Along any sequence with \(m\ge c n^{4/3}(\log n)^{-1/3}\), \(c>0\) fixed, restrict to \(s\le Z=n^{1/3}/\log n\). Uniformly \(A=(1+o(1))ns=o(m)\). Removing both floors in the sum for \(T_s\) costs at most \(O(m^2/A)\), so \(T_s=(1+o(1))m^3/(6n^2s^2)\). Also
\[
 \sum_{2\le s\le Z}\frac{\varphi(s)}{s^2}
             =\frac{6}{\pi^2}\log Z+O(1).
\]
This follows on summing \(\varphi(s)/s=\sum_{d\mid s}\mu(d)/d\) and using \(\sum_{d\ge1}\mu(d)/d^2=1/\zeta(2)\). Consequently
\[
       n^2\ge \left(\frac{1}{3\pi^2}+o(1)\right)
                                     \frac{m^3\log n}{n^2}.
\]
This proves (1), including sequences where the normalized sizes approach zero. The [packing argument](square_packing.md) bounds the number of sets at all sizes simultaneously.
