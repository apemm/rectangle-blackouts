# All double insertions and a strict comparison between the row partitions

Use rows \(1,\ldots,h\) and let \(q=\lfloor h^2/4\rfloor\). In a saturated board every column is a singleton or a double, and the doubles have as their row pairs the edges of one balanced complete bipartite graph. We count labeled boards. For fixed \(h\) and all sufficiently large \(m\) these are exactly the optimal blackouts. The usual convention of testing remote axis rivals against the full prescribed graph applies throughout.

Let \(A_{h,k}(m)\) count saturated boards with exactly \(k\) singleton columns in even rows. Put
\[
        A_h(m,z)=\sum_k A_{h,k}(m)z^k .
\]
A double has weight one regardless of its two rows. In particular \(A_h(m,1)=a_h(m)\) above the threshold.

**Theorem.** There is an absolute \(c>0\) such that for all sufficiently large fixed heights and every \(0\le z\le c/h\) there is a single equivalent
\[
                A_h(m,z)\sim C_h(z)m^q\lambda_h(z)^m .          \tag{1}
\]
The functions here are real analytic in a neighborhood of this interval and positive on it. Among all balanced cuts the parity cut alone attains the leading rate. Its unique leading singleton component is primitive, contains the constant row-one history, and admits every double on a return path even at \(z=0\). At zero its rate is at least \(\lceil h/2\rceil\exp(-h^{-1+o(1)})\). Below we also prove
\[
 \log\lambda_h(0)-\log\rho_{\pi}(0)\ \ge\ c_1/h                \tag{2}
\]
for every other balanced cut \(\pi\), where \(\rho_\pi\) is the singleton rate. The constants \(c,c_1\) need not coincide.

The [coefficient consequence](even_singleton_counts.md) gives one equivalent for the actual unweighted counts at any prescribed \(k=o(m)\), and in a range of positive densities. Extending (1) to \(z=1\) would require a further dominance argument. At zero there are no empty columns and no even singleton columns. The result includes the comparison with all the other choices of the row partition.

## Geometric tests in the singleton graph

Put \(W=1+\lfloor(h-1)^2/4\rfloor,\ L=2W\), and use the literal last \(L\) letters as history with finite ends, as in [the row-pair formula](row_pair_series.md). We use the [protected-alphabet lemma](protected_sea_primitivity.md). Here are its ingredients that matter for the proof.

* With only odd singletons and the full parity cut, the remaining geometric events prescribe either four or six letters. These are a hidden tilted rectangle, four private points in a side and diagonal comparison, or two tilted rectangles with just one common point and their six private points black. Repeated occurrences can be merged. A prescription of two different rows at one singleton site is impossible.
* Under independent uniform odd letters, the sum of probabilities of events at a given column is at most \(h^{-1+o(1)}\). Forcing a block of length \(L\) to row one increases the bound at a free column to at most \(h^{-1/2+o(1)}\). No forbidden event lies wholly in the block. The lemma proves by conditional local estimates that avoiding the row-one block strictly decreases the rate, so the component at \(1^L\) is the unique leading one.
* In the unrestricted singleton graph the extra tests at parity are an integral black diameter giving a vertical pair of opposite parities, and three tilted corners whose missing corner has color opposite to the singleton at its column. Both require an even letter. For the second test, if the missing column already holds a black vertex of the triple, those two corners form a vertical diameter. The signs of the row parities can still be tested directly.

The four- and six-letter lists are independent of the cut. In every such support the sum of the black rows is even. For a rectangle this follows by summing opposite points. For a mixed comparison the two row sums differ by twice the vertical translation. Each private triple at a common fourth point has row sum congruent to the row of that point modulo two, giving the six-letter assertion. Thus a single exceptional even point cannot participate in any of these supports if all the other black points are odd.

