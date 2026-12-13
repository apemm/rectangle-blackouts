# A quadratic protected phase beats every linear parity phase

12 December 2026

Use the fixed-height singleton transfer with all remote owners from the chosen row partition, and write \(Q(x)=x(x-1)/2\). Arithmetic in the color and time functions is modulo two. We compare the three kinds of protected alphabets below. In each case a black letter in column \(x\) must have row \(y\) satisfying \(c(y)=t(x)\).

| Phase | Row color \(c(y)\) | Time phase \(t(x)\) |
|---|---|---|
| Constant parity | \(y\) | \(b\) |
| Alternating parity | \(y\) | \(x+b\) |
| Quadratic | \(Q(y)+w y+z\) | \(Q(x)+u x+v\) |

The parameters are arbitrary bits. Write \(\lambda_t\) for the exponential rate per column in the indicated phase. The [periodic phase theorem](periodic_protected_components.md) puts each of these rates inside the component through the constant row-one history in the corresponding full graph. For the quadratic case \(c(y)=Q(y)\), beginning at row one, the coloring \(0110\) repeated and truncated is balanced at every height.

**Theorem.** Put \(R=(\log h)^4/h\), using natural logarithms. As \(h\) tends to infinity,
\[
\begin{array}{ll}
\text{constant parity}&
 \log\lambda_t\le\log(h/2)-(45/\pi^4+o(1))R,\\
\text{alternating parity}&
 \log\lambda_t\le\log(h/2)-(324/(5\pi^4)+o(1))R,\\
\text{quadratic}&
 \log\lambda_t\ge\log(h/2)-
       \left(144/(5\pi^4)+4/(3\pi^2)+o(1)\right)R .
\end{array}                                                       \tag{1}
\]
In particular the quadratic phases have strictly larger rate for large \(h\), since \(144/(5\pi^4)+4/(3\pi^2)<45/\pi^4\). The two constants are about \(0.43076\) and \(0.46197\). The comparison is between protected alphabets. The unrestricted parity graph allows departures from any fixed phase.

The main saving comes from the six-point supports. Their probability mass depends on how often a perpendicular pair of steps preserves the phase. To retain a strict comparison we also need an upper bound with its constant for the four-point mixed supports in the quadratic case.

## From forbidden supports to rates

Give each letter its independent uniform distribution on its allowed rows. Each alphabet size is \(h/2+O(1)\). The sum of \(c(y)+t(x)\) on a rectangle is even, by the parallelogram law for the linear terms and orthogonality for the quadratic terms. Thus a three-black tilted rectangle has its missing row in the same class as the singleton at that column. A vertical white pair with the opposite diagonal black has both rows in one class as well. These facts remove the remote-owner tests.

The remaining forbidden events prescribe four or six letters. They are hidden tilted rectangles, mixed comparisons with four private black points, and two tilted rectangles with exactly one common point and all six private points black. We use the [support description and local lemma](protected_sea_primitivity.md). Impossible prescriptions within one column may always be dropped. The load of all events at a given column is \(\mu_h=h^{-1+o(1)}\) as an upper bound. Repeated descriptions of the same forbidden event may be merged. Each event uses at most six letters, so charges \((1+20\mu_h)\) times the event probabilities satisfy the conditional local lemma for large \(h\). Thus the loss in log count for avoiding all the events is at most \(1+o(1)\) times the sum of their probabilities. This gives the lower bound on rate once we bound the masses.

We will use a converse for the six-letter events. Keep any list of distinct such prescriptions with six different columns. Conditional on avoiding any earlier list, each next prescription occurs with probability at least \(1-o(1)\) times its original probability. To check this first impose just the earlier tests on disjoint letters, then prescribe the six points. No other compatible event can be wholly prescribed since the list has no duplicates. The total probability of earlier events incident to at least one pin is now at most \(h^{-1+o(1)}\). Indeed suppose \(k\) of their six private vertices are prescribed, \(1\le k\le5\). If each constituent rectangle has at most two of them, choose the common row in \(h\) ways. With \(s\le2\) private rows fixed in a rectangle only \(2-s\) vertical increments are free, and factoring their product gives \(h^{o(1)}\) horizontal choices. More explicitly, one specified row fixes a displacement or the sum of the two, and three vertex heights fix both displacements for a given ordering. One pin fixes horizontal translation. If all three private points of a rectangle are given they determine the common point, and the same count on the other rectangle applies. In either case there are \(h^{5-k+o(1)}\) choices and \(6-k\) random letters.

