# Exact failure of the local color test on a sparse legal list

13 December 2026

The [local color test](component_color_test.md#the-test) can fail at a horizontal blocker even with only \(O(h)\) specified points and \(O(1)\) exceptional rows. For almost every proposed row there are two opposite demands **at that very row**, with the same partner column. This improves the list and exception counts of [the example with a varying number of partners](owner_color_example.md) at the expense of allowing blank columns. In contrast with [the density construction](owner_marked_first_density.md), no iteration of a neighborhood rule is needed here.

## Statement and limits

Write \(Q(n)=\binom n2\bmod2\). Use \(Q\) as reference row coloring and as reference time phase. The balanced cut \(\pi\) will differ from \(Q\) on a bounded set of rows. Use the full graph of all cross pairs of the cut for the remote owner tests. Fix \(0<b<d<.01\) and \(L=2(1+\lfloor(h-1)^2/4\rfloor)\).

**Proposition.** For arbitrarily large heights there is a legal sparse list on the infinite strip, with \(O(h)\) points in every interval of \(5L\) columns. In such a block let \(I\) be its middle interval of length \(L\), take the listed points of the block for \(S\), and retain them. There is a cross pair with a retained horizontal blocker for every position \(x\in I\). Within one column of this blocker there is a site \(v\) with the following property. For all but \(O(h^{1-d})\) rows \(y\) there are two ordered pairs of the old list, each written
\[
                    (i,Y),\qquad(i+r,Y+s),
\]
with the **same** \(r\), for which
\[
 \begin{gathered}
       0<r\le h^d,\qquad |v-i|\ge h^{2-d},\\
       r(v-i)+s(y-Y)=0,\qquad 1\le y+s\le h ,
 \end{gathered}                                                   \tag{1}
\]
and the two rows \(y+s\) have opposite actual colors. Both second points agree with the reference phase, meaning \(Q(Y+s)=Q(i+r)\). For all but \(O(h)\) positions \(x\), we can take \(v\) to be the blocker itself.

Thus the local test fails for every assignment of the colors in its packet whenever the candidate satisfies the test's preliminary restrictions. In particular it fails if we ignore the constraints from old triples. The sparse list satisfies the [relative obstructions for singletons and empty columns](segment_width.md#relative-obstructions), including the remote owner tests. The number of marks of either kind, reference or actual, among the specified points is at most \(O(h)\) in the block.

This does not exhibit a label with no return in a leading component. We use empty columns. No claim is made that the list extends to a legal word with no blanks, or that the stopping argument can produce this particular list. Its purpose is to rule out deductions of solvability from legality on the specified points, the numerical sparsity bounds, and freedom in the proposed colors alone. The constants in the construction are absolute but very large.

## Seven points modulo 101

Let \(K=101\). The index \(a\) in the following table is a residue of a horizontal parameter. Its associated integer \(z_a\) is a height index.
\[
 \begin{array}{c|rrrrrrr}
         a & 0&1&2&3&4&5&6\\ \hline
         z_a&406&110&78&56&64&180&114
 \end{array}
\]
Put \(P_a=(a,z_a)\) over \(\mathbb F_K\). We need three properties.

1. The 21 squared distances between different points are nonzero and distinct.
2. No three different points make a right angle.
3. Restrict to \(a=1,\ldots,6\). The 15 intercepts on the vertical axis of the lines through pairs of these six points are distinct and disjoint from the six \(z_a\bmod K\).

Here are finite checks. In order of increasing larger index and then increasing smaller index, the distances squared and the intercepts respectively are
\[
\begin{aligned}
 &(50,23,15,97,92,81,22,4,99,65,96,68,10,28,24,56,41,100,40,80,14),\\
 &(41,36,21,58,92,32,42,10,72,4,89,60,99,65,5).
\end{aligned}
\]
The six reduced heights are \(9,78,56,64,79,13\). The following loops check all three properties, with the right-angle test using the squared distances.

~~~python
K = 101
z = [406, 110, 78, 56, 64, 180, 114]
def sq(i, j):
    return ((i-j)**2 + (z[i]-z[j])**2) % K

distances = [sq(i, j) for i in range(7) for j in range(i)]
assert len(set(distances)) == 21 and 0 not in distances
for a in range(7):
    for i in range(7):
        for j in range(i):
            if a != i and a != j:
                assert (sq(a, i) + sq(a, j) - sq(i, j)) % K != 0
intercepts = [(i*z[j] - j*z[i]) * pow(i-j, -1, K) % K
              for i in range(1, 7) for j in range(1, i)]
assert len(set(intercepts)) == 15
assert set(intercepts).isdisjoint(x % K for x in z[1:])
~~~

Fix any prime \(p>K\). For \(w\in\mathbb F_K\) consider the six ratios
\[
                       \lambda_a=\frac{a}{p(w-z_a)}
                              \qquad(1\le a\le6).               \tag{2}
\]
Call \(a\) usable if the denominator is nonzero and its ratio differs from every other defined ratio in this list. Any collision determines \(w\) as one of the intercepts. By property 3, either there is a zero denominator, or a single colliding pair, or neither. Thus at least four indices are usable. Every usable ratio is nonzero. One useful form of the uniqueness is
\[
 a'+p\lambda_a z_{a'}=a+p\lambda_a z_a,\qquad 1\le a'\le6
                           \quad\Longrightarrow\quad a'=a       \tag{3}
\]
in \(\mathbb F_K\). Indeed the right side equals \(p\lambda_a w\). Index zero is deliberately omitted in (2) and (3). It will support the horizontal blockers.