We use the following consequence of the elementary conditional local lemma proved in the protected-alphabet note. With events on independent letters, if the sum of their probabilities incident to any free site is at most a sufficiently small constant and each event uses at most six sites, give each event charge twice its probability. The product of one minus the neighboring charges is at least \(1/2\), by summing these charges. After conditioning on avoidance of any list of events, each further event has conditional probability at most its charge. This bound concerns the remaining product experiment after any specified letters have been pinned. We will verify the loads in each such experiment.

## Conditioning on a few points

We record two bounds to distinguish a specified site from a specified point. The elementary divisor estimate throughout is \(\tau(n)=h^{o(1)}\) uniformly for \(1\le n\le h^{O(1)}\). All constants in \(O_K\) may depend on a fixed integer \(K\). Here and in the remainder of the note, \(h^{o(1)}\) in an upper bound may absorb fixed constants.

**Bound A.** After fixing at most \(K\) odd singleton letters, the four- and six-letter events with at least one free letter have total probability at any one free column at most \(h^{-1+o(1)}\). This bound concerns a fixed \(K\), regardless of the positions of the pins. Events with all letters pinned must be checked separately.

For clarity, take one prescription for the set of pinned points in an event. For a single fixed point on a four-point event the shape count is \(h^{2+o(1)}\), since vertical and horizontal translation are now fixed. For a six-point event the corresponding count is \(h^{4+o(1)}\). These are the shape counts from the protected-alphabet lemma. Two fixed points on a rectangle give at most \(O(h)\) choices of a perpendicular translate or \(h^{o(1)}\) other diagonals. Two on one private chord of a mixed comparison fix its length and allow \(h^{o(1)}\) choices for the other vector. The remaining midpoint displacement has \(O(h)\) choices because the private side is nonvertical. If the fixed points lie on different chords, give the specified free column its row in at most \(h\) ways. A complete side and a diameter endpoint determine the diameter center as an intersection of a line and a circle, with at most two choices. A complete diameter with midpoint \(P\) and side endpoint \(A\) leave a side vector of fixed norm with \(U\cdot(P-A)=|U|^2/2\), again at most two choices. Three fixed points suffice for this same argument.

For six points write the rectangles as two triples with common fourth point \(P\). At a specified row of \(P\), the three other rows are determined by two nonzero vertical increments. Pinning one such row leaves at most \(O(h)\) choices, and two leave at most one up to ordering. Their product determines the horizontal increments in \(h^{o(1)}\) ways. Thus when neither triple is entirely pinned and \(s\) private points are pinned, we have at most \(h^{5-s+o(1)}\) choices, as the specified free column fixes horizontal translation. When a whole triple is pinned it determines \(P\), so the second rectangle has at most \(h^{2-(s-3)+o(1)}\) choices. Dividing by the alphabet size for each free letter proves A. This argument with fixed \(K\) does not need any bound uniform in growing pin sets.

**Bound B.** Given any two prescribed odd letters at distinct columns of distance at most \(h\), the sum of probabilities of *all* four- and six-letter events meeting those pins after forcing them is at most \(h^{-1+o(1)}\). Here no other column is specified. One pin fixes translation. In the six-point calculation with two pins at least one of them fixes horizontal translation. For four points on one rectangle or two pinned points on one private chord the preceding argument applies. We supply the remaining mixed calculation, since ignoring the specified-free-column hypothesis of A would lose a factor of \(h\).

