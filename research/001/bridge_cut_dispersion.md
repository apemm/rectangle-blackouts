# Choosing many cuts for the four-point bridge tests

12 December 2026

A fixed cut can be expensive to clear. To bound the number of words where **many** cuts are expensive, one can move the cut after every moment expansion. This gives a probability loss large enough to absorb the ordinary entropy deficit of order \(h^{-1}\log^C h\) per column. I prove this here for hidden rectangles and a class of mixed tests. No phase assumption enters the estimate.

## Statement

In a word of \(n\ge 10h^2\) columns sample the rows independently, with every atom of every marginal at most \(3/h\). Consider the following four-point families in distinct columns of horizontal span at most \(2h^2\), all rows in \([1,h]\).

* The vertices of any tilted rectangle.
* A side with vector \(U=B-A\) and a diameter with vector \(V=D-C\) from a mixed test. Put \(H=C+D-A-B\). Require \(U_x\ne0,\ |V|=|U|,\ U\cdot H=0,\ V\ne\pm U,\ H\ne0\). If the horizontal span is greater than \(h^{1.02}\), require also that \(|U_x|\) be at least one fifth of the span.

The mixed definition can overcount, since we ignore further tests on the common points. At a cut just before column \(x\), retain only the past \(i<x\). For each future column \(v\ge x\) let \(Z_{xv}\) measure the conditional load at \(v\) of the listed configurations crossing this cut. Discard those missing \(v\) or inconsistent with the past. For \(s\ge2\) future points count \((3/h)^s\) per configuration. For one future point count \(3/h\) per **distinct** row it can prescribe at \(v\). This merging suffices for a local lemma since all copies of the same one-variable event can be replaced by one. We may allow future columns past the end of the word.

