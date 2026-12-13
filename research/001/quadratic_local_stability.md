# Local stability for cuts close to quadratic

12 December 2026

Put \(Q(y)=y(y-1)/2\) and \(c(y)=Q(y)+wy+z\bmod2\), with \(w,z\in\{0,1\}\). Let \(c_h\) agree with \(c\) off an exceptional set \(E_h\) of \(o(h)\) rows. We consider singleton words with every pair of differently colored rows under \(c_h\) available as remote owners, as in [local stability for parity](parity_local_stability.md). The four time phases are \(t(x)=Q(x)+ux+v\bmod2\). Equivalently, they are the four binary words of period four with \(t(x+2)=1-t(x)\).

**Theorem.** For every fixed \(\delta>0\), there is \(b_\delta>0\) such that, for all sufficiently large \(h\), all but at most
\[
                             (h/2)^h e^{-b_\delta h}
\]
legal words on \(h\) columns have a phase \(t\) and a set of at most \(\delta h\) columns outside of which \(y_x\notin E_h\) and \(c_h(y_x)=c(y_x)=t(x)\). The total number of legal words on \(\ell\) columns has logarithm at most \(\ell\log(h/2)+o(h)\), uniformly for \(0\le\ell\le Kh\) for every fixed \(K\).

Vertical rivals suffice for this result. We keep the deletion algorithm, coprime directions and small parameters of the parity proof, with a new argument for the residue classes. In particular the result allows cuts agreeing with any of the four quadratic row colorings. The choices can vary with the height.

## Three lists of vertical rivals

Write \(N=h^2\) and \(x=4X+r\), \(0\le r<4\). For a small fixed \(\epsilon>0\) use dyadic \(h^{1/20}\le R\le h^{1/10}\), integers \(3R\le i<4R\), \(R\le j<2R\) with \(i\) odd, \(j\) even, \((i,j)=1\), and put \(A=ij/2\), \(B=i^2-j^2\). Use positive \(m\le\epsilon h/R^2\). Our three lists of shifts are in physical coordinates \((x,y)\).
\[
\begin{array}{c|cc|l}
 &\Delta x&\Delta y&\text{condition}\\ \hline
 E&\pm2ijm&Bm&m\equiv2\pmod4\\
 O&\pm2ijm&Bm&m\equiv1\pmod4,\quad c(y)\ne c(y+1)\\
 H&2Bm&4ijm&m\equiv1\pmod4
\end{array}                                                       \tag{1}
\]
The starting point is \((x,y)\). Join two points by an edge if they have a displacement in (1) with the indicated condition, and both endpoints of their vertical alternative diameter are in the strip off the exceptional rows. In all cases \(\Delta x\) is even and the middle column is between the two points.

For \(E,O\) the vertical endpoints have heights \(y-j^2m,y+i^2m\), since the length is \((i^2+j^2)m\). Modulo four these are \(y,y+m\). The condition in each list makes their colors different, using \(c(y+2)=1-c(y)\). The vertical endpoint colors in the third list are different too. Indeed the length for \(H\) is \(2(i^2+j^2)m\), yielding heights \(y-(i-j)^2m,y+(i+j)^2m\), congruent to \(y-1,y+1\bmod4\). In each case a remote owner can present the same white set as the tilted rectangle if the original two points are black, so every legal word gives an independent set in this graph.

At any fixed starting column and fixed shift, excluding the exceptional rows from the two endpoints loses at most \(2|E_h|\) starting rows. The vertical displacement and the required margins for the vertical endpoints in all three lists are at most \(40\epsilon h\), as is the horizontal displacement. Across all lists, distinct shifts count each edge at most once. For \(E,O\) the gcd of the displacements gives \(m\), and the length and vertical displacement recover \(i,j\). For \(H\) the gcd gives \(2m\), and the two components recover the primitive triple with odd horizontal leg. The former lists have odd vertical leg after making the triple primitive. All vertical displacements are positive.

Recall from [(3) in the parity proof](parity_local_stability.md) that each dyadic range contains \(\gg R^4\) pairs of admissible directions \((A_1,B_1),(A_2,B_2)\) such that
\[
              (A_1,A_2)=(B_1,B_2)=1,\qquad
                        A_1\ \mathrm{odd},\quad A_2\ \mathrm{even}.       \tag{2}
\]
This estimate is independent of the restrictions on \(m\). We use it both to obtain small translates and to generate a lattice of displacements.

## From few edges to constancy in residue classes

