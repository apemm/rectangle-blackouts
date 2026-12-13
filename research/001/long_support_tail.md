# The long supports of a quadratic phase

12 December 2026

Let \(Q(y)=y(y-1)/2\) and use any of the periodic alphabets
\[
     c(y)=Q(y)+wy+z,\qquad t(x)=Q(x)+ux+v,\qquad
                  {\cal A}_x=\{1\le y\le h:c(y)=t(x)\},
\]
where the equalities of colors are modulo two. Denote the number of legal phase words on \(\ell\) consecutive columns by \(s_t(\ell)\) and the exponential rate per column by \(\lambda_t\). The starting column can be arbitrary. We use the [protected support description](periodic_protected_components.md) and the arithmetic in the [phase comparison](phase_cost_comparison.md).

Put
\[
 L=\log h,\qquad R=L^4/h,\qquad R_2=L^2(\log L)^2/h,\qquad
                    W=\lfloor h^2/L^8\rfloor.
\]
The frame of a test includes all corners of both rectangles when there are two, including corners where no letter is prescribed. Its span is the difference of extreme column indices. Write \(s_t^{\le W}(\ell)\) for the number of words passing only the tests with frame in the interval and span at most \(W\).

**Theorem.** Use independent uniform letters in the phase alphabets. At every fixed column the sum of probabilities of geometric tests prescribing a letter there is \(O(R)\). For tests of span greater than \(W\) it is \(O(R_2)\). Uniformly in the interval length and start,
\[
 \log s_t(\ell)\le\log s_t^{\le W}(\ell)
       \le \ell\log\lambda_t+O\big(\ell R_2+WR\big).              \tag{1}
\]
In particular \(WR=O(h/L^4)=o(h)\). For any two choices of the quadratic color and time functions at the same height,
\[
                     |\log\lambda_t-\log\lambda_{t'}|
                                 =O(R/h).                      \tag{2}
\]
All constants are absolute for large enough height. The coloring can be unbalanced after truncation to the height.

## Counts with a long frame

The geometric tests are hidden tilted rectangles, mixed comparisons with four private points, and pairs of tilted rectangles with one common point and six private points. We may discard an impossible prescription in one column. Since the phase identity automatically removes the owner tests, there are no further kinds to count. Count configurations even if the same prescription has several descriptions. A test prescribing \(r\) letters has probability at most \((3/h)^r\). To count the possible translations of a shape at a fixed column, choose the role of the prescribed point there and then at most \(h\) vertical translates. All shapes below are counted before translation unless stated otherwise.

For a tilted rectangle based at a vertex the legs have the form \(k(i,j)\) and \(l(-j,i)\) with \(i,j\ge1,\ (i,j)=1\), nonzero signed \(k,l\), and \(|k|j,|l|i\le h\). The number of multiplier pairs is \(O(h^2/(ij))\), giving \(O(h^2 L^2)\) rectangles. If the span of one rectangle exceeds \(W/2\), one of \(|k|i,|l|j\) exceeds \(W/4\). Thus
\[
                  \max(i/j,j/i)\gg h/L^8.
\]
With \(a=\min(i,j),\ b=\max(i,j)\) we have \(a\le C L^8\) and \(h/(C L^8)\le b\le h\). Both harmonic sums on these ranges are \(O(\log L)\). Hence at most \(O(h^2(\log L)^2)\) rectangles pass the span condition. All hidden rectangles together have load \(O(L^2/h)\). For a six-point frame the two rectangles are based at the common point, so if the frame span exceeds \(W\), at least one of them has span greater than \(W/2\). This gives \(O(h^4L^2(\log L)^2)\) such shapes instead of \(O(h^4L^4)\) in total. After translation and multiplication by the six-letter probability these are the required bounds.

For a mixed comparison let \(U\) be the private side, \(T\) the perpendicular translation to the common side, and \(V\) the private diameter in the second rectangle. We have \(|V|=|U|\), \(V\ne\pm U\), \(U_x,V_x\ne0\). The midpoint of the diameter \(V\) is that of the common side. The three vectors therefore determine the shape. If \(U\) is horizontal, \(V_y\ne0\) and
\[
                       (U_x-V_x)(U_x+V_x)=V_y^2 .
\]
There are \(O(h)\) translations \(T\), and summing the factor counts over \(1\le |V_y|\le h\) gives \(O(hL^2)\) choices for \(V_y,U_x,V_x\). Indeed
\(\tau(v^2)=\sum_{d\mid v}2^{\omega(d)}\) and \(\sum_{d\le h}2^{\omega(d)}/d\le\sum_{d\le h}\tau(d)/d=O(L^2)\). The load of this entire case is \(O(L^2/h)\).

For nonhorizontal \(U\), orient the side to the right and put
\[
           U=g(i,\sigma j),\qquad T=k(-\sigma j,i),
       \qquad (i,j)=1,\quad g,i,j>0,\quad k\ne0,\quad \sigma=\pm1 .
\]
Here \(gj,|k|i\le h\), in particular \(i,j\le h\). The horizontal span is bounded by \(|U_x|+|T_x|+|V_x|\) since the common side and \(V\) have the same midpoint. Using \(|V_x|\le |U|\le gi+gj\), the span is at most
\[
                          h(2i/j+j/i+1).
\]
Thus the long frames again satisfy \(a\le CL^8,\ b\ge h/(CL^8)\) for the smaller and larger direction components.

Let \(A(n)\) be one quarter the number of ordered signed representations of \(n\) as a sum of two squares, and \(A_{ij}=A(i^2+j^2)\) for coprime \(i,j\), zero otherwise. We use the unweighted estimate after (6) and the fixed-coordinate estimate in the proof of (7) of the [arithmetic calculation](phase_cost_comparison.md#arithmetic-for-the-mixed-comparisons),
\[
   \sum_{g\le X}A(g^2)\ll X\log(2X),\qquad
   \sum_{a\le b\le X} A_{ab}\ll X\log(2X)
                       \quad\text{for each fixed }1\le a\le X.  \tag{3}
\]
In the second sum only \(b\) varies, with uniform constant. The bounds follow there by counting roots of \(-1\) modulo divisors, using the smaller half of the divisor pairs in the second estimate. By the sum-of-two-squares factorization the number of \(V\)'s at fixed \(g,i,j\) is at most \(4A(g^2)A_{ij}\). Summing over \(g\le h/j\), allowing \(O(h/i)\) choices of \(k\) and both signs, gives at most
\[
                        O\left(\frac{h^2 L A_{ij}}{ij}\right)
\]
shapes for \(i,j\). On a dyadic range \(B\le b<2B,\ b\ge a\), (3) bounds the sum of \(A_{ab}/b\) by \(O(L)\). On the full range there are \(O(L)\) such ranges for \(b\) and the harmonic sum on \(a\) is \(O(L)\). On the long-frame range there are \(O(\log L)\) such ranges and \(\sum_{a\le CL^8}1/a=O(\log L)\). Including the two orders of \(i,j\), the number of mixed shapes is therefore \(O(h^2 L^4)\) in all and \(O(h^2 L^2(\log L)^2)\) for long frames. This proves the load estimates for mixed tests and completes the first assertion.

Two features of the counts will be useful below. For \(r=4,6\), we have bounded the number of shapes by \(O(h^{r-2}L^4)\) without any color restrictions. Fixing one specific point as any one corner, private or common, determines both translations for each role, so the same bound applies to the number with this point specified. Fixing one column of a prescribed letter and requiring a corner at a specified height likewise determines both translations after the roles are assigned.

## Joining finite intervals

We use the [conditional local lemma](protected_sea_primitivity.md#an-exponential-loss-for-avoiding-the-anchor). Each geometric test depends on at most six random variables. The \(O(R)\) load at each variable means that twice the event probabilities satisfy the local lemma inequalities for large \(h\). Thus given avoidance of any one sublist, the cost in negative log probability of avoiding a further disjoint list of indices is at most a constant times the sum of probabilities on that list.

Fix \(\ell\ge1\) and take \(0\le q\le3\) with \(\ell+q\) divisible by four. Concatenate \(k\) copies of a word interval of length \(\ell\), each followed by \(q\) fresh letters. First impose just the short tests lying entirely within the respective copies. The number of words at this stage is
\[
                       \big(s_t^{\le W}(\ell) B_q\big)^k ,
\]
where \(B_q\) is the product of the \(q\) alphabet sizes. All copies have the same initial phase. Every omitted short test has a prescribed letter among or within \(W\) columns of the added sites or within \(W\) columns of a join. This remains true if only an unprescribed corner crosses a join. Their combined probability is \(O(kWR)\). All long tests have combined probability \(O(k(\ell+q)R_2)\). The conditional local lemma restores both lists at this order of cost. Taking logarithms, dividing by \(k\) and sending \(k\to\infty\) at fixed \(h,\ell\) gives
\[
   \log s_t^{\le W}(\ell)+\log B_q
             \le(\ell+q)\log\lambda_t+O\big(WR+(\ell+q)R_2\big).
\]
Here one can use the limsup of the per-letter counts for the rate. Since every alphabet has size \(h/2+O(1)\), \(q\log\lambda_t-\log B_q\le O(1/h)\). This proves (1). The empty interval is immediate.

## Comparing truncations of the height

Take the strip of height \(h+1\) with the same formulas for colors and time, and delete either its top or bottom row \(r_0\). Before reindexing the remaining \(h\) consecutive rows, use signs \(+\) and \(-\) for the original and reduced strips. On an interval of \(n\) columns let \(P_+\) and \(P_-\) be the product probabilities that all geometric tests in the respective strips are passed. Here each probability uses independent uniform letters in its own phase alphabets. We prove
\[
                      |\log P_+-\log P_-|=O(nR/h).              \tag{4}
\]

Work first in the larger product measure. Denote passage of the geometric tests by \(G\), and let \(U_x\) be the event that the row at \(x\) is \(r_0\), of probability \(p_x=O(1/h)\) or zero. Write \(D=\bigcap_x\overline{U_x}\). Given \(D\), the product law is the smaller one. Besides the tests in the smaller strip, any remaining possible larger-strip violation must have an unprescribed corner at row \(r_0\). For each \(r=4,6\) and each column of a prescribed letter, the final observation of the shape counts bounds their number by \(O(h^{r-2}L^4)\). Hence the additional load is \(O(R/h)\) per site. The old tests and the additional ones have total load \(O(R)\). Restoring the additional tests by the conditional local lemma proves
\[
                        \log\Pr(G\mid D)=\log P_-+O(nR/h).      \tag{5}
\]

For the reverse conditioning, at any column \(x\) and any earlier set of unary avoidances we have
\[
    \Pr\left(U_x\mid G,\ \overline{U_j}\ \text{for earlier }j\right)
                            =p_x(1+O(R)).                      \tag{6}
\]
For \(p_x>0\), first condition on those unary avoidances and on all geometric exclusions disjoint from \(x\). This leaves the probability of \(U_x\) equal to \(p_x\). The conditional probability of passing the remaining geometric tests before a pin is at least \(\exp(-O(R))\) by the local lemma, since their total load is \(O(R)\) and the earlier unary tests add at most \(O(1/h)\) per site. The same lower bound holds if we first pin the letter at \(x\) to \(r_0\). Indeed on the remaining independent variables each compatible test touching the pin now has probability \(O(h^{1-r})\), and there are \(O(h^{r-2}L^4)\) such tests by the fixed-point count. Their total load is \(O(R)\), which also bounds their added load at every remaining site. Tests disjoint from the pin keep their previous loads. Thus the conditional local lemma still applies after the pin, and both conditional passage probabilities are between \(\exp(-O(R))\) and one. Their ratio proves (6). For \(p_x=0\) the identity is automatic.

Since \(p_x=O(1/h)\), multiplying the complementary probabilities in (6) gives
\[
                  \log\Pr(D\mid G)=\log\Pr(D)+O(nR/h).
\]
Bayes' identity and (5) now give (4).

Write \(a_\pm\) for the geometric means of the four successive alphabet sizes in the respective strips. From (4) on taking exponential rates,
\[
              |\log(\lambda_+/a_+)-\log(\lambda_-/a_-)|
                               =O(R/h).
\]
A shift of the time pattern does not change the rate. Indeed deleting the first column of an interval gives the corresponding upper comparison to the shifted phase with a factor at most \(h+1\) for the deleted letter, and iterating over the period forces equality of rates. All four quadratic time functions are shifts of one another. Deleting the last row preserves \(c(y)\), while deleting the first row and reindexing gives \(c(y+1)=Q(y)+(w+1)y+z+w\). Complementing both colors and the time pattern has no effect on the alphabet. Thus the two deletions and the time shifts cover every pair of choices at height \(h\). Finally each color class has size \(h/2+O(1)\) and the two sizes sum to \(h\). Each occurs twice per time period, so \(\log a_-=\log(h/2)+O(1/h^2)\). The normalized comparison through height \(h+1\) proves (2).
