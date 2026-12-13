# An odd-height invariant and a bridge through one interior row

13 December 2026

The [sparse insertion theorem](owner_sparse_span.md) at even height permits only changes between the extreme rows apart from the new double. At odd height such changes can fail even if there are no old interior points at all. The obstruction comes from a conserved count of transitions between the extremes.

There is also a positive result. For \(h=2k+1\) with \(k\) prime, **every legal bi-infinite word on the two extremes belongs to the same recurrent singleton component**, for any two-part cut with all remote owners. Each pair of consecutive sectors of the transition count can be joined in either direction using a single point in row two. In particular every cross pair has a return in that component. The component is not asserted to have maximal rate.

## The exact rule on the two extremes

Put \(k\ge2\), \(h=2k+1\), \(B=k^2\), and denote a point in row one by \(E_t=0\) and a point in row \(h\) by \(E_t=1\), at column \(t\). These bits indicate the chosen rows, regardless of the row cut. Write
\[
                 s_j(t)={\bf1}_{E_t\ne E_{t+j}}.
\]

For a singleton word on these rows, the [relative tests](segment_width.md#relative-obstructions) are equivalent to the following condition for every \(r,s>0\) with \(rs=B,\ r<s\), whenever the four columns are present.
\[
          E_t=E_{t+r+s}\quad\Longrightarrow\quad E_{t+r}=E_{t+s}.
                                                                  \tag{1}
\]
Even for a word with interior points or doubles, (1) is necessary on any such four singleton columns on the extremes.

Indeed a chord with an extreme endpoint has no vertical alternative in the strip, since the length exceeds the vertical change for distinct columns. No tilted triple of extreme points can complete in the strip. Its two tilted legs would each traverse the whole height. This leaves a mixed comparison of a private side \(U\) and a private diameter \(V\), with equal lengths and \(U\) perpendicular to the displacement of their midpoints. The common chord is the translate of \(U\) to the midpoint of \(V\). If \(U\) traverses the height, it cannot translate vertically, and then perpendicularity and \(U_x\ne0\) preclude a nonzero translation. So \(U\) must be horizontal and \(V\) must traverse the height. They have equal horizontal midpoint. Denote their ordered positive widths by \(D>F>0\). The difference of their squares is \(4k^2\). Thus
\[
                       r=(D-F)/2,\qquad s=(D+F)/2
\]
are positive integers with product \(B\), and the four columns have exactly the offsets in (1). Conversely, if (1) fails, the outer points are the horizontal side and the inner points form the other diameter. The common chord joins the outer columns at height \(k+1\). It is a side of an axis rectangle and a diameter of a tilted one, giving the forbidden comparison.

The two paths from \(t\) to \(t+r+s\) through the inner columns have the same transition count if their endpoints differ, since each count is one. If their endpoints agree the two counts are equal exactly when the inner bits agree. Thus (1) is precisely the integer identity
\[
                   s_r(t)+s_s(t+r)=s_s(t)+s_r(t+s).              \tag{2}
\]

## The conserved count

Take \(r=1,\ s=B\). The count
\[
                C_t=\sum_{i=0}^{B-1}s_1(t+i)-s_B(t)              \tag{3}
\]
is even, since the parity of the sum determines whether the endpoints differ. By (2) we have \(C_{t+1}=C_t\). This holds on any interval of extreme letters, including a one-sided infinite tail, for consecutive indices where (3) is defined. In a bi-infinite word its common value \(C\) is an even integer in \([0,B]\).

Equivalently every window of \(B\) consecutive transition bits has weight \(C\) or \(C+1\). Indeed the parity of the weight determines \(s_B\), so the weight restriction with fixed even \(C\) implies (3) and hence the \(1,B\) rule. When \(k\) is prime that is the only factor pair in (1). At other heights there can be additional rules.

## A counterexample to insertion using only the two extremes

Use the alternating word \(E_t=t\bmod2\) on the entire line. It is legal for every cut by (1), since \(s+r\) and \(s-r\) have the same parity. Its count is \(B\) for even \(k\), \(B-1\) for odd \(k\).

First let \(k\ge4\) be even, so \(h\equiv1\bmod4\). Use the balanced cut \(\pi=Q\) where \(Q(y)=\binom y2\bmod2\). The two extremes have color zero, and \(\{4,7\}\) is a cross pair. We cannot insert this pair at any column \(x\) with just finitely many changes of extreme letters, keeping every other column a singleton on an extreme.

In fact suppose only that the half-line strictly to the right of \(x\) consists of extreme letters with an eventually alternating tail. By (3) its count is \(B\). Thus **every** edge there alternates. Put
\[
                        n=6(h-7)=12(k-3).
\]
This is even and \(n>1\). The letters at \(x+1,x+n\) are on opposite extremes. Together with \((x,7)\) they make a tilted right angle, since the horizontal product \(n\) cancels the vertical product \(-6(h-7)\). The fourth point is at column \(x+1+n\), row \(h-6\), which is strictly interior and has color one. The singleton at that column has color zero. This violates the one-corner owner test. In particular the owner used by the violation is a cross pair different from \(\{4,7\}\).

There is a version with one edited row for odd \(k\ge7\), so \(h\equiv3\bmod4\). Take \(\pi=Q\) except that \(\pi(h)=0\). This is balanced, since \(Q\) had one more one than zero. The cross pair is now \(\{2,13\}\), and \(\pi(h-12)=1\). Put
\[
                  n=12(h-13)=24(k-6)\le B ,
\]
where the inequality is \((k-12)^2\ge0\). For \(j=1,2,3\), the integers \(n/j\) are distinct even numbers exceeding three. The turn at \((x,13)\) gives the same violation at height \(h-12\) unless
\[
                            E_{x+j}=E_{x+n/j}
                              \qquad(j=1,2,3).                  \tag{4}
\]
But \(C=B-1\) on the right half-line, so among any \(B\) consecutive edges at most one fails to alternate. For \(j=1,2\), if the edge from offset \(j\) to \(j+1\) and all edges from \(n/(j+1)\) to \(n/j\) alternate, the first pair of endpoints differs while the second pair agrees. This contradicts (4). The two resulting sets of edges are disjoint and lie in the \(B\) edges starting at \(x+1\). We would need at least two failures of alternation.

Both examples have no old interior points. They rule out the extreme-only modification even if the permitted interval has any finite length. They do not prohibit an insertion which also changes other letters to interior rows.

## Connectivity when the count is fixed

First, for any \(k\), \(C=0\) requires successive transitions to be separated by at least \(B\) edges and this suffices for legality. Indeed the \(1,B\) rule follows from (3), and \(r+s\le B\) for the other factor pairs since \(r,s\ge2\). Every such comparison then sees at most one transition and satisfies (1). Thus one can pass between any two finite histories in this sector by using a long constant interval, with one well-separated transition if the two bits differ. There is a constant loop. The exponential growth rate in this sector is the positive root greater than one of
\[
                            \lambda^B=\lambda^{B-1}+1 .
\]
Indeed transition strings with the spacing restriction are counted by \(a_n=a_{n-1}+a_{n-B}\) for \(n\ge B\), according as the last bit is zero or it follows \(B-1\) zeros and is one. The first extreme bit contributes just a factor of two. The rate also follows directly by bounding \(a_n/\lambda^n\) between the minimum and maximum of its initial values by induction.

Now take \(k\) prime and use only extreme letters for the moment. For each even \(C<B\) the sector with count \(C\) is strongly connected and primitive. One can use states consisting of the first bit and the \(B\) transitions following it, of total weight \(C\) or \(C+1\). Shifting the state drops its first transition, updates the first bit, and appends a new transition subject only to the weight condition. There are no other rules by primality.

To check connectivity first ignore the starting bit. A transition string can always be rotated by appending the bit dropped. From any string of weight \(C+1\) one can erase a one on its turn, reaching weight \(C\). Every string of weight \(C+1\) is also attainable from weight \(C\), by starting with one of its ones replaced by zero, restoring that one on its turn, and rotating back. At weight \(C\) move a one to any desired zero position by changing that zero to a one as it leaves the window and then erasing the old one when its turn arrives. Return to the original alignment by rotating. These moves connect all weight-\(C\) strings, including the case \(C=0\) where there is only one. To adjust the starting bit, pass through any weight-\(C+1\) string and, if necessary, make an extra lap there. That lap flips the starting bit since \(C+1\) is odd.

For every sufficiently large integer \(m\), choose an even integer \(T\) with \(mC/B<T<m(C+1)/B\). The sequence
\[
                        E_t=\lfloor tT/m\rfloor\bmod2
\]
has period \(m\), since \(T\) is even. Its successive floor increments are zero or one, so every \(B\)-window of transitions has weight \(C\) or \(C+1\). Hence there are closed walks of every sufficiently large length in the connected sector, proving primitivity. If \(C=B\) is possible, the sector consists just of the two alternating phases forming one cycle. All these connectivity assertions hold also in representations by longer histories. Given two legal histories, connect the short state at the end of the first to the short state at the start of the second, then read the rest of the second history.

## Joining consecutive counts through one interior point

Let \(k\) be prime. I construct a bi-infinite path with the left tail in count \(C\) and the right tail in count \(C+2\), for every even \(C\) with \(0\le C\le B-2\). Only the letter at zero is interior. Reflection gives the reverse connection.

In the main construction choose a binary string \(W_1,\ldots,W_{B-1}\) beginning and ending in zero, with exactly \(C\) transitions inside the string. Require also
\[
        W_j=W_{B-j}=0
        \quad\text{for every positive divisor }j\text{ of }2k-1.                 \tag{5}
\]
On negative columns use the \(B\)-periodic extension with residues \(1,\ldots,B-1\) given by this string and residue zero filled by zero. On positive columns use the extension with residue zero filled by one. The circular transition counts are respectively \(C,C+2\), so the separate periodic words have those counts in (3). At column zero place the singleton in row two.

Here are the string choices.

* If \(k\ge5\), put \(m=2k-1\). Take the first \(m\) bits, read inward from the left, to be all zero or alternating starting at zero. Independently do the same from the right. These pieces are disjoint since \(2m\le B-1\). They end at zero since \(m\) is odd, and give in total \(0,m-1\) or \(2m-2\) transitions. The intervening path has \(B-2m\) edges with both ends zero, so can supply any even number up to the largest even integer at most \(B-2m\). As \(B-2m\ge m-3\), the attainable even counts have no gap and reach the largest even integer at most \(B-2\).
* If \(k=2\), take \(000\) for \(C=0\) or \(010\) for \(C=2\).
* If \(k=3\), take \(W_1,W_4,W_5,W_8\) zero and choose \(W_2,W_3\) both zero or both one, independently of the same choice at \(W_6,W_7\). This gives \(C=0,2,4\). In this case (5) needs only \(j=1,5\), the positive divisors of \(2k-1\). We handle \(C=6\) separately below.

We check the whole path. A pure comparison at \(t,t+1,t+B,t+B+1\) containing column zero has \(t=-B-1,-B,-1\) or \(0\). Its four columns cannot all be extreme. Every other pure comparison meeting both sides has \(-B+1\le t\le-2\), with
\[
                    E_t=E_{t+B},\qquad E_{t+1}=E_{t+B+1}.
\]
Thus (1) holds. Comparisons lying to one side pass by the periodic construction.

In any mixed comparison containing the letter at zero the sum of the four private heights would be odd, since row two is even and both extremes are odd. This contradicts integrality of the half-displacement between the chord midpoints. More explicitly, twice that displacement is the difference of the two endpoint sums and must be even in both coordinates. A tilted triple with fourth point in the strip and two extreme letters must turn at the interior letter, with neighbors on opposite extremes. Indeed a leg joining the extremes would shift a full-height segment out of the strip, and two neighbors at the same extreme would also complete outside. The two horizontal changes at the turn must have product \(2k-1\), so have the same sign and odd absolute values dividing \(2k-1\). On either side all those positions have the same bit by construction. This excludes the triple. Every nonvertical chord touches an extreme, excluding vertical alternatives. These facts also exclude hidden rectangles, collisions of triples, and all one-corner tests. The checks use no property of the cut.

For the last case \(k=3,\ C=6\), prescribe \(W_1,\ldots,W_8=01010101\) on the right at \(1,\ldots,8\) and the identical string on the left at \(-8,\ldots,-1\). Extend each side with the rule \(E_{t+9}=1-E_t\) where both sites are on that side. For the remaining residue take \(E_{-9}=W_1=0\) on the left and \(E_9=1-W_8=0\) on the right. The transition bits on each tail have period nine. On the left the seven internal transitions are supplemented by zero more, since \(E_{-10}=1-W_8=0\). On the right they are supplemented by two more since \(E_{10}=1-W_1=1\). Thus the weights are seven and nine, giving counts six and eight in (3). The crossing comparison still uses identical adjacent pairs. On the right the two possible positive offsets \(1,5\) both have bit zero, while on the left \(-1,-5\) both have bit one. The same proof therefore applies.

## Consequence for returns

For prime \(k\) the preceding paths join all the sectors in both directions. Each path agrees with a periodic path on each tail, and the fixed-count argument connects all extreme histories in a sector. Thus in the full singleton graph there is one recurrent component containing all bi-infinite legal extreme words. It is primitive, since it contains the row-one loop.

Every cross label admits a return in this component. Put the double between a left tail in row one and a right tail in row \(h\). This is a chain in coordinate order, hence has neither a tilted triple nor a mixed comparison by the [chain argument](owner_lift_unrestricted.md#verification). Every nonvertical chord has an extreme endpoint, so no vertical alternative is possible. The single double uses its own cross pair and all other owners can remain remote. The constant tails belong to the same component, so the path can be closed there. Consequently every [insertion factor](component_label_product.md) of this component is positive.

The bridges use one interior letter per change of count. They do not give an \(O(h^2)\) bound on the length needed to join arbitrary prescribed tails. The counterexamples concern the stronger requirement that every change except the one double stay on the extremes.


## How many columns must leave the extremes?

Suppose a word has extreme tails of counts \(C,C'\), with just \(m\) columns that are not singletons on an extreme. Then
\[
                              |C'-C|\le4m .                     \tag{6}
\]
This holds for every \(k\ge2\), even if we allow exceptional columns of arbitrary type, provided (1) holds on the remaining columns.

Fill the exceptional columns by independent fair fictitious bits. Compute (3) everywhere on this binary word. Each jump \(C_{t+1}-C_t\) is zero or \(\pm2\) by the two paths in (2), and vanishes unless \(t,t+1,t+B,t+B+1\) include an exceptional column. There are at most \(4m\) such windows. In any one of them condition on all but one of its fictitious bits. At most one choice of the remaining bit violates (1), since that requires both equality of the outer pair and inequality of the inner pair. The expected absolute jump is at most one. The sum of the signed jumps is always \(C'-C\). Taking expectations proves (6).

For **odd prime** \(k\) the minimum number of interior singletons needed to connect two extreme sectors in the full singleton graph is exactly
\[
                           \left\lceil |C'-C|/4\right\rceil .
\]
In particular going from the constant to the alternating sector requires \(\lceil(B-1)/4\rceil\) such letters. The length of the path is unrestricted. We need only prove that a single interior letter can increase the count by four. Then repeat, use the earlier bridge for a final increase by two if necessary, and reflect for decreases. All joins within a sector use just extreme letters by the connectivity already proved. One can use full histories longer than the span of any test at these joins.

### Increasing the count by four

Fix even \(0\le C\le B-5\). On the left at \(-B+1,\ldots,-1\) put a string \(u_1,\ldots,u_{B-1}\) with \(C+1\) transitions, starting at zero and ending at one. Select one flat edge \(u_j=u_{j+1}\). On the right at \(1,\ldots,B-1\) use
\[
                      v_i=\begin{cases}
                              u_i&i\le j,\\
                              1-u_i&i>j .
                            \end{cases}
\]
Then \(v\) starts and ends at zero and has \(C+2\) transitions. Require
\[
                   v_i=0,\qquad u_{B-i}=1
                         \quad\text{for all }i\mid 2k-1,\ i>0.  \tag{7}
\]

Take \(E_{-B}=0\) and extend to the left by complementing after \(B\) positions, so \(E_{-B-1}=1-u_{B-1}=0\). On the right take \(E_B=1\) and extend periodically with period \(B\). Both transition sequences have period \(B\). Their weights in one period are \(C+1\) on the left and \(C+4\) on the right, hence their counts are \(C\) and \(C+4\).

Use row two at zero. As before the only pure comparisons crossing the splice use the adjacent pairs \(u_i,u_{i+1}\) and \(v_i,v_{i+1}\). For \(i\ne j\) they are identical or complementary. In the complementary case equality of the outer bits means \(u_i=1-u_{i+1}\), which gives equality of the inner bits as well. At \(i=j\) the outer bits are opposite by flatness. The four remaining crossing windows contain the interior letter, and the parity and vertical checks are unchanged. Equation (7) prevents every tilted triple through that letter by the same product \(2k-1\).

For \(k\ge5\) take the first and last \(m_0=2k-1\) letters of \(u\) as follows. On the left use a constant or alternating string beginning at zero. On the right use a constant or alternating string ending at one. Both pieces have odd length, so the intervening path goes from zero to one. The two pieces supply \(0,m_0-1\) or \(2m_0-2\) transitions. In the middle case take the left piece alternating and the right piece constant. The \(B-2m_0\) intervening edges can supply any odd number from one to \(B-2m_0\). Thus every desired odd total \(C+1\le B-4\) is attained, since \(B-2m_0\ge m_0-2\) for \(k\ge5\). If the right piece is constant take a flat edge in it. Otherwise both pieces alternate, and there is a flat edge between them since \(C+1<B-2\). In either case the first \(m_0\) letters are unchanged in \(v\), so (7) holds.

For \(k=3\), use the following strings. The only divisors in (7) are 1 and 5.

| \(C\) | \(u\) | \(j\) | \(v\) |
|---:|---|---:|---|
| 0 | 00011111 | 1 | 01100000 |
| 2 | 00010001 | 5 | 00010110 |
| 4 | 01010001 | 5 | 01010110 |

This proves attainment in (6) up to the necessary rounding.
