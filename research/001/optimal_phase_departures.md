# How often an optimal board leaves all four parity patterns

The statements here concern the unrestricted count \(a_h(m)\) on the labeled grid. There is no weight or restriction on the counted boards. Throughout \(h\) is sufficiently large and fixed first, and \(m\to\infty\). Define
\[
       R=\frac{\log^4 h}{h},\qquad
       D_P=\frac{45}{\pi^4},\qquad
       D_Q=\frac{144}{5\pi^4}+\frac{4}{3\pi^2}.
\]
The strict gap \(D_P-D_Q>0\) comes from the [comparison of protected phases](phase_cost_comparison.md).

For each interval of \(h\) columns compare the parity of its singleton rows with the four functions \(t(x)=u x+v\bmod 2\). Ignore double columns when counting disagreements. Call the interval bad if **each** function disagrees with more than \(\delta h\) of the singletons. Allow the comparison function to be chosen anew in each interval. Let \(B\) be the number of bad intervals, counting overlapping intervals.

**Theorem.** There are absolute constants \(\delta,\eta,c>0\) such that at all sufficiently large fixed heights the fraction of optimal boards with \(B\le\eta Rm\) is at most
\[
                           O_h(1)\exp(-cRm).                    \tag{1}
\]
This includes all balanced row partitions. In particular a typical optimal board needs intervals far from constant **and** alternating parity even if allowed to change the phase many times. Here are rate bounds underlying (1). Put \(\Delta=D_P-D_Q\). The bad-interval upper tail is not needed.
\[
 \begin{aligned}
  a_h(m)&\gg_h m^{q_h}\exp\{m(\log(h/2)-(D_Q+\Delta/4)R)\},\\
  \#\{\text{optimal boards with } B\le\eta Rm\}
          &\ll_h m^{q_h}\exp\{m(\log(h/2)-(D_P-\Delta/4)R)\}.
 \end{aligned}                                                 \tag{2}
\]
The proof concerns the actual total, even if there are other leading components or different dominant poles on different width residues.

## The lower rate is available to the full count

Take the balanced row coloring \(\binom y2\bmod2\), with rows starting at one. Its period is \(0110\) and truncation at any height leaves a balanced cut. The [periodic component result](periodic_protected_components.md) puts the leading protected phase in the full singleton component through the constant history \(1^L\), with \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). That component is primitive by its loop. Its rate is at least the protected quadratic rate, giving the first log rate in (2).

For completeness the following insertion works for **any** balanced cut in the unrestricted model. Use \(1^L\), one double, \(h^L\), then \(1^L\), where the powers denote constant-row singleton blocks. Use the full cut for all owner tests. No local comparison of span at most \(L\) sees both the double and the final ones. In a window through the double the black points form a chain in coordinate order. At the later transition they do so after horizontal reflection. Thus neither a tilted triple nor a mixed comparison occurs, by the [chain lemma](../../papers/extremal/sections/sec5_threshold.tex). A vertical rival requires a black diameter between different columns. The corresponding vertical pair extends strictly above and below the diameter's rows since its length exceeds their vertical separation. This rules out any point in row one or \(h\), and the only remaining points are in one column. This uses no assumption on the parity of the owned pair.

In a fixed order use this return once for each of the \(q_h\) labels and put arbitrary singleton loops based at the constant history in the \(q_h+1\) gaps. All sufficiently large loop lengths have counts bounded below by a positive constant times the component rate to that length. The double positions recover the lengths and there are \(\gg_h m^{q_h}\) choices. This proves the lower bound including its power of \(m\).

## Reducing the upper bound to runs

At saturation replace every double by one of its two points according to a fixed rule, keeping the original cut in all owner tests. All local exclusions are positive requirements on black points, so this is a legal singleton word for that cut. The preimage cost is at most \(O_h(m^{q_h})\) by specifying the label in each of the \(q_h\) double columns and their positions. At most \(hq_h\) windows can change status. We can therefore work with singleton words of length \(n=m\) having at most \(\eta Rn+O_h(1)\) bad windows. All constants below other than those marked by a subscript \(h\) are independent of the height.

