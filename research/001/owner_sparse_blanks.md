# The cost of leaving a few columns empty in a simultaneous correction

13 December 2026

For a fixed cut whose greatest singleton rate is \(\rho\ge\lambda_Q\), let \(P(z)\) denote the log of the greatest recurrent rate when an empty column has weight \(z\), a singleton weight one, and the full list of owner tests is used. The [positive tests](segment_width.md#relative-obstructions) apply. In particular, an empty column cannot supply the extra black point needed to challenge the color of a missing corner. This is an auxiliary count without inserted doubles. We have \(P(0)=\log\rho\).

I combine the [fixed-cover estimate](owner_fixed_reset.md), [deletion code](owner_deletion_code.md) and the two planting arguments. Under the data hypotheses below I obtain the fresh fillings with a power saving on the number of empty columns relative to the number of centers. This gives a necessary inequality involving \(P(z)\) at an explicit positive \(z\). There is no passage to \(z=0\) by continuity at fixed height.

## Statement

Write \(L_2=\log\log h\). In hypotheses 1 to 3 of the [deletion rule](owner_deletion_code.md#data-and-deletion-rule) use
\[
 \zeta=10^{-18},\quad e_c=10^{-21},\quad d=10^{-23},\quad
                          t=10^{-26},\quad a=t/2 .
\]
Here \(e_c\) denotes the \(e\) of that rule. Strengthen the local length bound on \(K\) to \(h^{1.79}\) in each interval of at most \(30L\). In particular \(T\) has common slope, every error of either bit outside \(K\) belongs to \(X\), \(|X|\le C n L_2^2/h\) and every \(h\) consecutive columns contain at most \(h^t\) members of \(X\). Do not assume hypothesis 4 or any lower bound on the number of repairs.

**Filling.** In a component of rate \(\rho\), outside an exponentially small fraction of paths of length \(n\), for any such data one can delete a further set \(A\) of \(m\) letters by the shorter-leg rule, skipping some centers, and designate
\[
             O(nh^{-1-2a})+O_h(1)                               \tag{1}
\]
columns of \(X\cup A\) to leave empty. For a fixed choice of these sets there are at least
\[
                 (h/4)^{|X|+m-\#\mathrm{empty}}                  \tag{2}
\]
legal fillings by ordinary letters of phase \(T\) on the remaining columns of \(X\cup A\), keeping everything else original. Each center is charged at most \(h^d\) further deletions. There is no change inside \(K\).

**Growth.** Suppose that for arbitrarily large \(n\) at this fixed height, at least \(\rho^n\exp(-o(n))\) paths in such a component admit these data with at least \(cn/(hL_2)\) errors of either bit in \(X\) at spacing \(h^{1-\sigma}\), \(\sigma=10^{-24}\), for a fixed \(c>0\). Use the local phase condition of [pair planting](owner_planting.md#statement) at these centers or the long-piece version with the same phases there. Then at all sufficiently large such heights
\[
          P(\exp(-h^a))-P(0)\ \gg_{c,C}\
                            \frac{\log^2 h}{h L_2}.             \tag{3}
\]
Path counts and word counts differ by at most fixed-height factors, using a bounded initial history. This condition on paths is additional. In particular a large separated subset alone need not put **all** the other errors in the required cover or in a set as sparse as \(X\).

## Removing the old triples

Call the \(x\)'s within \(3h\) of \(K\) or in the exceptional intervals of [the typical deletion bound](owner_deletion_code.md#a-typical-bound-on-the-number-of-deletions-per-center) skipped centers. Leave them empty. The length-\(h\) minimum for the intervals and the local \(X\) bound give
\[
          O(nh^{-1-.21+t}+nh^{-1-d/200+t})+O_h(1)
\]
such columns. Indeed the \(3h\) enlargement costs at most a constant times the length of \(K\), and \(d/200=5t\).

Remove \(X\), then apply the deletion rule to conflicts only at the nonskipped centers. We get at most \(h^d\) deletions per center and each lies within distance \(h\) of the center, thus outside \(K\). These additional letters already have both colors correct. Consequently the rule has settled **all** the tests without a fresh black prescription. A change of the missing color can matter only at a nonskipped center. There are no remaining old triples forcing the opposite color there. A skipped center is empty. The other tests are positive in the black points.

Write \(J=X\cup A\), including the planned blanks. In any \(h\) consecutive columns there are \(O(h^{d+t})\) members of \(J\) by looking at the enlarged interval of possible centers. This bound also gives \(O(h^{1+d+t})\) per fixed multiple of \(L\).

## The loads for all fresh tests

Start temporarily with ordinary phase alphabets at all of \(J\), including skipped centers. Keep the original word elsewhere. Consider only tests prescribing at least one new black point. At a column \(v\in J\) use the load in (1) of [the fixed-cover proof](owner_fixed_reset.md#the-experiment), extending the list to **all** the tests, with assignments on \(J\) merged. We can ignore the tests with no fresh prescription for this calculation. Put
\[
    \nu=10^{-16},\qquad e_r=10^{-19},\qquad \tau=e_r/20.
\]
On each good length-\(L\) block with the usual margins, all loads are \(O(h^{-\nu/10})\) outside \(O(h^{1-\tau})\) intervals of length \(h\). A fraction \(O(h^{-e_r/4})\) of blocks and the end blocks may be omitted. The assertion holds simultaneously for the possible data and choices of further deletions. Here are details for this application.

1. For the owner triangles use \(M=J\) together with the errors in \(K\). Its size on the enlarged block is at most \(h^{1+e_r/3}\) by the local bounds. Extend intervals of \(K\) clipped by the margins to length \(h\) if necessary, or count them as the two possible truncated end intervals in the occupancy and residue bounds. In the latter convention do not add points of \(J\) to \(K\). The central columns are farther than \(h\) from these ends. The locations of changes of intercept have one designated column in \(K\) by the deletion convention. Using the distance-one enlargement solely in the counts of positions near a jump has no effect on the proof, since actual letters outside \(K\) still have both colors correct after the replacement. Thus the fixed-cover proof gives the assertion, with the extra terminal intervals contributing at most two to each progression bound.

2. For hidden rectangles, mixed comparisons and six-point comparisons use [the geometric calculation for a separated set](owner_source_alternative.md#removing-all-the-geometric-comparisons). Here some of the other prescriptions are fresh rather than old. In the factor expansion a fresh prescription has the numerical weight \(3/h\) even if the original letter at that column was supplied. Only supplied old letters outside \(J\) can count as pins. Thus each unpinned role costs the same upper weight, with no extra original exposures for the fresh roles. Complete pinned triples still have unique completions in the sense used there, since the old pins belong to a legal word. For a fixed \(J\) the factor bound off the same exceptions is unchanged. Use the full first-rectangle sum when at most one other private point in the target rectangle is supplied. When the two other private points of the target rectangle are supplied, merge identical witnesses at fixed target height and completion before multiplying by the whole first-rectangle sum. Alternatively the row cap permits paying just the target charge and dropping the first rectangle in this two-pin case. This is also the convention of [the two-sided estimate](bridge_two_sided.md#one-factor). The same single-factor iteration excludes \(h^{1-\tau}\) failed sites at spacing \(h^{1-\sigma}\). The cost of the union over \(J\) is at most \(\exp(O(h^{1+d+t}\log h))\), absorbed by the negative exponent of order \(h^{1+e_r}\log h\). A maximal separated set gives the length-\(h\) cover.

3. For the vertical alternative exclude the \(2h\)-neighborhood of \(K\), covered by \(O(h^{.79})\) such intervals locally. Outside it all nearby kept letters have both colors correct and lie on a common piece. With a kept neighbor the [vertical estimate](owner_source_alternative.md#the-vertical-comparison) applies directly. The set of candidate old rows at each gap uses only the exceptional rows of the cut. Thus it can be tested on all original neighbor letters before specifying \(J\). A fresh neighbor costs \(h^{-1+o(1)}\) at the target, since for each of \(h\) target heights there are only divisor choices of the vertical change and the two letters cost \(9/h^2\). There are \(O(h^{d+t})\) such neighbors.

For these estimates one may work on a fixed partition into consecutive length-\(L\) blocks. The per-block product bounds before passing to path probabilities hold for each fixed start. A fraction \(h^{-e_r/4}\) of unsuccessful blocks gives \(\gg n h^{-2-e_r/4}\) disjoint enlarged failures and the same product comparison as in the fixed-cover proof. This avoids inferring a bound for a prescribed partition from a bound averaged over all starts.

## Completing the filling

Leave empty every site of \(J\) in an unsuccessful block, an end block or the indicated exceptional intervals, along with the skipped sites. The extra cost is
\[
        O(nh^{-1+d+t}(h^{-e_r/4}+h^{-\tau}))+O_h(1).
\]
Together these counts give (1). Making these columns empty cannot add tests. In particular if a missing corner is in such a column, that column can no longer supply an owner conflict.

At each remaining fresh site ban a row individually when its inner sum in the load is at least one. Remove assignments using banned rows. The sum of probabilities of the remaining assignments at a site, **including** the individual bans, is \(O(h^{-\nu/10})\) under the original independent ordinary alphabets. Indeed the atoms are at most \(3/h\), and each uncapped prescription has been charged at that rate. All events use at most six independent variables. Twice their probabilities give valid local lemma parameters, since the sum of neighboring parameters is \(o(1)\). The product lower bound on avoidance is \(\exp(-O(h^{-\nu/10})|J_{\rm filled}|)\). Each alphabet has size \(h/2-o(h)\), proving (2). The old-only tests were settled before taking this product.

## The count with empty columns

Set \(z=\exp(-h^a)\) and \(r=\exp P(z)\). The total number of legal words with at most \(B=O(n h^{-1-2a})+O_h(1)\) empty columns is at most
\[
                       z^{-B}P_h(n)r^n                          \tag{4}
\]
by summing their weights in the finite history graph and using its Jordan form, with \(P_h\) a polynomial at fixed height. We use no estimate on the dimension. The extra log cost is \(O(nh^{-1-a})+O_h(1)\).

For \(m>\epsilon n\log h/(hL_2)\), where \(\epsilon>0\) is a sufficiently small fixed number, complete the empty positions artificially with a deterministic ordinary row of their indicated phase. Apply [the deletion code](owner_deletion_code.md#the-bounds) to this completed output. The code permits illegal outputs. It also works for the skipped centers. Its only uses of the run are the bound per center and the existence and order of witnesses of the actual deletions. Those witnesses still have both opposite points present at the time of deletion. No extra specification of the skipped centers is required to reconstruct the input. Given a word with blanks, artificial completion costs at most \(h^B\) possibilities. Conversely any exceptional completed output has at most \(\sum_{i\le B}\binom ni\) possible blank patterns. This costs \(\exp(O(nh^{-1-2a}\log h)+O_h(1))\), negligible in its exceptional count even with the trivial input bound from the code.

For each \(m\), counting input-output pairs by (4) and the code and dividing by (2) therefore bounds the nonexceptional input count by
\[
 P_h(n)r^n\exp\big(O(n L_2^2\log h/h+m)+O_h(1)
                                  -(\zeta/40)m\log h\big).
\]
Here the \(O(m)\) also absorbs the factor \(4^m\). For sufficiently large \(h\) this saves \(\gg_\zeta \epsilon n(\log h)^2/(hL_2)\) in the exponent. Sum over at most \(n+1\) values of \(m\).

For smaller \(m\) use either [pair planting](owner_planting.md) or [triple planting](owner_triple_planting.md). Take the more numerous of reference errors and the remaining actual errors among the given centers. Omit the empty centers, costing \(o_h(n/(hL_2))+O_h(1)\). The chosen letters at the other centers are ordinary of the indicated phase. Here are the details for using the arguments with blanks and a larger edit budget.

* The total difference set has size at most \(2\epsilon n\log h/(hL_2)\) for sufficiently large \(h\). Include the blank locations in this set and record them. The initial pruning of centers with too many changes in their neighborhood costs \(O(h^{-5\eta+\sigma})\) times the size of this set by spacing. This is negligible. The remaining centers can be taken to have a common size \(\lfloor c n/(4hL_2)\rfloor\) in either proof.
* No edit touches a blank. In the pair family the missing column also avoids the difference set. In the triple family the missing column is the corrected center, which is occupied. Thus the same families are forbidden in the original word and comply with the intended colors in the new word. The same editing and incoming bounds hold.
* For the larger records, include the blanks as exceptional sites and specify their locations. Under each independent product allow dummy ordinary letters at those sites, ignoring them in the positive tests. A blank never serves as a pin, black prescription or conflicting owner at the missing point. This can only drop terms in the conditional upper bounds. In particular the complete supplied triples at a shared point still number at most one by the six-point test. At the one-letter estimate count only occupied columns and allow arbitrary dummy bits at blanks within the exceptional budget. The cost of all records still fits the larger budgets since \((\log h)/L_2=o(h^\theta)\) with \(\theta=\sigma/100\). Thus the three exceptional estimates for intermediate words still hold, with harmless constant factors. Each word at fixed blank locations gives at least one product word, which suffices for upper bounds.
* At the terminal level use (4). The descriptions of differences, old letters, phases and blanks cost \(\exp(O(\epsilon n(\log h)^2/(hL_2))+O_h(1))\) by the binomial estimate. The constants in the edit lower bound are independent of \(\epsilon\). Thus for a sufficiently small fixed \(\epsilon\) the backwards count still saves a constant times \(n(\log h)^2/(hL_2)\) against \(r^n\). The intermediate exceptional terms are exponentially smaller than \(\rho^n\) after these costs.

This proves (3) since the hypothesis supplies \(\rho^n\exp(-o(n))\) inputs along a subsequence. The negligible classes include the atypical paths of the filling estimate. All polynomial factors disappear on taking the log and dividing by \(n\) at fixed height.


## Using disjoint intervals on a path

There is a more local version of (3). It does not require forbidding even a single bad finite word on the whole path. Put \(c_0'=10^{-20}\) and \(W=L\lceil h^{c_0'}\rceil\). Replace the global data hypothesis by a choice of **disjoint intervals of length \(W\)**. On each selected interval require the same data, with the budgets in windows of at most \(30L\) checked within that interval. Allow different slopes on different intervals and impose no extra conditions off the intervals. Use \(\sum |X|\le C nL_2^2/h\) in total and require at least \(cn/(hL_2)\) separated errors as before in the union of these \(X\)'s. Then (3) still holds under the same path count hypothesis. In this version the local phase condition at the centers can be omitted.

In the first and last \(10L\) columns of each selected interval leave every member of \(X\) empty and skip the deletion rule there. The cost is \(O(nh^{-1-c_0'+t})\), within (1). Use the unchanged letters off the selected intervals. An additional deletion is within \(h\) of a nonskipped center. Thus all changed letters except blanks have their tests wholly inside a selected interval. The experiments on the margins for the load calculation may assign ordinary letters even to the sites being left blank there. No violation can be created solely by changing occupied columns to blanks. The block partition used for the probabilities can still be fixed before selecting the intervals. All blocks meeting a nonempty change have room for their \(2L\) margins. The \(X\)-density bounds incur at most a constant factor on blocks cut by the ends. This proves (1) and (2) in this version as well.

Drop proposed planting centers in the end strips and within \(20 h^{1+3\eta}\) of \(K\), where \(\eta=10^{-22}\) is the planting parameter. The latter neighborhoods have total length \(O(nh^{-.21+3\eta})\) by thickness. The local \(X\) bound makes the total loss \(o_h(n/(hL_2))\). Near each remaining center the phase is constant in its intercept, and there are only \(O(h^{3\eta+t})\) errors in its neighborhood \(I_x\), fewer than \(h^{8\eta}\). This verifies the local hypothesis. The small \(m\) proof is unchanged.

For large \(m\), the following details justify the use of the code on selected intervals.

* The extra description of the interval endpoints and slopes costs \(\exp(O((n/W)\log W)+O_h(1))\). In decoding, treat the deletions assigned to centers within \(15L\) of the ends as difficult and record them directly. There are \(O(nh^{-1-c_0'+t+d})\) such deletions, with \(c_0'-t-d>e_c/10\). All other centers used for local estimates have room for the \(10L\) margins even with the fixed block partition. A dependency on a difficult deletion is allowed by the level code. The original word on the complement of the selected intervals is visible without any choices.
* For counting exceptional outputs one may discard the initial words outside the [product cover](bridge_products.md) first, since they already have exponentially smaller rate. Use the alphabets of one such covering product on the complement. On the selected intervals use the products for \(U\) of [the deletion code](owner_deletion_code.md#line-counts-and-the-word-used-for-decoding). The number of records including this choice and the product sizes still have the bounds used there. In detail the cover on the complement costs \(O(nG\log h/h)\) in the logarithm for \(G=(\log h)^2L_2^2\), and uses \(O(nG/h)\) full alphabets. Inside the intervals at most \(O(n h^{-1+e_c/4})\) full alphabets suffice. All other sites have \(h/2+O(1)\) letters. Their combined log cost above \(n\log\lambda_Q\), including records, is \(O(n h^{-1+e_c/4}\log h)+O_h(1)\). Independence on disjoint enlarged blocks is preserved. The same calculation for a fraction \(h^{-e_c/4}\) of failed blocks, measured against the total number of length-\(L\) blocks, proves the exceptional estimate. We do not use the global covering product to decode a nonexceptional output. Charging it there would be too expensive.

Thus the large \(m\) estimate holds too. This version still requires local sparsity outside \(K\) in the selected intervals. It allows arbitrary behavior, even a different preferred slope, between them.

## A consequence for the cost of filling an empty column

The proof gives a statement without a positive blank weight. Under the path hypothesis for either version, let \(\mathcal V_n\) be the legal length-\(n\) words in the same cut with at most \(C_1 n h^{-1-2a}+O_h(1)\) blanks, for the constant supplied by (1). Put
\[
                         D_h=\frac{\log^2 h}{hL_2}.
\]
Along the subsequence of the path hypothesis,
\[
                   |\mathcal V_n|\ge \rho^n\exp(c_5 nD_h)
\]
for some constant \(c_5>0\) at all sufficiently large heights and sufficiently large \(n\) there. Indeed, use the actual count \(|\mathcal V_n|\) instead of (4), both in the terminal level of the planting argument and in the large-deletion comparison. The terminal edits preserve the blank set.

Consequently, except for an exponentially small fraction of \(\mathcal V_n\), **every** conversion to a legal singleton word at this cut changes more than
\[
                      c_6 n\frac{\log h}{hL_2}                  \tag{5}
\]
columns, even allowing the conversion to change letters arbitrarily far from the blanks. Count a blank as one symbol. The number of all-singleton words is at most \(P_h(n)\rho^n\). Write \(u=c_6\log h/(hL_2)\). The ball of radius \(un\) in the alphabet of size \(h+1\) has size at most
\[
      \sum_{j\le un}\binom nj h^j
        \le (n+1)\exp(nu\log(eh/u))
        \le (n+1)\exp(3c_6 nD_h)
\]
for large \(h\). Choose \(3c_6<c_5\) and use the union bound. If \(\rho\) is the global maximum, the same proof permits the resulting word to use **any** balanced cut, since their number is constant at fixed height.

Dividing (5) by the blank bound gives a cost at least of order \(h^{2a}\log h/L_2\) changed columns per blank. Thus a uniform repair bound even of order \((\log h)^C\) changes per blank, for any fixed \(C\), would rule out the path hypothesis. The conclusion is about the enlarged family \(\mathcal V_n\). For small \(m\) the first word made by the deletion rule can of course be close to its original word. The count uses the subsequent edits too.

## A matrix test for the positive-weight question

On the full finite history graph allowing blanks let \(A_0\) count the singleton transitions and \(B_0\) the blank transitions. States with blanks cannot be recurrent for \(A_0\), since \(L\) singleton steps flush them. Thus \(\operatorname{spr}(A_0)=\rho\). For \(\lambda>\rho\) put
\[
          H(\lambda)=(\lambda I-A_0)^{-1} B_0
             =\sum_{k\ge0}\lambda^{-k-1}A_0^k B_0 .
\]
This matrix counts a stretch of singletons followed by exactly one blank. At fixed \(z>0\),
\[
 P(z)<\log\lambda\quad\Longleftrightarrow\quad
                   z\,\operatorname{spr}(H(\lambda))<1.
\]
Indeed the nonnegative series of all paths discounted by \(\lambda\) factors as the sum of the powers of \(zH(\lambda)\) followed by the series for a final singleton stretch. The latter converges and contains the identity. Hence convergence of every entry is equivalent on the two sides. For a nonnegative matrix the series of powers converges exactly below spectral radius one, by the matrix geometric series and a nonnegative Perron vector.

In particular (3) forces \(\operatorname{spr}(H(\rho\exp(c_7 D_h)))\ge\exp(h^a)\) for some fixed \(c_7>0\). This formulation includes arbitrarily many nearby blanks. Looking only at a single blank between two histories of a maximizing singleton component could miss them.

## What this leaves

A uniform upper estimate \(P(\exp(-h^a))-P(0)=o(\log^2 h/(hL_2))\) would exclude the path hypothesis with this sparse cover. At fixed \(h\) a positive blank weight connects histories using empty intervals, and it can give a larger rate. The argument has no bound of the required strength on that increase. Nor have I shown the data hypotheses for an arbitrary competing component. In particular the available interval cover for marks does not supply the required \(h^t\) local bound off \(K\).
