# Local concentration of right angles with a distant vertex

12 December 2026

A point kept from the original word can restrict new letters close to it through a long tilted rectangle. Here I bound how many nearby points can each do this with almost a full alphabet of distant witnesses. The estimate uses integrality at both ends of the rectangle.

## Statement

Use integer coordinates, with rows in \([1,h]\). Fix \(0<\epsilon\le 10^{-6}\) and take \(0\le\delta\le 0.15\). Let \(S\) be a set of at most \(h^{1-\delta+\epsilon}\) distant points \(Q=(q,c)\). Take a list of points \(P=(p,b)\), at most one per column, with columns in an interval of length \(1\le U\le h^{2/5}\). Fix one nonzero integer \(r\), \(|r|\le h^\delta\), and one role below for the entire list. A point is rich if at least \(h^{1-\delta-\epsilon}\) **distinct** \(Q\in S\), \(|q-p|\ge h^{2-\delta}\), admit a point \(V=(p+r,b+s)\) in the strip satisfying that equation.
\[
\begin{array}{ll}
 {\rm A}&r(q-p)+s(c-b)=0,\\
 {\rm B}&r(q-p-r)+s(c-b-s)=0 .
\end{array}                                                       \tag{1}
\]
These are a right angle at \(P\) and one at \(V\), respectively. Both are allowed when applying the bound. Neither the fourth corner nor other letters are tested.

**Theorem.** For all sufficiently large \(h\), the number of rich points on the list is at most
\[
                            h^{5\epsilon}\sqrt U.                 \tag{2}
\]
The dependence on \(\epsilon\) in the threshold on \(h\) can be large. For example the proof uses a fixed tuple of 4096 points, regardless of \(\epsilon\).

For given \(P,Q,r\), equation A fixes \(s\), and equation B gives at most two values. Thus many different forbidden rows give many distinct witnesses as well. If the gaps or scales have to be selected first, the statement applies with the adjusted exponent after pigeonholing.

## Common witnesses lie on an algebraic curve

Fix \(k=4096\) distinct points \(P_i=(p_i,b_i)\) of one role and gap, and suppose they have at least \(h^{0.84}\) common witnesses. Translate the horizontal origin to the start of their interval, rounding down. Then \(0\le p_i\le U+1\), and (1) gives \(|q|\le 4h^2\). For each witness choose solutions for all \(i\). In role A put \(t_i=s_i\). In role B put \(t_i=2s_i-c+b_i\). Then \(|t_i|\le 3h\) and
\[
 \begin{array}{ll}
 {\rm A}& t_i=r(p_i-q)/(c-b_i),\\
 {\rm B}& t_i^2=(c-b_i)^2+4r(q-p_i-r).
 \end{array}                                                     \tag{3}
\]
For A the \(b_i\) are distinct. Otherwise \(c-b_i\) divides \(r(p_i-p_j)\ne0\) while \(|c-b_i|\ge h^{1-\delta}\), impossible.

I first show that at least a constant times \(h^{0.71}\) of the common witnesses lie on one nonzero polynomial equation \(H(c,q)=0\) of bounded degree, independent of \(h\) in degree only. In B, if at least half the points have some \(t_i=0\), this follows directly from one of the equations (3). Otherwise discard the points with such a zero.

Choose an odd prime \(\ell\asymp_k h^{0.065}\) such that a positive fraction of the witnesses have all \(c-b_i\) in A or all \(t_i\) in B nonzero modulo \(\ell\). Indeed use \(100k\) consecutive dyadic intervals starting at \(h^{0.065}\) and one prime in each by Bertrand's postulate. A nonzero integer of size at most \(3h\) loses at most sixteen such primes for large \(h\). Average over them. Now fix a common residue vector of \(c,q,t_1,\dots,t_k\) with at least \(\gg_k h^{0.84-2(0.065)}\) witnesses. There are at most \(2^k\ell^2\) such vectors by (3).

Here is the determinant calculation. Set \(d=64\). In A take the functions
\[
                t_i^a t_1^j,\qquad 2\le i\le k,\quad
                  1\le a,\quad 0\le j,\quad a+j\le d .
\]
They are linearly independent as rational functions of \(c,q\). For a putative relation take the largest occurring pole order at \(c=b_i\). Its coefficient is a nonzero common factor times a polynomial in \(t_1(b_i,q)\), a nonconstant linear function of \(q\). Its vanishing removes every term at that order. Repeating removes all the terms.

In B take \(t_i c^a q^j\) for \(1\le i\le k\), \(a,j\ge0,\ a+j<d\). The \(k\) radicands in (3) are distinct and nonassociate irreducible polynomials over the rationals, linear in \(q\) with the same leading coefficient. Their square classes are independent by unique factorization. Consequently one can change any one sign of the roots in the function field while holding the others fixed. To see this inductively, the products of previous roots with exponents zero or one are a basis with distinct sign characters. If an element of the previous field squares to the next radicand then every sign change takes it to itself or its negative, so it is a rational function times a single basis product. This contradicts independence of square classes. The sign changes now give linear independence of the stated functions.

