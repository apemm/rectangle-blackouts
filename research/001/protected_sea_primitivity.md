# The dominant component in a protected singleton alphabet

Number the rows from one. Fix the partition into odd and even rows, and first allow only odd rows as singleton letters. Write \(a=\lceil h/2\rceil\), \(W=1+\lfloor(h-1)^2/4\rfloor\) and \(L=2W\). A word must pass all local rectangle tests, including tests against the full set of opposite-parity owners. At the actual ends we test rectangles contained in the board. Let \(s_h(n)\) count these words of length \(n\).

**Theorem.** For every sufficiently large \(h\) the singleton history graph restricted to these \(a\) letters has just one strongly connected component of maximum spectral radius. This component contains the loop \(1^L\), so it is primitive. In particular, for some \(b_h>0\) and \(\theta_h<\lambda_h\),
\[
 s_h(n)=b_h\lambda_h^n+O_h(\theta_h^n),\qquad
                a\exp(-h^{-1+o(1)})\le\lambda_h\le a.
\]
The assertion also holds with the same estimates for any subset of odd rows of size \(a\gg h\) containing row one, now using its own alphabet size \(a\).

For the unrestricted parity singleton graph the component containing \(1^L\) therefore has rate at least \(\lceil h/2\rceil\exp(-h^{-1+o(1)})\). It admits all the individual parity doubles on return paths. For fixed large \(h\), if \(\rho_*\) is its rate, then
\[
                         a_h(m)\gg_h m^{q_h}\rho_*^m.
\]
Here \(a_h(m)\) counts optimal blackouts and \(q_h=\lfloor h^2/4\rfloor\). These are lower bounds for the full counting problem. The theorem about a unique maximal component concerns only the indicated alphabet.

## Which events can occur?

The forbidden events for the odd alphabet can be taken to have four or six prescribed letters. A list requiring different rows of the same singleton column is impossible and is dropped. We use the following supports.

* Four corners of a tilted rectangle are black.
* The four private corners in a side and diagonal comparison are black. Here the comparison is between two rectangles with a common pair of corners, used as a side by one rectangle and as a diagonal by the other.
* Two distinct tilted rectangles have just one common corner, and all six other corners are black.

The local tests require the absence of hidden tilted rectangles. The last two events give identical presentations even if some common corners are themselves black. Conversely, for a common pair of corners, two side uses or two diagonal uses would give a rectangle of four private black corners. An axis rectangle cannot be hidden in a singleton word. An axis rectangle cannot show just one point locally. In the test against remote owners, if three tilted corners are black the row of the fourth is odd by the parallelogram equation. It cannot have a remote owner with the odd singleton of its column. For a vertical white pair with the other two tilted corners black, the midpoint gives an even sum of the two white rows. Hence this pair also has no opposite-parity owner. In a side and diagonal comparison a vertical black side is impossible. This proves that the list suffices, using the [strip criterion](../../papers/extremal/sections/sec5_threshold.tex). All its tests fit in \(L+1\) consecutive columns. We may drop repetitions of a prescribed support.

Give the letters initially the independent uniform law. In a fixed column the total probability of events using that column is
\[
                              h^{-1+o(1)}                       \tag{2}
\]
as an upper bound, uniformly in the length. Here and below only upper bounds on these loads are intended. We give details since we will need a version with a prescribed run of ones.

A tilted rectangle has \(h^{2+o(1)}\) shapes up to translation. The two nonzero vertical displacements at a corner are at most \(h\) in magnitude. Their product fixes the product of the horizontal displacements, so the divisor bound gives \(h^{o(1)}\) choices for the latter. This uses \(\tau(k)=h^{o(1)}\) uniformly for \(1\le k\le h^{O(1)}\). In the first and third events choose at most one or two such shapes respectively, then the row translation in at most \(h\) ways. For two shapes identify the common corner first. In all the counts the given column fixes horizontal translation after choosing which prescribed point it contains. This gives \(h^{3+o(1)}\) four-point events of the first kind and \(h^{5+o(1)}\) six-point events.

