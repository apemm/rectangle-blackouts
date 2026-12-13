# Directed propagation by long owner projections

12 December 2026

I consider a stopping rule for a chain of [old-pair projections](owner_progressions.md). Both source points must already be available. A new column is retained only if almost every possible row is forbidden. In this note only the sources strictly to the left are used.

The strongest conclusion below is a restriction on long chains. A persistent chain must use many primitive vertical steps. Some of those steps have to be joined by large pairwise gcds while having small gcd all together. The proof does not exclude that possibility.

## The direction in the upper band

Put \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). Suppose the source is a pair
\[
              A=(a,u),\qquad B=(a+r,u+s)
\]
of previously available black points, with \(rs\ne0\). Translating \(A\) to a proposed point \((v,y)\) gives the translated partner \((v+r,y+s)\) in the strip, and
\[
                   (v-a)r+(y-u)s=0 .
\]
Require \(v-a\ge h^{2-\gamma}\), and require the whole comparison to have horizontal span at most \(L\). Write \(g=\gcd(|r|,|s|)\), \(q=|s|/g\). Then
\[
       |r|\le h^\gamma,\qquad h^{1-\gamma}\le q\le h,\qquad
                            a\equiv v\pmod q.                    \tag{1}
\]
Indeed the translation is a multiple of the primitive perpendicular, and the vertical change \(|y-u|\) lies between \(h^{1-\gamma}\) and \(h\).

Take \(y>h-h^{1-\alpha}\) where \(0<\gamma<\alpha\). Then \(y>u\), and \(s<0\) since \(|s|\ge h^{1-\gamma}\) and \(y+s\le h\). Consequently \(r>0\). The bottom band gives the same direction by reflection.

If the available alphabet at \(v\) is the ordinary rows of a given actual color for a nearly quadratic cut, there are \((1/2+o(1))h^{1-\alpha}\) such rows in the top band. If all but \(o(h^{1-\alpha})\) are banned by these projections, there are at least \(h^{1-\xi}\) different ordered sources at \(v\) for any \(\xi>\alpha\). One ordered source gives at most one row. This conclusion also applies when additional mechanisms take \(o(h^{1-\alpha})\) rows there.

## An obstruction to a long activation chain

Fix \(0<\gamma<\alpha<\xi<1/200\). Start with available columns in \([-L,0]\). Consider a finite set \(S\) of available columns there and at positive positions, each carrying one point. Every interval of length \(L\) has at most \(h^{1+\xi}\) such columns. Assume each \(v\in S\) with \(v>0\) was activated by at least \(h^{1-\xi}\) distinct ordered sources as above, all using two earlier members of \(S\), all with \(r>0\) and satisfying (1). No color hypotheses are needed once these numerical conditions hold.