Off the pins the other loads are unchanged, so the conditional local lemma in the forced experiment gives probability \(1-o(1)\) of satisfying the remaining earlier exclusions. Dividing by their probability before forcing only improves the lower bound. This proves the converse by the chain rule. Consequently to get an upper bound on rate we can use the full leading mass of **distinct** six-letter events, ignoring all other exclusions.

We take the word length to infinity first at each fixed \(h\). Throughout, counts per column can therefore use the infinite strip and average over a horizontal period. The finitely many tests affected by each end have no effect on the rate, by the span bound \(2(1+\lfloor(h-1)^2/4\rfloor)\). The unrestricted product log count per column within each phase is \(\log(h/2)+O(1/h)\).

## The six-point mass

Fix a potential common point \(P=(x,y)\). It must have the protected color. Count tilted rectangles through \(P\) with their other three vertices in the phase. The two legs can be written uniquely, with the positive slope first, as
\[
                  k(i,j),\qquad l(-j,i),
           \qquad i,j>0,\quad(i,j)=1,\quad kl\ne0 .
\]
The height increments are \(kj,li\). In units of \(h-1\), their admissible region has area
\[
                F(s)=\tfrac12+s(1-s),\qquad s=(y-1)/(h-1).
\]
The same-sign quadrants give triangles of total area \(((1-s)^2+s^2)/2\), and the opposite-sign quadrants contribute \(2s(1-s)\). For a fixed direction the phase depends only on \(k,l\bmod4\). If the allowed fraction is \(w_{ij}\), counting its lattice points gives
\[
     \frac{(h-1)^2 F(s)}{ij}w_{ij}+O(h/i+h/j+1).
\]
This follows by counting fundamental cells of each residue lattice meeting the polygon boundaries. The same error covers zero increments. Its sum over \(1\le i,j\le h\) is \(O(h^2\log h)\).

Here are the fractions for the primitive parities of \(i,j\), respectively.
\[
 \begin{array}{c|ccc}
        &(1,1)&(1,0)&(0,1)\\ \hline
 {\rm constant}&1/4&1/2&1/2\\
 {\rm alternating}&1&1/4&1/4\\
 {\rm quadratic}&1/2&1/4&1/4
 \end{array}                                                     \tag{2}
\]
For constant parity both height changes must be even. Alternation requires each height change to equal the column change modulo two. For the quadratic phase write \(f(x,y)=c(y)+t(x)\). A step \(kV\) from \(P\) changes \(f\) by
\[
        k(f(P+V)-f(P))+\binom{k}{2}|V|^2 .
\]
For odd squared norm exactly two of four residues of the multiplier work on each leg. For \(i,j\) both odd the squared norm is even, and the changes at multipliers one on \((i,j)\) and \((-j,i)\) differ by one, since \(Q(-j)-Q(j)=j\). Thus one multiplier must be even and the other is free. The fourth vertex is automatic once the two steps preserve the phase.

In each primitive parity class,
\[
                   \sum_{\substack{i,j\le h\\ (i,j)=1}}
                     \frac1{ij}
                 =\frac{2}{\pi^2}(\log h)^2+O(\log h)
\]
where the sum is restricted to that class. Indeed the harmonic sums in each parity have leading coefficient \(1/2\), and removing common odd divisors multiplies \(1/4\) by \(\sum_{d\ {\rm odd}}\mu(d)/d^2=8/\pi^2\). The error follows from convergence of the series with numerator \(1+\log^2 d\). Hence the count through \(P\) is
\[
             C h^2 F(s)(\log h)^2+O(h^2\log h),\qquad
  C=\frac{5}{2\pi^2},\ \frac{3}{\pi^2},\ \frac{2}{\pi^2}          \tag{3}
\]
in the three cases. This calculation also bounds hidden rectangles by \(O(h^3\log^2 h)\) per column. Their mass is \(o(R)\).

For the six-point events take unordered pairs of the rectangles in (3). For an upper bound on the number of configurations we can use all such pairs. For a lower bound on the number of distinct prescriptions the following omissions suffice.

