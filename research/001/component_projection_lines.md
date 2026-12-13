# Counting unordered sources for a family of obstructed columns

12 December 2026

Use the [obstructed columns](component_obstructed_sites.md), with the old list \(S\) and the retained set \(F\) fixed. An unordered pair of points of \(S\cap F\) is a **source** if one of its orders bans at least one available row under (1) there. The two possible orders of the pair give two different lines. I count each pair only once, even when both lines are used. I allow all slopes, horizontal gaps and primitive steps in that definition together.

**Lemma.** Suppose \(X\) is a set of \(m=\Theta(h)\) obstructed columns at mutual distances greater than \(h\). Its columns may have different actual colors. Write \(N(X)\) for the number of sources giving a ban somewhere in \(X\). Then
\[
                     N(X)\ \ge\ m+h/2-o(h).                     \tag{1}
\]
The estimate is uniform for \(m/h\) in a compact subinterval of \((0,\infty)\). In particular a family with one source per column, even with \(o(h)\) extra sources, cannot produce the obstruction.

**Corollary.** For the common successful list of the obstruction theorem, if any label has no return, then at least
\[
                       (13/12-o(1))h                            \tag{2}
\]
distinct unordered pairs of \(S\cap F\) must give bans at obstructed columns. Moreover these pairs satisfy a family of weighted bounds in their horizontal gaps, given below. This is only a necessary condition. The available list budget \(h(\log h)^6\) does not contradict it.

## The two projections of one source

Name the lower and upper points \(A=(i,a)\), \(B=(i+r,a+s)\) respectively, with \(s>0\) and \(r\ne0\) signed. All points contributed by this pair lie on one of the two segments
\[
 \begin{aligned}
    (v,y)&=\big(i-(s/r)(u-a),u\big),\\
    (v,y)&=\big(i+r-(s/r)(u-a),u+s\big),
             &&1\le u\le h-s .
 \end{aligned}                                                  \tag{3}
\]
Indeed the translated side is parallel and equal to \(B-A\), and the translating vector is perpendicular to it. Ignoring the color, integrality and distance conditions can only enlarge these segments. Their joint horizontal interval, called \(J\), has length
\[
   |J|=|r|+\frac{s(h-1-s)}{|r|}
        \ \le\ |r|+\frac{(h-1)^2}{4|r|}.                       \tag{4}
\]
The cutoff \(h^{2-\gamma}\) with \(\gamma=10^{-4}\) in the definition of a ban implies
\[
                 1\le |r|\le h^\gamma,\qquad s\ge h^{1-\gamma}
\]
by perpendicularity and the strip height. In particular \(0<r^2/s<1\) for large \(h\). At one fixed \(v\), the two heights in (3) differ by \(s+r^2/s\), which is not integral. Thus a source can give at most one ban at each target column, with both orders counted together.

## Counting the boundary

There is nothing to prove if \(N(X)>m+h\), so assume \(N(X)=O(h)\). Put \(t=h^{1-\sigma}\) for the allowed number of holes per column. Choose integers \(k,b\) with
\[
                     1\ll t\ll k\ll b\ll h
\]
where each ratio of successive quantities tends to zero. For example take \(k=\lceil h^{1-\sigma/2}\rceil,\ b=\lceil h^{1-\sigma/4}\rceil\).

In the first \(k\) rows choose a family of \(\gg k\) disjoint adjacent pairs of ordinary rows of opposite colors. This is possible since the reference color is periodic modulo four with both colors in each period, and there are only \(O((\log h)^2(\log\log h)^2)\) exceptional rows. Do the same in the last \(k\) rows. Select one pair from each family. For each target column use the row of its own actual color in each of the two selected pairs. These are the two horizontal sides of the count, with a possible shift of one row depending on the column.

We can choose the two pairs so that together they miss only \(o(h)\) bans among the \(2m\) requested points, **even using only sources with \(s>k\)**. In fact the number of available rows at a fixed column not banned by any source is less than \(t\). Averaging over either family costs \(O(mt/k)\) missing bans. If \(s\le k\), the portion of each segment in the first \(k\) rows has horizontal extent at most \(k^2\), and the same holds in the last \(k\) rows. Each portion contains at most \(1+k^2/h\) points with abscissas in \(X\). Averaging the possible resulting losses over the disjoint pairs costs at most
\[
              O\big(N(X)(1/k+k/h)\big)=o(h).
\]
This proves the claim. Fix a source for each of the resulting bans on the two sides. A source with \(s>k\) contributes at most once per side. Only the first order in (3) can meet the first \(k\) rows, and only the second order can meet the last \(k\) rows. The horizontal change along either line for a unit change in height is \(s/|r|<h\), so it cannot meet both rows of a selected pair at different members of \(X\).

