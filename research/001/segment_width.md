# A width formula from connected segment obstructions

Let \(4\le h\le m\), put \(q=\lfloor h^2/4\rfloor\), and let \(N_{h,k}(m)\) count the valid blackouts with \(k\) black points, including all tilted rectangles. The formula here separates the two roles of the dimensions. At a fixed height, one can compute a collection of signed integers using **relative** positions only. The entire width dependence of each connected contribution of length \(d\) is
\[
                         (m+1-d)_+ .
\]
The full answer is a sum of products of these linear functions. In particular, for each fixed \(h,k\), \(N_{h,k}(m)\) is eventually a polynomial of degree \(k\). The formula gives the earlier pieces as well. This is a finite arithmetic answer below the threshold. Its tables grow with the requested size, and computing them can take longer than the [row-pair transfer](row_pair_series.md). It is not a short staircase law in \(h,m\).

Here is the formula for the maximum, using the counts in (3) below.
\[
 \boxed{\displaystyle
 f(h,m)=m+h-1+\sum_{s=h}^{q}
       \left\lceil\frac{N_{h,m+s}(m)}{1+N_{h,m+s}(m)}\right\rceil ,
 \qquad a_h(m)=N_{h,f(h,m)}(m).}                              \tag{1}
\]
All sizes from zero through \(f(h,m)\) are attained. Indeed, the boundary cross gives \(m+h-1\), the [row bound](../../papers/extremal/sections/sec3_rowbound.tex) gives \(m+q\), and revealing black points preserves validity. Each summand is either zero or one. In particular (1) needs no assumption that the surplus is nondecreasing in width. After saturation use \(m+q\) directly. For heights below four use the elementary strip formulas in the enumeration paper for [two rows](../../papers/enumeration/sections/sec3_two.tex) and [three rows](../../papers/enumeration/sections/sec4_three.tex) and the [row-pair formula](row_pair_series.md).

## Which column types enter?

For a graph \(F\) on the \(h\) rows require every edge to belong to just one maximal clique. Let \(\mathcal B\) be its nontrivial maximal cliques, \(b=|\mathcal B|\), \(e=\sum_{C\in\mathcal B}(|C|-1)\). The [row-pair argument](row_pair_series.md) shows that these cliques, each used once, are exactly the permitted columns of size at least two with final graph \(F\). The reason is that a repeated pair makes a four-cycle and a triangle whose pairs have three different owners makes a six-cycle. Hence every triangle lies in a single column. Conversely the listed cliques have neither forbidden incidence cycle.

At size \(k\), put \(r=k-b-e\). Use one named object per clique and \(r\) labeled singleton objects, whose row choices are still to be summed. Skip the term unless \(r\ge0,\ b+r\le m\). The other columns are empty. Thus we will never need to treat the positions of the empty columns as extra variables.

## Relative obstructions

The [segment criterion](segment_class_optimization.md) assigns to \(\{P,Q\}\) the side class \((u,P\cdot u)\) and diagonal class \((P+Q,|u|^2)\), for \(u=Q-P\) oriented lexicographically. Distinct segments in a diagonal class give a rectangle. Additional black segments in the two classes give the two-corner test. A black diagonal and a black endpoint of a different diagonal in its class claim the other endpoint in the one-corner test. On these dimensions a valid board has no hidden rectangle by the [hidden rectangle lemma](../../papers/extremal/sections/sec4_windows.tex).

Use integer columns on an infinite strip to form templates. Each has prescribed black cells and an interval, called its frame, containing **all corners of the local tilted rectangles** used in its comparison. A possible remote axis owner is supplied by the prescribed graph and is outside the local placement calculation. The frame is needed even if an extremal column of the interval has no prescribed cell. Identify horizontal translates. Write \(W=1+\lfloor(h-1)^2/4\rfloor,\ L=2W\). Generate the following list.

