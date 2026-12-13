# How often can a leading word change its quadratic slope?

Use the [product cover](bridge_products.md) for a balanced cut with at most \(O(G)\) exceptional rows relative to a closest \(c_0(y)=Q(y)+wy+z\), where
\[
 Q(y)=\binom y2\bmod2,\qquad G=(\log h)^2(\log\log h)^2,\qquad R=G/h.
\]
For a singleton word \(y_1,\ldots,y_n\) put
\[
              t_x=c_0(y_x),\qquad b_x=t_x+Q(x),\qquad
              g_x=b_x+b_{x+1}\pmod2 \quad(1\le x<n).
\]
On a phase \(Q(x)+ux+v\) the sequence \(g\) is constant, equal to the slope \(u\). In particular switching from a phase to its complement changes the slope sequence at just the join, whereas switching between phases of different slopes affects a whole interval.

**Theorem.** At sufficiently large fixed \(h\), except for \(O_h(1)\lambda_Q^n\exp(-Rn)\) legal words, we have simultaneously
\[
   \max_{0\le d\le 4h^2}
      \#\{1\le x<n-d:g_x\ne g_{x+d}\}=O(nR)+O_h(1).             \tag{1}
\]
Divide \(g\) into consecutive blocks of length \(h^2\), omitting any incomplete last block. Assign to each its majority slope, breaking ties by zero. In all blocks together the assigned slope disagrees on \(O(nR)+O_h(1)\) positions. It changes between consecutive blocks at most
\[
                           O(nG/h^3)+O_h(1)                      \tag{2}
\]
times. By the same projection and lower bound as in the product cover, these estimates have exponentially small exceptional fraction both on paths in any component of rate at least \(\lambda_Q\) and on the projections of optimal boards in the surviving list of cuts. The exceptional count in the theorem is per cut. As before, \(\lambda_Q\) denotes the fixed-phase quadratic rate.

The scale matters. Agreement on almost all intervals of length \(h\) with some phase would by itself allow more frequent changes. The new tests use rectangles of horizontal span comparable to \(h^2\).

## Keeping track of the cost of misplaced letters

