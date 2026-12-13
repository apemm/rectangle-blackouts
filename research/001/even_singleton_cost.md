# The cost of even singleton columns

Fix the parity partition and use the full set of owners. Let \(s_h(n,t)\) be the weighted count of legal singleton words on \(n\) columns, with weight \(t\) on an even row and one on an odd row. Put
\[
 P_h(t)=\lim_{n\to\infty} n^{-1}\log s_h(n,t),\qquad
             D=\frac{41}{3\pi^2}.
\]
The limit is the log of the maximum singleton radius. At zero the derivative from the right is the \(\beta\) of [the coefficient theorem](even_singleton_counts.md).

**Theorem.** For some absolute \(t_*>0\), uniformly for \(0<t\le t_*\) as \(h\to\infty\),
\[
 \boxed{\quad
    P_h(t)-P_h(0)= t\exp\{-(D+o(1))\log^2 h\} .
       \quad}                                                   \tag{1}
\]
In particular,
\[
 P'_h(0)=\exp\{-(D+o(1))\log^2 h\},\qquad
 tP'_h(t)=t\exp\{-(D+o(1))\log^2 h\}\quad (0<t\le t_*/2).
                                                               \tag{2}
\]
Either one-sided derivative may be used in the second assertion. Thus the interval in the coefficient theorem has endpoint
\(\alpha_h=\exp\{-(D+o(1))\log^2 h\}\).
All logarithms are natural. The estimates are logarithmic equivalents for the cost of using an even singleton. They give no estimate of this precision at weight one.

Here is the mechanism for (1). An even singleton forbids odd triples completing in its column and also pairs of odd points that make a tilted triple with the even singleton itself. The respective costs in units of \(\log^2 h\) are \(20/(3\pi^2)\) and at least \(7/\pi^2\). The latter is minimized near either end of the row interval. To handle several even singletons we charge the full first cost to each member of a small group, and need the second cost at just one member of the group. Larger groups are dealt with separately.

## Computing the two costs

Take the distinguished column to be zero. Call the odd triples completing in this column tests of type I. Call the pairs making a tilted triple with a specified even point \((0,b)\) tests of type II. At type II the remaining corner has even row by parity. When it lies outside column zero, and its column is an odd singleton, the axis owner at that column gives a collision. We use only such tests for upper bounds on the number of words. When building words we may exclude all tilted triples using the even point.

All the rectangles at a specified corner are given uniquely by legs
\[
              k(u,v),\qquad l(-v,u),
       \qquad u,v>0,\quad (u,v)=1,\quad kl\ne0 .
\]
The first line has positive slope, the second negative. Put \(X=kv,\ Y=lu\). At height \(y\) the four rows \(y,y+X,y+Y,y+X+Y\) must lie in \([1,h]\). In units of \(h-1\), the allowed region for \(X,Y\) has area
\[
       F(s)=\tfrac12+s(1-s),\qquad s=(y-1)/(h-1).
\]
Indeed the two same-sign triangles contribute \(((1-s)^2+s^2)/2\), and the opposite-sign quadrants contribute \(2s(1-s)\).

In type I, \(y\) is odd and \(X,Y\) are both even. In type II, \(y=b\) is even and \(X,Y\) must not both be even. In the latter case exactly two of the three other corners are odd, specifying the required pair uniquely. For the primitive parities \((u,v)=(1,1),(1,0),(0,1)\bmod2\), the fractions of multiplier pairs retained by type I are
\[
               w=\tfrac14,\ \tfrac12,\ \tfrac12 .
\]
The type II fractions are \(1-w\). At given \(u,v\le h\) the count of type I shapes at a fixed odd height is
\[
              \frac{(h-1)^2 F(s)w}{uv}
                        +O(h/u+h/v+1),                         \tag{3}
\]
and similarly for type II. This follows by counting cells of each residue grid in the four polygons. Their boundaries cross \(O(h/u+h/v+1)\) grid cells, also covering exclusion of zero increments. The summed error at each height is \(O(h^2\log h)\).

For each of the three parities separately,
\[
         \sum_{\substack{1\le u,v\le h,\ (u,v)=1\\
                           (u,v)\ {\rm of\ that\ parity}}}
                 \frac1{uv}
             =\frac{2}{\pi^2}\log^2 h+O(\log h).
\]
In fact inclusion-exclusion for the common odd divisors gives the leading coefficient \(\frac14\sum_{d\ {\rm odd}}\mu(d)/d^2=2/\pi^2\), using the harmonic sums in the two residue classes modulo two. The error follows by summing \((1+\log^2 d)/d^2\). Equalities of two corner columns can be discarded. They require \(|k|=jv,\ |l|=ju\) with \(j\max(u^2,v^2)\le h\), giving \(O(h\log h)\) shapes at any height.

