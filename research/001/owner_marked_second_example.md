# Quadratic growth with the second point marked

13 December 2026

Put \(L=\log\log h\). I give an example matching the order \(hL\log L\) of the [second-point bound](owner_small_divisors.md). In the construction the first points agree with the phase and all the second points disagree. Even though all specified points together pass the rectangle tests, repeated enlargement under a fixed fraction cutoff can reach quadratic width. The example uses many vertical moduli dividing one integer. This allows many progressions to supply the same set of targets while using disjoint source columns.

## Statement

Use \(Q(x)=\binom{x}{2}\bmod 2\) for both the balanced row cut and the proposed time phase. For each fixed \(0<\delta<10^{-4}\) there are arbitrarily large heights with a partial singleton list of \(O(hL\log L)\) points having the following properties.

* The [positive tests](segment_width.md#relative-obstructions) on the specified points with the full set of remote owners pass. Other columns are empty.
* Start with a prefix of length at most \(h^{2-\delta}\). In the operation of [the distance-dependent bound](owner_small_divisors.md), require in addition that the first point agree with the reference phase, the second be marked, and the projected target and partner rows satisfy
  \[
                  Q(y)=Q(v),\qquad Q(y+s)\ne Q(v+r).
  \]
  Adjoin the radius-\(h\) neighborhood of a column at \(10^{-8}h\) distinct banned rows. This iteration covers an interval of length \(\gg h^2\).

Here all the target colors used for the test are those of the proposed phase. The [completion argument](owner_second_extension.md) gives a bi-infinite legal word, including a variant using the original colors at both tested columns. The [sieve argument](owner_second_sieve.md) bounds the disagreements of the whole word at a smaller fixed cutoff. These examples leave open a rule requiring nearly every row of a color to be lost.

## Choosing the common multiple

Let \(n\) tend to infinity, write \(\lambda=\log n\), and take \(m_0=\lfloor n/(50\lambda)\rfloor\) distinct primes \(p_i\) in \([n,n^2]\). For an elementary supply, the central binomial coefficient \(\binom{2k}{k}\) is at least \(4^k/(2k+1)\). Each prime contributes a power at most \(2k\), since each prime power through \(2k\) contributes at most one to the valuation. With \(k=\lfloor n^2/2\rfloor\) this gives \(\gg n^2/\log n\) primes up to \(n^2\), and at most \(n\) are below \(n\). Set
\[
        P=2^n\prod_{i=1}^{m_0}p_i,\qquad h=128P,\qquad W_*=hP/64 .
\]
We have \(.69n<\log h<.74n\) for large \(n\), and \(L=\lambda+O(1)\). The cut is balanced.

Start at \(W=h^{2-\delta}/2\). One stage enlarges the retained prefix from \(W\) to \(D=fW\), \(f\ge2\), and uses source columns between \(W/4\) and \(W/2\), allowing a further two columns at the right. Lengths may be real, with prefixes taken through their integer parts. At each stage write
\[
               b=\log(W_*/W),\qquad w=\log(n/b).
\]
While \(b\ge100\lambda\), take
\[
                    f=\exp(.01 b w/\lambda).
\]
Here \(b<10^{-4}n\), \(w>\log(10^4)\), \(f\ge2\), and \(b'=\log(W_*/D)\ge .99 b\). After the stage \(w\) increases by at least \(.01w/\lambda\). Thus there are \(O(\lambda\log\lambda)\) such stages. When \(b<100\lambda\), use \(f=2\) until \(W>W_*/2\), requiring at most \(O(\lambda)\) more steps. We always have \(D\le W_*\).

## Enough divisors in the required range

In a stage of the first kind we need \(\lceil f\rceil\) divisors \(d\) of \(P\) in \([e^{b'},2e^{b'})\) such that for any two different choices
\[
           \frac{\gcd(d,d')}{d}\le n^{-k/10},
                  \qquad k=\lfloor b'/(4\lambda)\rfloor .
\]
Indeed \(k\ge .2 b/\lambda\), and \(m_0/k\ge n/(13b)\). Choose \(k\)-subsets of the primes so that each two differ by at least \(k/10\) elements in each direction. A greedy choice supplies at least
\[
  \frac{(m_0/k)^k}{2^k(10e m_0/k)^{k/10}}
          \ge \exp\big(\tfrac12 k\log(m_0/k)\big)>\lceil f\rceil .
\]
For the denominator, sum \(\binom{k}{j}\binom{m_0-k}{j}\) for \(j<k/10\), bounding the second factor by the indicated power. The last two inequalities use \(w>\log(10^4)\) and \(\log(m_0/k)\ge w-\log 13\). Each chosen product is at most \(\exp(2k\lambda)\le e^{b'/2}\). Multiply by a power of two to bring it to the required interval. The power is available since \(b\le10^{-4}n\). The primes omitted from any other subset give the gcd bound.

Put \(q=P/d\) for each such divisor. In a doubling stage take just one \(d\), a power of two in \([W_*/D,2W_*/D)\). In all stages
\[
                  32D/h< q\le64D/h,\qquad q\mid P.
\]
Every \(q\) is divisible by \(2^{\lfloor .99n\rfloor}\), since the exponent of two used in \(d\) is at most \(10^{-4}n/\log 2+1\). In particular the common power of two exceeds \(h^{.92}\). The total number of moduli over the construction is \(h^{o(1)}\), since \(b\log(n/b)=O(n)\).

## Placing the sources

For each \(q\) use candidates \(i\in[W/4,W/2)\cap4q\mathbb Z\). There are \(W/(16q)+O(1)\ge h/(1024 f)+O(1)\) candidates. The intersections of two progressions contain at most
\[
                   \frac{W}{16q} n^{-k/10}+1
\]
points in this interval by the least common multiple and the gcd bound. Since \(f n^{-k/10}\le e^{-.01b}\) and \(f^2=o(h)\), deleting all intersections still leaves at least \(h/(2000f)\) candidates per modulus for large \(h\). In a doubling stage there are no intersections to remove.

Choose \(m=\lfloor10^{-7}h\rfloor\) distinct starts in total for this stage. At each put two points
\[
                  A_i=(i,u_i),\qquad B_i=(i+2,u_i+2q_i),
                \qquad 4\mid u_i,\quad h/2\le u_i\le 3h/4 ,
\]
where \(q_i\) is its modulus. Call these two points a slot. The intervals of starts are disjoint across stages. All starts are multiples of the common power of two, so distinct slots are more than \(h^{.92}\) apart for large \(h\). We have \(Q(u_i)=Q(i)=0\) and \(Q(u_i+2q_i)=0\ne Q(i+2)\). In every stage the active directions therefore have the required order of the mark.

## Choosing heights while excluding the long tilted triples

Process the slots in order of increasing \(i\). At each step choose uniformly from the indicated heights except those producing a tilted triple with an earlier slot, with a whole slot as one leg. Such a leg is \(\pm(2,2q_i)\) or the corresponding vector in the earlier slot. For a turn in the new slot the third point's column must agree with the turn modulo \(q_i\). Since both starts and \(q_i\) are divisible by four, the offsets in the two slots must be the same. Thus the earlier start \(j\) must be divisible by \(q_i\). Each of the two choices of turn excludes at most one height. For a turn in the old slot the analogous assertion holds, and \(i-j\le h q_j\).

To bound the first count let the current stage have prefix length \(W_a\), with \(W_l,D_l\) the lengths before and after stage \(l\). At stage \(l\le a\) the number of earlier starts divisible by \(q_i\) is at most
\[
              \min(m,1+W_l/(4q_i))
                          \le \min(m,1+h 2^{l-a}/256).
\]
Summing and splitting at \(a-l=24\) gives at most \(26\cdot10^{-7}h+o(h)\). For the second count \(i\ge W_a/4,\ j\le D_l/4,\ i-j\le64 D_l\) require \(D_l\ge W_a/257\). There are at most 11 such stages including the current one. These bounds leave at least \(h/20\) choices out of the initial \(h/16+O(1)\).

Consequently every conditional atom given earlier choices is at most \(20/h\). Any given heights at \(k\) specified slots have joint probability at most \((20/h)^k\), by conditioning in order. Independence will not be needed.

## Losses at the targets

For every \(v\in[W,D]\cap 4P\mathbb Z\), each slot of this stage projects from \(A_i\) toward \(B_i\) with
\[
              y=u_i-(v-i)/q_i,\qquad y+s=y+2q_i .
\]
The shift is a multiple of four at most \(h/32\) in magnitude, and \(2q_i\le2P\). Both rows are in the strip. The horizontal distance is at least \(W/2\gg h^{2-\delta}\), and \(Q(y)=Q(y+s)=Q(v)=0\ne Q(v+2)\). For each fixed target, when the next height is exposed the chance of repeating a previous row from this stage is at most \(20m/h\). Thus fewer than \(m/2\) distinct rows have probability at most
\[
                       2^m(20m/h)^{m/2}.
\]
This follows by selecting the steps that must repeat and conditioning in order. Summing over all the stages and targets still gives \(o(1)\).

## Removing the remaining violations

The following checks use the working strip of height \(h\) with all other points absent. It suffices to remove \(o(h)\) slots **in total**. Then every target retains more than \(10^{-8}h\) distinct bans, since a slot supplied only one row there. We show that the expected number of remaining violations is \(o(h)\). By Markov's inequality and the preceding probability estimate the two requirements can be met simultaneously.

The total slot count is \(h^{1+o(1)}\). In an interval of length \(O(h^{1.1})\) there are at most \(h^{.18+o(1)}\) slots by spacing. Thus the number of triples or quadruples of points in this span is at most \(h^{1+.54+o(1)}\). For a tilted right angle some slot occurs once. With all other heights given, perpendicularity is linear or quadratic in that slot height. In the linear case a vanishing coefficient would leave a nonzero product of horizontal changes. Hence there are at most two choices. In a mixed comparison using at least three slots there is also a singleton slot and the norm equation is quadratic in its height. The joint atom bound gives \(O(1/h)\) for each configuration, by summing over the bounded number of other height variables with at most \(h\) choices apiece. The same argument handles vertical rivals between slots at horizontal distance at most \(h\), with an \(h^{o(1)}\) factor for the possible vertical differences from factoring the square of the horizontal gap. Within a slot the length \(2\sqrt{q_i^2+1}\) is nonintegral. All these expectations are \(o(h)\).

A tilted triple of span \(\Delta>h^{1.1}\) has a leg of horizontal length at least \(\Delta/2\). The other leg therefore has horizontal length at most \(2h^2/\Delta=O(h^{.9})\), forcing it to be a whole slot. Such triples were excluded during selection. With no tilted triples we have also excluded hidden rectangles, tilted owner triples and six-point tests.

For the remaining mixed tests write \(U=B-A,\ V=D'-C,\ J=C+D'-A-B\) for the two private chords and difference of sums. We need \(|U|=|V|,\ U\cdot J=0,\ J\ne0,\ V\ne\pm U\). Orient both chords to have positive horizontal component. First suppose the four private points have span \(\Delta>h^{1.1}\) and use at least three slots.

* If \(U_x\ge\Delta/5\), norm equality gives \(|U_x-V_x|\le 5h^2/\Delta\), and perpendicularity gives \(|J_x|\le10h^2/\Delta\). Matching sums and differences puts \(A,C\) within \(O(h^{.9})\) columns and likewise \(B,D'\). Each matched pair belongs to one slot, contrary to the case under consideration.
* Otherwise \(V_x\le U_x+h<\Delta/4\) for large \(h\). The two midpoints are then separated horizontally by \(\gg\Delta\), so \(U_x\ll h^2/\Delta\) and \(U\) is a whole slot. The other chord has length at most \(2h\) and joins two other slots. There are at most \(h^{2+.18+o(1)}\) choices for the slots, choosing the two ends of that chord within \(2h\) of one another. Once the height of the whole slot is given, the norm determines \(V_y\) up to sign. Since \(U_y\ne0\), perpendicularity determines \(J_y\), and these data determine both remaining heights. The probability is \(O(h^{-2})\), enough after summing.

Finally consider two whole slots, with starts \(i<j\), horizontal separation \(d=j-i\), height difference \(z=u_j-u_i\), and moduli \(q,q'\) in that order. If each chord stays within a slot, equality of norms gives parallel chords. Otherwise each chord joins the two slots. For the two chords with equal horizontal change \(d\) their vertical changes are \(z,z+2(q'-q)\). Nonparallel equal lengths require \(z=q-q'\), and perpendicularity to the difference of sums \(\pm(4,2(q+q'))\) requires \(2d=|q^2-q'^2|\). For the crossed chords the difference of sums has horizontal component zero. The side must be horizontal and hence the longer chord in horizontal projection, of width \(d+2\). Thus \(z=-2q'\) and \(2d=(q+q')^2\). For each \(i\) and each of \(h^{o(1)}\) possible \(q'\), these equations give at most two starts \(j\) and a prescribed height difference in each case. The expected number is \(h^{o(1)}\).

Removing all slots touching any violation leaves a legal partial list with all the required projection counts. Every pair used at a given stage lies inside its starting prefix. The targets are spaced by \(4P=h/32\) and their first and last positions are within that distance of the ends of the range. Their radius-\(h\) neighborhoods therefore extend the prefix through \(D\). Iteration reaches at least \(W_*/2\), as claimed.

Stopping the stages earlier also illustrates the distinction between a power saving and (2). A drop in \(b\) from one fixed positive multiple of \(\log h\) to another needs only \(O(L)\) stages. The implied constant can grow as the smaller multiple decreases. This is consistent with the dependence of \(\delta'\) on \(C_*\) in the power-saving bound.
