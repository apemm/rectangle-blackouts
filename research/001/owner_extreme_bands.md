# A band of row-two letters between periodic extreme words

13 December 2026

For every odd height \(h=2k+1\ge5\), the alternating word on the two extremes is in the same recurrent singleton component as the constant word. If \(k\) is odd, this component contains every word of period dividing four on the extremes. The row cut is arbitrary and all its remote owners are imposed.

The construction changes one residue class of columns modulo four at a time. For a change that needs a band it uses exactly
\[
                           q=\lfloor k^2/4\rfloor
\]
singletons in row two. In particular two bands suffice to pass from alternation to a constant. This gives a bridge in \(O(h^2)\) columns. The [invariant for odd height](owner_odd_invariant.md#how-many-columns-must-leave-the-extremes) requires at least \(q\) interior singletons between the same tails. The two-band count is for this construction.

## Extreme profiles

Put \(B=k^2\) and \(L=2(1+B)\). Write a low letter, in row one, as bit zero and a high letter, in row \(h\), as bit one. Write \(E_j\) for the bit at column \(j\). The [extreme rule](owner_odd_invariant.md#the-exact-rule-on-the-two-extremes) at columns containing only extreme letters is
\[
        E_t=E_{t+r+s}\quad\Longrightarrow\quad E_{t+r}=E_{t+s}
                 \qquad (rs=B,\quad 1\le r<s).                \tag{1}
\]
Every profile of period dividing four satisfies (1). Indeed either \(r\equiv s\bmod4\) or one of them is a multiple of four. To see this when both are odd, use \(rs\equiv1\bmod4\). If exactly one is even, it must be divisible by four since \(rs\) is a square. If both are even and neither is divisible by four, they are both two modulo four. Equal residues give equal inner bits. A multiple of four gives the same two bits at the inner and the outer pair, up to order.

Fix one class \(c\bmod4\) and two profiles differing only there. If \(k\) is even, suppose the two classes of parity opposite to \(c\) have the same bit. If \(k\) is odd there is no further requirement. We show how to pass from one profile to the other with a finite band.

## The band

Take \(t_0\equiv c\bmod4\). Put a singleton in row two at the \(q\) columns
\[
                       t_0+4j,\qquad 0\le j<q .                 \tag{2}
\]
On class \(c\) use the first profile before these columns and the second after them. All other classes keep their common extreme letters. The inclusive interval of (2) has length \(4q-3\), and the last old and first new extreme letters in class \(c\) are \(4(q+1)\) apart. This is greater than \(B+1\), since \(B\) is zero or one modulo four.

We check the [relative tests](segment_width.md#relative-obstructions). Any four extreme letters in (1) see at most one of the two assignments on class \(c\), since \(r+s\le B+1\). They therefore satisfy (1). There is only one letter per column, so no axis incidence obstruction occurs.

**Vertical alternatives.** A nonvertical diameter with an extreme endpoint has no vertical alternative in the strip. Two row-two letters are separated by at least four columns, so a proposed vertical diameter with midpoint in row two would also go outside.

**Tilted triples.** We exclude every tilted triple completing in the strip. A leg joining the extremes is impossible, since translation by the other tilted leg would move an endpoint outside. Three row-two letters cannot form a tilted triple. With two row-two letters the turn must be at an extreme. At the high extreme the fourth row is \(4-h<1\). At the low extreme the product of the horizontal leg changes is \(-1\), forcing a gap of two between row-two letters.

With one row-two letter and two extreme letters, the turn must be in row two and the neighbors must be on opposite extremes. Otherwise either a leg traverses the height or the fourth row is outside the strip. Let \(d,e\) be the signed horizontal offsets from the turn. We need
\[
                              de=2k-1 .
\]
Both offsets are odd, so both neighbors are in unchanged classes of the opposite parity. When \(k\) is even those classes have equal letters by hypothesis. When \(k\) is odd the product is one modulo four, forcing \(d\equiv e\bmod4\), also for negative offsets. Again the letters agree. This excludes the triple, and hence hidden tilted rectangles, shared completions and one-corner owner tests.

**Mixed comparisons.** Write \(U\) for the private side, \(V\) for the private diameter and \(J\) for twice the displacement of their midpoints, from the side to the diameter. Then
\[
            |U|=|V|,\quad U\cdot J=0,\quad
                    J\in(2\mathbb Z)^2\setminus\{0\},
                    \quad V\ne\pm U .
\]
Both chords have nonzero horizontal change. The translate of \(U\) by \(J/2\) must fit in the strip. An odd number of row-two letters would give odd \(J_y\), and four give parallel chords. The extreme-only test was already checked in (1).

Suppose first that the two row-two letters form one chord. The other must join opposite extremes. It cannot be the side, since a side traversing the strip cannot translate vertically and then perpendicularity forces \(J=0\). Thus the horizontal side joins the two row-two letters. The same width calculation as for (1) gives columns \(t,t+r,t+s,t+r+s\), with \(rs=B\), the two outer columns in (2) and the two inner ones on opposite extremes. Since \(4\mid r+s\) and \(rs\) is a square, \(r\equiv s\bmod4\). The inner columns have one common residue. If that residue is \(c\), both inner letters are in (2) because they are between two members of (2). Otherwise they are identical extreme letters. Both cases contradict the required diameter.

Finally let each chord have a row-two endpoint. If their extreme endpoints agree in height, their midpoints have the same height and \(J=0\). For opposite extremes the vertical magnitudes are one and \(2k-1\). A side of magnitude \(2k-1\) cannot translate to midpoint height \(3/2\) of the short vertical change, since \(k\ge2\). Thus \(|U_y|=1,\ |V_y|=2k-1\), and \(|J_y|=2k\). Perpendicularity gives \(|U_x J_x|=2k\). Since \(J_x\) is even and nonzero, \(|U_x|\le k\). But norm equality and \(V_x\ne0\) give
\[
                    U_x^2=V_x^2+(2k-1)^2-1\ge(2k-1)^2 ,
\]
a contradiction. This proves legality of the band.

## Cost and connections

If the opposite parity is constant and a class really changes, the count \(q\) is the least possible within this particular rule of putting row two at consecutive positions of just the changed class and leaving all other classes unchanged. Indeed with fewer such sites the last old and first new extreme positions of class \(c\) are at distance at most \(4q\). If \(k\) is odd then \(B-1=4q\). In class \(c\) take an old letter and a new letter at distance \(B-1\) by moving the first position farther left if necessary. They are the inner letters in (1) with \(r=1,s=B\), whose outer letters are on the constant opposite parity. This fails (1).

If \(k\) is even take such an old letter at \(t\) and a new letter at \(t+B\), using \(B=4q\). If the old bit agrees with the constant bit on the other parity, (1) fails at \(t\) with \(r=1,s=B\). If the new bit agrees instead, (1) fails at \(t-1\) with these factors. This verifies the stated band cost.

If \(k\) is odd and the opposite parity is nonconstant, we can even switch \(c\) with no interior letters. Indeed both factors in (1) are odd and congruent modulo four. If the two inner letters differ, they must be in class \(c\), the only class where any change occurs. The outer bits then differ since they are in the two distinct classes of the other parity. Thus (1) holds across an abrupt change.

Starting with alternating letters, switch the two high classes to low, one after the other. Both have the low opposite parity throughout, so the two bands use exactly \(2q\) interior letters. In fact this works for either direction of travel by reflection. More generally any profile with one constant parity can be taken to the corresponding constant word by changing at most two classes of the other parity. For odd \(k\), if both parities are nonconstant, first make one parity constant by the abrupt change just proved and then use one band to make the other parity agree. The two constant words communicate directly by a single monotone step, which satisfies (1).

Choose the successive transitions with at least \(L+1\) unchanged columns between them. Positions can be adjusted by at most three more columns to meet the required residue. Every local test then sees at most one transition, by the frame bound \(L\). This proves the asserted \(O(h^2)\) length. The periodic tails can be followed to any desired phase, so the two-way bridges put the corresponding histories in the same recurrent component. It contains the constant loop, hence is primitive. The usual chain with one double between constant tails gives a return there for every cross pair, as in [the return argument](owner_odd_invariant.md#consequence-for-returns).
