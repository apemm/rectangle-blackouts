# Transferring axis constructions to rectangular blackouts

Write \(z(h,m)\) for the largest number of edges in a bipartite graph with parts of sizes \(h,m\) and no cycle of length four or six. This is the axis optimum for \(h,m\ge4\) by the [axis criterion](../../papers/extremal/sections/sec2_prelim.tex). The number of points in a blackout including tilted rectangles is at most \(z(h,m)\). We ask how much of an axis construction we can retain.

Throughout \(4\le h\le m\le h^2\). Put
\[
 L=\log(2h),\quad r=m/h,\quad A=L(1+\log r),\qquad
 G=A(1+A/r)\ll L^2 .
\]
The last inequality follows from \(r\le h\) and \((1+\log r)^2/r=O(1)\).

**Theorem.** We have
\[
 f(h,m)\gg m\min\left\{\frac{z(h,m)}m,
                      \left(\frac{h^2}{mG}\right)^{1/5}\right\}.
                                                               \tag{1}
\]
If along a sequence of grids
\[
                    \left(\frac{z(h,m)}m\right)^5
                                 \frac{mG}{h^2}\longrightarrow0,
\]
then \(f(h,m)\sim z(h,m)\).

Two explicit lower bounds will follow. Uniformly for \(h\le m\le h^2\),
\[
       f(h,m)\gg m\exp\left(\frac{\log^2(h^2/m)}{16\log h}\right).
                                                               \tag{2}
\]
For \(h\le m\le h^{3/2}\) we also get
\[
                       f(h,m)\gg m\left(\frac{h^2}{mG}\right)^{1/5}.
                                                               \tag{3}
\]
In particular a fixed polynomial distance below the quadratic scale gives a polynomial factor over \(m\). The use of (1) is that it keeps the axis constraints out of the geometric deletion cost in long rectangles.

## Which supports must we remove?

We use the [segment characterization](segment_class_optimization.md). In a graph without four- or six-cycles the axis rectangles already have distinct presentations. We may additionally forbid every completely black rectangle. For a comparison involving a tilted rectangle, two different rectangles can share at most two points.

* A disjoint pair cannot collide once completely black rectangles are forbidden.
* If they share two points, the four nonshared points must be black. When the common segment is a side of both rectangles or a diagonal of both, the four points themselves make a rectangle. The remaining comparisons have a shared segment which is a side in one rectangle and a diagonal in the other.
* If they share one point the other six points must be black. It suffices to forbid these six-point sets.

All the resulting exclusions require only the indicated points to be black. Deleting a black point cannot create a new occurrence. Write \(N_4\) for the number of rectangles and mixed four-point supports, \(N_6\) for the number of six-point supports with at least one tilted rectangle. We claim
\[
         N_4\ll m^2h^2 L+mh^{3+o(1)},\qquad
         N_6\ll m^2h^4 G .                                     \tag{4}
\]

At each grid point there are at most \(hm\) axis rectangles through it. Count the tilted ones using primitive directions \((u,v)\), \((-v,u)\) with \(1\le v\le u\le h\), up to boundedly many choices of signs and order. We may drop coprimality in the count. For the first leg there are at most \(\min(h/v,m/u)\) choices of positive multiplier, for the other at most \(h/u\). Thus at most
\[
   O\left(h^2\sum_{u\le h}\frac1u
           \sum_{v\le u}\frac1v\min(1,rv/u)\right)=O(h^2 A)
\]
tilted rectangles use the point. Split the inner sum at \(u/r\) to see the estimate. Choosing the common point and the rectangles proves
\(N_6\ll hm\,h^2A(hm+h^2 A)=m^2h^4G\).

For a mixed comparison with tilted shared side, choose the tilted rectangle and shared side first. The diagonal alternatives have fixed midpoint and length. Their number is at most \(h^{o(1)}\) uniformly, by the divisor bound on representations of the squared length as two squares, since it is at most \(m^2+h^2\le 2h^4\). This accounts for \(mh^{3+o(1)}\) choices.

For an axis side of length \(d\), write \(r_2(d^2)\) for the number of signed ordered representations of \(d^2\) as a sum of two squares. We have \(\sum_{d\le X} r_2(d^2)\ll X\log(2X)\). Indeed the axis representations contribute \(O(X)\). Apart from signs and order a primitive Pythagorean triple has hypotenuse \(i^2+j^2\), allowing at most \(X/(i^2+j^2)\) dilates. Sum by \(\max(i,j)\). There are at most \(hm\) placements of the shared segment for each length. A vertical one permits at most \(m\) opposite sides, a horizontal one at most \(h\). Thus the two sums together give \(O(m^2 h^2 L)\). The count of rectangles themselves follows from the bounds through a point. This proves (4).

## Relabeling a graph with large degrees

