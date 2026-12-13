# Maximum components of the periodic protected seas

12 December 2026

Number the rows \(1,\ldots,h\). A binary row coloring \(c(y)\) specifies the partition. An owner is available for every pair of rows of different colors. As in the [constant alphabet case](protected_sea_primitivity.md), our words have one black point per column and must pass the local tests against this whole set of owners. Write \(W=1+\lfloor(h-1)^2/4\rfloor,\ L=2W\). The boundary component \(C_c\) of the full singleton history graph is the strongly connected component containing the constant history \(1^L\).

For a binary time phase \(t(x)\) we use at column \(x\) the alphabet
\[
                      A_x=\{y:c(y)=t(x)\}.
\]
We consider the following choices in arithmetic modulo two, where \(Q(z)=z(z-1)/2\).

* For \(c(y)=y\), use any \(t(x)=u x+v\). This includes the two constant phases and the two alternating phases.
* For \(c(y)=Q(y)+w y+z\), use any \(t(x)=Q(x)+u x+v\).

Complementing both colorings preserves all statements. The proof uses no balance condition. For the optimal-board application one retains only balanced partitions.

**Theorem.** For all sufficiently large \(h\), each of these periodic alphabets has a unique maximal strongly connected component in its transfer graph sampled once per period. It is primitive. Every history in that component, and every intermediate history on its returning paths, lies in \(C_c\) upon forgetting the time phase.

More precisely, let \(p\) be the period of the time phase and let \(s_t(n)\) count admissible words starting at column one. Put \(a=(\prod_{x=1}^p |A_x|)^{1/p}\). There are numbers \(\lambda_t,\theta_t\) and positive \(b_{t,r}\) for \(0\le r<p\) such that
\[
 s_t(n)= b_{t,r}\lambda_t^n+O_h(\theta_t^n)\quad (n=r\bmod p),
 \qquad
 0<\theta_t<\lambda_t,\qquad
 a\exp(-h^{-1+o(1)})\le\lambda_t\le a .
\]
The period sampling matters for a nonconstant time phase. In the full singleton graph \(C_c\) is primitive because it contains the constant loop. In particular, a component disjoint from \(C_c\) has strictly smaller growth on each of these restricted languages than the corresponding \(\lambda_t\). This comparison concerns trajectories staying in one phase.

## The periodic anchors

The sum of \(c(y)+t(x)\) over a rectangle is even. For the quadratic terms, the alternating sum is the dot product of the two side vectors, and the linear terms have alternating sum zero. Hence the fourth point of a tilted rectangle with three black corners has the same color as the singleton in its column. If a vertical diagonal is white and the opposite pair black, the two white rows have the same color. Thus all owner tests hold. The remaining forbidden events have exactly the same three kinds of supports as in the [constant alphabet proof](protected_sea_primitivity.md). These are a hidden tilted rectangle, the four private black points of a side and diagonal comparison, and the six private black points of two tilted rectangles sharing just one point. Every support fits in \(L+1\) consecutive columns. An event asking for two black points in one column is impossible. When testing a join we always include the entire rectangle geometry in the span, even when some common points carry no prescribed letter. Thus a new test can meet a join through a common point alone. Its probability is charged to one of its prescribed letters within \(L\) of that join.

We will prescribe a periodic word using only rows one through three. First we give the elementary geometric observation which guarantees its legality. If \(|y_{x+1}-y_x|\le1\), then after the similarity \((x,y)\mapsto(x+y,x-y)\) the black points form a chain in coordinate order. Such a chain has none of the three forbidden supports.

