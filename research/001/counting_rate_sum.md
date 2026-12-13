# A finite sum for the first loss in the full counting rate

Let
\[
     G=(\log h)^2(\log\log h)^2,\qquad R=(\log h)^4/h ,
\]
and write \(\Lambda_h^-,\Lambda_h^+\) for the liminf and limsup of \(a_h(m)^{1/m}\) as \(m\to\infty\) at fixed \(h\). Here \(a_h(m)\) counts the **unrestricted** optimal blackouts on the labeled grid. We give one arithmetic quantity depending only on \(h\) which estimates both bases to additive error \(O(G)\). Its definition involves no eigenvalues and no graph of histories.

Use the [protected quadratic alphabet](periodic_protected_components.md) on the infinite height-\(h\) strip with \(c(y)=Q(y)\), \(t(x)=Q(x)\), \(Q(s)=\binom s2\bmod2\). Put \(A_x=\{1\le y\le h:c(y)=t(x)\}\) and \(a=(\prod_{x=1}^4|A_x|)^{1/4}\). Form the following list of sets of points, called prescriptions.

* Use the four corners of a hidden tilted rectangle, and the four private points in each side versus diameter comparison.
* Use the six private points in two tilted rectangles sharing one corner.

The geometry must fit in the height strip. Keep a set only if all its columns are distinct and all its points \((x,y)\) have \(y\in A_x\). **Merge identical point sets**, even if there are several producing configurations. For an integer \(i\), let \({\cal P}_i\) consist of the distinct remaining sets with least occupied column \(i\), with no restriction on the location of any unprescribed common points. Each of the four lists in the following sum is finite by the span bound.
\[
                   M_h=\frac14\sum_{i=1}^4
                         \sum_{S\in{\cal P}_i}
                               \prod_{(x,y)\in S}|A_x|^{-1}.      \tag{1}
\]
The symbol \(M_h\) in this note denotes the sum, unrelated to a width bound.

**Theorem.** Both signs satisfy
\[
              \boxed{\displaystyle
              \Lambda_h^\pm=\frac h2-\frac h2 M_h+O(G).}          \tag{2}
\]
The same estimate holds for the largest singleton rate over all balanced cuts. In particular
\[
 \frac{72}{5\pi^4}-o(1)\ \le\
          \frac{h/2-\Lambda_h^\pm}{\log^4 h}
 \ \le\ \frac{72}{5\pi^4}+\frac{2}{3\pi^2}+o(1).                 \tag{3}
\]
The fixed-height question of whether the two bases are equal is separate. Formula (2) has error smaller than its first correction in the limit of growing heights.

## Two prescribed points at any horizontal separation

We strengthen Bound B of [the insertion proof](odd_singleton_dominance.md). Conditioning an independent quadratic phase on any two prescribed letters at distinct sites, the total probability of all compatible four- or six-letter prescriptions touching at least one pin is at most \(h^{-1+o(1)}\), uniformly in the distance. Throughout this proof the same estimates hold for any fixed number of pins, at most six, **excluding** events all of whose letters are fixed.

