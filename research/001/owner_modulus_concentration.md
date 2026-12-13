# Concentration at one modulus for distant owner projections

13 December 2026

I give a bound uniform over all sublists of the old letters. The number of rows lost at a column can be large only if many of them come from **one** vertical modulus. This holds even when the projected columns have no prescribed spacing or progression structure. The proof first finds a progression containing the target. A second count inside that progression uses the *second* point of a source pair. The two moduli in the argument can differ.

## Setup

Take an interval of length \(O(h^2)\), including working margins. A set \(S\) has at most one point in each column and all heights in \([1,h]\). Put
\[
     |S|\le h^{1+e},\qquad 0\le e\le 10^{-3},\qquad
                  0\le a\le 10^{-3}.
\]
For an ordered pair \(A=(i,u), B=(i+r,u+s)\) from \(S\), \(rs\ne0\), count its projection onto a column \(v\) when
\[
 |v-i|\ge c h^{1.99},\qquad
       r(v-i)+s(y-u)=0,\qquad y,y+s\in[1,h]\cap\mathbb Z ,
                                                               \tag{1}
\]
where \(c>0\) is fixed. The color requirements may discard any projections. Set \(g=\gcd(|r|,|s|)\), \(q=|s|/g\). Then
\[
        0<|r|\ll h^{.01},\quad h^{.99}\ll q\le h,\quad
                            v\equiv i\pmod q .
\]
The lower bound for \(q\) uses \(0<|r|/g\) and the bound on \(|y-u|\). Each pair gives at most one row at a fixed \(v\).

**Theorem.** Fix \(0<\kappa\le1\). There is a set of at most \(h^{.72}\) exceptional columns, chosen from \(S\) alone at the indicated parameters. At any other \(v\), take **any** subcollection of projections (1) giving at least \(\kappa h^{1-a}\) distinct rows there. For some \(q\) and some dyadic \(D\) the subcollection includes at least
\[
                       h^{1-2a-e-o(1)}                         \tag{2}
\]
distinct rows with this modulus and \(D\le |v-i|<2D\). These witnesses can have distinct second points. The statement allows \(e,a\) to tend to zero. The losses \(h^{o(1)}\) here use only divisor bounds, logarithms and constants.

### Finding a progression containing the target

Group all pairs capable of (1), before color or subcollection restrictions, by \((q,i\bmod q)\). There are \(N\ll h^{1.01+e}\) pairs. Call a group large at size \(h^{.95}\). There are \(O(h^{.06+e})\) large groups. Any two different columns share at most \(h^{.95+o(1)}\) projecting pairs from the other groups, since the modulus divides the difference and the first residue is fixed.

We use the following elementary calculation twice. If \(t\) sets of size at least \(R\) on a ground set of size \(N\) have pairwise intersections at most \(C\) and \(NC\le R^2/2\), then \(t\le 2N/R\). Indeed, for total size \(U\ge tR\), Cauchy on multiplicities gives \(U^2\le N(U+t^2 C)\).

Apply the calculation with \(R=\kappa h^{1-a}/4\) and \(C=h^{.95+o(1)}\). The product \(NC\) is \(o(R^2)\). Except for \(O_\kappa(h^{.01+e+a})\) columns, every collection in the theorem has a pair in a large group. Its target lies on that group's progression. We now work separately on each of the \(O(h^{.06+e})\) progressions, always using the **whole** old list in the next estimate.

### Recovering the first point from the second

Fix one of these progressions \(v\equiv j_0\bmod q_0\). For a pair with \(\gcd(q,q_0)< h^{.60}\), the congruence in (1) allows only
\[
              O(1+h^2\gcd(q,q_0)/(q q_0))=O(h^{.62})
\]
columns on this progression. Counting all such pairs shows that at most \(O_\kappa(h^{.63+e+a})\) columns there receive \(R\) or more projections of this kind. Exclude these columns.