Orient the chords from the two pins \(A,C\), one on each, and take \(R=C-A=(a,b)\), \(0<|a|\le h,\ |b|\le h\). Write \(U\) for the side vector, \(V\) for the diameter vector, \(H=2R+V-U\). Then \(U\cdot H=0,\ H\ne0,\ 4U\cdot R=|H-2R|^2\), and \(V\ne\pm U\). If \(U\) is horizontal, each of \(O(h)\) vertical values of \(H\) fixes \(U\) by \(a\ne0\). Otherwise write \(U=g(i,j),\ H=t(-j,i)\) with \((i,j)=1,\ g>0,\ ijt\ne0\). Then \(g|j|\le h,\ |ti|\le2h\), and
\[
        4g(ia+jb)=(tj+2a)^2+(ti-2b)^2.                         \tag{3}
\]
The factor \(B=ia+jb\) is nonzero since otherwise \(V=U\). If \(|tj|>4h\) then \(|i|/|j|\le 2h/|tj|<1\), so the right side is at most \(8h^2\) and at least \((|tj|-2h)^2\). Hence \(|tj|=O(h)\) always. Multiplication by \(a^2\) and reduction modulo \(B\) gives
\[
                 B\mid (a^2+b^2)(tj+2a)^2.
\]
For each \(t,j\) with \(tj\ne-2a\) this leaves \(h^{o(1)}\) choices for \(B\), hence for \(i\), and (3) fixes \(g\). The exception has \(h^{o(1)}\) choices of \(t,j\) and \(O(h)\) of \(i\). The total is \(h^{1+o(1)}\). Two letters remain random, proving B.

## A detectable pair for every other balanced cut

Put \(a_0=\lceil h/2\rceil\). For large \(h\) any balanced cut different from parity separates two odd rows. Otherwise the whole odd class would fill one part. In fact there is a collection of at least \(c_2h\) forbidden ordered two-letter patterns on odd rows, each specified at a distance at most \(h\). A fixed letter at a fixed site is compatible with at most a constant number of translated patterns containing that site.

First suppose one residue class of odd rows modulo four is split. Take an odd row \(r\) in a minority part within that class and use all rows \(s\) in its opposite part in the class. The odd row \((r+s)/2\) at both sites of distance \(|r-s|\) gives a horizontal black diameter of a square whose vertical diameter has rows \(r,s\). This tests an owned pair. Different choices give different midpoint rows. If neither residue is split, the two odd residues must be on opposite sides. Use every odd \(r\) with \(r+10\le h\). Two sites at distance eight carrying \(r+2,r+8\) have distance ten and midpoint on row \(r+5\), so the vertical diameter tests the pair \(\{r,r+10\}\). Each letter can take at most two roles. The displayed pair of columns fixes the order of the two sites. In either construction the whole tilted rectangle fits horizontally between the two sites. There are at least \(c_2h(n-h)\) distinct translated tests in a word of length \(n\ge h\).

Condition uniform odd words on legality at parity and then on avoiding any initial list of these two-letter tests. The next prescribed pair still occurs with probability at least \(1/(2a_0^2)\), uniformly in the length and the list. To see this, first condition only on those earlier restrictions not meeting either site, then prescribe the pair, at cost \(a_0^{-2}\). By B the total probability of newly incident geometric events is \(h^{-1+o(1)}\). Among earlier two-letter tests meeting a pin, only boundedly many are compatible with its value and each still needs one random letter. A different test on the two pinned sites cannot have the same prescription. The tests away from both pins have load \(O(h/a_0^2)\) at each variable. Thus the conditional local lemma gives probability at least \(1-o(1)\) of satisfying all incident restrictions after the exterior restrictions. Dividing by the probability of satisfying them before forcing the two sites only improves the bound.

It follows that the odd-only count in any other cut is at most
\[
          s_h(n)\exp(-c_1(n-h)/h),                              \tag{4}
\]
where \(s_h(n)\) is the legal odd count at parity. The geometric four- and six-letter restrictions on those words apply in every partition, so the comparison is in the correct direction. This proves (2).

## Inserting a double without an even singleton

Fix an odd row \(a\) and an even row \(b\). Put their double at zero, the letters \(1\) on \([-K,-1]\), and \(g\) on \([1,K]\). Take \(K\) a sufficiently large **fixed** integer before taking \(h\) large. Use the odd level
\[
 g=\begin{cases}
 h& h\text{ odd},\\
 h-3& h\text{ even},\ b<h,\ h-b=4s^2\ (s\ge1),\\
 h-3& h\text{ even},\ b=h,\ h-1-a\text{ a positive square},\\
 h-1&\text{otherwise}.
 \end{cases}                                                   \tag{5}
\]