Choose the leftmost column of the count among the first \(b\) members of \(X\), and the rightmost among the last \(b\). Keep all columns of \(X\) strictly between the two for the horizontal sides, losing only \(O(b)\) points. On each of the two chosen vertical sides request all banned available rows. There are at least \(h/2-o(h)\) on each side by balance, the exceptional row count and the definition of obstruction. Again fix one witness per point.

For a given source the first horizontal side can be met only within \(kh+|r|\) of one endpoint of \(J\), since \(u\) in (3) is then within \(k\) of \(1\). The last side can be met only within \(kh+|r|\) of the other endpoint, since \(u\) is then within \(k\) of \(h-s\). Choose the two vertical sides so that only \(o(h)\) sources have either chosen column within \(2kh\) of either endpoint of their interval \(J\). Independent uniform choices from the two lists of length \(b\) give expected count
\[
                        O(N(X) k/b)=o(h)
\]
because the columns are separated by more than \(h\).

Every other source accounts for at most two of the requested bans. If it contributes on the horizontal side near the left endpoint of its \(J\), that point is strictly between the chosen columns. The left column must then be outside \(J\), since it is farther than \(2kh\) from that endpoint. This precludes any contribution on the left vertical side. The other horizontal side likewise precludes the right vertical side, with the roles of the two horizontal sides reversed for the other sign of \(r\). With no horizontal contribution there are at most the two vertical contributions. The \(o(h)\) exceptional sources each account for at most four points. Hence
\[
                         2m+h-o(h)\le 2N(X)+o(h).
\]
This proves (1). Counting both lines of every source separately in a real box would lose a factor of two here.

## Separated intervals and the horizontal gaps

Let \(I\) be the middle interval of the obstruction theorem, of length \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). If a label has no return, then all but \(o(h^2)\) positions of \(I\) lie within \(h+h^{0.13}\) of an obstructed column. Indeed a retained horizontal blocker of the proposed position is at most \(h\) away. Use the actual set of such obstructed columns, including those just outside \(I\).

On a subinterval of length \(\ell=\Theta(h^2)\) in \(I\), trim \(2h\) from each end and consider the remaining positions with this coverage. They are covered by the obstructed columns inside the untrimmed subinterval. A greedy selection of centers in increasing order, always taking the next one at distance greater than \(h\) from the previous one, gives at least
\[
                   \frac{\ell}{3h}-o(h)
\]
members of \(X\). Every center lies between one selected center and that center plus \(h\). Hence their intervals of coverage have union of length at most \(3h+2h^{0.13}+O(1)\) per selected center, proving the claim.

Take two outer subintervals separated by \((h-1)^2/4+2h\) and of equal lengths up to rounding. Their combined length is \(h^2/4+O(h)\). Each has a separated selection of order \(h\) as just proved. No source can reach both subintervals by (4). Applying (1) separately gives (2).

More generally take \(d\) fixed subintervals each of length \(\Theta(h^2)\), of combined length \(\ell\), separated by gaps at least \(g=\Theta(h^2)\). Let \(\mathcal S\) consist of the sources giving a ban at any of the chosen obstructed columns. Since meeting \(j\) of these subintervals requires a horizontal extent of at least \((j-1)g\), we obtain
\[
  \sum_{P\in\mathcal S}
      \min\left\{d,1+\left\lfloor
          \frac{|r_P|+s_P(h-1-s_P)/|r_P|}{g}
                  \right\rfloor\right\}
       \ \ge\ \frac{dh}{2}+\frac{\ell}{3h}-o(h).              \tag{5}
\]
One can take any fixed \(d\) and any such placement inside \(I\). In particular, if every source has \(|r|\ge R\) for a fixed positive integer \(R\), take \(2R\) equal subintervals up to rounding and gaps \((h-1)^2/(4R)+2h\). Then (4) makes every weight one, and the lower bound in (5) is \((R+1/(12R)-o(1))h\). No assumption on common primitive steps is needed.