1. For each tilted rectangle require its four cells. For every pair of distinct tilted rectangles sharing one or two corners require the private cells, their symmetric difference. Include the entire span of the rectangle or pair as the frame.
2. For a tilted rectangle with one corner \(P=(x,y)\) set aside, require its other three cells and \((x,v)\) for each \(\{v,y\}\in F\). For a vertical pair set aside, require the other two cells if the row pair of the vertical segment belongs to \(F\).
3. For a horizontal pair set aside, require the other two cells and a pair on a common different row in those two columns. For an oblique pair set aside require the other two cells and the two complementary corners of the axis box of the pair.

In steps 2 and 3 the tilted span is the frame. A remote owner in step 2 exists by the final graph. When the set-aside cells are white it cannot lie in their column. If a set-aside cell is black, either we already have a hidden rectangle or the rectangles still show the same remaining cells. For the vertical test, if the owner lies in the set-aside column, the tilted rectangle would itself be hidden. These rules account for every axis rival and the only possible collisions involving two tilted rectangles. They are positive requirements, so surplus black cells cannot undo a violation.

Each tilted rectangle has span at most \(W\) by perpendicularity of its sides. Two sharing a point have joint span at most \(L\), so the height list is finite. For each template, inject its distinct required columns into distinct named objects. Each assigned object must contain the required rows. Keep the resulting event with its relative offsets and frame. Add the pairwise collision events that two objects occupy the same column, with a one-column frame. Merge identical events.

## The signed integers

For a nonempty set \(B\) of named objects, sum over the \(h\) choices of row of every singleton in \(B\). For a given choice take any family of events involving only members of \(B\), with vertex set \(B\) and one hyperedge per event. Keep only connected families, counting the empty family on a single vertex as connected. Every event fixes all relative position differences between its vertices. Propagate these differences along the hyperedges, discarding inconsistent systems. There is now a unique assignment of positions up to a common translation. Allow positions to coincide at this stage.