Set \(a_0=\lceil h/2\rceil\). Under independent odd letters at the other sites the total masses of the two lists, with the full strip available, are therefore
\[
 \begin{aligned}
 M_1 &= \left(\frac{20}{3\pi^2}+o(1)\right)\log^2 h,\\
 M_2(b)&=\left(\frac{14}{\pi^2}F((b-1)/(h-1))+o(1)\right)\log^2 h .
 \end{aligned}                                                  \tag{4}
\]
For the first line use \(\sum_{y\ {\rm odd}}F((y-1)/(h-1))=h/3+O(1)\) and divide by \(a_0^3\). For the second divide by \(a_0^2\). With three distinct black points the right angle, hence the whole rectangle, is determined. There are no multiplicities within either of these lists at a fixed center.

## A lower bound on the number of words

Use the separated prescriptions in (4) of [the coefficient proof](even_singleton_counts.md), each consisting of \(K\) ones on either side of a single \(2\). We refine the probability cost there. First fix \(K\) large and then let \(h\) grow. In each prescribed interval the ordinary tests cost \(o(1)\) in total probability and the vertical rivals cost \(O(1)\). The remaining tests with no other pin have mass at most \(M_1+M_2(2)+o(1)\), allowing the column coincidences estimated above. Tests using another pin add \(O_K(1)\). Indeed through two fixed points one has \(O(h)\) rectangles. For a type I event involving a pin at fixed horizontal distance \(d\le K\) from the missing corner, the pin fixes vertical translation. There are \(O(h^2\tau(d)/d)\) choices if adjacent, or \(h^{1+o(1)}\) if opposite, by (6) of [the insertion proof](odd_singleton_dominance.md). Two row-one pins cannot both occur on a tilted rectangle, which has a unique lowest row.

At a free site the load is \(O(K^{-1/2})+o_h(1)\) by the same estimate. If the maximum load is \(r\) with \(r\) small, charges \((1+20r)p\) for events of probability \(p\) satisfy the conditional local lemma. Indeed each event involves at most six variables, so its neighbor product is at least \(1-6(1+20r)r\). The log of the lower bound for avoidance of additional tests is consequently at least \(-(1+O(r))\sum p\). The forced letters cost just \((2K+1)\log a_0\) per interval. Centers can be offered at spacing \(3L\), where \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). Summing over all subsets of centers as in that proof gives
\[
 P_h(t)-P_h(0)\ \ge\
 (3L)^{-1}\log\!\left(1+t\exp\{-(D+O(K^{-1/2})+o_h(1))\log^2 h\}\right).
\]
Letting \(K\) increase proves the lower half of (1), uniformly even at arbitrarily small positive weights.

## Upper bound, small groups

Fix the set \(S\) of even positions, and for now also their rows. Work with the independent odd experiment on the other positions. Keep the ordinary four- and six-letter exclusions on the odd positions. These are necessary regardless of the even letters. With \(k=|S|\), the number of such partial words before the new tests is at most
\[
                   a_0^{-k}s_h(n,0)\exp(k h^{-1+o(1)})         \tag{5}
\]
by restoring the \(k\) missing letters and using the ordinary site loads, as in the insertion proof. Split \(S\) at consecutive gaps greater than \(5L\). Test lists for different groups use disjoint sets of variables. The ordinary tests may still see their neighborhoods and will remain in the conditioning.

Fix \(0<\epsilon<1/10\). A small group has size \(j\le h^{\epsilon/3}\). First assume it is at distance at least \(L\) from either end of the word. At **each** of its sites use the type I list and at its leftmost site also use the type II list for the prescribed even height there. Retain only rectangles with
\[
 u,v\in[h^\epsilon,h^{1-\epsilon}],\qquad
       \text{all four columns pairwise at distance at least }h^\epsilon,
                                                               \tag{6}
\]
and all three noncentral columns off \(S\), including the missing column in type II.

The directional truncation loses \(O(\epsilon\log^2 h+\log h)\) mass per list by harmonic summation in (3). For a fixed direction, a horizontal leg of size below \(h^\epsilon\) is now impossible. A horizontal sum or difference of legs of size below \(h^\epsilon\) leaves \(O(1)\) possibilities for \(l\) per \(k\), hence \(O(h/v)\) pairs. Their sum is \(O(h^2\log h)\) shapes per height. To discard any specified other column at distance \(d\ge h^\epsilon\), the adjacent case costs at most \(O(\tau(d)/d)\) in mass, and the opposite case \(h^{-1+o(1)}\), by the same displacement counts used for the lower bound. The type I list has the extra height choice balanced by its extra random letter. The total for the other sites of the group is \(o(1)\) for each list.

