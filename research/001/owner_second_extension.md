# Filling the second-point example with singletons

13 December 2026

I show that the list in [the example with marked second points](owner_marked_second_example.md) can be chosen to lie in a legal bi-infinite singleton word. Fill every remaining column in row one. This introduces some tilted triples. Their completions are distinct and have the required color.

**Proposition.** The growth in that example still holds for the specified list after requiring a legal singleton completion to the whole strip, with the full owner graph of \(Q\). Use the same fixed fraction \(10^{-8}\) and the proposed time phase \(Q(x)\) in the projection rule. In the completion below all actual singleton colors are zero. At a tested column \(v\in4P\mathbb Z\) this is \(Q(v)\). At its partner \(v+2\) it differs from \(Q(v+2)\). Thus the proposition concerns the proposed phase. It does not give the growth for a rule testing both actual colors, or give a leading component.

## Setting up the extra tests

Use the same slots
\[
               (i,u_i),\qquad(i+2,u_i+2q_i)
\]
and the same sequential random choices and preliminary exclusions as in the example. Call the two points of a slot old points. A filler is a point in row one. The following facts there will be used.

* There are \(h^{1+o(1)}\) slots in total. The common power \(M=2^{\lfloor .99n\rfloor}\) divides every start and modulus and exceeds \(h^{.92}\). Distinct slots are separated by more than \(h^{.92}\). The number of moduli is \(h^{o(1)}\).
* All old heights are divisible by four and between \(h/2\) and \(3h/4+2P\). The cut is \(Q(y)=\binom y2\bmod2\), with \(4\mid h\).
* Any prescribed values at \(k\) distinct slots have joint probability at most \((20/h)^k\). In particular a nontrivial fixed difference between two distinct slot heights, including a prescribed difference of zero, has probability at most \(20/h\) by conditioning in order. A fixed height at one slot has the same bound.
* The greedy rule already excludes a tilted right angle among old points when a whole slot is one leg.

We bound the expected number of additional violations by \(o(h)\). In these upper bounds allow a potential filler in **every** column, even at a slot, using only configurations with distinct required black columns. All the estimates are finite although the strip is infinite. In each case the old points determine finitely many possible offending configurations, or we bound the number of choices of old points for which any such configuration exists. Delete every slot involved in the additional violations, as well as the slots removed in the original argument, and put a filler at every column left without an old point. Testing all potential fillers before deletion includes every new configuration created by deletion.

The following interval counts will be convenient. At horizontal distances at most \(h^\beta\), for \(\beta\ge1\), there are at most
\[
                     O(h^{1+\beta-.92+o(1)})
\]
pairs of old points in distinct slots, by spacing. At all distances together there are at most \(h^{2+o(1)}\) such pairs.

## Tilted triples

A tilted triple using two fillers must turn at the other point, since a tilted leg cannot join two points in the same row. Its fourth row is then below one. A triple of fillers is impossible.

Suppose two old points at distance \(d\) horizontally are in different slots. Denote their heights by \(1+a,1+b\). A turn at an old point with the third point a filler requires, up to the order of the old points,
\[
                       d t=a|b-a|,\qquad 1\le t\le h^2/d,
\]
where \(t\) is a horizontal length. At a fixed \(t\) there are \(h^{o(1)}\) possible height pairs by factoring \(dt\). A turn at the filler instead requires
\[
                         ab=t(d-t),\qquad 0<t<d.
\]
There are \(O(h^2/d)\) possible \(t\) since \(\min(t,d-t)\le2h^2/d\), again with divisor counts of heights. Each case costs \(O(h^{o(1)}/d)\) in expectation per pair by the joint atom bound. For \(d\le h^{1.1}\) use the spacing and the interval count, giving \(O(h^{1+.18-.92+o(1)})\) in all. At larger distances even the full pair count gives \(O(h^{.9+o(1)})\). Delete the slots of every such triple.

