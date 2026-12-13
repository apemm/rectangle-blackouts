# Ending a quadratic continuation with fewer blanks

The later [ascending construction](excursion_ascent.md) removes the terminal blanks throughout the polylogarithmic range of this note.

Let \(c_0(y)=\binom y2+wy+z\bmod 2\) be the reference coloring, and let \(r\) count the rows on which the actual cut \(c\) differs from \(c_0\). Call the other rows ordinary. I use the [vacancy bridge](vacancy_bridge.md) with its length \(L=2(1+\lfloor(h-1)^2/4\rfloor)\) and the full set of owner tests. The statements below concern the **terminal** part of the bridge. The first \(L\) letters must still be chosen jointly with the rest by the local lemma, using the small crossing loads of that note. A previously fixed legal block need not have these loads.

**Proposition.** Suppose \(r=O((\log h)^C)\) for fixed \(C\). For every fixed \(\epsilon>0\) the number of blanks needed after the initial block is at most
\[
                         O_\epsilon((1+r)^{2+\epsilon}).
\]
One can use **zero** blanks after that block if, counting rows from either boundary, one of the following conditions holds.

* Rows 1 and 2 are ordinary and have different reference colors.
* Rows 2 and 3 are ordinary and have different reference colors, and \(c(1)=c(5)\).
* For some \(a\in\{1,2\}\), both \(a,a+2\) are ordinary and \(c(a)=c(a+4)\).

The last alternative uses two rows at distance two. It has no restrictions on the rows between them. Reversing the numbering in the hypotheses also reverses the reference coloring, which stays quadratic. If the terminal constant history is in row \(h\), append \(L\) letters in row 1. This final two-level chain passes the tests for every cut.

## Stopping the height decrease

Take \(K=C_\epsilon(1+r)^{1+\epsilon/2}\) for a sufficiently large constant. Follow the height schedule of the vacancy bridge until the first height at most \(2K\). It is at least \(K\). The transition estimates in that proof only used comparability of successive heights, ordinary alphabets of size comparable to the current height and small loads \(O((1+r)H^{-1+o(1)})\) at each local height \(H\). To see uniform smallness, take a fixed \(\delta>0\) with \((1+\epsilon/2)(1-\delta)>1\), bound each load by \(C_\delta (1+r)H^{-1+\delta}\), and increase \(C_\epsilon\) so that the result is below the required constant. The atom bounds also hold from this choice. Append \(\lceil100K^2\rceil\) blanks and then row 1. The final block and row 1 have all required heights at most \(2K\), so all auxiliary corners have heights at most \(4K\). The gap exceeds the resulting frame span, just as in the original proof. This establishes the first claim.

## The periodic endings