Indeed three corners of a rectangle in a chain must have their turn at the middle point of the three. The two legs then lie along the two coordinate axes, since their dot product vanishes. The missing point \(B=(b_1,b_2)\) lies outside the chain and does not have both coordinates on the same side of the middle point. It has only one possible completion by a chain triple. To see this, suppose the middle point is \((x,y)\) with \(x>b_1,\ y<b_2\). The chain then contains \((b_1,y)\) and \((x,b_2)\). A second middle point in the opposite quadrant would be incomparable to the first. If a second middle point in this quadrant has larger first coordinate, it is incomparable to \((x,b_2)\). Interchanging the two shows the first coordinates agree. With equal first coordinates, the one of smaller height is incomparable to the other triple's point on the line of first coordinate \(b_1\). The other quadrant follows by reversing both coordinates. This excludes hidden rectangles and six-point supports.

For the mixed comparison let \(U\) be the private side vector and \(V\) the private diameter vector. The diameters are distinct, so \(V\ne\pm U\), while \(|V|=|U|\). The orthogonal projection of the diameter midpoint onto the side line is the side midpoint, by perpendicularity. Since \(|U\cdot V|<|U|^2\), both diameter endpoints project strictly between the two endpoints of the side. In a chain both must therefore lie in the coordinate box between the side endpoints. Equality of lengths forces the same pair of corners of that box by comparability, impossible.

Here are the prescribed words, with arbitrary shifts to match the time phase.

* For constant parity use row one or row two. For alternating parity use rows one and two alternately. These words have successive differences of absolute value at most one. They can also be joined on each side to a constant tail in row one. A tilted triple in any such join has black rows two, one, two on consecutive columns and completes at row three in the middle column. A turn at row two would complete outside the strip. The color of row three agrees with row one. A chord between rows one and two has nonintegral length at nonzero horizontal displacement. A horizontal black chord can give a vertical rival in the strip only from row two, with endpoints in rows one and three, again of equal colors.
* For a quadratic coloring take the first pair of consecutive rows \(a_0,a_0+1\) with different colors. We have \(a_0=1\) or \(2\). Repeat \(a_0,a_0,a_0+1,a_0+1\). All quadratic time phases are shifts of the color sequence of this word. For the joins to row one begin and end at a whole block of two \(a_0\)'s, as in the quadratic phase paths. The unit changes are separated by flat steps. A turn of a tilted triple on a graph with successive differences at most one would require consecutive changes of opposite unit signs. Chords with nonzero horizontal displacement between rows differing by one or two cannot have integral length, by factoring the difference of squares. The horizontal chords at distance two in rows two or three are absent. The other possible vertical pair has endpoints one and five from a chord of length four in row three, of equal colors.

These joins give paths to and from the constant history for every cyclic shift of each anchor. One can always follow more periods to make a join at the indicated place.

As a separate finite check, the [collar enumeration](check_periodic_collars.py) tested all five types of joined words at heights three through nine. It inspected 2,000,245 rectangle presentations, including the remote color tests on single points and vertical pairs. The argument above treats all heights.

## Forcing a block of bounded rows

Let \(N=p\lceil L/p\rceil\). Choose letters independently and uniformly from \(A_x\). The total probability of forbidden supports at a given column is at most \(h^{-1+o(1)}\) by the shape count in the [constant alphabet proof](protected_sea_primitivity.md). The count only used that each alphabet has size \(\gg h\). We claim that if a prescribed block of \(N\) columns is filled with its anchor letters, the load at any other column is at most
\[
                             h^{-1/3+o(1)}.                       \tag{1}
\]
It suffices that the anchor is legal and all its rows are bounded by an absolute constant. We count shapes up to horizontal translation. A given exterior column and the choice of its point in a support fix that translation. A support touching the anchor and the exterior uses exterior columns on just one side, by the span bound. An anchor point below means a prescribed black point in the support.