Within one slot a turn at the filler would require \(ab=1\), impossible. Write \(q=q_i\). A turn at the second point gives fourth height \(1-2q\), outside the strip. A turn at the first point requires the filler at \(i+q(u_i-1)\), and its completion is
\[
                     (i+q(u_i-1)+2,\ 1+2q).                    \tag{1}
\]
The completion is white since its row is one modulo four and greater than one. Its color is zero, as is every singleton color. Hence there is no one-point axis rival. If two slots give the same completion then they have the same \(q\) and
\[
                            i+q u_i=j+q u_j .
\]
The vector from the first point of slot \(i\) to that of slot \(j\) would be perpendicular to \((2,2q)\). The greedy exclusion forbids this, independently of which slot was processed first.

After removal of the old triples as in the original proof, (1) therefore describes every possible tilted triple completing in the strip. Its properties exclude hidden rectangles, collisions of two triples at a common completion, and axis rivals at that completion. A vertical alternative to a nonvertical chord with a filler endpoint cannot fit in the strip, since its lower endpoint would be strictly below one.

## Integer lengths between old points

We will also remove all nonhorizontal old chords of integral length, with no upper bound on that length. This controls a comparison with a horizontal chord between fillers. A chord within a slot has nonintegral length. For two different slots and \(d\le h^{1.1}\), factoring \(d^2\) as a difference of squares gives \(h^{o(1)}\) possible height differences. Together with the interval count and the probability for a prescribed difference, this costs \(O(h^{.18+o(1)})\).

For \(d>h^{1.1}\) write the length as \(d+c\), so the nonzero vertical change \(\Delta\) satisfies
\[
 \Delta^2=c(2d+c),\qquad 1\le c\le h^{.9},\qquad
                    d\equiv d_0\bmod M,\quad d_0\in\{0,2,-2\}.
\]
At a fixed \(c,d_0\) the congruence \(\Delta^2\equiv c(c+2d_0)\bmod M\) has at most \(4\sqrt{\gcd(c(c+2d_0),M)}\) residue solutions. Indeed for a nonzero residue with a square root its 2-adic valuation is even, say \(2a\). Removing \(2^{2a}\) leaves at most four odd roots modulo \(M/2^{2a}\), each giving \(2^a\) lifts for the original root. The bound on odd roots follows since for two odd roots \(x,y\), one of \(x-y,x+y\) has valuation one and the other must supply all remaining powers of two. For the zero residue the number of roots is at most \(\sqrt M\) directly.

For each \(d_0\) the sum of these bounds over \(c\) is \(O(h^{.9+o(1)})\). To see this, separate the possible term \(c+2d_0=0\), of cost \(O(\sqrt M)\). For the others use
\[
 \sqrt{\gcd(c(c+2d_0),M)}
       \le \tfrac12\big(\gcd(c,M)+\gcd(c+2d_0,M)\big)
\]
and \(\sum_{1\le j\le X}\gcd(j,M)\le X\,\tau(M)\), by summing over the divisors of \(M\). Here \(\tau(M)\) denotes the divisor count. The exceptional term fits since \(M<h\).

There are \(O(h/M)\) representatives of each residue for \(|\Delta|\le h\). Consequently, with the left column fixed, only
\[
                   O(h^{.9+o(1)}h/M)
\]
pairs \((c,\Delta)\) need consideration. Each determines \(d\), hence a unique possible right column, and costs at most \(20/h\). Summing over left columns gives \(O(h^{.98+o(1)})=o(h)\). This proves the extra deletion estimate.

## Mixed comparisons with fillers

