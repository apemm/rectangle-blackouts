# A component with every insertion and opposite demands from marked first points

13 December 2026

We can make all the special offsets of the [singleton example](owner_first_lift.md) admit changes of height. This gives one periodic word for which the local color test fails on the specified old list and **every** label occurs on a return to its component. We retain the condition that both second points giving the opposite demands are unmarked in the reference coloring.

We scale the [switch at one offset](owner_offset_switch.md) by a large prime. Scaling introduces many possible factorizations in the right angle equation. We choose the prime in a residue class where there is at most one relevant factorization of each sign. We only need one sign at a time, since we make the switches farther apart than the span of any local test.

## Statement

Write \(Q(t)=\binom t2\bmod2\), \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). Fix \(0<b<d<.01\). At arbitrarily large even heights there are a balanced cut \(\pi\) differing from \(Q\) on \(O(1)\) rows and a periodic legal singleton word for its full remote owner graph, with the following properties.

1. In every block of \(5L\) columns, only \(O(h)\) actual or reference row colors disagree with the time phase \(Q(x)\). There is a list \(S\) of \(O(h)\) points of the word in that block and a fixed label satisfying all the blocker and projection conclusions of the [full singleton example](owner_first_lift.md#statement). In particular the [local test](component_color_test.md#the-test) fails for every choice of the colors wherever the preliminary restrictions hold and the prescribed points are retained.
2. For the conflicting projections at a row \(y\) of reference color \(Q(v)\), the projection opposing \(Q(v+r)\) has a marked first point and an unmarked second point. The other projection has both points unmarked. These marks use \(Q\) on the source heights.
3. For each cross pair of \(\pi\), a finite modification of this word gives a legal insertion of the pair as its only double, with both infinite tails unchanged. Thus all its [insertion factors](component_label_product.md) in this component are positive.

No maximal rate assertion is made. A return need not keep the supplied points in the test. We prove the result for the word constructed below.

## One switch

Put \(K=43\) and denote representatives modulo \(K\) in \([0,K-1]\) by \([\,\cdot\,]_K\). In this part work in group and index coordinates \((t,z)\). We allow either
\[
 (g,P)=(26,1),\qquad\text{or}\qquad
 g=7,\quad P>10^6\text{ prime},\quad P\equiv16\bmod K .
\]
Thus \(2gP\equiv9\bmod K\) in both cases. At each \(t\) use height
\[
 z_t=\begin{cases}
        2P[gt]_K& K\nmid t,\\
        2PK e_j& t=Kj.
      \end{cases}                                               \tag{1}
\]
The binary sequence \(e\) is constant or has just one step, in either direction.

**Lemma.** The points (1) have no mixed comparison. Every tilted triple has a white fourth point, with even height differing from **every** height in the profile by a magnitude between \(2P\) and \(170P\). Two different triples have different fourth points.

### Tilted triples

The reductions of the points lie on the line \(z=2Pgt\bmod K\). Since \(-1\) is not a square modulo \(43\), here in particular \(1+(2Pg)^2\ne0\bmod K\). Thus a tilted turn has a leg with horizontal change divisible by \(K\). Its heights must differ. This is only possible in class zero, at two times \(t_0,t_1\) with heights zero and \(2PK\) respectively. If the third point were also in class zero, its height and that of the other neighbor would be opposite to that of the turn. Both neighbors would be on the same side of the turn by the step condition. Their horizontal changes could not have negative product.

Write \(a\ne0\) for the third residue, \(u=[ga]_K\) and \(m\) for the horizontal change to this point from the turn \(t_\epsilon\). With \(D=(t_1-t_0)/K\), the dot product gives
\[
                      Dm=-4P^2(u-\epsilon K),\qquad
                      D\equiv-4gP^2\bmod K.                    \tag{2}
\]
The congruence uses \(m\equiv a\). The step fixes the sign of \(D\). Set \(n=|u-\epsilon K|\), so \(1\le n\le42\). Factor \(D=P^i e\), with \(i=0\) if \(P=1\), and \(0\le i\le2\) otherwise, since \(P>4n\) in the prime case. We must have
\[
                   e\mid4n,\qquad e\equiv-4gP^{2-i}\bmod K .
\]
Here are all possibilities, each recorded as \((e,|e|/\gcd(|e|,4))\). They follow by listing the representatives in \([-168,168]\) and keeping second entries at most 42.
\[
\begin{array}{c|c|l|l}
 (g,P\bmod K)& i&e<0&e>0\\ \hline
 (26,1)&0&(-104,26),(-18,9)&(25,25),(68,17)\\
 (7,16)&0&(-116,29),(-30,15)&(13,13),(56,14)\\
       &1&(-104,26),(-18,9)&(25,25),(68,17)\\
       &2&(-28,7)&(15,15),(58,29),(144,36)
\end{array}
\]
In each case and for each sign, the second entries have pairwise least common multiples exceeding 42, even when we combine all three rows for \((7,16)\). Since this entry must divide \(n\), there is at most one choice.

The fourth point is
\[
                 (t_{1-\epsilon}+m,\ 2P(u+K(1-2\epsilon))).
\]
Its column determines \(a,u\) and its height determines \(\epsilon\). Equation (2) and the table then determine \(D,m\), hence \(t_0,t_1\). Its height is outside \([0,2PK]\), and the distance bounds in the lemma follow from \(1\le u\le42\).

### Mixed comparisons

Use \(U=B-A,\ V=D'-C,\ J'=C+D'-A-B\) for the private side, private diameter and difference of sums. We require
\[
             |U|=|V|,\quad U\cdot J'=0,\quad J'\ne0,\quad
                             V\ne\pm U .                         \tag{3}
\]
Write \(x=U_t,\ y=V_t\), both nonzero. They have the same parity by norm equality, so \(J'_t\) is even. All three vectors reduce to multiples of \((1,2Pg)\bmod K\).

First suppose \(K\mid x\). Then \(K\mid y\), and each vertical magnitude is zero or \(2PK\). Equal magnitudes give parallel horizontals or \(J'_z=0\), both impossible. For unequal magnitudes, the widths divided by \(K\) are positive integers with squares differing by \(4P^2\). Factoring, both factors in the difference of squares are even. After dividing each by two their product is \(P^2\). Hence \(P=1\) is impossible and for prime \(P\) the widths in these units are \(P^2-1\) obliquely and \(P^2+1\) horizontally.

If the side is horizontal, \(J'_t=0\). Its endpoints are in one residue class and their sum agrees with that of the oblique endpoints, so they too are in class zero. Since the horizontal chord is longer with the same midpoint column, it also straddles the step, impossible. If the side is oblique the horizontal diameter has height \(2Pu\) with \(0\le u\le K\). Perpendicularity gives
\[
                        P^2-1\mid 4P^2(2u-K),
\]
which fails since \(2u-K\ne0\), \(|2u-K|\le K\) and \(P>10^6\).

Now suppose \(K\nmid x\). Orient the diameter to give \(x\equiv y\bmod K\). Perpendicularity gives \(J'_t\equiv0\bmod K\). Thus corresponding endpoints have equal residues. If their heights agree in both pairs, \(J'_z=0\), impossible. Reverse both chords as necessary so their starting points have different heights at residue zero. The other endpoints have height \(2Pu\) with \(u=[ga]_K\) at residue \(a\ne0\). For some \(\epsilon\in\{0,1\}\) put \(s=1-2\epsilon\), so that
\[
 U_z=2P(u-\epsilon K),\quad V_z=2P(u-(1-\epsilon)K),
                      \qquad J'_z=2PKs.
\]
With \(J'_t=2Kj,\ x-y=2Kr\), the dot product and norm equations give
\[
 xj=-2sP^2(u-\epsilon K),\qquad
 x^2-y^2=4KsP^2(K-2u),\qquad
                    x=Kr+\frac{sP^2(K-2u)}r .                  \tag{4}
\]
Here \(r\ne0\).

For prime \(P\) write \(r=P^i r_0\) with \(i=0,1,2\) and \(r_0\mid K-2u\). For \(i=0,2\) the last expression in (4) gives \(x\) coprime to \(P\) and \(|x|\ge P^2-K^2\), contradicting the first equation. Hence \(i=1\). For \(P=1\) set \(r_0=r\). In both cases \(x=Px_0\) with
\[
             x_0=Kr_0+s(K-2u)/r_0,\qquad |x_0|\le K^2+K.
\]
Thus \(x_0\) is coprime to \(P\), and (4) gives \(|x_0|\le2|u-\epsilon K|<2K\). This forces \(|r_0|\le2\), since otherwise \(|x_0|\ge3K-(K-2)/3\). Reducing \(r_0x\) modulo \(K\) and using \(x\equiv a,\ u\equiv ga\) gives
\[
                        r_0\equiv-2sPg\equiv-9s\bmod K,
\]
a contradiction. This proves the lemma.

## Choosing the periodic word

Use \(J=32K\) special offsets \(r_j=K^j\), one for each tuple
\[
          (w,\rho,\nu,\epsilon)\in
          \mathbb F_K\times(\mathbb Z/4\mathbb Z)^2\times\{1,-1\}.
\]
Put \(R=K^J\). We choose primes \(P_j\equiv16\bmod K\) successively, with \(P_1>10^8 R\) and \(P_{j+1}>10^6P_j\). The additional congruence in their choice is given below. Put \(A=10^6 K P_J,\ N=4A+1\). Take arbitrarily large primes \(p\equiv1\bmod4K\) with \(p>100N^2\), and set
\[
              h=Np+1,\qquad Y(n)=1+pn\quad(0\le n\le N).
\]
The prime choices here and below use [Dirichlet's theorem on primes in arithmetic progressions](https://math.mit.edu/classes/18.785/2021fa/LectureNotes18.pdf#page=1). We only need unbounded primes for each fixed reduced class.

Use \(\pi(Y(n))=n\bmod2\) and \(Q\) off these lattice rows. The cut is balanced as in the [singleton construction](owner_first_lift.md#the-heights-and-offsets), since \(N\equiv p\equiv1\bmod4\). Write each column uniquely as \(tp+c\) with \(-p/2<c<p/2\). At offsets \(0,1,r_j\) the height is \(Y(n_c(t))\) with
\[
 \begin{aligned}
              c_a&=[26a]_K,\qquad b_a=[7a]_K,\\
              n_0(t)&=A+2c_t,\qquad n_1(t)=A+121,\\
              n_{r_j}(t)&=A+B_j+2P_j b_t .
 \end{aligned}                                                 \tag{5}
\]
At other offsets use row one for \(|c|\le N^2+R\), and farther away use the extreme row of reference time color \(Q(tp+c)\). This gives period \(4Kp\).

For the tuple assigned to \(r=r_j\), choose distinct nonzero residues \(a_0,a_1\) with \(2c_{a_\sigma}\ne w\bmod K\) and
\[
      c_{a_\sigma}\equiv Q(\nu+r)+\sigma\rho\bmod2,\qquad
      b_{a_0}-b_{a_1}\equiv1+\rho\bmod2.                        \tag{6}
\]
Indeed the counts for the parity pairs \((c_a,b_a)\) on the 42 nonzero residues are \(11,10,10,11\) in lexicographic order, by listing the residues. We lose at most one index by the exclusion. Put
\[
          \lambda_\sigma=a_\sigma/(w-2c_{a_\sigma})\pmod K.
\]
Since \(p\equiv1\bmod K\), these are the required slope residues independently of the later choice of \(p\).

Write \(P=P_j,\ B=B_j\). We want both values
\[
             \alpha_\sigma=\frac{B+2P b_{a_\sigma}-2c_{a_\sigma}}r
\]
to be integers with \(\alpha_\sigma\equiv\lambda_\sigma\bmod K\) and \(\alpha_\sigma\equiv2\sigma\bmod4\). Choose \(P\) by
\[
  2P(b_{a_0}-b_{a_1})
        \equiv 2(c_{a_0}-c_{a_1})+r(\lambda_0-\lambda_1)
                                                       \pmod {Kr}.
\]
The coefficient is a unit since \(Kr\) is a power of 43 and \(a_0\ne a_1\). The resulting residue of \(P\) modulo 43 is \(26/7=16\). Hence the required prime class is reduced. The two conditions on \(B\) modulo \(Kr\) now agree. Modulo four they agree by (6) since \(P,r\) are odd. Thus \(B\) can be chosen even, in one class modulo \(4Kr\), with
\[
                          |B-1000\epsilon P|\le 4Kr.           \tag{7}
\]
This completes all choices. In particular \(\alpha_\sigma\) has sign \(\epsilon\) and \(0<|r\alpha_\sigma|\le1100P_J\).

### The projections and the marks

Take \(S\) to be all special points in the block. The entire band \(|c|\le N^2+R\) contributes \(O(h)\) points to a block of \(5L\) columns since its width is fixed and \(p\asymp h\). This also bounds the discrepancies of both kinds. For the label \(\{Y(A),Y(A+121)\}\) use the [blocker calculation](owner_lift_return.md#the-failure-in-the-periodic-word). Namely, for \(x\) in the middle \(L\) columns use \(c=0\) if \(p\nmid x\) and \(c=1\) otherwise. Take the nearest \(v+c\equiv x+2\bmod4\) with \(v=Tp,\ K\mid T\). Its distance is at most \(2Kp<h\), and half the distance is odd and prime to \(p\). Thus the endpoints of the vertical alternative at this label row lie in the strip, off the lattice, and have opposite colors. Only \(O(h)\) choices require \(c=1\).

For row \(y\) use \(w=(y-1)/p\bmod K,\ \rho=y\bmod4,\ \nu=v\bmod4\), with sign toward the longer side of the strip. For both choices \(a=a_\sigma\) use
\[
                Y_a=Y(A+2c_a),\quad i=v+p\alpha_\sigma(y-Y_a),
                         \qquad s=pr\alpha_\sigma .
\]
Since \(K\mid A\) and \(p\equiv1\bmod K\), we have \(i/p\equiv a\bmod K\). Thus \((i,Y_a),(i+r,Y_a+s)\) are source points. They lie in the block by \(1100pP_J h<h^2/4\), and \(y+s\) lies in the strip. They satisfy \(r(v-i)+s(y-Y_a)=0\). Omit the lattice rows and all rows within \(h^{2-d}/p\) of any of the \(K\) base heights. This costs \(O(h^{1-d})\) rows and gives the required distance cutoff \(h^{2-d}\), with \(r\le h^d\) for large \(p\). The two shifted rows are off the lattice and differ by two modulo four, giving opposite actual colors. Thus at this one \(v\) the test leaves fewer than \(h^{1-b}\) ordinary rows for every assignment, since the common partner cannot satisfy both demands.

Since \(Y_a\) is odd with \(Q(Y_a)=c_a\bmod2\), we have
\[
                 Q(Y_a+s)=Q(\nu+r)+\sigma(\rho+1)=Q(i+r).
\]
For a projected row with \(Q(y)=Q(v)\) the discrepancy of the first point therefore equals \(Q(y+s)+Q(v+r)\bmod2\). Indeed the four reference discrepancies around a rectangle sum to zero by \(Q(z+k+l)+Q(z+k)+Q(z+l)+Q(z)=kl\bmod2\) and perpendicularity. This proves the precise mark assertion.

## Switching and clearing

At any of the varying offsets in (5) replace the half-height function \([gt]_K\) by
\[
                     F_\ell(t)=\ell+[gt-\ell]_K .
\]
Its constant and scale in (5) remain unchanged. Use \(\ell=0\) on the tails. We can reach \(\ell=-K\) on a central interval of arbitrary length by changing \(\ell\) by one at a time, and then retracing these steps. Each consecutive pair \(F_\ell,F_{\ell+1}\) differs only at \(gt\equiv\ell\bmod K\), where the height increases by \(K\) before scaling. Translating \(t\) by any representative of that class and subtracting \(\ell\) from the half-height gives exactly (1), including the case of a step in reverse. At offset one we may switch \(A+121\) to \(A+1121\) and back.

Perform any finite selection of these operations, with every boundary of a change more than \(10L\) columns from every other boundary, using entire groups for the successive intervals. The common central interval can be taken as long as needed. We verify legality on each local frame of span at most \(L\). Thus a frame sees at most one step, and can be checked by extending the two profiles there to a single step on the full line. All other offsets in the frame use profiles with fixed \(\ell\), or constant indices at offset one. This argument includes the original word.

At each special offset all indices have one parity and lie strictly between zero and \(N/2\). Their height intervals are disjoint. At zero the indices lie in \([A-86,A+84]\), and at one in \([A+121,A+1121]\). At \(r_j\) they are within \(87P_j\) of \(A+1000\epsilon_j P_j\) by (7), where \(\epsilon_j\) is its assigned sign. Within the frame a nonzero absolute difference at a single offset belongs, respectively, to
\[
                 [2,86],\qquad \{1000\},\qquad [2P_j,86P_j].
\]
The largest of two or three such differences from distinct offsets is greater than the sum of the others.

Use the [relative tests](segment_width.md#relative-obstructions). The [vertical argument](owner_first_lift.md#vertical-alternatives) needs just parity within each special offset, distinct heights across special offsets, and the two extreme background rows. These are unchanged. For triples and mixed comparisons internal to one varying offset, divide the horizontal and vertical differences by \(p\) and apply the lemma. Its fourth points have the required actual colors by parity. For offset one a single step between two levels gives a chain, possibly after reflection, so has neither a tilted turn nor a mixed comparison by the [chain calculation](owner_lift_double.md#the-local-comparisons). An offset using only the extremes has no tilted triple with fourth point in the strip. A mixed comparison there would have equal vertical magnitudes by parity since \(N\) is odd. Horizontal chords are parallel and two full-height chords have equal midpoint heights, forcing \(J'=0\).

For a tilted triple using different offsets the product of the horizontal leg changes is divisible by \(p^2\). The longer leg therefore stays at a single special offset \(c\), with horizontal change divisible by \(p^2\), since traversing both extreme rows disallows completion. The other leg has horizontal change at most \(N^2\) in magnitude. If the turn is at \(tp+c\) and its neighbors at \(t'p+c,tp+f\), we have \(|f|\le N^2+R\). Use \(n_f(t)=0\) at background offsets here. The fourth index is
\[
                       n_f(t)+n_c(t')-n_c(t)
                       \quad\text{at column }t'p+f .
\]
It has the correct parity and differs from \(n_f(t')\) by separation. It cannot coincide with a completion internal to \(f\), since such a completion differs from every local height at \(f\) by between \(2P\) and \(170P\) in the lemma, disjoint from the nonzero differences at \(c\). Equality with another completion across offsets forces the same \(t',f\). Two different choices of \(c\) would cancel nonzero differences from two or three distinct offsets. With \(c\) fixed, equality forces the same \(n_f(t)\) and \(n_c(t)\) by separation, so
\[
             (f-c)(t'-t)+p(n_f(t)-n_c(t))(n_c(t')-n_c(t))=0
\]
determines \(t\). This verifies uniqueness and all tests at a fourth point.

Finally the [mixed calculation](owner_first_lift.md#mixed-comparisons) still reduces the check to a common offset. For \(p\mid U_x\) both chords stay in offsets. Unequal vertical magnitudes give \(0<|U_x|/p\le N^2\), hence \(p\mid J'_x\) by perpendicularity, forcing a common offset. Equal nonzero magnitudes give the same conclusion by separation unless both chords traverse the strip, already impossible. For \(p\nmid U_x\) the cited calculation uses only the disjoint special intervals inside \((0,N/2)\) and the two extreme background rows. In particular it does not require periodicity at any offset. This finishes the legality check.

For any cross pair, a nonextreme row can occur at at most one special offset by disjointness. At each varying offset all original heights have the same actual color, so at most one original height needs clearing there. The profile at \(\ell=-K\) uses half-heights \(-K,\ldots,-1\), disjoint from the original \(0,\ldots,K-1\). At offset one the other constant suffices. These replacements cannot introduce the other row of the cross pair, since they preserve actual color. If the pair meets two occupied offsets we perform both changes with the indicated separation.

Within a central block \([v-3L,v+3L]\) after clearing, the number of nonextreme points is \(O(h)\) and their number of distinct heights is \(O(1)\). Thus the [unrestricted insertion proposition](owner_lift_unrestricted.md#statement) applies, for instance with \(\delta=1/2\). It inserts the pair while allowing every original nonextreme point there to stay. The resulting path agrees with the original periodic path on both infinite tails. Continuing along the period returns to the same singleton history. This proves the last assertion for every label.
