# Local stability for the unrestricted parity sea

12 December 2026

Let \(c_h(y)\in\{0,1\}\) be the colors of the rows, agreeing with \(y\bmod2\) off an exceptional set \(E_h\) of size \(o(h)\). Use the cut with every pair of different colors available as a remote owner. An interval of singleton columns is a word of black rows \(y_x\) in \(\{1,\ldots,h\}\). We test rectangles inside the interval and retain the tests against remote owners. Call the four binary words \(x\mapsto ax+b\bmod2\) the linear phases.

**Theorem.** For every fixed \(\delta>0\) there is \(c_\delta>0\) such that for all sufficiently large \(h\), the number of legal words on \(h\) columns with \((y_x\bmod2)_x\) differing from every linear phase at more than \(\delta h\) places is at most
\[
                         (h/2)^h e^{-c_\delta h}.                \tag{1}
\]
The assertion also holds for \((c_h(y_x))_x\) in place of \((y_x\bmod2)_x\). In addition for every fixed \(K>0\) the total number of legal words on \(\ell\) columns satisfies
\[
                 \log \#\{\text{words}\}\le\ell\log(h/2)+o(h)
                      \qquad(0\le\ell\le Kh),                    \tag{1a}
\]
uniformly in \(\ell\). The constants for (1) are independent of the sequence of cuts once \(h\) is sufficiently large for that sequence.

The proof uses vertical rivals to reduce to the sixteen binary patterns of period dividing four. Three-black tilted rectangles exclude the twelve nonlinear ones at exponential cost. The height and width in (1) are equal. Only the local tests and the availability of remote owners enter, so the bound applies to subwords of a longer singleton trajectory.

## A graph of vertical rivals

Put \(N=h^2\). In each residue of the column modulo four write the column as \(4X+r\). We work in the coordinates \((X,y)\) of that residue, a rectangular grid of width \(h/4+O(1)\) and height \(h\). Only differences of \(X\) matter. For a small fixed \(\epsilon>0\), take the following list of shifts.
\[
 \begin{gathered}
 R\ \text{dyadic},\qquad h^{1/20}\le R\le h^{1/10},\\
 3R\le i<4R,\quad R\le j<2R,\quad i\ {\rm odd},\quad j\ {\rm even},
                         \quad (i,j)=1,\\
 A=ij/2,\quad B=i^2-j^2,\qquad
             s=m(\pm A,B),\qquad 1\le m\le\epsilon h/R^2,\quad m\ {\rm odd}.
 \end{gathered}                                                   \tag{2}
\]
For each shift join points separated by \(s\) when the other diameter is in the strip and avoids the exceptional rows at both ends. In physical coordinates the displacement is \((\pm2ijm,Bm)\) with length \((i^2+j^2)m\). The vertical endpoints at the common middle column have heights \(y-j^2m\) and \(y+i^2m\), of opposite parities. If the two endpoints are unexceptional they have different colors. The vertical pair has a remote owner giving an axis rectangle with the same presentation as the tilted one, regardless of which vertical endpoints are black. Thus the two prescribed black points are forbidden. For a fixed shift all such edges except \(O(h|E_h|)=o(N)\) between points with rows at distance at least \(20\epsilon h\) from the ends are present. Indeed at each starting column every exceptional row rules out at most two translates. The shifts are distinct, since \(m\) is the gcd of the two physical displacements and the hypotenuse and vertical displacement then determine \(i,j\). The positive second coordinate avoids counting the reverse orientation.

We record a property of the directions in a single dyadic range. There are \(\gg R^4\) ordered pairs of directions \((A_1,B_1),(A_2,B_2)\) of (2) before choosing the horizontal signs, such that
\[
           (A_1,A_2)=(B_1,B_2)=1,\qquad
                      A_1\ {\rm odd},\quad A_2\ {\rm even}.       \tag{3}
\]
To see this prescribe \(j_1=2\bmod4,\ j_2=0\bmod4\), and both \(i\)'s odd. At any odd prime \(\ell\) we exclude a common divisor of either pair \(i,j\), a common divisor of both horizontal components or one of both vertical components. These exclusions occupy \(O(1/\ell^2)\) of the four-coordinate residue space. For the vertical condition use the two lines \(i=\pm j\bmod\ell\), and for the horizontal condition the lines \(i=0\) or \(j=0\). The remaining fraction is positive even at the small primes. For instance \((i_1,j_1,i_2,j_2)=(1,1,1,0)\bmod\ell\) works. The Chinese remainder theorem for any fixed initial segment of primes therefore gives a positive proportion bounded below independently of the cutoff, once \(R\) is large enough for that cutoff.