From each type I list also remove triples containing a prescribed type II pair. For a fixed shape in the type I list there are only \(O(1)\) vertical translations making any particular two of its points form a tilted triple with the fixed even point. For a pivot at the even point the dot product equation is quadratic in the translation. For a pivot in the chosen pair the equation is linear with nonzero coefficient if the pair is a tilted leg, and a horizontal pair cannot be a tilted leg. This costs \(O(h^{-1}\log^2 h)\) in mass. Thus the remaining mass for the group is at least
\[
    \left[j\,\frac{20}{3\pi^2}+\frac{7}{\pi^2}
                       -(j+1)(O(\epsilon)+o_h(1))\right]\log^2 h . \tag{7}
\]

We show that avoidance costs at least \(1-o_h(1)\) times (7) in negative log probability, conditional on the ordinary tests and on avoidance of the other groups' target lists. As usual the small error may depend on fixed \(\epsilon\). To see this, successively force each next pair or triple, conditioning first on all previous exclusions disjoint from the forced sites. The price of prescribing the specified letters at this point is exactly their product probability. It suffices that, after prescribing them, the earlier exclusions touching them have total probability \(o(1)\), and every variable still has small load. Here are the checks.

* A specified free site before forcing sees at most \(h^{-\epsilon+o(1)}\) target mass per center, by the displacement count and (6). A site disjoint from the group has no such load from it.
* A type I event with one forced point has the same bound per center, since the point determines the translation in height. For two forced points, either the diagonal fixes the length and midpoint with \(h^{o(1)}\) choices, or a primitive side direction is known, giving \(O(h^{1-\epsilon})\) choices of the other multiplier. There is one remaining random letter. These estimates still give \(o(1)\) after multiplication by \(j\). A type I triple with all its points prescribed must be the very triple being tested, since a tilted triple determines its completion.
* A type II event with one forced point uses the same two-point calculation with the fixed even center. Fully prescribed earlier type II events are impossible by uniqueness or the deletion from type I.
* The ordinary tests at the forced points have total probability \(o(1)\). For one fixed point, or two on the same chord, or three fixed points, use Bounds A and B of the insertion proof with a fixed point setting the horizontal translation. The six-point argument works without a specified free column for the same reason. For two fixed points on different private chords in a mixed comparison, let \(d>0\) be their horizontal separation. In (3) of that proof, with \(|a|=d\) and \(T=|tj|\), one has \(4g(ia+jb)\le 8h^2 d/T+4h^2\). Thus \(T\ll h+d\), by considering \(T>4d\). The divisibility argument now gives \((h+d)h^{o(1)}\) choices for the mixed comparison. Condition (6) gives \(d\ll h^{2-2\epsilon}\), so the two random letters give \(o(1)\). This is where truncation at both ends of the primitive directions is useful.

The conditional local lemma now makes the probability of each next target at least \(1-o(1)\) times its product probability, even after imposing all earlier exclusions. Indeed the remaining incident exclusions hold with probability \(1-o(1)\) in the forced experiment, and dividing by their probability before forcing only increases the lower bound. The product of the successive avoidance probabilities is at most the exponential of minus this sum of conditional probabilities. This proves the assertion about (7).

## Upper bound, large groups

