# The rows lost to horizontal black chords

12 December 2026

Use [placement of a prescribed pair](component_pair_sites.md), with an interval \(I\) of length
\(L=2(1+\lfloor(h-1)^2/4\rfloor)\), its \(2L\) margins and a set \(F\) of at most \(h^{2-\zeta}\) retained sites in the enlarged interval. Write \(\pi(y)\) for the actual color of row \(y\), and \(\Gamma_i=\pi(y_i)\) for the original singleton colors.

Suppose \(\pi\) differs at \(r=O(G)\) sites from \(Q(y)+wy+z\), where \(Q(y)=\binom y2\bmod2\) and \(G=(\log h)^2(\log\log h)^2\). Use the [local color description](component_replacement.md#choosing-the-common-exceptional-set). On the enlarged interval take at most \(h^e\) internal boundaries, a common slope \(u\), and one intercept \(v_J\) per piece \(J\). Put
\[
             T(i)=Q(i)+ui+v_J\qquad(i\in J).
\]
The set of positions where \(\Gamma_i\ne T(i)\) has size at most \(h^{1+e}\). In this note it is the actual color which matters. An exceptional row used at a site of its correct actual color need not be counted as a disagreement. Assume \(0<\zeta<1/4,\ 0<e<1/4\).

Write \(n_y\) for the number of retained letters in row \(y\), and \(m_y\) for the number of those retained letters disagreeing with \(T\) at their positions. Let \(R_y=\min(y-1,h-y)\).

## A sufficient condition for either orientation

For opposite-color rows \(a,b\) a sufficient condition that at least \(h^2/8\) sites of \(I\) survive the horizontal black-chord test is
\[
    2 R_a m_a + 2 R_b n_b \le h^2/16,
           \quad\text{or}\quad
    2 R_b m_b + 2 R_a n_a \le h^2/16.                          \tag{1}
\]
This conclusion holds at sufficiently large heights, and still holds after excluding \(F\) and any \(o(h^2)\) additional positions. Thus in the conclusion of the placement lemma we can impose every test of that lemma at once with the horizontal requirement for pairs satisfying (1).

Indeed a retained occurrence \((p,y)\) bans only columns
\[
      x=p\pm2j,\quad 1\le j\le R_y,\qquad
                          \pi(y-j)\ne\pi(y+j).                \tag{2}
\]
For an unedited quadratic cut the inequality means \(j\) odd. At most \(2r\) values of \(j\) differ from that rule. Even summed over all retained points, these exceptions account for at most \(4r|F|=o(h^2)\) columns.

For the first inequality in (1), take the sites \(x\) with \(T(x)=\pi(a)\). There are \(L/2+O(h^e)\) of them, since the clock has two sites of either color in each four consecutive positions of one piece. Remove sites within \(h\) of any piece boundary, at cost \(O(h^{1+e})\). Suppose a retained occurrence of row \(a\) at \(p\) with \(\Gamma_p=T(p)\) bans such an \(x\). It must lie in the same piece. Then
\[
                        T(x)+T(p)=j\bmod2
\]
for \(x=p\pm2j\). Since \(T(x)=T(p)\), this requires an exceptional value of \(j\) in (2), already counted. The other occurrences of \(a\) and all occurrences of \(b\) ban at most \(2R_a m_a+2R_b n_b\) columns. At least \(h^2/4-h^2/16-o(h^2)\) remain. Exchanging the roles proves (1).

## How many pairs can fail?

Define
\[
  H=\{y:2R_y n_y>h^2/32\},\qquad
  D=\{y:2R_y m_y>h^2/32\}.
\]
Then \(D\subset H\), \(|H|=O(h^{1-\zeta})\) and \(|D|=O(h^e)\), by \(2R_y\le h\) and the total counts in the hypotheses. Every pair failing (1) has either both endpoints in \(H\), or at least one endpoint in \(D\). Indeed, outside \(D\) a single endpoint outside \(H\) suffices by choosing the corresponding orientation of (1). Consequently the total number of opposite-color pairs lost in this step is at most
\[
                  O(h^{2-2\zeta}+h^{1+e}).                    \tag{3}
\]
In the parameters of component replacement the first term dominates. This improves counting every pair incident to \(H\). Any subsequent extension or filling argument must be verified separately.

## An example with all horizontal positions blocked

Legality alone permits a complete horizontal obstruction even in a single protected phase. Take \(h=8n\), \(\pi(y)=Q(y)\) and the central row band
\[
                    A=2n+1\le y\le B=6n.
\]
The coloring is balanced. Put \(s=(i-A)\bmod h\) in \(\{0,\ldots,h-1\}\) and use the periodic word
\[
 y_i=
 \begin{cases}
 A+s & 0\le s<4n,\\
 A+h-1-s & 4n\le s<h .
 \end{cases}
\]
It goes from \(A\) to \(B\) and back with each endpoint repeated. On the first half \(y_i\equiv i\bmod4\). On the second half \(y_i\equiv1-i\bmod4\) since \(2A+h-1\equiv1\bmod4\). Hence \(\pi(y_i)=Q(i)\) throughout. As \(|y_{i+1}-y_i|\le1\), the [protected chain argument](periodic_protected_components.md#the-periodic-anchors) proves legality for all tilted and owner tests on the full word, including all distant interactions.

Each row \(y\) of the band occurs twice in a period, at residues \(y\) and \(1-y\) modulo four. These are the two residues of color \(\pi(y)\). Retain all its occurrences in the enlarged interval. Given any \(x\in I\) of the other color, there is a retained occurrence \(p\equiv x+2\bmod4\) at distance at most \(h/2\). Indeed the occurrences at that residue form a progression of step \(h\), and the margins are sufficient. Thus \(j=|x-p|/2\) is odd, with \(1\le j\le h/4\le R_y\). Formula (2) blocks the new point \((x,y)\).

In particular, retaining all occurrences of two opposite-color band rows blocks their double at every candidate column. This needs only \(O(h)\) retained positions in the enlarged interval. More generally choose \(\lfloor h^{1-\zeta}/40\rfloor\) band rows of each color and retain precisely their occurrences. Each contributes at most \(6h\) positions for large \(h\), so \(|F|\le h^{2-\zeta}\). Every cross pair of those rows is blocked everywhere. This gives \(\Omega(h^{2-2\zeta})\) lost pairs with no color disagreements at all.

The example establishes sharpness of the first term of (3) for an arbitrary sparse retained set under the stated geometric and color hypotheses. It makes no assertion that the indicated sites have to be retained for replacement in a leading component, or that an entire component cannot insert any one of these pairs.