Among the other pairs capable of projecting to this progression, **each \(B\) has only one possible \(A\)**. Suppose there are two. Their moduli \(q,q'\) have
\[
     \gcd(q,q',q_0)\ \ge\
       \gcd(q,q_0)\gcd(q',q_0)/q_0 \ \ge\ h^{.20}.
\]
Both first columns are congruent to \(j_0\) modulo this common divisor. Since both are within \(O(h^{.01})\) of the same second column they are equal. There is just one point there. This argument permits different targets for the two pairs.

### A second application of Cauchy

On this progression the remaining sources are indexed by at most \(|S|\) second points. Write \(\Delta_h\) for the largest divisor count of a positive integer at most the length of the whole working interval, so \(\Delta_h=h^{o(1)}\). Put
\[
                  H=\frac{R^2}{4 h^{1+e}\Delta_h}.
\]
At any column where it is possible, select a set of at least \(R\) remaining second points projecting there, using at most \(H\) for each modulus. The selections may be unrelated at different targets. Two selections share at most \(H\Delta_h\) second points, since a common second point now determines its first point and hence a modulus dividing the target difference. The calculation above gives only \(O_\kappa(h^{e+a})\) such columns on this progression. Exclude them all. This is an existence test at each column and makes the exclusions uniform over future choices of the subcollection.

The total number excluded, over both steps and all progressions, is
\[
         O_\kappa(h^{.01+e+a}+h^{.69+2e+a}+h^{.06+2e+a})
                         \le h^{.72}.
\]
At a remaining target, take one pair per distinct row in the given collection. Choose the progression found in the first step. More than \(R\) witnesses survive the small-gcd deletion on that progression. They have different second points. Some modulus occurs more than \(H\) times, or the forbidden selection would exist. Split by dyadic horizontal distance to get (2).

## Consequence for intervals of retained sites

Let \(K\) be any union of disjoint intervals of length at least \(h\). It suffices for the **first** points of the chosen pairs to belong to columns in \(K\). For \(v\) as in the theorem the interval \(I=[v-3D,v+3D]\) satisfies
\[
                     |K\cap I|\ge D h^{-2a-e-o(1)}.            \tag{3}
\]
Indeed for the modulus in (2), each first point gives at most \(O(hq/D)\) distinct rows. The signed integer \(r\operatorname{sgn}(s)/g\) has absolute value at most \(hq/D\) and determines \(y\) from \(A,q,v\). There are at most \(O(|K\cap I|/q)\) first columns in the required residue within \(2D\) of \(v\). To see this, cut the intervals of \(K\) at the ends of \(I\). Every piece meeting the \(2D\) neighborhood has length at least \(h\ge q\), since \(D\gg h^{1.99}\). Multiplication proves (3).

The union of the \(O(h)\)-neighborhoods of all targets with at least \(\kappa h^{1-a}\) banned rows therefore has length at most
\[
                 O(h^{1.72})+ h^{2a+e+o(1)} |K| .              \tag{4}
\]
For the nonexceptional targets select disjoint witnessing intervals greedily in decreasing length. Tripling each selected interval covers all intersecting intervals of no greater length, and a constant further enlargement covers the \(O(h)\)-neighborhoods. Sum (3) over the disjoint intervals. For the exceptional targets use the first term of (4).

In particular, if \(|S|=h^{1+o(1)}\) and the test requires \(h^{1-o(1)}\) distinct bans, (4) has no fixed power loss on \(|K|\). Starting from \(|K|\le h^{2-\delta}\), \(0<\delta<.28\), one may adjoin the radius-\(h\) neighborhoods of all such targets and repeat **any fixed number** of times, with final size at most \(h^{2-\delta+o(1)}\). At fixed positive \(a,e\) the loss in the exponent is at most \(2a+e+o(1)\) per round. The same list and exceptional columns work in all rounds.

This covers the distant opposite pairs left in [the interval argument](interval_core.md), including the transition between its two estimates, for a given retained set. All the estimates concern distinct target rows, as needed for capped bans. They do not assert the corresponding bound for the raw number of projections. Nor does (4) control the size after an unbounded number of enlargements. A stable set for all owner constraints would need that extra argument or a way to avoid iterating the enlargement.

The [growth example](owner_projection_growth.md) shows that the restriction on the number of rounds matters even for actual colors in a legal word. Conversely, the argument recovering the first point from the second shows that with \(|S|=o(h)\), only \(O(h^{.72})\) targets can have even a fixed positive fraction of their rows banned. Indeed take \(a=e=0\) and fixed \(\kappa>0\). Outside the exclusions at least \(3\kappa h/4\) of the witnessing pairs have different second points. This last assertion uses the proof before the second application of Cauchy.