For the second kind use \(U=B-A\) for the private side, \(V=D-C\) for the private diagonal and \(H=C+D-A-B\). We have
\[
       |U|=|V|,\quad U\cdot H=0,\quad H\ne0,\quad V\ne\pm U,
       \quad U_x\ne0 .
\]
If \(U_y\ne0\), put \(U=g(i,j)\) with \((i,j)=1,\ g>0\), and \(H=t(-j,i)\). We have \(g|j|\le h,\ |ti|\le 2h\). Thus there are \(O(h^2\log^2 h)\) choices of \(U,H\). Each gives \(h^{o(1)}\) choices for \(V\), by the bound \(4\tau(k)\) on the number of representations of \(k\) as a sum of two squares. If \(U_y=0\), then \(H_x=0,\ V_y\ne0\), and
\((U_x-V_x)(U_x+V_x)=V_y^2\). Choose \(V_y,H_y\) in \(O(h^2)\) ways and factor this product. These shapes again give at most \(h^{3+o(1)}\) events. Each prescribed four or six letters has probability \(a^{-4}\) or \(a^{-6}\), giving (2).

## Prescribing an anchor

Now fix a block of \(L\) consecutive columns to row one. We claim that the total probability of events at any other given column, computed under the remaining independent letters, is at most
\[
                             h^{-1/2+o(1)}.                     \tag{3}
\]
An event cannot meet both exterior intervals since the support span is at most \(L\). A support wholly in the anchor is impossible. A single prescribed point of the event in the anchor fixes vertical translation, canceling the loss of one random letter in the preceding counts. A tilted rectangle touches row one at most once. For a six-point event with two prescribed points in the anchor, fix the common corner row. Each of the two shapes now has \(O(h^{1+o(1)})\) choices. Indeed, specifying the row of another corner fixes one of the two vertical side displacements or their sum. The divisor count applies as before. Thus \(h^{3+o(1)}\) events remain with four random letters.

In the side and diagonal comparison, two anchor points cannot form the private diagonal. Its midpoint would be in row one, forcing the common pair and the whole rectangle to be horizontal. If they form the side, the diameter of equal length centered on its perpendicular bisector has both endpoints horizontally between them. These also lie in the anchor and cannot form a nonhorizontal diameter. This also excludes three anchor points. It remains to count a pair of anchor points on different chords.

Here is a short version of the crossed shape calculation, including the possibility that an unprescribed random letter also equals one. Up to translation take the private side to have endpoints \((0,r),(u,1)\) and the private diagonal endpoints \((X,r+\delta),(X+v,1)\). Put \(m=1-r\). Then
\[
        u(2X-u+v)=-m\delta,\qquad
        v^2-u^2=\delta(2m-\delta).                              \tag{4}
\]
We have \(u\ne0\). If \(m=0\), the second equation gives \(u^2-v^2=\delta^2\) with \(\delta\ne0\), so factoring gives \(h^{1+o(1)}\) choices and the first equation fixes \(X\). For \(\delta=0\), either \(X=0\) or \(X=u,\ v=-u\), impossible with two exterior and two anchor positions. Otherwise \(m,\delta,2m-\delta\) are nonzero because \(r,r+\delta\ge1\).

Set \(g=(|u|,|m|)\) and \(b=|u|/g\). We have \(b\mid\delta\). When \(b\le\sqrt h\), fix \(m\), a divisor \(g\) of it, and \(b\). The equality \(u^2+m^2=v^2+(m-\delta)^2\) gives \(h^{o(1)}\) possibilities. This costs \(h^{3/2+o(1)}\) choices. For \(b>\sqrt h\), write \(b=dt^2\) with \(d\) squarefree. Then \(dt\mid v\) since \(b\mid v^2\). Put \(j=|v|-|u|\). This is nonzero and \(|j|\le h\) by the difference of squares. With \(b,\delta,j\) given, \(g\mid j^2+\delta^2\) by (4), so \(g\) has \(h^{o(1)}\) choices. Then (4) fixes \(m,X\) after the signs are chosen. Since \(dt\mid j\), the cost is at most
\[
        h^{2+o(1)}\sum_{dt^2>\sqrt h}\frac1{d^2t^3}
              \ll h^{3/2+o(1)} .
\]
For \(t\le h^{1/4}\) sum \(d>\sqrt h/t^2\) first, and for larger \(t\) sum the convergent \(d\)-series. Thus the remaining events with two free letters have load \(h^{-1/2+o(1)}\), proving (3).

## An exponential loss for avoiding the anchor

