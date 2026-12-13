# A switch at one offset, with period 43

13 December 2026

This note concerns only one offset of the [singleton construction](owner_lift_return.md), in normalized coordinates \((t,z)\). The two values at one residue class can be interchanged throughout an arbitrarily long finite interval. There is no upper bound on the length of the interval. The proof below includes both transitions at its ends.

Let \(K=43\) and let \([u]_K\) denote the representative of \(u\bmod K\) in \(\{0,\ldots,K-1\}\). Put one point \((t,z_t)\) at each integer \(t\), where
\[
 z_t=\begin{cases}
                2[3t]_K& K\nmid t,\\
                2K e_j& t=Kj,\quad e_j\in\{0,1\}.
              \end{cases}                                      \tag{1}
\]
A run is a maximal consecutive interval of equal entries of the binary sequence \(e\). Suppose each run has length one or length at least five, counting infinite runs as long. Require also that the indices of any two singleton runs have distance at least seven. In particular one may take a single step, change a single interval of length at least five in an otherwise constant sequence, or change any subset of a set of indices separated by at least seven.

**Proposition.** The points (1) have the following properties.

* Every tilted right-angle triple has its fourth point at a different height from the actual letter in that column. The fourth height is even and lies in \([-86,172]\). Two different triples cannot have the same fourth point.
* The mixed comparison of a private side and a private diameter is impossible.
* If a nonvertical chord admits an integral vertical alternative in this lattice, the indices of the vertical endpoints have the same parity.

Thus there is no hidden rectangle or six-point collision among these points. The two choices at a multiple of \(K\) differ by \(86\equiv2\bmod4\), so they preserve parity and reverse the quadratic bit \(Q(z)=\binom z2\bmod2\). Comparisons with points at other offsets are separate.

## Tilted triples

All points satisfy \(z_t\equiv6t\bmod K\). Reducing the dot product of two perpendicular legs modulo \(K\) gives
\[
                  37\,\Delta t_1\,\Delta t_2\equiv0\bmod K .
\]
At least one leg has horizontal change divisible by \(K\). Since both legs have nonzero vertical changes, the endpoints of this leg must be in residue zero, one at height zero and the other at \(2K\). Denote their columns by \(t_0,t_1\) respectively.

**Third point outside residue zero.** Write \(a\in\{1,\ldots,K-1\}\) for its column residue and \(b=[3a]_K\) for its half-height. Let the turn be at \(t_\epsilon\), with \(\epsilon=0\) or \(1\), and write the third column as \(t_\epsilon+m\). Set \(d=(t_1-t_0)/K\). Perpendicularity in either orientation gives
\[
                        dm=-4(b-\epsilon K).
\]
Since \(m\equiv a\not\equiv0\bmod K\), we have \(d\equiv-12\bmod K\). Also \(d\) divides \(4n\), where \(n=|b-\epsilon K|\) lies in \([1,42]\).

For each \(n\) there is at most one such signed \(d\). Indeed the possible representatives of \(-12\bmod43\) with absolute value at most \(168\) are
\[
                  -141,-98,-55,-12,31,74,117,160.
\]
Divisibility by \(d\) requires \(|d|/\gcd(|d|,4)\mid n\). This leaves only
\[
\begin{array}{c|rrrr}
 d&-12&31&74&160\\ \hline
 \text{condition on }n&3\mid n&n=31&n=37&n=40 .
\end{array}
\]
The four conditions are disjoint.

The fourth point is
\[
                     (t_{1-\epsilon}+m,\ 2b+2K(1-2\epsilon)).
                                                                  \tag{2}
\]
Its actual column height is \(2b\), so the difference is exactly \(86\) or \(-86\). Its column determines \(a,b\) and its height determines \(\epsilon\). The divisibility calculation then gives \(d\), and the equation gives \(m\), uniquely. The fourth column now determines both \(t_0,t_1\). Thus (2) determines the unordered triple. The proof in this case needs no restriction on the sequence \(e\).