Use the [mixed test](segment_width.md#relative-obstructions) with private side vector \(U\), private diameter vector \(V\), and \(J\) twice the displacement from the midpoint of \(U\) to that of \(V\). Its necessary conditions are
\[
               |U|=|V|,\qquad U\cdot J=0,\qquad
                   J\ne0,\qquad V\ne\pm U .
\]
The two coordinates of \(J\) are even since the side translates by \(J/2\) to the common chord. Thus \(U_y,V_y\) have the same parity. Since all old heights are even and filler heights are odd, an odd number of fillers is impossible. Four fillers give parallel chords. If the two fillers are on one chord, it is horizontal. The other chord would have to be an integral nonhorizontal old chord, already removed.

For one filler on each chord orient both from the filler toward the old point. Let
\[
 U=(x,a),\qquad V=(y,b),\qquad d=
  \text{column of the old end of }V-\text{column of the old end of }U .
\]
Here \(a,b>0\), \(x,y,d\) are signed nonzero integers, and \(d\) is known from the two old columns. Write \(\Delta=b-a\). Then
\[
         x^2-y^2=\Delta(a+b),\qquad x(2d+x-y)+a\Delta=0.        \tag{2}
\]
In particular \(\Delta=0\) would imply \(J=0\). Also \(\Delta>0\) is necessary, since translating the low endpoint of \(U\) by \(J/2\) has to stay in the strip.

Put \(z=d+x-y\). Equations (2) give
\[
                        4xz=\Delta^2+(z-d)^2.                 \tag{3}
\]
Indeed subtract twice \(a\Delta=-x(2d+x-y)\) from \(x^2-y^2\). Hence \(z\ne0\) and \(z\mid\Delta^2+d^2\). At fixed \(d,\Delta\), the divisor choices for \(z\) determine \(x\) by (3), then \(y,a,b\) by (2). Within one slot even \(\Delta\) is fixed up to sign. Thus each slot costs \(O(h^{-1+o(1)})\) by the height atom bound. For two different slots there are at most \(h^{1+o(1)}\) possible height pairs at each \(d\), giving cost \(O(h^{-1+o(1)})\) per pair. Summing the latter bound for \(|d|\le h^{1.6}\) gives \(O(h^{.68+o(1)})\).

For \(|d|>h^{1.6}\), we have \(|y|<|x|\) and \(a\Delta\le x^2\) by the first equation of (2). Thus \(2|d|\le3|x|\). Consequently
\[
          |2d+x-y|\ll h^2/|d|,\qquad |x+y|\ll h^2/|d| .
\]
For the second bound use \(|x-y|\gg |d|\) from the first and factor \(x^2-y^2\). These two small integers have \(O(h^{.8})\) joint choices and give \(x,y\). Equations (2) then give \(\Delta^2\) and \(a\Delta\), hence \(a,b\). The total expectation at these distances is \(O(h^{2+o(1)}h^{.8}h^{-2})\). This completes the mixed count.

All additional expected deletions sum to \(o(h)\). In the original experiment the probability of losing the required distinct-row counts before deletion is \(o(1)\), so one can ensure the original conclusions and the new deletion bound together. Every stage still has enough rows at every target. The resulting word passes all the singleton tests with the full remote owner graph, proving the proposition.


## A variant with the original colors at both tested columns

One can also arrange that the original singleton colors at **both** \(v\) and \(v+2\) are the phase colors for every \(v\) used in the growth proof.

**Proposition.** With the same range of \(\delta\), the same threshold \(10^{-8}h\), and an old list of \(O(hL\log L)\) points, there are arbitrarily large heights and legal bi-infinite singleton words for which the prefix grows to length \(\gg h^2\) using the original colors of both columns in every witnessed ban. The first points of the ordered sources agree with the reference phase \(Q(x)\) and their second points disagree with that phase.

The list used for projections is the specified set of old points, as before. The completion in this variant still has many disagreements with the phase away from the tested columns. This does not give a word with the entropy or the global disagreement bounds of a leading component.

### Changes in the construction

Keep \(P\) and its prime factors as in the original example and use
\[
                      h=128P+2,\qquad W_*=hP/64 .
\]
Then \(Q\) is balanced on \([1,h]\). Every consecutive block of four rows has two rows of each color, and the two extra rows have colors zero and one. In particular \(Q(1)=0\) and \(Q(h)=1\).

Keep the same start of the iteration, the same stages for \(b\ge100\lambda\), and double in the last range only until \(W>W_*/4\). In particular \(D\le W_*/2\) in every stage. Every chosen divisor \(d\ge W_*/D\) is at least two. In the choice of starts omit \(4P\mathbb Z\). When at least two divisors are used, these starts have already been removed as intersections. With just one divisor, the progression \(4q\mathbb Z\) loses at most a fraction \(1/d\) up to rounding. In this case at least \(h/(3000f)\) candidates remain, by \(W/(16q)\ge h/(1024f)\) and \(f=2\). This leaves the same \(m=\lfloor 10^{-7}h\rfloor\) choices of starts available per stage. All estimates for \(M\), the scales and the slot spacing hold unchanged since \(\log h\) still lies between \(.69n\) and \(.74n\).

Choose \(u_i\equiv4\bmod8\) in the same interval \([h/2,3h/4]\). There are \(h/32+O(1)\) initial choices. The identical greedy exclusion costs at most \(2(26+11)10^{-7}h+o(h)\), so at least \(h/40\) choices remain. Both heights of each slot are now four modulo eight, since \(4\mid q_i\). Use the conditional atom bound \(40/h\) in place of \(20/h\) in all moment and deletion estimates. In particular the bound \(2^m(40m/h)^{m/2}\) still tends to zero exponentially. All the old-only checks and row counts therefore apply in this variant. The final prefix can stop at \(W_*/4\) since this length is already \(\gg h^2\).

Write \(\mathcal V\) for the union of the sets \([W,D]\cap4P\mathbb Z\) used in the construction. Put a **high filler** at \((v+2,h)\) for each \(v\in\mathcal V\). All remaining unoccupied columns use **low fillers** in row one. There are \(O(h)\) high fillers since their spacing is at least \(4P=(h-2)/32\) and the positions lie within length \(O(h^2)\). They do not overlap the old slots since all starts in \(4P\mathbb Z\) were omitted. In fact they have horizontal distance at least \(M-2\) from every old point, by the common divisibility by \(M\). Also every \(v\in\mathcal V\) itself has a low filler. Thus the original singleton colors at \(v,v+2\) are respectively \(0,1\). The original projected rows at these columns both have color zero. This gives the stated bans, provided we can finish the legality check.

### Triples, their completions, and vertical rivals

Keep the high fillers throughout. Before any deletion, count every possible low filler as above. With no high filler in a triple, the same proof applies up to the color of the column containing (1). That column cannot be one of the high fillers. Otherwise \(i+q(u_i-1)=v\) for a multiple \(v\) of \(4P\), impossible since both \(i,v\) are divisible by \(4q\) and \(4\nmid u_i-1\). In particular all surviving triples of this kind still have white completions of the original column color.

A triple using only the two extremes cannot complete in the strip. A triple with one old point and two high fillers has its fourth point above the strip. With two old points in different slots and one high filler use the earlier two-old-point estimate after reflecting the vertical coordinate by \(y\mapsto h+1-y\). The arithmetic count of heights uses only the atom bound and does not require a congruence. This costs \(o(h)\). With one whole slot and one high filler, a turn at the filler is again impossible, and a turn at the first point gives a fourth row above \(h\). For a turn at the second point, a high filler would have to be at
\[
                         i+2-q(h-u_i-2q)=v+2 .
\]
But \(4q\mid i-v\) and \(h-u_i-2q\equiv2\bmod4\). Thus this case does not arise.

For one old point at \((x,u)\), a low filler and a high filler, the turn must be at the old point. A leg traversing the whole height would send the fourth point out of the strip. The horizontal changes to the high and low fillers, respectively \(d,e\), must satisfy
\[
                        de=(h-u)(u-1).
                                                               \tag{4}
\]
Here \(d\equiv 0\) or \(2\bmod M\). Since \(h\equiv2\bmod M\) and \(u\equiv4\bmod8\), the right side has 2-adic valuation one. Hence only \(d\equiv2\bmod M\) is possible.

For \(|d|\le h^{1.1}\) there are \(O(h^{.1})\) high fillers to consider per old point. Factor \(|d|=d_1d_2\) with \(d_1\mid h-u,\ d_2\mid u-1\). Some such factorization exists by (4). One factor is at least \(\sqrt{|d|}\), so for each factorization there are \(O(1+h/\sqrt{|d|})=O(h^{.54})\) possible \(u\), as \(|d|\ge M-2\). The divisor count and height atom give \(O(h^{-.36+o(1)})\) in all per old point. For \(|d|>h^{1.1}\), we have \(|e|\le h^{.9}\). At fixed \(e\) the congruence
\[
                  2e\equiv(2-u)(u-1)\pmod M
\]
has at most one even solution modulo \(M\). Subtract two such equations and the factor \(3-u-u'\) is odd, hence invertible. There are then \(O(h/M)\) choices of \(u\) in the strip. Each determines \(d\) by (4). This costs \(O(h^{.9}/M)=O(h^{-.02})\) in expectation per old point. Delete the slots touching these triples. All the additional triple costs over the entire list are \(o(h)\).

The new triples therefore create no further owner or six-point tests. Vertical alternatives involving a high filler cannot occur, as with any extreme endpoint.

### Mixed comparisons with high fillers

For the mixed comparison of \(U,V,J\) as above, the low filler is the only point of odd height. Since \(J_y\) is even, the number of low fillers is even. We need consider only zero or two low fillers in a test involving a high one.

**No low filler.** Four high fillers give parallel chords. With three high fillers one chord would be horizontal and the other would have to give an integral nonhorizontal length between a high filler and an old point. With two high fillers on a common chord the corresponding nonhorizontal integral chord would have two old ends, already treated. With two high fillers on different chords, the remaining two points are old. Reflect row heights by \(y\mapsto h+1-y\) and apply (2) and (3) and their estimates, which apply to heights measured from either boundary. In the same-slot case the old height difference is still fixed up to sign.

To exclude the required integral lengths between a high filler and an old point, repeat the integer-length count. For \(d\le h^{1.1}\) each old point has \(O(h^{.1})\) possible high partners, and at most \(h^{o(1)}\) height differences per partner. At larger \(d\) keep the old column fixed, allow either side for the other column, and use the identical congruence modulo \(M\) for \(\Delta^2=c(2d+c)\). The allowed residues of \(d\) are still \(0,2,-2\). Each \((c,\Delta)\) determines the distance and the old height up to signs since the other end is at height \(h\). Thus \(O(h^{.9+o(1)}h/M)\) possibilities per old column cost \(O(h^{.98+o(1)})\) in all, as before.

It remains in this case to handle one high filler and three old points. Treat the high filler as a position of known height distinct from all slots. In span \(O(h^{1.1})\) the count of candidate quadruples is still at most \(h^{1+.54+o(1)}\) by spacing and the \(O(h)\) total high positions. Among the three old points at least one belongs to a slot used just once. The quadratic norm equation in its height gives the same \(O(1/h)\) probability as before.

In span \(D'>h^{1.1}\), if \(U_x\) has magnitude at least \(D'/5\), matching the two pairs of corresponding endpoints as in the old-only proof puts the high filler within \(O(h^{.9})\) of an old point, impossible. Otherwise \(U\) is a whole slot, since its horizontal change is \(O(h^{.9})\) and it cannot involve the high filler. The diameter joins a high filler to one point of another slot and has length at most \(2h\). There are at most \(h^{2+.18+o(1)}\) choices of the columns. Given them, the norm first fixes the old diameter height up to two choices because the side is a whole slot of known length and the high endpoint is fixed. Perpendicularity then fixes \(J_y\), since \(U_y\ne0\), hence fixes the height of the whole slot. Thus the cost per choice is \(O(h^{-2})\).

**Two low fillers.** If the two are on the same chord, the other chord is horizontal or has one high and one old endpoint. The latter integral lengths have already been excluded. If both remaining endpoints are high, the two chords from low to high have equal midpoint height, hence \(J_y=J_x=0\).

The final case has one old point, one high and two low fillers, with a low point on each chord. Orient each chord upward and use the variables of (2). Since \(\Delta=b-a>0\), the old point is the upper end of \(U\), the high filler the upper end of \(V\). In the notation there we have
\[
 a\equiv3\bmod8,\quad b=h-1\equiv1\bmod M,\quad
 d\equiv0\ \text{or}\ 2\bmod M,\qquad
                         \Delta=b-a\equiv6\bmod8 .
\]
Thus \(x^2-y^2=\Delta(a+b)\) has 2-adic valuation three. The integers \(x,y\) have the same parity by the norm equation. They must be odd since two even squares have difference either divisible by 16 or of valuation two. Also \(x-y\equiv2\bmod4\) by \(x(2d+x-y)=-a\Delta\). Hence \(x+y\equiv4\bmod8\), and
\[
                   x(x-y)=2x^2-x(x+y)\equiv6\bmod8 .
\]
As \(-a\Delta\equiv6\bmod8\), this forces \(4\mid d\), so \(d\equiv0\bmod M\). Now \(xy\equiv x^2+a\Delta\bmod M\). Squaring and using \(y^2=x^2-\Delta(a+b)\) gives
\[
                 \Delta\big((3a+b)x^2+a^2\Delta\big)
                                      \equiv0\bmod M .
\]
Divide by two twice, using the valuations of \(\Delta\) and \(3a+b\), to obtain
\[
                \frac{3a+b}{2}x^2+a^2\frac{\Delta}{2}
                                      \equiv0\bmod8 .
\]
But \(x^2\equiv a^2\equiv1\bmod8\), so the left side reduces to \(a+b\equiv4\bmod8\). This excludes the last case.

All the extra expected losses are \(o(h)\) over the entire construction. Keep the high fillers fixed and delete every offending old slot before filling the other columns in row one. The original argument now gives the required legality and growth with the prescribed actual colors at the targets and their partners.


## A completion with few disagreements in the whole word

**Corollary.** In the actual-color variant the bi-infinite completion may be required to have
\[
       \#\{x\in\mathbb Z:Q(y_x)\ne Q(x)\}
                     =O(hL\log L\,(\log h)^3)=o(h(\log h)^6),   \tag{5}
\]
where \(y_x\) denotes the original singleton row and \(L=\log\log h\). The specified old list, the \(10^{-8}h\) threshold, the agreements at every tested \(v,v+2\), and the quadratic growth are unchanged.

This bound on **all** the disagreements still exceeds the \(O(hL^2)\) budget in [the sparse disagreement estimate](sparse_reference_charge.md). Only the specified old list needs \(O(hL\log L)\) points for the growth. The background used here has just two rows and does not give an entropy lower bound for a leading component. The [next proof](owner_second_sieve.md) removes the extra logarithmic factor at a smaller fixed cutoff.

### Choosing which high fillers to keep

Use the same random old slots as in the variant. The default filler at column \(x\) is now low if \(Q(x)=0\) and high if \(Q(x)=1\). We will force some more columns low, never forcing a column from
\[
                         \mathcal H=\{v+2:v\in\mathcal V\}
\]
low. In particular all columns of \(\mathcal H\) still use high fillers and every tested \(v\) uses a low filler. We may delete old slots before filling columns. As before, upper bounds allow potential fillers of either type at all columns, and each counted configuration has its required points in distinct columns.

Retain the deletion rules from the proof of the variant when applied to arbitrary low fillers and the prescribed high positions \(\mathcal H\). These rules cost \(o(h)\) slots in expectation. In particular, a forbidden configuration with exactly one potential high filler cannot use a position of \(\mathcal H\) after these deletions. We must still check comparisons using two or more high fillers when some of them lie outside \(\mathcal H\).

We first record the additional positions to force low. In these lists take all old points before deletion. Omit \(\mathcal H\) from the lists. If a column remains occupied by an old point there is no filler to choose there.

1. For each slot force low the column of (1). This column is outside \(\mathcal H\) by the modulo \(4q\) argument above. A turn at the second point of the slot with a high filler would require that filler at \(i+2-q(h-u_i-2q)\). Force this position low too. It is also outside \(\mathcal H\).
2. For each old point \((x,u)\) force low the possible high positions \(x+d\) in (4), so \(d\) is a signed divisor of \((h-u)(u-1)\).
3. For each old point force low the high positions giving an integral chord with that point. The signed horizontal change \(d\) must satisfy \(k^2-d^2=(h-u)^2\) for some integer \(k\).
4. Consider two low fillers on different chords of a mixed comparison with one high filler and one old point. Equations (2) apply with \(a=u-1,\ b=h-1\), since the common chord is in the strip and \(\Delta>0\). The horizontal changes satisfy
   \[
                     x^2-y^2=(h-u)(h+u-2).
   \]
   For each factorization giving \(x,y\), the second equation of (2) determines the signed distance \(d\) from the old point to the high one since \(x\ne0\). Force that high position low.

The last three rules work at the omitted positions as well in the following sense. For (4) the previous proof deletes any old point causing that turn with a high filler in \(\mathcal H\). For an integral chord it deletes any old point giving that length with such a high filler, without needing to specify the other chord. For rule 4 the congruence argument already excludes the mixed comparison at a position in \(\mathcal H\).

Each old point contributes \(O(1)\) positions under rule 1 and at most a constant times
\[
       \tau((h-u)(u-1))+\tau((h-u)^2)+\tau((h-u)(h+u-2))
\]
under the other rules, by signed factorization. Each divisor count has expectation \(O((\log h)^3)\). Indeed \(\tau(rs)\le\tau(r)\tau(s)\) and \(\tau(r)^2\le d_4(r)\), where \(d_4\) counts ordered positive factorizations into four factors. The latter inequality follows from \((j+1)^2\le\binom{j+3}{3}\) at each prime exponent \(j\). Summing three factors first gives
\[
                  \sum_{r\le 2h}d_4(r)
                  \le 2h\left(\sum_{j\le 2h}\frac1j\right)^3 .
\]
Use the \(40/h\) height atom bound, injectivity in \(u\) of each linear factor separately, and Cauchy. Summing over the \(O(hL\log L)\) old points proves the expected bound in (5) for the number of extra low positions.

### Verification with the enlarged set of high positions

**Triples and vertical alternatives.** Any triple of fillers completing in the strip is impossible. A tilted triple needs two nonhorizontal legs, so with heights restricted to the two extremes its fourth row would be outside. The same holds with one old point and two fillers at the same extreme. With one old point and two different extremes use rule 2. With two old points in distinct slots and one arbitrary high filler use the reflected two-old-point count from the variant. That count allowed a filler at every column and hence still costs \(o(h)\) slots. Within one slot rule 1 removes the possible high turn and gives the correct color at each completion of a low turn. In fact at (1) any old point has color zero and row divisible by four, while the completion has color zero and row one modulo four. A low filler there also has color zero and a different row. The other checks for (1), including uniqueness, are unchanged. There are no additional triple collisions, owner errors or hidden rectangles. A nonvertical chord with either extreme as endpoint still has no vertical alternative in the strip.

**Mixed comparisons except for one high filler and three old points.** As above, the number of low fillers is even. With two low fillers and at least one high filler, the possibilities are a horizontal comparison with an integral chord handled by rule 3, a comparison of parallel chords, the equal-midpoint-height case \(J=0\), or rule 4. With no low fillers, four high fillers give parallel chords. Three high fillers require the integral length in rule 3. Two high fillers on a common chord require a parallel chord or a nonhorizontal old chord of integral length, already removed. For two high fillers on different chords use the reflected proof of (2) and (3), which did not restrict the filler columns. When no high filler occurs, the original low-filler and old-only proofs apply.

**One high filler and three old points.** We prove that even with the high position arbitrary the expected number of these comparisons is \(o(h)\). Delete all slots touching any of them. The length from an old point to the high row is at least \(h/4-2P\), which exceeds every whole-slot length \(2\sqrt{1+q^2}\) for large \(h\). Thus a whole slot cannot itself be one chord.

Fix the four columns and the assignment to the side \(U\) and diameter \(V\). I claim that the probability of the mixed equations is \(O(h^{-2})\).

* For three distinct slots, first suppose \(U\) contains the high filler. Given the other endpoint of \(U\), norm equality fixes \(V_y\) up to sign, and perpendicularity fixes \(J_y\) since \(U_y\ne0\). Thus the two heights on \(V\) have at most two joint choices. If \(V\) contains the high filler and \(U_y\ne0\), give the other endpoint of \(V\) and solve first for \(U_y\), then \(J_y\). If \(U_y=0\), norm equality fixes the old height on \(V\) up to two choices and the two endpoints of \(U\) must have equal heights. In all cases there are \(O(h)\) choices of three slot heights, and the joint atom bound gives the claim.
* For two slots, the repeated slot has one endpoint on each chord. Orient the chords starting at these endpoints. Write \(U=(t,\alpha)\), let \(R=(r,s)\) be the vector from the start of \(U\) to the start of \(V\), and let \(T=(\tau,\eta)\) be the corresponding vector between the ends. Here \(R=\pm(2,2q)\) is fixed, and \(t,\tau\) are known. We have \(V=U+T-R\) and \(J=T+R\). Perpendicularity and norm equality imply
  \[
            t(\tau+r)+\alpha(\eta+s)=0,\qquad
            4(tr+\alpha s)=(\tau-r)^2+(\eta-s)^2 .
  \]
  As \(s\ne0\), the second equation gives \(\alpha\) as a quadratic polynomial in \(\eta\) with leading coefficient \(1/(4s)\). Substitution in the first gives a cubic with that same nonzero leading coefficient. Thus there are at most three choices for \(\eta,\alpha\). Since the high endpoint is fixed, these determine both slot heights. The joint atom bound again proves the claim.

In span at most \(h^{1.1}\), choose one old column, the other two old columns within that span, and the high column. There are at most \(h^{1+.36+1.1+o(1)}\) choices by spacing, enough by the claim.

For larger spans, take a dyadic range \([D',2D')\) with \(D'\gg h^{1.1}\). If \(|U_x|\) is at least a fifth of the span, orient both chords to the right. Matching corresponding endpoints as in the original argument puts each matched pair within \(O(h^2/D')\) columns. One matched pair consists of two old points, necessarily a whole slot. The other matched pair consists of an old point and the high filler. There are at most
\[
                h^{1+o(1)}\,O(D'/h^{.92})\,O(h^2/D')
                        = h^{2.08+o(1)}
\]
choices. Indeed choose the whole slot, the other old point, then the high position. If instead \(|U_x|\) is smaller than a fifth of the span, we have \(|U_x|\ll h^2/D'\) as before. Hence \(U\) contains the high filler, since two old points this close would form a whole slot. The endpoints of \(V\) are old and within \(2h\) of one another. Choose the old endpoint of \(U\), one endpoint of \(V\) within \(2D'\), the other within \(2h\) of that endpoint, and then the high position. The count is at most
\[
         h^{1+o(1)}\,O(D'/h^{.92})\,O(h^{.08})\,O(h^2/D')
                          =h^{2.16+o(1)} .
\]
In both ranges \(D'=O(h^2)\) follows from the bound on the span of a mixed comparison in the [segment criterion](segment_width.md#relative-obstructions). The \(O(\log h)\) ranges and the probability \(O(h^{-2})\) give \(o(h)\) expected losses in total.

### Conclusion

Take the union of all slot deletions and all extra low lists. The deletion expectations are \(o(h)\), and the probability of the original projection counts before deletion tends to one. By Markov's inequality we may satisfy these requirements while also keeping the number of extra low positions within a fixed multiple of its expectation bound. Every old point adds at most one more disagreement. This proves (5). The extra checks allowed all potential low fillers and all relevant high positions before deletion, so filling the freed columns does not create any unchecked test. No high position in \(\mathcal H\) has changed and no tested \(v\) has changed. Thus every tested column retains the required number of growth witnesses with the required actual colors.