## Fixed parameters and the cut

There will be \(J=2\cdot4\cdot4\cdot K\) further column offsets. Set
\[
    R_*=3K^{3J},\qquad A=10^5 K^3 R_*,\qquad N=2A+1 .
\]
Take arbitrarily large primes \(p\equiv1\bmod4\) and put \(h=Np+1\). All inequalities below requiring \(p\) large compared to fixed powers of \(N\) hold eventually. The primes are unbounded, for example by taking odd prime divisors of \(4(p_1\cdots p_k)^2+1\) for a finite list of odd primes. Use the notation
\[
             Y(z)=1+p(A+z),\qquad Y_a=Y(z_a).
\]
The \(Y_a\)'s for \(1\le a\le6\) are odd, and exactly three have each value of \(Q\), since \(4\mid A\).

On the lattice \(1+pn\), \(0\le n\le N\), put \(\pi(1+pn)=n\bmod2\). Off the lattice put \(\pi=Q\). This is balanced. Indeed \(N\equiv1\bmod4\), \(h\equiv2\bmod4\), and both the original and new colors are balanced on the lattice itself. The number of exceptions is at most \(N+1\), independent of \(p\).

## The list and the choice of slopes

Columns occur in groups \(tp+c\), \(t\in\mathbb Z\), \(0\le c\le R_*<p\). Use the following points, leaving all other columns empty.

* For \(t\equiv0\bmod K\), put \(Y_0\) at offset 0 and \(Y(709)\) at offset 1. These are the two proposed label rows, of actual colors zero and one.
* For \(t\equiv a\bmod K\), \(1\le a\le6\), put \(Y_a\) at offset 0. The other points in these groups will be defined in pairs of classes, one offset at a time.

Enumerate, in any order \(j=1,\ldots,J\), all choices of
\[
  w\in\mathbb F_K,\qquad \rho,\nu\in\mathbb Z/4\mathbb Z,\qquad
                     \text{one of the signs }+,- .
\]
Think of \(\rho\) as the target row modulo four and \(\nu\) as the target column modulo four. Use a new offset
\[
                             r=eK^{3j},\qquad e\in\{1,3\}.
\]
Make two choices of distinct usable indices, one for each \(\sigma\in\{0,1\}\), obeying
\[
                   Q(Y_{a_\sigma})=Q(\nu+r)+\sigma\rho
                                                 \pmod2.        \tag{4}
\]
This is possible. If \(\rho\) is odd we need one of each color, and at least one of each survived the deletion of at most two indices. Otherwise we need two of the same color. Changing \(e\) interchanges the two possible right sides because \(K\equiv1\bmod4\), so choose a color with at least two usable indices.