In either case their number \(N\) is at least \(4095d(d+1)/2\). Form the matrix with these functions as columns and the witnesses in our residue class as rows. Every entry has absolute value at most \(C_d h^{2d}\).

Every \(N\)-row minor is divisible by \(\ell^E\), where \(E\) is the sum of the first \(N\) total degrees of monomials in two variables in nondecreasing order, with repetitions. Here are details to account for the square roots. Center \(c,q\) at a chosen witness in the class. In A expand the inverses by the geometric series. In B solve the square equation successively by homogeneous degree, starting from the chosen root. At each step divide by twice its constant term, a unit modulo \(\ell\). All coefficients have denominators prime to \(\ell\). Truncation at degrees below \(M\) agrees at every row modulo \(\ell^M\), since the increments are multiples of \(\ell\) and the root reducing to a specified nonzero residue is unique modulo each power by factoring a difference of squares. Apply this expansion to each column with \(M>E\). In the determinant only distinct monomials can contribute, and each has its degree as a lower bound on the exponent of \(\ell\) in every entry. This proves the divisibility.

There are \(j+1\) monomials of degree \(j\), so
\[
 E\ge \sum_{i=1}^N(\sqrt{2i}-2)
      \ge (2\sqrt2/3)N^{3/2}-2N .
\]
In particular \(0.065E>2dN\). Hence every minor is zero for large \(h\) by the bound \(N! C_d^N h^{2dN}\). There is a nontrivial rational linear relation on the selected rows. In A clear denominators. In B multiply the linear combination by all its other sign conjugates and use (3). The result really is a nonzero polynomial by the function-field independence just proved. Its degree is bounded in terms of \(k,d\) alone. This proves the assertion about \(H\).

## The two parabolas

For each \(i\), substitute in \(H\) the expression for \(q\) obtained from (3) in terms of \(c,t_i\). This gives a nonzero polynomial of bounded degree in the square \(|c|,|t_i|\le3h\), since the expression for \(q\) is nonconstant in \(t_i\). A pair \((c,t_i)\) determines the witness.

I use the elementary plane curve estimate that a degree-bounded curve in this square has \(O(h^{2/3})\) lattice points off its line components. To recall the argument, separate the real irreducible factors and cut each nonlinear factor at its singular points, horizontal and vertical tangencies, inflections and boundary intersections. There are boundedly many by the polynomial intersection bound. For an implicit factor \(F\), the curvature numerator is
\(F_{cc}F_t^2-2F_{ct}F_cF_t+F_{tt}F_c^2\). If it vanishes on a whole regular arc, that arc is linear and gives a line factor. Factors with no regular real arc have only singular real zeros. The cuts leave boundedly many strictly convex or concave monotone graph arcs, since over any interval of regular abscissas there are at most the degree many sheets. On one such arc the successive lattice-point differences have distinct slopes and total length \(O(h)\). At most \(O(T^2)\) have length at most \(T\), and at most \(O(h/T)\) have greater length. Take \(T=h^{1/3}\).

Consider vertical lines \(c=c_*\). In A each \(d_i=|c_*-b_i|/\gcd(c_*-b_i,r)\) divides \(q-p_i\) and is at least \(h^{1-\delta}\) by (3). For any two distinct indices, \(\gcd(d_i,d_j)\) divides \(p_i-p_j\), so their least common multiple is at least \(h^{2-2\delta}/U\). Thus there are only \(O(1+h^{2\delta}U)=O(h^{0.70})\) such witnesses at fixed \(c_*\). In B subtract two of the square equations at that height. If any difference of radicands is nonzero, there are at most \(h^{o(1)}\) possibilities by factoring the difference of squares. If all are equal, the entire tuple already satisfies
\[
                   p_i=(c_*-b_i)^2/(4r)+\text{constant}.        \tag{4}
\]
Keep this as one possible outcome for the tuple.

Outside (4), discard these vertical components as well as all nonlinear components for each \(i\). The cost is \(O_k(h^{0.70})\) witnesses, smaller than the number retained in the residue class. By pigeonholing among boundedly many choices of lines, there is a common list of affine functions \(t_i=A_i c+B_i\) on a set of \(\gg_k h^{0.71}\) witnesses. These have distinct \(c\) since \(t_1\) is fixed by \(c\). The expression for \(q\) in (3) now gives a common polynomial
\[
                            q=F(c)=a c^2+u c+w
\]
by agreement in at least three places. The identities after substitution hold as polynomials.

