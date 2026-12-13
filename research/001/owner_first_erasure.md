# A sparse word in which no base letter can be erased first

13 December 2026

The [sparse insertion argument](owner_sparse_span.md) keeps the old interior letters and changes some extreme letters. One possible next step would be to take out the interior letters themselves by replacing them with extremes. There is an obstruction even with two interior rows and \(O(h)\) interior letters in a block of length \(10L\).

**Proposition.** At arbitrarily large even heights there is a balanced cut differing from \(Q(y)=\binom y2\bmod2\) on \(O(1)\) rows and a periodic legal singleton word for its full remote owners with the following property. Keep a left tail of the word. At every remaining column allow either the old letter or either extreme. No legal choice changes even one of the old interior letters. The assertion also holds with left and right interchanged. In particular there is no direct continuation of a prefix containing at least 117 consecutive base letters by a word on the two extremes.

This concerns the rule on the allowed replacements. The proof does not rule out a path to the constant component using new interior rows. The example has constant actual color, so sparsity of the interior points here gives no estimate of closeness of the actual colors to a quadratic phase.

## The word and the cut

Take an odd prime \(p>10^5\), put \(h=39p+1\), and write
\[
                         Y(n)=1+pn,\qquad 0\le n\le39 .
\]
Call these the lattice rows, of indices \(n\). Color exactly the three indices \(9,17,30\) by one and all other indices by zero. Initially use \(Q\) on the nonlattice rows. The height \(h\) is even, so \(Q\) gives \(h/2\) ones on the entire strip. The lattice rows include each residue modulo four ten times, so replacing their colors loses 17 ones. Change any 17 nonlattice rows of \(Q\)-color zero to color one. There are \(h/2-20\) such rows to choose from. This gives the desired balanced cut \(\pi\).

Write a column uniquely as \(tp+c\) with \(-p/2<c<p/2\). The columns \(tp\) form the base. Put index
\[
               n_t=\begin{cases}
                 13,& t\equiv0,1\bmod4,\\
                  4,& t\equiv2,3\bmod4
               \end{cases}
\]
at the base. In every other column \(tp+c\) put index 0 if \(n_t=13\) and 39 if \(n_t=4\). The word has period \(4p\). All its letters have color zero. With \(L=2(1+\lfloor(h-1)^2/4\rfloor)\) a block of length \(10L\) contains at most \(1+10L/p=O(h)\) interior letters.

## Checking all comparisons