For the tail there is no need to test primes above \(6R\) since the factors are \(i,j,i-j,i+j\). For each \(\ell\le6R\) a fixed residue has \(O(R/\ell)\) representatives in a coordinate interval, so the total excluded by primes above a sufficiently large fixed cutoff is as small a proportion as desired by summing \(O(1/\ell^2)\). This proves (3). In particular each range of (2) has \(\gg R^2\) directions.

## Stability of large sets with few edges

We claim that for every \(\tau>0\) we can fix \(\epsilon,\eta,\gamma>0\) so that the following holds for large \(h\). Let \(D\) be a set of cells with induced maximum degree at most \(\gamma h\log h\) in the graph of (2). If
\[
                             |D|\ge (1/2-\eta)N ,
\]
then some time mask \(t\) of period dividing four satisfies
\[
                    |\{(x,y)\in D:y\ne t(x)\bmod2\}|
                               \le \tau N .                      \tag{4}
\]
We choose \(\epsilon\) small depending on \(\tau\), then \(\eta\) small depending on these, and finally \(\gamma\) small depending on the preceding choices. The constants in the \(O\) estimates below are absolute.

Call a shift good if at most \(\eta N\) of its edges have both ends in \(D\), adding over the four column residues. The number of bad shifts is \(O(\gamma h\log h/\eta)\). By (3) the shifts restricted to \(1\le m\le\eta h/R^2\) number \(\gg\eta h\log h\). Take \(\eta<\epsilon\) and \(\gamma\) sufficiently small. We have at least one good shift of this smaller size.

For every rectangle \(E\) of grid cells in one residue, compare \(D\) with its translate by this small shift. All but \(O(\eta N)\) points of \(E\) have the translated point still in \(E\) and the required vertical diameter in the strip off exceptional rows. Indeed the shift and the heights needed for that diameter are \(O(\eta h)\). The number of double occupancies is at most \(\eta N\), so
\[
                     |D\cap E|\le |E|/2+O(\eta N).
\]
The complement of \(E\) in the four grids is a union of boundedly many disjoint rectangles. The lower bound for \(|D|\) gives the reverse inequality with the same order of error. Thus every such rectangle has half density up to additive \(O(\eta N)\), uniformly over its dimensions.

Define \(f(X,y)=(-1)^y(2{\bf1}_D(X,y)-1)\) on each residue grid. For any good shift from the full range (2), on any rectangle \(E\) with \(E,E+s\) in the grid and at row distance at least \(20\epsilon h\) from the ends, we have
\[
             \#\{z\in E:f(z+s)\ne f(z)\}=O(\eta N).              \tag{5}
\]
Indeed \(Bm\) is odd. Disagreements are exactly double occupancies and double vacancies of \(D\). The former are few by goodness and the \(o(N)\) edge deletions for this shift. The latter are few by applying the two-sided half-density estimate on \(E\) and \(E+s\).

It remains to see why (5) gives control on a whole residue grid. Call a direction \((A,B)\) useful if, for each sign in (2), at least \(99/100\) of the odd multipliers are good. In at least one dyadic range we can find two useful directions satisfying (3). Otherwise (3) would require \(\gg R^2\) directions to be nonuseful in every range, since one direction occurs in only \(O(R^2)\) pairs. This costs \(\gg\epsilon h\) bad shifts per range, contradicting the total bound for \(\gamma\) sufficiently small.

Fix these two directions. Put \(M=\lfloor\epsilon h/R^2\rfloor\). At either sign of either direction, every even multiplier of magnitude at most \(M/3\) is a difference of two good positive odd multipliers. Indeed at least a fixed positive proportion of the list of odd numbers remains in range after the shift, and fewer than \(2/100\) of the original list can be lost through two goodness tests. Every odd multiplier of magnitude at most \(M/8\) is a sum of at most three signed good multipliers, by first subtracting a good odd one of size at most \(M/8\). Estimate (5) is available also for the negatives, by translation.

Every integer vector of sup norm at most \(\epsilon h/1000\) can now be made by at most thirty signed good shifts. First correct the two parities by at most two unit multiples of \((A_1,B_1),(A_2,B_2)\), since their residues are independent modulo two. The remaining coordinates are even and of magnitude at most \(\epsilon h/500\) for large \(h\). For a horizontal coordinate \(2a\) write
\[
                   a=u A_1+v A_2,\qquad |u|\le A_2,\qquad
                   |v|\le |a|/A_2+A_1 .
\]
This is possible by (3). Both multipliers are at most \(M/8\), since the components in (2) are between \(R^2\) and \(16R^2\) and \(R^4=o(h)\). Subtracting the two signs of one direction gives \(2uA_1\) horizontally. Similarly obtain \(2vA_2\). For the vertical coordinate add the two signs and use the coprime vertical components. The two parity corrections and these eight multiples each cost at most three good shifts. Intermediate positions stay within \(600\epsilon h\) of the initial point.