**Proposition.** For any fixed \(\eta>0\) and sufficiently large \(h\), the probability of at least \(nh^{-0.0002}\) cuts with some \(Z_{xv}>\eta\) is at most
\[
                    \exp(-n h^{-1+0.0001}).
\]
The reverse statement for a retained future holds by reflection. For example, in a product of alphabets of sizes \(h/2+O(\log^C h)\), imposing the exceptional event leaves exponentially fewer words than a growth rate of \(h/2-O(\log^{C'} h)\) for any fixed \(C,C'\). One may sum this bound over \(\exp(n h^{-1}\log^{C''}h)\) such products. This last observation only applies if a covering by that many products is available.

## Previously exposed letters

Take \(k=100000\) and \(m=\lfloor nh^{-1+0.0001}\rfloor\). Let \(S\) be any list of at most \(3km\) previously exposed letters at distinct positions. We specify available cuts depending on this list. All counts are uniform in the values of these letters. Ignore multiplicative factors \(h^{o(1)}\) from dyadic sums, divisors of nonzero polynomially bounded integers, representations as sums of two squares, and bounded choices of roles.

First discard cuts within \(h^{0.99}\) of \(S\). At each dyadic length \(D\) from \(1\) through \(2h^2\) discard cuts with more than \(h^{0.001}(1+D/h)\) members of \(S\) within \(10D\). Double counting incidences costs \(O(|S|h^{0.99}+|S|h^{1-0.001}\log h)=o(nh^{-0.0002})\) cuts. Even after adding up to \(3k\) fresh past letters during a moment at an available cut, the number of exposed letters within \(10D\) is bounded by
\[
                      M_D=h^{0.002}(1+D/h).
\]

Group spans in \([D,2D)\). For spans above \(h^{1.02}\) the points split into two pairs of horizontal widths at most \(J=C_0 h^2/D\), separated by distance comparable to \(D\), for an absolute constant \(C_0\). Indeed the product of the horizontal leg displacements of a tilted rectangle has magnitude at most \(h^2\). For a mixed test, \(|U_x H_x|\le 2h^2\) and \(\big||U_x|-|V_x|\big|\ll h^2/D\). The two endpoints at each end of the chords form a pair. In particular \(J<h^{0.99}\) eventually. A previously exposed letter from \(S\) in the pair of the future column \(v\), if it is in the past, is impossible. A fresh one is possible.

### Two extra exclusions for very long spans

In the following incidence counts restrict to \(D\ge h^{1.49}\). A potential near pair consists of a past column \(u\) and a future column \(v\) with \(1\le r=v-u\le J\). The cut can occupy at most \(r\) positions. Count completions of two far points in \(S\) to such near pairs, with roles included and with no requirement on the near rows other than the one stated below. In a hidden rectangle with \(r\ge h^{0.1}\), write the short vector as \(g(p,q)\) in primitive form, \(g>0\). Omit completions with \(|p|<h^{0.05}\) from this count.

The total number of completions, weighted by possible cuts, is
\[
           \ll |S| h^{o(1)}
             \left(J^2 h^{0.95} + J h^{1.1} + J^3\right).       \tag{1}
\]
Indeed a first far point has at most \(O(J)\) far partners. For a tilted rectangle the long translation is an integer multiple of \((-q,p)\), giving \(O(h/|p|)\) choices. Small \(r\) costs at most \(h^{0.1}\) cuts. Otherwise the restriction on \(|p|\) gives the first term.

For a mixed test orient both chords from their far points. Write \(R=(a,b)\) for the displacement between these points, \(0<|a|\le J\), so \(H=2R+V-U\). If \(U_y\ne0\), write \(U=g(i,j), H=t(-j,i)\) with \(g>0\), \((i,j)=1\). As in (4) of [the rate sum](counting_rate_sum.md), putting \(B'=ia+jb\) gives
\[
 4gB'=(tj+2a)^2+(ti-2b)^2,\qquad B'\mid(a^2+b^2)(tj+2a)^2.
\]
Here \(B'\ne0\) since \(V\ne U\). The divisibility follows by multiplying the equality by \(a^2\) and using \(a(ti-2b)=tB'-b(tj+2a)\). For \(tj\ne-2a\), factoring the \(O(J)\) possible nonzero products \(tj=-H_x\), then choosing \(B'\), determines \(i,g\) in \(O(Jh^{o(1)})\) ways. For \(tj=-2a\), one has \(V_x=U_x,\ V_y=-U_y,\ ti+2gj=2b\). After factoring \(tj\), either \(i\) or \(g\) determines the other. Their respective ranges have lengths \(O(h/|t|)\) and \(O(h/|j|)\), giving \(O(h/\sqrt{|a|})\) choices. For \(|a|<h^{0.1}\) use the trivial \(O(h)\) bound but only \(O(h^{0.1})\) far partners.

If \(U_y=0\), then \(H_x=0\) and \(4U_x a=4a^2+(H_y-2b)^2\). The integer \(H_y-2b\) has size \(O(\sqrt{D|a|})\), and is a multiple of \(\prod_{\ell^e\parallel |a|}\ell^{\lceil e/2\rceil}\ge\sqrt{|a|}\), over prime powers. This gives \(O(\sqrt D)\) choices. For \(D\le h^{1.9}\) this is at most \(O(h^{0.95})\). For \(D>h^{1.9}\) use \(O(h)\) and \(J=O(h^{0.1})\). This proves (1).

Discard cuts incident to at least \(h^{0.99}\) counted completions at this scale. Since \(J\ll h^{0.51}\), (1) divided by \(h^{0.99}\) is \(o(nh^{-0.0002}/\log h)\).

A second exclusion concerns horizontal \(U\) at \(D\ge h^{1.8}\). Count column patterns for which one far column belongs to \(S\), ignoring all rows. For each such far column and each near gap \(r\le J\), both near and far gaps are \(r\) since \(H_x=0\). The long lengths differ by \(2r\), and
\[
                        V_y^2=4r(|U_x|-r).
\]
Thus \(O(h)\) choices of \(V_y\) determine the column pattern up to bounded roles. Including cuts costs \(O(|S|h J^2)\). Discard cuts with at least \(h^{0.99}\) such patterns. As \(J\ll h^{0.2}\), this again costs \(o(nh^{-0.0002}/\log h)\). In particular the total number of discarded cuts is less than \(nh^{-0.0002}/2\).

## One factor in a moment

At an available \(x\) take any \(v\ge x\) and up to \(3k\) fresh past letters in addition to \(S\). Expand one factor \(Z_{xv}\) under these pins, revealing only the remaining past letters of a chosen witness. For a one-future-letter test and a given target row already witnessed by three pins, use just that witness. For other target rows take a union bound over witnesses. This gives a nonnegative upper bound pointwise. I claim the sum of its terms, with each newly revealed past letter charged its independent probability, is at most \(h^{-0.003}\).

If \(j\) of the past letters of a configuration are pinned, charge \(O(h^{j-4})\) for it. At \(j=3\) count distinct target rows. Pins in the future belonging to \(S\) play no role. The full shape counts, with horizontal translation fixed by \(v\), are \(h^{3+o(1)}\) without pins and \(h^{2+o(1)}\) for one specified pin. Indeed for a rectangle factor the product of its two nonzero vertical changes to obtain the horizontal changes. For mixed tests with \(U_y\ne0\) do this for \(U,H\), then use the norm of \(U\) for \(V\). When \(U_y=0\), factor \(V_y^2=(U_x-V_x)(U_x+V_x)\ne0\), and allow \(O(h)\) values for \(H_y\). Without a pin there is one more vertical translation.

For two specified pins the count is at most \(h^{1+o(1)}\). A diagonal determines the other diagonal up to representations of its norm. A known side leaves one vertical change to choose. One fully pinned mixed chord fixes the other vector up to its norm and leaves at most \(O(h)\) choices of \(H_y\). With pins on different chords, choose the row at \(v\). Three pins give at most two mixed completions per role, by intersecting the perpendicular bisector of the side with the circle about the known diameter endpoint, or by imposing the known side length and \(U\cdot(P-A)=|U|^2/2\) for diameter midpoint \(P\). Three corners of a rectangle determine the fourth up to role.

These bounds prove the claim at all spans at most \(h^{1.02}\), since \(M_D\ll h^{0.022}\) there, and prove the zero-pin case in general. For larger spans the pair containing \(v\) is called near. All exposed past points lie within \(2D\) of the cut, and any near pin is fresh. There are at most \(M_D\) exposed far points.

* **One pin.** A near pin costs at most \(O(k)\) choices. With a specified far pin, the number of shapes is \(O(hJ h^{o(1)})\). For hidden rectangles the long horizontal leg is determined to within \(O(J)\) by the two columns. At each choice, its two vertical leg changes have product divisible by this long length \(d\), hence at most \(O((h^2/d)h^{o(1)})\) choices. For mixed tests with the two columns on the same chord, its known horizontal length leaves \(O(h)\) choices of vertical change and the other vector is determined up to norm. When \(U_y\ne0\), the allowed \(H_y\) are multiples of \(|U_x|/\gcd(U_x,U_y)\gg D/h\), giving \(O(J)\) choices. When \(U_y=0\), a known horizontal length leaves only \(h^{o(1)}\) choices of vectors by norm or factoring \(U_x^2-V_y^2=V_x^2\), then \(O(h)\) for \(H_y\). With the columns on different chords, choose \(U_x\) in \(O(J)\) ways. Choose \(U_y\) and then \(V\) by norm. The given columns fix \(H_x\), so \(H_y\) is determined except when \(U_y=0\), when we again allow \(O(h)\) choices instead of the \(U_y\) sum. Thus the cost of a far pin is \(O(M_D hJ h^{-3+o(1)})\).
* **Two pins.** For a rectangle the two points and the column \(v\) of a third determine at most \(h^{o(1)}\) possibilities. With an adjacent pair, the other leg has known horizontal displacement. For mixed pins on different chords the known column \(v\) fixes the horizontal component of one chord. The other component has absolute value within \(O(J)\) of that of the first. When the absolute values differ, factor \(U_y^2-V_y^2=V_x^2-U_x^2\) to obtain \(O(Jh^{o(1)})\) possibilities in all. When they agree, orient the chords from the pins and put \(R=(a,b)\) for their displacement. Then \(V=(eU_x,-eU_y)\), \(e=\pm1\). The equation \(U\cdot(2R+V-U)=0\) is quadratic in \(U_y\) for \(e=1\) and linear for \(e=-1\). An identical zero in the latter case gives \(H=0\). With one complete chord and \(U_y\ne0\), the vector of the other chord follows by norm and \(H_x\) by the known columns, hence \(H_y\) is fixed. There are \(O(M_D(J+k))\) choices of pin pairs, since two far pins must lie within \(J\) of one another. These contributions cost at most \(O(M_D(J+k)J h^{-2+o(1)})\ll h^{-0.018+o(1)}\). The exception of one complete chord and \(U_y=0\) needs one near and one far pin. For \(D<h^{1.8}\) use \(O(kM_D h^{-1+o(1)})\) as above. For larger \(D\) the second extra exclusion gives fewer than \(h^{0.99}\) patterns with an old far pin, and \(O(k^2)\) pin pairs with a fresh far pin. For each allow \(h^{1+o(1)}\) possibilities.
* **Three pins.** A near pin is fresh. At \(D<h^{1.49}\) there are \(O(k M_D^2)\ll h^{0.984}\) triples. Otherwise, if one far pin is fresh there are \(O(k^2 J)\) choices since the other far point lies within \(J\). When both far points are old, the first extra exclusion bounds the counted completions by \(h^{0.99}\). The omitted hidden rectangles have \(r\ge h^{0.1}\) and \(|p|<h^{0.05}\). For a fixed near pin and fixed \(v\), \(g=r/|p|\ge h^{0.05}\) has \(h^{o(1)}\) choices as a divisor of \(r\). The target row differs from the near pin by a multiple of \(g\), so these rectangles give at most \(O(kh^{0.95+o(1)})\) distinct targets.

After summing scales all bounds give the claimed saving.

## Moving the cut

Write \(E\) for the exceptional event of the proposition and \(\delta=h^{-0.0002}\). At any stage with the current exposed list \(S\), pointwise
\[
 {\bf1}_E\le
   \frac{2{\bf1}_E}{\delta\, n\eta^k}
             \sum_{x\ \mathrm{available}}\ \sum_{v=x}^{x+2h^2} Z_{xv}^k .
\]
Indeed at least \(\delta n/2\) bad cuts are available on \(E\). Expand the \(k\) factors for each \(x,v\) successively as above. Every branch fixes at most \(3k\) fresh letters. Under conditioning on the old list only, multiply by the probabilities of the fresh prescriptions and leave the conditional probability of \(E\) at the new list unevaluated. The total multiplier of these child probabilities is bounded by
\[
          \frac{2(1+2h^2)}{\delta\eta^k} h^{-0.003k}\le h^{-10}.
\]
Availability is recomputed from the new list before taking the next moment. All choices depend only on exposed letters and fixed witness indices, so the remaining letters always have their original product law before imposing \(E\). Iterate \(m\) times and bound the final conditional probabilities by one. This gives \(h^{-10m}\), proving the proposition.

## Scope

The [long translation argument](bridge_long_mixed.md) covers the other mixed comparisons. A bridge in the full graph must also handle six-point tests and tests involving owners. A successful connection requires compatibility of the new buffer with the old word and a connection to the boundary at the other end. The estimate above addresses just the listed geometric obstructions to the first step. It gives no single asymptotic on its own.
