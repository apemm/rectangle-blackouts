# Encoding the ordinary deletions needed to clear old owner demands

13 December 2026

Consider changing a collection \(X\) of singleton letters to a reference phase. An old tilted triple may demand the opposite color at a column of \(X\). I give a rule for deleting one further letter at a time to remove these demands. The number of deletions need not fit the [sparse planting budget](owner_planting.md). However, in the regime below, an old **position and row together** cost less than \(\log h\) to specify per further deletion, apart from small overheads. The proof uses the two points of the triple opposite its missing corner and the shorter horizontal leg. When those points have also been deleted, it matters in what order they are restored.

This is a counting result, with a conditional application to repairs. It gives neither a legal choice of replacement letters nor an estimate on how many such choices are available in general.

## Data and deletion rule

Work with legal linear singleton words of length \(n\), with the full set of remote owners for a fixed balanced row cut \(\pi\). Write \(\rho\ge\lambda_Q\) for its largest recurrent radius. Use the notation of [the product cover](bridge_products.md), in particular \(c_0(y)=\binom y2+wy+z_0\bmod2\), where \(c_0\) and \(\pi\) differ on \(h^{o(1)}\) exceptional rows. All constants below are for sufficiently large \(h\), then large \(n\) at that height. Use natural logarithms, and write
\[
 L=2(1+\lfloor(h-1)^2/4\rfloor),\qquad
             L_2=\log\log h,\qquad J_*=L_2^2.
\]
Fix \(0<\zeta\le 10^{-3}\), and put
\[
   \mu=\zeta/60,\qquad e=\zeta/1000,\qquad d=e/100,\qquad t=d/1000 .
\]
There is no requirement on the relation of \(\zeta\) to the parameters of the [planting theorem](owner_planting.md#statement).

The following are hypotheses on the data for an initial word \(Y\).

1. A bit sequence \(T\) equals \(\binom i2+u i+\beta\bmod2\) on consecutive pieces, with the same slope \(u\) throughout. An intercept change is recorded by the abscissa to its left. All changes lie in a union \(K\) of disjoint intervals of length at least \(h\).
2. In every window of length at most \(30L\), the total length in \(K\) is at most \(h^{2-\zeta}\), there are at most \(h^{e/4}\) intercept changes, and there are at most \(h^{1+e/4}\) errors. An error here means either \(\pi(Y_i)\ne T(i)\) or \(c_0(Y_i)\ne T(i)\).
3. A set \(X\) outside \(K\) contains all errors outside \(K\). It has size at most \(C nJ_*/h\) for a fixed \(C\), and contains at most \(h^t\) positions in any interval of length \(h\). We allow extra positions in \(X\).

Temporarily remove all black points in \(X\). As long as some tilted triple of remaining old black points completes at \(W=(x,z)\), \(x\in X\), with \(\pi(z)\ne T(x)\), proceed as follows. Require the completed rectangle to lie on the board. Of the two neighbors of \(W\), remove the one \(P\) on the leg with smaller **absolute horizontal change**, breaking ties arbitrarily. Assign this deletion to \(x\). The other two black points are \(Q,R\), where \(Q\) is the other neighbor of \(W\), and
\[
               R-Q=P-W,\qquad (P-W)\cdot(Q-W)=0 .             \tag{1}
\]
Thus \(Q,R\) are a short pair opposite \(W,P\). The product of the absolute horizontal changes is at most \(h^2\), so \(|P_x-x|\le h\). Here and below a subscript on a point denotes its indicated coordinate. Deleting points creates no new triples. At termination no old-only triple of the retained points can conflict with the proposed colors on \(X\).

Let \(A\) be the set of further deleted columns, \(m=|A|\). Fix a run of this rule and assume

4. At most \(h^d\) deletions were assigned to any single \(x\).

I give a typical bound relevant to this last hypothesis at the end. It still requires avoiding an exceptional set of centers.

A proposed output \(Z\) agrees with \(Y\) off \(X\cup A\) and has ordinary letters of the indicated phase on \(X\cup A\). In particular the new actual color there is \(T\). We impose **no legality requirement on \(Z\)** in the coding bound. The positions and letters in \(A\) need not be recognizable in \(Z\).

## The bounds

Put \(a=e/10\). There is a set of at most
\[
                     O_h(1)\lambda_Q^n\exp(-n h^{-1+e/3})      \tag{2}
\]
exceptional outputs. At each other output the number of possible inputs \(Y\) satisfying the hypotheses with exactly \(m\) further deletions, allowing all choices of the data and of the deletion order, is at most
\[
        \exp\!\left(O_{\zeta,C}(nJ_*\log h/h + m)+O_h(1)\right)
                              h^{(1-\zeta/40)m}.               \tag{3}
\]
In constructing the code we will actually spend only \(O_{\zeta,C}(nh^{-1-a}\log h)+O_h(1)\) on a separate list of difficult deletions. At an exceptional output the trivial bound
\(\exp(O_{\zeta,C}(n h^{-1+d+t}\log h)+O_h(1))\)
holds for the number of inputs. This follows by recording the columns and letters changed, using at most \(O(h^{1+d+t})\) sites per length-\(L\) block. Constants in record costs are absolute or depend on the displayed fixed parameters. The notation \(O_h(1)\) absorbs end effects at fixed height.

Here is one consequence that does require a lower bound on the number of repairs. Suppose a family of legal inputs has such data and a run for each word. Also suppose the following two conditions hold.

* At least \(cn/(hL_2)\) members of \(X\), for fixed \(c>0\), are reference errors \(c_0(Y_x)\ne T(x)\) satisfying the separation and local phase conditions of [pair planting](owner_planting.md#statement) with this \(T\). Alternatively take that many separated reference errors in the long-piece version of that theorem using its assigned phases there, with \(T\) agreeing at these centers.
* For the chosen run, there are at least \(h^{(1-\zeta/80)m}\) **distinct legal outputs** of the indicated form.

Then the number of inputs in the family is \(O_h(1)\rho^n\exp(-c_h n)\) for some \(c_h>0\). In the second condition it suffices that one legal output exists if \(m\le n\sqrt{\log h}/(2h)\).

Indeed, in this smaller range the total number of altered positions is at most \(n\sqrt{\log h}/h\) for large \(h\), and each of the indicated reference errors changes letter. The planting theorem applies directly. In the larger range first remove all inputs that have even one exceptional output, using (2) and the trivial bound. Since \(d+t<e/3\) this already has the required exponential loss. For each \(m\), count input-output pairs using (3) and the polynomial bound \(P_h(n)\rho^n\) on all legal outputs from the finite history graph. Dividing by the assumed number of outputs gives a saving of \((\zeta/80)m\log h\) in the exponent, which absorbs the overhead in (3). Sum over the at most \(n+1\) values of \(m\). This proves the consequence.

The condition on outputs concerns all the fresh tests, including any owner triangles with one or more new black letters. The deletion rule only handles old-only demands on \(X\). If a further deleted letter in \(K\) changes actual color, possible old-only demands there also need to be met in producing the legal outputs.

## Candidate deletions from a known word

We need an estimate on the number of ways the opposite pair \(Q,R\) can specify a deleted point when those two points are visible. Divide the columns into fixed blocks of length \(L\), with margins of \(10L\) for local tests. A bounded number of end blocks can be omitted. All lists and bounds in this section are on the enlarged block.

Let \(U\) be a word, possibly illegal. Keep a local record of \(T,K\) and a set \(B\subseteq K\) of at most \(h^{1+e/4}\) exceptional positions. Require both colors of \(U_i\) to equal \(T(i)\) off \(B\). Take independent uniform choices on the reference alphabets \(\{y:c_0(y)=T(i)\}\) off \(B\), and on all rows on \(B\). Every atom is at most \(3/h\). Extra agreement and ordinary-row requirements can be left as indicators. Ignore intersections of \(K\) with the outside edge of a margin when counting its intervals by length, allowing two extra intervals at the ends.

At a column \(x\) in the central block, let \(\mathcal C_x(U)\) be the list of all possible points \(P\) obtained from (1) with \(W_x=x\), \(Q,R\) actual letters of \(U\), using the shorter-leg convention at \(W\). Require either

* \(W_y\) exceptional as a row, or
* one of \(Q_x,R_x\) in \(B\), or an intercept change between \(Q_x,R_x\).

In the second condition include both endpoints when checking a change. We may use either orientation in (1). For any ordered pair \(Q,R\) the nonzero vertical change of \(R-Q\) and the prescribed abscissa of \(W\) determine \(W\), hence \(P\). It is harmless to count all such witnesses before repetitions are removed.

With probability of failure at most \(\exp(-\Omega_\zeta(h^{1+e}\log h))\), there is a union of intervals of lengths at least \(h\), of total length at most \(h^{2-\mu+e+o(1)}\), outside which
\[
                     |\mathcal C_x(U)|\le h^{1-\zeta/30}.         \tag{4}
\]
The assertion is under the indicated product for a fixed record. Here are details, including why the bound is for the list of entire points rather than only projected heights.

### Conditional count with exposed letters

Take a supplied list \(S\) of at most \(h^{1+e}\) revealed letters of \(U\), one per column. There will also be at most a fixed number of further exposures during one moment. Use the occupancy exclusions for \(S\) and for \(B\) at dyadic \(D\ge h\), up to a fixed multiple of \(h^2\). At a remaining \(x\), the number of either within \(100D\) is \(O(h^\mu D/h)\). One may take whole bins of length \(D\) whenever the fixed enlargement has too many points, with constants enlarged in the neighborhoods. This costs \(O((|S|+|B|)h^{1-\mu}\log h)\) positions by bounded overlap. Exclude also distance \(10h^{1.02}\) about any intercept change. These costs fit the claimed interval bound.

Group spans of order \(D=h^{1+\beta}\), putting all shorter spans through \(2h\) at the first scale \(D=h\). The horizontal change on the short leg is at most \(J=C_0h^2/D\) with fixed large \(C_0\). Use \(M_D=O(h^{\beta+\mu})\) for the in-range count. Constants and dyadic sums can be absorbed in \(h^{o(1)}\).

First count pairs in which \(Q,R\) are both supplied. The pairs involving any fixed number of further exposures cost \(O(1+\min(M_D,J))\) per additional point, hence at most \(h^{0.51}\) in all. For the old \(S\) alone use the progression calculation in [the interval bound](interval_core.md#basic-exclusions-and-projection-counts), as follows.

For \(\beta<0.49\) even \(M_D^2\) suffices. Up to \(D\le h^{2-\zeta/4}\), take bins of length \(D\) containing at least one remaining target. There are \(O(M_D)\) possible old points per enlarged bin. At \(0.49\le\beta\le1-\zeta/4\), group the \(N=O(M_DJ)\) possible ordered pairs by the absolute primitive vertical change \(q\) of \(R-Q\) and \(Q_x\bmod q\). Here \(q\gg D/h\) since the long leg has horizontal change of order \(D\) and vertical change at most \(h\). We require \(x\equiv Q_x\bmod q\). At a given group each second point has at most \(O(1+J/q)\) choices of first column. The group size is therefore at most
\[
                 h^{\max(\beta,1-\beta)+\mu+o(1)}
                            \le h^{1-\zeta/4+\mu+o(1)} .
\]
Two distinct targets have at most this many common pairs, allowing a divisor factor, since \(q\) divides their difference and the first residue is fixed. If sets of pairs at \(t_0\) targets have size at least \(R_0\), select exactly \(\lceil R_0\rceil\) at each. For a bound \(C_*\) on their pairwise intersections, Cauchy's inequality gives
\[
 t_0^2\lceil R_0\rceil^2\le N(t_0\lceil R_0\rceil+t_0^2 C_*).
\]
Taking \(R_0=h^{1-\zeta/16}\) gives \(NC_*=o(R_0^2)\). Thus \(O(N/R_0)\) exceptional columns per bin suffice. Over the bins this costs fewer than \(h^{0.52}\) columns per scale. We have bounded actual counts of ordered pairs, without replacing them by counts of distinct projected rows.

At larger scales the short gap is \(O(h^{\zeta/4})\). All pairs together number \(O(h^{1+e+\zeta/4})\) per enlarged block. When the row \(W_y\) is exceptional, each pair contributes to at most \(h^{o(1)}\) columns, since the translating direction has nonzero vertical component. The columns with \(h^{1-\zeta/20}\) such pairs cost at most \(h^{e+3\zeta/10+o(1)}\) individual exceptions.

For the second condition defining the list, the first columns lie within \(h\) of \(K\). This neighborhood has length \(O(h^{2-\zeta})\) in the enlarged block, counting end intervals with the same convention. Each group as above now has \(O(h^{2-\zeta}/q)\) possible first columns, by summing length divided by step plus one over disjoint intervals of length at least \(h\). There are \(O(h^{\zeta/4})\) possible partners per first column, so the group contains \(O(h^{1-\zeta/2})\) pairs. The Cauchy calculation with \(R_0=h^{1-\zeta/20}\) again gives \(NC_*=o(R_0^2)\), and \(O(N/R_0)\) exceptions. Enlarge every individual exclusion by \(h\). This still fits the stated total length.

With exactly one supplied letter among \(Q,R\), there are \(O(M_D J)\) choices of the supplied point and signed short gap. The abscissas now determine the two horizontal changes. Their product fixes the two vertical changes up to divisor counts, and the supplied row fixes the translation. Charge \(3/h\) for the second letter. This gives \(h^{\mu+o(1)}\).

With neither supplied and \(W_y\) exceptional, choose the vertical changes and factor their product, costing \(h^{2+o(1)}\) including the choices of \(W_y\). Pay two charges. Otherwise if a far point has column in \(B\), choose that column and the short gap, again costing \(O(M_DJ)\). Allow divisor choices of changes and \(h\) translates, then pay two charges. If the short pair crosses a jump, the exclusion near changes permits this only for spans larger than \(h^{1.02}\). Use \(O(h^{e/4}J^2)\) horizontal patterns by specifying a change, the distance to one endpoint and the short gap. With the translates and charges this last cost is at most \(h^{0.96+e/4+o(1)}\).

Together these estimates give conditional cost at most \(h^{1-\zeta/25}\) for one expanded list size at a nonexcluded column. New exact prescriptions use the independent atoms. No legality requirement on the supplied list is needed.

### Recomputing the exclusions

Use the event that every list of at most \(h^{1+e}\) actual letters fails to give (4) outside the exclusions just calculated from it. Starting with the empty list, at each step multiply its indicator by
\[
             h^{-k(1-\zeta/30)}
                    \sum_{x\ {\rm not\ excluded}}|\mathcal C_x(U)|^k .
\]
This only increases the indicator. Expand one factor at a time, leaving the indicator unevaluated and adding each newly prescribed point to the supplied list. Within a step the additional \(2k\) points are allowed by the estimates above. The sum of coefficients at a step including the new atom costs is \(O(h^{2-k\zeta/150})\). Choose \(k\) with \(k\zeta>3000\). After \(\lfloor h^{1+e}/(2k)\rfloor\) steps, recomputing the exclusions at each step, this proves the probability bound for (4).

## Line counts and the word used for decoding

We also need the following simple line estimate in a central block. In any set of target columns having at most \(h^t\) members per \(h\) columns, at most \(h^{0.98}\) of them have some line containing more than \(h^{0.35}\) points of \(U\) within horizontal distance \(10h^{1.2}\) of the column. This holds simultaneously for all such sets with the same probability guarantee as (4).

Indeed at a fixed center and line the mean count is \(O(h^{0.2})\) and the tail above the threshold is \(\exp(-\Omega(h^{0.35}\log h))\) by independence. Vertical lines pose no problem. It suffices to try polynomially many lines through pairs of lattice points of the window. With more than \(h^{0.98}\) failing targets as above one can greedily select \(\gg h^{0.98-0.2-t}\) with disjoint neighborhoods. Their probabilities multiply, giving the claim even after all choices, since \(1.13-t>1+e\).

For the code first specify \(X,T,K\) and the old letters on \(X\). These data cost \(\exp(O_{\zeta,C}(nJ_*\log h/h)+O_h(1))\) choices by the binomial estimate. In particular \(K\) has only \(O(nh^{-1-\zeta})+O_h(1)\) intervals, whose endpoints suffice. Also specify the positions and old rows of **all** deletions assigned to centers within \(3h\) of \(K\), called initial restorations. These number
\[
                     O(nh^{-1-\zeta+t+d})+O_h(1)
\]
by the length bound, thickness, local density of \(X\) and hypothesis 4. This is the only stage where proximity to \(K\) itself is used to pay for a restoration. Define \(U\) from \(Z\) by making just the initial restorations. Do **not** restore \(X\) yet. In particular \(U\) is known to the decoder. Both its colors equal \(T\) outside of \(K\). Take \(B\) to be all its errors. Every such error is an old error, so \(B\) satisfies the local budget.

I verify the exception bound (2). For fixed records \(T,K,B\) on the whole word use the product above. If more than a fraction \(h^{-e/4}\) of the blocks fail either of the two estimates for \(U\), choose \(\gg nh^{-2-e/4}\) with disjoint margins. The probability is at most
\[
            \exp\big(-\Omega_\zeta(n h^{-1+3e/4}\log h)\big),
\]
including the cost \(\exp(O(n/h^2))\) of selecting blocks. The number of records is at most \(\exp(O(nh^{-1+e/4}\log h)+O_h(1))\) by their local budgets. The size of each product is at most
\[
             \lambda_Q^n\exp(O(nh^{-1+e/4}
                                  +n(\log h)^4/h)+O_h(1))
\]
by [the phase cost comparison](phase_cost_comparison.md). The number of ways to pass from \(U\) back to \(Z\), allowing even arbitrary rows at all initial restorations and choosing their positions, costs only \(\exp(O(nh^{-1-\zeta+t+d}\log h)+O_h(1))\). Together these estimates give (2), uniformly over the records. This step counts possibly illegal intermediate words \(U\) by products directly. There is no appeal to the product cover for an illegal word.

At a nonexceptional output, declare all further deletions difficult if assigned to one of the following centers.

* A center in an end block or one of the failing blocks.
* A center in the intervals omitted in (4), or failing the line estimate.

The first class costs \(O(nh^{-1-e/4+t+d})+O_h(1)\) deletions in all. The second costs at most
\[
           O(n h^{-1-\mu+e+t+d+o(1)}+n h^{-1.02+d})+O_h(1)
\]
by the thickness of the intervals and the line estimate. Including the initial restorations, these counts fit \(O(nh^{-1-a})+O_h(1)\). Record the positions and old rows of all difficult deletions directly by the binomial bound. There is no need to encode a successful exposed list, the omitted intervals of (4), or even \(B\). Given \(U\), the decoder can calculate \(B\), all the lists \(\mathcal C_x(U)\) and which centers meet (4) and the line bound. It can simply use every center satisfying the two numerical bounds, since this includes all centers needed for the remaining deletions.

## Decoding the dependencies

Associate to each deletion its witnessing triple in the chosen run. The witnesses serve to prove that a code exists. We do not transmit them. After making the initial restorations, the remaining deleted points are vertices of a directed graph. Draw arrows from the vertex for \(P\) to those of \(Q,R\) if they too are in this remaining set. Every arrow goes to a later deletion, so this graph has no directed cycles. Points removed in \(X\) were never in any witnessing triple.

For an ordinary missing row \(z\), a remaining deletion is always specified by a member of \(\mathcal C_x(U)\), with no dependencies. To see this, \(x\) is farther than \(3h\) from \(K\). The point \(P\) is within \(h\) of \(x\), is not in \(X\), and has both old bits equal to \(T(P_x)\). There is no change of intercept on this short pair. If \(Q,R\) have both old bits correct and the intercept does not change on their short pair, the [quadratic rectangle identity](owner_two_sided.md#what-the-marks-imply) gives \(c_0(z)=T(x)\). The common slope and the two equal intercepts separately on each pair suffice. This would contradict \(\pi(z)\ne T(x)\). Hence an opposite endpoint is an error in \(K\) or that pair crosses a change in \(K\). Both \(Q,R\) are then within \(h\) of \(K\). Any deletion there was assigned to a center within \(2h\) of \(K\), so both letters are already correct in \(U\), including any actual error used in the list condition.

Call vertices with no outgoing arrows roots. For an exceptional missing row the roots are likewise specified by members of the lists for \(U\), since \(Q,R\) have their old values in \(U\). Every vertex that is neither difficult nor a root has an exceptional missing row.

Give all difficult vertices level zero, regardless of their own dependencies. Give each other vertex level one plus the maximum level of its outgoing neighbors, taking the maximum over an empty set to be zero. This is well-defined by acyclicity. At each level restore all its points simultaneously. A vertex of positive level that is not a root has at least one witnessing point \(Q\) or \(R\) in the preceding level. The other witnessing point has its correct value when this level is to be decoded. Thus it suffices to list possible successors of **one** just-restored letter together with the visible word.

### Bounding the successor lists

Fix this just-restored letter, allowing it to play either of \(Q,R\). For a span exceeding \(h^{1.2}\) the other member of this opposite pair is within \(O(h^{0.8})\) columns. Choose its column and use the currently visible letter there. Once the pair and a choice of exceptional height \(z\) are fixed, perpendicularity determines the abscissa of \(W\), since the short vector has nonzero horizontal component. Then \(P\) is determined. This costs \(h^{0.8+o(1)}\) possibilities.

For shorter spans there are \(O(h^{0.2+t})\) possible \(x\)'s by the local restriction on \(X\). Choose also \(z\) exceptional. If the restored letter is opposite \(W\) there are only divisor counts of possibilities by the sum of two squares bound for a given diagonal. If adjacent to \(W\), the other point of the opposite pair lies on the perpendicular through the restored letter. In the word \(U\), at most \(h^{0.35}\) points are on this line in the required range, since we are decoding an easy vertex. Since forming \(U\) we have restored at most \(O(h^{0.2+t+d})\) more points in this range. Indeed any such restoration was assigned to an \(X\) column within an additional \(h\). Thus the current line count is at most \(O(h^{0.35})\). These counts give at most \(h^{0.81}\) successor candidates in all for a given restored letter, for sufficiently large \(h\). One can restrict the short-span search to \(x\)'s satisfying the line bound in \(U\), as observed above.

### Counting the levels

Put \(N=\lceil h^{1-\zeta/40}\rceil\). Take \(n_0\) to be the number of difficult vertices plus \(|X|\), allowing capacity for the root lists at the first step. Level one can be specified by a subset of at most \(N n_0\) candidates by (4) and the successor bounds. In bounding this union one uses the root lists for \(U\), even though the difficult vertices have already been restored when listing their successors. At each later level the number of candidates is at most \(N\) times the size of the preceding level. These lists can be sorted deterministically. Inconsistent decodings can simply be dropped.

Record the positive level sizes \(n_1,\ldots,n_j\) by a composition with at most \(2^m\) choices. There are no gaps among nonempty positive levels. The number of further codes is at most
\[
       \prod_{i=1}^j\binom{N n_{i-1}}{n_i}
                   \le N^m\exp(m+n_0).
\]
Indeed \(n_i\log(n_{i-1}/n_i)\le n_{i-1}-n_i\), so the extra costs telescope. Empty cases need no choices. After restoring every vertex and \(X\), the input is known. This proves (3).

## A typical bound on the number of deletions per center

Here is a separate estimate relevant to hypothesis 4. For a typical long legal word in a component of rate at least \(\lambda_Q\), outside a union of intervals of length at least \(h\) and total length
\[
                     O(n h^{-d/200})+O_h(1),
\]
each column \(x\) has at most \(h^d\) **distinct points \(P\)** on the shorter horizontal leg at a missing corner \(W=(x,z)\) of a tilted triple of the original letters, over all \(z\). Here typical means outside an exponentially small fraction at fixed sufficiently large height. In particular at such centers this many deletions suffice regardless of the order, since every deleted point was different and every trigger used an original triple. The estimate does not by itself show that adding all the exceptional intervals to \(K\) respects the other hypotheses.

Take \(u_0=d/4,\ e_0=u_0/10\). On an enlarged block use independent letters with atoms at most \(3/h\). Apply the occupancy exclusions for a prefix of at most \(h^{1+e_0}\) exposed letters as above, now with occupancy exponent \(u_0\). This costs length \(h^{2-u_0+e_0+o(1)}\) in intervals of length at least \(h\). The conditional cost of one factor counting the distinct points in question at a remaining \(x\) is \(h^{u_0+o(1)}\), as follows.

* Already supplied points \(P\) cost \(O(h^{u_0})\) in all by occupancy within \(h\), using the bound one per supplied point irrespective of the number of witnesses.
* With \(P\) unexposed, and neither \(Q,R\) supplied, use \(h^{2+o(1)}\) shapes and \(h\) translates. Charge three atoms.
* With \(P\) unexposed and one of the other two supplied, there are \(O(h^{u_0}(D/h)J)\) horizontal choices on a dyadic scale, and divisor choices of vertical changes, with translation fixed. Charge two atoms.
* With only \(P\) unexposed, choose \(Q,R\) as a short pair in \(O(h^{u_0}(D/h)J)\) ways. The point \(P\) is determined by (1) and \(x\). Charge one atom.

These estimates allow any fixed number of further exposures in the step. At a fixed word the union sum in the last three cases may repeat a point \(P\), which only increases the bound. Use the same moving moment as for (4), normalizing by \(h^{kd}\) and taking \(k(d-u_0)>20\), with at most \(3k\) exposures per step. This gives block failure probability \(\exp(-\Omega_d(h^{1+e_0}\log h))\). A fraction greater than \(h^{-e_0/4}\) of failing blocks gives disjoint failures as before, with probability small enough for the [product comparison](bridge_products.md#applying-the-cover). Include whole failing blocks and end blocks in the exceptional intervals. As \(e_0/4=d/160\), this proves the stated length bound.

The remaining issue for the application is whether the protected intervals, the columns to be changed and the actual fresh fillings can be chosen together. The coding estimate does not assert that old triples exhaust the obstructions.
