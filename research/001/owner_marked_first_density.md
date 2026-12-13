# Losing almost half the rows despite simultaneous changes of color

13 December 2026

In [the fixed-fraction example](owner_marked_first_example.md) the first heights are spread over a short increasing sequence of disjoint blocks. I keep that construction but use many horizontal gaps and many distances from the target. Each gap covers some rows of a long vertical interval. We can make the average number of hits on that interval large, and count the intersections accurately enough to bound the fraction missed.

## Result

Use exactly [the rule (1)](owner_marked_first_example.md#statement) there with the radius-\(h\) enlargement. The cut and the reference time phase are \(Q(n)=\binom n2\bmod2\). A point \((i,u)\) is marked when \(Q(u)\ne Q(i)\). In particular the count at \(v\) uses a choice of bits \(c_v,c_{v+r}\). An ordered pair \((i,u),(i+r,u+s)\) with \(rs\ne0\) bans \(y\) when
\[
 \begin{gathered}
    |v-i|\ge h^{1.99},\qquad r(v-i)+s(y-u)=0,\qquad
    y,y+s\in[1,h]\cap\mathbb Z,\\
                 Q(y)=c_v,\qquad Q(y+s)\ne c_{v+r}.
 \end{gathered}                                                  \tag{1}
\]
Only pairs with both points already retained may be used. The bits can be chosen separately for each target and round.

**Theorem.** Fix \(0<\delta<.01\) and \(0<\epsilon<1/2\). At arbitrarily large heights a list of \(O_\epsilon(h\log h)\) points, with \(O_\epsilon(h)\) marks, satisfies the singleton tests with blanks and the remote owners of the cut. Starting with a prefix of length at most \(h^{2-\delta}\), the enlargement rule grows to length \(\gg_\epsilon h^2\) even at the threshold \((1/2-\epsilon)h\) distinct bans. The second points of all witnessing pairs are unmarked. For the reference phase all witnesses used start at marks. For the arbitrary-bit assertion both marked and unmarked first points are used.

Here is a quantitative version. Let \(q\) tend to infinity through primes congruent to one modulo four, and take odd integers \(\ell\ge1001\) with \(\ell^2=o(\log q)\), including the case of a fixed \(\ell\). Put
\[
 N=256\ell,\qquad h=Nq,\qquad D=4096\ell,\qquad
 \beta=\exp(-10^9\ell^2),\qquad C=\lceil\beta^{-4}\rceil .
\]
Then the construction gives
\[
 \begin{aligned}
    \text{threshold}&=(1/2-5/\ell)h,\\
    \text{final length}&\ge h^2/(2NC),\\
    \text{points}&=O(h\log h/\beta),\qquad
    \text{marks}=O(h/C).
 \end{aligned}                                                  \tag{2}
\]
Take fixed \(\ell>5/\epsilon\) for the theorem. Taking instead an odd \(\ell\sim10^{-5}\sqrt{\log\log q}\), the threshold is \(h/2-O(h/\sqrt{\log\log h})\), the final length is at least \(h^2/(\log h)^{.4+o(1)}\), and the list has at most \(h(\log h)^{1.1+o(1)}\) points and \(o(h)\) marks.

These are examples for the rule on a fixed sparse list. There is no assertion that the list extends to a legal singleton word without blanks or occurs in a leading component. Even the variable threshold in (2) leaves a much larger allowance for unbanned rows than the [local color test](component_color_test.md), where the allowance is a fixed power \(h^{1-b}\) with \(b>0\).

## The list

Set \(R_0=\lceil h^{1-\delta}\rceil\). Use scales \(R=2^jR_0\), \(j\ge0\), through the last \(R_{\max}\le h/C\). Then \(R_{\max}>h/(2C)\) and \(R_{\max}/R_0\) tends to infinity since \(C=h^{o(1)}\). At scale \(R\), use the times
\[
 \begin{array}{lll}
  R\le t<2R,&t\equiv1\bmod 2D &\text{in A},\\
  R\le t<2R,&t\equiv D+2\bmod 2D &\text{in B}.
 \end{array}
\]
The intervals of times are disjoint, and consecutive times in the union are separated by at least \(D-1\). Put
\[
        b_R=\lceil h/(\beta R)\rceil,\qquad
        W_R=\lceil\sqrt{b_R}\rceil .
\]
At each \(t\) use the base \((tq,u_t)\) and the points
\[
       (tq+4k+2,u_t+2a q),\qquad
       1\le k\le b_R,\qquad 2k+1\not\equiv-2q\bmod\ell,           \tag{3}
\]
where \(a=1\) in A and \(a=2\) in B. Call these upper points. All offsets are \(O(h^{\delta+o(1)})=o(\sqrt q)\). We have \(O(Rb_R)=O(h/\beta)\) points at each scale.

Allocate one block of \(4\ell W_R\) consecutive rows per time in increasing order of \(t\), starting at the first multiple of \(4\ell\) at least \(h-6q\). The blocks are consecutive and fit in
\[
                        [h-6q,h-6q+q/4).
\]
Indeed \(W_R\le 2\sqrt{h/(\beta R)}\). With at most \(R\) times at scale \(R\), the sum of the lengths is at most
\[
      8\ell\sqrt{h/\beta}\sum_R \sqrt R
                \le32\ell h/\sqrt{\beta C}\le32\ell h\beta^{3/2}.
\]
Even with the initial rounding this is less than \(q/4\). All heights in (3) are in the strip.

Independently at each \(t\), take \(u_t\) uniform in its block subject to
\[
                   u_t\equiv0\bmod\ell,\qquad
                   u_t\equiv0\text{ or }1\bmod4 .
\]
There are \(2W_R\) choices, in two classes modulo \(4\ell\). All bases have row color zero. Their time colors are zero in A and one in B. The upper points are all unmarked since the change in column is two modulo four while the change in row is two in A and zero in B. Hence only the B bases are marked, numbering \(O(R_{\max})\).

## Legality

The cluster at \(t\) is the base together with its upper points. The checks for [the smaller threshold](owner_marked_first_example.md#legality-before-filling-any-blanks) apply with the following details. All intercluster horizontal distances are at least \((D-2)q>h\), all vertical differences are less than \(5q\), and the base heights are strictly increasing with total variation less than \(q/4\).

At a tilted turn there must be an intracluster leg by the product of horizontal lengths. This leg joins the base and an upper point at some gap \(r=4k+2\). The other leg must leave the cluster, and its horizontal change is a multiple of \(q\) by perpendicularity since \(0<r<q\). It must therefore join points at equal offsets. A negative slope is required, which between bases or between upper points of the same type is impossible.

For a leg between upper points of different types, write \(t_A,t_B\) for their times, \(u_A,u_B\) for their base heights. A turn in B is impossible since \(t_B-t_A\) is odd and the required vertical change would have magnitude \((2k+1)|t_B-t_A|/2\). A turn in A requires
\[
                (2k+1)(t_B-t_A)+u_B-u_A+2q=0.
\]
Modulo \(\ell\) this contradicts (3). This last exclusion allows much larger \(k\) than the bound based on the vertical extent in the first example. There is no tilted triangle, so no hidden rectangle or six-point comparison.

Vertical alternatives are impossible for intercluster chords. Within one cluster a nonhorizontal squared length lies strictly between successive squares since \(r^2=o(q)\). Horizontal gaps are divisible by four, giving equal colors at any vertical alternative.

In the mixed test write \(U=B-A,V=E-C',J=C'+E-A-B\) for the private side, private diameter and difference of endpoint sums. Here \(A,B,C',E\) name points. Equal norms force both chords to be intracluster or both intercluster. In the first case equal norms give parallel chords, since the horizontal chords are short and the two nonhorizontal types have lengths \(2q+o(1)\) and \(4q+o(1)\) with the length determining \(k\) in either type.

For two intercluster chords orient both to the right. Equality of norms and \(U\cdot J=0\) imply
\[
       |U_x-V_x|\le25q/(2(D-2)),\qquad |J_x|\le50q/(D-2).
\]
Taking the differences and sums of the cluster times, whose column offsets are \(o(q)\), shows that the starting clusters agree and the ending clusters agree. Therefore \(q\mid J_y\) and \(U_y\equiv V_y\bmod q\). When \(q\nmid U_x\), perpendicularity forces \(q\mid J_x\), so \(J_x=0\). As \(U_y\ne0\) by the base variation, \(J_y=0\) too. When \(q\mid U_x\), also \(q\mid V_x\), hence the horizontal lengths coincide. Nonparallelism would require \(V_y=-U_y\), impossible since twice the difference of the bases is strictly between zero and \(q\). This completes the check for every choice of bases.

## A range of times and gaps for one target

Fix
\[
                 v=Tq,\qquad 8\ell\mid T,\qquad
                         2R_0\le T\le R_{\max}.
\]
We will use only times \(t\) between \(T/2\) and \((1-2\beta)T\). Their span to \(v\) is at least \(2\beta Tq\ge h^{2-\delta-o(1)}>h^{1.99}\). These times meet at most two dyadic scale intervals \([R,2R)\). In terms of the gap \(T-t\) the ratio of largest to smallest endpoints of the full real interval is \(1/(4\beta)\). Splitting at a dyadic boundary, the two ratios multiply to this value. Hence there is one scale interval and a subinterval of times with gap endpoints \(n,M\) such that
\[
       2\beta T\le n<M\le T/2,\qquad
                   M/n\ge (4\beta)^{-1/2}.
\]
Here \(n,M\) are real endpoints and we respect the half-open convention for \(t\) at a scale boundary. Both types of times occur with gap at least \(M/2\) and with gap at most \(2n\), since \(n\gg D\) and each type has step \(2D\). At the chosen scale \(T/4\le R\le T\). Write \(b=b_R,W=W_R\).

Use the integers \(k\) in
\[
             K_-=\lceil8h/M\rceil\le k\le
             K_+=\lfloor q/(8n)\rfloor                           \tag{4}
\]
subject to (3). The upper bound is at most \(b\) since \(n\ge2\beta T\). The interval is long on a logarithmic scale. Indeed \(K_-\le 9h/M\), \(K_+\ge q/(16n)\) since \(T\le h/C\), so
\[
       K_+/K_-\ge M/(144Nn),\qquad
       \log(K_+/K_-)\ge 4\cdot10^8\ell^2 .                       \tag{5}
\]
Also \(W\le4\sqrt{h/(\beta T)}\le K_-\) by \(h/T\ge C\).

The projection of a base and its point (3) gives
\[
                  y=u_t-(2k+1)(T-t)/a,\qquad y+2a q .            \tag{6}
\]
The first coordinate in (6) decreases below 1 at the largest available gap for either type. In fact at gap at least \(M/2\) the displacement is at least \(4h\). At gap at most \(2n\) it is at most \(q/2+2n<q\), so \(y>h-8q\). Both conclusions hold on the entire base block. For the rows we count,
\[
                              1\le y\le h-8q,                   \tag{7}
\]
the partner in (6) is automatically in the strip.

## Aligning the two types at arbitrary bits

Fix any \(c_v\) and the bits \(c_{v+4k+2}\) at all the gaps (4). To get a ban of a row of color \(c_v\) use type A when the corresponding partner bit is \(c_v\), and B otherwise. This is because \(Q(y+2q)=1-Q(y)\) and \(Q(y+4q)=Q(y)\). Each gap can make its own choice of type. For the reference bits, since \(8\mid T\), only B is used.

The reason this choice need not cost a factor of two in the coverage is that both types project to the same residue classes. For either one \((T-t)/a\equiv-1\bmod4\ell\). Thus
\[
                           y\equiv u_t+2k+1\bmod4\ell .
\]
Consider a row class \(j\bmod4\ell\) of color \(c_v\) with \(j\not\equiv-2q\bmod\ell\). Of the two possible base residues modulo \(4\ell\), exactly one has opposite parity to \(j\). Denote its representative by \(e_j\in[0,4\ell-1]\). The condition
\[
                         2k+1\equiv j-e_j\bmod4\ell
\]
then specifies one class of \(k\bmod 2\ell\), all allowed in (3). Write \(\mathcal K_j\) for this class intersected with (4). This set is independent of all bits.

## Coverage of one row class

Write a candidate row in (7) as \(y=j+4\ell z\), using the representative \(0\le j<4\ell\). There are \(m\asymp h/\ell\) consecutive integers \(z\). For each \(k\in\mathcal K_j\) use its chosen type \(a\), and times in the chosen subinterval. Let \(U_t\) be the base block's left endpoint. At time \(t\), the possible \(z\)'s in this class are a consecutive interval of length \(W\), starting at
\[
              \frac{U_t+e_j-(2k+1)(T-t)/a-j}{4\ell}.
\]
Each is attained with probability \(1/(2W)\). The starts have common difference
\[
              p_k=2W+\frac{D}{2\ell a}(2k+1).
\]
Indeed \(t\) advances by \(2D\) and the left endpoints by \(8\ell W\), since the types alternate within one scale. The \(p_k\)'s are distinct even across the two choices of type, because an odd number is never twice another odd number. We have \(W<p_k\le10^4 k\).

Over the candidate range, the windows of length \(W\) therefore agree with a periodic set of \(W\) consecutive residues modulo \(p_k\). In fact even the first window ends below the candidate range and the last one starts above it, by the bounds after (6). The windows for one \(k\) are disjoint. Define \(X(z)\) to be the number of \(k\)'s hitting \(z\) in the actual random list, and use \(\mathbb E\) for the average over the independent heights and a uniform candidate \(z\). Then
\[
     \mathbb E X=\lambda+O(b/m),\qquad
                   \lambda=\sum_{k\in\mathcal K_j}\frac1{2p_k}.
\]
Here a final incomplete period changes the number of window positions by at most \(W\). By (5),
\[
 \lambda\ge\frac1{20000}\sum_{k\in\mathcal K_j}\frac1k
 \ge \frac1{20000}
       \left(\frac{\log(K_+/K_-)}{2\ell}-1\right)
 \ge 1000\ell .                                                  \tag{8}
\]
For the middle inequality, the first admissible integer is less than \(K_-+2\ell\), and the sum is bounded below by integrating \(1/x\) over successive steps of size \(2\ell\).

For \(k\ne k'\) put \(d=\gcd(p_k,p_{k'})\). The number of compatible pairs of window residues is at most \(W^2/d+W\), by fixing the first and counting the second modulo \(d\). Each gives at most \(m d/(p_kp_{k'})+1\) candidate positions. At one of these positions the conditional probability of both hits is at most \(1/(4W^2)\). For two different times this follows from independence. At the same time the hits are impossible since the two displacements in (6) differ. The times here are determined by \(z,k,k'\) and the chosen bits before the random bases are exposed.

Thus the contribution of this ordered pair to \(\mathbb E X(X-1)\) is at most
\[
                  \frac{1}{4p_kp_{k'}}
                  +\frac{d}{4W p_kp_{k'}}+O(1/m).
\]
For \(P=10^4 b\), the distinctness of the steps and the bound
\[
 \sum_{i,j\le P}\frac{\gcd(i,j)}{ij}
       \le\sum_{d\le P}\frac1d
                     \left(\sum_{r\le P/d}\frac1r\right)^2
       \le(1+\log P)^3
\]
give
\[
              \mathbb E X(X-1)
              \le\lambda^2+\frac{(1+\log P)^3}{4W}+O(b^2/m)
              \le\lambda^2+1
\]
for large \(h\). Indeed \(b^2/m=h^{-1+2\delta+o(1)}\) or smaller, and \(b\ge C/\beta\ge\beta^{-5}\), with \(W\ge\sqrt b\). The function \((1+\log(10^4 b))^3/\sqrt b\) decreases throughout this range and is already less than one at its lower endpoint.

Since \(\lambda=O(1+\log b)\), we conclude
\[
        \mathbb E (X-\lambda)^2\le \lambda+2,\qquad
        \Pr(X=0)\le (\lambda+2)/\lambda^2\le1/\ell.
\]
This estimate is uniform in the chosen bits. It bounds the expected fraction of missed rows in every candidate class.

## One list for every target and assignment

For fixed \(T\) and fixed bits, let \(Z\) be the number of distinct banned rows from this count. Of the \(h/2\) rows of color \(c_v\), we discarded at most \(8q\) at the top and \(h/\ell+1\) in the excluded class modulo \(\ell\). The expected loss from uncovered positions in the remaining classes is at most \(h/\ell\). Thus \(\mathbb E Z\ge h/2-3h/\ell\).

There are at most \(T\) independent heights used, and changing one can change the size of the union by at most \(b\). The [bounded differences calculation](owner_marked_first_example.md#counting-equal-rows) gives
\[
       \Pr\{Z< h/2-5h/\ell\}
          \le \exp\!\left(-\frac{2h^2}{\ell^2 T b^2}\right)
          \le \exp\big(-\Omega(\beta^2 T/\ell^2)\big).
\]
We used \(b=O(h/(\beta T))\) from \(T/4\le R\le T\). The exponent in magnitude is at least \(h^{1-\delta-o(1)}\), uniformly. This absorbs the \(2^{b+1}\) assignments and \(O(h)\) possible \(T\)'s since \(b\le h^{\delta+o(1)}\). This union bound is why the bits may be chosen even after seeing the entire list.

Start the retained prefix at zero and include all columns through \(2R_0 q\). This length is at most \(h^{2-\delta}\) at sufficiently large heights. If the prefix extends through \(P_0 q\) with \(P_0\ge 2R_0\), consider the targets through
\[
                         P_1=\min((1+\beta)P_0,R_{\max}).
\]
For \(T\le P_1\) the needed times satisfy \(t\le(1-2\beta)T\le(1-\beta)P_0\), so all their columns are retained, including the \(o(q)\) offsets. The multiples of \(8\ell\) in \([2R_0,P_1]\) have spacing \(8\ell\), and the horizontal spacing is \(8\ell q=h/32\). These targets exist from the first round since \(\beta R_0\gg\ell\). Their neighborhoods extend the prefix through \(P_1q\), with integer endpoints rounded down if needed. Iteration reaches \(R_{\max}q>h^2/(2NC)\), proving (2).

The result uses the whole radius-\(h\) neighborhood at each step. A rule changing only the triggering columns need not acquire the later source clusters by this argument.