Use the decomposition of the [product cover proof](bridge_products.md#counting-the-positions-outside-a-phase). There are \(j\) disjoint bad intervals, short pieces, and long pieces of length \(l\ge Kh\). On each long piece use its common quadratic time phase. Of the \(k\) positions disagreeing with the reference coloring in these pieces, an \(X\) position also disagrees in the actual cut. An \(H\) position agrees in the actual cut and therefore uses one of the \(r=O(G)\) exceptional rows. In each successive block of at most \(h\) positions in a long piece let \(u_i\) be the number of \(X\) positions. Sum over all long pieces to form
\[
                  F=\sum_{u_i>0}u_i\log(eh/u_i).
\]
We can restrict to
\[
                        F+k+hj\le C nR+O_h(1)                   \tag{3}
\]
at the cost of the exceptional bound in the theorem. In fact, in the weighted proof for the product cover insert also \(\exp(F)\). The proof there retains \(-6F\) after the positional choices. With \(-5F\) left the block summation still costs at most \((1+O(h^{-5}))\) per block, since \(u\log(eh/u)\) is increasing up to \(h\). The remaining steps of the same argument give (3).

Fix the bad starts, the reference phases on the long pieces and the two sets of misplaced positions, without prescribing any rows there. Write \(E\) for all positions in bad intervals, short pieces and the two misplaced sets. Then \(|E|=O(nR)+O_h(1)\). Define a **reference** binary sequence \(\tilde t\) by the phases on the long pieces and \(Q(x)\) elsewhere. Define \(\tilde g\) from it just as \(g\) is defined from \(t\). They differ at at most \(2|E|\) positions.

On positions outside \(E\), make independent uniform choices from the reference alphabets of sizes \(h/2+O(1)\). Within each long piece impose the ordinary geometric exclusions of the reference phase whose prescribed letters avoid \(E\). These are the four- and six-point tests with the entire frame inside that piece. By positivity they are necessary. Write \(P_0\) for the probability of passing them.

After restoring the number of choices of rows on all sites, the contribution for these fixed data, before any new tests, is at most
\[
       \lambda_Q^n\exp(O(nR)+O_h(1))\,(C_1 r/h)^{|H|}.          \tag{4}
\]
To see this, reinsert independent reference letters at the erased positions of each long piece. Restoring the omitted geometric exclusions reduces the probability by at most a factor \(\exp(O(k))\) in reciprocal probability, by the [erasure estimate](quadratic_rate_window.md#the-penalty-within-a-run). Use (3) of that note for \(s_t(l)\). The \(o(h)\) end costs over \(j+1\) pieces sum to \(O(nR)+O_h(1)\). At a misplaced position this procedure divides the count by an alphabet size and then allows at most \(h\) choices at \(X\) or \(r\) at \(H\). All short pieces and bad intervals combined have length \(O(nR)+O_h(1)\), so allowing every row there costs an additional bounded factor per position relative to \(\lambda_Q\).

The sum of the bounds in (4) over the fixed data still has the form \(\lambda_Q^n\exp(O(nR)+O_h(1))\). The bad starts and phases cost \(\exp(O(nR)+O_h(1))\) by the binomial estimate for \(j=O(nR/h)+O_h(1)\). The vector of \(X\)-counts costs at most \((h+1)^{n/h+j+1}\), and the locations at most \(\exp(F)\). Finally sum the displayed \(H\) factor at cost \((1+C_1r/h)^n\). Keeping that factor is useful here, since paying for each possible set of \(H\) positions separately at full cost would lose a logarithm.

## Detecting unequal slopes at a product of two integers

Let \(\mathcal A\) consist of the odd integers in \([h/16,h/8]\) and \(B=\lfloor h/8\rfloor\). For \(a\in\mathcal A,\ 1\le b\le B\), put \(d=4ab\). For each \(x\) with \(1\le x<n-d\) suppose
\(\tilde g_x\ne\tilde g_{x+d}\). Since \(4\mid d\), exactly one of the two pairs
\[
           (\tilde t_x,\tilde t_{x+d}),\qquad
           (\tilde t_{x+1},\tilde t_{x+d+1})
\]
agrees. Discard the test if any of the four columns is in \(E\).

For an integer \(y\) with \(4b+1\le y\le h-a\), take the rectangle based at \((x,y)\) with sides
\[
                             (1,a),\qquad (4ab,-4b).
\]
They are perpendicular. There are \(\gg h\) choices of \(y\) with
\(c_0(y)=\tilde t_x\) and \(c_0(y+a)=\tilde t_{x+1}\) and with all four rows ordinary. Indeed \(a\) odd makes \(c_0(y+a)+c_0(y)\) determine the parity of \(y\), and \(c_0(y)\) then determines its residue modulo four. The interval has length at least \(3h/8\), and avoiding exceptional rows discards at most \(4r\) choices.

Prescribe both left points black and the right point in the agreeing pair black. Both right points have the same reference colors as their respective left partners. Thus the last point is white, and if its column has an ordinary singleton, the singleton has the opposite actual color. This gives a forbidden axis rival in the full owner test. Each prescription of three points determines its rectangle, including \(a,b,x,y\).

For a binary word \(g\) of length \(n-1\) let \(D_g(d)\) count differing positions at shift \(d\), using cyclic indexing. Put
\[
                        W=\sum_{a\in\mathcal A}\sum_{b=1}^B
                                          D_{\tilde g}(4ab).
\]
Omitting wraparound costs \(O_h(1)\) in total. Each site of \(E\) discards at most \(4|\mathcal A| B\) tests before the choices of \(y\). Thus the number of three-point prescriptions is at least
\[
                     c h\big(W-O(h^2|E|)-O_h(1)\big).            \tag{5}
\]

## The cost even after conditioning on geometry

Independently mark each prescription with a coin of probability \(\xi\), for a sufficiently small absolute \(\xi>0\). A new event requires the mark, the three prescribed letters and an ordinary letter in the remaining column. A legal word avoids every marked event. I claim that conditional on all the geometric exclusions and avoidance of any previously listed new events, each next event has probability at least \(c_2\xi h^{-3}\).

Here are the details. An unconditioned letter variable is touched by at most \(O(h^3)\) new events, counting the fourth columns too. Each marked event has probability at most \(O(\xi h^{-3})\). The ordinary geometric events have total probability \(h^{-1+o(1)}\) at a variable. Consequently assigning twice the individual probabilities works in the local lemma for the unconditioned family, since every event uses at most six variables and \(\xi\) is small. In particular conditional on avoiding any sublist, the probability of a specified condition on at most six variables is at most twice its original probability. This follows by removing the sublist members touching its variables and bounding the reciprocal avoidance cost by the product of their reciprocal local-lemma factors. One may use the same bound for a condition on fewer remaining variables after some other variables have been pinned, when the conditioning sublist avoids the pins.

Condition first only on earlier exclusions disjoint from the three prescribed columns. Pin the three letters at probability \(\gg h^{-3}\). The earlier compatible geometric events meeting these columns have total remaining probability \(h^{-1+o(1)}\) by [the pin estimates for arbitrary separations](counting_rate_sum.md#two-prescribed-points-at-any-horizontal-separation). None is entirely pinned. The earlier new events touching these columns have total remaining probability \(O(\xi)\). To check this, classify them according to how many of their **three specified** letters are pinned.

* For zero, the fourth column must touch a pin, giving \(O(h^3)\) choices.
* For one, the point and \(a,b\) determine the placement given its role. This gives \(O(h^2)\) choices.
* For two, the two points lie in \(O(h)\) tilted rectangles, by the perpendicular translation bound for adjacent points and the sum of two squares bound for a diagonal.
* For three there are at most a bounded number by uniqueness of the rectangle.

With \(j'\) specified letters pinned, each probability is at most \(\xi(3/h)^{3-j'}\). The condition on the fourth letter can be dropped for this upper bound. The disjoint exclusions increase each of the remaining probabilities by at most two by the preceding local lemma. They also give probability \(O(r/h)\) for the next event's fourth letter to be exceptional. Thus after pinning there is probability at least \(1/2\) that this letter is ordinary and every earlier incident event is avoided. The new independent coin supplies \(\xi\). Dividing by the probability of the incident avoidances before pinning can only improve the lower bound. This proves the claim.

By the chain rule and (5), we may therefore multiply (4) by
\[
                       \exp(-c_3 W/h^2+O(|E|)+O_h(1)).
\]
Summing as after (4) shows that except for the stated exponential exception,
\[
              \frac1{|\mathcal A|B}
                 \sum_{a\in\mathcal A}\sum_{b=1}^B D_g(4ab)
                       =O(nR)+O_h(1).                           \tag{6}
\]
Replacing \(\tilde g\) by \(g\) costs at most \(4|E|\) per shift. Also \(D_g(1)=O(nR)+O_h(1)\) since \(\tilde g\) is piecewise constant with \(O(j+1)\) pieces and join sites.

## From product shifts to all shifts

Write \(D=D_g\). Cyclic distances satisfy \(D(-d)=D(d)\) and \(D(d+e)\le D(d)+D(e)\). For consecutive odd \(a,a+2\) in \(\mathcal A\),
\[
                         D(8b)\le D(4ab)+D(4(a+2)b).
\]
Averaging gives the bound of (6) for the mean of \(D(8b)\) over \(1\le b\le B\), and using \(D(1)\) gives it for the mean over all integers \(0\le u\le h/2\).

Choose \(T\) uniformly in \(0,\ldots,\lfloor h^2/64\rfloor\) and independently \(a\) uniformly in \(\mathcal A\). Divide \(T=4ab+u\), \(0\le u<4a\). Then \(0\le b\le B\). For fixed \(a\), each \(b\) has probability \(O(1/h)\) and each remainder \(u\) has probability \(O(1/h)\). Hence each pair \((a,b)\) has probability \(O(1/h^2)\), and \(u\le h/2\). Equation (6) and the bound on remainders show that \(\mathbb E D(T)=O(nR)+O_h(1)\).

For any \(d\) up to half the length of this last range, average \(D(d)\le D(T+d)+D(T)\) over the lower half. This gives a uniform bound there. A bounded number of such shifts sum to any \(d\le4h^2\). This proves (1).

Finally, in a block of length \(H=h^2\) containing \(v\) minority letters there are \(v(H-v)\ge vH/2\) unordered disagreeing pairs. Summing (1) over \(1\le d<H\) bounds the total minority count as claimed. Two adjacent blocks with different majority labels contribute at least \(H^2/4\) disagreeing pairs across their join. These pairs are distinct for different joins. Summing (1) up to \(2H\) gives (2).

A change between complementary phases can have a very small effect on \(g\). The argument does not give an equally strong estimate for those changes or prove a return from every leading component to the boundary.