* First fix \(0<\epsilon<1/10\) and keep \(i,j\ge h^\epsilon\). The discarded directions cost \(O(\epsilon h^2\log^2 h+h^2\log h)\) rectangles per point by harmonic summation. Also discard rectangles with repeated columns. This requires \(|k|=mj,\ |l|=mi\) with \(m\max(i^2,j^2)\le h\), costing \(O(h\log h)\) rectangles per point.
* For fixed \(P\), any specified line or circle contains a private point of at most \(O(h^{2-\epsilon}+h^{1+o(1)})\) retained rectangles. For a nonhorizontal line or a circle there are at most two positions per row. If such a point is opposite \(P\), the diagonal gives \(h^{o(1)}\) possibilities by the sum of two squares bound. If adjacent, the prescribed leg determines the direction, and the other leg has at most \(O(h^{1-\epsilon})\) possible multipliers. For a horizontal line the given height fixes one of the vertical changes or their sum, giving \(h^{1+o(1)}\) shapes by the divisor bound.
* For each first rectangle remove second rectangles with a repeated private column across the pair. Also remove any pair in which two private points of the first and one private point of the second form a right angle. The forbidden third point lies on one of two perpendicular lines or the circle on the specified pair as diameter. The preceding bound applies. Remove the reverse ordering too. These omissions cost \(o(h^4\log^4 h)\) pairs per point at fixed \(\epsilon\).

The remaining six points have only the indicated division into two right triangles, and each triangle determines its entire rectangle. Thus the prescriptions have no repetitions, even between different common points. Take \(h\to\infty\) and then \(\epsilon\downarrow0\). Using \(\int_0^1F(s)^2\,ds=9/20\), the average mass per column is
\[
 \left(\frac{36}{5}C^2+o(1)\right)R .                           \tag{4}
\]
Indeed, take half the square of (3), sum over \(h/2+O(1)\) protected rows with the indicated mean of \(F^2\), and multiply by \((2/h)^6(1+O(1/h))\). The periodic row classes give the same Riemann integral. This proves the first two bounds of (1) and the six-point part of the third.

## Arithmetic for the mixed comparisons

We give the details of three estimates for sums of two squares. Let \(A(n)\) be one quarter the number of ordered signed representations of a positive integer \(n\) as a sum of two squares. For a represented integer this equals
\[
                  A(n)=\prod_{p\equiv1\bmod4}(v_p(n)+1).
\]
In fact the Gaussian integers are Euclidean by rounding the two coordinates in division, so prime factorizations are unique up to the four units. The prime two ramifies, odd primes \(3\bmod4\) remain prime since minus one is a nonsquare, and primes \(1\bmod4\) split into conjugates. For the last assertion a square root of minus one modulo the prime gives a nontrivial factor by the Euclidean algorithm. Distributing the split exponents between the two conjugates gives the formula. In particular \(A(n)\le\tau(n)\). We also use that every Gaussian integer of norm \(g^2 m\), for a positive integer \(g\), factors as one of norm \(g^2\) times one of norm \(m\). To extract the \(g^2\) part use the required total exponents over split primes, the unique exponent above two and half the required exponent at each inert prime in the rational norm.

Let \(\rho(d)\) equal the number of square roots of minus one modulo \(d\) for odd \(d\), and zero for even \(d\), with \(\rho(1)=1\). It is supported on products of primes \(1\bmod4\) and equals \(2^{\omega(d)}\) there by simple-root lifting. Thus \(A(g^2)=\sum_{d\mid g}\rho(d)\). We need
\[
 \sum_{d\le X}\rho(d)=X/\pi+O(\sqrt X\log(2X)),\qquad
 \sum_{d\le X}\rho(d)/d=(\log X)/\pi+O(1).                    \tag{5}
\]
Indeed counting lattice points in a disk by unit squares gives \(\sum_{n\le X} A(n)=\pi X/4+O(\sqrt X)\). The identity
\[
                \rho(n)=\sum_{a^2 2^b m=n}\mu(a)(-1)^b A(m)
                       \qquad (a,m\ge1,\ b\ge0)
\]
follows at each prime from the factorization formula. At an odd split prime the local series is \((1-z^2)/(1-z)^2\), at an inert prime it is one, and at two it is \((1-z^2)/((1-z)(1+z))=1\). Summing the identity gives main coefficient \((\pi/4)(6/\pi^2)(2/3)=1/\pi\). Extending the main term past \(a^2 2^b\le X\) costs \(O(\sqrt X)\) by summing \(a^{-2}\) first, and the disk errors sum to \(O(\sqrt X\log(2X))\). Partial summation gives the second estimate.

