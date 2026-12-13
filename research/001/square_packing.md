# How many blackouts can a square have?

Let \(V_k\) count valid labeled sets of \(k\) black points in the \(n\times n\) square, including the empty set for \(k=0\). Write
\[
              L=\log n,\qquad U=n^{4/3}L^{-1/3}.
\]

**Theorem.** For \(n\ge4\),
\[
                          \sum_k V_k\le 2^{O(U)}.                  \tag{1}
\]
The whole polynomial \(\sum V_k x^k\), hence the size and multiplicity of its top term, can be computed deterministically in \(2^{O(U)}\) bit operations and polynomial space. The time bound applies to a direct recursion with no construction of containers.

A size bound \(O(U)\) by itself gives only \(2^{O(U\log n)}\) choices of points. Even the [bound of Morris and Saxton for all graphs avoiding a six-cycle](https://arxiv.org/pdf/1309.2927#page=2) would give \(2^{O(n^{4/3})}\). The gain in (1) comes from pairing right triangles across many directions, allowing both four- and six-point obstructions. The lower bound on the size from [sparse sets](square_counts.md) is at a smaller scale. I do not know whether (1) has the right order in the exponent.

## The pairing argument

Take any set \(S\) of \(M=K U\) available points, with \(K_*\le K\le n^{1/50}\). The lower cutoff \(K_*\) is an absolute constant chosen last. The available points need not give a valid blackout. Put
\[
              R=(M/n)^2 L,\qquad \tau=A K^{-3/2}.
\]
Here \(A\) is a sufficiently large absolute constant. I will construct a multihypergraph on \(S\), of a single rank \(r=4\) or \(6\), in which every valid subset is independent and
\[
               |H|\gg MR,\qquad \Delta_j(H)\ll R\tau^{j-1}
                              \quad(1\le j\le r).                \tag{2}
\]
Degrees count multiplicities, and \(\Delta_j\) is the maximum for a prescribed set of \(j\) vertices. The constants can be taken independently of \(A,K_*\) once \(A\) is large enough and \(\tau<1\).

Partition the board into four axis-parallel parts by halving each coordinate. Rotate each part with its board so the part is in the upper left. Use all primitive directions
\[
              a=(i,j),\quad b=(-j,i),\quad i,j>0,\quad
              s=i+j\le n^{1/10}.
\]
On each \(a\)-line of the part list its available points in order of increasing coordinate along \(a\), and do likewise for \(b\). At a pivot take any of the next \(d_s=\lfloor M/(100ns)\rfloor\) points on the first list, and independently any of the next \(d_s\) on the second, whenever they exist. The resulting triple has a completion in the square. In fact, writing the ends as \(P+x,P+y\), the displacement \(x\) has positive coordinates. So \(P+x+y\) is coordinatewise at least \(P+y\), and its coordinates are at most \(2\lceil n/2\rceil-1\) in one-based notation. No condition is imposed on the completion's membership in \(S\).

There are at most \(ns\) lines of either direction in each part, by the range of the integer perpendicular coordinate. Thus at most \(8nsd_s\) pivots fail to have both lists of successors full. Each point is also a successor of at most \(d_s\) earlier pivots on either list. All triples are distinct, since a right triangle determines its pivot, the part and the two directions. With \(\mathcal T\) the family so obtained,
\[
       |\mathcal T|\gg MR,\qquad \Delta_1(\mathcal T)\ll R,\qquad
       \Delta_2(\mathcal T)\ll M/n+n^{1/5}.                     \tag{3}
\]
Indeed \(\sum_s\varphi(s)d_s^2\asymp R\), with \(s\ge2\), by the harmonic sum of primitive directions. For the pair bound, if one point is the pivot, the other fixes the directions. If both are ends, each direction gives at most two intersections of the relevant lines. There are \(O(n^{1/5})\) directions. This last argument avoids a divisor estimate.

Group the triples by completion \(w\). Within a group any two distinct triples share at most one point, since three common corners determine a rectangle. If they are disjoint, their union gives a forbidden six-set. If they share a point, deleting that point from both leaves a forbidden four-set. In either case the output is exactly the symmetric difference of two rectangles. This is why it suffices to forbid the output even when the completion or another shared point is itself black.

Start with all triples unused and no outputs. Mark a pair of points as soon as it belongs to at least \(R\tau\) outputs. While possible take two unused triples in one group whose output contains no marked pair. Add the output, then retire both triples. Break ties in any fixed order. By (3) each point is in \(O(R)\) outputs, so has at most \(B=O(1/\tau)\) marked partners. The accumulated pair degrees are at most \(\lceil R\tau\rceil\).

At termination discard unused triples which themselves contain a marked pair. Even if counted in the original family, these cost
\[
       O\big(M B (M/n+n^{1/5})\big)=o(MR),
\]
uniformly for \(K\le n^{1/50}\). Consider the remaining triples through a fixed completion.

* If some point belongs to more than \(2B+1\) triples, their remaining two-point sets are disjoint. Choose one of these sets. At most \(2B\) others meet the marked partners of its two points. This gives a permitted four-set, a contradiction.
* Otherwise each point occurs at most \(2B+1\) times. Given one triple, at most \(3(B+1)(2B+1)\) triples meet its points or their marked partners. Any further triple gives a permitted six-set.

There are consequently at most \(O(n^2/\tau^2)=O(MR/A^2)\) remaining triples over the whole board, since \(MR=K^3 n^2\). Taking \(A\) sufficiently large leaves \(\gg MR\) outputs. Retain the more frequent size. Any three prescribed points in an output put at least two in one of its original triples. Each original triple was used only once. Hence
\[
 \Delta_j(H)\le3\Delta_2(\mathcal T)\ll M/n+n^{1/5}
                                  =o(R\tau^5)\quad(3\le j\le r).
\]
Indeed \(R\tau^5=A^5 n^{2/3}L^{1/3} K^{-11/2}\), whereas \(M/n\le n^{1/3+1/50}\). This proves (2).

## Reducing the set of available points

I use the [record lemma](double_column_count.md#a-small-record-of-an-independent-set) for ranks at most six. In that lemma one has \(|H|\ge bMD\), \(\Delta_j\le D\tau^{j-1}\), \(M\tau\ge1\), and \(\tau\) sufficiently small in terms of the fixed \(b>0\) and rank. The procedure excludes at least \(cM\) points outside a given independent set using \(O(M\tau)\) positive answers to membership queries. Its output is determined by the set of positive answers. Applied to (2), take \(D=C R\) and \(K_*\) large enough. Therefore a fixed fraction of the available points can be removed with at most
\[
                              O(U K^{-1/2})                      \tag{4}
\]
positive answers. The number of possible answer sets has logarithm \(O(U K^{-1/2}\log(2K))\).

To get down to this range, use the [dense square reduction](square_records.md#recording-an-independent-set), equation (4) there, with \(\eta=1/1000\) and \(\zeta=n^{-2/3+1/100}\). It leaves at most \(n^{4/3+1/100}<Un^{1/50}\) points. It costs
\[
 O\left(n^{6/5} L^{-2/5}\left(\log n+
                 n^{2(1/15+1/1000-1/100)}\right)\right)
                    =O(n^{4/3-0.018})
\]
positive answers, hence \(o(U)\) in the logarithm of the number of possible records. This step uses only the triangle and recording lemmas there, independently of the estimates on the probability of validity.

From this point iterate (4) until \(M<K_* U\). There are \(O(\log n)\) steps, with a bounded number in any dyadic range of \(M\). In the smaller range the total logarithmic cost is \(O(U)\) by \(\sum_{j\ge0}(1+j)2^{-j/2}<\infty\). These costs bound the log number of leaves, since at each step one can take the largest possible number of descendants of any child times the number of children. At a leaf there are at most \(2^{K_* U}\) subsets. This proves (1).

## Consequences for exact calculation

The [polynomial calculator](square_polynomial.py) implements the following recursion. Order the points and start at the empty set. Visit a child \(B\cup\{p\}\) precisely when \(p\) comes after every point already used and the child passes the [segment tests](segment_class_optimization.md). Increment coefficient \(|B|\) once at each visit, including the root. Each valid set occurs once, since deletion preserves validity. Each visit costs polynomial time, including all unsuccessful attempts and the arithmetic on coefficients of at most \(n^2+1\) bits. A depth-first traversal uses polynomial space. By (1) its total running time is \(2^{O(U)}\). The asymptotic constants in the container argument are never needed in the implementation.

If only the size and top count are desired, one can discard a node when its size plus the number of possible remaining points is strictly smaller than the current best. The [eight-row square calculation](square_eight.md) uses much stronger finite tests. The same cardinality argument with \(2^{f(n,n)}\) subsets of one optimum recovers \(f(n,n)=O(U)\). The [direct angle bound](square_angles.md) gives an explicit leading constant in this upper estimate.
