# Planting pairs after a sparse change of letters

13 December 2026

I give a count for words in which many isolated errors of the **reference** color can be changed simultaneously. The changed word need only exist. I do not require a probability bound for finding it, a family of choices at the changed positions, or a comparison of the numbers of fillings conditional on the retained letters.

Use a fixed balanced cut \(\pi\) with all remote owners and the full singleton language. Write \(\rho\) for the maximum recurrent radius in this language, and suppose \(\rho\ge\lambda_Q\), with the notation of the [product cover](bridge_products.md). The reference cut is \(c_0(y)=Q(y)+wy+z\), \(Q(y)=\binom y2\bmod2\), at distance \(O((\log h)^2(\log\log h)^2)\) from \(\pi\). A row is ordinary when \(\pi(y)=c_0(y)\).

## Statement

Use the following fixed positive constants. Their sizes serve only to keep the estimates separate.
\[
 \nu=10^{-16},\qquad e=\nu/1000,\qquad
 \eta=e/1000,\qquad b=\eta/10,\qquad
 \sigma=b/10,\qquad \theta=\sigma/100.
\]
Write \(L=2(1+\lfloor(h-1)^2/4\rfloor)\), and put
\[
  I_x=[x-10h^{1+3\eta},x+10h^{1+3\eta}],\qquad
                         L_2=\log\log h.
\]
All words below are legal singleton words of length \(n\) for the same cut. Write \(Y\) for an initial word and \(\Gamma_i=\pi(Y_i)\). Fix any constant \(c>0\).