We use the conditional form of the local lemma. For events \(A_i\) in independent variables, let two events be neighbors if their variable sets intersect. If \(0\le x_i<1\) and
\[
          \Pr(A_i)\le x_i \prod_{j\sim i}(1-x_j),
\]
the probability of avoiding any additional set of events, conditional on avoiding a disjoint list of event indices, is at least the product of \(1-x_i\) over the additional indices. Indeed, induct on the number of conditioning indices to bound the conditional probability of \(A_i\) by \(x_i\). Split the conditioning indices into neighbors of \(i\) and the rest. The rest alone leave \(A_i\) independent, and the denominator for also avoiding its neighbors is bounded below by the product for those neighbors by the induction hypothesis and the chain rule. Another application of the chain rule proves the stated product estimate.

First assign each geometric event twice its probability. By (2) the product over its neighbors exceeds \(1/2\) for all large \(h\), since each support uses at most six letters. Thus
\[
              s_h(n)\ge a^n\exp(-n h^{-1+o(1)}).                \tag{5}
\]
A version with a prescribed row-one block of \(L\) columns at either end or both ends of a free interval of length \(n\ge L+1\) likewise has at least
\[
                    a^n\exp(-n h^{-1+o(1)}-O(h^2))              \tag{6}
\]
fillings. Indeed (3) is needed only within \(L\) columns of an end. The same count applies with indefinite row-one tails because no further support can touch a random letter.

To prove strict dominance, test the disjoint consecutive blocks of length \(L\) for equality to \(1^L\). Suppose all earlier tests failed to find such a block. Condition on avoiding those earlier anchor events and on legality of the whole word. We claim the next block \(I\) equals \(1^L\) with probability at least a fixed \(\delta_h>0\), uniformly in the number of earlier tests and the word length.

To see this, first impose just the earlier avoidances and the geometric tests whose prescribed letters are all outside \(I\). These conditions involve only the exterior letters. Now force \(I\) to row one at probability \(a^{-L}\) and impose the remaining geometric tests. On the exterior variables use (3), together with charge \(a^{-L/2}\) for each earlier anchor event and twice its probability for each geometric event in this forced experiment. Each variable belongs to at most one earlier anchor event. The neighbor product for a geometric event is greater than \(1/2\) for large \(h\). For an earlier anchor event the product is at least \(\exp(-Lh^{-1/2+o(1)})\), greater than \(a^{-L/2}\), so the same local lemma applies. Every remaining geometric test touches an exterior variable within \(L\) of \(I\), giving a conditional cost of at most \(\exp(O(L))\) in the reciprocal probability. The probability of the forced event together with all remaining tests is therefore at least \(a^{-L}\exp(-O(L))\) under the exterior conditions. Dividing by the probability of legality under those same conditions can only increase this lower bound. This proves the claim.

Consequently words avoiding \(1^L\) everywhere number at most
\[
                       s_h(n)(1-\delta_h)^{\lfloor n/L\rfloor}.
\]
The history graph remembers the last \(L\) letters. Its unrestricted path growth gives the exponential rate \(\lambda_h\) of \(s_h(n)\) by Perron theory, with at most a polynomial factor from chains of components. Every strongly connected component missing the anchor state has strictly smaller radius by the preceding inequality. The state \(1^L\) has a loop and belongs to only one component. Its Perron pole is simple with no other leading phase, proving the theorem including (5).

## From the protected sea to optimal words

Allowing every singleton letter can only enlarge the component through the row-one loop. For any one opposite-parity label take the one-edge instance of the [one-block construction](../../papers/extremal/sections/sec5_threshold.tex) for even \(h\), or the [four-block construction](../../papers/extremal/sections/appA_odd.tex) for odd \(h\). Both exclude tilted obstructions even against the full opposite-parity owner set. For even \(h\) the two tails are in row one. For odd \(h\) the right tail is in row \(h\). After at least \(2W+1\) constant columns, switch directly back to one. This two-level chain has no corner or mixed obstruction by the chain lemma of Section 5 and no vertical rival since its levels have the same parity. We have obtained a path from the anchor back to itself with only the requested label.

Fix an order of all \(q_h\) labels and fixed such returns. Between consecutive returns and at both ends insert arbitrary singleton loops at the anchor. For all sufficiently large loop lengths \(j\) there are \(\gg_h\rho_*^j\) choices, by primitivity. Starting with the anchor word and distributing the remaining length among the \(q_h+1\) loops gives \(\gg_h m^{q_h}\) choices of lengths. The double positions recover these lengths since all marked returns and their order were fixed. This proves the fixed-height lower bound.