We supply the combinatorial details so the estimate is uniform for all \(t\) in a fixed interval. Use the target triples of [the local departure proof](local_phase_departures.md#target-triples) with constant odd phase. For one group of size \(j>h^{\epsilon/3}\) divide the whole line into consecutive \(h\)-blocks. Write \(j_i\) for its occupancies, \(d_i=j_i/h\) and
\[
          \theta_i=\max_l d_l/(1+|i-l|)^2 .
\]
Only in blocks with \(0<d_i\le\theta_i\le\delta\) use the targets of that proof, with \(Y_i=\theta_i^{-1/12}\). Here \(\delta>0\) is a sufficiently small absolute constant. These targets are type I triples. The proof there gives a negative log cost at least
\[
                c_2\sum_{i:\theta_i\le\delta}
                              j_i\log^2(1/\theta_i)              \tag{8}
\]
with terms for empty blocks taken as zero. To check the use of that estimate, each active target is within \(O(hY_i)=o(L)\) of its center, far from all other groups. The longer side of the word supplies the needed space for \(n\ge 8L\). All holes in the current group, including dense blocks, are counted in \(\theta_i\); the bound on their number in that range is still \(O(h\theta_iY_i^3)\). The incident load on each dyadic level is \(O(\theta_iY_i^5)\) and the loads after forcing a triple are unchanged by omitting all dense-block targets. The proof at two forced points uses only that the vertical component of a primitive leg is at least \(\delta^{-1/48}\). Thus one can keep the ordinary restrictions of (5) and any targets from other groups in the conditioning. In particular the joint contributions from (7) and (8) add in the exponent. No independence of legal words on neighboring intervals is assumed.

For a given leftmost position and size \(j\), we sum (8) over all internal positions of this group. Its span is at most \(5Lj\), so the choice of \(r\) occupied blocks costs at most
\[
           \log\binom{O(hj)}{r}\le r\log h+O(j).
\]
The choices of \(r\) and positive occupancies cost \(O(j)\) in the logarithm by compositions. Inside the chosen blocks the further logarithmic cost is at most
\[
 \sum_i j_i\log(e/d_i)\ \le\
          O(j)+\sum_i j_i\log(1/\theta_i),
\]
since \(\sum_i j_i\log(\theta_i/d_i)\le h\sum_i\theta_i\ll j\). The same upper bound absorbs \(r\log h\), up to an absolute factor, since \(s\log(eh/s)\ge\log h\) for \(1\le s\le h\). Now \(C\log(1/\theta)-c_2\log^2(1/\theta)\) is bounded above, and for \(\theta>\delta\) the first term alone is bounded. For fixed \(r\) and occupancies use the worst resulting estimate including positions, and then sum over those choices. Thus after the avoidance cost the sum of internal position weights is at most \(\exp(C_3j)\) with an absolute \(C_3\), independent of \(\epsilon\). This is why a small absolute upper bound on \(t\) suffices.

## Summing the groups

By (5), the choice of the even rows in the group and the cost of deleting letters together contribute a factor at most \((t\exp(h^{-1+o(1)}))^j\), since \(\lfloor h/2\rfloor\le a_0\). Take \(t_*>0\) so small that the total contribution from all sizes \(j>h^{\epsilon/3}\) at a given leftmost position is \(O(t\exp(-h^{\epsilon/3}))\), using (8) and the internal position estimate. For small groups of size \(j\), internal positions cost at most \((5L)^{j-1}\). At sufficiently small fixed \(\epsilon\), each additional member beyond the first in (7) gives a saving of at least \(c_4\log^2 h\) in the logarithm, after accounting for these choices. Thus the sum of all possible weights per leftmost position, for groups treated above, is bounded by
\[
                   B=t\exp\{-(D-O(\epsilon)-o_h(1))\log^2 h\}.
\]
A small group within \(L\) of a word end can be ignored at cost bounded in terms of \(h\) only. There are at most two such groups, and they lie within \(L+5Lh^{\epsilon/3}\) of an end. For the other groups, drop all separation and nonoverlap restrictions when summing the upper bounds over sets of leftmost positions. We get
\[
        s_h(n,t)\ \le\ O_h(1)\,s_h(n,0)(1+B)^n .
\]
Take \(n\to\infty\), then \(h\to\infty\) and \(\epsilon\downarrow0\). This proves (1).

The upper and lower bounds were uniform down to zero, giving the first assertion of (2) by taking the derivative at zero. For the second, write \(a_h^-,a_h^+\) for lower and upper bounds on \((P_h(t)-P_h(0))/t\) from (1), both \(\exp(-(D+o(1))\log^2 h)\). By convexity in \(\log t\), comparing \(t\) with \(t a_h^-/(2a_h^+)\) and \(2t\), respectively,
\[
 \frac{t a_h^-}{2\log(2a_h^+/a_h^-)}
         \le tP'_h(t)\le \frac{2t a_h^+}{\log 2}.
\]
This completes (2). The [absolute-weight comparison](constant_singleton_weight.md) shows that on a possibly smaller absolute interval the pressure here is also the one in the leading asymptotic of the optimal-board generating polynomial over **all** balanced cuts. In that interval (2) gives the typical density of even singletons under those weights.

## Independent check of the two masses

[The counting check](check_singleton_cost.py) uses signed vertical changes instead of primitive directions. For two given nonzero signed changes \(i,j\), the horizontal product is \(-ij\). Summing over ordered \(i,j\), the multiplier for the horizontal changes after accounting for the two leg orders is
\[
                   \tau(|ij|)-\mathbf1_{\{|ij|\text{ square}\}} .
\]
The subtracted term removes the repeated-column case. This count agrees with grouping segments by midpoint and length in all 54 cases with \(4\le h\le15\) and a specified even row. The code also prints the normalized masses through height 1024. These converge slowly. The proof of the asymptotic constants is (3) and (4) above.
