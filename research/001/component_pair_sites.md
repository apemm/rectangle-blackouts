# Placing a prescribed pair among retained letters

12 December 2026

Use the same \(h,\nu,e\) as in [component replacement](component_replacement.md). Put \(\zeta=\nu/2\). Use an interval \(I\) of length \(L\) and enlarge it by at least \(2L\) on each side. I will place a double of **specified** rows \(a,b\) of opposite actual colors somewhere in \(I\). The test here is against the retained letters alone, leaving all other columns temporarily empty. All remote owners are already tested. I additionally forbid any tilted triple of retained points with missing corner in the new column.

**Lemma.** For every fixed family of at most \(\exp(h^{1+\zeta/10})\) sets \(F\) of at most \(h^{2-\zeta}\) columns of the enlarged interval, the following holds under independent original letters with atoms at most \(3/h\). Except for probability \(\exp(-\Omega(h^{1+\zeta/5}\log h))\), simultaneously for every \(F\) and every pair, at most \(O(h^{2-\zeta/2})\) positions \(x\in I\setminus F\) fail any of the following tests.

1. No tilted rectangle with three black points on \(F\) has its fourth vertex in column \(x\).
2. Neither added point is part of a nonhorizontal black chord with a vertical rival, or a tilted triple with two points on \(F\).
3. No mixed comparison is made by one added point and three points on \(F\).
4. The two added points together cause no further violation with prescribed points on \(F\).

The family can use the covering product, before its letters are exposed. For a legal original word, passing these tests **and checking horizontal black chords separately** is sufficient for all comparisons supported on the retained letters and the new column. I give details since a power saving for the number of bad **rows** at a given column would not imply this result.

## Averaging over possible columns