**Theorem.** Count words \(Y\) for which there is a second word \(Y'\) differing in at most \(n\sqrt{\log h}/h\) columns, and a set \(X\) of at least \(cn/(hL_2)\) changed columns with the following properties.

* Distinct members are at distance at least \(h^{1-\sigma}\). Each \(I_x\) lies in the word.
* For each \(x\in X\) there is a phase \(T_x(i)=Q(i)+\alpha_x i+\beta_x\) such that
\[
           c_0(Y_x)\ne T_x(x),\qquad
        \#\{i\in I_x:\Gamma_i\ne T_x(i)\}\le h^{8\eta}.
\]

For all sufficiently large \(h\), the count is at most
\[
              O_h(1)\rho^n
             \exp\left(-c_1\frac{n\log^2 h}{hL_2}\right)          \tag{1}
\]
for some \(c_1>0\) depending on \(c\) and the fixed parameters. There is **no** condition on the new letter at \(x\) other than \(Y'_x\ne Y_x\). Away from \(X\), arbitrary changes are permitted within the same total budget.

The conclusion holds for cyclic words too, with the neighborhoods and separation then interpreted cyclically. Cut the word and omit centers within \(O(L)\) of the cut, which costs \(O_h(1)\) centers. Apply the linear result with \(c/2\), since both linear words are legal. In particular in any component of radius \(\rho\) the described possibility is exponentially rare, also under its stationary Perron law.

A second version uses the long pieces of the product cover. On these pieces require only separation and \(c_0(Y_x)\ne T(x)\) for the assigned phase, in place of the two bullet conditions. Indeed outside the exceptional words in the cover, the [slope estimate](quadratic_slope.md) and the exceptional-row count below, there are \(O(nh^{-2+\theta})+O_h(1)\) piece ends and \(O(nh^{-1+\theta})+O_h(1)\) actual mismatches on long pieces. Any site belongs to \(O(h^{3\eta+\sigma})\) neighborhoods by separation. Discard centers seeing an end, then those seeing more than \(h^{8\eta}\) mismatches. This loses \(o_h(n/(hL_2))+O_h(1)\) centers. The initial exceptions have the bound (1).

This theorem concerns simultaneous changes. It does not assert that such a second word exists for a given set of errors. A site with just \(\Gamma_x\ne T_x(x)\) and \(c_0(Y_x)=T_x(x)\) is also outside the theorem.

## Records for the intermediate words

I will edit a second word many times and count the possible edits at each stage. The following bound is needed on legal words that can occur at any stage. It applies to **all** words with the records specified here, regardless of how they were obtained.

A record allows a set \(E\) of at most \(nh^{-1+\theta}\) exceptional sites. Its consecutive phase pieces have at most \(nh^{-2+\theta}\) boundaries. The slope changes at most \(nh^{-3+\theta}\) times, and every change is a boundary. At \(i\notin E\) the row is ordinary and has the indicated actual color. At \(i\in E\) allow every row. We may record the actual bit and whether the row is exceptional on \(E\) as well.

All but \(O_h(1)\lambda_Q^n\exp(-n(\log h)^2 L_2^2/h)\) initial words have such records with room to spare, meaning that \(\theta/2\) suffices in these three budgets, for large \(n\) at fixed \(h\). Here and below powers in slack estimates are taken for sufficiently large \(h\). For details use the [product cover](bridge_products.md) and [majority slopes](quadratic_slope.md), taking the slope of each \(h^2\)-block to be its majority slope. Use all long-piece boundaries and all changes of this assigned slope. Extend the phase arbitrarily with this slope through uncovered pieces. Include in \(E\) all free positions, the exceptional-row occurrences and all positions of long pieces where the assigned and piece slopes differ. The last set has the required size because any two consecutive matching positions within one such piece and slope region give a wrong slope bit. Thus its size is bounded by a constant times the number of free positions, wrong slope bits and piece and slope ends together, with an \(O_h(1)\) end allowance. The exceptional-row count follows by a binomial tail under the products, where each position has probability \(h^{-1+o(1)}\) of an exceptional row. A threshold \(nh^{-1+\theta/4}\) suffices, beating the cost of the cover and the comparison with \(\lambda_Q^n\). Fixed constant factors in the initial exceptional count are harmless.

Add all positions changed in passing to \(Y'\) to \(E\). This fits the larger budgets. All subsequent edits will preserve the current actual bits and use ordinary rows. The record therefore remains available. We can update the optional information at \(E\).

For an upper bound, all words admitting any of the larger records are in at most
\[
                   \exp(O(nh^{-1+\theta}\log h))
\]
products, by the binomial bound. Each has independent uniform letters on the indicated alphabets, ignoring the optional information on \(E\). Every atom is at most \(3/h\). The product size is at most
\[
     (h/2)^n\exp(O(nh^{-1+\theta}))
       \le \lambda_Q^n\exp(O(nh^{-1+\theta}+n(\log h)^4/h))
\]
by the [phase cost bound](phase_cost_comparison.md). In particular a probability cost \(\exp(-nh^{-1+b/8})\) under each product beats both overheads. **No new exception for failure of the initial product cover is added when counting intermediate words.**

## A letter chosen at one column

In a current legal word call an ordinary row of the current actual color at \(v\) blocked if substituting it, with every other letter unchanged, violates a test. Among the legal words admitting the larger records, apart from at most
\[
                  \lambda_Q^n\exp(-nh^{-1+b/10})                 \tag{2}
\]
words for large \(n\), the following holds. Outside at most \(nh^{-e/5}\) columns the number of blocked choices is at most \(h^{1-\nu/5}\).

Here are details of the quantitative use of [the replacement proof](component_replacement.md#passing-to-actual-words). Divide the word into fixed blocks of length \(L\), allowing margins of \(2L\) on each side. Discard incomplete blocks and those too close to the word ends. Also discard blocks where the enlarged interval contains a slope change, more than \(h^{1+e/3}\) sites of \(E\), or more than \(h^{e/3}\) piece boundaries. This costs a fraction
\[
                O(h^{-1+\theta}+h^{-e/3+\theta})+O_h(1/n)
\]
of blocks by bounded overlap. On the remaining blocks the marks, including the changes of the actual bit relative to the common quadratic slope, are bounded by twice the number of exceptional sites plus the number of boundaries and exceptional rows. This meets the local record bounds of that proof.

For clarity, the single-column test needs only the part of the replacement load in which every other black letter is original. A blocked row contributes \(3/h\) to the capped load. The [conditional factor estimate](component_replacement.md#one-load-for-partial-replacements) there is \(h^{-\nu/3}\) at \(v\notin F(S)\) for any exposed list \(S\) of at most \(h^{1+e}\) original letters and any fixed number of additional pins. Its exclusions have size at most \(h^{2-\nu+e+o(1)}\). Also exclude the columns of \(S\), costing at most \(h^{1+e}\) sites, so no original pin is in the tested column. Thus a block with more than \(h^{2-\nu/2}\) columns violating the asserted row bound still has a failure off the exclusions at each step. For a fixed record keep legality, record agreement and the block failure inside the moment. At each step sum the \(k\)-th powers of the loads over the remaining columns and multiply by \(h^{k\nu/5}\). With \(k\nu>1000\) the expansion has total multiplier at most \(h^{-10}\), and exposes at most \(5k\) new letters. This gives the local bound \(\exp(-\Omega_k(h^{1+e}\log h))\) by \(\lfloor h^{1+e}/(5k)\rfloor\) steps. Only local agreement and legality within the margins are needed.

If a fraction greater than \(h^{-e/4}\) of blocks fail in this way, choose \(\gg nh^{-2-e/4}\) with disjoint enlarged intervals. Their probabilities multiply under the product. The cost of choosing the blocks is at most \(\exp(O(n/h^2))\). The resulting exponent has size \(\gg_k n h^{-1+3e/4}\log h\), sufficient after the record comparison. The discarded blocks, failing blocks and exceptional columns in the other blocks together cost fewer than \(nh^{-e/5}\) columns for large \(n\). This proves (2).

## The extra tests when two letters are planted

For a prospective center \(P=(x,a)\), use the raw pairs of the [two-endpoint charge](owner_charge_occupancy.md#the-conditional-comparison). Explicitly put \(\delta=1\) if \(a\le h/2\), otherwise \(\delta=-1\). Choose coprime \(p,q>0\) with \(p\) even and \(q\) odd, in the ranges
\[
         h^{1-15\eta}\le p\le h^{1-14\eta},\qquad
         h^{1-17\eta}\le q\le h^{1-16\eta}.
\]
For positive \(g,j\equiv2\bmod4\) with \(h/16\le qg,pj\le h/8\) put
\[
   U=(pg,\delta qg),\quad V=(-qj,\delta pj),\qquad
        B=P+U,\quad C=P+V,\quad W=P+U+V.
\]
At this stage do not discard any pair according to the current rows or colors. There are \(\asymp_\eta h^2\log^2 h\) pairs by the coprime reciprocal sum and its trivial upper bound. A specified grid point is an endpoint in at most \(O(h^{17\eta})\) pairs at this center. All three displayed points have distinct columns in \(I_x\). The bounds follow since each endpoint fixes the primitive direction and one multiplier. In particular \(pg\gg h^{1+\eta}\), \(qj\ll h^{1-\eta}\), so the horizontal displacements do not cancel.

Write \(Z\) for the current word. In this section require \(a\ne Z_x\). For each raw pair test whether **both** endpoint letters, together with other letters of \(Z\) outside the two endpoint columns, meet the black prescriptions of a forbidden comparison. Count this as a hit. For a triangle with a remote owner it is permissible here to count every geometric triangle regardless of the missing color. Use the usual singleton tests, including hidden rectangles and comparisons of triples with a common completion. In each case the two endpoints must occur among the required black letters at distinct columns. Let \(H_{x,a}(Z)\) be the proportion of raw pairs hit.

Except for a further set of words bounded by (2), **every** \(h^{1-\sigma}\)-separated set of columns with some \(a\ne Z_x\) and \(H_{x,a}(Z)>h^{-\eta}\) has size \(o_h(n/(hL_2))+O_h(1)\).

To prove this, the [factor bound](owner_charge_occupancy.md#an-occupancy-estimate-for-one-factor-of-1) gives a conditional cost \(O(h^{-4\eta})\) for one expansion of \(H_{x,a}\) under a product. Two details of its use matter.

1. The proof there omitted the original center from black prescriptions. Here its column can supply the point \((x,Z_x)\). The condition used in the preliminary discards was \(d\ne0\) for every supplied point relative to the center \(P\). This holds because \(a\ne Z_x\). A still unexposed letter at \(x\) is charged its atom as usual, retaining \(a\ne Z_x\) in the event. In particular one drops a branch prescribing \(a\) there. All the other estimates used only occupancy, distinct private columns and uniqueness of a complete supplied triple at its completion. They hold with the point in column \(x\) included. The discards and counts in that proof work on the full raw family and require no thinning by colors.
2. When expanding one factor, on its discarded pairs use the bound one. On each remaining pair take the union sum over the tests through both endpoints, charging newly specified letters at most \(3/h\) each. Already exposed **original** letters in the endpoint columns do not serve as other black prescriptions in such a test. Elsewhere they are pins. Thus at most four fresh letters are needed. We may retain the event of local legality throughout, pruning inconsistent branches. A fully exposed triple at a given completion then has at most one possible rectangle. This expansion bounds the indicator of a hit pointwise before summing with the product weights.

Use fixed blocks of length \(L\) as above, with margins increased to \(10L\) to contain all tests at the pairs. Ignore the bounded number of end blocks. If a block has a separated set of more than \(h^{1-\eta/3}\) offending columns, take any prefix with at most \(h^{1+b}\) exposed points. At dyadic \(D\ge h\) up to a constant times \(h^2\), exclude centers with more than \(h^\eta D/h\) exposed points within \(100D\), counting only points in the enlarged block. The number excluded from any separated set, at each scale, is at most
\[
         O\left(\frac{h^{1+b}(1+D/h^{1-\sigma})}
                          {h^\eta D/h}\right)
                      =O(h^{1+b+\sigma-\eta}).
\]
The sum is \(o(h^{1-\eta/3})\). A fixed number of additional exposures within a step fits the constant in the occupancy bound. Thus at every prefix there is a remaining failure. Its witness need not be the same at successive steps.

With the event of this block failure and legality still in the expectation, use the multiplier
\[
 h^{k\eta}\sum_{x\ {\rm not\ excluded}}\ \sum_{a=1}^h
                  {\bf1}_{a\ne Z_x} H_{x,a}(Z)^k .
\]
It is at least one on the event. For fixed \(k\eta>100\), the expansion at a prefix has total multiplier at most
\[
                   O(h^3)h^{k\eta}(C h^{-4\eta})^k<h^{-10}.
\]
Indeed, after each factor keep all indicators in the expectation and add only the newly prescribed letters to the pins. The conditions \(a\ne Z_x\) are retained without exposing any extra letters. A branch inconsistent with one of them can be dropped at any time. For the next step recompute the exclusions using the updated list. The product law charges only the new prescriptions along each branch. Iterating \(\lfloor h^{1+b}/(4k)\rfloor\) times yields the probability bound \(\exp(-\Omega_k(h^{1+b}\log h))\).

A fraction exceeding \(h^{-b/4}\) of failing blocks yields \(\gg nh^{-2-b/4}\) disjoint enlarged blocks. The same product comparison as before gives (2). By separation each failing block contributes only \(O(h^{1+\sigma})\) centers. The total number of offending centers is therefore
\[
       O\left(n h^{-1-\eta/3}+n h^{-1+\sigma-b/4}\right)+O_h(1)
                       =o_h(n/(hL_2))+O_h(1),
\]
as claimed.

## Which pairs to insert

Return to a word counted in the theorem with one of the initial records above. Write \(A\) for its difference set with \(Y'\). Remove from \(X\) the centers with \(|I_x\cap A|>h^{8\eta}\). The number removed is at most
\[
                O\left(h^{-5\eta+\sigma}|A|\right)
                        =o_h(n/(hL_2)).
\]
We can take the remaining number \(s\) of centers to be exactly \(\lfloor cn/(2hL_2)\rfloor\). Denote this reduced set again by \(X\). Fix just the description
\[
            A,\quad (Y_i:i\in A),\quad X,\quad (T_x:x\in X).
\]
In particular the old center heights \(a_x=Y_x\) are known. No phase record and no other old letters are part of the description.

For any current word \(Z\) reached from \(Y'\), use the following family of pairs at \(P=(x,a_x)\), \(x\in X\).

* Start with the raw pairs. Require all three heights at \(B,C,W\) to be ordinary.
* Require the columns of \(B,C,W\) to be outside \(A\) and have actual bits in \(Z\) equal to the phase \(T_x\) at those columns.
* Remove exact unordered endpoint pairs belonging to more than one center, deleting them from every such family.

The family can be recovered from the current actual bits and the description alone. It remains unchanged in every edit below. In fact the bit \(c_0(y)+T_x(i)\) is one at \(P\), zero at \(B,C\), and one at \(W\). Each leg flips it, as one coordinate is two and the other zero modulo four. Hence assigning the indicated endpoint letters preserves the actual bits of their columns. Also no pair can occur in \(Y'\). Otherwise it occurs in \(Y\), where the old center with these two endpoints would complete at \(W\) with the wrong owner color.

There are at least \(c_2 h^2\log^2 h\) pairs in the family at each center, with \(c_2>0\) fixed. Indeed at most \(2h^{8\eta}\) columns in \(I_x\) are lost to the actual-bit and difference-set restrictions, since the letters outside \(A\) have the old actual bits. At a fixed direction the multiplier ranges both have \(\gg h^{14\eta}\) members. Each exceptional height or excluded abscissa removes one multiplier value, or at most one value for each fixed value of the other multiplier. These costs are negligible. A duplicate across centers at displacement \(d\ne0\) requires
\[
                         d\cdot(U+V)=|d|^2 .
\]
At each direction this is a nontrivial linear equation in the multipliers, costing \(O(h^{-14\eta})\) of the pairs per other center. Only \(O(h^{3\eta+\sigma})\) centers can overlap by separation. These deletions preserve the asserted lower bound.

## The number of available edits

Suppose \(Z\) is a reached word outside the two exceptional sets in (2). Let \(j_0\) be its current number of matching pairs in the family, and suppose \(j_0\le s\log^2 h\). At each center \(Z_x\ne a_x\), since we never change columns of \(A\). We can discard all pairs at centers failing the two-letter estimate, losing \(o_h(s)\) centers for sufficiently large \(n\). On the remaining centers discard the hits in \(H_{x,a_x}(Z)\). This loses \(O_\eta(h^{-\eta}h^2\log^2 h)\) pairs per remaining center.

Also discard every pair with an individually blocked endpoint. At a fixed grid point there are
\[
                 O(h^{17\eta}h^{3\eta+\sigma})=O(h^{25\eta})
\]
possible pairs across the family. Thus the cost of this discard is at most
\[
             O\left(h^{25\eta}(n h^{1-\nu/5}
                               +n h^{1-e/5})\right)
                        =o_h(s h^2\log^2 h).
\]
Every surviving assignment gives a legal word. By the [singleton tests](component_replacement.md#one-load-for-partial-replacements) a new violation must use at least one of the changed black letters. A missing-corner color does not change. A test using just one changed black letter would have blocked it individually, and one using both would have been a hit.

Finally impose two restrictions to make the matching-pair count increase by exactly one.

* Avoid all endpoint columns of the \(j_0\) current matches. This costs \(O(j_0h^{1+25\eta})=o_h(s h^2\log^2 h)\) pairs.
* Do not assign an endpoint point that belongs to a family pair whose **other** endpoint already matches the current word. This includes a proposed pair with one endpoint already correct. For a given center \(x\), such an other endpoint is within \(O(h^{1+3\eta})\) columns of \(x\), even if it belongs to a different center's pair. There is one current point at each column and \(O(h^{25\eta})\) pairs through each such point. For the resulting endpoint there are \(O(h^{17\eta})\) candidate pairs at \(x\). Thus at most \(O(h^{1+45\eta})\) candidates are removed at this center.

The first restriction preserves every current match. A new match using just one edited endpoint is excluded by the second. A match using both new points must be the planted pair itself by deletion of duplicates. Both letters actually change. Consequently every such word has at least
\[
                         c_3 s h^2\log^2 h                      \tag{3}
\]
edits giving exactly \(j_0+1\) matches, for a fixed \(c_3>0\), uniform in the description. The bounds here take \(h\) large first and then \(n\) large at that height.

## Counting backwards

For this description let \(N_j\) count distinct words reachable at level \(j\). Start with all possible second words for the described inputs with the initial records. At each level use all the indicated edits on words outside the two exceptional sets and no edits on the exceptional words. Every reached word still admits a larger record. An output at level \(j+1\) has at most \((j+1)h^2\) incoming edits. Choose its last planted match from its recoverable family and restore two letters. These choices specify both the predecessor and the edit.

Take \(m=\lfloor c_4 s\log^2 h\rfloor\) for \(0<c_4<\min(1,c_3/2)\). From (2) and (3) we have
\[
       N_j\le \tfrac12 N_{j+1}
                 +2\lambda_Q^n\exp(-nh^{-1+b/10}),
                               \qquad 0\le j<m .
\]
At fixed \(h\), the total number of legal length-\(n\) words is at most \(P_h(n)\rho^n\) for a polynomial \(P_h\), by the finite history graph or its Jordan form. Therefore
\[
     N_0\le 2^{-m}P_h(n)\rho^n
                  +4\lambda_Q^n\exp(-nh^{-1+b/10}).
\]
Each word at level zero specifies at most one initial word for the description, by restoring all the recorded letters on \(A\). There are at most \(\exp(O(n(\log h)^{3/2}/h))\) descriptions by the binomial estimate, since \(X\subseteq A\). This is negligible against both negative exponents. Adding the initial exceptions proves (1).

The comparison has kept the original phases and their boundaries whenever they were unchanged in the second word. It used the actual legal words at each intermediate step. In particular there is no assumption on the maximum load after retaining dense intervals. The remaining difficulty is a different one. To exclude a leading component by (1), one would have to obtain the simultaneous change with the stated budget on enough words of that component, or estimate the words where no such change is possible.



## A smaller set of changes

There is a useful trade between the number of centers and the total number of edits. In the theorem and its long-piece version, set
\[
                 s_*=\lfloor n h^{-1-.13 b}\rfloor .
\]
Suppose at least \(2s_*\) centers meet the conditions, and the entire difference set has size at most \(C s_*\) for a fixed \(C\). Then the upper bound is
\[
                 O_h(1)\rho^n \exp(-c_*s_*\log^2 h)             \tag{4}
\]
for a fixed \(c_*>0\) and all sufficiently large \(h\).

Indeed retain exactly \(s_*\) centers after the initial removals. Centers near piece ends cost \(O(n h^{-2+\theta+3\eta+\sigma})+O_h(1)\) by spacing. Those near too many actual mismatches cost \(O(n h^{-1+\theta-5\eta+\sigma})+O_h(1)\). Both are \(o_h(s_*)+O_h(1)\), as are those lost to the difference set. The two-letter discard has the same property since \(\sigma-b/4=-.15b\). The single-letter loss still has a power saving because \(25\eta+.13b<e/5\). The other discards were per center or proportional to their number. Thus the same recurrence applies. The descriptions now cost \(\exp(O_C(s_*\log h))\) by the binomial estimate, and the two error terms with (2) are still negligible. This proves (4).
