# A failed local test in a component admitting every label

13 December 2026

The local projection test can fail even when **all** the insertion factors in the component are positive. The construction uses a finite table of 17 offsets. At the distinguished offset I keep the switchable sequence of period 43. At every other special offset the height is constant. This makes it possible to clear any prescribed pair of rows and then insert the label by [protecting a sparse set of columns](owner_lift_unrestricted.md).

Here I require the contradictory demands and the sparsity of both kinds of marks. I do not require the second points giving the contradictions to agree with the reference phase. The [construction for one return](owner_lift_return.md) includes that extra conclusion.

## Result

Fix \(0<b<d<.01\). At arbitrarily large even heights there is a balanced row cut differing from \(Q(y)=\binom y2\bmod2\) on \(O(1)\) rows, a recurrent component \(C\) of its singleton graph with the full owners and a periodic word in \(C\) with these properties.

* Every block of \(5L\) columns has \(O(h)\) errors against \(Q(x)\), counting a site if either its actual or reference row color disagrees. Here \(L=2(1+\lfloor(h-1)^2/4\rfloor)\).
* There is a list of \(O(h)\) specified points in the block. For one label every position in the middle \(L\) columns has a horizontal blocker on the list. Within one column of that blocker, at most \(O(h^{1-d})\) rows survive the projections of the list for **any** choice of the target and partner colors. This fails the [local test](component_color_test.md) at cutoff \(h^{1-b}\) wherever the preliminary restrictions hold.
* Every cross pair has a return to \(C\) with no blanks. In particular all the [insertion factors](component_label_product.md) are positive.

The component need not have maximal rate for this argument. The word on which I specify the list need not be typical of the component.

## The 17 offsets

Put \(K=43,\ A=10^{12},\ N=4A+1\). Take arbitrarily large primes \(p>100N^2\) with \(p\equiv1\bmod172\) and \(h=Np+1\). For an elementary supply of primes, take \(u\) a multiple of 172 and of a given finite list of primes. The integer
\[
                         (u^{86}+1)/(u^2+1)>1
\]
has an odd prime divisor outside the list and different from 43. At such a divisor the order of \(u\) is 172 or 4. Order 4 would make the alternating sum for the quotient equal to 43 modulo the prime. Thus the order is 172.

