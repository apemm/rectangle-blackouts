# Counting boards with a prescribed number of even singletons

Use the definitions and estimates of [the dominance and insertion proof](odd_singleton_dominance.md). Fix a sufficiently large height \(h\) and put \(q=\lfloor h^2/4\rfloor\). Write \(A_{h,k}(m)\) for the unweighted number of saturated boards on the labeled grid with exactly \(k\) singletons in even rows, allowing **every** balanced partition. The doubles are unrestricted. Write \(C=C_h,\ \lambda=\lambda_h\) for the two functions in (1) there and set
\[
 P(t)=\log\lambda(t),\qquad \beta=P'(0),\qquad
 \mu(t)=tP'(t),\qquad V(t)=t\mu'(t).
\]
Take any \(0<t_0\le z_0/2\), with \(z_0<1\) the absolute constant in [the extension to fixed positive weights](constant_singleton_weight.md). In estimates as \(h\) varies we take \(t_0=z_0/2\) unless specified otherwise. Define \(\alpha_h=\mu(t_0)\).

**Theorem.** We have \(\beta>0,\ \alpha_h>0\). Uniformly for integers \(0\le k\le\alpha_h m\), take the unique \(t\in[0,t_0]\) with \(\mu(t)=k/m\). Then
\[
 A_{h,k}(m)\ \sim\
 C(t)m^q\lambda(t)^m t^{-k}
       \frac{(k/\mathrm e)^k}{k!}
       \sqrt{\frac{k}{mV(t)}} .                                \tag{1}
\]
At \(k=0\) take all three factors following \(\lambda(t)^m\) to be one. In particular, whenever \(k=o(\sqrt m)\),
\[
             A_{h,k}(m)\sim C(0)\frac{\beta^k}{k!}
                                  m^{q+k}\lambda(0)^m .         \tag{2}
\]
No residue restriction on \(m\) or \(k\) occurs. The theorem includes every sequence \(k=o(m)\) at each fixed sufficiently large height. The restriction \(k/m\le\alpha_h\) matters for the total count, as explained below.

## An excursion that changes the count by one

In the parity cut start at the constant row-one history, put a single letter \(2\), then return to that history by row-one letters. This is legal. A vertical rival cannot use a point in row one, and two points in that row have the same parity. A tilted right angle using the \(2\) and two row-one points would have to have its pivot at the \(2\), and its fourth point in row zero. There is no other tilted triple. Four- and six-point tests with just one even row fail the row-sum condition. The all-one loop is legal as well.

Let \(T(t)\) be the singleton transition matrix including transient histories. At zero let \(v,\ell\) be right and left Perron vectors with \(\ell v=1\). At the start of the excursion \(\ell\) is positive. At the state after the \(2\), \(v\) is positive because of the return using only letters of weight one. Differentiating the simple eigenvalue gives \(\lambda'(0)=\ell T'(0)v>0\).

For \(0<t\le 2t_0\) the entire excursion is in the leading component. Give each edge \(i\to j\) there probability \(w_{ij}v_j/(\lambda v_i)\), with its own weight \(w_{ij}\) if several edges are parallel. Use the stationary distribution \(\ell_i v_i\) on this component. Write \(g\) for the indicator of an even letter. The mean of \(g\) is \(\mu(t)\) and the variance per step of its sum tends to \(V(t)\). Indeed the moment generating function on paths of length \(n\) uses \(T(t\exp u)^n\) on that component divided by \(\lambda(t)^n\), with the Perron weights at the ends. Its log equals
\[
           n(P(t\exp u)-P(t))+O(1)
\]
with an analytic bounded remainder near zero by the simple separated root. Differentiate twice.

For positivity, let \(D\) be the transition kernel and solve
\((I-D)b(i)=\mathbb E[g-\mu(t)\mid i]\) on the finite chain. The right side has stationary mean zero, which gives solvability. The increments \(g-\mu(t)+b(j)-b(i)\) are martingale differences. Their second moment is the limiting variance per step because the endpoint correction is bounded. If it were zero, every closed walk of a given length would have the same sum of \(g\). The excursion and the same number of row-one loops contradict this. Thus \(V(t)>0\) and \(\mu\) is strictly increasing.

For any real \(\phi\notin 2\pi\mathbb Z\), all the singleton matrices at \(t\exp(i\phi)\) have spectral radius strictly less than \(\lambda(t)\). Entrywise comparison suffices outside the leading component. Equality on it would force an eigenvector's absolute values to be Perron values by the triangle inequality and positivity of the left vector. Equality at every row then says the edge phases equal one common phase times a ratio of vertex phases. The row-one loop makes the common phase one, and the excursion forces \(\exp(i\phi)=1\). This proves strictness.

## Uniform extraction

