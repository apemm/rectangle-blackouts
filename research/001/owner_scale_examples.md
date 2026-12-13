# Limits of the two stable-interval arguments

13 December 2026

The [multiplication argument](owner_stable_intervals.md) assumes few different moduli globally and few possible first heights per large group. The [selection of a distance scale](owner_scale_selection.md) uses a smaller number of second points. Here are two examples with \(O(h\log h)\) specified points. They concern the radius-\(h\) enlargement rule with bans tested against the proposed phase \(Q(x)=\binom x2\bmod 2\). The row cut is \(Q\) as well. Neither example relies on filling in a legal singleton word. For a full legal word at a smaller threshold see [the growth construction](owner_projection_growth.md).

## One eligible modulus at any target, many over the block

Fix \(0<\delta<.01\). For large odd primes \(p\) put
\[
       h=4\lceil(4p)^{1/(1-\delta)}/4\rceil,\qquad
       q_0=4p,\qquad q_j=2^j q_0 \quad(0\le j\le J)
\]
with \(J\) maximal subject to \(q_J\le h/100\). Thus \(q_0\sim h^{1-\delta}\), \(q_J>h/200\), \(J=\Theta(\log h)\). Put \(u=4\lfloor h/8\rfloor\). In layer \(j\) use the pairs
\[
           (i,u),\ (i+2,u+2q_j),\qquad
       i=4j+tq_j,\quad 4\mid t,\quad .075h\le t\le .10h.
\]
The number of points is \(O(h\log h)\). Within a layer distinct indices are separated by at least \(4q_j-2\) columns. The next layer begins at least \(.05h q_j-O(1)\) columns after this one. Thus the only possible sources for projections over distance at least \(h^{1.99}\) are the displayed ordered pairs and their reversals, since their horizontal gap must be \(O(h^{.01})\). The primitive modulus is \(q_j\). All the first residues \(4j,4j+2\) are different even modulo \(q_0\). At any target there is at most one eligible group, and each group has a single first height.

Start by retaining the prefix through \(\lfloor hq_0/8\rfloor\). If the prefix through \(\lfloor hq_j/8\rfloor\) is retained, all the displayed pairs of layer \(j\) are available. At every
\[
          v=4j+Tq_j,\qquad 4\mid T,\qquad .125h\le T\le .25h,
\]
each \(t\) gives the row \(y=u-(T-t)\), with partner \(y+2q_j\). Both are in the strip, at distance of translation at least \(.025h q_0>h^{1.99}\) horizontally. Also \(Q(y)=Q(y+2q_j)=Q(v)=0\) and \(Q(v+2)=1\). There are \(.00625h+O(1)\) different bans. Thus even a cutoff \(.001h\) activates every indicated column. Their spacing is \(4q_j\le h/25\), and the endpoints of the displayed range are within \(4q_j+4J+1<h\) of \(h q_j/8\) and \(h q_j/4\), respectively. Adding their radius-\(h\) neighborhoods extends the prefix through \(\lfloor h q_j/4\rfloor\). Iterating gives length greater than \(h^2/800-1\).

**Legality on the specified subset.** With all other columns empty the specified points pass the tests with the remote owners of the cut. Heights are congruent modulo \(p\), and each column residue modulo \(p\) has only one height, since the \(4j,4j+2\) are distinct modulo \(p\) for large \(p\). Thus at a tilted turn the product of the horizontal changes is divisible by \(p^2\), forcing a leg between equal heights. This is impossible, so no tilted triple, hidden rectangle or six-point comparison arises. Different heights have horizontal distance \(d\) prime to \(p\) and vertical difference a multiple of \(p\). An integral length \(l\le h\) would force one factor in \((l-d)(l+d)\) to be divisible by \(p^2>2h\). Equal heights occur at distances divisible by four, giving equal colors at any vertical alternative.

For a mixed comparison write \(U=B-A,V=D-C,J'=C+D-A-B\) for the private side, private diameter and difference of sums. We need equal norms, \(U\cdot J'=0\), and \(V\ne\pm U\). If \(p\mid U_x\), then \(p\mid V_x\), so both changes in height are zero, impossible. Otherwise orient \(V\) so that \(U_x\equiv V_x\bmod p\). Perpendicularity gives \(p\mid J'_x\), so matching sums and differences gives \(A_x\equiv C_x,\ B_x\equiv D_x\bmod p\). Hence \(A_y=C_y,\ B_y=D_y\). The norms and the chosen orientation now give \(U=V\). This finishes the check. There is no claim of an extension with all columns occupied. In particular these layers have many marked points.

## A single modulus with varying first heights

This second example only concerns projections. Take \(h\) a large power of two and \(q=h/8\). Fix the same \(\delta\), put \(R_0=\lceil h^{1-\delta}\rceil\), and take \(R=2^j R_0\) for \(j\ge0\) as long as \(R\le h/1000\). For each such \(R\) take
\[
      R/4\le t<R/2,\quad 4\mid t,\qquad
      (tq,u_t),\quad (tq+4k+2,u_t+2q)
                 \quad(0\le k\le\lfloor h/(100R)\rfloor).
\]
Choose \(u_t\) independently and uniformly among multiples of four in \([h/3,h/2]\). The groups of indices \(t\) are disjoint. Each scale has \(O(h)\) points. Different indices are separated by \(\gg h\), and the points at the higher level of one index have the same height. Therefore all possible sources have vertical change \(\pm2q\) and horizontal gap of absolute value \(4k+2\), giving primitive modulus \(q\) since \(q\) is a power of two.

At \(v=Tq,\ R\le T\le2R,\ 4\mid T\), the pairs at index \(t\) project onto the rows
\[
             y=u_t-(2k+1)(T-t).
\]
Their translation distances are \(\gg h^{2-\delta}\), and the row displacement is at most \((2h/(100R)+1)2R<h/10\). Thus both rows lie in the strip. The rows \(y,y+2q\) and column \(v\) have color zero, while \(v+4k+2\) has color one.

For completeness, one choice of the \(u_t\)'s gives a fixed positive fraction of \(h\) distinct banned rows at **every** displayed \(T\). At fixed \(R,T\), expose the \(m\ge R/20\) indices in order. Each produces \(b=1+\lfloor h/(100R)\rfloor\) different rows. Until the union reaches \(\xi h\), with \(\xi=10^{-6}\), the conditional expected overlap of the next batch with the union is at most \(30\xi b\), since each row is a translate of a uniform variable with at least \(h/30\) values. By Markov the probability of losing half or more is at most \(60\xi\). If the union never reaches the threshold, at least half the indices must have lost half or more, as \(mb/4\ge h/8000\). Count a loss at a step only if the union was below threshold just before that step. Taking a union over subsets of exposure steps and using conditional probabilities, the chance of failure is at most \(2^m(60\xi)^{m/2}\). Summing over \(O(h\log h)\) choices of \(R,T\) still gives \(o(1)\).

Start with the prefix through \(R_0 q\). At each step the needed pairs at index \(t\) precede \(Rq\). The activated columns \(Tq\) are spaced by \(4q=h/2\), and their neighborhoods extend the prefix through \(2Rq\). The final length is \(\gg h^2\). This shows that for arbitrary old lists a global bound on the number of moduli alone cannot give the stable-interval theorem. I did not impose the other legality tests on this second construction.