As in [the periodic word](owner_lift_return.md#the-periodic-word), write \(Y(n)=1+pn\) and color the lattice rows \(Y(n)\) by \(n\bmod2\), all other rows by \(Q\). Use signed offsets \(c\) in the columns \(tp+c\) with \(|c|<p/2\). At offset zero use the index \(A+2[3t]_K\), where \([\,]_K\) takes representatives \(0,\ldots,42\). At offset one use \(A+121\). The 17 additional offsets and their constant indices \(A+C\) are as follows.

~~~
       r             C
      -2      -9999994
      -1      20000031
       2      30000068
       6     -39999804
     -14     -49999712
     -10     -59999620
      -6     -69999932
       3     -79999964
      -5     -89999860
      -3     100000003
     -78    -109997622
     -66     120001992
     -62     130000932
     -58     140002338
     -54     150001046
     -50    -159998892
     -46    -169999816
~~~

All other offsets use the two extreme rows. Use row one when \(|c|\le N^2+82\) and the extreme of color \(Q(tp+c)\) otherwise. This gives the discrepancy estimate and period \(4Kp\). Use the 19 special offsets in the block for the old list.

Here is the entire check of the coverage property of the table. For each \(w=0,\ldots,42\) and sign, some row with that sign of \(C\) supplies two indices \(a\) for which
\[
           z=2[3a]_K,\qquad f=(C-z)/r\in\mathbb Z,\qquad
                        f(w-z)\equiv a\bmod K,                   \tag{1}
\]
and their two \(z\)'s differ by two modulo four. With the displayed table stored in pairs in `table`, the following is executable Python.

~~~python
for w in range(43):
    for sign in (-1, 1):
        for r, C in table:
            if sign * C < 0:
                continue
            residues = set()
            for a in range(43):
                z = 2 * ((3 * a) % 43)
                if (C - z) % r == 0 and ((C - z) // r * (w - z) - a) % 43 == 0:
                    residues.add(z % 4)
            if residues == {0, 2}:
                break
        else:
            raise AssertionError((w, sign))
~~~

The [replay](check_owner_switch.py) generates the entries from their two congruences and verifies all 86 cases. One way to find the table is to take two half-heights \(x,z'\) of opposite parity with \(r\mid 2(x-z')\). Subtract the two equations in (1) after multiplying by \(r\) and using \(3a\equiv x\) or \(z'\). For \(w\ne0\) the result after eliminating \(C\) is
\[
                    6(w-2x)(w-2z')+wr\equiv0\bmod K .
\]
For \(w=0\) one can use \(x=0\). This gives short lists of candidate congruences for each \(r\). Only the direct verification of the table is needed.

## Contradictions at the blockers

Take the label \(\{Y(A),Y(A+121)\}\) and the columns \(v=Tp\) with \(K\mid T\). The [horizontal argument](owner_lift_return.md#the-failure-in-the-periodic-word) applies verbatim, using \(v\) for \(p\nmid x\) and \(v+1\) otherwise.

For a proposed row \(y\) at \(v\) use
\[
                   w=(y-1)/p-A\bmod K,
\]
with division modulo \(K\), and take the positive sign below or at \(h/2\), negative above. For each of the two witnesses in (1) put
\[
         i=v+pf(y-Y(A+z)),\qquad s=p(C-z).
\]
Since \(p\equiv1\bmod K\), we have \(i/p\equiv a\bmod K\). The ordered pair from \(i\) to \(i+r\) therefore has the required heights and
\[
                       r(v-i)+s(y-Y(A+z))=0 .
\]
Both shifted rows \(y+s\) are in the strip because \(|C-z|<N/4\) and their shifts have the selected sign. The sources lie within the block since \(|f|<N/4\). Delete the lattice rows, and all rows within \(h^{2-d}/p\) of any of the 43 base heights. These are \(O(h^{1-d})\) rows and enforce the required distance. Both shifted rows are then off the lattice and their colors are opposite. They demand different colors at the same column \(v+r\), which is within the packet of the local test. This proves the failure.

## Clearing any two rows

Choose an arbitrary label, not necessarily the one in the preceding section. I change the periodic word on a finite interval so that neither **interior** row of this label occurs in \([-2L,2L]\). For the extreme rows no change is required.

For each unwanted height at a constant offset, change its index by 1000 or 2000, choosing a value outside the label. The separate constant offsets remain in disjoint intervals, also disjoint from the base range \([A-86,A+84]\). At offset one the lowest possible index is \(A+121\).

At the base the initial indices are \(A+2j\), \(0\le j\le42\). Any label can meet at most one such row since all have actual color zero. If it does, use the successive profiles
\[
         n_0(t)=A+2l+2[3t-l]_K,\qquad l=0,-1,\ldots,-43.
\]
The final profile uses just \(A-86,A-84,\ldots,A-2\). A change from \(l\) to \(l-1\) leaves every class except \([3t]_K=[l-1]_K\) unchanged. On that class it decreases the index by 86. Translating \(t\) by a representative of that class and subtracting \(A+2(l-1)\) from the height index identifies the two profiles with (1) of the [offset switch proof](owner_offset_switch.md), one on each side of a step. Indeed \([3t-l+1]_K\) is then the normalized residue. The profile at a step therefore passes the single-offset tests.

Implement the changes one at a time moving from left to right, leave a middle interval containing \([-4L,4L]\) at the desired profiles, then undo the changes in reverse order. Choose the times of the changes so that their columns are more than \(10L\) apart, for example with gaps of \(20L\) groups. These are finitely many steps at every fixed height. Any comparison of span at most \(L\) thus sees at most one step. A vertical alternative to a nonvertical chord also has span at most \(h\).

For clarity, in each such window the proof of [the two blocking heights](owner_lift_return.md#changing-the-two-blocking-heights) needs just the following facts.

* At a base step the only varying offset is the base. Its internal triples have distinct white completions by the translated switch proof and their parity is the required one. A triple with a long leg of horizontal length divisible by \(p^2\) and a short leg to a different offset must use the base for the long leg. Thus its completion is at a different offset from the internal completions.
* At a constant-offset step the base is periodic and has no internal triple, by the nonisotropic reduction modulo 43. The changing constant offset has just two levels separated by 1000 or 2000. Its internal comparisons pass by the single-boundary argument for offset one. The two nonzero difference ranges, at most 86 and at least 1000 respectively, are disjoint. Hence a common fourth point still determines its long offset and its triple by the displayed perpendicularity equation in that proof.
* With no boundary the same checks apply. The background is low within \(N^2\) of all special offsets, including the negative ones. The vertical and mixed calculations between offsets use the separation of the special intervals, their inclusion in \((0,N/2)\), the constant parity at each special offset and disjoint nonzero difference ranges for varying offsets. All these properties hold in each window.

These checks give both original and modified singleton legality. In particular there is no need for the intermediate words to continue giving the contradictory projections.

## All factors are positive

On the modified block \([-3L,3L]\), only \(O(1)\) nonextreme rows occur and they occupy \(O(1+L/p)=O(h)\) sites. Apply the [sparse insertion proposition](owner_lift_unrestricted.md) at even height with, for example, \(\delta=1/2\). It gives the chosen double with all owners tested, keeping the word outside the block. The two unchanged tails close the walk as in [the one-label example](owner_lift_return.md#inserting-and-returning).

In the notation of the [component product formula](component_label_product.md), for this component of root \(\lambda\) and matrix \(M\) the matrix of paths with all labels is
\[
       B_{E_{\rm all}}(m)=
              m^{q_h}\Big(\prod_e\kappa_e\Big)M^m+
                         O_h(m^{q_h-1}\lambda^m),\qquad
                     \prod_e\kappa_e>0 .
\]
Pairing with the two normalized positive Perron vectors gives a single equivalent for that weighted count. This does not give a single equivalent for the free-ended optimum count. It supplies neither dominance of the component nor the comparison across possible periods and chains.

The [paths in both directions](owner_boundary_return.md) identify this component with the one containing the constant word. That gives a single equivalent with unit weights when both end histories are singleton and belong to this component.