For bounded \(k\), extract the coefficient directly from (8) of the dominance proof at zero. The coefficient of \(t^k\) in \(\exp(m(P(t)-P(0)))\) is a polynomial in \(m\) with leading term \(\beta^k m^k/k!\). The remainder on a fixed small complex circle is exponentially smaller. This proves (2) for fixed \(k\).

Suppose \(k\to\infty\). On the circle of radius \(t\) the coefficient integral is
\[
 \frac{t^{-k}}{2\pi}\int_{-\pi}^{\pi}
 A_h(m,t\exp(i\phi))\exp(-ik\phi)\,d\phi .
\]
If \(t\) stays in a compact subset of \((0,t_0]\), the strict comparison just proved gives an exponential saving outside any fixed arc around zero, uniformly by compactness. This also applies with the double matrices present, since there are only \(q\) insertions. Equivalently use a width contour of radius strictly greater than \(1/\lambda(t)\) for the products of resolvents there. On the small arc (8) applies, and the linear phase cancels, leaving
\[
 P(t\exp(i\phi))-P(t)-i\phi\mu(t)
              =-\tfrac12 V(t)\phi^2+O_h(t|\phi|^3).
\]
Here the functions are analytic on a common neighborhood of the positive interval. The bound includes \(t\to0\), since all nonconstant terms carry at least one factor of \(t\).

For \(t\to0\), (8) applies on the entire circle. Write \(P(w)=P(0)+\beta w+\sum_{j\ge2}p_j w^j\). The \(p_j\) are real. Since \(1-\cos(j\phi)\le j^2(1-\cos\phi)\), for small enough \(t\)
\[
 \operatorname{Re}(P(t\exp(i\phi))-P(t))
                 \le -\tfrac12\beta t(1-\cos\phi).
\]
Also \(V(t)\sim\mu(t)\sim\beta t\), so \(mV(t)\sim k\to\infty\). In both cases the change of variable \(u=\phi\sqrt{mV(t)}\) gives a Gaussian integral by dominated convergence. The analytic prefactor tends to \(C(t)\) in relative error on bounded \(u\)-intervals, and the lower powers of \(m\) contribute relative error \(O_h(1/m)\) there. We obtain
\[
     A_{h,k}(m)\sim
      \frac{C(t)m^q\lambda(t)^m t^{-k}}{\sqrt{2\pi mV(t)}} .
\]
Stirling's formula gives (1) for unbounded \(k\) tending to infinity. For \(1\le k=o(\sqrt m)\) use \(t=k/(m\beta)(1+O_h(k/m))\) and \(m(P(t)-P(0))=k+O_h(k^2/m)\) in the right side of (1). This gives exactly the right side of (2) up to a factor \(1+o(1)\), including bounded \(k\). The bounded and diverging subsequences together prove uniformity.

## The size of the density interval

The following estimate does not require the size of the Perron vectors. It applies for \(t_0=z_0/2\), also for \(t_0=c/(2h)\) from the original comparison. The [sharp calculation](even_singleton_cost.md) identifies the leading log cost for both parameters when \(z_0\) is taken sufficiently small.
\[
    \beta\ge\exp(-O(\log^2 h)),\qquad
    \alpha_h\ge\exp(-O(\log^2 h)).                             \tag{3}
\]
We prove a pressure bound by putting in many widely separated excursions. Choose the fixed \(K\) of the insertion proof large enough for (6) there. In each word of length \(n\), offer centers on a grid of step \(3L\), leaving distance \(L\) at the ends. For a subset \(S\) of the offered centers prescribe letter \(2\) at those centers and \(K\) letters equal to \(1\) on either side. All other sites use the uniform odd alphabet. No local support touches two prescribed intervals. There is no violation on prescribed letters alone by the excursion check.

Let \(s_h(n)\) count the legal odd words at parity. We claim the number with this new prescription and no other even letters is at least
\[
      s_h(n) \left(a_0^{-(2K+1)}
                        \exp(-C_2\log^2 h)\right)^{|S|},        \tag{4}
\]
where \(a_0=\lceil h/2\rceil\). For the reference probability, impose only ordinary restrictions not meeting a prescribed interval in their required letters. These have the same probability on the free sites as in a completely random odd word, hence avoidance probability at least \(s_h(n)/a_0^n\). Restore the remaining restrictions, also excluding every tilted triple through a \(2\), every odd triple completing in its column, and every vertical rival involving the \(2\). These stronger tests suffice by the row-sum argument of the insertion proof. At each free site the loads are small by Bounds A and (6) of that proof, applied to a specified point of row \(2\) without the odd point of the double. No site sees two centers since their spacing exceeds \(2L+2K\).

It remains to bound the sum of the probabilities of the restored events per prescribed interval, before conditioning. We give the details because multiplying a worst site load by \(L\) could be too expensive.