Remove a margin \(\lceil1000\epsilon h\rceil\) in both coordinates of each grid. Choose \(\epsilon\) small enough that the remaining interior rectangles have size \(\gg N\). Any displacement between two interior points can be split into \(O(1/\epsilon)\) horizontal and vertical pieces of sup norm at most \(\epsilon h/1000\), proceeding monotonically in each coordinate. The split depends only on the displacement. The construction just given realizes each piece without leaving the range of (5). For a fixed displacement the allowed starting points are a rectangle, and their translates along the path are rectangles too. By (5) the number of disagreements under this displacement is \(O(\eta N/\epsilon)\). Summing over the \(O(N)\) possible displacements bounds the number of ordered pairs of interior points with different signs of \(f\) by \(O(\eta N^2/\epsilon)\). Thus \(f\) is constant on each interior up to \(O(\eta N/\epsilon)\) points. Restoring the margins adds \(O(\epsilon N)\) points. The two possible signs give the two parity choices on each residue grid, proving (4) by our choices of \(\epsilon,\eta\).


## Counting singleton transversals

Apply the following deletion algorithm to the graph on \(\ell h\) cells, first with \(0\le\ell\le Kh\), where \(K\) is fixed. Each legal word gives an independent set \(P\) with one point in each column. While the remaining maximum degree is greater than \(\gamma h\log h\), select a vertex of largest degree, breaking ties deterministically. When this vertex belongs to \(P\), record it and remove it with its neighbors. Otherwise just remove the selected vertex. At the end we have a set \(S\) of recorded points and a remaining set \(D\). Then
\[
          P\subseteq S\cup D,\quad S\subseteq P,\qquad
          s=|S|\le\ell/(\gamma\log h).
\]
No unrecorded point of \(P\) was removed. The set \(S\) determines \(D\), since every test before stopping can be answered by membership in \(S\). There are at most \(\binom{\ell}{s}h^s\) choices of \(S\) of size \(s\). The binomial factor is \(\exp(o(h))\) uniformly for the stated range, with \(K,\gamma\) fixed. The \(h^s\) factor must be kept.

For \(D\) on \(\ell\) columns the small-shift argument above gives
\[
                           |D|\le \ell h/2+O_K(\eta h^2).
\]
Indeed the number of edges in \(D\) is at most \(\gamma K h^3\log h/2\), so for sufficiently small \(\gamma\) there is still a shift with \(m\le\eta h/R^2\) and at most \(\eta h^2\) double occupancies on its edges. The defective boundary and exceptional-row deletions cost \(O_K(\eta h^2)\) even if the width is very short. Applying the upper estimate on each of the four full grids suffices.