For hidden rectangles and six-point events we get \(h^{-1+o(1)}\). A tilted rectangle has \(h^{2+o(1)}\) shapes after translation, by choosing the two vertical side changes and factoring their nonzero product to find the horizontal changes. One anchor point fixes the vertical translation. Two anchor points give a bounded difference between two specified heights, leaving only \(O(h)\) choices of vertical shape and translation. With three anchor points both changes and the translation have boundedly many choices. For the six-point event first specify the row of the common corner. If a rectangle has \(k=0,1,2\) anchor points among its three private points, it has at most \(h^{2-k+o(1)}\) shapes at this common height. Three specified vertex heights determine both vertical changes, which proves the case \(k=2\). If all three private points of one rectangle are in the anchor, the common row has boundedly many choices and the shape has boundedly many choices. In either case multiplication of the two counts and summation over the common row give the stated load after charging \(O(1/h)\) for each exterior letter.

For a mixed event denote the side endpoints by \(A,B\) and the diameter endpoints by \(C,D\). Write
\[
 U=B-A,\qquad V=D-C,\qquad H=C+D-A-B .
\]
Then \(U\cdot H=0,\ |U|=|V|,\ H\ne0,\ V\ne\pm U,\ U_x\ne0\). A single anchor point fixes vertical translation in the previous count and costs \(h^{-1+o(1)}\).

If both side endpoints are anchored, \(U_y\) is bounded. When it vanishes the two diameter endpoints have columns between those of the side, so the support is either wholly in the anchor or impossible. For \(U_y\ne0\), perpendicularity gives \(0<|U_x|=O(h)\) and \(O(h/|U_x|)\) choices of the nonzero \(H_x\), each fixing \(H_y\). For each \(U\) there are \(h^{o(1)}\) choices for \(V\) by the sum of two squares bound. This gives \(h^{1+o(1)}\) shapes. If both diameter endpoints are anchored, the common pair of the rectangles has the same low midpoint. Its height difference is \(U_y\), which must again be bounded since both heights are positive. In the case \(U_y=0\), now \(V_y\ne0\) is bounded and \((U_x-V_x)(U_x+V_x)=V_y^2\) leaves only boundedly many choices of \(U,V\), with \(O(h)\) choices of \(H\). Thus either type of two anchors on one chord costs \(h^{-1+o(1)}\) with two free points.

If both diameter endpoints and one side endpoint are anchored then \(H_y\) is also bounded. The preceding bounds give \(O(1)\) shapes. If both side endpoints and one diameter endpoint are anchored, put \(x=|U_x|\). We have
\[
 |H_y|\le |V_y|+O(1),\qquad
 |H_x|\ll (|V_y|+1)/x=O(1)
\]
since \(|V|\le x+O(1)\). For one diameter endpoint to lie outside the anchor we need \(|H_x|+|V_x|\ge x+2\). Thus \(|V_x|\ge x-O(1)\), giving \(|V_y|\ll\sqrt x\) by equality of the lengths. For large \(x\), this forces \(H_x=0\), impossible by \(U_y\ne0\) and perpendicularity. Bounded \(x\) gives boundedly many shapes here too. This treats three anchor points.

### One point of each chord in the anchor

This case needs a new estimate because the two prescribed rows may differ. Let the side go from \((0,r)\) to \((u,a_0)\) and the diameter from \((X,r+\delta)\) to \((X+v,a_0+\ell)\). Both \(a_0,\ell\) are bounded. Set \(m=a_0-r,\ s=\delta-\ell\). Then
\[
 u(2X+v-u)=-m(s+2\ell),\qquad
 v^2-u^2=s(2m-s).                                             \tag{2}
\]
Here \(u\ne0\), and \(s+2\ell=H_y\ne0\) since \(H\ne0\). When \(m=0\) we have \(s\ne0\) by \(V\ne\pm U\), and factoring \(u^2-v^2=s^2\) gives \(h^{1+o(1)}\) choices. When \(s=0\) and \(m\ne0\), we have \(\ell\ne0,\ v=\pm u,\ u\mid2m\ell\), with the same bound. In both cases (2) fixes \(X\).