Fix any small \(\tau>0\). We take \(\epsilon\) small depending on \(\tau\), then \(\eta\) small depending on both, and finally \(\gamma\) small depending on the previous parameters. Let \(D\) be any set of cells on the square with induced maximum degree at most \(\gamma h\log h\) and \(|D|\ge (1/2-\eta)N\). We prove that at most \(\tau N\) of its points have \(c(y)\ne t(x)\) for a single phase \(t\).

Call a shift good if at most \(\eta N\) of its edges have both ends in \(D\). The number of bad shifts is \(O(\gamma h\log h/\eta)\). By (2) there are \(\gg\eta h\log h\) shifts of type \(E\) with \(m\le\eta h/R^2\). At least one of these is good. For any rectangle \(F\) in one residue grid \((X,y)\), all but \(O(\eta N)\) points of \(F\) have the neighboring point by this shift still in \(F\) with the required vertical endpoints in the strip and unexceptional. Here we use \(h|E_h|=o(N)\) and take \(h\) sufficiently large depending on \(\eta\). Because double occupancies on the edges are at most \(\eta N\), this gives \(|D\cap F|\le |F|/2+O(\eta N)\). Taking complements as a bounded union of rectangles and using the size hypothesis on \(D\), we get
\[
                        |D\cap F|=|F|/2+O(\eta N).               \tag{3}
\]

In coordinates \((X,y)\), each \(E\) shift is \(s=m(\pm A,B)\). Set
\[
                     f(X,y)=(-1)^{c(y)}(2{\bf1}_D(X,y)-1)
\]
on each grid. For any good \(E\) shift and any rectangle \(F\) with \(F,F+s\) in the grid at least \(40\epsilon h\) rows from the ends,
\[
                  \#\{p\in F:f(p+s)\ne f(p)\}=O(\eta N).         \tag{4}
\]
Indeed \(Bm\equiv2\bmod4\), so the left side counts double occupancies and double vacancies. Goodness and the exceptional deletions bound the former. Equation (3) on \(F\) and \(F+s\) then bounds the latter. Negatives of good \(E\) shifts satisfy (4) by translation.

Choose a dyadic range with a pair (2) for which at each sign of both directions at least \(99/100\) of the allowed \(E\) multipliers are good. Otherwise \(\gg R^2\) directions would fail this requirement in every range by the pair count (2). This would give \(\gg\epsilon h\log h\) bad shifts, impossible for small enough \(\gamma\).

Put \(M=\lfloor\epsilon h/R^2\rfloor\) in the chosen range. For each selected direction and either sign, every integer \(4a\) with \(|4a|\le M/3\) is a difference of two good \(E\) multipliers. In fact at least half the progression \(2\bmod4\) in \([1,M]\) remains in range after this translation, whereas the two goodness tests discard at most \(2/100\) of the progression. We can consequently realize every displacement
\[
                (4u,4v),\qquad \max(|4u|,|4v|)\le\epsilon h/1000,
\]
in coordinates \((X,y)\) by at most twenty signed good \(E\) shifts. First correct the parities of \((u,v)\) by subtracting at most two of \((A_1,B_1),(A_2,B_2)\), which are independent modulo two. Write the remaining coordinates as \(2a,2b\). For \(a\) choose
\[
         a=pA_1+qA_2,\qquad |p|\le A_2,\qquad
                          |q|\le |a|/A_2+A_1
\]
using coprimality. We have \(4|p|,4|q|\le M/3\), because all the components lie between \(R^2\) and \(16R^2\), with \(R^4=o(h)\). A difference between horizontal signs with multipliers \(4p\) gives the horizontal displacement \(8pA_1\), and similarly for \(8qA_2\). For \(b\) use the vertical components and sums between the signs. Each of the two parity corrections and eight signed multiples costs at most two signed good \(E\) shifts. All intermediate positions stay within \(800\epsilon h\) of the starting point.

Remove margins of \(\lceil1000\epsilon h\rceil\) from the grids in \((X,y)\). For a displacement between two remaining points in the same residue class modulo four in both coordinates, split it monotonically into \(O(1/\epsilon)\) short pieces of the above form, first horizontal then vertical. Use the same path for every pair of that displacement. The set of eligible starting points before restricting to a particular residue class is a rectangle, and every intermediate translate is a rectangle within the range of (4). Thus the number of disagreements of \(f\) for the displacement is \(O(\eta N/\epsilon)\), an upper bound which also applies after restricting the starting points to a residue class. Summing over the \(O(N)\) displacements gives \(O(\eta N^2/\epsilon)\) pairs with different signs. Each residue class has \(\gg N\) interior points for small enough \(\epsilon\). Hence on each such class \(f\) has a constant sign apart from \(O(\eta N/\epsilon)\) interior points.