For \(m'=\ell-s>0\), the product of the column sizes of \(D\) over the unrecorded columns is at most \((|D|/m')^{m'}\). Thus
\[
 h^s\left(\frac{|D|}{m'}\right)^{m'}
 \le (h/2)^\ell\,2^s\left(1+\frac{s+O_K(\eta h)}{m'}\right)^{m'}
 \le (h/2)^\ell\exp(O_K(\eta h+s)).
\]
The same bound for zero remaining columns is immediate. Summing over \(s\) and letting \(\eta\) be arbitrarily small proves (1a). Here \(\gamma\) is fixed after \(\eta\) and before taking \(h\) large.

We return to \(\ell=h\), now with the constants of (4). If \(|D|<(1/2-\eta)N\), the same calculation with
\[
          2|D|/(h m')\le1+(s-2\eta h)/m'
\]
bounds the contribution by \((h/2)^h\exp(-2\eta h+o(h))\). Otherwise choose the mask \(t\) of (4) deterministically from \(D\). The number of points in \(D\) which are exceptional or whose row parity disagrees with \(t\) is at most \(2\tau N\). Fix any sufficiently small constant \(\alpha>0\), to be chosen before \(\tau\). All words with more than \(\alpha h\) letters of either of these kinds together have at least \(k=\lceil\alpha h/2\rceil\) such points in unrecorded columns. Choose those \(k\) columns in at most \(2^h\) ways. Their combined number of letter choices is at most \((2\tau N/k)^k\), by the arithmetic-geometric mean inequality. For all other unrecorded columns use at most \(h^{h-s-k}\) choices. After counting the records and summing over \(s\), this case costs at most
\[
                   (h/2)^h\,4^h e^{o(h)}(4\tau/\alpha)^k .
\]
Taking \(\tau\) sufficiently small gives an exponential saving. All remaining words agree with their assigned mask in both row parity and row color outside at most \(\alpha h\) positions.

## Nonlinear masks

Consider a binary pattern \(t\) of period dividing four that is not linear. It is nonconstant and nonalternating, so around the cycle it has a run of length at least two preceded by the opposite value. In particular
\[
                       t(r+1)=t(r+2)\ne t(r)
\]
for some residue \(r\bmod4\). Fix an actual binary word \(u\) of row colors at Hamming distance at most \(\alpha h\) from \(t\). Take independent uniform rows of color \(u(x)\) at the columns. Each alphabet has size \(h/2+o(h)\).

Choose a vertex \((x,y)\) and perpendicular legs \((g,g),(l,-l)\) as follows.
\[
 \begin{split}
   & h/4\le x\le h/2,\quad x\equiv r\pmod4,\qquad
                       h/3\le y\le2h/3,\quad y\equiv t(r)\pmod2,\\
   & h/32\le g\le h/16,\qquad h/8\le l\le3h/16,\qquad
                          g\equiv l\equiv1\pmod4 .
 \end{split}                                                     \tag{6}
\]
The four columns \(x,x+g,x+l,x+g+l\) are distinct and the whole rectangle fits in the square. Require agreement with \(t\) on all four columns and exclude exceptional rows at all four vertices. At most \(O(\alpha h^4)+o(h^4)\) choices are lost, by fixing \(g,l\) and then bounding the discarded \(x\)'s and \(y\)'s. For all small enough \(\alpha\), at least \(c_0h^4\) choices remain with \(c_0>0\) absolute.

The starting vertex and the two ends of the legs have the prescribed colors. The fourth row \(y+g-l\) has color \(t(r)\), whereas the actual singleton at \(x+g+l\) has color \(t(r+2)\). Thus the fourth point is white and has an alternative presentation via the owner of these two rows. The event prescribing the first three black points is forbidden. All these triples are distinct, since the right angle and the two leg lengths identify the parameters.

We show that avoiding all the triples has probability at most \(\exp(-c_1 h)\), with an absolute \(c_1>0\). Give each triple its own independent Bernoulli mark of probability \(\zeta>0\), a small absolute constant, and test only for a prescribed triple with its mark present. This relaxes avoidance. At any letter variable the sum of the marked-event probabilities is \(O(\zeta)\), since at most \(O(h^3)\) triples use the column and each event has probability \(O(\zeta h^{-3})\). Each mark is used just once.

Order the marked events arbitrarily. We claim the conditional probability of each event given avoidance of the earlier ones is at least \(\zeta/(2h^3)\). First impose only earlier avoidances whose letter variables are disjoint from the three prescribed ones. Prescribe the new three letters and the mark, at conditional probability at least \(\zeta h^{-3}\). Under this prescription and before imposing any avoidances, the sum of probabilities of earlier marked events touching the three letters is \(O(\zeta)\). Indeed a single shared point leaves \(O(h^2)\) choices for a triple by choosing its role and \(g,l\). With two shared points there are \(O(h)\) choices since a specified leg fixes one parameter, and two specified leg ends determine both displacements. With three shared points there is no distinct compatible triple. Each remaining random letter has maximum point mass \(O(1/h)\).

On the remaining independent variables every earlier marked event involves at most four variables, and the sum of probabilities at any variable is still \(O(\zeta)\). Assigning twice the probabilities as charges satisfies the [conditional local lemma](protected_sea_primitivity.md) for sufficiently small \(\zeta\), since the product of one minus the charges of the neighbors is then greater than \(1/2\). Its conditional avoidance bound for the earlier events touching the three letters, given the disjoint avoidances, is at least \(1/2\) by their total charge. Dividing by the probability of those same avoidances without the prescription can only increase the resulting lower bound for the new event. This proves the claim. The chain rule over at least \(c_0 h^4\) events now gives the desired estimate with \(c_1=c_0\zeta/2\).

For fixed \(u\) the product of the alphabet sizes is at most \((h/2)^h\exp(o(h))\). There are at most \(16\exp(H(\alpha)h+o(h))\) possibilities for \(u\), where \(H\) is binary entropy with natural logarithms. Choose \(\alpha<\delta\) small enough for (6) and \(H(\alpha)<c_1/2\), then choose \(\tau\) and the graph constants as above. The nonlinear masks now contribute an exponentially small fraction on the scale \((h/2)^h\). The remaining words agree with a linear phase in both row parity and row color except at most \(\alpha h\) positions. This proves (1) and the row-color version.