First, for the weights \(w_g=1/2\) at even \(g\), \(1/4\) at odd \(g\), (5) gives
\[
    \sum_{g\le X}w_g A(g^2)
     = \frac{3}{8\pi} X\log X+O(X).                            \tag{6}
\]
Indeed the divisors with \(\rho(d)>0\) are odd, so \(\sum_{k\le X/d} w_{dk}=3X/(8d)+O(1)\). The corresponding sum with weight one is \(O(X\log(2X))\).

Second, write \(A_{ij}=A(i^2+j^2)\) for primitive \(i,j\) and zero otherwise. Then
\[
 \sum_{1\le i\le j\le h}\frac{A_{ij}}{ij}\log(h/j)
        \le\frac1{6\pi}(\log h)^4+O(\log^3 h),\qquad
 \sum_{1\le i\le j\le h}\frac{A_{ij}}{ij}=O(\log^3 h).           \tag{7}
\]
For fixed \(i\le X\), sum \(A_{ij}\) over \(i\le j\le X\). The split part of \(i^2+j^2\) has \(A_{ij}\) divisors if \((i,j)=1\). At least half its divisors are at most \(\sqrt2 X\). Each such divisor \(d\) is coprime to \(i\), and \(j/i\bmod d\) is a square root of minus one. The sum is thus bounded by
\[
             2\sum_{d\le\sqrt2 X}\rho(d)(X/d+1)
                =\frac2\pi X\log X+O(X).
\]
This estimate is uniform in \(i\). Multiplying by \(1/i\) and summing gives the upper bound \((2/\pi) X\log^2 X+O(X\log(2X))\) for the sum of \(A_{ij}/i\) on that triangle. Partial summation with \(\log(h/X)/X\) proves (7), since
\(\int_1^h \log^2 x\log(h/x)\,dx/x=(\log h)^4/12\).

Third, the number of Gaussian integers of norm \(g^2\) for some \(g\le G\), with argument in an interval of length \(\Delta\), is
\[
                           O(G+G\Delta\log(2G)).                 \tag{8}
\]
One may assume \(0\le\Delta\le 2\pi\). Write the Gaussian integer as a unit times \(d(u+iv)^2\), using \(i=\sqrt{-1}\) just in this expression, with \(d\) a positive integer. This follows by extracting the gcd of its coordinates. In the remaining primitive number of square norm the exponent above two is zero, inert primes cannot occur, and each split exponent is even on just one of its conjugates. We have \(g=d(u^2+v^2)\). For \(B\le u^2+v^2<2B\) there are \(O(B\Delta+\sqrt B+1)\) lattice points in the bounded number of angular sectors, by covering the sector boundaries with unit squares. Each gives at most \(G/B\) values of \(d\). Summing over dyadic \(B\) proves (8).

## Bounding the mixed contribution for the quadratic alphabet

Let \(U\) be the private black side vector and \(V\) the private black diameter vector. Both have nonzero horizontal components since all columns are singletons. Orient each rightwards. Their lengths agree, \(V\ne\pm U\), and the common pair is the side translated by a nonzero integral perpendicular vector. A horizontal side uses only \(O(h^3\log^2 h)\) configurations per column. Indeed choose \(V_y\ne0\), then factor \((U_x-V_x)(U_x+V_x)=V_y^2\). The vertical translation of the side to the common pair and the initial row each have \(O(h)\) choices. The sum of \(\tau(v^2)\le\tau(v)^2\) over \(1\le v\le h\) is \(O(h\log^3 h)\) already by the [elementary divisor lemma](../../papers/extremal/sections/sec5_threshold.tex). To obtain the stated sharper bound use \(\tau(v^2)=\sum_{d\mid v}2^{\omega(d)}\), with \(\sum_{d\le h}2^{\omega(d)}/d\le\sum_{d\le h}\tau(d)/d\ll\log^2 h\).

For the remaining sides write
\[
 U=g(i,\sigma j),\qquad \text{translation}=t(-\sigma j,i),
 \qquad i,j,g>0,\quad (i,j)=1,\quad \sigma=\pm1,\quad t\ne0 .
\]
In particular \(gj+|t|i\le h-1\), because the original side and its translate both fit in the strip. At fixed parameters the initial row lies in an interval with \(h-gj-|t|i\) possibilities before any color test. For each \(V\) the entire comparison is then determined up to horizontal translation. We may ignore any further condition on \(V\) such as midpoint integrality when counting from above.