Use the [relative tests](segment_width.md#relative-obstructions). There is one letter per column, and the graph of remote owners is the complete bipartite graph of the cut with no repeated pair. Thus the axis tests hold.

**Vertical alternatives.** A nonvertical diameter touching an extreme cannot have a vertical alternative in the strip, because its length exceeds its vertical change. For two base letters divide the horizontal and vertical changes by \(p\) and let \(k>0\) be the horizontal span in those units. A vertical alternative requires even \(k\) by the midpoint condition. An integral length in the original coordinates must be \(p\) times an integer \(D\).

For unequal heights we need \(D^2-k^2=81\). Factoring gives \(k=12,40\) as the positive choices, both divisible by four. At those gaps the base heights agree. For equal heights, even \(k\) is necessarily divisible by four. With \(j=k/2\), the proposed vertical endpoints have indices \(n_t-j,n_t+j\), with \(j\) even. At index 4 the in-strip pairs are \((2,6),(0,8)\). At index 13 they are
\[
          (11,15),\ (9,17),\ (7,19),\ (5,21),\ (3,23),\ (1,25).
\]
In every pair the two indices have equal colors.

**Tilted triples.** We show there is no tilted triple with fourth point in the strip. A leg between extremes would move an endpoint outside the strip on translation by the other leg. The product of the two horizontal changes is divisible by \(p^2\), since each vertical change is divisible by \(p\).

If both horizontal changes are divisible by \(p\), the entire triple is at one offset. A background offset uses only extremes, so it must be at the base. The two other points have to be at the opposite level from the turn. After division by \(p\) the two horizontal changes have product \(-81\), so they are odd and opposite modulo four. But of the two odd shifts modulo four from a base letter, just one goes to the other level.

Otherwise one leg has horizontal change divisible by \(p^2\), and the other has horizontal magnitude at most \(39^2\). The first leg stays at one offset, necessarily the base. Hence the short neighbor of a turn at \(tp\) is in its own group \(tp+c\). At a turn of index 13 the long vertical change is \(-9\) in index units and the short neighbor is low. At a turn of index 4 the change is \(+9\) and the short neighbor is high. The fourth index is therefore \(-9\) or \(48\). Neither lies in the strip.

This excludes hidden tilted rectangles, one-corner comparisons and the same-role two-corner comparisons involving tilted rectangles.

**Mixed comparisons.** For private side \(U=B-A\), private diameter \(V=D-C\) and \(J=C+D-A-B\), the necessary conditions are
\[
          |U|=|V|,\qquad U\cdot J=0,\qquad
          J\in (2\mathbb Z)^2\setminus\{0\},\qquad V\ne\pm U .
\]
Both horizontal changes are nonzero. If \(p\mid U_x\), also \(p\mid V_x\), so each chord stays at one offset. For unequal vertical magnitudes,
\[
                 0<|(U_x/p)^2-(V_x/p)^2|\le39^2
\]
gives \(0<|U_x/p|\le39^2<p\), whence \(p\mid J_x\) by perpendicularity. The two offsets now agree since twice their difference vanishes modulo \(p\). But at any one offset the possible vertical magnitudes are zero and one odd number, \(9p\) or \(39p\), and their parities must agree by \(2\mid J_y\). For equal nonzero magnitudes both chords have the same pair of heights, so \(J_y=0\) and then \(J_x=0\). Two horizontal chords are parallel.

If \(p\nmid U_x\), orient \(V\) so that \(p^2\mid U_x-V_x\) by norm equality. Perpendicularity gives \(p^2\mid J_x\). Thus \(A,C\) are at one offset and \(B,D\) at another. For equal vertical magnitudes we have \(U_x=V_x,\ V_y=-U_y\ne0\). This would require
\[
                          A_y+C_y=B_y+D_y .
\]
The possible index sums at the base, \(8,17,26\), are disjoint from the background sums \(0,39,78\). With two background offsets both chords would traverse the full height, giving \(J_y=0\) as before.

For unequal vertical magnitudes,
\[
                  0<|(U_x-V_x)(U_x+V_x)|\le39^2p^2 .
\]
The first factor has magnitude at least \(p^2\). Thus \(|U_x|\ge(p^2-39^2)/2\) and \(|J_x|\le 2\cdot39^2p^2/|U_x|<p^2\). Hence \(J_x=0\) and \(U_y=0\). The two offsets sharing a height must both be background. Then \(V\) traverses the strip, which contradicts equal vertical parities. This proves legality.

## The first change

Suppose \(Tp\) is the first base column changed, with every earlier base letter unchanged. The table gives positive integers \((d,r)\) for its two possible new indices. In all cases \(d>r\).

| \(T\bmod4\) | New index 0 | New index 39 |
|---|---|---|
| 0 | \((18,2)\) | \((39,6)\) |
| 1 | \((18,2)\) | \((117,2)\) |
| 2 | \((12,3)\) | \((117,2)\) |
| 3 | \((36,1)\) | \((39,6)\) |

Put \(i=T-d\). For a new low point the two unchanged columns \(ip,(i+r)p\) have indices \(4,13\) and \(dr=36\). For a new high point they have indices \(13,4\) and \(dr=234\). In coordinates divided by \(p\) the two vectors at the turn in column \(ip\) are therefore
\[
       (d,-4),\ (r,9) \quad\text{or}\quad
       (d,26),\ (r,-9),
\]
respectively. Their dot product vanishes. The required fourth index at column \((T+r)p\) is 9 or 30. Both have color one. But every allowed letter at this column has color zero. The fourth point is white, and the remote owner for its pair with this letter gives an axis rectangle with exactly the same one-point presentation. Thus neither new letter is possible.

The proof only used the preceding 117 base letters and color zero at a specified base letter at most six groups ahead. It works regardless of changes at nonbase columns. Reflecting columns by \(x\mapsto p-x\) preserves the word since \(n_{1-t}=n_t\), proving the corresponding assertion from the right.