Give \(v\) a label \(q(v)\) if some primitive vertical step accounts for at least
\[
                              R=h^{1-5\xi}
\]
of the sources there. Choose one such step if several qualify. Call the remaining positive columns of \(S\) unlabelled. Make a graph on the labels used, joining \(q,q'\) if
\[
                    \operatorname{lcm}(q,q')\le h^{1+24\xi}.     \tag{2}
\]

**Proposition.** If \(S\) reaches beyond \((\lceil h^{8\xi}\rceil+4)L\), the label graph contains a connected set with gcd at most \(h^{10\xi}\). In particular it contains a component with more than \(1/(30\xi)\) distinct labels. If the same gcd condition is already known to be impossible on the available moduli, then propagation stops. The conclusion still holds if the starting region is enlarged to any fixed multiple of \(L\), by moving the origin.

### Unlabelled columns and labelled residue classes

In an interval of length \(L\) all possible ordered sources come from an interval of length \(2L\). Hence their number is \(N=O(h^{1+2\xi})\) by (1). Two distinct unlabelled targets have at most \(R h^{o(1)}\) common sources, since the common steps divide their column difference and the targets are unlabelled. If \(t\) such columns occur, their incidence count \(M\) with the sources is at least \(t h^{1-\xi}\). Cauchy's inequality gives
\[
               M^2\le N(M+t^2 R h^{o(1)}).
\]
Since \(NRh^{o(1)}=o(h^{2-2\xi})\), this implies \(M\le2N\) and \(t=O(h^{3\xi})\).

A labelled target has at least \(R h^{-\xi}=h^{1-6\xi}\) distinct first source columns in its residue class modulo its label. In any interval of length \(L\), the number of distinct such classes, with moduli included, is at most \(h^{15\xi}\). Indeed each class contains at least this many first source columns in the doubled interval. A pair of different columns there is used by at most \(h^{o(1)}\) classes since the modulus divides their difference. Thus the class count is at most \(h^{2(1+\xi)-2(1-6\xi)+o(1)}\).

### Inheriting a component

At a labelled \(v>L\), look just at the \(R\) sources of its chosen label \(q\). The two endpoints are in the preceding interval of length \(L\). Discard pairs using any unlabelled point, at cost \(O(h^{4\xi})\). Also discard pairs in which either endpoint has a label \(q'\) violating (2). For a fixed displacement \(r\), first endpoints have residue \(v\bmod q\), second endpoints residue \(v+r\bmod q\). Either one, given its labelled class modulo \(q'\), therefore has at most \(1+L/h^{1+24\xi}\) locations. At most
\[
                 2 h^\xi h^{15\xi}(1+L/h^{1+24\xi})=o(R)
\]
pairs are lost. Some source remains with both earlier columns labelled in the same component as \(q\).

If the last available column is unlabelled and is far beyond the initial interval, at least one of its sources likewise has a labelled first endpoint. This uses just the \(O(h^{4\xi})\) loss from unlabelled points. Thus the hypothesis of the proposition gives a labelled column \(v_0>(\lceil h^{8\xi}\rceil+3)L\).

### Two backward walks

Write \(G\) for the gcd of the component of \(q(v_0)\), and suppose \(G>h^{10\xi}\). Follow the second endpoint of a surviving source backwards for \(N_0=\lceil h^{8\xi}\rceil\) steps. Each step moves left by at most \(L\), so every visited position is still above \(2L\). By (1), the residues modulo \(G\) advance at each step by an integer in \([1,h^\xi]\). They are all distinct, since \(N_0h^\xi<G\).

For **each** of these residues, follow first endpoints from the corresponding visited position, again using surviving sources. This walk decreases the column, never changes the residue modulo \(G\), and stays in the same label component. Stop the first time it reaches \((L,2L]\). The last column reached there has at least \(h^{1-6\xi}\) first source columns in \((0,2L]\) of its same residue modulo \(G\), by its label. These last sources need no label themselves. Since the residues from the first walk were distinct, we have found at least \(h^{8\xi}h^{1-6\xi}\) different available positions in two intervals of length \(L\). This exceeds \(2h^{1+\xi}\). The contradiction proves the gcd assertion.

Finally, adding an adjacent modulus \(q'\) to a connected set containing \(q\) drops its current gcd by a factor at most \(q/\gcd(q,q')\), at most \(h^{25\xi}\) by (1) and (2). A connected set of \(k\) labels has gcd at least
\[
                             h^{1-\xi-25\xi(k-1)}.
\]
For \(k\le1/(30\xi)\) this exceeds \(h^{10\xi}\).

## Why the gcd hypothesis needs work

Pairwise large gcds need not imply any common factor. For example, for a product \(M\) of distinct primes \(p_i\) the moduli \(M/p_i\) have lcm \(M\) in pairs and gcd one all together. There can even be a cyclic list of residues \(b_i\bmod (M/p_i)\) satisfying
\[
   b_{i+1}\equiv b_i+1\pmod{\gcd(M/p_i,M/p_{i+1})}.
\]
Indeed modulo any particular \(p_j\) there is no constraint at the two edges meeting index \(j\), so the equations can be solved along the remaining path. Apply the Chinese remainder theorem separately at each index. This is an obstacle to using just congruence compatibility along a single walk. It does not furnish a system with the required counts of active source pairs.