On averaging over the four possible starting column residues, the two side colors reduce the row bound to
\[
                  w_g(h-gj-|t|i)+O(1) ,                         \tag{9}
\]
with \(w_g\) from (6). For even \(g\) use the first endpoint alone. For odd \(g\) with odd \(j\), the two row colors at an odd separation run through all four ordered pairs once in four consecutive rows. For odd \(g\) with even \(j\), the row color difference is constant and \(i\) is odd. The time color difference at the odd separation \(gi\) agrees with it for half the starting column residues. For these columns half the rows are possible up to \(O(1)\). This proves (9) in every case.

### When \(i\le j\)

The number of rightward choices for \(V\) is at most \(2A(g^2)A_{ij}\), since its squared length is \(g^2(i^2+j^2)\). There are two signs of \(\sigma\) and two of \(t\). For \(|t|>0\) summed once each, we have
\[
           \sum_{k\ge1} (h-gj-ki)_+
                          \le\frac{(h-gj)^2}{2i}\qquad (gj\le h).
\]
The error in (9) costs \(O(h^2\log^4 h)\) altogether by (6) with weight one and (7). For the main term, partial summation in (6) gives
\[
 \sum_{g\le h/j}w_g A(g^2)(h-gj)^2
        =\frac{h^3}{j}\left(\frac1{8\pi}\log(h/j)+O(1)\right).
\]
The coefficient includes \(\int_0^1(1-x)^2\,dx=1/3\). Thus the total number of configurations per column from this range is at most
\[
   \frac{h^3}{2\pi}\sum_{i\le j\le h}
                   \frac{A_{ij}}{ij}\log(h/j)+O(h^3\log^3 h)
        \le \frac{h^3}{12\pi^2}\log^4 h+O(h^3\log^3 h).          \tag{10}
\]
Here \(8\) from the two signs of each parameter and the vector count is multiplied by \(1/2\) from the sum over positive \(|t|\).

### When \(i>j\)

Now we need \(|V_y|\le h\). Without it one would pay another term of order \(h^3\log^4 h\). Factor the Gaussian integer of vector \(V\) into factors of norms \(g^2\) and \(i^2+j^2\) as above. The second factor has at most \(4A_{ij}\) choices. For each one, and \(G\le g<2G\), the first factor has argument in a bounded number of intervals of total length \(O(\min(1,h/(Gi)))\), since \(|V|\ge Gi\). By (8) the count of all such \(V,g\) at a fixed primitive direction is at most
\[
 O\left(A_{ij}\left(\frac hj+
           \frac hi\log(2h)\log(2i/j)\right)\right).
\]
Indeed sum the bound for \(G\le h/i\) as a geometric series, and for \(h/i<G\le h/j\) there are \(O(\log(2i/j))\) dyadic ranges. Allow \(O(h/i)\) translates along the perpendicular and \(h\) starting rows. After division by \(h^3\) the resulting upper bound has order at most
\[
       \sum_{j<i\le h}\frac{A_{ij}}{ij}
        +\log(2h)\sum_{j<i\le h}\frac{A_{ij}}{i^2}\log(2i/j)
             \ll \log^3 h.                                     \tag{11}
\]
The first sum uses (7). In the second, on dyadic boxes \(i\asymp I,\ j\asymp J\le I\), the sum of \(A_{ij}\) is \(O(IJ\log(2I))\) by the fixed-coordinate estimate used in (7), this time fixing \(j\). Sum \((J/I)\log(2I/J)\) over dyadic \(J\le I\) and then \(\log(2I)\) over dyadic \(I\le h\).

Combining (10) and (11) and multiplying by the four-letter probability \((2/h)^4(1+O(1/h))\) bounds the mixed mass per column by
\[
                         (4/(3\pi^2)+o(1)) R .
\]
Together with (4) and the local lemma this proves the last bound of (1).

The [finite checks](check_phase_costs.py) verify the 960 multiplier fractions in (2) across the residue classes and phase parameters, 2,752 side translation checks for (9), and the Gaussian square-norm divisor identity for \(1\le g\le1024\). The asymptotic estimates above use the exact sums and inequalities.