Now let \(m,s\ne0\), \(g=(|u|,|m|)\), \(i=|u|/g,\ j=m/g\). Thus \(i\mid s+2\ell\). Suppose first \(\ell\ne0\).

* If \(g\le h^{1/3}\), fix \(s,i,g\). There are at most \(h^{o(1)}\) choices of \(i\) given \(s\). We have \(v^2\equiv u^2\bmod |s|\) with \((|s|,u)\le 2|\ell|g\). For any positive integer \(b\) the number of roots of \(v^2\equiv u^2\bmod b\) is at most \(4^{\omega(b)}(b,u)\). Indeed at a prime power \(\pi^k\) with \(2v_\pi(u)\ge k\) there are \(\pi^{\lfloor k/2\rfloor}\) roots. Otherwise remove the common power of \(\pi\), use at most four square roots of a unit square, and allow \(\pi^{v_\pi(u)}\) lifts. Also \(\big||v|-|u|\big|\ll h\) by (2). Thus there are \(O(h^{o(1)}g(1+h/|s|))\) choices of \(v\), and each gives \(m,X\) once the sign of \(u\) is fixed. Summing over \(g\) and \(0<|s|\ll h\) costs \(h^{5/3+o(1)}\).
* If \(g>h^{1/3}\), fix \(s,i,j\), with \(|j|\ll h^{2/3}\). Put \(D_0=i^2+j^2\). Equation (2) gives
\[
            (D_0g-js)^2-D_0v^2=-i^2s^2 .
\]
There are \(h^{o(1)}\) solutions per choice by the elementary norm count below. All quantities have polynomial size since \(i\mid s+2\ell\) and \(g\le |m|\). The total is again \(h^{5/3+o(1)}\).

For the norm count, \(A^2-D_0B^2=N_0\ne0\) in such a polynomial box has \(h^{o(1)}\) solutions for positive \(D_0\). If \(D_0\) is square factor the left side. Otherwise move its square part into \(B\) and write the resulting coefficient as the squarefree \(d>1\). Remove the gcd of the two variables in \(h^{o(1)}\) ways to obtain \(x^2-dy^2=n\) with coprime \(x,y\). The residue \(x/y\bmod |n|\) is defined and is a root of \(d\), with just one class at modulus one. At a prime dividing \(d\) the modulus can have exponent at most one, and the other prime powers give at most four roots each. Thus \(h^{o(1)}\) classes suffice. For two solutions in one class the quotient of the corresponding \(x+y\sqrt d\)'s belongs to \(\mathbb Z[\sqrt d]\) and has norm one, by multiplying numerator and denominator by the conjugate and using the congruence. Distinct absolute values differ by a factor greater than two, since a positive norm-one unit \(t>1\) has integral \((t+t^{-1})/2\ge2\). Each absolute value is bounded above and below by powers of \(h\), using the nonzero norm. This allows \(O(\log h)\) solutions per class.

For \(\ell=0\) use the [equal-height argument](protected_sea_primitivity.md) with one extra case. If \(s=2m\), the two free heights \(a_0-m,a_0+m\) are positive, forcing \(m\) bounded. Then \(u\mid ms\) bounds the whole shape. Otherwise put \(z=|v|-|u|\ne0\). When \(i\le\sqrt h\), choose \(m,g\mid m,i\), then \(v,m-s\) by the representations of \(u^2+m^2\) as two squares. This costs \(h^{3/2+o(1)}\). For larger \(i\) write \(i=dt^2\) with \(d\) squarefree. We have \(i\mid s\), hence \(i\mid v^2\) and \(dt\mid z\). Now \(g\mid z^2+s^2\) by (2). Thus \(i,s,z\) give \(h^{o(1)}\) possibilities, including the signs. Since \(0<|z|\ll h\), the count is
\[
 h^{2+o(1)} \sum_{dt^2>\sqrt h}\frac1{d^2 t^3}
       \ll h^{3/2+o(1)}
\]
by splitting at \(t=h^{1/4}\). This finishes the crossed count. Its worst bound \(h^{5/3+o(1)}\) times \(O(h^{-2})\) for the two free letters proves (1).

