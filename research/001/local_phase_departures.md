# A necessary local departure from every protected phase

12 December 2026

Use the parity and quadratic row colorings of the [periodic phase theorem](periodic_protected_components.md). Write \(c(y)\) for the row color and \(\mathcal F_c\) for its four compatible time phases. For \(c(y)=y\bmod2\) these are the two constant and two alternating binary words. For \(c(y)=\binom y2+w y+z\bmod2\) they are the four shifts of \(0011\). Use the full singleton tests against all owners between different colors. Let \(C_c\) denote the component through the row-one history of length \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). The maximum rate \(\lambda_t\) in phase \(t\) is achieved inside \(C_c\), and \(\lambda=\max_{t\in\mathcal F_c}\lambda_t\).

**Theorem.** There are absolute constants \(\delta,b>0\) such that for all sufficiently large \(h\) the following class of singleton words has exponential rate at most \(\lambda\exp(-b/h^2)\).

* The words are legal and all their full histories miss \(C_c\).
* On every interval of \(h\) columns the binary word \(c(y_x)\) differs from some member of \(\mathcal F_c\) in at most \(\delta h\) places.

In particular any competing component with rate at least \(\lambda\) must visit a length-\(h\) interval differing from **every** protected phase at more than \(\delta h\) columns. The paths in the component avoiding such intervals have exponentially small relative frequency. This is a statement about the unweighted singleton language. It gives no upper bound yet on the rate of paths making these departures.

Two distinct phases differ on at least half of any four consecutive columns. Thus the second hypothesis, with small \(\delta\), fixes the same phase \(t\) on all the overlapping length-\(h\) intervals. We compare to this fixed \(t\). At a column of disagreement, every tilted triple of protected black corners completing to that column is forbidden. The completed row has the protected color by the rectangle identity, while the actual singleton has the other color. The resulting white point has a competing axis presentation from a remote owner. We count many such triples with small combined load.

## Where the defects occur

Take width \(n\ge8N\), where \(p\) is the period of \(t\) and \(N=p\lceil L/p\rceil\). Put \(S=\{x:c(y_x)\ne t(x)\}\), \(k=|S|\). Divide the word into consecutive blocks of length \(h\), allowing a shorter last block. Set \(k_i=|S\cap I_i|\) in block \(I_i\), \(d_i=k_i/h\), so \(d_i\le\delta\). The [polynomial phase loss](polynomial_phase_loss.md), in its last section on individual exceptions, already gives a relative bound \(\exp(-n h^{-3/2-\epsilon})\) compared to the count \(s_t(n)\) of legal words in phase \(t\) for all \(k\le n/(4N)\) together, for fixed \(0<\epsilon<1/4\) and sufficiently large \(h\). This follows directly from (6) there with at least \(n/(4N)\) unchanged blocks and the stated entropy bound for the exceptions. We work with \(k\ge n/(4N)\).

For each active block (\(k_i>0\)) use
\[
             \theta_i=\max_j\frac{d_j}{(1+|i-j|)^2},
              \qquad Y_i=\theta_i^{-1/12}.
\]
We have \(\delta^{-1/12}\le Y_i\le h^{1/12}\). The lower bound will be taken sufficiently large. Within distance \(C hY_i\) of any point of \(I_i\) there are \(O_C(h\theta_iY_i^3)\) defects. Indeed each of the \(O_C(Y_i)\) blocks in that range has \(d_j\le O_C(\theta_iY_i^2)\).

We shall gain a factor exponential in \(-\sum_i k_i\log^2(1/\theta_i)\). This is enough even when many different local densities occur, since
\[
 \sum_{i:k_i>0} k_i\log(\theta_i/d_i)
       \le h\sum_i\theta_i\ll h\sum_i d_i=k .                   \tag{1}
\]
Here one may extend the maximum defining \(\theta_i\) to every block and bound it by the corresponding sum.

## Target triples