Let \(d\) be the width, including both endpoints, of the union of the event frames and object positions. Add \((-1)^{\#\text{events}}\) to \(C_F(B,d)\). A lone object with no events has \(d=1\). The positions of consecutive objects in the sorted list differ by at most \(L\), since every gap has a connecting event. There can be at most \(L\) additional columns at either end. Thus
\[
 C_F(B,d)=0 \quad\text{for}\quad d>1+(|B|+1)L,\qquad
 K_F(B;m)=\sum_{d=1}^{1+(|B|+1)L} C_F(B,d)(m+1-d)_+ .        \tag{2}
\]
These integers use no input width. They depend on \(B\) through its subset of the clique objects and its number of singletons. In a calculation through width \(M\) it suffices to retain frames of width at most \(M\) and terms \(d\le M\).

Let \(I_F\) be the \(b+r\) objects just specified. With the empty partition contributing one, the count in (1) is
\[
 \boxed{\displaystyle N_{h,k}(m)=
        \sum_F\frac{1}{r!}
        \sum_{\pi\ {\rm partition\ of}\ I_F}
             \prod_{B\in\pi} K_F(B;m).}                        \tag{3}
\]
To prove (3), assign all objects independently to columns and the singletons independently to rows. Apply inclusion-exclusion to the occurrence of events with their frames inside the board. An event can occur at only one translation once its objects are positioned. A connected component of chosen events has exactly \((m+1-d)_+\) translations. Distinct components have independent translations, even when their frames overlap. Coincidences of objects across components must be allowed in this count, since the collision events are already included in inclusion-exclusion. The components partition the objects, giving the inner sum. On every surviving placement the positions are distinct, so the only labeling multiplicity is \(r!\). The owner graph is unique, proving (3).

For a numerical recurrence put \(M_F(\varnothing;m)=1\), fix one object \(i\in I\), and sum \(K_F(B;m)M_F(I\setminus B;m)\) over \(i\in B\subseteq I\). This gives the inner sum for \(I\). If \(i\) is a clique, choosing \(j\) of \(s\) available singletons contributes the multiplier \(\binom{s}{j}\). If only singleton objects remain the multiplier is \(\binom{s-1}{j-1}\). Thus for each graph only \(2^b(r+1)\) distinct arguments of this recurrence are needed. The cost of computing (2) is separate.

## A single finite table for all widths at a given height

For use in (1) set \(U=q+(q-1)L\). It suffices to tabulate the signed coefficients for sizes \(k\le U+q-1\), and to keep only terms \(d<U\). This determines **every** value of \(f(h,m)\) and the exact last failure of saturation at that height, with no unspecified constant from the asymptotic threshold theorem. For \(4\le m<U\) use (1), allowing \(m<h\) as well since the row bound and boundary cross do not require the ordering of the dimensions. For \(m\ge U\) use \(f(h,m)=m+q\).

Indeed order the \(q\) doubles of any balanced cut arbitrarily. Separate successive doubles by \(L\) singleton columns in a constant row, alternating the gap rows between one and \(h\). Extend past the last double with a constant row opposite its preceding gap if more width is needed. Every interval of span at most \(L\) contains at most one double. Within the interval the points form a chain in coordinate order, possibly after horizontal reflection. Thus there is no tilted triple and no mixed comparison by the [chain lemma](../../papers/extremal/sections/sec5_threshold.tex). A vertical rival with a nonvertical black diameter needs two points strictly between rows one and \(h\), in distinct columns within distance \(h-1\). There are no such points. The axis tests hold by the distinct edges of the cut. This proves the finite cutoff and also supplies a witness at every larger width. The cutoff is deliberately elementary. We use it only for finiteness.

Consequently the first saturated width and the first width after the last failure, taking widths at least four, are respectively
\[
 \begin{aligned}
  &\min\big(\{U\}\cup\{4\le m<U:N_{h,m+q}(m)>0\}\big),\\
  &1+\max\big(\{3\}\cup\{4\le m<U:N_{h,m+q}(m)=0\}\big).
 \end{aligned}
\]
This distinction avoids assuming that a given saturated word admits extension by one column. For the number of optimizers at arbitrarily large widths the table for \(f\) alone does not suffice. Use (3) at the requested size or the [fixed-height rational series](row_pair_series.md).

## Two consequences of the formula

For fixed height and size the factors in (2) are affine once \(m\ge (k+1)L\), and the eligibility condition \(m\ge b+r\) is automatic there. The polynomial has leading term \(h^k m^k/k!\). Only the empty graph with \(k\) separate singleton components can give degree \(k\). A single singleton has no forbidden event.

One can see exactly where the first loss from \(\binom{hm}{k}\) occurs. For a row pair \(p=\{i,j\}\) let \(d_p\) count the nonvertical integer segments with midpoint \((0,(i+j)/2)\) and length \(|i-j|\). Both endpoint rows lie in the strip. Use unordered segments. For fixed \(h\) and \(k\ge4\),
\[
 N_{h,k}(m)=\binom{hm}{k}
 -\left(\tfrac12\binom h2+\sum_p d_p\right)
          m^2\binom{hm}{k-4}+O_{h,k}(m^{k-3}).                  \tag{4}
\]
Indeed a repeated row pair gives \(\binom h2\binom m2\) four-point obstructions. The other four-point obstructions with two free horizontal translations are a vertical owner and a black diameter in its complementary diagonal class. They number \(\sum_p d_p\,m^2+O_h(m)\). We may ignore instances whose two pieces are within \(2L\), since these give only \(O_h(m)\) supports. In a distant instance the row pair and diameter are recovered from the four points. All remaining four-point configurations have only one translation. Six-point violations have at most three translations, including an axis six-cycle. They cost \(O_{h,k}(m^{k-3})\).

For the overlap correction in (4) two distinct leading four-point supports sharing one or two points have at most three free translations in total. If they share three points they have at most two, since three points touch both pieces of either support. Disjoint supports have at most four translations. Completing each union to size \(k\) costs at most \(O_{h,k}(m^{k-3})\) in total, proving the estimate.

The same segment counts give a limiting formula without fixing the number of points. If \(h\) is fixed, \(k/\sqrt m\to t\ge0\), and \(\lambda=t^2/h^2\), then
\[
 \frac{N_{h,k}(m)}{\binom{hm}{k}}
 \ \longrightarrow\
 e^{-\binom h2\lambda}
 \sum_{\substack{F\text{ on the rows}\\ F\text{ triangle-free}}}
       \lambda^{|F|}\exp\left(-\lambda\sum_{p\in F}d_p\right).
                                                               \tag{5}
\]
For a uniform \(k\)-subset count the occurrences of each vertical pair and each of the \(d_p\) nonvertical segments, allowing independent translations. All these counts converge jointly to independent Poisson variables of mean \(\lambda\). To check mixed factorial moments, a list of \(j\) disjoint pairs has \(m^j+O_{h,j}(m^{j-1})\) choices and probability \((k)_{2j}/(hm)_{2j}\), with falling factorials. A list containing a shared point has \(O_{h,j}(m^\ell)\) choices if its union has \(\ell\) connected components under sharing a point. Each component has at least two points and at least one has three, so the contribution is \(O_{h,j}(m^{-1/2})\). No segment is indexed twice since a nonvertical diameter determines its complementary vertical segment. These moments determine the independent Poisson law.

With probability tending to one there is neither a column of size three nor a local obstruction requiring three or more black points, by the \(O_h(m)\) translations for each shape. In the remaining test, every vertical count must be zero or one. The pairs present must form a triangle-free graph and for each of its members all corresponding diameter counts must be zero. Multiplying their probabilities gives (5). Thus at the scale \(\sqrt m\) even the leading probability of validity depends on the ordered row geometry through the integers \(d_p\).

## Verifying the width calculation

[The reference code](segment_width.py) uses equal diagonals to build its finite template list. It computes the connected weights without iterating through all event subfamilies. For fixed relative object positions with minimum zero and fixed singleton rows, allow left and right extensions \(\ell,r'\) beyond the occupied span. For a subset \(S\) write \(P(S)=1\) if no event on \(S\) fits, zero otherwise. This is the total signed sum over all choices of events. Its connected part satisfies
\[
 G(S)=P(S)-\sum_{\substack{i\in T\subsetneq S}}G(T)P(S\setminus T)
\]
for a fixed \(i\in S\), by separating the component of \(i\). Taking the two first differences of \(G\) in the extension parameters gives the signed contribution whose frame needs exactly those margins. The value at a negative margin is zero. Equal events can be combined for computing \(P\), since only existence matters. We compute differences at the distinct breakpoints of the two margins.

The code restricts consecutive occupied gaps to \(W\) in place of \(L\). To justify this, the private columns of each individual tilted rectangle lie in an interval of span \(W\). With one shared corner its distance outside the hull of the three others is at most the smaller absolute horizontal leg component, at most \((h-1)/2\) since the vertical components have total absolute value at most \(h-1\). Hence two such triples are separated by a gap at most \(h-1\le W\). With two shared corners used in the same role, the four private points make a rectangle. If tilted its span is at most \(W\). For two tilted rectangles with both common points a side, the private sides are perpendicular translates along the common nonaxial direction's perpendicular, so their rectangle is tilted. For a common diameter its length may exceed \(W\), but the two alternative diameters have the same midpoint and each has horizontal span at most \(W\), which suffices. In the mixed case one private side lies within horizontal distance \(W\) of the common midpoint at its own midpoint, and the other private chord has exactly the common midpoint. Each private chord has horizontal span at most \(W\). If their projections are disjoint the gap is bounded by the distance of their midpoints. If they intersect, every gap is bounded by one chord's span. The local axis comparisons use only the horizontal extent of one tilted rectangle. This proves the restriction on gaps. Formula (2) itself only needs the simpler bound \(L\).

Run from the root of the checkout.

~~~sh
python research/001/segment_width.py
python research/001/segment_width.py 4 6 --surplus 4
~~~

The first check agrees with literal presentation comparison for every size on \(4\times4\). From size zero up the nonzero counts are \(1,16,120,560,1720,3228,2796,316\). An additional comparison using minimum surplus \(-m\) agrees with enumeration of all \(2^{20}\) subsets on both \(4\times5\) and \(5\times4\). The nonzero counts in order of increasing size are \(1,20,190,1140,4673,12874,21394,16420,1810\). The second command gives zero, zero and 26 at the row bound for widths four through six. For large heights the recurrence is a formula, not a practical way of tabulating all widths. The [seven-row computation](seven_row_completion.md) instead works directly with the segment conflicts and yields a short size formula.