## The maximum component in a fixed phase

Choose an upper bound \(\mu_h=h^{-1+o(1)}\) for the load per variable of the ordinary geometric events, uniformly in these phases and in finite word lengths. We use the conditional local lemma in the [constant alphabet proof](protected_sea_primitivity.md). Assigning each event twice its probability works for large \(h\), since each uses at most six variables with vanishing loads. Thus
\[
 s_t(n)\ge \left(\prod_{x=1}^n|A_x|\right)\exp(-O(n\mu_h)).
\]
In the transfer sampled every \(p\) columns take states to be legal length-\(L\) histories at a fixed clock residue and count all possible paths of \(p\) steps in each matrix entry. Its radius is \(\lambda_t^p\) by finite-state path counting. Every recurrent state is accessible from the empty history at the sampled times, since we can restrict a left-infinite returning path to the indicated number of columns. Shifting the clock makes no difference to \(\lambda_t\), by cyclic permutation of the rectangular one-step matrices.

Test disjoint successive blocks of length \(N\) for exact equality to the prescribed anchor. Conditional on legality and earlier failures the probability of success is bounded below by a positive number depending only on \(h\). Indeed first impose the earlier failures and just the geometric tests with all prescribed letters outside the current block. Prescribe its letters at cost at most \(h^N\) in reciprocal probability. In this experiment the earlier anchor events each have probability at most \((3/h)^N\) before conditioning, and each exterior variable belongs to at most one. Give each such event charge \((3/h)^{N/2}\) and each geometric event twice its new probability. By (1) the neighbor products exceed \(1/2\) for geometric events and are at least \(\exp(-N h^{-1/3+o(1)})\) for the earlier anchor events. These satisfy the local lemma conditions. It therefore costs at most \(\exp(O(N))\) in reciprocal probability to impose all remaining geometric tests, since these can touch only \(O(N)\) exterior sites. Dividing by the probability of full legality under the exterior conditions can only increase the resulting lower bound. This proves the claim.

Consequently avoiding the anchor at all sampled tests gives a strict exponential loss. Each component omitting the history at the end of the anchor has smaller spectral radius. This anchor history has a loop of one sampled step, so its component is primitive. Perron theory gives the asserted equivalent on each time residue, with positive coefficients since the anchor has continuations of every length. The explicit joins show that this whole maximum component and intermediate histories on its returning paths lie in \(C_c\). This proves the theorem.

## A stronger bound outside the boundary component

We can make the loss outside \(C_c\) larger than the bound from forcing an exact anchor. We test whether the given block can be joined to the anchor, allowing completely free protected buffers. There is a quantity \(D_h=h^{1+o(1)}\), uniform for these phases, such that for any finite interval of length \(n\), the number of legal phase words on that interval whose full length-\(L\) histories all miss \(C_c\) is at most
\[
                 \exp(D_h)\lambda_t^n
                 \exp\!\left(-n\exp(-D_h)\right).                  \tag{3}
\]

First the total number of legal phase words on any such interval is at most
\[
                       \exp(O(N\mu_h+p\log h))\lambda_t^n .          \tag{4}
\]
For lengths divisible by \(p\), concatenate any number of independent copies, conditioning on their individual legalities. Only tests touching a join remain. The sum of their probabilities per join is \(O(L\mu_h)\) since the supports have span at most \(L\). By the conditional local lemma, imposing them costs at most \(\exp(O(L\mu_h))\) per join in reciprocal probability. Taking the exponential rate proves (4) for multiples of \(p\), and dropping at most \(p-1\) terminal letters proves it in general.

