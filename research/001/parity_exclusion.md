# The parity partition cannot maximize the count at large height

Write \(r(\pi)\) for the smaller number of odd rows on a side of the balanced cut \(\pi\). Put
\[
 R=(\log h)^4/h,\quad
 D_P=45/\pi^4,\quad D_Q=144/(5\pi^4)+4/(3\pi^2),\quad
                       \Delta=D_P-D_Q>0 .
\]
In a saturated board \(\pi\) is recovered, up to interchanging its parts, from the row pairs of its doubles.

**Theorem.** There are absolute constants \(\eta,c>0\) such that, at every sufficiently large fixed height, the fraction of optimal boards with \(r(\pi)\le\eta h\) is \(O_h(\exp(-cRm))\) as the width \(m\) tends to infinity. In particular even allowing every singleton row without restriction, parity cannot give the leading rate of the optimal-board counts at large heights.

More precisely, if \(\rho_\pi\) is the largest singleton radius with the full owner set of \(\pi\), then for any sequence \(r(\pi)=o(h)\),
\[
      \log\rho_\pi\le\log(h/2)-(D_P-o(1))R .                   \tag{1}
\]
The full parity alphabet allows arbitrary changes between the four linear phases. To obtain (1) it is essential to charge changes at the correct scale. A loss \(O(h)\) at either end of a run, as in the first global [departure bound](optimal_phase_departures.md), could spoil the comparison. We make that loss an arbitrarily small multiple of \(h\).

## The two local inputs

Use legal singleton words with the virtual owners of \(\pi\). A linear phase is a parity prescription \(t(x)=a x+b\bmod2\). Fix a sufficiently small constant \(\delta>0\). Call a word of length \(h\) bad if it disagrees with every linear phase at more than \(\delta h\) columns. We use [local stability](parity_local_stability.md) along sequences \(r(\pi)=o(h)\) in the following forms.

1. A bad word of length \(h\) has at most \((h/2)^h\exp(-\gamma h)\) choices, where \(\gamma>0\) depends only on \(\delta\).
2. Uniformly for fixed \(0<\kappa<K\) and \(\kappa h\le l\le K h\), the total number of words of length \(l\) is at most \((h/2)^l\exp(o(h))\).