We check everything prescribed in this short interval, allowing completions anywhere in the height strip.

* A rival for a vertical owner needs one even point and one odd point. Row one and row \(h\) cannot occur by the [rival-pair equation](../../papers/extremal/sections/sec5_threshold.tex). The only remaining pair has rows \(b,g\) with \(b<g\). If \(g=h-1\), the only possible positive extension is \(j=1\), requiring \(h-b\) square. Since \(h-b\) is positive even this is precisely the case moved to \(h-3\). For \(g=h-3,\ b=h-4s^2\), the products \(j(g-b+j)\) for \(j=1,2,3\) are \(4s^2-2,8s^2-2,12s^2\). None is square.
* With both rows between \(1\) and \(g\), all points form a chain in the product order. They have no tilted triple or mixed comparison by the [chain lemma](../../papers/extremal/sections/sec5_threshold.tex). In the remaining cases an all-odd subset is still a chain unless \(a>g\). Any mixed comparison uses only odd points by the private row sum. If \(a>g\), then \(a=h-1,\ g=h-3\), and the configuration on the right together with \(a\) is a decreasing chain. In a mixed comparison using the left level as well, compare the two squared vertical differences. A chord spanning from one to the upper group can have vertical magnitude \(h-2\) or \(h-4\). Unequal large magnitudes, or one large and one bounded, cannot be compensated by horizontal squares of size at most \(4K^2\) for large \(h\). Equal large magnitudes would need four sea points, since \(a\) occurs only once, and these form a chain. If both chords have bounded vertical differences and one uses row one, that chord must be horizontal with both endpoints on the left. The other chord lies wholly to the right or also on the left. In the first case the horizontal chord cannot be the side since the midpoint abscissas differ. If it is the diameter and the other chord has vertical difference two, the two positive horizontal squares cannot differ by four. The horizontal-horizontal case is degenerate.
* If \(b=h\) or \(a>g\), any tilted triple from a chain subset has already been excluded. For a triple on three distinct columns outside such a subset, the center column is used once, so its row must exceed \(g\). A triple involving row one and a row above \(g\) has a vertical product of magnitude at least \(g-1\) at a tilted right angle, unless the two other rows are both near the same upper level and the pivot there has a horizontal incident leg. A horizontal leg is excluded. More explicitly, with distinct columns and one center point above \(g\), the other rows are \(1,1\), \(1,g\), or \(g,g\). In the first two cases every nonzero product is at least \(g-1\), larger than \(4K^2\). In the last case the points form a decreasing chain. With both center points used, the double is a vertical diagonal. The third row must lie strictly between \(a,b\), so only \(g\) is possible. When \(a>g>b\) the required square is \(2(4s^2-3)\), impossible modulo four. When \(b=h,\ g=h-1\), the required positive square is \(h-1-a\), excluded by (5). In the switched case \(h-1-a=n^2>0,\ g=h-3\), the required square is \(3(n^2-2)\). This would force \(n^2\equiv2\bmod3\), impossible.

In particular there is no tilted triple among the pins, so the six-point and hidden tests pass there. The [finite check](check_pure_insertions.py) checks the pin geometry on 19,216 neighborhoods and the two-letter detectors through height 200.

### Extending the pins

Choose independent uniform odd letters on the remaining columns. In addition to the ordinary four- and six-point supports on odd letters (using \(a\) at zero), forbid the following events.

1. A vertical rival involving \(b\).
2. Three black tilted corners including \(b\).
3. Three odd black tilted corners completing in column zero.

This suffices. Any occurrence involving \(b\) among the four or six private points is excluded by parity, as is any hidden rectangle using \(b\). A single white completion elsewhere from three odd corners has odd row, hence cannot have a remote owner against the odd singleton there. At column zero both parities are represented, which is why the last test matters. No vertical side is needed in the ordinary singleton test since it is covered by the full owner check.