For each of these two indices take an integer \(\alpha_\sigma\) of the chosen sign satisfying
\[
       \alpha_\sigma\equiv\lambda_{a_\sigma}\pmod K,\qquad
       \alpha_\sigma\equiv2\sigma\pmod4,\qquad
                         1\le|\alpha_\sigma|\le4K .             \tag{5}
\]
This follows from the Chinese remainder theorem. At offset \(r\) in every group with \(t\equiv a_\sigma\bmod K\), use the point at height
\[
                       Y(z_{a_\sigma}+r\alpha_\sigma).
\]
The slopes in (5) depend on \(j\). These two residue classes are the only ones using \(r\).

There is at most one point per column. All heights lie strictly inside the strip since \(4KR_*+709\ll A\), in fact within \(h/10\) of the center. The infinite list has boundedly many points per group \(t\), and \(O(1+D'/h)\) points in any interval of length \(D'\), with an absolute constant since \(N\) is fixed. In particular it has \(O(h)\) points in a block of length \(5L\).

Here are three features used below. The height indices \(z\) at different offsets lie in disjoint intervals. The intervals at 0 and 1 are contained in \([56,406]\) and \(\{709\}\) respectively. At each further offset \(r\) the two heights have indices of the chosen sign, with absolute values in \([r-180,4Kr+180]\). Consecutive such offsets grow by a factor at least \(K^3/3\). Also, the nonzero absolute differences of height indices within a single offset specify that offset and an unordered pair of classes uniquely. At offset zero the absolute integer differences in the same order as above are
\[
         296,328,32,350,54,22,342,46,14,8,226,70,102,
                    124,116,292,4,36,58,50,66 .
\]
Each further offset \(r\) has one nonzero absolute difference, between \(2r-180\) and \(8Kr+180\) since its two slopes differ modulo four. These intervals too are disjoint. Finally the height indices in any one offset have a common parity. For the offsets \(r\) this uses (5).

## Legality of the sparse list

We check the singleton cases of [the relative obstruction test](segment_width.md#relative-obstructions). With at most one point per column, the local axis tests needing a vertical pair are absent. The remote axis tests are vertical alternatives to a chord and an axis rival to a tilted triangle at its fourth point. The other tests concern hidden tilted rectangles, two tilted triples with the same fourth point, and the mixed comparison of two chords. The empty columns will be important.

### Vertical alternatives

Write \(d_x>0\) for a chord's horizontal length. For different offsets, \(p\nmid d_x\), and the vertical change is a nonzero multiple of \(p\). If the chord had integral length \(l\le Np\), one positive factor in
\[
                    (l-d_x)(l+d_x)
\]
would be divisible by \(p^2\), since \(p\nmid 2d_x\). Both are less than \(p^2\) for large \(p\).

At a single offset the chord has changes \(p(k,z'-z)\). An integral vertical alternative requires \(k\) even by the horizontal midpoint, and the length must be \(pD\) with \(D\) an integer. Since \(z'-z\) is even, \(D\) is even. The vertical endpoints, if in the strip, are
\[
                     Y\big((z+z'\pm D)/2\big).
\]
Their lattice indices differ by \(D\), so have the same actual color.

### Tilted triples and their fourth points

In a fixed offset \(c\), the height index at a time \(t\equiv a\bmod K\) is congruent to \(z_a\bmod K\). For offset 1 this uses \(709-406=3K\). For the other nonzero offsets it uses \(K\mid r\). A fixed offset and index class specify a unique height.

At a tilted turn the product of the horizontal changes is divisible by \(p^2\). If both changes are divisible by \(p\), all three points are in one offset. After scaling differences by \(p\) and reducing modulo \(K\), we get two perpendicular legs between the \(P_a\)'s in the table. The other two classes differ from the class of the turn, as both vertical changes are nonzero. If they coincide with each other, the squared norm of a nonzero difference vanishes, contrary to property 1. Otherwise property 2 gives a contradiction.

In the remaining case one leg has horizontal change divisible by \(p^2\). The other has absolute horizontal change at most \(N^2\), since the product is at most \(N^2p^2\). Thus the latter leg lies within one group \(t\), because \(p-R_*>N^2\). Let the turn be at offset \(c\) in group \(t\), the short neighbor at offset \(f\ne c\) in this group, and the long neighbor at offset \(c\) in group \(t'\). Write \(a,a'\) for the classes of \(t,t'\). Their heights at \(c\) differ, so \(a\ne a'\).

For \(a=0\), the short leg uses offsets 0 and 1. The only possible turn with nonzero long vertical change is at 0. Its short change in height index is \(3K\). Orthogonality after division by \(p\) gives \(t'-t\equiv0\bmod K\), impossible.

For \(1\le a\le6\), write the height index at offset \(c\) as \(z_a+w_c\), with \(w_0=0\) and \(w_c=c\alpha_c\) at a nonzero offset, using its assigned slope for this class. Use the analogous notation \(w_f\), and denote the long neighbor's height index by \(z'\). Then
\[
             (f-c)(t'-t)+p(w_f-w_c)(z'-z_a-w_c)=0.              \tag{6}
\]
Take the nonzero offset of smaller \(K\)-adic valuation among \(c,f\), treating zero as having infinite valuation. The two nonzero valuations, if both are present, are distinct by construction. If the smaller valuation is \(e_*\), division by \(K^{e_*}\) and reduction modulo \(K\) give
\[
                       a'-a+p\lambda_a(z_{a'}-z_a)=0
\]
with \(\lambda_a\) for the selected offset. Indeed the other offset disappears, and the remaining coefficient of \(t'-t\) is a unit. By (3), \(a'\) cannot belong to \(1,\ldots,6\). Thus \(a'=0\), which forces \(c=0\). The long neighbor is precisely the first blocker in group \(t'\).

All remaining tilted triples therefore have a fourth point
\[
                   (t'p+r,\ Y_0+pr\alpha_\sigma),\qquad
                   t'\equiv0\bmod K.                            \tag{7}
\]
Its column is empty, since only offsets 0 and 1 occur in class zero. Hence it does not hide a rectangle or give an axis rival at this point. Also (7) determines the triple uniquely. The column determines \(r,t'\), the height determines which of the two slopes is used, and that slope determines the class \(a=a_\sigma\). Now (6) with \(c=0\) determines \(t\) uniquely. Thus two different tilted triples cannot have a common fourth point. This checks the six-point case.

### Mixed comparisons

Write \(U=B-A',V=D-C,J'=C+D-A'-B\) for the private side, private diagonal and difference of sums of the four points. The necessary conditions include \(|U|=|V|,\ U\cdot J'=0,\ J'\ne0,\ V\ne\pm U\). Both horizontal lengths are nonzero.

If \(p\mid U_x\), then \(p\mid V_x\) by equality of norms. Each chord stays at one offset. For equal nonzero vertical magnitudes the unordered height pair is determined by the magnitude, as checked above. Thus \(J'_y=0\) and then \(J'_x=0\). If both chords are horizontal they are parallel.

For unequal vertical magnitudes put \(m=U_x/p,\ n=V_x/p\). We have \(0<|(m-n)(m+n)|\le N^2\), hence \(0<|m|\le N^2<p\). Perpendicularity after division by \(p\) gives \(p\mid J'_x\), since \(p\mid J'_y\). As \(p\) is odd, the chord offsets are therefore the same. Divide the vectors by \(p\) and compare norms modulo \(K\). At this one offset, equality of the squared norms means either both chords use a repeated class, or both join the same unordered pair of different classes, by property 1. Either case contradicts unequal vertical magnitudes.

If \(p\nmid U_x\), choose the orientation with \(U_x\equiv V_x\bmod p\). Equality of norms gives \(p^2\mid U_x-V_x\), and perpendicularity gives \(p^2\mid J'_x\). In particular \(A',C\) have the same offset and \(B,D\) have another common offset. If the vertical magnitudes differ, then
\[
           0<|(U_x-V_x)(U_x+V_x)|\le N^2p^2 .
\]
Hence \(|U_x-V_x|\ge p^2,\ |U_x+V_x|\le N^2\), so \(|U_x|\gg p^2\). Perpendicularity gives \(|J'_x|=O(N^2)\), forcing \(J'_x=0\) and then \(U_y=0\), impossible for two different offsets. In the equal-magnitude case \(V_x=U_x\) by orientation. Nonparallelism gives \(V_y=-U_y\), implying \(A'_y+C_y=B_y+D_y\). This contradicts the disjoint height intervals of the two offsets.

This completes the legality proof.

## The two projections onto one row

Take any \(v=Tp\), \(T\equiv0\bmod K\), within \(2h\) of \(I\). For a row \(y\), choose the offset indexed by
\[
       w=(y-1)/p-A\pmod K,\qquad
       \rho=y\bmod4,\qquad \nu=v\bmod4,
\]
with positive sign for \(y\le h/2\), negative otherwise. Division by \(p\) here is in \(\mathbb F_K\). For \(\sigma=0,1\) take \(a=a_\sigma\) and set
\[
                    i=v+p\alpha_\sigma(y-Y_a),\qquad
                    s=pr\alpha_\sigma .                         \tag{8}
\]
The column \(i\) has offset zero and its group index reduces modulo \(K\) to
\[
        T+\alpha_\sigma(y-Y_a)
           \equiv\lambda_a p(w-z_a)=a .
\]
Thus the points at \(i,i+r\) really are \(Y_a,Y_a+s\) in height. Formula (8) gives the perpendicularity equation of (1). The chosen sign and \(|s|\le4KR_*p<h/4\) keep \(y+s\) in the strip. We have \(|i-v|\le4Kph<h^2/4\), so both points lie in the \(5L\) block. The fixed offsets satisfy \(r\le h^d\) for large \(p\).

Omit all \(y\) within \(h^{2-d}/p\) of any \(Y_a\) with \(1\le a\le6\). This costs \(O(h^{1-d})\) rows and enforces the cutoff of (1) in both projections. Also omit the \(N+1\) lattice rows. Then \(y\) and both shifted rows are ordinary since each \(s\) is a multiple of \(p\). The two shifts differ by two modulo four by (5), so
\[
                       \pi(y+s_0)\ne\pi(y+s_1).
\]
They require opposite colors at the same column \(v+r\). The number of possible survivors of both colors combined is \(O(h^{1-d})<h^{1-b}\) for large \(h\).

To see the mark assertion, use that adding an even integer \(2m\) changes \(Q\) by \(m\bmod2\). From (4), (5), (8) and the oddness of \(Y_a\),
\[
 \begin{aligned}
 Q(Y_a+s)&=Q(Y_a)+\sigma=Q(v+r)+\sigma(y+1),\\
 Q(i+r)&=Q(v+r)+\sigma(y-Y_a)=Q(v+r)+\sigma(y+1).
 \end{aligned}
\]
Thus both second points are unmarked in the **reference** sense of [the marked-source theorem](component_marked_sources.md). They can be exceptional rows of the actual cut. When \(Q(y)=Q(v)\), the projection conflicting with \(Q(v+r)\) starts at a marked first point by the [quadratic identity](component_signed_graph.md#an-edge-for-every-projected-pair). Indeed the sum of the two source discrepancies equals the sum of the two target discrepancies. This need not hold with the reference colors of source heights replaced by their actual colors.

## Horizontal coverage and the packet

Fix any \(x\in I\). Use \(c=0\) if \(p\nmid x\), and \(c=1\) otherwise. Take the closest column of the form \(v+c\), \(v=Tp,\ K\mid T\), with \(v+c\equiv x+2\bmod4\). The progression has step \(4Kp\), so \(|x-v-c|\le2Kp<h\). Let \(Y\) be the label height at this blocker and put \(j=|x-v-c|/2\). Then \(j\) is odd and prime to \(p\). Both \(Y-j,Y+j\) are in the strip, off the lattice, and their \(Q\)-colors differ. This is precisely the [horizontal blocker](horizontal_retained.md) of the proposed label.

The column \(v\) is in \(D\) of the local color test since it receives more than \(h^{1-d}\) projections before colors are imposed. It is within one step of the blocker and within \(2h\) of \(x\), so it enters \(C_x\) and all required partners enter \(T_x\). The same holds for the version grown from the blockers in [the marked-source argument](component_marked_sources.md#localizing-the-changes-of-color). Where the preliminary candidate restrictions hold, the new double is outside the packet. Even the row condition at this one \(v\) cannot be met. Finally \(p\mid x\) occurs only \(O(h^2/p)=O(h)\) times in \(I\), giving the assertion about the blocker itself.

The example uses no estimate about how a likely word behaves at unspecified columns. In particular, a typical full word could impose additional restrictions on these sparse configurations that are absent from the relative test on the list itself.