* For ordinary four-point supports involving pins, one or two pins cost at most \(h^{-1+o(1)}\) in total by Bound B, with constants depending on \(K\). Three pins determine only a bounded number of possibilities and cost \(O_K(1/h)\). For six-point events, choose the nonempty set of pins in the event. The proof of Bound A works with a pinned point fixing horizontal translation in place of the specified free column, and gives \(h^{-1+o(1)}\) in total. Ordinary events containing the unique \(2\) are impossible by parity.
* For vertical rivals with a \(2\), if the other point has row \(r>2\), the vertical diameter must extend by exactly one above the \(2\). The squared horizontal distance is \(r-1\). A point of row one is impossible. The total cost is \(O(1)\).
* Through any prescribed corner there are \(O(h^2\log^2 h)\) tilted rectangles. Use primitive directions \((u,v),(-v,u)\) with \(1\le |u|,|v|\le h\). There are at most \(h/|v|\) and \(h/|u|\) positive leg multipliers, up to choices of signs. Hence tilted triples through the \(2\) with two random letters have cost \(O(\log^2 h)\). Odd triples completing in its column have an extra choice of missing row and one extra random letter, with the same bound.
* For a triple through the \(2\) with another pinned point, the two fixed points allow \(O(h)\) perpendicular translates or \(h^{o(1)}\) alternative diagonals. The last free letter costs \(1/a_0\). For an odd triple completing at the center with one pinned point, use the preceding direction count through that point, now with just two random letters. With two pinned points there are again \(O(h)+h^{o(1)}\) rectangles and one random letter.

Thus the restored events have total probability \(O_K(|S|\log^2 h)\). The conditional local lemma gives the exponential factor in (4) by multiplying the successive probabilities of avoidance, each at least one minus twice the event probability. The missing choices of the letters in the prescribed intervals give the power of \(a_0\).

The sets of words for different \(S\) are disjoint. Weight by \(t^{|S|}\), sum (4), and take \(n\)-th roots. With \(\Delta=a_0^{-(2K+1)}\exp(-C_2\log^2 h)\), this gives
\[
             P(t)-P(0)\ \ge\ \frac{\log(1+t\Delta)}{3L}
                          \ \ge\ t\delta,\qquad
             \delta=\Delta/(6L)
\]
on \([0,t_0]\). Differentiation at zero gives the lower bound on \(\beta\). Erasing the even positions and using only the ordinary odd geometric tests gives \(P(t)-P(0)\le2t\). Indeed (5) in [the cost calculation](even_singleton_cost.md) summed over all positions gives an upper bound of \((1+t\exp(h^{-1+o(1)}))^n\) on the ratio of the singleton counts. This step uses no other cuts. By convexity in \(\log t\), for \(t>0\)
\[
 \mu(t)\ \ge\ \frac{P(t)-P(t\delta/4)}{\log(4/\delta)}
                      \ \ge\ \frac{t\delta}{2\log(4/\delta)} .
\]
This proves (3).

## What happens when the restriction is dropped?

The counts in (1), even taken together, are an exponentially small part of the full count at each of these fixed heights. Indeed put \(t_1=2t_0<1\). Then
\[
 \sum_{k\le\alpha_h m} A_{h,k}(m)
    \le t_0^{-\alpha_h m} A_h(m,t_0).
\]
On the other hand, under weights \(t_1^k\) the mean density tends to \(\mu(t_1)>\alpha_h\) and the variance of \(k\) is \(O_h(m)\) by (8) of the dominance proof. For any \(\alpha_h<d<\mu(t_1)\), removing the weight in \(k\ge dm\) gives
\[
 a_h(m)\ \ge\ (1-o(1))t_1^{-dm} A_h(m,t_1).
\]
The log-rate difference is at least
\[
  P(t_1)-P(t_0)-\alpha_h\log(t_1/t_0)
                          +(d-\alpha_h)\log(1/t_1)>0 .
\]
This also shows why coefficient extraction near zero alone cannot decide the total asymptotic. At \(t=1\) one needs control over the other components and cuts, or a different argument for the leading poles.

## The opposite end at even height

For even \(h\) the reflection \(y\mapsto h+1-y\) interchanges row parities and each saturated board has \(m-q\) singletons. Thus \(A_{h,k}(m)=A_{h,m-q-k}(m)\), and formulas (1) and (2) also apply with \(m-q-k\) in place of \(k\) when that number is in the stated range. At weights \(t\ge1/z_0\) the identity
\(A_h(m,t)=t^{m-q}A_h(m,1/t)\)
gives the single equivalent with rate \(t\lambda(1/t)\) and prefactor \(t^{-q}C(1/t)\). At odd height this reflection preserves the row parity.