We can decrease \(\gamma\) to at most one at any point. The second input is the [six-point estimate (4)](optimal_phase_departures.md#a-finite-length-estimate-inside-a-phase) there. Given any small \(\epsilon>0\), the independent reference count \(s_t(l)\) imposing the truncated six-point exclusions in a single phase satisfies
\[
  \log s_t(l)\le l\{\log(h/2)-(D_P-O(\epsilon)-o(1))R\}+o(h).
                                                               \tag{2}
\]
Both \(o\)-terms tend to zero in the indicated scales with \(h\to\infty\) at fixed \(\epsilon\), uniformly in \(l\). The estimate \(O(l/h)\) has been absorbed using \(1/h=o(R)\).

## Keeping the end cost small

Here we show that for any fixed \(\zeta>0\) one can take \(K\) sufficiently large that a word with no bad subinterval of length \(h\), of length \(l\ge Kh\), has at most
\[
                      4s_{\max}(l)\exp(\zeta h+O(l/h))          \tag{3}
\]
choices for sufficiently large \(h\), where \(s_{\max}(l)=\max_t s_t(l)\). The constant \(\delta\) may be chosen before \(\zeta,K\). Each \(h\)-window has a phase with at most \(\delta h\) errors, necessarily the same on overlapping neighboring windows. Divide into successive blocks of \(h\) allowing a partial last block. That last block is covered by the final full window. We apply the proof of (5) in [the departure bound](optimal_phase_departures.md#allowing-disagreement-within-a-run), with two changes.

First, in the target estimate (7) there, replace the artificial end blocks by zero. Let \(B=l/h\). Use targets only for positive occupancies with
\[
                    \theta_i\ge B^{-2}.
\]
All \(\theta_i\le\delta\), with \(\delta\) sufficiently small for the proof there. The needed length toward one side of any center is at most \(C h\theta_i^{-1/12}\le C h B^{1/6}<l/2\) for large \(K\). Reflect the horizontal displacements toward the longer side if necessary. The multipliers are multiples of four so reflection does not affect the color test. Thus (7) holds with its sum restricted to these blocks. No end loss is incurred.

In the summation using \(F=\sum_{u_i>0}u_i\log(eh/u_i)\), the formerly artificial blocks no longer cost \(O(h)\). The terms with \(0<\theta_i<B^{-2}\) can be left without the negative quadratic term. Each has \(u_i\le h\theta_i\), so \(u_i(1+\log(1/\theta_i))\le h(1+2\log B)/B^2\). Across at most \(B+1\) blocks the extra cost in the exponent is \(O(h\log(2B)/B)\). All other terms are absorbed as in that proof, by taking \(\delta\) small enough independently of \(B\).

Second, in the treatment of the retained \(H\) points, keep track of their actual number within \(4Yh\) of either end. Give these points no suppression in (8) there, rather than allowing a fixed loss proportional to \(Yh\). The noncollinearity choice still keeps them as possible parents for unretained points. Summing the unretained points still costs at most \(e\) per retained point for all sufficiently large \(h\) since \(r/h\to0\). The sum over the end positions of the retained points now costs at most
\[
            (1+eC_0r/h)^{8Yh+2}=\exp(O_Y(r)).
\]
In the interior the choice of \(A\) in that proof absorbs the corresponding cost against the pair penalty. Replacing \(l-h\) by \(l\) in the pair penalty costs \(O(r)\). When \(r\le1\) allow the same \(O(l/h)\) term as before. The total end cost is therefore at most
\[
                         O(h\log(2B)/B)+O_Y(r).
\]
The constants here are fixed before choosing \(K\). Take \(K\) large and then \(h\) large along the given sequence to get (3). This argument permits the number and lengths of the runs to vary with the width.

## Removing disjoint bad intervals

For any word of length \(n\), take a maximal disjoint collection of \(j\) bad intervals. The \(j+1\) complementary pieces contain no bad interval. For each piece of length \(l\) we claim the upper bound
\[
   \exp\{l(\log(h/2)-(D_P-O(\epsilon)-o(1))R)+\gamma h/4\}.    \tag{4}
\]
For \(l\ge Kh\) use (2) and (3) with \(\zeta=\gamma/16\), absorbing \(O(l/h)\) in \(o(1)Rl\). For \(\kappa h\le l<Kh\) use local stability and \(K hR=o(h)\). For shorter pieces use \(h^l\) and choose \(\kappa\log 2<\gamma/8\). Both \(K\) and \(\kappa\) are fixed before \(h\) grows.

Count the removed intervals using local stability, dropping all tests that cross the cuts. Since \(R=o(1)\), each removed interval pays for the additional end cost in (4) and still gives an exponential saving in \(h\). A single \(\exp(\gamma h/4)\) for the extra complementary piece does not affect the rate. There are at most \(\sum_{j\le n/h}\binom{n}{j}\) choices of interval starts. Their log rate is \(O(\log h/h)=o(R)\). Taking \(n\to\infty\), then \(h\to\infty\) and \(\epsilon\downarrow0\), proves (1).

If no uniform neighborhood \(r\le\eta h\) admitted the bound with \(D_P-\Delta/4\) in place of \(D_P-o(1)\), there would be a violating sequence \(h\to\infty,\ r/h\to0\). Thus that bound holds for some absolute \(\eta>0\). The [full-count lower bound](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count) gives exponent at least \(\log(h/2)-(D_Q+\Delta/4)R\) by inserting every label into a balanced quadratic cut. Replacing each double by one singleton and recording the deleted label and position costs at most \(O_h(m^{q_h})\). The polynomial factors and the subexponential slack in the singleton rate bound can be absorbed in half the exponential gap at each fixed height. This proves the theorem.

The theorem rules out a neighborhood of the parity partition. It does not show that the quadratic cut maximizes over every other partition, or that only primitive components with all returns can contribute at the winning rate.

## A change of maximizing partition at an intermediate weight

This consequence uses the actual legal saturated boards. Put \(A_h(m,z)=\sum_B z^{k(B)}\), where \(k(B)\) counts the even singleton columns of \(B\), and let
\[
            F_h(z)=\limsup_{m\to\infty}m^{-1}\log A_h(m,z).
\]
At every sufficiently large fixed height \(F_h\) fails to be real analytic at some \(z\in(0,1)\). For even heights it also fails at some \(z>1\).

Indeed, for \(z>0\) keep the finite history graph together with the set of labels used, trim to paths from the starting state to accepting states, and take the union over balanced partitions. The recurrent components and the trimming do not depend on \(z\). Every recurrent component uses only singleton transitions because the set of labels grows strictly at a double. The limsup is the largest log Perron root of these finitely many components. The upper bound is the finite matrix growth bound. For the lower bound fix a path to a component and a path from it to acceptance and use loops of lengths divisible by the component period. Each positive root on this list is real analytic on \(z>0\) by irreducibility and simplicity.

On an interval \(0<z<z_0\), [the weighted theorem](constant_singleton_weight.md) identifies \(F_h\) with the log root of the parity component through the constant history. That component exists at every positive weight and its log root is analytic there. At \(z=1\) the theorem above and the quadratic lower bound put it strictly below \(F_h(1)\). If \(F_h\) were analytic on \((0,1)\), analytic continuation and continuity at one would contradict this. For even \(h\), row reflection gives \(F_h(z)=\log z+F_h(1/z)\). No claim about differentiability order at a change is needed.
