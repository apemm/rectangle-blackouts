# A full singleton word failing the local color test

13 December 2026

We can realize the [two opposite demands at one row](owner_first_exact.md) in a legal word with one black point in every column. The word is periodic. Only \(O(h)\) columns in a block of length \(O(h^2)\) disagree with the proposed phase, even when we count all the fillers.

The difficulty in filling an empty column is that a tilted triple may already prescribe its color. We use seven heights at each of several column offsets. At a fixed offset the heights lie on a line after reduction modulo seven. This rules out triples contained in that offset. For a triple using two offsets, the forced color will be the one we have already assigned. We separate the height differences of the offsets so that a fourth point determines its triple.

## Statement

Let \(Q(n)=\binom n2\bmod 2\), let \(L=2(1+\lfloor(h-1)^2/4\rfloor)\), and fix \(0<b<d<.01\).

**Proposition.** For arbitrarily large heights \(h\) there are a balanced row cut \(\pi\) differing from \(Q\) on \(O(1)\) rows and a legal bi-infinite singleton word \((y_x)\) with the full graph of remote owners for \(\pi\). In every block of \(5L\) columns, writing \(I\) for the middle \(L\) columns, we have
\[
 \#\{x\text{ in the block}:Q(y_x)\ne Q(x)
                         \text{ or }\pi(y_x)\ne Q(x)\}=O(h).
\]
There is a list \(S\) of \(O(h)\) of the word's points in the block and a cross pair with the following properties.

* For each \(x\in I\) there is a horizontal blocker of this label in \(S\), at distance less than \(h\) from \(x\).
* At a column \(v\) within one step of that blocker, for all but \(O(h^{1-d})\) rows \(y\), there are two ordered pairs of points of \(S\), each of the form
  \[
         (i,Y),\qquad(i+r,Y+s),
  \]
  with the same \(r\), satisfying
  \[
      0<r\le h^d,\qquad |v-i|\ge h^{2-d},\qquad
      r(v-i)+s(y-Y)=0,\qquad 1\le y+s\le h.                    \tag{1}
  \]
  Both second points satisfy \(Q(Y+s)=Q(i+r)\), but the two rows \(y+s\) have opposite \(\pi\)-colors.
* For all but \(O(h)\) choices of \(x\), the blocker itself can be used as \(v\).