We give details of the only large-distance issue. In a mixed comparison where the two points are on different private chords, let \(R'=(a',b')\) be their displacement with \(d=|a'|>0,\ |b'|\le h\). The horizontal separation need not exceed \(O(h^2)\), since otherwise there is no such frame. Orient the chords from the pins, and write \(U\) for the nonvertical side, \(V\) for the diameter and \(H=2R'+V-U\) twice the displacement of their midpoints. We have \(U\cdot H=0,\ |U|=|V|,\ V\ne\pm U,\ H\ne0\). If \(U\) is horizontal, \(H_x=0\) and each of the \(O(h)\) choices of \(H_y\) determines \(U\) by \(4U\cdot R'=|H-2R'|^2\). Otherwise write \(U=g(i,j),H=k(-j,i)\) with \(ij k\ne0,\ g>0,\ (i,j)=1\). Put \(T=|kj|\), \(B=ia'+jb'\ne0\). Then
\[
 4gB=(kj+2a')^2+(ki-2b')^2,\qquad
                  B\mid ((a')^2+(b')^2)(kj+2a')^2 .            \tag{4}
\]
Indeed multiply the first equality by \((a')^2\) and use \(a'(ki-2b')=kB-b'(kj+2a')\). From \(g|j|\le h,\ |ki|\le 2h\) we get
\[
                 (kj+2a')^2\le 8h^2d/T+4h^2.                  \tag{5}
\]

For \(d\le 8h\), (5) implies \(T=O(h)\). If \(d>8h\) there are two cases. For \(T\le d\) the left side is at least \(d^2\), hence \(T\ll h^2/d\ll h\). For \(T>d\) one gets \(|kj+2a'|\le\sqrt{12}\,h\). In either case the signed product \(kj\) ranges over only \(O(h)\) integers. Factoring it, then using (4) to choose \(B\), determines \(i\) in \(h^{o(1)}\) ways per product, except when \(kj=-2a'\). For this one product allow all \(O(h)\) possible \(i\). Equation (4) determines \(g\). This yields \(h^{1+o(1)}\) mixed comparisons and hence the asserted load at two pins, since two letters remain free.

For completeness, a single prescribed point sets both translations and leaves \(h^{2+o(1)}\) four-point shapes or \(h^{4+o(1)}\) six-point shapes. In a rectangle two pins fix a side or a diameter giving \(O(h)+h^{o(1)}\) possibilities. If two pins form one private chord, the other vector has \(h^{o(1)}\) choices by its squared length and there are \(O(h)\) midpoint displacements since the side is nonvertical. Three fixed points of a four-letter prescription leave at most two possibilities per assignment of roles, by line-circle intersection as in Bound A there. In a six-point shape choose the common row in at most \(h\) ways. With \(s\le2\) private heights fixed in either triple, the two vertical leg increments have \(O(h^{2-s})\) possibilities and the horizontal increments follow by factoring their product. When three private points in one triple are pinned, that triple determines the common point. The other triple then has the same bound without a free common height. Thus if \(j\) points are pinned the six-point estimate is \(h^{5-j+o(1)}\) shapes for \(j<6\). At least one pin in the shape fixes horizontal translation. This proves the assertion by assigning roles to the fixed set of at most six pins and summing the free letter probabilities.

## Extracting the leading mass

Write \(\lambda_Q\) for the protected rate at the indicated cut and phase. We have
\[
                    \log\lambda_Q=\log a-M_h+h^{-2+o(1)}
                                                               \tag{6}
\]
where the last term denotes a signed error bounded in absolute value by \(h^{-2+o(1)}\).

Use a finite word and keep each distinct prescription with at least one witnessing frame contained in it. Away from the ends these are exactly the lists of (1), repeated with period four. Thus the summed probabilities are \(nM_h+O_h(1)\) for width \(n\). At each site the unconditional load is \(O(R)\) by the [shape estimates](long_support_tail.md). The conditional local lemma with charges \((1+O(R))p\) for event probabilities \(p\) gives the upper bound \((1+O(R))p\) on each conditional event probability after avoiding any earlier events.

For the lower bound, order all six-point prescriptions **before** all four-point prescriptions. Force the next event after first conditioning on the earlier tests disjoint from its columns. It occurs at its independent probability \(p\) given only those exclusions. In the forced experiment an earlier compatible prescription touching the forced sites cannot be fully pinned. Its size is at least that of the current one and duplicates were removed. Thus the total probability of all incident earlier events in this experiment is at most \(h^{-1+o(1)}\) by (4)–(5) and the other pin estimates. At every variable the remaining load is small. Applying the conditional local lemma to restore the incident exclusions gives probability at least \(1-h^{-1+o(1)}\) of avoiding them given the disjoint ones. Dividing by the corresponding probability before forcing can only increase this bound. The conditional probability of the next event is therefore \(p(1+O(h^{-1+o(1)}))\).

The log avoidance probability is now minus the sum of the probabilities with relative error \(h^{-1+o(1)}\). Indeed \(\max p=O(h^{-4})\). Divide by \(n\), add the product log count per column and let \(n\to\infty\). Since \(M_h=O(R)\), this proves (6). This argument counts four-point events even if some are redundant in the presence of six-point ones. The order and the conditional estimate account for the resulting error.

Finally the [quantitative comparison over all cuts](quadratic_rate_window.md) puts the logs of both bases of the full optimum count between \(\log\lambda_Q\) and \(\log\lambda_Q+O(G/h)\). Use \(\log a=\log(h/2)+O(h^{-2})\) and \(hM_h^2=o(1)\) to obtain (2). The [six-point calculation and mixed upper bound](phase_cost_comparison.md) give
\[
 \left(\frac{144}{5\pi^4}-o(1)\right)R
 \ \le M_h\le\
 \left(\frac{144}{5\pi^4}+\frac4{3\pi^2}+o(1)\right)R .
\]
As \(G=o(\log^4 h)\), this proves (3).

## Finite check

[The reference implementation](counting_rate_sum.py) generates all tilted rectangles incident to a chosen point by factoring the vertical product. It treats the two-shared-corner case separately because neither common point has to satisfy the phase. For six private letters the shared point must be in the phase by the rectangle identity. Tilted comparisons with an axis rectangle on a horizontal or oblique common segment are included explicitly. With no arguments the program compares the complete sets of prescriptions with the independent finite-frame diagonal generator in [segment_width.py](segment_width.py).

| Height | Distinct relative prescriptions | \(M_h\) |
|---:|---:|---:|
| 4 | 12 | \(3/16\) |
| 5 | 50 | \(179/648\) |
| 6 | 164 | \(281/729\) |
| 7 | 524 | \(9037/20736\) |
| 8 | 1736 | \(69/128\) |

Both generators agreed on every prescription in this table. With a single height argument only the strip generator runs. At height 16 it gave 303368 relative prescriptions and \(M_{16}=237861/262144\). This is a check of (1). Neither the large-height approximation (2) nor the small-load hypothesis behind (6) is asserted at these small heights.