Fix \(x_0\in S\cap I_i\), put \(Y=Y_i\), and work toward the longer side of the word from \(x_0\), reflecting the horizontal displacements if needed. Choose coprime positive integers
\[
         Y^{3/4}\le a\le Y,\qquad Y^{1/4}\le b_0\le Y^{1/2}.
\]
At the missing vertex \((x_0,y_0)\) take perpendicular legs
\[
                    (ga,gb_0),\qquad (t'b_0,-t'a),
\]
where \(g,t'\) are positive multiples of four with
\[
                gb_0,\ t'a\in[h/16,h/8] .
\]
We have \(\gg h/b_0\) choices for \(g\) and \(\gg h/a\) for \(t'\). All three other columns are distinct and different from \(x_0\), since \(ga\gg hY^{1/4}\) while \(t'b_0\ll hY^{-1/4}\). The whole rectangle fits the width since its span is \(O(hY)\). Take \(h/3\le y_0\le2h/3\) with \(c(y_0)=t(x_0)\), giving \(\gg h\) choices and keeping the rectangle within the strip. Every column and height change is a multiple of four. Thus all three vertices have the required color in their columns.

Discard any choice meeting \(S\) at one of those columns. For fixed \(a,b_0\), the proportion lost is \(O(\theta_iY^4)\). In fact each displaced column depends injectively on at least one of \(g,t'\) after the other is fixed. That variable has \(\gg h/Y\) choices, and there are \(O(h\theta_iY^3)\) defects in the range. Taking \(\delta\) small makes the loss less than half.

The three remaining black vertices specify an event on the letters off \(S\). There are
\[
                         \gg h^3\log^2 Y                         \tag{2}
\]
distinct such events at \(x_0\). In fact \(\sum 1/(ab_0)\gg\log^2 Y\) over the indicated coprime pairs. In a dyadic box \(A\le a<2A,\ B\le b_0<2B\) inside the ranges, \(B\le A\), the number of pairs with a common factor is bounded by
\(\sum_{2\le j\le2B}(A/j+1)(B/j+1)\le AB\sum_{j\ge2}j^{-2}+O(A\log(2B))\).
Thus a positive absolute fraction are coprime once \(Y\) is large. There are \(\gg\log^2Y\) such boxes. The three points determine their tilted rectangle and its missing point. The large and small horizontal components distinguish the legs, and coprimality determines the parameters. In particular the same prescribed triple cannot occur on two lists, including at two different defects.

## A uniform load bound

Give the columns off \(S\) independent uniform letters in their phase alphabets, each of size at least \(h/3\). Fix one of these columns \(x\). For given \(x_0,a,b_0\), at most \(O(h)\) choices of \(g,t'\) use this column. Each of the three possible locations of \(x\) gives a linear equation fixing one parameter given the other. Including \(y_0\) gives \(O(h^2 Y^2)\) prescribed triples at \(x\) from the defect \(x_0\), hence probability sum \(O(Y^2/h)\).

Group the defects by dyadic \(Y\le Y_i<2Y\). If this group contributes at \(x\), pick one contributing block \(i\). Every contributing defect in this group is within \(O(hY_i)\) of a point of \(I_i\). There are \(O(hY^{-9})\) such defects by the smoothing estimate. Therefore the total probability of the target events at \(x\) is bounded by
\[
                      O\left(\sum_{Y\ge\delta^{-1/12}/2}
                                            Y^{-7}\right),       \tag{3}
\]
over dyadic \(Y\). It can be made as small as desired uniformly in \(h,n,S\).

## Forcing one target

In addition to the targets, retain every ordinary geometric test whose prescribed black letters avoid \(S\). These exclude hidden tilted rectangles, mixed comparisons with four private black points and pairs of tilted rectangles with six private black points. They are necessary regardless of the colors in \(S\). In the independent law their loads are at most \(\mu_h=h^{-1+o(1)}\) by the [protected shape count](protected_sea_primitivity.md).

We claim that the conditional probability of any one target event, given these geometric exclusions and avoidance of any earlier targets in a fixed ordering, is at least \(c_1 h^{-3}\) for an absolute \(c_1>0\). To prove this prescribe its three black points. We check the total probability of the compatible earlier events and geometric tests touching at least one prescribed point, computed on the remaining independent letters.

For earlier targets with just one shared point the bound (3) still holds up to a constant. Fixing its row uniquely determines \(y_0\) for the target in question, canceling the loss of one random letter. With two shared points, if they form a diagonal, its squared length and midpoint give \(h^{o(1)}\) possibilities by the sum of two squares bound. If they are adjacent, the primitive direction is known. The other side is a multiple of its primitive perpendicular with vertical component per step at least \((\delta^{-1/12})^{1/4}\), by the direction ranges. Thus the number of possibilities is \(O(h\delta^{1/48})\). Each remaining letter costs \(O(1/h)\). There are no compatible distinct earlier targets with all three points prescribed.

For the ordinary tests the total after prescribing the points is \(o(1)\). We give the details since we need a sum over every remaining column here. A single fixed point leaves \(h^{2+o(1)}\) shapes of a four-point event and \(h^{4+o(1)}\) of a six-point event. Two fixed points in a tilted rectangle leave \(h^{1+o(1)}\) choices, by choosing the other leg's vertical component or the opposite diagonal. Three determine the whole rectangle. For a six-point support, if at most two points lie in each of the rectangles, choose the common row in at most \(h\) ways. With \(j\le2\) additional heights given, a rectangle has \(h^{2-j+o(1)}\) possibilities up to horizontal translation, since the two vertical side changes have \(2-j\) free coordinates. Factoring the product of the changes gives the horizontal displacements. A fixed point determines the common horizontal translation. If all three fixed points lie on one rectangle, that rectangle fixes the common vertex and there are \(h^{2+o(1)}\) choices for the other rectangle. These counts give \(h^{-1+o(1)}\) after multiplying by the probabilities of the remaining letters.

For a mixed comparison use the side vector \(U=B-A\), diameter vector \(V=D-C\), and \(H=C+D-A-B\) as in the [four-point count](polynomial_phase_loss.md). Three specified points leave at most two possibilities. If two fixed points form a whole chord, its length determines the other vector in \(h^{o(1)}\) ways, and \(H_y\) has \(O(h)\) choices with \(H_x\) then fixed.

Suppose instead we know \(A,C\) on different chords, relabeling their endpoints if needed. Set \(R=C-A=(u,v)\), where \(0<|u|\ll h^{1+1/12}\) and \(|v|\le h\) by the target widths. We have
\[
 U\cdot H=0,\quad U_x\ne0,\quad H\ne0,\quad V\ne\pm U,\qquad
                    4U\cdot R=|H-2R|^2>0 .
\]
If \(U_y=0\), then \(H_x=0\), and \(H_y\) fixes \(U_x\). Otherwise put \(U=g(i,j)\) with \((i,j)=1,\ g>0,\ ij\ne0\), \(H=t'(-j,i)\). We have \(g|j|\le h,\ |t'i|\le2h\), and with \(A_0=iu+jv\),
\[
          4g A_0=(t'j+2u)^2+(t'i-2v)^2 .
\]
Writing \(T=|t'j|\), the right side is at most \(8h^2|u|/T+4h^2\). It follows that \(T\ll h+|u|\), by considering \(T>4|u|\) separately. Moreover
\[
                  A_0\mid (u^2+v^2)(t'j+2u)^2
\]
by multiplying by \(u^2\) and using \(u(t'i-2v)=t'A_0-v(t'j+2u)\). Thus there are \(O((h+|u|)h^{o(1)})\) choices of \(t',j\), then \(h^{o(1)}\) choices of \(A_0\) and \(i\), followed by \(g\) uniquely. For \(t'j=-2u\) there are only \(h^{o(1)}\) pairs and \(O(h)\) choices of \(i\). This gives \(h^{1+1/12+o(1)}\) configurations, with two random letters. It completes the estimate for ordinary tests.

The sum of probabilities of events touching the three prescribed points in the forced experiment is consequently bounded by an arbitrarily small absolute constant by first decreasing \(\delta\) and then increasing \(h\). In particular, there is no certain forbidden event. Every variable has small load, using (3) also for events not touching the prescribed points. The [conditional local lemma](protected_sea_primitivity.md) with charges twice the event probabilities applies since each event has at most six variables. Impose first all exclusions disjoint from the three points. Prescribing the target then has probability at least \(h^{-3}\). Given this prescription and the disjoint exclusions, the remaining exclusions hold with probability bounded below by an absolute constant by the conditional local lemma and the total load estimate just proved. Dividing by the probability of those remaining exclusions given just the disjoint ones proves the claim.

## Summing the possible masks

With the retained geometric tests already imposed, avoidance of all targets now costs a factor at most
\[
     \exp\!\left(-c_2\sum_i k_i\log^2(1/\theta_i)\right)           \tag{4}
\]
by (2) and the chain rule, for some absolute \(c_2>0\). The number of words off \(S\) passing the retained tests is at most
\[
       s_t(n)\exp(O(k\mu_h))\prod_{x\in S}|{\cal A}_x|^{-1},
          \qquad {\cal A}_x=\{y:c(y)=t(x)\}.
\]
Indeed restoring the phase letters at \(S\) and imposing the omitted tests on these independent letters and the original ones has conditional probability at least \(\exp(-O(k\mu_h))\), by the ordinary geometric loads. There are at most \(h^k\) actual fillings on \(S\). Thus the number for fixed \(S\) is bounded by (4) times \(s_t(n)\exp(O(k))\).

Write \(b'\) for the number of active blocks. There are \(\lceil n/h\rceil\) blocks in all and \(b'\ge k/h\), so their number divided by \(b'\) is at most \(8N\) since \(k\ge n/(4N)\). Thus choosing the active blocks costs \(O(b'\log h)\) in the logarithm. Choosing their positive counts with sum \(k\) costs \(O(k)\), and choosing the actual positions within these blocks costs at most
\[
               \sum_{i:k_i>0} k_i\log(eh/k_i).
\]
For each active block, \(k_i\log(h/k_i)\ge\log h\), since \(1\le k_i\le\delta h<h/e\). Hence the whole cost including the fillings is at most
\[
          C\left(k+\sum_{i:k_i>0} k_i\log(1/\theta_i)\right)
\]
by (1), with an absolute \(C\). To use this when the counts vary, fix \(k,b'\), bound the sum by the number of choices of active blocks and counts times the largest resulting bound including the choices of positions, and apply the displayed estimate to the maximizing data. Once \(\delta\) is sufficiently small, (4) absorbs all of this and leaves at least \(\exp(-k)\) as a relative saving. Summing over \(b'\le k\) and \(k\ge n/(4N)\) gives a relative factor \(O(\exp(-n/(8N)))\).

The small-\(k\) bound and \(N\asymp h^2\) finish the proof on taking exponential rates and summing over the four phases. The estimate applies to unrestricted paths avoiding the boundary component because their full histories also miss it after the initial memory has been read. The possible multiplicity from the initial history is bounded at fixed height.