Start with any \(E\) edges of a graph attaining \(z\), where \(m\le E\le z\), and write \(t=E/m\). Choose \(K\ge1\). Split a row vertex of high degree into vertices of degrees at most \(\lceil K E/h\rceil\), partitioning its incident edges into as few groups as possible. Keep the isolated vertices. Do the same with the columns at degree \(\lceil K E/m\rceil\). The resulting numbers of rows and columns are at most \((1+1/K)h,(1+1/K)m\). Indeed a vertex of degree \(d\) costs at most \(d/\lceil K E/h\rceil\) extra vertices on the row side, and the column calculation is the same. There are still \(E\) edges. A short cycle in the split graph would project to a closed trail of distinct edges containing a cycle of at most the same length in the original graph. Thus the split graph still passes the axis test.

Map the \(h\) row labels and the \(m\) column labels to the corresponding vertex sets by two independent uniformly random injections. Put a black point at each edge seen by these injections. Its expected total size is at least \(E(1+1/K)^{-2}\).

For any prescribed \(j\le6\) different points, the chance they are all black is
\[
                              O((Kt/h)^j).                     \tag{5}
\]
If their incidence graph contains a cycle the probability is zero. Otherwise root each tree and reveal the labels in parent-before-child order. After the parent is mapped, at most \(\lceil KE/h\rceil\) choices are available to a neighboring column and \(\lceil KE/m\rceil\) to a neighboring row. There are still at least \(m-6\) or \(h-6\) unused vertices in the appropriate part for large \(h\). Thus each of the \(j\) tree edges contributes a conditional factor \(O(Kt/h)\), even when a row or column occurs several times in the prescribed support.

By (4) and (5), deleting one point per surviving obstruction gives
\[
 \frac{f(h,m)}{mt}\ge(1+1/K)^{-2}
    -O\left(K^4t^3\left(\frac{mL}{h^2}+h^{-1+o(1)}\right)
               +K^6t^5\frac{mG}{h^2}\right).                   \tag{6}
\]
The expectation of the original size minus the number of obstructions suffices, so no lower tail estimate on the size is needed.

For (1) take \(K=2\) and \(t\) a sufficiently small constant times the minimum on the right there, rounding \(E=mt\) down. If this would make \(t<1\), use the single black row of size \(m\) instead. This row is valid since it contains no noncollinear triple and cannot supply a nonparallel mixed pair. Otherwise \(t\le h^{1/5}\), so \(t^3h^{-1+o(1)}=o(1)\). Also \(L\le G\) and \(t\ge1\), which bound the term \(t^3mL/h^2\) by \(t^5mG/h^2\). This proves (1) for large heights and we can adjust constants for the remaining finite range. For the asymptotic assertion use \(E=z\). The same errors tend to zero at \(K=1\) under its hypothesis. Take \(K\to\infty\) sufficiently slowly in (6) and use \(f\le z\).

## Two families of axis graphs

In both constructions a column \((b,d)\) contains the \(t\) rows
\[
                           (i,b+i d),\quad i\in I,\quad |I|=t .
\]
Two different columns can agree at most once. On a six-cycle the three columns meet at three distinct indices \(i,j,k\). Subtracting their intersection equations gives
\[
              (i-k)d_1+(j-i)d_2+(k-j)d_3=0 .                  \tag{7}
\]
The directions are distinct since columns of the same direction cannot meet. We construct directions avoiding (7).

**A quadratic surface.** Take an odd prime \(p\asymp\max(h^{1/4},m^{1/5})\) at least that maximum. Work in \(\mathbb F_p^3\). Choose \(b\) arbitrarily and let \(d\) run through
\[
            (v,w,v^2-\lambda w^2),\quad v,w\in\mathbb F_p ,
\]
where \(\lambda\) is a nonsquare. This set has no three collinear points. A line with constant first two coordinates meets it at most once. On every other line the quadratic term in the parameter is nonzero since \(v^2-\lambda w^2\) vanishes only at the origin. Thus (7) cannot hold for three different indices in \(\mathbb F_p\).

There are \(p^5\ge m\) columns. Use any \(m\) of them, and take \(t=\lfloor h/p^3\rfloor\le p\) indices. This costs at most \(h\) rows. If \(h/p^3<2\) we may use the single row bound. Consequently
\[
                 z(h,m)/m\gg\min(h^{1/4},h/m^{3/5}).
\]
For \(m\le h^{3/2}\) both entries dominate \((h^2/m)^{1/5}\), so (1) proves (3). The estimate for \(z\) also gives information just beyond that range.

