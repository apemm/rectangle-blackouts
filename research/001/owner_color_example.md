# Opposite demands at the same projected row

12 December 2026

The [local color test](component_color_test.md) can fail on a legal bi-infinite singleton word, even if we ignore all forced colors and test only a single horizontal blocker. This is stronger than finding contradictory signs on [frequent edges](component_signed_graph.md). The two opposite signs occur at the **same proposed row** and leave too few choices of either color.

**Proposition.** For arbitrarily large \(h\) there is a balanced cut differing from \(Q(y)=\binom y2\bmod 2\) at \(O(G)\) rows, where \(G=(\log h)^2(\log\log h)^2\), with the following example. Fix any constants \(0<b<d<1\) for the local color test. On a legal singleton word use a list \(S\) of specified sites in a block of length \(5L\), with
\[
                |S|=O(h\log h\cdot G)<h(\log h)^6 .
\]
Take \(F\) to contain \(S\). For one label every candidate in the middle length \(L\) interval has a horizontal blocker \(v\) within \(h\) of the candidate. At this very column, for all but \(o(h^{1-b})\) rows \(y\), the old list gives two projections (1) of the color test onto \(y\) with the same partner column but opposite partner colors. Thus \(v\) belongs to \(D\) and the local color test fails for any assignment.

This is a limitation on arguments using just legality, the list budget and the cut estimate. It does not supply an example in a leading component. In particular the construction uses many more specified sites than the \(O(h(\log\log h)^2)\) allowance for [sparse disagreements](sparse_reference_charge.md). The unlisted columns use only the two extreme rows.

## Parameters and heights

