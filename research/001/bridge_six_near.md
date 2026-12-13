# Six-point tests near the cut

12 December 2026

I use [the moving cut argument](bridge_cut_dispersion.md) and the elementary rich-point estimate in [the mixed extension](bridge_long_mixed.md). The result here is for the first \(h^{3/4}\) future columns. The other future columns are still needed for a full bridge.

## Merging at a target row

In the same independent experiment consider legal words, in particular words in which no two tilted rectangles with three retained black points can have the same completion point \(W\), and there is no hidden rectangle. This geometric requirement need only hold for rectangles in the board. Take cuts at distance at least \(10h^2\) from both ends so all tests used below fit horizontally. Restrict all rectangles to the row strip. For a cut \(x\) let
\[
  Z'_{xv}=\frac3h\sum_y\min\left(1,
       \sum_{E\text{ prescribing }(v,y)}(3/h)^{s(E)-1}\right).
\]
Here the inner sum is over distinct future prescriptions of crossing six-point tests matching the actual past, counting a prescription only once even if many witnesses exist. Each consists of the three private vertices of each of two tilted rectangles meeting at \(W\), all six private columns distinct. The variable \(s(E)\) counts private points in the future. We may impose further necessary conditions or use all such configurations. In the latter convention discard coincidences of private points with \(W\). A tilted rectangle has span at most \(2h^2\) by perpendicularity.

