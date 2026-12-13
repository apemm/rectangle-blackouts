# Two-sided obstruction at every horizontal blocker

12 December 2026

This example concerns the [test for obstructed sites](component_obstructed_sites.md), including its requirement of fewer than \(h^{1-\sigma}\) surviving ordinary rows. It differs from the [fixed-fraction example](owner_sparse_example.md) in two ways. The test now uses sources on either side, and I give a full legal singleton word.

**Proposition.** There are arbitrarily large heights with a balanced cut differing from \(Q(y)=\binom y2\bmod2\) at \(O(1)\) rows and a legal bi-infinite singleton word having the following properties. There is a set of \(O(h)\) specified points per length-\(5L\) block and a label \(\{a,b\}\) such that every column \(x\) in the middle interval \(I\) has a retained horizontal blocker \(v\), and the column \(v\) itself is obstructed by (1) of the obstructed-site test using just the specified points. This works for any fixed \(0<\sigma<\gamma<1\) at sufficiently large heights in the sequence. There are \(\gg h\) such obstructed sites separated by more than \(h\). The word agrees with the quadratic time phase except at \(O(h)\) sites per block, including every use of an exceptional row in that count.

This proves that legality, few phase errors, and the numerical sparsity bounds on the supplied list cannot alone preclude simultaneous horizontal coverage and obstruction. I do not claim that the specified list arises from the stopping proof on a typical path, that this word lies in a leading component, or that a return for the label is impossible. Most letters here are extreme rows, so the construction is far from an entropy-typical sample.

## Construction

Take a large prime \(p\equiv1\bmod4\) and put
\[
                h=101p+1,\qquad a=50p+1,\qquad b=a+11p.
\]
Such primes are unbounded, for instance by considering odd prime factors of \(4(p_1\cdots p_k)^2+1\). Set \(\pi(a+pz)=z\bmod2\) throughout the strip, and start all other rows with their \(Q\)-colors. Change \(O(1)\) colors off this lattice within \([h/10,h/8]\) to make the cut balanced. This is possible since the lattice has only 102 rows, \(Q\) is balanced and the correction interval has arbitrarily many rows of either color. We have \(\pi(a)=0,\pi(b)=1\). The extreme rows 1 and \(h\) are ordinary of colors 0 and 1.

Use the following four index pairs
\[
                       (j,z)=(0,0),(2,2),(6,-6),(8,-4).
\]
For each integer \(t\) include the eight points
\[
            (tp+j,a+p z),\qquad (tp+20+j,b+p z).
\]
Call their columns specified. These points have eight different heights, each attached to its own residue modulo \(p\). At all other columns \(x\), use row one or row \(h\) according to the actual color \(Q(x)\). Thus the word has period \(4p\). All points have row congruent to one modulo \(p\). Each column residue modulo \(p\) either has one fixed interior row or uses only the two extreme rows.

The specified columns have count \(O(1+D/h)\) in any interval of length \(D\). They include every mismatch in either actual or reference color and every use of an exceptional row. In the test take the old list \(S\) to consist of the specified points in the enlarged block and take the retained set to include these points. Enlarging this set cannot remove the obstructions below.

## All singleton tests

**Tilted triples.** At a right angle the product of the horizontal changes is divisible by \(p^2\). Thus one other point shares its column residue modulo \(p\) with the turn. If this is a specified residue the vertical change is zero, impossible for a tilted leg. If it is a filler residue then these two corners are at opposite extremes. From the turn, the other nonhorizontal edge has its vertical change in the same direction, so the fourth corner is outside the strip. This excludes all tilted triples that could matter, including hidden rectangles and the two triples in a six-point comparison.

**Vertical rivals.** A nonvertical chord with an extreme endpoint cannot have a vertical alternative in the strip. For two different specified residues the horizontal gap \(d\) is not divisible by \(p\) and the nonzero vertical change is divisible by \(p\). If the chord had integral length \(D\le h-1\), then \((D-d)(D+d)\) would be divisible by \(p^2\), which must divide one of these positive factors since \(p\nmid 2d\). This is impossible as both are below \(2h<p^2\). For a chord in a single specified residue the height is constant. An integral vertical alternative requires even horizontal gap \(2kp\), and its endpoint lattice indices \(z_0-k,z_0+k\) have the same parity.

**Mixed comparison.** Write \(U=B-A,\ V=D-C,\ J=C+D-A-B\) for the private side, private diameter and difference of sums. The test requires
\[
             |U|=|V|,\qquad U\cdot J=0,\qquad J\ne0,\qquad V\ne\pm U .
\]
The components of \(J\) are even because the common side is obtained by translation by \(J/2\). In particular \(U_y,V_y\) have the same parity.