Use the first two choices of the proposition with the corresponding two-row quadratic anchors of [the periodic phase argument](periodic_protected_components.md#the-periodic-anchors). In each case repeat the lower letter twice, then the higher letter twice, in the appropriate shift to stay on the same quadratic clock. End after a whole pair of lower letters and continue with row 1. In the first case no horizontal chord admits a vertical diameter in the strip. In the second the only possible one has endpoints 1 and 5, which explains the actual color assumption. The geometric checks are unchanged.

In the third case use the same pattern with lower and higher letters \(a,a+2\), respectively. The reference colors differ since \(c_0(a+2)=1+c_0(a)\). Again choose the cyclic shift to match the clock, and end with two lower letters before continuing at row 1. Use at least \(L+4\) periodic letters before the constant tail in all cases. Here are the checks for distance two.

A tilted triple on the two levels must have a horizontal diagonal, so the two equal-height points have gap four and the remaining point is at their middle column. A base at \(a\) would complete below the board. A base at \(a+2\) completes at \(a+4\) and has its turn at \(a\). Each such completion determines the whole triple and has the same actual color as its column's singleton. There is no hidden tilted rectangle or six-point collision. The only possible horizontal chord with a vertical rival has gap four at the upper level, with vertical endpoints \(a,a+4\). Gaps of two on a single level never occur. A chord of vertical change two and nonzero horizontal length has nonintegral length, by factoring a difference of squares. A mixed comparison cannot have one horizontal private chord and one of vertical change two for this same reason. Two nonhorizontal private chords have the same midpoint height, which by perpendicularity would force zero midpoint displacement. Two horizontal ones would be parallel, impossible for a mixed comparison.

For \(a=1\) the check persists across the join. The only new horizontal chords lie in row 1 and a new triple with its base at the higher level cannot meet the join. For \(a=2\), the word ends with \(4,4,2,2\) before the constant ones. A vertical rival using a black point of row 1 is impossible, since the vertical diameter extends strictly below the lower endpoint of any nonvertical chord. No tilted triple with two row-one points can use a point before the join, since a turn off their horizontal segment must be between them horizontally. With just one row-one point, the two earlier points must have different heights. A turn in row 1 is impossible since the other points are both to its left and above it in height. A turn at 4 completes below the board. For a turn at 2 the row-four point must be to its right, and the horizontal distances to rows 4 and 1 have product two. This would force the last two pre-join letters to be 2 and 4, excluded by our choice.

Finally the private chords of a mixed comparison have row sums of the same parity since the displacement of their midpoints is integral. A chord with exactly one row-one endpoint therefore requires a second such chord. Equal absolute vertical changes give parallel chords. Changes one and three require horizontal lengths three and one, respectively, by factoring the difference of squares equal to eight. The row-four point cannot be that close to the constant tail. A horizontal chord in row 1 and a chord entirely before the join were already ruled out by the length check. This proves legality of the full deterministic ending.

## Crossing from random letters into the periodic ending

Use the ending directly after the initial \(L\) new columns, with no height decrease. An event meeting the earlier past cannot reach a periodic letter. No event involving a random letter can reach the terminal join to row 1. In this calculation the random letters have their original bound \(3/h\) on atom probabilities.

For the ordinary four- and six-point tests the [bounded-anchor count](periodic_protected_components.md#forcing-a-block-of-bounded-rows) gives load \(h^{-1/3+o(1)}\) at any random variable. Its calculations allow any fixed bound on the anchored rows. In particular the crossed-chord estimate uses only a bounded height and a bounded difference of anchor heights. The possibility that three private points of a six-point test belong to the anchor is included in that count. The deterministic legality just checked excludes configurations with no random prescription.

For a triangle causing an owner conflict at the interface the missing height must be exceptional. All singleton letters there are ordinary and follow the common clock. With one prescribed anchor point, fixing its bounded row and the exceptional row determines a vertical leg or the sum or difference of the two vertical legs. There are \(O(rh)\) choices before factoring their product for the horizontal displacements. The column of a given random point fixes translation. Two random letters pay \(O(h^{-2})\). With two prescribed anchor points the three known rows leave only \(O(r)\) choices up to divisor factors and one random letter pays \(O(h^{-1})\). A triple wholly in the anchor completes within its own column interval by the direct check above. Events with no anchored black point use the ordinary random triangle estimate. In each case the contribution is \(O(r h^{-1+o(1)})\). We need not include a replacement variable as an event dependency because its color is prescribed in advance.

For a forbidden vertical diameter from one anchor row \(A\le4\) and a random row \(Y\), let its lower endpoint be \(e\). Then \(1\le e<A\) and the horizontal distance \(d\) satisfies
\[
                         d^2=4(A-e)(Y-e).
\]
For each of the boundedly many \(A,e\), write \(A-e=bu^2\) with \(b\) squarefree. Then \(Y-e=bv^2\), so a given random column sees \(O(\sqrt h)\) possible pairs of row and anchor column. The load is \(O(h^{-1/2})\), even if every such lower endpoint is exceptional.

The added loads are \(o(1)\). Keeping the same independent variables, crossing exclusions at the initial cut, and twice-probability local lemma as in the vacancy bridge gives the zero-blank terminal extension.