**A sphere of integers.** Write \(H=\log h\), \(D=\log(h^2/m)\in[0,H]\). If \(D\le C\sqrt H\) for a sufficiently large fixed \(C\), the right side of (2) is \(O_C(m)\). Otherwise choose
\[
 k=\lceil4H/D\rceil,\qquad t=\lfloor\exp(D^2/(16H))\rfloor,
 \qquad N=\lfloor h/t\rfloor,\qquad X=\lfloor N/(2t)\rfloor.
\]
Use rows \((i,y)\) with \(0\le i<t,\ 0\le y<N\), and integers \(0\le b<\lfloor N/2\rfloor,\ 0\le d<X\). These conditions keep all the indicated rows in range.

Put \(w=\lfloor X^{1/k}/t\rfloor\). Use \(k\)-digit numbers in base \(t w\) whose digits belong to \([0,w-1]\). All these numbers are less than or equal to \(X-1\). Some fixed squared Euclidean norm of the digit vector occurs at least \(w^{k-2}/k\) times, by counting its at most \(k(w-1)^2+1\) possible values. Use these numbers as directions. In (7) one direction is a strict weighted mean of the others, with positive integer weights adding to at most \(t-1\). Multiplying out gives no carries on either side in base \(tw\). The same weighted mean holds for the digit vectors, impossible for three distinct points of a sphere by strict convexity.

We check the sizes, including when \(D/H\) tends to zero. We have \(\log X\ge H-2\log t-O(1)\), \(k\le5H/D\) and \(\log t\le D/16\). Thus \((\log X)/k-\log t\gg D\), and \(w\ge X^{1/k}/(2t)\) for large heights. The logarithm of the number of available columns is at least
\[
 \log\lfloor N/2\rfloor+(k-2)\log w-\log k
 \ \ge\ 2H-\frac{2H}{k}-(k+1-4/k)\log t-O(k).
\]
Here \(2H/k\le D/2\) and
\[
 (k+1)\log t\le(4H/D+2)D^2/(16H)\le 3D/8 .
\]
The remaining \(O(k)\) is at most \(D/8\) for sufficiently large \(C\) since \(k\le5H/D\) and \(D>C\sqrt H\). There are therefore at least \(\exp(2H-D)=m\) columns, and \(z\ge mt\). Finally
\[
                 t^5\,mG/h^2\le G\exp(-11D/16)=o(1)
\]
in this range. Applying (1) proves (2).

## Where the density question reduces to the axis problem

For a fixed integer \(t\ge3\) let \(R_t(h)\) be the maximum number of \(t\)-subsets of \(h\) vertices such that two subsets meet in at most one vertex and no three subsets meet pairwise at three distinct vertices. This is a linear hypergraph without a Berge triangle. Its incidence graph has girth at least eight. If \(m=o(h^2/\log^2 h)\), then
\[
 \frac{f(h,m)}{m}\longrightarrow\infty
 \quad\Longleftrightarrow\quad
 \frac{z(h,m)}m\longrightarrow\infty
 \quad\Longleftrightarrow\quad
 m=o(R_t(h))\ \text{for every fixed }t\ge3 .                    \tag{8}
\]
The first equivalence follows from (1). For the second, split each column of size \(b\) into \(\lfloor b/t\rfloor\) disjoint sets of size \(t\), discarding the leftover vertices of that column. These sets satisfy the two restrictions by the same cycle projection as before. Hence \(R_t(h)\ge z(h,m)/t-m\). Conversely whenever \(R_t(h)\ge m\), using any \(m\) sets as columns gives \(z\ge mt\).

The weaker hypothesis \(m=o(h^2)\) alone cannot imply divergence. In every axis-valid board the large columns satisfy
\[
                   \sum_x (b_x-2)_+\le 3 R_3(h)=o(h^2).         \tag{9}
\]
Indeed \((b-2)_+\le3\lfloor b/3\rfloor\) for every column and the triples just constructed form a linear hypergraph with no three edges on six vertices. The last estimate is the Ruzsa–Szemerédi theorem, as stated in the introduction of [Fox, A new proof of the graph removal lemma](https://annals.math.princeton.edu/wp-content/uploads/annals-v174-n1-p17-p.pdf). For example take \(m=\lceil h\sqrt{1+R_3(h)}\rceil\). Then \(m=o(h^2)\) but \(f(h,m)\le2m+o(m)\).

There are two further consequences. Let \(f_{\le2}(h,m)\) require every column to have at most two black points, retaining all geometric tests. Deleting the excess in (9) gives
\[
              0\le f(h,m)-f_{\le2}(h,m)\le 3R_3(h)
\]
at every width, so the two optima are asymptotic whenever \(R_3(h)=o(m)\), including \(m\asymp h^2\). This accounts for empty and singleton columns as well. Also, a lower bound \(f(h,m)\ge(2+\delta)m\) for any fixed \(\delta>0\) at \(m\asymp h^2/(\log h)^C\) would imply \(R_3(h)\gg_\delta h^2/(\log h)^C\). The digit argument here gives no such conclusion. The transfer does not determine the exact optimum for arbitrary widths or show how often each geometric arrangement occurs.
