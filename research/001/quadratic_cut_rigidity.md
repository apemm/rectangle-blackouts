# Only partitions close to a quadratic coloring can lead

Use labeled grids, height \(h\), and the full list of remote owners of a balanced cut \(\pi\). Let \(\rho_\pi\) be the largest exponential rate of its unrestricted singleton graph. Write \(Q(y)=y(y-1)/2\). Define
\[
 d_Q(\pi)=\min_{w,z\in\{0,1\}}
          \#\{y\le h:c_\pi(y)\ne Q(y)+wy+z\bmod 2\},
\]
where \(c_\pi\) is either binary coloring representing the cut. The distance is independent of the choice. Put \(R=\log^4 h/h\).

**Theorem.** For every fixed \(\delta>0\) and all sufficiently large heights, every cut with \(d_Q(\pi)\ge\delta h\) has singleton rate below the largest boundary-component rate by a factor at most \(\exp(-cR)\), with \(c>0\) absolute. In particular the fraction of optimal boards whose partition has \(d_Q(\pi)\ge\delta h\) is \(O_h(\exp(-c'Rm))\) as \(m\to\infty\) for some \(c'>0\). Along every sequence of maximizing cuts, the distance from a quadratic coloring is \(o(h)\).

Furthermore, writing \(a_h(m)\) for the total optimum count,
\[
 \lim_{h\to\infty}\frac{2}{h}\liminf_{m\to\infty}a_h(m)^{1/m}
 =
 \lim_{h\to\infty}\frac{2}{h}\limsup_{m\to\infty}a_h(m)^{1/m}
 =1 .                                                           \tag{1}
\]
The result does not assume the same leading pole in every residue. It identifies a neighborhood of cuts in which the remaining comparison must take place.

## The structural alternative

We first prove the following statement. If \(h\to\infty\) and the number of legal singleton words on **\(h\) consecutive columns** is at least
\[
                            (h/2)^h\exp(-o(h)),                  \tag{2}
\]
then \(c_\pi\) differs from one of the six balanced periodic patterns on four residues on \(o(h)\) rows. Here “balanced” refers to two zeros and two ones in a whole period. There are two parity patterns and four quadratic patterns. A truncated pattern need not itself be balanced.

The proof will use a time mask \(t(x)\), without any periodicity assumption, and the matrix
\[
                     A(x,y)={\bf1}_{\{t(x)=c_\pi(y)\}} .
\]
First we obtain a mask for which **only \(o(h^4)\)** squares or rectangles with legs \((g,g),(l,-l)\) have exactly three ones in \(A\). Both multipliers are signed nonzero integers, and the four vertices must lie in the grid. We then amplify a count of violations of any one fixed shape to a whole family. This step lets us use even the diamonds with two equal abscissas, where the two points in one column could never both occur in a singleton word.

### Obtaining the mask

Use the [container estimate](arbitrary_cut_containers.md) for the four-point tests consisting of a black tilted triple and a replacement of the opposite color. We recall precisely the input. Legal words are covered by records of \(s=o(h)\) prescribed points in distinct columns, each leaving a set \(D\) of options for the other letters, determined by the record. At size \(s\) the records cost at most \(h^s\exp(o(h))\). All sets \(D\) have size at most \(h^2/2+o(h^2)\). Whenever \(|D|=h^2/2+o(h^2)\), some mask has \(|D\triangle\{A=1\}|=o(h^2)\). These conclusions hold along arbitrary sequences of balanced cuts.

By (2) select a record with at least \((h/2)^{h-s}\exp(-o(h))\) legal extensions, using \(2^s=\exp(o(h))\) and summing over at most \(h+1\) sizes. The arithmetic-geometric mean bound on its remaining column sizes gives \(|D|\ge h^2/2-o(h^2)\), hence the mask. Moreover we can find an actual word of **row colors** \(u(x)\) with at least \((h/2)^{h-s}\exp(-o(h))\) legal extensions of this same record having exactly those colors. To see this, there are \(o(h^2)\) points of \(D\) outside the mask. For each fixed \(\alpha>0\) the cost of choosing at least \(\alpha h\) such points in the free columns is bounded by choosing \(\lfloor\alpha h\rfloor\) columns and using the arithmetic-geometric mean there, and allowing all \(h\) rows elsewhere. Relative to \((h/2)^{h-s}\) this is at most \(4^h o(1)^{\lfloor\alpha h\rfloor}\). The records have only \(o(h)\) further letters. Taking \(\alpha\) to zero sufficiently slowly, all but a negligible share of the extensions are covered by \(\exp(o(h))\) binary words within \(o(h)\) changes of the mask. Choose a largest class. We use only the \(h-s\) free variables in the next argument. No estimate on \(s\log h\) is needed.

Use \(t=u\). If at least \(\xi h^4\) rectangles of the indicated slopes had exactly three ones along a subsequence for some \(\xi>0\), discard all rectangles meeting a record column and those with repeated columns. At each specified column there are \(O(h^3)\) such configurations, by choosing a role, a height and the two multipliers. Repeated columns require \(|g|=|l|\), and cost \(O(h^3)\) configurations in total. Thus \(\gg_\xi h^4\) distinct forbidden triples remain. Each triple determines its rectangle, with bounded orientation multiplicity. The fourth vertex has the wrong color in its column, so its actual singleton and a remote owner give the competing presentation.

Under independent uniform rows of the prescribed colors on the free sites, avoiding those triples costs \(\exp(-\Omega_\xi(h))\). Indeed, independently mark each triple with probability \(\zeta\), a small absolute constant, and require avoidance only of marked triples. At a site the event load is \(O(\zeta)\). After pinning a triple, an earlier compatible triple with one point pinned has \(O(h^2)\) choices and with two has \(O(h)\) choices, since a leg gives one multiplier and two leg ends fix both. No earlier distinct triple is fully prescribed. The same conditional local lemma argument as in [the nonlinear mask calculation](parity_local_stability.md#nonlinear-masks) gives conditional probability at least \(\zeta/(2h^3)\) for each new marked triple after avoiding the earlier ones. This proves the cost. The product of free alphabet sizes is \((h/2)^{h-s}\exp(O(1))\), a contradiction. Thus the exceptional rectangle count is \(o(h^4)\).

### From typical shapes to every fixed shape

In the coordinates \(U=x+y,\ V=x-y\) the grid is a diamond restricted to \(U\equiv V\bmod2\). The rectangles just counted are axis boxes in \(U,V\). Split into the two parities if needed. A violation is a box with three entries one and one zero. We know there are \(o(h^4)\) such boxes.

**Amplification.** Uniformly over all nonzero displacements \(a,b\) in these coordinates, the number of violating boxes of that shape is \(o(h^2)\). Indeed, by reflections take the missing entry to be at \((U+a,V+b)\). Put an edge in a bipartite graph at \((U,V)\) if the prescribed shape based there is a violation of this orientation. If there were \(\Omega(h^2)\) edges, two applications of Cauchy–Schwarz give \(\Omega(h^4)\) ordered quadruples \(U,U',V,V'\) with all four edges present. Now
\[
           (U,V),\quad (U'+a,V),\quad (U,V'+b),
                     \quad (U'+a,V'+b)
\]
have values \(1,1,1,0\) respectively. All four points are inside the domain because they are known points of the respective edge boxes. The new quadruple recovers the original indices given \(a,b\). This contradicts the total count. The same argument covers other orientations and proves the uniform assertion.

In particular for any integer \(d>0\), only \(o(h^2)\) centers of diamonds
\[
           (x-d,y),\ (x+d,y),\ (x,y-d),\ (x,y+d)                 \tag{3}
\]
inside the grid give exactly three ones. The error is uniform even when \(d\) varies with \(h\).

### A mask using both values frequently

Pass to a subsequence on which each value occurs at least \(\nu h\) times in \(t\), for fixed \(\nu>0\). Write \(c=c_\pi\), and fix \(D_0=\lfloor\min(\nu/20,1/200)h\rfloor\). For \(s\in\{0,1\}\) put
\[
        E_s(d)=\#\{d<y\le h-d:c(y-d)=c(y+d)=s\}.
\]
Uniformly for \(1\le d\le 2D_0\), if both \(E_s(d)\ge h/20\), then
\[
               \#\{y:c(y+2d)\ne c(y)\}=o(h),                  \tag{4}
\]
where comparisons use indices in range. Indeed for every \(x\) with \(t(x-d)\ne t(x+d)\), the \(E_{t(x)}(d)\) choices of \(y\) give exactly three ones in (3). Thus there are \(o(h)\) such \(x\). Each value occurs as \(t(x-d)=t(x+d)\) for at least \(\nu h-2d-o(h)\) choices of \(x\). For every \(y\) with \(c(y-d)\ne c(y+d)\), use those \(x\) with both endpoint values \(c(y)\). Again we have exactly three ones. This proves (4).

For \(1\le d\le D_0\), if one of the \(E_s(d)\) is below \(h/20\), then
\[
       E_0(d)+E_1(d)\le h/10+2d+1
\]
because \(E_0-E_1\) is half the sum of the two signed color imbalances on the endpoint intervals, each at most \(2d+1\) in magnitude by balance. Thus a shift by \(2d\) changes the bit with at most \(h/10+2d+1\) exceptions. Applying it twice gives at most \(h/5+4d+2\) disagreements at distance \(4d\). In particular both \(E_s(2d)\ge h/20\) for large \(h\), by counting all starts in color \(s\) and discarding these disagreements and the final \(4d\) rows. Now apply (4) with \(2d\). If both \(E_s(d)\) were already large, simply use (4) twice. In all cases
\[
                  \#\{y:c(y+4d)\ne c(y)\}=o(h)
                         \quad(1\le d\le D_0)                  \tag{5}
\]
uniformly.

Summing (5) gives \(o(h^2)\) disagreeing pairs at those gaps. Split each residue class of rows modulo four, in order, into a bounded number of nearly equal intervals of length between \(D_0/4\) and \(D_0/2\) in the subsequence, up to rounding. Pairs within one or two adjacent intervals have the allowed gaps. Each interval is monochromatic with \(o(h)\) exceptions, and adjacent majorities must coincide, since otherwise there would be \(\Omega(h^2)\) disagreements. Hence \(c\) is asymptotically constant on each residue. Balance forces exactly two residues of each color.

### An almost constant mask

On the other possible subsequence, after exchanging colors if necessary, \(t=0\) except at \(o(h)\) positions. Replacing it by the constant zero changes at most \(o(h^4)\) box tests, since each column lies in \(O(h^3)\) tests. Write \(A_0=\{y:c(y)=0\}\). For \(1\le d\le h/50\), in the sequence of ordered row pairs \((y,y+d)\) let \(p_d\) count the pairs in \(A_0\times A_0\), and \(b_d\) the pairs with exactly one member of \(A_0\). We claim
\[
                   \sum_{1\le d\le h/50}p_d b_d=o(h^3).         \tag{6}
\]
Take \(y\) giving a pair of the first kind, and \(y'\) giving a pair of the second. The rectangle from row \(y\) with legs \((d,d),(y-y',y'-y)\) has exactly three ones. Its number of horizontal translations in the grid is \(h-d-|y-y'|\). This is positive since both starts are in \([1,h-d]\). For fixed \(\xi>0\) the number of choices with fewer than \(\xi h\) translations is at most \(O(\xi h^3+h^2)\), by fixing \(d,y\) and bounding the available \(y'\). The rest give at least \(\xi h\) copies each with bounded multiplicity, so there are \(o(h^3)\) choices among them. Let \(\xi\downarrow0\) to obtain (6).

Except for \(o(h)\) values of \(1\le d\le h/100\), either \(p_d\le h/100\) or \(b_d\le h/100\). In the former case balance bounds the count of pairs entirely outside \(A_0\) by \(p_d+d+1\). Hence the shift changes the bit except at most \(3h/100+1\) times. In the latter case it preserves the bit except at most \(h/100\) times. Either way, applying it twice gives \(p_{2d}\ge h/3\) for large \(h\). By (6) it follows that \(\sum_{d\le h/100} b_{2d}=o(h^2)\), including the exceptional gaps by the trivial bound. The same interval argument now gives constancy up to \(o(h)\) exceptions on each row parity. Balance makes their colors opposite.

Every sequence has a subsequence of one of the two kinds, by taking a limit of the smaller proportion in the mask. Applying the conclusion to any alleged counterexample subsequence proves the structural alternative.

## From local structure to the maximum count

A word on a long strip can be split into disjoint pieces of length \(h\), dropping comparisons across cuts. Thus (2) is necessary whenever \(\log\rho_\pi\ge\log(h/2)-o(1)\) along a sequence. In particular, for any fixed \(\eta,\delta>0\) there is an absolute loss in log rate (depending on these two constants) if the distance is at least \(\eta h\) from both parity colorings and at least \(\delta h\) from each quadratic coloring. Otherwise a sequence contradicts the structural alternative.

The [parity exclusion theorem](parity_exclusion.md) gives a loss at least a constant times \(R\) relative to the quadratic lower bound for every cut sufficiently close to parity. Every cut within \(\eta h\) rows of parity has \(r(\pi)\le\eta h\) in that theorem. Choosing \(\eta\) sufficiently small, the alternatives together prove the asserted rate gap. The same conversion to counts as there, by projection of doubles and the [quadratic component lower bound](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count), gives exponential loss for the actual optimal boards. The upper estimate in (1) uses the uniform \(\rho_\pi\le (1/2+o(1))h\) from the container proof. The lower estimate uses a quadratic component with all insertions in every sufficiently large width, proving (1).

For fixed \(\delta\) the list still contains the cuts with a small positive fraction of errors. On shrinking the fraction sufficiently slowly the candidates number \(\exp(o(h))\), since a coloring with \(j\) errors is specified by a quadratic pattern and \(\binom hj\) choices. No claim of exact uniqueness follows. To prove a single leading equivalent it remains to compare components in this much smaller family.