In particular, retaining the points of \(S\) gives a failure of the row requirement of the [local color test](component_color_test.md#the-test) wherever its preliminary restrictions hold. This holds even if we ignore every forced color coming from old triples. We do not show that the word belongs to a component of leading rate, that a given exposure procedure produces \(S\), or that a label has no return. In fact throughout most columns the word uses only the two extreme rows.

## The heights and offsets

We use the fixed integers
\[
 J=2\cdot4\cdot4\cdot7,\quad r_j=4j+1\ (1\le j\le J),\quad R=r_J,
 \qquad H_j=10^8\cdot100^j,\quad A=2800H_J,\quad N=4A+1 .
\]
Take a sufficiently large prime \(p\equiv1\bmod4\) with \(p>100N^2\), and put \(h=Np+1\). There are arbitrarily large such primes since any odd prime divisor of \(4(p_1\cdots p_k)^2+1\) is one modulo four and outside the given list. Write
\[
                       Y(n)=1+pn,\qquad 0\le n\le N .
\]
These are the lattice rows. Use \(\pi(Y(n))=n\bmod2\) and use \(Q\) elsewhere. Since \(N\equiv1\bmod4\), both colors occur equally often on the lattice for either rule. The cut is balanced since \(h\equiv2\bmod4\).

Write each column uniquely as \(tp+c\) with \(-p/2<c<p/2\), and let \(a\) be the representative of \(t\bmod7\) in \(\{0,\ldots,6\}\). The special offsets are \(0,1,r_1,\ldots,r_J\). We use height \(Y(n_c(a))\) there, starting with
\[
                n_0(a)=A+2a,\qquad n_1(a)=A+21.
\]
At offset \(r_j\) we will take seven **even** indices, with
\[
            |n_{r_j}(a)-A-\epsilon_j(a+1)H_j|\le H_j/100,       \tag{2}
\]
where \(\epsilon_j\) is a sign. For each special offset \(c\) we require
\[
                         n_c(a)\equiv u_c a+v_c\pmod7          \tag{3}
\]
for some residues \(u_c,v_c\).

At all remaining offsets use row one if \(|c|\le N^2+R\). Farther away, use row one when \(Q(tp+c)=0\), and row \(h\) otherwise. Both extreme rows have the prescribed reference and actual colors. Thus all discrepancies occur within a fixed number of offsets. A block of \(5L\) meets \(O(1+L/p)=O(h)\) groups, so the disagreement bound follows. The word has period \(28p\). Use the points at the special offsets in the block for \(S\).

### Choosing the seven indices in (2)

Assign one offset \(r=r_j\) to each tuple
\[
              (w,\rho,\nu,\epsilon)
    \in\mathbb F_7\times(\mathbb Z/4\mathbb Z)^2\times\{1,-1\},
\]
and take \(\epsilon_j=\epsilon\). Write \(Y_a=Y(n_0(a))\). For \(\sigma=0,1\) choose distinct indices \(a_\sigma\) satisfying
\[
             2a_\sigma\ne w\pmod7,\qquad
             Q(Y_{a_\sigma})=Q(\nu+r)+\sigma\rho\pmod2.
\]
Indeed \(Q(Y_a)=a\bmod2\), leaving at least two indices of each color after excluding the one forbidden residue.

For \(a=a_\sigma\) choose an integer \(\alpha_\sigma\) satisfying
\[
 \alpha_\sigma\equiv 2\sigma\pmod4,\qquad
 \alpha_\sigma\equiv\frac{a}{p(w-2a)}\pmod7,\qquad
                n_r(a)=n_0(a)+r\alpha_\sigma.                 \tag{4}
\]
Here the last equality defines the index, which must lie in (2). The first two congruences give one progression of step 28, and the interval for the index has length \(H_j/50>28r\). Thus we can do this, and \(\alpha_\sigma\) has the prescribed sign. Interpolate the affine function in (3) through the two chosen residues. For the other five indices, evenness and (3) give progressions of step 14, so (2) can again be met. This argument also works if \(7\mid r\).

Every special offset has its own disjoint interval of indices inside \((0,N/2)\). At any one special offset the parity of the indices is fixed. At each varying offset the seven indices are distinct. At offset zero the nonzero absolute differences are between two and 12. At \(r_j\) they lie in \([.98H_j,6.02H_j]\). In particular, in any sum of two or three nonzero differences taken at distinct varying offsets, the largest magnitude exceeds the sum of the others.

## Legality of the entire word

With one point in each column, we check the [relative obstructions](segment_width.md#relative-obstructions) for singletons with the full remote owner graph.

### Vertical alternatives

A nonvertical chord with an endpoint in an extreme row has no vertical alternative in the strip. Its length is strictly larger than its vertical change, so one of the proposed vertical endpoints falls outside.

For two different special offsets, the horizontal length \(d_x\) is prime to \(p\) and the vertical change is a nonzero multiple of \(p\). An integral length \(\ell\le Np\) would require \(p^2\) to divide one of the two positive factors \(\ell-d_x,\ell+d_x\), since \(p\nmid 2d_x\). Both are too small.

At one special offset, write the chord vector as \(p(k,n'-n)\). A vertical alternative needs \(k\) even by the midpoint condition, and \(n'-n\) is even. An integral length is \(pD\) for an even integer \(D\). The proposed vertical endpoints are lattice rows of indices \((n+n'\pm D)/2\), which have the same actual color whenever they are in the strip.

### Tilted triples and uniqueness of the fourth point

Consider a tilted triple with its fourth point in the strip. Both legs have nonzero vertical changes. A leg between the two extremes is impossible since the other leg would send an endpoint outside the strip. At a turn the product of the horizontal changes is divisible by \(p^2\).

If both changes are divisible by \(p\), all three points have the same offset. This must be a varying special offset \(c\), since any nonzero change at a background offset would traverse the whole height. Divide the legs by \(p\). Modulo seven each is then a nonzero multiple of \((1,u_c)\), by (3) and the fact that the turn's class differs from each neighboring class. They cannot be perpendicular since \(-1\) is not a square modulo seven.

Otherwise one leg has horizontal change divisible by \(p^2\). Its offset \(c\) is again a varying special offset. The other leg has horizontal change of magnitude at most \(N^2\) by perpendicularity. Write the turn, the long neighbor and the short neighbor in columns
\[
                     tp+c,\qquad t'p+c,\qquad tp+f .
\]
Here \(f\ne c\), \(|f|\le N^2+R<p/2\). At this distance the height index \(n_f(a)\) is defined for every class, using the constant zero for a background offset. Write \(a'=t'\bmod7\). Since the long vertical change is nonzero, \(a'\ne a\).

The fourth point has column \(t'p+f\) and height index
\[
                    n_f(a)+n_c(a')-n_c(a).                      \tag{5}
\]
Its actual color equals that of the singleton at its column since the index in (5) has the parity of \(n_f(a')\). Thus the remote owner test passes. The fourth point is white, since equality of (5) with \(n_f(a')\) would equate a nonzero difference at \(c\) with one at \(f\).

Moreover, the fourth point determines \(t',f\), and hence \(a'\). If two triples with this point used different long offsets \(c,c'\), their two nonzero differences at \(c,c'\) would cancel each other and possibly one difference at \(f\). All these offsets are distinct, contradicting the separation of differences. If the long offset is the same and the turn classes are different, equality of (5) would equate a nonzero difference at \(c\) with one at \(f\), again impossible. Finally, with \(c,a\) known,
\[
             (f-c)(t'-t)+p(n_f(a)-n_c(a))(n_c(a')-n_c(a))=0
\]
determines \(t\). This rules out two different triples at one fourth point, and the whiteness already rules out hidden rectangles.

### Mixed comparisons

For private chords \(U=B'-A'\), \(V=D'-C'\), let \(J'=C'+D'-A'-B'\). We need
\[
   |U|=|V|,\qquad U\cdot J'=0,\qquad
   J'\in(2\mathbb Z)^2\setminus\{0\},\qquad V\ne\pm U.            \tag{6}
\]
Here \(U_x,V_x\) are nonzero. The vertical changes have the same parity by (6).

First suppose \(p\mid U_x\). Then \(p\mid V_x\) and each chord stays at one offset. For unequal vertical magnitudes, writing \(m=U_x/p,\ n=V_x/p\), we have
\[
                  0<|(m-n)(m+n)|\le N^2.
\]
Thus \(0<|m|\le N^2<p\). Perpendicularity gives \(p\mid J'_x\) since \(p\mid J'_y\), so the two offsets agree. For equal nonzero vertical magnitudes, differences on different varying offsets are disjoint, while a nonzero difference at a background offset has magnitude \(Np\) in the original coordinates. If both chords traverse the whole height then \(J'_y=0\) and hence \(J'_x=0\). Two horizontal chords are parallel. We are therefore reduced to one common offset. A background offset allows only magnitudes \(0,Np\), which cannot be unequal by parity. A constant special offset gives only horizontal chords.

At a varying special offset \(c\), divide \(U,V,J'\) by \(p\). Modulo seven these three vectors are multiples of \((1,u_c)\) by (3), including the difference of sums since its constant terms cancel. The squared norm \(1+u_c^2\) is nonzero. Equal norms give \(m\equiv\pm n\bmod7\). At least one chord is nonhorizontal, so both \(m,n\) are nonzero modulo seven. Orient \(V\) to give \(m\equiv n\). Perpendicularity forces \(J'/p\equiv0\bmod7\). The sums and differences of the group indices of the two chords thus agree modulo seven. Their corresponding endpoints have the same classes and the same heights. Then \(J'_y=0\), which contradicts (6).

Now suppose \(p\nmid U_x\). Norm equality gives \(U_x^2\equiv V_x^2\bmod p^2\). Orient \(V\) so \(p^2\mid U_x-V_x\). Also \(p^2\mid J'_x\) by perpendicularity. It follows that \(A',C'\) share an offset and \(B',D'\) share a different offset.

For unequal vertical magnitudes we have
\[
            0<|(U_x-V_x)(U_x+V_x)|\le N^2p^2 .
\]
The first factor has magnitude at least \(p^2\), so \(|U_x+V_x|\le N^2\) and \(|U_x|\ge(p^2-N^2)/2\). Thus \(|J'_x|=O(N^2)\) by perpendicularity, implying \(J'_x=0\). Now \(U_y=0\) by (6). The only different offsets with a common height are two background offsets. This forces \(V_y=\pm Np\), impossible by parity.

For equal vertical magnitudes we have \(U_x=V_x\) by orientation and \(V_y=-U_y\ne0\) by nonparallelism. Thus
\[
                         A'_y+C'_y=B'_y+D'_y .
\]
Two different special offsets have disjoint height intervals, ruling out this equality. For a special offset and a background offset, the two indices at the special offset have sum strictly between zero and \(N\), while the background sum belongs to \(\{0,N,2N\}\). With two background offsets the nonhorizontal chords both traverse the whole height, already excluded. This proves legality.

## The contradictory projections

Fix \(v=Tp\) with \(7\mid T\) and at distance at most \(2h\) from \(I\). For each row \(y\), take the tuple
\[
              w=(y-1)/p\pmod7,\qquad \rho=y\bmod4,\qquad
              \nu=v\bmod4,\qquad
              \epsilon=\begin{cases}
                       1& y\le h/2,\\
                      -1& y>h/2.
                    \end{cases}
\]
Division in \(w\) is in \(\mathbb F_7\). With the corresponding \(r\) and the two choices in (4), set
\[
            a=a_\sigma,\qquad i=v+p\alpha_\sigma(y-Y_a),
                          \qquad s=pr\alpha_\sigma .
\]
Since \(7\mid A\), the group index for \(i\) satisfies
\[
           i/p\equiv \alpha_\sigma p(w-2a)\equiv a\pmod7.
\]
Consequently \((i,Y_a),(i+r,Y_a+s)\) occur in the word. They lie inside the block because \(|\alpha_\sigma|\le8H_J\) and \(|i-v|\le8pH_Jh<h^2/4\) for large \(p\). These points belong to \(S\). Equation (1) holds apart from the distance restriction, since \(r\le R\le h^d\) eventually and \(s\) has the required sign with \(|s|\le8pH_J<h/4\).

Omit the \(N+1\) lattice rows and all rows within \(h^{2-d}/p\) of one of the seven \(Y_a\). This costs \(O(h^{1-d})\) rows. The remaining projections have the distance required in (1). Both shifted rows are off the lattice and their shifts differ by two modulo four. Thus they have opposite actual colors.

For the second points use \(Q(z+2k)=Q(z)+k\bmod2\), the oddness of \(Y_a\) and (4). We get
\[
    Q(Y_a+s)=Q(\nu+r)+\sigma(\rho+1)
             =Q(v+r)+\sigma(y-Y_a)=Q(i+r).
\]
This proves the reference agreement for each second point.

## The blocker and the test

Take the label consisting of \(Y(A)\) and \(Y(A+21)\), of opposite actual colors. For \(x\in I\) take \(c=0\) if \(p\nmid x\), and \(c=1\) otherwise. Choose the nearest \(v+c\equiv x+2\bmod4\) with \(v=Tp,\ 7\mid T\). Such columns form a progression of step \(28p\), giving \(|v+c-x|\le14p<h\). If \(Y\) is the label height there, then \(j=|v+c-x|/2\) is odd and prime to \(p\). Both rows \(Y-j,Y+j\) lie in the strip and off the lattice. Their colors differ since they are two apart modulo four. Hence \(v+c\) is a [horizontal blocker](horizontal_retained.md). The number of \(x\in I\) divisible by \(p\) is \(O(1+L/p)=O(h)\).

Finally, \(v\) lies within \(2h\) of \(x\) and receives more than \(h^{1-d}\) projections before colors are tested. Thus it enters \(C_x\) in the local test, and the partner columns enter \(T_x\), whenever the preliminary candidate restrictions hold. Every choice of the partner color rules out at least one of the two demands at each row considered above. At most \(O(h^{1-d})<h^{1-b}\) rows survive, even counting both colors together. This proves the proposition.