The cap has a simultaneous interpretation. At every future column, forbid individually the rows whose inner sum reaches one. Delete all tests involving any such prescription. The remaining upper bound on the local load, including the new unary bans, at each site is at most \(Z'_{xv}\), for any independent future law with atom probabilities at most \(3/h\).

**Proposition.** Fix \(\eta>0\). The probability that a sampled word is legal and at least \(nh^{-0.0002}\) eligible cuts have some \(x\le v\le x+h^{3/4}\) with \(Z'_{xv}>\eta\) is at most
\[
                     \exp(-n h^{-1+0.0001})
\]
for all sufficiently large heights. This is a joint probability under the independent product measure.

## Expansion

Use the same \(m,k,S\) as in the moving cut proof, with \(5k\) in place of \(3k\) in pin budgets. Discard branches whose pins have no legal completion. This preserves the pointwise expansion on the event in question. I call pins from \(S\) old and those exposed in the current moment fresh. We can ignore all pinned letters in the future of the current cut when bounding its load. I continue to suppress factors \(h^{o(1)}\).

For a factor at \(v\), call the rectangle using \(v\) the second rectangle and the other one the first. Each unpinned private point contributes \(3/h\) including \(v\), since a newly prescribed past row costs at most this much and a future prescription carries this numerical weight. The cap can be split among classes using subadditivity of \(z\mapsto\min(1,z)\). There are two useful savings.

* For the second rectangle with both other points pinned and \(W\) specified, repeated witnesses for the same target row need only be counted once. When using this saving, enlarge the sum by allowing every first rectangle at \(W\) regardless of its intersections with the prescribed second pair, with independent factors for all unpinned points. The first-rectangle expression is the same for every copy.
* With both other points on the second rectangle pinned, one can instead charge \(3/h\) per possible target row, dropping all conditions on the first rectangle.

For the first saving, for each first rectangle whose past points match and each possible target row, count at most one compatible witness with both second pins already exposed. Dropping compatibility can only increase this upper bound. The choice does not inspect any unexposed letter. For all remaining classes use the ordinary union sum. These are nonnegative pointwise majorants and can be expanded adaptively as in the first note.

For a given \(W\) write \(A_i(W)\) for the number of first rectangles with \(i\) pinned private points, multiplied by \(h^{i-3}\). We can overcount by prescribing which \(i\) points must be pinned without checking whether others are also pinned. Constants from powers of three are harmless. In particular \(A_3(W)\le1\) using legality. Write \(A=\sum_i A_i\).

Use \(D=h^{1+\alpha}\) for a dyadic length with span in \([D,2D)\) above \(h^{1.02}\), so \(0.02-o(1)\le\alpha\le1+o(1)\). Call smaller spans short. In a long rectangle the short leg has horizontal length at most \(J=O(h^{1-\alpha})\) because the two horizontal leg lengths have product at most \(h^2\). Thus there are two close pairs. Write \(M=O(h^{\alpha+0.002})\) for the number of pins within \(10D\) of the cut. Also \(K=O(h^{1.002})\) bounds the total number of pins in range of the tests. Constants in radii do not matter since the initial occupancy exclusions can be used with radius \(100D\) instead of \(10D\).

## Lines and a few further cut exclusions

I use two observations on long rectangles with a pinned far pair. If a near endpoint \(P\) is given, the possible far pairs put \(P\) on lines perpendicular to the far pair and passing through one of its endpoints. The other near endpoint is \(P\) plus an oriented far difference. With this horizontal difference fixed, distinct target heights give different slopes. With the gap unspecified, a line can support more than one shift. For each shift retain only one copy per line. The multiplicity at one line is at most \(O(\min(M,J))\) for old far pairs. Indeed a shift determines an integral horizontal gap and the slope is fixed. Alternatively the far pin off the line determines the shift by orthogonal projection. Thus the total number of line-shift pairs is
\[
           O(M\min(M,J))\le h^{\nu+0.004+o(1)},
        \qquad \nu=\min(2\alpha,1).
\]

For each scale partition cuts into intervals of length \(D\). For intervals containing an initially available cut, all relevant old pins lie within the enlarged occupancy radius of such a cut. Work separately in each interval, using its set of old pins. If \(N\) is the number of line-shift pairs and multiplicity is at most \(\lambda\), the number of points on at least \(R\) such pairs is
\[
          O\big((N/R+N^2\lambda/R^3)h^{o(1)}\big)             \tag{1}
\]
provided \(R/\lambda\) exceeds a positive power of \(h\). Indeed split multiplicities dyadically. At some multiplicity \(b\) up to a factor two, at least \(R/(O(b\log h))\) distinct lines pass through the point among at most \(N/b\) lines. Apply the rich-point estimate there. When no multiplicities are present the same estimate has \(\lambda=1\).

Apply this first to the following two neighborhoods. For each relevant \(P\) within \(O(h^d)\) of the cut exclude cuts whenever there are at least \(h^p\) line-shift pairs through \(P\), using
\[
                    (d,p)=(1.02,0.80),\quad (0.75,0.62).
\]
For the second pair of parameters we only need \(\alpha\ge0.27\). The first and second terms of (1) cost fractions of cuts bounded, up to \(h^{o(1)}\), by \(h\) raised respectively to
\[
 d-1-\alpha+\nu+0.004-p,\qquad
 d-1-\alpha+2\nu+\min(\alpha,1-\alpha)+0.010-3p .
\]
The maxima occur at \(\alpha=1/2\) and are smaller than \(-0.09\) for both choices. If a far pin is fresh there are already at most \(O(k\min(M,J))\) candidate pairs using it, with no exclusion.

For the second rectangle at scale \(D=h^{1+\beta}\) with \(\beta\ge0.45\), and each fixed nonzero signed horizontal gap at most \(J\), there are at most \(O(M)\) lines for a near endpoint since the two far columns determine one another. Discard cuts with any point within \(O(h^{0.75})\) of the cut on at least \(h^{0.33}\) such distinct lines. Summing over gaps costs fractions with exponents
\[
                    0.75-\beta+0.002-0.33,\qquad
                    0.75+0.004-0.99.
\]
Both are at most \(-0.028\) up to \(o(1)\). A fresh far pin allows just \(O(k)\) pairs at fixed gap.

One further exclusion concerns a second rectangle whose near pair is the future point at \(v\) and a pinned past point \(P\), with the other pinned past point \(Q\) far away. When \(\beta\ge0.9\), fix \(r=v-P_x\le J\). For any candidate vertical change \(s\) along this short edge, the point \(P\) lies on a line perpendicular to \((r,s)\) through \(Q\) or \(Q-(r,s)\). Allow every old \(Q\) and every \(s\), giving at most \(O(Mh)\) lines. Distinct target heights require distinct slopes. Discard cuts with \(P\) on at least \(h^{0.99}\) of these lines. The charge per point is \(r\) cuts, and there are \(O(J)\) gaps, so the discarded fraction is
\[
               \ll \frac{J^2}{D}
                  \left(\frac{Mh}{h^{0.99}}+
                        \frac{M^2h^2}{h^{2.97}}\right)h^{o(1)}
                  \ll h^{-0.66+o(1)} .
\]
All exclusions depend only on old pins. All together they cost \(o(nh^{-0.0002})\) cuts.

## Bounds for the first rectangle near the cut

Call \(W\) local when \(|W_x-x|\le C h^{1.02}\) for a sufficiently large absolute constant \(C\). The number of local pins is \(O(h^{0.022})\), also with bounded enlargements. We have
\[
  A_0\ll h^{-1},\qquad A_1(W)\ll h^{-0.97},\qquad
       \sum_{W_y} A_2(W_x,W_y)\ll h^{0.024},\qquad
       \sum_{W\ {\rm local}} A_3(W)\ll h^{0.822}.              \tag{2}
\]
All these and the following bounds allow factors \(h^{o(1)}\).

The shape count gives \(A_0\). For \(A_1\) a short rectangle costs at most \(h\) choices per local pin before normalization, by a known leg or diagonal. For a long one the same works for a close pin. With a far pin the count per pin is \(O(J)\) up to divisor factors, since for a long known leg the perpendicular vertical step is at least of order \(D/h\), and a known diagonal gives only divisor factors. Thus \(M J/h^2\ll h^{-0.998}\). For \(A_2\), given two vertices and the column of a third there are at most \(h^{o(1)}\) choices. With one local pin there are at most \(O(h^{0.022}K)\) pairs. With two far pins they are a short edge in a long rectangle, giving \(O(M J)\) choices. The occupancy estimates for a local center apply with enlarged constants since a long span has \(D>h^{1.02}/2\).

Short rectangles contribute \(O(h^{0.066})\) triples for \(A_3\). For a long one, \(W\) has one near pinned partner \(P\) among the \(O(h^{0.022})\) local pins. Use (1) with \(p=0.80\) to count possible shifts from \(P\), each giving a single \(W\). This proves (2). If instead \(|W_x-x|\le C h^{0.75}\), we have the stronger bound
\[
                      \sum_W A_3(W)\ll h^{0.62}.                \tag{3}
\]
For \(\alpha<0.27\) use \(O(h^{0.022}M^2)\ll h^{0.566}\). Otherwise \(P\) lies within \(O(h^{0.75})\) of the cut and must be fresh, so use (1) with \(p=0.62\) and \(O(k)\) choices of \(P\).

## The second rectangle with local \(W\)

Let \(j\) be the number of pinned private letters in the second rectangle. With \(j=0\), there are \(O(h^2)\) shapes, each fixing \(W_x\) since \(v\) is specified. Summing (2) and paying \(h^{-3}\) gives a saving of at least \(h^{-0.17}\). With \(j=1\) and a short span there are \(O(h^{0.022})\) possible pins and \(O(h^{1.02})\) possible \(W_x\). Two specified columns and the column of a third determine the two horizontal leg increments by the parallelogram identity. Their nonzero product determines the vertical changes up to divisors, and the pin fixes the translation. Thus each pair of choices gives only \(h^{o(1)}\) possibilities. For a long span when the pin is near \(v\), the same argument works. When the pin is far from \(v\), the two columns differ by order \(D\). The short horizontal leg has \(O(J)\) choices and fixes the long one up to roles. Thus there are \(O(MJ)\) possibilities. In each case use \(A(W)\ll h^{0.024}\) by (2) and pay \(h^{-2}\).

With \(j=2\) and a short span there are \(O(h^{0.044})\) pin pairs and at most divisor factors per pair. With a long span and one pin near \(v\), apply the argument for a far \(W\) with \(j=2\) below, which works regardless of the location of \(W\). Otherwise both pins are far. At \(\beta<0.45\) use \(O(M^2)\ll h^{0.904}\) pairs and \(A(W)\ll h^{0.024}\). At \(\beta\ge0.45\), \(W_x\) is within \(O(h^{0.55})\) of \(v\) and \(W\) lies in the smaller region of (3). For any fixed \(W\), the gap \(v-W_x\) is fixed and nonzero. By the rich-line exclusion at this gap there are \(O(h^{0.33})\) distinct target heights for the second rectangle. Use the first merging rule. By (2) and (3), the contribution is at most
\[
                  h^{-1} O(h^{0.33})
                        O(h^{0.55+0.024}+h^{0.62})
                  \ll h^{-0.05}.
\]

## The second rectangle with nonlocal \(W\)

Here the second span is long, \(W\) and \(v\) are at opposite ends and \(|W_x-v|\asymp D\). For \(j=0\) at fixed \(W\) there are \(O(J)\) shapes up to divisor factors, by choosing the short horizontal leg. We have
\[
            \sum_W(A_1(W)+A_2(W)+A_3(W))\ll h^{2.004}.
\]
Indeed \(A_1\) sums to \(O(K)\) from the shape count. The total for \(A_2\) is \(O(K^2)\) after the factor \(h^{-1}\) since each pinned pair lies in \(O(h)\) rectangles. For \(A_3\) some pair of pins is a diagonal. The \(A_0\) term is \(O(h^{-1})\) after summing over all second shapes and translations and multiplying by \(h^{-3}\). The other terms cost \(O(Jh^{2.004-3})\ll h^{-0.016}\).

For \(j=1\), split \(A_2=A_2^d+A_2^o\) according to whether one pin is diagonally opposite \(W\) or the pins are opposite one another. We have
\[
           \sup A_2^d\ll K/h,\quad
           \sum_W A_2^o\ll K^2/h,\quad
           \sup A_1\ll K/h.
\]
These follow from the diagonal bound and the one-leg bound. For \(A_2^o\) the number of second rectangles per \(W\) with one pinned letter is \(O(J)\) up to divisor factors, since the two specified columns fix all but the short horizontal leg. After paying \(h^{-2}\) the contribution is \(O(h^{-0.016})\).

For all remaining first-rectangle terms with \(j=1\), if the second pin is far from \(v\), use \(O(MJ)\) second rectangles, just as in the local case. The supremum of the remaining first-rectangle weight is \(O(h^{0.002})\), using \(A_3\le1\). Otherwise the pin lies between \(v-J\) and the cut and is fresh. Per pin and \(W_x\) there are at most \(h^{o(1)}\) second rectangles, by the three-column argument. Thus sum the first weights on a set \(\mathcal W\) containing at most \(h^{o(1)}\) points per column, allowing boundedly many roles. The \(A_0\) term costs \(O(h)\) before paying \(h^{-2}\), since there are \(O(h^2)\) columns in range. The \(A_1\) term costs \(O(K)\).

For \(A_2^d\) and \(A_3\) from long first rectangles of scale \(D'\) write \(J'=O(h^2/D')\). If \(W\) has a close pin, the number of abscissas under consideration is \(O(K J')\). The weights are at most \(O(h^{0.002})\) at each point. Otherwise the two first pins are far and their columns differ by at most \(J'\), so summing \(A_2^d\) even over all \(W\) costs \(O(K J')\) by the pair bound before normalization. Three first pins necessarily include a close one. Thus for long first rectangles the cost is at most \(O(h^{1.984})\) before paying \(h^{-2}\).

For short first rectangles group \(W_x\) into intervals of length \(\lceil h^{1.02}\rceil\), and let \(B\) count the pins inside the interval enlarged by this length on both sides. Then \(\sum B\ll K\). Each point in \(\mathcal W\) has \(A_2^d\ll B/h\) from short first rectangles, giving \(O(K h^{0.02})\) overall. The corresponding \(A_3\) sum in one interval is bounded both by \(O(B^3)\) and by \(O(h^{1.02})\) up to divisor factors, the latter by legality and the sparseness of \(\mathcal W\). Interpolation gives \(O(Bh^{0.68})\), again sufficient.

Finally take \(j=2\) with a near pin \(P\) and a far pin \(Q\). This includes the deferred case with local \(W\). The near pin must be fresh since \(v-P_x\le J\). Use the second merging rule and count only target heights. At \(\beta<0.9\) there are \(O(kM)\) pin pairs with divisor factors per pair. At \(\beta\ge0.9\) the last rich-line exclusion gives \(O(k h^{0.99})\) target heights with \(Q\) old and there are \(O(k^2)\) pairs with \(Q\) fresh. The cost after paying \(h^{-1}\) is \(O(h^{-0.01})\) up to divisor factors.

This proves a uniform bound of \(h^{-0.003}\) on the cost of a factor, including the scale sums and constants. The iteration in the first note now proves the proposition.

## What the horizon leaves out

The proof uses the proximity of \(v\) to the cut in the exclusions for \(W\) and its near partners. If \(v\) is far in the future and \(W\) is near \(v\), a collection of past pairs can put many lines through one \(W\), and that same point could matter at many successive cuts. A separate argument is needed to handle such positions and to control tests involving owners.