We give a precise way of splitting the line, with a set \(D\) of discarded columns. Fix a sufficiently small absolute \(\delta\). At each possible window start let \(b(x)\) be the least disagreement with one of the four functions. Then \(|b(x+1)-b(x)|\le1\). Mark starts with \(b(x)>2\delta h\). Cover the column line by successive blocks of \(h\) columns, with a possible shorter final block. Discard the blocks containing any mark and their two neighboring blocks on either side. Also discard the first and last two blocks. If necessary discard any remaining run shorter than \(h\). Denote the discarded set by \(D\), its size by \(d\), and the number of remaining runs by \(p\). Then
\[
              d\le C_\delta(B+h),\qquad p\le 1+d/h .           \tag{3}
\]
Indeed every block with a mark has at least \(\lfloor\delta h\rfloor\) bad starts in that block or its immediate neighbors, except possibly at word ends, by the Lipschitz inequality. Each bad start contributes to at most three blocks. All remaining runs are unions of whole blocks. Each interval of \(h\) inside a run has a unique phase with at most \(2\delta h\) errors. Consecutive windows use the same phase, since distinct functions differ in at least \(\lfloor(h-1)/2\rfloor\) places on the overlap. Thus each run has one phase. The choice of discarded blocks and phases costs at most \(\exp(O(n/h)+O(1))\), by recording one of five symbols per block.

## A finite length estimate inside a phase