For a block of \(N\) columns let \(A\) be the following event determined by its letters. There is a legal extension of the block by a protected buffer of length \(N\) and then the prescribed anchor of length \(N\) on each side. The extension is tested just on the resulting word, with the clock continued in both directions. On \(A\) all full histories inside the block lie in \(C_c\). Indeed both anchors are joined to the boundary and \(N\ge L\) ensures that no support sees across an anchor.

Take disjoint successive test blocks and independently mark each by a coin with success probability \(\epsilon_h=\exp(-C N\mu_h-1)\), where \(C\) is a sufficiently large absolute constant. We may enlarge \(\mu_h\) to be at least \(1/h\). For each earlier test impose avoidance of the event that its coin succeeds and its block has property \(A\). We claim that conditional on all these avoidances and on legality of the original word, the next test has both a successful coin and \(A\) with probability at least \(\exp(-O(N\mu_h))\).

To prove the claim, add two independent private buffers with independent uniform letters in the continued phase, and prescribe their outer anchors. Impose legality of each buffer together with its own outer anchor. These conditions involve no original variable and have positive probability by the local lemma and (1). We keep all original tests and earlier marked avoidances as conditioning events. The only remaining tests needed for \(A\) have geometry meeting both the current block and an adjacent buffer. They see no prescribed anchor points by the span bound. The new tests need only check the private extension of this block, so they do not involve any earlier block of the original word.

Give an earlier marked event charge \(2\epsilon_h^{1/2}\), and all geometric events twice their probabilities in this experiment. An original letter has geometric load at most \(2\mu_h\) after adding the crossing tests. A private letter has load \(h^{-1/3+o(1)}\) by (1), applied to its own buffer and the adjoining free block. Earlier marked events are disjoint in their variable sets and use only original letters and their coins. Their neighbor products are therefore at least \(\exp(-O(N\mu_h))\), which suffices by the choice of \(C\). At geometric events the product exceeds \(1/2\) for large \(h\), since each variable meets at most one marked test. This verifies the conditional local lemma. Imposing the crossing tests costs at most \(\exp(O(N\mu_h))\) in reciprocal probability. Whenever these tests succeed the original block has \(A\). The next coin is independent, proving the claim.

A word with no full history in \(C_c\) fails every marked test. Thus the fraction of such words under the legal uniform phase law is at most
\[
                   (1-\exp(-O(N\mu_h)))^{\lfloor n/N\rfloor}.
\]
Combining with (4), absorbing \(N\) into the exponent and using \(N\mu_h=h^{1+o(1)}\), gives (3). The gain comes from conditioning the private buffers on their own anchored ends. One pays only for crossing geometric tests in the ordinary alphabet.

## A necessary frequency of phase changes

Fix the row coloring, write \(\mathcal F\) for its four time phases, and put \(\lambda=\max_{t\in\mathcal F}\lambda_t\). Consider unrestricted singleton words with no full history in \(C_c\). Split such a word into the least possible number of consecutive nonempty intervals, on each of which it agrees in color with some \(t\in\mathcal F\). Every one-letter interval admits such a phase.

There is \(\eta_h=\exp(-h^{1+o(1)})>0\) such that the words requiring at most \(\eta_h n\) intervals have exponential growth strictly less than \(\lambda\). Indeed fix \(k\) intervals and ignore the tests across their joins. Equation (3) bounds their total number by
\[
         \binom{n-1}{k-1}4^k e^{kD_h}\lambda^n
                           \exp(-n\exp(-D_h)).
\]
With \(\eta_h=\exp(-3D_h)\), the binomial estimate \(\binom{n}{k}\le(en/k)^k\) gives the result after summing over \(k\le\eta_h n\).

In particular, for any competing full singleton component of rate at least \(\lambda\), words on its paths with at most this many intervals have exponentially small relative frequency. The boundary component itself has rate at least \(\lambda\) by the theorem. This rules out competitors sustained by arbitrarily infrequent changes of protected phase at a fixed height. It leaves the possibility of a competitor whose typical paths change phase more often.