In A, substitution at \(c=b_i\) gives \(p_i=F(b_i)\). In B, comparing coefficients gives
\[
 A_i^2=D=1+4ra,\qquad A_iB_i=2ru-b_i,\qquad
 B_i^2=b_i^2+4r(w-p_i-r).
\]
When \(D\ne0\) this gives
\[
              p_i=w-r+\frac{b_i^2-(2ru-b_i)^2/D}{4r},           \tag{5}
\]
a polynomial in \(b_i\) with quadratic coefficient \(a/D\).
The case \(a=0\) in A or (5) is impossible. The resulting slope is \(u\), and at least two distinct integer heights occur since the columns are distinct. Thus \(|u|\le U\). In A this gives \(|q-p_i|\le Uh\), and in B the formula becomes \(p_i=w-r+u b_i-ru^2\), giving \(|q-p_i|\le Uh+|r|(1+U^2)\). Both contradict the lower bound on the distance.

In the remaining case \(D=0\) the \(b_i\) are all equal, and
\[
                     B_i^2+4r p_i=C                            \tag{6}
\]
for some common integer \(C\). In fact \(A_i=0\), so the \(B_i\) are integers of absolute value at most \(3h\).

## How many tuples can follow these curves?

I use a short congruence bound. For an integer quadratic \(A X^2+B X+C\) with \(\gcd(A,B,C,m)=1\), its roots modulo \(m\) are covered by \(m^{o(1)}\) residue classes of moduli at least \(\sqrt m\), with an absolute constant allowed. For a prime power \(p^j\Vert m\), if \(A\) is a nonunit, either there are no roots or \(B\) is a unit and the root lifts uniquely. If \(A\) is a unit, fix one root \(x_0\). Every other root satisfies
\[
             (x-x_0)(A(x+x_0)+B)\equiv0\pmod{p^j}.
\]
One factor must be divisible by \(p^{\lceil j/2\rceil}\). This gives two classes per prime and proves the claim by the Chinese remainder theorem and the divisor bound.

For a genuine quadratic graph \(p=G(b)\) through three points with distinct integer heights, interpolation gives a reduced integer numerator over a positive denominator \(m\le h^{O(1)}\), since the denominator divides a product of height differences. Its leading coefficient has magnitude at least \(1/m\). The preimage of the column interval lies in at most two intervals of lengths \(O(\sqrt{mU})\), by completing the square. The congruence bound therefore gives at most \(h^{o(1)}\sqrt U\) integer points on the graph in question. This applies to (4), A and (5). The \(p_i\) being distinct guarantees distinct heights on each graph.

For (6) the first two points give \(B_1^2-B_2^2=4r(p_2-p_1)\ne0\), fixing \(C\) up to \(h^{o(1)}\) choices. For each such \(C\), the same congruence estimate on \(B_i^2\equiv C\bmod 4|r|\), in intervals of length \(O(\sqrt{|r|U})\), gives at most \(h^{o(1)}\sqrt U\) choices of column. This is enough since there is at most one listed point per column.

Let \(M\) be the number of rich points. The number of ordered distinct \(k\)-tuples with at least \(h^{0.84}\) common witnesses is at most
\[
                   h^{o(1)} M^3 U^{(k-3)/2}.                    \tag{7}
\]
Indeed three points specify the graph in the quadratic cases, and in (6) we can still allow the third point freely. All factors with fixed exponents depending on \(k\) are harmless in \(h^{o(1)}\).

On sampling \(k\) rich points independently with replacement, the expected number of common witnesses is at least
\[
        \frac{(h^{1-\delta-\epsilon})^k}{|S|^{k-1}}
                \ge h^{1-\delta-(2k-1)\epsilon}
\]
by convexity applied to the degrees on \(S\). This exponent is greater than \(0.84\) even at the allowed endpoints. To avoid losing the estimate to repetitions when \(M\) is small, count without replacement directly. If \(M>h^{5\epsilon}\sqrt U\), the average degree on \(S\) is at least \(M h^{-2\epsilon}\), tending to infinity. The sum of falling factorials of order \(k\) is minimized when the integer degrees differ by at most one, by discrete convexity. The same lower bound for the average common count thus holds with a factor \(1-o(1)\) for distinct tuples. Bounding a good tuple's contribution by \(|S|\), at least a constant times \(M^k h^{-2k\epsilon}\) ordered distinct tuples are good. Combining with (7) gives
\[
                     M\le h^{2k\epsilon/(k-3)+o(1)}\sqrt U,
\]
a contradiction. This proves (2).

## Sharpness and scope

In role A take \(P_i=(-i^2,i)\) for \(1\le i\le\lfloor\sqrt U\rfloor\) and \(Q_j=(-j^2,j)\) for \(h/3\le j\le h/2\). At \(r=1\), \(s=i+j\) works and the fourth row \(i+2j\) is in the strip on restricting \(j\le 2h/5\). For the theorem's cardinality and distance conditions take \(\delta=\epsilon/2\) and this restricted list of \(Q_j\). Thus the square root in \(U\) reflects a real concentration mechanism.

The estimate treats only the near and distant pins in (1). It does not control projections of two distant pins with no prescribed near point. The latter occur in [the owner tests](bridge_owners.md) even before any future columns have been kept.