The first assertion is [the forced-color estimate](owner_two_sided.md#a-change-of-color-with-all-three-black-points-kept). For the rest fix \(F,a,b\). Use the same successive expansion of the number of bad columns, maintaining a list \(S\) of at most \(h^{1+\zeta/5}\) exposed original points of \(F\). A site with a fully witnessed failure may be charged once. Otherwise sum over witnesses, charging \(3/h\) per new required letter. Terms are expanded as pointwise upper bounds with the failure indicator maintained. At each prefix omit columns within \(h^{0.99}\) of \(S\). Also omit columns with more than \(h^{0.04}\) pins within \(100h^{1.02}\). The cost is \(O(h^{1.99+\zeta/5}+h^{1.98+\zeta/5})\).

All scale and divisor factors are \(h^{o(1)}\). For spans in \([D,2D)\) above \(h^{1.02}\) write \(J=C h^2/D\), so that \(J=O(h^{0.98})\). Shorter spans use the local \(h^{0.04}\) budget.

## One prescribed point

Take \(Y=(x,y)\) with \(y=a\) or \(b\).

**Vertical rival.** Its other point on \(F\) is within \(h\). With that column fixed there are \(h^{1+o(1)}\) choices of gap and row difference by factoring the square of the gap, for total cost \(|F| h^{o(1)}\) after paying \(3/h\). With its point exposed instead, the row difference is fixed and nonzero, so factoring the difference of two squares gives divisor counts for the gap. The zero difference is deliberately omitted.

**Tilted triple with \(Y\).** With neither other point exposed, choose one of its columns in \(F\), the vertical changes and the factorization of their product. The fixed height \(y\) and chosen column fix both translations. This costs \(|F|h^{o(1)}\) after paying \(h^{-2}\). With one point exposed, its difference in height from \(y\) fixes one vertical change or their signed sum. There are \(h^{1+o(1)}\) shapes per exposed point. Paying for the remaining requirement gives total \(|S|h^{o(1)}\).

With two exposed points, for a given pair there are divisor counts of positions for \(Y\). Opposite points specify the norm and midpoint. For adjacent points the perpendicular translate giving \(Y\) is fixed by its height since the vertical step is nonzero. On short spans there are \(O(|S| h^{0.04})\) relevant pairs by the first exclusion. On a longer span the short partner of \(Y\) cannot be exposed since \(J<h^{0.99}\), so both exposed points form the far pair. There are \(O(|S|J)\) such pairs.

**Mixed comparisons.** Use the side and diameter notation of [the mixed proof](bridge_two_sided_mixed.md). With no pins choose one of the three columns in \(F\) and use the \(h^{2+o(1)}\) shapes from the [original count](bridge_cut_dispersion.md#one-factor-in-a-moment). Both translations are fixed. The cost is \(|F|h^{-1+o(1)}\). With one pin the same argument gives \(|S|h^{o(1)}\).

With two pins forming a complete chord the norm gives the other vector up to divisor counts. The height \(y\) then fixes the vertical midpoint displacement, and perpendicularity fixes the horizontal one since \(U_x\ne0\). The cost is at most \(|S|^2h^{-1+o(1)}\). With two pins on different chords and \(U_y\ne0\), the [Gaussian divisor bound](bridge_mixed_gaussian.md) gives \(h^{o(1)}\) shapes at each choice of \(g=\gcd(U_x,U_y)\le h\). On short spans the pair count is \(O(|S|h^{0.04})\). At a longer span with \(|U_x|\ge l/5\), where \(l\) denotes the span, both pins are far since the near partner is within \(J\) of \(x\). The pair count is \(O(|S|J)\). In both cases \(h\) choices of \(g\) are paid for by the last unexposed point. When \(|U_x|<l/5\) at a long span, use all \(|S|^2\) pairs but only \(O(J)\) choices of \(g\). This gives cost at most \(|S|^2 h^{-0.02+o(1)}\).

For \(U_y=0\) the short spans and long-side cases have the same pair counts. With pins \(A,C\) on different chords write \(C-A=(p,q)\) and orient the vectors from the pins. Then \(V_x=U_x-2p\) and \(V_y^2=4p(U_x-p)\). Since \(p\ne0\), choosing \(V_y\) gives at most \(O(h)\) possibilities. A horizontal side cannot be in the short-side case of a long span.

With three pins, some chord is complete and its two pins give divisor counts for \(Y\) by the fixed-height argument above. At short spans use the local pair count. At larger spans, either a pin lies within \(J\) of \(x\), already excluded, or the near chord is the diameter and the complete far side has horizontal width at most \(J\). Thus \(O(|S|J)\) pairs suffice there.

## Both inserted points

If two vertices of one tilted rectangle are in column \(x\), they form a vertical diameter. Its other diagonal is determined up to divisor counts. Exclude all positions where any of the other two columns of such a rectangle belongs to \(F\). This costs \(|F|h^{o(1)}\) by translation for fixed \(a,b\). This covers a tilted triple with both added points, a hidden rectangle with both, and the horizontal set-aside test. In a six-point test with one added point per triple the preceding one-point triple exclusion already applies. The oblique set-aside test is covered by the hidden or mixed case. For two tilted rectangles with a common side in both, their private sides themselves bound a hidden rectangle. A pair of common diagonals gives the hidden test too.

It remains to consider a mixed comparison using both added points. If they form the private diameter, the side vector follows by norm in \(h^{o(1)}\) ways and \(U_y\ne0\) unless the side is horizontal. For any given vector the midpoint displacement has at most \(O(h)\) choices since \(U_x\ne0\) and its vertical coordinate is \(O(h)\). With no pins the cost summed over \(x\) is at most \(O(h^{2+1-2+o(1)})\). With one pin, use the same shapes with translation fixed by that pin, at cost \(|S|h^{o(1)}\). With both other points pinned they are on a side with one of the specified vectors. There are at most \(|S|h^{o(1)}\) such pairs, and their heights fix the displacement to the given diameter. This argument does not require the vertical diameter still to fit in the strip after translating it.

Otherwise the two added points are on different chords. Take them as their initial points \(A,C\), and put \(U=(r,s), V=(q,t)\). Then
\[
        r(q-r)+s(t-s+2(C_y-A_y))=0,\qquad r^2+s^2=q^2+t^2.
\]
Here \(q,r\) are distinct nonzero integers since the other columns are singletons distinct from \(x\), so \(s\ne0\). The Gaussian bound with \(C-A\) fixed gives \(h^{1+o(1)}\) shapes by summing over the content. With zero or one pin use the preceding shape counts. With two pins the ordered pair fixes \(q-r\ne0\) and \(s,t\), so fixes \(r\) and \(x\). At short spans use the local pair bound. At a long span the two vectors themselves cannot be the two separated clusters since they start at the same abscissa. The two pins are the opposite cluster of width \(J\). Their count is \(O(|S|J)\).

## The exceptional columns and the exceptional rows

Altogether the terms have sum at most
\[
       (|F|+h^{1.98+2\zeta/5})h^{o(1)}
                                \le h^{2-\zeta+o(1)} .
\]
The omissions at each step cost \(o(h^{2-\zeta/2})\) columns. Consequently on the event of more than \(h^{2-\zeta/2}\) failures of tests 2 to 4, the sum over remaining columns multiplied by \(2h^{-2+\zeta/2}\) majorizes the event there. Its multiplier in the expansion is at most \(h^{-\zeta/3}\). After \(\lfloor h^{1+\zeta/5}/4\rfloor\) steps, exposing at most three letters per step, the stated probability follows. The number of pairs and the size of the prescribed family are absorbed. This proves the lemma.

There is a precise extra test for a horizontal chord in row \(y\). If \((p,y)\) is retained, exclude
\[
       x=p\pm2j,\qquad 1\le j\le\min(y-1,h-y),\qquad
                       c_\pi(y-j)\ne c_\pi(y+j).               \tag{2}
\]
These are exactly the possible horizontal black chords with vertical rivals. For the unedited quadratic coloring the last condition is simply \(j\) odd. At most \(2r\) values of \(j\) can differ from this rule for a cut at distance \(r\).

For any given \(F\), call a row heavy if at least \(h^{1-\zeta/2}\) of its retained letters occur there. There are at most \(h^{1-\zeta/2}\) heavy rows. On every other row (2) adds \(O(h^{2-\zeta/2})\) exceptional columns, which is within the previous bound. In the next [insertion proof](component_insertions.md) I keep test (2) in its literal form for heavy rows. This is the only exclusion in the present lemma that need not have a power saving for a specified pair.