At a free column of distance \(d>K\) from zero, the first condition has load \(h^{-1+o(1)}\), since the difference of the squared length and squared vertical displacement is \(d^2\) and so there are \(h^{o(1)}\) possible rows. The ordinary supports satisfy A. The two new triple conditions together have load at most
\[
                 C\,\tau(d)/d+h^{-1+o(1)} .                    \tag{6}
\]
Here the constant \(C\) is absolute and the last term may depend on \(K\). To prove (6) first use no further pins. In the second condition the point at zero is prescribed. In the third it is the missing corner, with at most \(h\) choices of its row and one more random letter. If the specified free column and zero are adjacent corners of the rectangle, choose signed vertical increments \(v,w\), nonzero and of magnitude at most \(h\). They require \(d\mid vw\). There are at most
\[
     4\sum_{j\mid d}\lfloor h/j\rfloor\lfloor h/(d/j)\rfloor
                       \le 4h^2\tau(d)/d
\]
choices, and the horizontal increments are then determined up to sign and order. Divide by \(a_0^2\), or by \(a_0^3\) when the missing row was free. If the two are opposite, the other horizontal coordinates after reflection are \(i,d-i\) with \(0<|i(d-i)|\le h^2\). There are \(O(h)\) possible \(i\). For \(d>2h\) at least one factor has magnitude \(\ge d/2\) and the other has magnitude at most \(2h^2/d\). The product fixes the vertical factors in \(h^{o(1)}\) ways. This costs \(h^{-1+o(1)}\).

With a further pinned point we know three vertex abscissas. They determine both horizontal displacements, including the case of a repeated column on a diagonal. Factoring their nonzero product and using a fixed row gives at most \(h^{o(1)}\) choices, with at least one letter still random. This includes a prescribed odd vertex at zero opposite the missing corner. All-pinned events have already been excluded.

Take \(K\) sufficiently large that (6) is small using \(\tau(d)\le2\sqrt d\), and then take \(h\) sufficiently large. Prescribe a row-one anchor of length \(L\) on each side, leaving more than \(2L\) free sites on either side of the central pins. No local support sees both a central pin and an anchor. The anchor estimates of the protected-alphabet lemma apply there. At every free site the load is small enough for the local lemma. A legal filling therefore exists. It gives a path from \(1^L\) to \(1^L\) with exactly the desired double and all other letters odd. This proves the insertion claim independently of the isolated-double theorem with unrestricted singleton levels.

## Positive weights and the comparison with other cuts

Give independent letters probability \(z^{[y\ {\rm even}]}/(a_0+\lfloor h/2\rfloor z)\). For the parity graph the ordinary supports still have the same upper bounds on their loads, since each letter has probability at most \(1/a_0\). The extra full-owner tests have load \(O(zh^{o(1)})\), also after prescribing the row-one anchor. To check this, fix a free column to determine horizontal translation.

* A black diameter giving a vertical rival has \(h^{1+o(1)}\) shapes up to translation by choosing the length and representing its square as a sum of squares. There are at most \(h\) vertical translations. One anchor point removes this factor. At least one letter must be even and hence free.
* A triple and a replacement in a fourth column have \(h^{2+o(1)}\) tilted shapes, \(h\) vertical translations and at most \(h\) replacement rows. One anchor prescription removes one factor \(h\), and two remove both, since at most one tilted corner can be in row one. If the replacement is already the opposite vertex in the missing column, there are three prescribed letters and a vertical diagonal, so only \(h^{1+o(1)}\) shapes and at most \(h\) translations. Again at most one geometric vertex is anchored. In all cases the test needs at least one even letter and each free prescription costs at most \(1/a_0\).

