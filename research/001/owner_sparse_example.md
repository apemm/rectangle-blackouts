# A propagating sparse family for fixed-fraction owner thresholds

12 December 2026

Here is a limitation on the [directed stopping rule](owner_directed_chain.md). I give a sparse legal set of points for which a rule activating a position when **any fixed fraction less than one** of its color alphabet is banned would propagate indefinitely. Every activation uses earlier pairs of already available points. The rule leaving fewer than \(h^{1-\sigma}\) allowed rows is stronger and is not contradicted.

The example uses the owner tests of a balanced cut within \(O(\log h)\) edits of a quadratic cut. The tested rows at each destination are ordinary rows of the **original actual color there**, as in same-color replacement. A color change prescribed in advance at some destinations is a different test. The example is a sparse word with blanks. I make no assertion that it extends to a leading singleton component.

## The sparse set

For an odd prime \(p\) tending to infinity let \(m=4p\), let \(s\asymp\log p\) be even, and put \(h=ms,\ A=ms/2+4\). Use all translates by horizontal multiples of \(m\) of the following four points, expressed as \((j,A+m z)\) with
\[
                      (j,z)=(0,0),(1,1),(3,-3),(4,-2).
\]
There are \(O(h\log h)\) of these points in any interval of length \(L=2(1+\lfloor(h-1)^2/4\rfloor)\).

Start with \(Q(y)=\binom y2\bmod 2\). On the lattice \(A+m\mathbb Z\) in the strip set the actual color to \(z\bmod2\). All these rows originally had color zero. To restore balance change equally many color-one rows to zero outside \(A+(m/2)\mathbb Z\), which is possible since only \(O(\log h)\) edits are needed. No other rows change. The four original letters in each period have actual colors \(0,1,1,0\) respectively. Thus just the second position in each group disagrees with the clock \(Q(x)\).

## Legality on the given points

There is no tilted triangle. At any proposed turn the two horizontal differences have product divisible by \(p\), since all vertical differences are multiples of \(m\). One horizontal difference is therefore zero modulo \(p\), so the corresponding points have the same \(j\) and height, impossible for a tilted leg. This also excludes hidden rectangles and six-point tests. An axis rectangle cannot have a hidden corner set with two black points in the same column.

For a mixed comparison, write \(U,V\) for the private side and diameter vectors and \(J\) for the difference of their endpoint sums. Their squared lengths agree and \(U\cdot J=0\). Modulo \(p\) the two horizontal differences agree up to sign. If one vanishes, both chords are horizontal and parallel, impossible. Otherwise orient them to have equal horizontal differences modulo \(p\). Now \(J_x=0\bmod p\), so both corresponding pairs of endpoints have the same \(j\), by their sums and differences. Thus the signed vertical changes are equal. Equality of norms forces the same signed horizontal changes as well, since negation would contradict the chosen nonzero residue. Parallel vectors cannot give a mixed comparison.

A chord between distinct \(j\)'s has horizontal gap \(d\) not divisible by \(p\) and a nonzero vertical change divisible by \(p\). If its length \(D\) were integral and at most \(h-1\), one of \(D-d,D+d\) would be a positive multiple of \(p^2\), since their product is divisible by \(p^2\) and \(p\nmid 2d\). Both are at most \(2h<p^2\). Thus no such chord has a vertical alternative. For a chord at one height \(A+m z\) the gap is a multiple \(km\). When \(k\) is even, the two vertical endpoints, if in the strip, have lattice indices of the same parity. When \(k\) is odd they lie in the other class of \(A+(m/2)\mathbb Z\) and retain equal \(Q\)-color, since their difference is a multiple of four. Neither chord gives a forbidden owner.

## Every site is activated

Fix a destination at \(v=tm+j\), in row \(Y=A+m z\). Among the other three points of the same period there is a partner for each of the two slopes \(+m,-m\) whose horizontal separation has absolute value one or three. Indeed the four index pairs are a parallelogram with edge vectors \((1,1)\) and \((3,-3)\) in the \((j,z)\) plane. The partner has the opposite actual color, since its \(z\) differs by an odd number.

For any integer \(k\ge1\), take the earlier copy of that pair \(k\) periods to the left. For slope \(\sigma m\) translate the two points by
\[
                              (km,-\sigma k).
\]
This is perpendicular to their joining segment. The first projected point has column \(v\) and row \(y=Y-\sigma k\). Thus every row other than \(Y\) is reached in one of the two directions. If
\[
                       1+3m\le y\le h-3m ,
\]
the row \(y'\) of the projected partner also lies in the strip. The two projected rows agree modulo four. If \(y\) is ordinary of the prescribed actual color at \(v\) and \(y'\) is ordinary too, the projected partner has that same reference and actual color. The actual letter in its column has the opposite color. Hence the earlier black pair forbids \(y\) by the triangle owner test. The replacement uses only that partner column's prescribed color.

At most \(O(\log h)\) further candidate rows are lost by the ordinariness requirements. For fixed \(\gamma>0\) discard all \(k\) with \(km<h^{2-\gamma}\) to require ultra-long spans as well. This costs at most \(O(1+h^{2-\gamma}/m)=o(h)\) candidates. The remaining sources are strictly earlier than the destination, and the full span \(km+3\le hm+3\) is less than \(L\) for large \(h\). At least \(h/2-O(m+\log h+h^{2-\gamma}/m)=h/2-o(h)\) distinct rows are therefore forbidden at every destination.

Seed an interval of length \(L\) with the given sparse points and activate subsequent listed columns from left to right. Both endpoints of every source used above are already available at its turn. This proves indefinite propagation under any fixed-fraction rule. The example uses a single primitive vertical step \(m\), so it necessarily fails the stricter upper-band condition of the directed chain proposition. In particular, for the rightmost column of a group both partners lie to its left, exactly where the upper-band argument prevents their use.