Let \(p\) be a large prime congruent to one modulo four and take
\[
 m=\lceil40\log p\rceil,\quad M=\lceil100m\log m\rceil,\quad
 1000 M<P<2000 M,\quad N=152MP+1,\quad h=Np+1,
\]
where \(P\) is prime. We use the [prime number theorem for fixed progressions](https://www.math.tau.ac.il/~rudnick/courses/sieves2015/fixed%20progressions.pdf#page=2) only for ordinary intervals with a fixed ratio of endpoints. In particular \(N=O(G)\), and any fixed power of \(N\) is \(o(p)\).

For \(c=0,1\), put \(n_c=100+2c\). Take one prime \(T_c\equiv3\bmod4\) in
\((n_c M,(n_c+1/4)M)\)
and \(2m\) different primes \(T\equiv1\bmod4\) in
\(((n_c+1/2)M,(n_c+1)M)\).
The latter count available is asymptotic to \(M/(4\log M)>2m\). Choose \(m\) of the \(2m\) primes in each of the classes 1 and 5 modulo eight. The same theorem gives asymptotically \(M/(8\log M)>m\) available in either class. Use the odd gaps \(r=(T-T_c)/2\), all between 1 and \(M\). Split them arbitrarily into two lists of \(m\) each, called positive and negative. Include also the anchor \(r=0\) in each group \(c\), outside those two lists.

A specified column has the form \(tp+3Mc+r\). These offsets are distinct modulo \(p\). Its two possible heights are \(1+pz_{c,r}\) and \(1+pZ_{c,r}\), given by
\[
 \begin{aligned}
 A_c&=(20+10c)MP+c,\\
 \alpha_r&=
 \begin{cases}
  0&r=0,\\
  r&r\text{ in the positive list},\\
  -2P-r&r\text{ in the negative list},
 \end{cases}\\
 z_{c,r}&=A_c+r\alpha_r,\qquad
 Z_{c,r}=z_{c,r}+P(T_c+2r).
 \end{aligned}                                                   \tag{1}
\]
The list convention for \(\alpha_r\) is local to group \(c\). The vertical difference in units of \(p\) is \(e_{c,r}=P(T_c+2r)\), an odd semiprime exceeding \(N/2\). These differences are all distinct and below \(N\).

Here are three useful checks on the heights. The low indices \(z\) for the two groups lie respectively in \([18,22]MP\) and \([28,32]MP\), and their high indices \(Z\) in \([118,122]MP\) and \([130,135]MP\). All heights are distinct since the increments from an anchor at low and high level are respectively \(r^2,2Pr+r^2\) for positive \(r\) and \(-2Pr-r^2,-r^2\) for negative \(r\), where positive and negative refer to list membership. Also all sums \(z+Z\) are odd and distinct. Within a group their increments are \(\pm2r(P+r)\). Across the groups their ranges are disjoint and exclude \(N\).

Set \(\pi(1+pz)=z\bmod2\) for \(0\le z\le N\), and start all other colors with \(Q\). Correct the balance at \(O(N)\) off-lattice rows in \([h/3,h/2]\), possible because that interval has many rows of either color. Both extreme rows retain their \(Q\)-colors since \(Np+1\equiv2\bmod4\). The proposed label has rows \(1+pA_0,1+pA_1\) of opposite colors.

## Switching between the heights

Take a single function \(f:\mathbb F_p\to\{0,1\}\). At every specified column with index \(t\), use its low height if \(f(t)=0\) and high height if \(f(t)=1\). For nonspecified columns \(x\) use the extreme row of color \(Q(x)\). The specified columns have period \(p^2\) in the word. They supply the entire old list in our block, of size \(O(mh^2/p)=O(h\log h\cdot G)\).

Choose \(f\) satisfying the following two requirements.

1. For every \(t\in\mathbb F_p\), \(u\in\mathbb F_p^\times\), group \(c\) and list of either sign in that group, some \(r\) in that list has
\[
                 f(t+\alpha_r u)=0,\qquad
                 f(t+(\alpha_r+2P)u)=1 .                        \tag{2}
\]
2. Among \(t,t+4,\ldots,t+4(m-1)\) at least one has value zero, for every \(t\).

Independent fair bits suffice with positive probability. In each list separately the \(2m\) coefficients \(\alpha_r,\alpha_r+2P\) are distinct modulo \(p\). Thus the total failure probability is bounded by
\[
                   4p^2(3/4)^m+p\,2^{-m}=o(1).
\]

## Legality on the whole strip

All heights are \(1\bmod p\). Within one column residue modulo \(p\) the possible heights have difference \(ep\) for a fixed odd \(e>N/2\), including \(e=N\) at nonspecified residues.

**Tilted triangles.** The product of the horizontal changes at the turn is divisible by \(p^2\). If both changes are multiples of \(p\), all three heights come from the same two-element set. The two vertical changes then agree and have magnitude greater than \((h-1)/2\), so the fourth corner lies outside the strip. Otherwise one horizontal change is a multiple of \(p^2\). For a specified column the vertical change on this leg is then zero by periodicity. At a nonspecified column it must traverse the full height, again putting the fourth corner out of range. Thus no tilted triangle with a fourth corner in the strip occurs. This also excludes hidden rectangles and the six-point comparisons.

**Vertical alternatives.** An extreme endpoint of a nonvertical chord rules out a vertical alternative in the strip. For a pair of specified points from different residues the horizontal gap \(k\) is prime to \(p\) and the vertical gap is nonzero and divisible by \(p\). An integral length \(D\le Np\) would give \(p^2\mid(D-k)(D+k)\). One positive factor would be divisible by \(p^2\), impossible since both are at most \(2Np\).

Within one specified residue, a pair at equal height \(1+pz\) can have integral vertical endpoints only at horizontal gap \(2kp\). Their lattice indices \(z-k,z+k\) have equal parity. For two different heights in this residue, an integral length at most \(Np\) and horizontal gap \(kp>0\) would give an integer \(D\le N\) with
\[
                  (D-k)(D+k)=P^2 T^2,\qquad T=T_c+2r .
\]
Both factors are positive and at most \(2N<P^2\). Hence both are divisible by \(P\). After division their product is \(T^2\), and each is below \(T^2\) since \(2N/P<T^2\). As \(T\) is prime, they are both \(T\), contradicting \(k>0\).

**Mixed comparisons.** As in the [two-sided example](owner_two_sided_example.md), write \(U=B-A,\ V=D-C,\ J=C+D-A-B\) for the private side, private diameter and difference of sums. We must exclude
\[
         |U|=|V|,\qquad U\cdot J=0,\qquad J\ne0,\qquad V\ne\pm U
\]
with both coordinates of \(J\) even. In particular \(U_y,V_y\) have the same parity. Each chord has nonzero horizontal length since the word has just one point per column.

First suppose \(p\mid U_x\), whence \(p\mid V_x\). Each chord stays in a single residue. Its vertical change is either zero or an odd multiple of \(p\), so by parity both are zero or neither is. The first case gives parallel chords. If the vertical magnitudes are equal and nonzero, the midpoint heights are equal. Indeed the magnitude specifies the residue uniquely except for chords between extreme rows, all of which have the same midpoint height. Thus \(J_y=0\), giving \(J_x=0\) too. If the magnitudes differ, put \(a=U_x/p,\ b=V_x/p\). Then
\[
            0<|(a-b)(a+b)|\le N^2 .
\]
In particular \(0<|a|\le N^2<p\). Since \(p\mid J_y\), perpendicularity after division by \(p\) forces \(p\mid J_x\). The two chord residues are therefore the same, contradicting unequal nonzero vertical magnitudes.

In the remaining case orient the chords so that \(U_x=V_x\ne0\bmod p\). Perpendicularity gives \(p\mid J_x\), so \(A,C\) share a column residue and \(B,D\) share another. If the vertical magnitudes differ, then
\[
          (U_x-V_x)(U_x+V_x)=V_y^2-U_y^2
\]
is a nonzero multiple of \(p^2\), while \(U_x+V_x\) is prime to \(p\). Consequently \(|U_x-V_x|\ge p^2,\ |U_x+V_x|\le N^2\), and \(|U_x|\gg p^2\). Perpendicularity gives \(|J_x|=O(N^2)<p\), so \(J_x=0\) and \(U_y=0\). Since \(A,B\) are in different residues at the same height, both are fillers. Then the nonzero \(|V_y|\) is \(Np\), odd, a contradiction.

For equal vertical magnitudes we have \(U_x=V_x\) over the integers by orientation. Nonparallelism gives \(U_y=-V_y\ne0\) and therefore \(A_y+C_y=B_y+D_y\). Two constant pairs would force \(U_y=0\). A nonconstant pair has odd sum, so both pairs must be nonconstant. Their sums in different residues can be equal only for two filler residues by (1). The chords then both have extreme endpoints, giving \(J_y=J_x=0\). This completes the legality check.

## Why changing colors cannot help the test

For any candidate position \(x\) use the group \(c\) for which \(x\not\equiv 3Mc\bmod p\), choosing either if both work. Look to the right for an anchor occurrence \(v=tp+3Mc\) with \(v\equiv x+2\bmod4\) and \(f(t)=0\). The second requirement on \(f\) gives such an occurrence within \(4mp\). Its height \(Y=1+pA_c\) belongs to the label. Write \(j=(v-x)/2\), an odd integer prime to \(p\). Both \(Y-j,Y+j\) are in the strip, off the lattice and outside the balance corrections since \(j\le2mp\) and \(m=o(N)\). Their \(Q\)-colors differ. Thus \(v\) is a retained horizontal blocker.

At this \(v\) consider any proposed row \(y\not\equiv1\bmod p\). Use the positive list for \(y\le h/2\) and the negative list otherwise. Take \(r\) from (2) with \(u=y-1\bmod p\). With \(Y_0=1+pA_c\) and \(Y_1=1+p(A_c+PT_c)\), write
\[
       \beta_0=\alpha_r,\quad \beta_1=\alpha_r+2P,\quad
       i_\ell=v+p\beta_\ell(y-Y_\ell),\quad
       s_\ell=pr\beta_\ell\qquad(\ell=0,1).
\]
The anchor at \(i_\ell\) and its partner \(r\) columns to the right both use state \(\ell\), since their common index reduces to \(t+\beta_\ell u\bmod p\). Their heights are exactly \(Y_\ell,Y_\ell+s_\ell\). They project onto the same row \(y\) at \(v\), as
\[
                r(v-i_\ell)+s_\ell(y-Y_\ell)=0 .
\]
Both missing heights \(y+s_\ell\) lie in the strip since their shifts have the selected sign and \(|s_\ell|<h/4\). Both sources are within the block since \(|i_\ell-v|\le p(2P+M)h<h^2/4\). To ensure \(|i_\ell-v|\ge h^{2-d}\) for either state, omit rows within \(h^{2-d}/p\) of \(Y_0\) or \(Y_1\).

Finally \(s_1-s_0=2prP\equiv2\bmod4\). Excluding any \(y\) with exceptional \(y+s_\ell\) for any of the \(O(m)\) shifts, we have
\[
                       \pi(y+s_0)\ne\pi(y+s_1).
\]
Both demands are placed on the same column \(v+r\). They cannot be met by any one bit there. Counting the lattice rows, near rows and exceptional shifts, the total possible surviving rows of both colors together is at most
\[
           O\big(N+1+h^{2-d}/p+mG\big)=o(h^{1-b}).
\]
Since \(r<M<h^d\), these are projections of the stated test. In particular \(v\) receives more than \(h^{1-d}\) projections, so belongs to its set \(D\). The blocker is close enough to lie in \(C_x\) for every candidate to which that test is applied. This proves the proposition.

The two vertical levels and the number of partners play different roles. The levels give opposite demands without creating tilted triples in the old word. The growing number of partners ensures that the two required levels occur simultaneously for every nonzero \(u\). The argument does not show that a label has no return. A repair using a different old list, a larger set of changed letters, or information specific to high-entropy paths is outside this test.


## Why the example does not meet the sparse mark estimate

There are \(m\) nonanchor gaps in each of the two odd residue classes modulo four in each group. At a given index \(t\), all \(2m\) nonanchors of that group have the same actual color, since \(r\alpha_r\) is odd for both types and the choice of level is common. On the other hand every phase \(Q(x)+u x+v\) assigns opposite colors to the two classes. Thus at least \(m\) of those sites disagree in actual color whenever a single phase covers the group.

In an interval of length \(L\) there are \(\Theta(h^2/p)=\Theta(hN)\) whole steps. Even the union of intervals of length at least \(h\) and total length at most \(h^{1.80}\) in [the sparse estimate](sparse_reference_charge.md) can meet at most \(O(h^{1.80}/p+h^{0.80})=o(hN)\) groups, since each group has width less than \(p\). We may include the phase boundaries in that interval union as in the estimate. The remaining groups would require \(\gg h N m\) individual marks. This exceeds \(O(h(\log\log h)^2)\). Thus the example violates an actual necessary typical-block estimate, irrespective of the starting phase. Its large list of specified sites alone would not have established that conclusion.
