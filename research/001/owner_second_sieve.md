# A singleton completion with \(O(hL\log L)\) disagreements

13 December 2026

Write \(L=\log\log h\) and \(Q(t)=\binom t2\bmod2\). The [completion with few disagreements](owner_second_extension.md#a-completion-with-few-disagreements-in-the-whole-word) uses the average size of a divisor count to pay for certain low fillers. Here I make all those divisor counts bounded. The price is a smaller fixed fraction in the growth rule.

**Theorem.** There is an absolute \(\kappa>0\) with the following property for every fixed \(0<\delta<10^{-4}\). At arbitrarily large heights \(h\) there is a legal bi-infinite singleton word \((y_x)_{x\in\mathbb Z}\) with the full remote owner graph of the balanced cut \(Q\), satisfying
\[
                 \#\{x:Q(y_x)\ne Q(x)\}=O(hL\log L).
\]
There is a specified list of \(O(hL\log L)\) of its points on which the [projection rule](owner_small_divisors.md#the-projection-operation) with cutoff \(\kappa h\) grows from a prefix of length at most \(h^{2-\delta}\) to an interval of length \(\gg h^2\). One may require all first points to agree with the phase and all second points to disagree. The witnessing projections use the original colors at both tested columns, and those two colors agree with the phase.

In particular even a bound of order \(hL^2\) on all phase disagreements would allow this growth. This result concerns a fixed fraction of lost rows. It does not address a rule requiring the loss of nearly every available row, nor does it put the word in a component of maximal rate.

## The experiment

Use the [second-point construction](owner_marked_second_example.md) with the [actual-color changes](owner_second_extension.md#a-variant-with-the-original-colors-at-both-tested-columns). I recall the parameters that matter here.

* \(P=2^n\prod p_i\), with \(\lfloor n/(50\log n)\rfloor\) distinct primes from \([n,n^2]\), and \(h=128P+2\). In particular \(h\equiv2\bmod8\), \(Q\) is balanced, and the sum of reciprocals of the odd prime divisors of \(4P\) is \(O(1/\log n)\).
* Each stage \(a\) goes from \(W_a\) to \(D_a=f_aW_a\), where \(f_a\ge2\) and \(D_a=W_{a+1}\) when there is a next stage. The start is \(h^{2-\delta}/2\). Stop after surpassing \(W_*/4\) for \(W_*=hP/64\), as in the actual-color variant. There are \(O(L\log L)\) stages.
* Stage \(a\) has at most \(\lceil f_a\rceil=h^{o(1)}\) moduli \(q\mid P\) in \(32D_a/h<q\le64D_a/h\), each divisible by \(2^{\lfloor .99n\rfloor}>h^{.92}\). Each candidate start lies in
  \[
                     [W_a/4,W_a/2)\cap4q\mathbb Z.
  \]
  As in the variant, omit multiples of \(4P\) and intersections between the progressions. Before any omissions the total number of candidates in a stage, counted with their moduli, is \(O(h)\) since each progression has \(O(1+h/f_a)\) candidates. After omissions the construction supplies at least \(\lfloor10^{-7}h\rfloor\) starts in each stage.
* Fix \(m=\lfloor\alpha h\rfloor\) distinct surviving starts per stage with \(0<\alpha<10^{-7}\) an absolute constant to be chosen. At each \(i\) put the slot
  \[
                     (i,u_i),\qquad(i+2,u_i+2q_i).
  \]
  A target \(v\in[W_a,D_a]\cap4P\mathbb Z\) receives the row \(u_i-(v-i)/q_i\) from every slot of stage \(a\). As before the desired heights lie in \([h/2,3h/4]\) and satisfy \(u_i\equiv4\bmod8\).

The change will be to sample the heights **independently**, from smaller sets. We can no longer use the greedy height exclusion or the old estimate for repeats of projected rows. We give replacement estimates for both. Delete the later slot of every conflict between stages involving a tilted triple with one whole slot as a leg. Within a stage delete one of the two slots in each such conflict. All other deletion and filling rules will be those of the previous completion.

## An elementary sieve for the heights

For a modulus \(q\) the six positive linear forms whose divisor counts we need to bound are
\[
                 h-u,\quad u-1,\quad h+u-2,
                   \qquad\text{and the same three at }u+2q .       \tag{1}
\]
They are at most \(2h\). At 2 the residue \(u\equiv4\bmod8\) fixes the valuations at \(1,0,2\) in each triple. For every odd prime \(p\le29\), choose a residue of \(u\bmod p^4\) avoiding the at most six roots of (1) modulo \(p^4\). Combine these conditions into one progression modulo the absolute constant \(B=8\prod_{3\le p\le29}p^4\), with the product over primes. For a small absolute \(\beta>0\) put \(z=h^\beta\). For primes \(29<p\le z\) forbid the residues given by the list
\[
                      R_q=(h,1,2-h,h-2q,1-2q,2-h-2q).
\]
The allowed set \(\Omega_q\) consists of the integers in \([h/2,3h/4]\) meeting all these conditions. Each form in (1) then has a bounded number of prime factors counted with multiplicity. In fact the small primes have bounded valuations and at most \(\log(2h)/\log z\) factors exceed \(z\). Thus the divisor counts of the forms and of products of two of them are bounded by absolute constants.

Here is the counting estimate we use, including for two translated sets of conditions. Suppose each prime \(29<p\le z\) forbids \(\nu_p\le12\) distinct residues. Write
\[
                         \Phi=\prod_{29<p\le z}(1-\nu_p/p).
\]
In the interval above, with or without one additional congruence modulo \(B\), the number avoiding all these residues is \(\asymp h\Phi\), where \(\Phi\gg(\log h)^{-C}\) for an absolute \(C\). The congruence, when used, specifies one residue class.

For a proof split the primes into blocks \(z^{2^{-j-1}}<p\le z^{2^{-j}}\) for \(j\ge0\), keeping only \(p>29\) and stopping when the upper end is at most 29. The sum of \(1/p\) in each block is bounded by an absolute constant. Indeed \(\binom{2k}{k}\le4^k\) bounds the number of primes in \((k,2k]\) by \(2k\log2/\log k\) for \(k\ge2\). Summing on dyadic intervals intersecting \((t,t^2]\) gives the assertion. There are \(O(\log\log h)\) blocks. Hence the factor \(\Phi_j\) of \(\Phi\) in a block is bounded below by an absolute constant, proving also the bound for \(\Phi\).

For an integer \(u\) let \(N_j\) be the number of forbidden prime conditions met in block \(j\). Put
\[
    r_j=2A(j+1),\quad U_j=\sum_{s=0}^{r_j}(-1)^s\binom{N_j}{s},
                \qquad E_j=\binom{N_j}{r_j+1},
\]
where \(A\) is a large absolute integer. The binomial identity for truncated alternating sums gives \(0\le U_j-{\bf1}_{N_j=0}\le E_j\). Thus the full indicator lies between
\[
                    \prod_j U_j-\sum_j E_j\prod_{l\ne j}U_l
                        \quad\text{and}\quad \prod_j U_j .
\]
First take expectations with independent uniform residues modulo each prime. Then
\[
       {\mathbb E}E_j\le
           \frac{(\sum_{p\text{ in block }j}\nu_p/p)^{r_j+1}}
                {(r_j+1)!}\le 2^{-j-5}\Phi_j
\]
by taking \(A\) large enough, since the numerator has a bounded base. Also \(\Phi_j\le{\mathbb E}U_j\le\Phi_j+{\mathbb E}E_j\). Independence between blocks now puts both expectations between \(\Phi/2\) and \(2\Phi\).

To transfer each expanded sum to the interval, a selected set of primes has squarefree product
\[
                         d\le z^{\sum_{j\ge0}(r_j+1)2^{-j}} .
\]
Fix \(\beta\) so small that \(d\le h^{1/4}\). Its conditions specify at most \(d\) residues modulo \(d\). By the Chinese remainder theorem each residue has the independent main term, with error \(O(1)\), when counted in the interval or the fixed progression. In each expanded product each \(d\) occurs at most once, since the prime subset is recovered from \(d\). The total error over the displayed bounds is \(O((1+\log\log h)h^{1/2})=o(h\Phi)\). This proves the estimate without any distribution hypothesis on the forms.

## Overlap under a translation

Let \(\Phi_q\) be the product using the distinct residues of \(R_q\) at each prime. Choose \(u_i\) uniformly from \(\Omega_{q_i}\), independently over starts. Each height atom is at most \((\log h)^C/h\) after enlarging \(C\). For two distinct slots with moduli \(q,q'\) and an integer \(a\), define
\[
 \begin{aligned}
    G(t)&=\prod_{\substack{29<p\le z\\p\mid t}}(1+2/p),\\
    H_{q,q'}(a)&=\prod_{\rho\in R_q,\ \sigma\in R_{q'}}
                           G(a+\sigma-\rho).
 \end{aligned}                                                     \tag{2}
\]
Use all 36 factors, including repetitions, and all indicated primes for \(G(0)\). We claim
\[
                     \Pr(u_i-u_j=a)\ll H_{q,q'}(a)/h .             \tag{3}
\]
Indeed count possible \(u_i\) by forbidding \(R_q\cup(a+R_{q'})\), dropping the small congruences and the interval condition on \(u_j\) for this upper bound. Divide by \(|\Omega_q||\Omega_{q'}|\gg h^2\Phi_q\Phi_{q'}\). If the two sets of residues have respective sizes \(r,s\le6\) and overlap \(b\) at \(p\), their factor in the product ratio is
\[
             \frac{1-(r+s-b)/p}{(1-r/p)(1-s/p)}
                          \le1+2b/p\le(1+2/p)^b .
\]
Each coincidence occurs among the factors in (2). This proves (3).

For any arithmetic progression of \(T\) integers with nonzero step dividing \(4P\) in absolute value,
\[
           \sum_{a\text{ in the progression}}H_{q,q'}(a)^2
                             \ll T+(\log h)^{C_1} .                \tag{4}
\]
To see this, it suffices by Hölder with 36 factors to give the same bound for \(G(t)^{72}\) on an arbitrary translate. Primes dividing the step contribute a bounded factor since the sum of their reciprocals for \(p>29\) is bounded. For the other primes bound \((1+2/p)^{72}\le1+C_2/p\) with an absolute \(C_2\), expand over squarefree products \(d\) of these primes, and count multiples of \(d\) in the progression by \(T/d+1\). This gives at most a constant times
\[
             T\prod_{29<p\le z}(1+C_2/p^2)
                       +\prod_{29<p\le z}(1+C_2/p).
\]
The first product is bounded and the second is at most a fixed power of \(\log h\) by the block estimate. This includes progressions containing zero.

## Distinct rows at every target

Fix a stage and one of its targets \(v\). A coincidence between slots \(i\ne j\) requires
\[
                   u_i-u_j=(v-i)/q_i-(v-j)/q_j .
\]
Fix \(i\). For each \(q_j\) let \(j\) range over **all** candidates for that modulus before omissions. The right side runs through a progression of step four. By (4) the sum of the squared weights \(H_{q_i,q_j}^2\) over all these candidates and moduli is \(O(h)\). Indeed the total number of candidates is \(O(h)\), and \(h^{o(1)}\) moduli times the additive error in (4) contribute \(o(h)\). By Cauchy the sum of weights over the actual other \(m-1\) starts is \(O(\sqrt{mh})\). Hence by (3) the expected number of coincident pairs is \(O(m\sqrt{\alpha})\).

Let \(X_v\) count the distinct rows. Since \(m-X_v\) is bounded by the number of coincident pairs, \({\mathbb E}X_v\ge7m/8\) for small enough fixed \(\alpha\). Changing one height affects \(X_v\) by at most one. Reveal the \(m\) independent heights in turn and take the martingale of conditional expectations. Each difference \(Z\) is conditionally centered and lies in \([-1,1]\) by the change bound. Thus its conditional exponential moment at \(t\) is at most \(\cosh t\le e^{t^2/2}\), by convexity and the power series. Multiplication of these bounds by conditioning, with \(t=-1/8\), gives
\[
                              \Pr(X_v<3m/4)\le e^{-m/128}.
\]
There are only \(O(h^2)\) stage-target tests in total, since their intervals have disjoint interiors in a range of length \(O(h^2)\). With probability tending to one all targets have at least \(3m/4\) distinct rows before deletion.

## Tilted triples with a whole slot as a leg

Write \(i\) for the start of the slot giving the leg and the turn. The third point is in another slot \(j\). Its horizontal offset from the turn must be divisible by \(q_i\). All starts and moduli are multiples of four, so the two offsets in the slots must be equal, say \(e=0\) or 2. Thus \(q_i\mid j\), and perpendicularity gives
\[
                  u_i-u_j=(j-i)/q_i+e(q_j-q_i).                 \tag{5}
\]
Also \(|j-i|\le hq_i\). For fixed \(i,e\), and each \(q_j\) in any given stage, the candidates satisfying \(q_i\mid j\) lie in a progression of step \(\operatorname{lcm}(q_i,4q_j)\). Over all such candidates before omissions, (5) has step \(\operatorname{lcm}(q_i,4q_j)/q_i\), a divisor of \(4P\). Hence the same \(O(h)\) sum of squared weights holds in each stage separately by (4). If there are \(N\) actual eligible starts in that stage, the expected number of these conflicts for the given \(i,e\) and stage is \(O(\sqrt{N/h})\) by (3) and Cauchy.

Charge each conflict to the later stage, counting a within-stage conflict there too. For stage \(a\) there are two contributions.

* If \(i\) lies in stage \(a\) and \(j\) lies in stage \(l\le a\), then
  \[
                  N\le\min(m,1+W_l/(4q_i))
                           \le \min(m,1+h2^{l-a}) .
  \]
  Here we count distinct multiples of \(q_i\) in the possible start interval, regardless of \(q_j\). For each \(i,e\), summing \(O(\sqrt{N/h})\) gives \(O(\sqrt\alpha(1+\log(1/\alpha)))+o(1)\), splitting at \(a-l=\lceil\log_2(1/\alpha)\rceil\) and summing the geometric tail. The rounding cost is \(O(L\log L/\sqrt h)\).
* If \(i\) lies in stage \(l<a\) and \(j\) in stage \(a\), then \(j\ge W_a/4\), \(i<D_l/4\), and \(j-i\le64D_l\). Thus \(D_l\ge W_a/257\), leaving at most eleven earlier stages by doubling. Each has \(m\) possible turns of each offset, and for each turn the bound is \(O(\sqrt\alpha)\) using \(N\le m\).

Let \(Y_a\) count all these conflicts charged to \(a\). We have
\[
             {\mathbb E}Y_a\ll m\sqrt\alpha(1+\log(1/\alpha))+o(m).
\]
All constants so far are independent of \(\alpha,\delta\). Choose \(\alpha>0\) sufficiently small that the earlier bound on \({\mathbb E}X_v\) holds and \({\mathbb E}Y_a\le m/16\) for large \(h\).

The variance is \(O(h^{1+o(1)})\). In fact there are \(h^{1+o(1)}\) slots in all. Indicators involving disjoint pairs of slots are independent. Two indicators on the same unordered pair have joint probability at most \((\log h)^C/h\) by the atom bound, with only \(O(1)\) indicators per pair. For two pairs sharing just one slot, condition on its height. The other two heights are independent and each has one prescribed value, giving joint probability at most \((\log h)^{2C}/h^2\). Summing over pairs and triples proves the claim, including diagonal variance terms. By Chebyshev and a union bound over stages, with probability tending to one \(Y_a\le m/8\) in every stage. The deletions charged to a stage therefore cost at most \(m/8\) of its slots. Deleting the later slot of a cross-stage conflict suffices because removing either participating slot destroys the triple.

## Completing the word

Here are the exact inputs needed from the previous proofs for the remaining checks. We may test every potential filler at its allowed positions before any deletion. For a fixed bounded number \(k\) of distinct slots the joint atom is at most \(h^{-k}(\log h)^{Ck}\). In particular a prescribed height difference between two slots has probability at most \((\log h)^C/h\) by conditioning. Consequently the counts based on heights in the two earlier notes acquire only \(h^{o(1)}\) factors. More explicitly, the following exponents are upper bounds for the expected costs, up to \(h^{o(1)}\).

| Tests | Power of \(h\) | Argument |
|---|---:|---|
| Old tilted triples of short span, vertical alternatives, and old mixed comparisons in short span using at least three slots | \(.54\) | [Short spans](owner_marked_second_example.md#removing-the-remaining-violations) |
| Old mixed comparisons in long span with at least three slots, or with two whole slots at any span | \(.18\) | [Long spans and the two-slot equations](owner_marked_second_example.md#removing-the-remaining-violations) |
| Two old points in distinct slots and one filler at either extreme | \(.9\) | [Turn counts](owner_second_extension.md#tilted-triples) and reflection |
| Nonhorizontal integral lengths between old points or between an old point and a prescribed high filler | \(.98\) | [Integer lengths](owner_second_extension.md#integer-lengths-between-old-points) |
| Two fillers at the same extreme on different chords, with two old points | \(.8\) | [Mixed equations](owner_second_extension.md#mixed-comparisons-with-fillers) and reflection |
| Turn at an old point with one low and one prescribed high filler | \(.98\) | [Extreme turns](owner_second_extension.md#triples-their-completions-and-vertical-rivals) |
| One arbitrary high filler and three old points in a mixed comparison | \(.46\) | [Three old points with a high filler](owner_second_extension.md#verification-with-the-enlarged-set-of-high-positions) |

Thus all these tests together cost \(o(h)\) slots in expectation over the whole construction. A long old tilted triple must have a whole slot for a leg, already handled by (5). The proof that the surviving low-triple completions are distinct uses precisely the absence of the triples in (5). All strip, parity and congruence arguments, in particular for mixed comparisons with a prescribed high position, are unchanged since the chosen height congruence is still \(4\bmod8\).

Use the [four rules for forcing low positions](owner_second_extension.md#choosing-which-high-fillers-to-keep) and the prescribed high positions of that construction. Every product entering those counts uses at most two of (1), repetitions allowed. Thus we force only \(O(1)\) extra low columns per original slot. Fill after all deletions, taking the default low or high filler according to \(Q(x)\) except for these extra low columns. The previous verification covers every resulting comparison, including any using the freed columns and newly forced fillers. Hence the bi-infinite word is legal and its total phase disagreements are \(O(hL\log L)\), counting also every original slot.

The bounds on \(X_v,Y_a\) hold simultaneously with probability tending to one. By Markov the further deletions can then be kept below \(m/8\) in total. Each tested column retains at least \(3m/4-m/8-m/8=m/2\) distinct rows from its stage. Take \(\kappa=\alpha/4\). Both prescribed target colors are unchanged, the first and second slot points still obey the required order of agreement and disagreement, and the original radius-\(h\) enlargement covers the next stage since the targets are spaced by \(4P<h\). Iteration reaches length at least \(W_*/4\), as claimed.