Fix a small number \(\epsilon>0\). On an interval with a given phase \(t\), take the independent uniform alphabet of rows of parity \(t(x)\). Use only the distinct six-point exclusions from the [six-point mass proof](phase_cost_comparison.md#the-six-point-mass), with both components of the primitive directions at least \(h^\epsilon\). These are geometric exclusions independent of the cut being tested. Let \(s_t(l)\) count words in the prescribed parity on \(l\) columns avoiding these exclusions with frames within the interval. Then
\[
 \log s_t(l)\le l(\log(h/2)+O(1/h))
       -(D_P-O(\epsilon)-o_h(1)) R l
                         +O(h^{2-\epsilon}R).                 \tag{4}
\]
The \(o_h(1)\) in (4) tends to zero with height at fixed \(\epsilon\), uniformly in \(l\). Indeed each horizontal displacement is at most \(h^{2-\epsilon}\) since the other component of the primitive direction is at least \(h^\epsilon\). We retain the full interior mass except for an \(O(\epsilon)\) fraction in the leading coefficient by the harmonic sum over primitive directions. The repeated-column and multiple-decomposition omissions cost \(o_h(1)\) of that coefficient. Every interior common column sees the mass in that proof, with \(F^2\) summed over its parity class. The finite-end loss from removing the other common columns is at most \(O(h^{2-\epsilon}R)\). Conditional on avoiding the earlier retained events each next event still has probability \(1-o_h(1)\) times its independent value, by the six-pin argument there. This gives (4) even for short intervals, using the smaller of the two linear-phase coefficients \(D_P\). Most importantly, \(h^{2-\epsilon}R=o(h)\). No length-dependent spectral constant is charged per run.

## Allowing disagreement within a run

Here is the estimate needed in conjunction with (4). For a fixed phase \(t\) on a run of length \(l\ge h\) which is a multiple of \(h\), let \(U_\pi(t,l)\) count all singleton words legal for cut \(\pi\) with at most \(2\delta h\) disagreements in each of the successive disjoint \(h\)-blocks. We claim uniformly
\[
                     U_\pi(t,l)\le s_t(l)\exp(O(h+l/h)).        \tag{5}
\]
The boundary allowance here is \(O(h)\), not a quantity of order \(L\). We detail the changes in the proof of [the local unweighted comparison](unweighted_local_dominance.md).

Let \(r\) be the smaller number of odd rows in either part of \(\pi\), and use color zero for the part containing a majority of the odd rows. The number of even rows of color zero is between \(r-1\) and \(r\), by balance. Among the even rows the smaller color count is between \((r-1)_+\) and \(r\), since the other part contains at least \(\lfloor h/2\rfloor-r\ge r-1\) even rows. The alphabet of correct letters at each column has size \(h/2+O(1)\).

Prescribe the positions and values of \(k\) wrong letters, and denote the number of extending partial words by \(U\). Use the product of the correct alphabets at the other sites, retaining the six-point tests in (4) off the wrong sites. Restoring tests on deleted letters costs at most \(\exp(Ck)\) in reciprocal probability. The following three bounds are on
\[
                       U\,/\,\big(s_t(l)(3/h)^k\big).
\]
Each may be established in a separate experiment.

* **Pair tests.** The bound is
\[
                 \exp(Ck-c(r-1)_+(l-h)/h).                    \tag{6}
\]
Use the [scaled diameter templates](constant_singleton_weight.md#a-penalty-proportional-to-the-number-of-exceptional-odd-rows) within each row parity represented in \(t\). For even rows use the same proof with the two residues zero and two, including the \(6,8,10\) templates with an even starting row and odd scale. The template distances are all even, so both prescribed letters fit the same row parity even when \(t\) alternates. For each of the first \(l-h\) starting sites there are \(\gg (r-1)_+ h\) templates of the right parity. Thinning to small fixed degree per row, forcing a pair at a time, and erasing wrong letters gives (6). The pin and load estimates use only the alphabet size and are unchanged with a subset of the geometric exclusions. If \(r\ge\eta_0 h\) for a small fixed \(\eta_0>0\), summing over at most \(2\delta l\) wrong letters, at most \(h\) choices each, already gives (5) by taking \(\delta\) small after \(\eta_0\).

* **Wrong letters of the opposite color.** Suppose \(r<\eta_0h\), with \(\eta_0<1/40\). Each row parity now has its own majority color, opposite to that of the other parity. Let \(X\) be the wrong letters of color opposite to the majority of the correct alphabet at their column. Let \(H\) be the remaining wrong letters. The latter have at most \(r\) possible rows at each position. Denote their counts in block \(i\) by \(u_i,v_i\) and their totals by \(u,v\). Set \(d_i=(u_i+v_i)/h\) inside the run and put an artificial full block \(d_i=1\) immediately outside each end, zero elsewhere. Put \(\theta_i=\max_j d_j/(1+|i-j|)^2,\ T_i=\log(1/\theta_i)\). Then a second bound is
\[
                 \exp\{Ck-c\sum_{i:T_i\ge T}u_iT_i^2\}         \tag{7}
\]
for a sufficiently large absolute \(T\). For the [target triples](local_phase_departures.md#target-triples), the missing row at any \(X\) site is chosen among the correct parity of majority color in the middle third of the strip. There are \(\gg h\) choices. Both multipliers are multiples of four, so the triple agrees with the prescribed phase, also for alternating \(t\). The other three letters need only have the correct parity. The wrong letter at the missing column supplies the opposite color and hence the axis rival. The smoothing and incidence estimates apply with the two artificial blocks. In fact when \(T_i\ge T\), the distance to either exterior in block units is at least \(\theta_i^{-1/2}-2\), larger than the required \(O(\theta_i^{-1/12})\) range if \(T\) is large. This avoids a long end cost even for runs much shorter than \(L\).

* **Wrong letters of the majority color.** Retain a subset \(J\) of the \(H\) points by the noncollinearity rule in (5) of the local unweighted comparison. Write \(w=|J|\). For any fixed large \(A\) the third bound is
\[
                       \exp(Ck-Aw+O_Y(h)).                     \tag{8}
\]
For constant \(t\) use odd coprime primitive components \(p,q\) as there. For alternating \(t\) use \(p\) even, \(q\) odd, still coprime. In both cases take \(M\le p,q\le Y\), a fixed finite range, and both multipliers odd. With the notation of that proof, start at a wrong letter \(P\). The two legs to \(B,D\) each change \(y-t(x)\) by one modulo two. Thus both endpoints are correct and \(E=B+D-P\) is wrong at its column. Require the row of \(E\) to have the majority color of its **own** row parity. This excludes at most \(2r\) levels. At the column of \(E\) ask that the correct singleton have the majority color of its correct parity. These colors are opposite, forcing an axis rival. All the intersection deletions still cost \(O_Y(\delta h^2)\) per fixed direction and center, since any interval of length \(O_Y(h)\) meets \(O_Y(1)\) blocks. The two-endpoint pinning estimate in that proof still applies, with failure of the replacement color of conditional probability at most \(2r/\lfloor h/2\rfloor\). Both choices of primitive parities have divergent harmonic mass as \(Y\to\infty\), so the log penalty per retained interior point can be made at least \(A\). The centers within \(4Yh\) of a run end can be omitted at the indicated cost. The constant \(C\) can be taken absolute before choosing \(A\).

Take the geometric mean of (6), (7) and (8). The \(X\) letters themselves have at most \(h^u\) choices. To check the entropy estimate for their positions, set \(F=\sum_{u_i>0}u_i\log(eh/u_i)\). As before
\[
                  F\le\sum_i u_i(1+T_i)+C'(u+v+2h),
\]
where the extra \(2h\) comes from the two artificial blocks. In summing \(X\), the log cost \(F+O(u)\) less \(c\sum_{T_i\ge T}u_i T_i^2/3\) is at most \(-6F+C''v+O(h)\). Indeed for large \(T_i\) the quadratic term absorbs seven times the linear bound and all fixed multiples of \(u_i\). When \(T_i\) is below this fixed cutoff only a bounded number of blocks can be involved, by taking \(2\delta\) smaller than the corresponding fixed cutoff for \(\theta_i\). Such blocks must be close to the artificial end blocks. Their total \(u_i\) is \(O(h)\). Summing \(\exp(-6F)\) over the counts costs \(\exp(O(lh^{-6}))\).

There remains a factor of \((C_0/h)^v\exp(-Aw/3)\) for the \(H\) letters, where \(C_0\) is independent of \(A\). Each unretained \(H\) lies on a selected line through \(J\) at one of at most \(2r\) possible levels (the union over both parities). Thus the sum over those points is at most \(\exp(O_Y(C_0 r w/h))\le\exp(w)\) for \(\eta_0\) sufficiently small. Sum over \(J\) at cost at most \((1+C_0 r\exp(1-A/3)/h)^l\). Choose \(A\) large enough to absorb this against (6) whenever \(r\ge2\), using \(r-1\ge r/2\) and allowing \(O(h)\) at the ends. For \(r\le1\) this costs \(\exp(O(l/h))\). All bounds hold in the order \(A,M,Y,\eta_0,\delta,h\), with absolute constants fixed before \(\delta\). This proves (5).

## Finishing the global comparison

Count the discarded positions freely with at most \(h^d\) choices. Drop all conditions across the cuts and use (4) and (5) on each run. The total log count for singleton words, including the choice of runs and phases, is at most
\[
 n\big(\log(h/2)-(D_P-O(\epsilon)-o_h(1))R\big)
         +O(n/h)+O(d)+O(p(h+h^{2-\epsilon}R)).
\]
Here the base \(\log(h/2)\) for discarded positions is already included, so their extra cost is bounded per site. Choose \(\epsilon\) small enough that the directional loss is below \(\Delta/16\). The last term is \(O(h+d)\) for large \(h\), by (3). Choose \(\eta\) sufficiently small after the previous absolute constants. Using \(B\le\eta Rn+O_h(1)\), these losses and \(O(n/h)\) fit within the \(\Delta Rn/4\) margin for all sufficiently large \(h\), with an additive constant depending on \(h\). Restoring the doubles and summing over balanced cuts proves the upper estimate in (2).

This argument does not assert that the maximizing partition is quadratic. In particular the parity partition allows frequent departures from all four linear patterns. The comparison uses a quadratic component as a lower bound and controls the full set of partitions on words with few such departures.
