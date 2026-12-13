# Exact failure on a sparse list with the unedited quadratic cut

13 December 2026

Here I remove every exceptional row from [the sparse example](owner_first_exact.md). Restricting the times of each height modulo four makes the repeated horizontal chords harmless. I also put each of the two label rows at the actual site of the conflicting projections.

The result has a limitation which can be checked directly. The list is legal with blanks, but **cannot** be completed to a full singleton word with the same remote owners. The failure of completion comes from two different missing points in the same column. This distinguishes two uses of legality in analyzing the [local color test](component_color_test.md#the-test).

## Statement

Let \(Q(n)=\binom n2\bmod2\). Use \(Q\) itself for the balanced row cut, the reference row coloring and the reference time phase. Use all cross pairs as remote owners. A point \((i,u)\) is marked when \(Q(u)\ne Q(i)\). Fix \(0<b<d<.01\) and \(L=2(1+\lfloor(h-1)^2/4\rfloor)\).

**Proposition.** At arbitrarily large heights there is a list of singleton and empty columns on the infinite strip satisfying the [relative tests](segment_width.md#relative-obstructions) with the prescribed owners. It has \(O(h)\) points in every block of length \(5L\). Use all the specified points of such a block as the old list \(S\) and retain them.

For one fixed label and every position \(x\) in the middle length \(L\) interval \(I\), there is a retained horizontal blocker at a column \(v\) within \(h\) of \(x\). For **every** row \(y\) at \(v\), two ordered pairs \((i,Y),(i+r,Y+s)\) in the list, with the same positive gap \(r\), give
\[
            r(v-i)+s(y-Y)=0,\qquad s\ne0,\qquad
            v\ne i,\qquad 1\le y+s\le h .                       \tag{1}
\]
The two rows \(y+s\) have opposite colors. In both pairs the second point is unmarked. For all but \(O(h^{1-d})\) choices of \(y\), both pairs also meet
\[
                      |v-i|\ge h^{2-d},\qquad r\le h^d.         \tag{2}
\]
Consequently the local color test fails at the blocker itself for every packet assignment, whenever the preliminary restrictions on \(x\) hold. For a row \(y\) of the reference phase \(Q(v)\), the projection conflicting with \(Q(v+r)\) starts at a marked first point.

This is not a counterexample to insertion in a leading component. It concerns the tests with a specified sparse list. The impossibility of filling certain blanks while keeping the list will be proved at the end.

## The finite parameters

We use 26 symbols. Two of them are \(B_0,B_1\), called blocker symbols. The other 24 are called ordinary symbols. These names describe the construction only. All rows of the cut are ordinary in the sense of the color test.

Give the ordinary symbols all types
\[
                 (f,g)\in\mathbb Z/4\mathbb Z\times\{0,1\},
\]
three symbols of each type. Enumerate them as \(j=1,\ldots,24\) in any order and give each symbol an integer \(z\) as follows.
\[
     z_{B_0}=0,\quad z_{B_1}=1,\qquad
     z_j=4\cdot10^j+
              \begin{cases}
                   3&g=0,\\
                   0&g=1 .
              \end{cases}
\]
The nonzero absolute differences determine the pair of symbols. Indeed each positive entry after the first positive one is greater than twice its predecessor, so the ranges of differences with different larger entries are disjoint. Write \(Z=\max z_j\).

Choose a fixed prime \(K\equiv1\bmod4\) exceeding \(10^8(Z+1)^2\). Below we also use arbitrarily large primes \(p\equiv1\bmod4\). Unboundedness of these primes follows by taking odd prime divisors of \(4(p_1\cdots p_n)^2+1\) for a finite list of odd primes.

**Choice of time residues.** We can choose \(x_a\in\mathbb F_K\) for the 26 symbols so that the points \(P_a=(x_a,z_a)\) have the following properties.

1. All circular distances between distinct \(x_a\)'s exceed \(Z^2\).
2. All squared distances of distinct pairs of points \(P_a\) are nonzero and different from one another. There is no right angle on three different symbols.
3. For each \(\tau=x_{B_0},x_{B_1}\) separately, the lines through pairs of ordinary points have distinct intercepts on the line \(x=\tau\). Their intercept heights are disjoint from all the ordinary \(z_a\)'s.

To verify existence, the first condition excludes at most \(\binom{26}{2}(2Z^2+1)\) linear equations. Nonzero squared distances, their distinctness, and the nonzero dot products at turns are inequalities for nonzero polynomials of degree at most two in the \(x_a\)'s. For distinct squared distances one can use the squared term of a symbol belonging to just one of the two pairs. For the dot product one can use the product of the two nonturn variables.

For \(\tau\) fixed as above, the intercept for \(i,j\) is
\[
             \frac{(x_j-\tau)z_i+(\tau-x_i)z_j}{x_j-x_i}.
\]
As a rational function in \(x_i\) it is nonconstant, since \(z_i\ne z_j\) and \(x_j-\tau\) is not identically zero. For two different pairs vary a variable in just one pair. Clearing denominators in the unwanted equalities thus gives nonzero polynomials of degree at most two. All the inequalities in conditions 2 and 3 together number fewer than \(10^6\). For independent uniform choices over the field, each unwanted polynomial equality has probability at most \(2/K\). This elementary degree bound follows by expanding in one variable, applying induction to the leading coefficient and the one-variable root bound otherwise. Together with the linear exclusions the sum of probabilities is less than one.

The role of condition 3 is the following. For either center \(\tau\), a field element \(w\), and prime \(p>K\), use
\[
                     \lambda_a=\frac{x_a-\tau}{p(w-z_a)}       \tag{3}
\]
for the ordinary symbols. Say such a symbol is usable if this is defined and differs from every other defined ratio. At most two symbols are unusable. A collision makes \(w\) the intercept height of that pair, and a zero denominator cannot occur at the same \(w\) as a collision. In particular every type has a usable symbol. For each usable \(a\) its ratio is nonzero and
\[
            x_{a'}+p\lambda_a z_{a'}=x_a+p\lambda_a z_a,\qquad
              a'\text{ ordinary}\quad\Longrightarrow\quad a'=a. \tag{4}
\]
Indeed the right side is \(\tau+p\lambda_a w\), which characterizes the same ratio at \(a'\).

## Columns and heights

Put
\[
          J=2\cdot K\cdot4\cdot4\cdot2,\quad
          R_*=3 K^{3J},\quad A=10^5 K^3 R_*,\quad N=2A+1,
          \qquad h=Np+1 .
\]
All parameters except \(p,h\) are fixed. Take \(p\equiv1\bmod4\) sufficiently large compared to them. Since \(h\equiv2\bmod4\), the cut \(Q\) is balanced. Write
\[
                       Y(z)=1+p(A+z),\qquad Y_a=Y(z_a).
\]
For an ordinary symbol of type \((f,g)\) one has \(Y_a\equiv g\bmod4\).

Use integer times \(t\) as follows. A time has symbol \(a\) if \(t\equiv x_a\bmod K\) and the indicated restriction modulo four holds.

* For an ordinary symbol \((f,g)\) require \(t\equiv f\bmod4\).
* For \(B_0\) use \(t\equiv0,1\bmod4\). For \(B_1\) use \(t\equiv2,3\bmod4\).

All other times are unused. At every used time \(t\) put a point of height \(Y_a\) at column \(tp\), called offset zero in its group. Blocker groups have just this one point. The proposed label is \(\{Y_{B_0},Y_{B_1}\}\), with heights congruent to 1 and 2 modulo four.

Enumerate in any order the following \(J\) choices by \(j=1,\ldots,J\).
\[
         \tau\in\{x_{B_0},x_{B_1}\},\qquad w\in\mathbb F_K,\qquad
         \rho,\nu\in\mathbb Z/4\mathbb Z,\qquad
                         \text{a sign }+,- .
\]
Use offset \(r=eK^{3j}\), where \(e=1\) or \(3\) is chosen so that \(Q(\nu+r)=0\). This is possible since \(K\equiv1\bmod4\). For this choice of data put \(g=1\) for even \(\rho\) and \(g=0\) for odd \(\rho\). Choose usable symbols \(a_0,a_1\) of types
\[
                            (\nu,g),\qquad(\nu+2,g)
\]
respectively. Take two integer lifts of the given sign satisfying
\[
 \alpha_\sigma\equiv\lambda_{a_\sigma}\pmod K,\qquad
 \alpha_\sigma\equiv2\sigma\pmod4,\qquad
               1\le|\alpha_\sigma|\le4K\qquad(\sigma=0,1).      \tag{5}
\]
This follows from the Chinese remainder theorem. For every group of symbol \(a_\sigma\), put at \(tp+r\) the height
\[
                            Y(z_{a_\sigma}+r\alpha_\sigma).
\]
The two selected symbols are the only ones using that offset.

All offsets are less than \(p\), and one column carries at most one point. There are \(O(1+D'/h)\) points in any interval of length \(D'\), since \(p=(h-1)/N\) and each group has at most \(J+1\) points. The constants here are large but independent of \(p\). All points are within \(h/10\) of the center of the strip since \(4KR_*+Z<A/10\).

We record two separation properties of the height indices.

* The intervals of indices at different offsets are disjoint. At zero use \([0,Z]\). Each positive offset uses one sign and absolute values in \([r-Z,4Kr+Z]\). Consecutive offsets grow by a factor at least \(K^3/3\).
* Every nonzero absolute difference at one offset determines that offset and the unordered pair of heights. At zero this was checked when choosing the \(z_a\)'s. At a positive offset the one nonzero difference lies between \(2r-Z\) and \(8Kr+Z\), by (5). These ranges are also disjoint.

## Legality with the unedited cut

The tests are those for [the earlier sparse list](owner_first_exact.md#legality-of-the-sparse-list). With a singleton or blank at each column the local comparisons needing a black vertical pair are absent. We check vertical alternatives, tilted triples and their missing points, and mixed comparisons.

### Vertical alternatives

For distinct offsets the horizontal distance \(m\) is prime to \(p\), and the vertical change is a nonzero multiple of \(p\). An integral length \(l\le Np\) would force one of the positive factors \(l-m,l+m\) to be divisible by \(p^2\), since \(p\nmid 2m\). Both are smaller than \(p^2\).

At a common offset write the absolute changes as \(pk,pd'\) with \(k>0\). A vertical alternative needs \(k\) even for the horizontal midpoint. It needs a length \(pD'\) with \(D'\) integral and
\[
                         (D'-k)(D'+k)=(d')^2 .
\]
For \(d'=0\), even \(k\) is a multiple of four. Indeed a repeated height at this offset belongs to just one symbol. Ordinary repetitions have one index modulo four. Each blocker symbol uses two consecutive classes modulo four, so its even differences too are divisible by four. The ends of the vertical alternative must have equal \(Q\)-color.

For \(d'>0\) at offset zero the two times have different symbols. By the circular separation, \(k>Z^2\ge(d')^2\), impossible in the displayed factorization. Finally, at a positive offset, two different symbols have times differing by two modulo four. Their base heights have the same residue \(g\) modulo four, and the two lifted slopes differ by two modulo four. As \(r,p\) are odd, \(d'\equiv2\bmod4\). Thus \(k^2+(d')^2\equiv8\bmod16\), not a square.

### Tilted triples

All heights are one modulo \(p\). At the turn of a tilted triangle the product of the horizontal changes is divisible by \(p^2\). If both changes are divisible by \(p\), the points share one offset. Reducing their differences divided by \(p\) modulo \(K\) gives the differences of the corresponding \(P_a\)'s, since all nonzero offsets are divisible by \(K\). Both neighbors have a different symbol from the turn since the two vertical changes are nonzero. Perpendicularity would give either a zero squared norm or a right angle in condition 2. Both are impossible.

Otherwise one horizontal length is a multiple of \(p^2\). The other is at most \(N^2\), hence joins points in a single group \(t\) because \(p-R_*>N^2\). The turn is therefore at an ordinary symbol \(a\). Write \(c,f\) for the offsets of the turn and its short neighbor, and \(z_a+w_c,z_a+w_f\) for their height indices. Here \(w_0=0\) and \(w_c=c\alpha_c\) at any positive offset, with \(\alpha_c\) its chosen slope for this symbol. The long neighbor is at offset \(c\) in a group \(t'\) of symbol \(a'\) and has index \(z'\equiv z_{a'}\bmod K\). Necessarily \(a'\ne a\).

The exact equation is
\[
            (f-c)(t'-t)+p(w_f-w_c)(z'-z_a-w_c)=0 .              \tag{6}
\]
Use the smaller of the two \(K\)-adic valuations of \(c,f\), counting zero as having infinite valuation. The valuations differ since the offsets are distinct. Divide by this smaller power of \(K\), then reduce modulo \(K\). The surviving offset coefficient is a unit, and its slope reduces to the \(\lambda_a\) of that offset. Thus
\[
                         x_{a'}-x_a+p\lambda_a(z_{a'}-z_a)=0 .
\]
By (4), \(a'\) must be a blocker symbol. Therefore \(c=0\), and the remaining triangles have fourth point
\[
                  (t'p+r,\ Y_{a'}+pr\alpha_\sigma),             \tag{7}
\]
where \(r=f\) and \(a=a_\sigma\) for this offset.

The column of (7) is blank. This rules out a hidden rectangle and an axis rival for the triple. Also (7) determines the triple uniquely. Its column gives \(t',r\) and the symbol \(a'\). Its height gives the slope and thus the symbol \(a\) of the turn, as the two slopes differ modulo four. Now (6) determines \(t\). In particular two different tilted triples cannot share a missing point. This checks the six-point case.

### Mixed comparisons

For the private side, private diagonal and difference of endpoint sums use \(U=B-A',V=E-C,J'=C+E-A'-B\). The comparison requires \(|U|=|V|,\ U\cdot J'=0,\ J'\ne0,\ V\ne\pm U\). Both horizontal lengths are nonzero.

When \(p\mid U_x\), the norm equation gives \(p\mid V_x\). Each chord stays at one offset. For equal nonzero vertical magnitudes the separation properties give the same unordered height pair, hence \(J'_y=0\) and \(J'_x=0\). Two horizontal chords are parallel. For unequal vertical magnitudes put \(m=U_x/p,\ n=V_x/p\). Then \(0<|(m-n)(m+n)|\le N^2\), so \(0<|m|\le N^2<p\). Perpendicularity after division by \(p\) gives \(p\mid J'_x\), and both chords must be at the same offset. Compare the norms of \(U/p,V/p\) modulo \(K\). Condition 2 implies that both use repeated symbols or that the same unordered pair of different symbols occurs. Either way their vertical magnitudes agree, a contradiction.

Otherwise orient \(V\) so that \(U_x\equiv V_x\bmod p\). The norm equation gives \(p^2\mid U_x-V_x\), and perpendicularity gives \(p^2\mid J'_x\). The offsets of \(A',C\) agree, and \(B,E\) share another offset. If the vertical magnitudes differ then
\[
                  0<|(U_x-V_x)(U_x+V_x)|\le N^2p^2 .
\]
This gives \(|U_x-V_x|\ge p^2,\ |U_x+V_x|\le N^2\), hence \(|U_x|\gg p^2\). It follows that \(|J'_x|=O(N^2)\), so \(J'_x=0\) and \(U_y=0\), impossible for two different offsets. For equal vertical magnitudes we have \(U_x=V_x\) by orientation, and nonparallelism would give \(V_y=-U_y\). This would imply \(A'_y+C_y=B_y+E_y\), contradicting disjoint height intervals at the two offsets.

## Two projections at every row of every blocker

Let \(v=Tp\) be a blocker column within \(2h\) of \(I\). Take any row \(y\in[1,h]\). Choose the offset for
\[
       \tau=T\bmod K,\quad w=(y-1)/p-A\bmod K,\quad
       \rho=y\bmod4,\quad \nu=v\bmod4 ,
\]
where division by \(p\) is in \(\mathbb F_K\). Take positive sign for \(y\le h/2\) and negative otherwise. For each \(\sigma=0,1\) write \(a=a_\sigma\) and put
\[
               i=v+p\alpha_\sigma(y-Y_a),\qquad s=pr\alpha_\sigma .
                                                                    \tag{8}
\]
By (3) and (5),
\[
              i/p\equiv \tau+\lambda_a p(w-z_a)=x_a\bmod K .
\]
Also \(y-Y_a\) is odd, by the choice of \(g\). Therefore \(i/p\equiv T+2\sigma\equiv\nu+2\sigma\bmod4\), as required for the chosen type. Both restrictions on the time hold. In particular \(i\ne v\), since the source symbol and the blocker symbol have different residues modulo \(K\).

The two specified points are indeed at heights \(Y_a,Y_a+s\) and columns \(i,i+r\). They satisfy (1) by (8), since the shifts have the chosen sign and \(|s|\le4KR_*p<h/4\). Both lie in the block because \(|i-v|\le4Kph<h^2/4\), and \(r\le R_*\) is fixed. The two shifts are zero and two modulo four, giving opposite \(Q\)-colors at \(y+s\).

Every second point just used is unmarked. Indeed \(Q(Y_a)=0\) and \(Q(v+r)=0\), while each of \(Y_a+s,\ i+r\) differs from the corresponding one of \(Y_a,\ v+r\) by \(2\sigma\bmod4\). The first points have row color zero and time colors \(Q(v)+\sigma\bmod2\). For \(Q(y)=Q(v)\) the projection conflicting with the reference bit at \(v+r\) is the one with \(Q(v)+\sigma=1\bmod2\), so its first point is marked.

Finally \(r\le h^d\) eventually. Omitting rows within \(h^{2-d}/p\) of any of the 24 ordinary base heights costs \(O(h^{1-d})\) and gives the distance requirement in (2) for both projections at each remaining row. Thus for any assignment of bits at \(v\) and its partner columns, at most \(O(h^{1-d})<h^{1-b}\) rows survive at \(v\).

## Horizontal coverage and nonextension

Given \(x\in I\), choose the blocker symbol whose permitted time residues include \(x+2\bmod4\). For that symbol take the closest \(T\) in its class modulo \(K\) with \(T\equiv x+2\bmod4\). Since \(p\equiv1\bmod4\), the possible columns \(v=Tp\) have step \(4Kp\) and \(v\equiv x+2\bmod4\). Thus \(|v-x|\le2Kp<h\). Put \(j=|v-x|/2\). This is a positive odd integer. If \(Y\) is the height of this blocker, then \(Y-j,Y+j\) are in the strip and have opposite \(Q\)-colors since \(2j\equiv2\bmod4\). This still holds when \(p\mid j\), since the cut has no edits. Hence \(v\) is a [horizontal blocker](horizontal_retained.md) for this label.

The blocker belongs to \(D\) of the local test by the number of projections in (2), and so it enters the tested sites in both the [interval version](component_color_test.md#the-test) and [the version started from the blockers](component_marked_sources.md#localizing-the-changes-of-color). The conflicting partners are in the packet as soon as the preliminary site restrictions hold. This proves the proposition.

There is also an obstruction to filling the list. Use (8) at the actual blocker height \(y=Y\). Each projection is now an old tilted triple, and the two missing points (7) are different points in one blank column. The common column cannot be given a singleton of either color. For one of the two triples the proposed singleton has color opposite to the missing point, giving an axis rival by the remote owner test. This uses the complete owner graph and keeps the specified points fixed. The sparse list passed legality precisely because two missing points in the same **blank column** need not be the same point. Consequently this example cannot be used as evidence for a second leading component, or for failure of label insertion in a full singleton word.