Modulo \(p\), \(U_x^2=V_x^2\). If both horizontal lengths vanish modulo \(p\), the two vertical changes belong to \(\{0,\pm(h-1)\}\). Since \(h-1\) is odd, either both are zero, giving parallel chords, or both chords have extreme endpoints and hence equal midpoint height. The latter gives \(J_y=0\), then \(J_x=0\) by \(U_x\ne0\).

Otherwise orient the chords so that \(U_x=V_x\ne0\bmod p\). Perpendicularity gives \(J_x=0\bmod p\). By matching sums and differences, \(A,C\) are in the same column residue and so are \(B,D\).

If \(U_y^2\ne V_y^2\), the nonzero integer
\[
                  (U_x-V_x)(U_x+V_x)=V_y^2-U_y^2
\]
is divisible by \(p^2\), and the second factor is prime to \(p\). Hence \(|U_x-V_x|\ge p^2\), and \(|U_x+V_x|\le (h-1)^2/p^2=101^2\). Thus \(|U_x|\gg p^2\), and perpendicularity gives \(|J_x|\le2h^2/|U_x|=O(1)\). Since \(p\mid J_x\), this forces \(J_x=0\), hence \(U_y=0\). Two distinct column residues with the same row must both be filler residues. So \(|V_y|=h-1\) would be odd, contrary to the required parity.

Finally, if \(U_y^2=V_y^2\), then \(V_x=U_x\) by the chosen orientation modulo \(p\). Nonparallelism requires \(V_y=-U_y\ne0\), so \(A_y+C_y=B_y+D_y\). Since the two residues are distinct and the vertical changes nonzero, the two pairs cannot both be constant in height. A nonconstant pair in one residue uses the two extremes, with odd sum \(h+1\). Therefore both pairs are nonconstant. The two chords now both have extreme endpoints, so \(J_y=0\) and \(J_x=0\), impossible. This finishes the mixed test.

## Full horizontal coverage

Given \(x\in I\), choose the residue of row \(a\) if \(x\not\equiv0\bmod p\), otherwise the residue of row \(b\). In either case \(x\) is outside the chosen residue. Take the closest occurrence \(v\) of that row satisfying \(v\equiv x+2\bmod4\). It is at distance at most \(2p\), since the congruences have step \(4p\). Write \(|x-v|=2j\). Then \(j\) is odd, and \(j<p\) since \(p\nmid x-v\). If the chosen row is \(Y\), both \(Y-j,Y+j\) are off the edited lattice and far from the correction interval. Their \(Q\)-colors differ because \(j\) is odd. This is a retained horizontal blocker of the proposed double at \(x\).

## The two-sided ban at that very column

Fix any occurrence \((v,Y)\) of row \(a\) or \(b\) within \(2p\) of \(I\). The two specified partners in the same group are
\[
                     (v+2,Y+2p),\qquad (v+6,Y-6p).
\]
They have the same actual color as \(Y\). For a proposed ordinary row \(y\) of that color, use the first partner if \(y\le h/2\) and the second otherwise. Write its displacement as \((r,\epsilon r p)\), with \((r,\epsilon)=(2,1)\) or \((6,-1)\). Then \(y'=y+\epsilon r p\) lies in the strip. Apart from \(O(1)\) choices of \(y\), this row is ordinary, and
\[
                  \pi(y')=1-\pi(y)
\]
because \(\epsilon r p\equiv2\bmod4\). Thus the missing row \(y'\) and the prescribed singleton at \(v+r\) have opposite colors.

Put \(k=\epsilon(Y-y)\). The translated copy of the pair with first point \((v-kp,Y)\) projects perpendicularly by \((kp,-\epsilon k)\) to the two rows \(y,y'\). It is a source of the precise form (1) of the obstructed-site test whenever \(|k|p\ge h^{2-\gamma}\). Both points belong to the old list because \(hp+6<L\) for large \(h\), and the block has its full margins. The few excluded values leave at most
\[
                 O(1+h^{2-\gamma}/p)=O(h^{1-\gamma})
\]
available rows. This is less than \(h^{1-\sigma}\). The sign of \(k\) is essential, permitting the source on either side. Taking every 102nd occurrence of row \(a\) in \(I\) alone gives \(\gg h\) obstructed columns separated by more than \(h\).

Thus an argument eliminating this obstruction in leading components needs information beyond general legality and the indicated local list bounds.