In physical coordinates, the classes found are the pairs \((x\bmod16,y\bmod4)\). Since \(c\) is constant on each class, \(D\) differs from a union \(U\) of whole classes in at most \(O((\epsilon+\eta/\epsilon)N)\) points, including the margins. We take the coefficient of \(N\) here smaller than both \(\tau\) and \(1/1000\). Each of the 64 classes has size \(N/64+O(h)\), so \(U\) consists of exactly 32 classes by (3).

## The finite residue constraints

For each of \(E,O\) there is a good shift with positive horizontal sign for each parity of \(A\), and there is a good \(H\) shift. This follows from (2), since each requested sublist contains \(\gg\epsilon h\log h\) shifts. For any of these shifts there cannot be two occupied classes of \(U\) joined by it, provided the starting row residue satisfies the condition in (1). Indeed away from the margins of \(40\epsilon h\) on each side of the physical square, at least \(N/100\) starting cells of that class are available for small \(\epsilon\) and large \(h\). The exceptional-row deletions remove \(o(N)\) edges of this shift. Replacing \(U\) by \(D\) loses at most \(2|D\mathbin{\triangle}U|\) more edges. This contradicts goodness. This argument also covers a shift within one class.

Write \(d_r(X,s)\) for the occupancy indicator in \(U\) at \(x=4X+r\), \(y\equiv s\bmod4\), with \(X,s\) taken modulo four. The even-\(A\) shift of \(E\) gives
\[
                       d_r(X,s)+d_r(X,s+2)\le1 .
\]
The odd-\(A\) shift of \(E\) gives
\[
                       d_r(X,s)+d_r(X+2,s+2)\le1 .
\]
Both are equalities at all entries since \(U\) occupies exactly half the classes and each second argument pair is obtained by a permutation. It follows that \(d_r(X+2,s)=d_r(X,s)\) and \(d_r(X,s+2)=1-d_r(X,s)\).

For \(O\) the horizontal displacement in \(X\) is \(Am\), so we can use either parity, and the vertical displacement is \(1\bmod4\). For each \(r\), each \(X\) and each \(s\) with \(c(s)\ne c(s+1)\) we therefore have
\[
           d_r(X,s)+d_r(X',s+1)\le1\qquad\text{for both parities of }X'.
                                                                    \tag{5}
\]
The residues with \(c(s)\ne c(s+1)\) are \(s_0,s_0+2\) for some \(s_0\). For fixed \(X\), exactly one of \(s_0,s_0+2\) and exactly one of \(s_0+1,s_0+3\) are occupied. Applying (5) with \(X'=X\) forces these two occupied residues to have the same color. Applying (5) with \(X'\) of the other parity forces that same color there. Thus in the entire column residue \(r\), \(U\) consists of the rows of a single color \(t(r)\).

Finally \(H\) shifts \(x\) by \(2\bmod4\) and \(y\) by \(0\bmod4\). This forces \(t(r+2)=1-t(r)\), as required. Since \(|D\mathbin{\triangle}U|\le\tau N\), this proves the claimed stability of \(D\).

## Counting the words

Apply the [deletion algorithm and counting estimates](parity_local_stability.md) to the graph (1). For width \(0\le\ell\le Kh\), the argument with a small good \(E\) shift applies with \(\gamma\) sufficiently small depending also on \(K\). It gives \(|D|\le\ell h/2+O_K(\eta h^2)\). With \(s\le\ell/(\gamma\log h)\) recorded points, the bound at this size is
\[
        \binom{\ell}{s} h^s
                  \left(\frac{|D|}{\ell-s}\right)^{\ell-s}
          \le (h/2)^\ell\exp\!\left(O_K(\eta h)+o(h)\right),
\]
with the empty product interpreted as one. Summing over \(s\) and taking \(\eta\) arbitrarily small gives the uniform estimate.

On the square, the same inequality for \(|D|<(1/2-\eta)N\) yields an exponential saving \(\exp(-2\eta h+o(h))\) relative to \((h/2)^h\). Otherwise (1) through (5) show that for the resulting phase \(t\), at most \(2\tau N\) cells of \(D\) are exceptional or have \(c(y)\ne t(x)\). For fixed \(0<\delta<1\) a word with more than \(\delta h\) such cells has at least \(k=\lceil\delta h/2\rceil\) in unrecorded columns. Choose \(k\) of those columns and apply the arithmetic-geometric mean inequality to their exceptional and disagreeing cell counts. The total contribution including all records is at most
\[
                      (h/2)^h 4^h e^{o(h)}(4\tau/\delta)^k .
\]
Take \(\tau\) sufficiently small depending on \(\delta\). This proves the exponential saving. For larger \(\delta\) the assertion follows by decreasing it.