**Three points in residue zero.** Divide both coordinates by \(K\), so the heights are zero and two. At a turn of index \(j\), both other points must have the opposite height. The product of the signed horizontal changes is \(-4\). The possible unordered pairs are
\[
                         (-1,4),\quad(-2,2),\quad(-4,1).
\]
These neighbors straddle \(j\) and have separation at most five. If the turn is in a run of length at least five, the separation would have to be at least six. Hence the turn lies in a singleton run.

The three pairs give fourth columns \(j+3,j,j-3\) in the divided coordinates. These are distinct for a single turn and disjoint between different possible turns by the distance assumption. Returning to (1), the fourth height is \(4K\) at a turn of height zero or \(-2K\) at a turn of height \(2K\). Neither can be the actual height in that column. These fourth columns are multiples of \(K\), so there is no coincidence with (2).

All heights in (1) are even and belong to \([0,86]\). The fourth height is the sum of the two neighboring heights minus the turn height, proving also the claimed range and parity. In particular its parity agrees with that of the original letter.

## Mixed comparisons

Use the [relative obstructions](segment_width.md#relative-obstructions). For four private points \(A,B,C,D\) put \(U=B-A,\ V=D-C,\ J=C+D-A-B\). A mixed comparison requires
\[
             |U|=|V|,\qquad U\cdot J=0,\qquad
                   J\ne0,\qquad V\ne\pm U.                       \tag{3}
\]
Write \(x=U_t,\ y=V_t\), both nonzero. The vertical changes are even, so the norm equation implies \(x,y\) have the same parity. Consequently \(J_t\) is even. Modulo \(K\) all three vectors are multiples of \((1,6)\), whose squared norm \(37\) is nonzero.

If \(K\mid x\), then \(K\mid y\). Each chord has its ends in one residue and the vertical magnitudes are zero or \(2K\). Different magnitudes would give
\[
                        |(x/K)^2-(y/K)^2|=4,
\]
impossible for two nonzero integers by factoring the difference of squares. Two horizontal chords would be parallel. If both vertical magnitudes are \(2K\), the endpoint heights of either chord are zero and \(2K\), giving \(J_z=0\). Perpendicularity then gives \(J_t=0\), a contradiction.

Suppose \(K\nmid x\). Orient \(V\) so \(y\equiv x\bmod K\), possible by norm equality. Perpendicularity gives \(J_t\equiv0\bmod K\). Equality of the sums and differences of the column residues means that \(A,C\) have one common residue and \(B,D\) another. If both corresponding pairs have equal heights, \(J_z=0\) and again \(J_t=0\). Hence one pair consists of the two different heights at residue zero. Orient both chords from this pair to the other residue \(a\), putting \(b=[3a]_K\). For some \(\epsilon\in\{0,1\}\) and \(s=1-2\epsilon\) we have
\[
             U_z=2(b-\epsilon K),\qquad V_z=2(b-(1-\epsilon)K),
                       \qquad J_z=2Ks .
\]
Write \(J_t=2Kj\) with \(j\) integral. The dot equation gives \(xj=-sU_z\ne0\), so \(|x|<2K\). Write \(x-y=2Kr\) using the congruence and parity of \(x,y\). By norm equality,
\[
            x^2-y^2=4Ks(K-2b)\ne0,\qquad
                         x=Kr+\frac{s(K-2b)}r .
\]
Thus \(r\ne0\) and \(|r|\le2\), since for \(|r|\ge3\) the last expression has magnitude at least \(3K-(K-2)/3>2K\). But reducing \(rx\) modulo \(K\) and using \(x\equiv a,\ b\equiv3a\) gives \(r\equiv-6s\bmod K\), impossible for these \(r\). This proves (3) cannot occur.

## Vertical alternatives

A vertical segment with the same midpoint and length as a nonvertical chord requires the two original columns to have the same parity. Its integral length is then even, since its square is the sum of two even squares. The two vertical endpoint indices therefore have the same parity. This completes the proof within the single offset.