For \(0\le z\le c/h\) these estimates tend uniformly to zero. Apply the anchor argument of [the protected-alphabet lemma](protected_sea_primitivity.md#an-exponential-loss-for-avoiding-the-anchor) to this product law. In detail, mark successive disjoint blocks of length \(L\) and condition on legality and on all earlier blocks failing to be \(1^L\). First retain only restrictions not meeting the current block, then force the block at cost \((a_0+\lfloor h/2\rfloor z)^{-L}\). On the exterior use charges twice the geometric probabilities and \(a_0^{-L/2}\) for each earlier anchor. The latter events have probabilities at most \(a_0^{-L}\) and neighbor products \(\exp(-o(L))\) or larger. Geometric events meet at most six variables. The conditional lemma gives an additional factor at least \(\exp(-O(L))\) for satisfying all geometric tests meeting the block, since they touch at most \(2L\) exterior sites in total. Thus at fixed large \(h\) the conditional chance of success is bounded away from zero, uniformly in the word length. Paths avoiding that history have strictly smaller growth. It has a self-loop, giving a simple primitive maximum component. This argument at \(z=0\) uses only odd transitions of positive weight.

To compare the other cuts at \(z>0\), delete the \(k\) even letters and leave holes in their original positions. A legal word must avoid all the protected geometric events and the two-letter tests of (4) whose prescribed sites are outside the holes. In the uniform odd product experiment the total probability of the deleted events is \(O(kh^{-1+o(1)})\) because of their site loads. By the conditional local lemma restoring the tests costs at most \(\exp(O(kh^{-1+o(1)}))\) in reciprocal probability. Consequently for a fixed set of \(k\) holes there are at most
\[
       a_0^{-k} s_h(n)\exp\big(-c_1(n-h)/h+O(kh^{-1+o(1)})\big)
\]
partial odd words. Sum over holes and allow their letters freely with weight \(z\). The ratio \(\lfloor h/2\rfloor/a_0\le1\) gives
\[
          \log \rho_\pi(z)\le\log\lambda_h(0)-c_1/h+2z .
\]
Taking \(0<c<c_1/4\) proves strict dominance over all these cuts since \(\lambda_h(z)\ge\lambda_h(0)\). Without the two-letter tests, the same upper comparison yields \(\log\lambda_h(z)\le\log\lambda_h(0)+2z\) in the parity cut.

## The constant and the degree

For each cut use a history matrix \(T(z)\) on singleton letters, with the indicated weights, an empty starting history and all terminal histories allowed. Include histories still retaining a previous double. Only full singleton histories can be recurrent under \(T\). Let \(E_e\) insert a double with label \(e\), with weight one and all the same local tests. For a fixed order of the \(q\) labels the width series has \(q+1\) copies of \((I-xT(z))^{-1}\) separated by \(xE_e\), with starting row \(\alpha\) and final column \(\mathbf1\). Sum over all orders and all balanced cuts. The full graph is the same throughout the checks, so each saturated word is counted exactly once at widths at least four.

Use the parity matrices and normalize the eigenvectors \(\ell v=1\) at the simple maximum \(\lambda=\lambda_h(z)\). The polar part is \(v\ell/(1-x\lambda)\). The projection onto full histories at the row-one loop is positive in both vectors. Every insertion can be made from that state back to itself with positive weight, as proved above. Hence \(\ell E_e v>0\) for every \(e\), and both boundary factors are positive. Taking the polar part in each position gives the same product for every ordering, so the \(q!\) orders cancel the \(1/q!\) from the coefficient of the highest pole. This proves (1) with
\[
          C_h(z)=(\alpha v)(\ell\mathbf1)\lambda^{-q}
                                 \prod_e(\ell E_e v).           \tag{7}
\]
The simple eigenvalue and projection depend analytically on the weight near every point of the interval. The other roots have a strict modulus gap. At any such real weight there is a complex neighborhood in which
\[
 A_h(m,z)=\lambda_h(z)^m\left(C_h(z)m^q+
                    \sum_{j=0}^{q-1}C_{h,j}(z)m^j\right)
                        +O_h(\theta^m),                        \tag{8}
\]
with analytic coefficients and \(\theta\) strictly below the rate at the central real weight. This follows by subtracting the principal part in the width variable and using a slightly larger circle avoiding all other poles. In particular (8) is uniform on a small complex disk about zero. There is no periodic phase in the leading term in this range of weights.
