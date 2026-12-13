# Several prime lattices and a growing number of column classes

12 December 2026

I give a quantitative extension of [the recurrence proof](component_recurrence.md). It allows the number of classes to grow, different primes, different height residues even at a single prime, and missing points. It uses a gap condition on the column residues within each prime. Only the endpoints in large groups of source pairs will need to satisfy the lattice condition.

## Hypotheses and conclusion

Use the [local color test](component_color_test.md), with cutoff \(D_0=h^{2-d}\), maximum gap \(J_0=\lceil h^d\rceil\), and desired list exponent \(1-b\). Fix constants \(B,R,C\ge 1,\ 0<c\le1,\ 0<\delta<d\), taking \(R\) integral. Suppose the points of \(S\cap F\) in the block lie in at most \((\log\log h)^B\) classes in total as follows.

* A class is given by a prime \(p\in[ch,Ch]\) and a column residue \(j\in[0,p-1]\). Its points at \(ip+j\) have heights \(a_j+p z\), where \(1\le a_j\le p\). Use at most one class for each \((p,j)\), with one \(a_j\) and one \(R_j\). Interpret \(j\) relative to its prime in all subscripts. The allowable \(z\)'s have absolute value at most a fixed \(K\). The height modulo four is a function \(R_j(i\bmod p)\), filled in at unused arguments with residues of possible heights in that class.
* For each fixed \(p\), and each fixed \(a_j\), the circular distances of different residues of this type are either at most \(R\) or at least \(h^\delta\). There is no such requirement between different primes or distinct height residues.
* At columns \(tp+j\) of these classes in the packet of the color test, use \(c_0(R_j(t))\). Assume the forced colors, where present, agree with these prescriptions and are mutually consistent elsewhere. It suffices to check this when each prescribed column belongs to at most one prime, as will follow below.

Then except for \(o(h^2)\) choices of \(x\in I\), the local color test has a solution. One may also allow at most \(h^{1-3d}\) additional arbitrary old points among the sources, imposing the same hypotheses on the forced colors. The conclusion is conditional on the stated structure of the list and the assumptions of the local test. The number of represented classes can be as large as any fixed power of \(\log\log h\).

## A quantitative recurrence estimate

For fixed \(k\ge 5\) use [Theorem 1.1 of Leng, Sah and Sawhney](https://arxiv.org/pdf/2402.17995#page=1), which bounds the size of a subset of \([N]\) without a proper \(k\)-term arithmetic progression by
\[
              O_k\!\left(N\exp(-(\log\log N)^{c_k})\right),
              \qquad c_k>0 .
\]
We record a consequence with uniform constants. Fix \(A>0,\ 0<\eta<1\). Given any coloring of \(\mathbb F_p\) in a bounded number of colors and a fixed finite set of bounded integer coefficients \(\Lambda\), all but at most \(p/(\log\log p)^A\) centers \(t\) admit at least \(p^{1-\eta}\) choices of nonzero \(w\in\mathbb F_p\) for which \(t\) and all \(t+\lambda w\), \(\lambda\in\Lambda\), have the same color.

Suppose otherwise. Some color contains a set of bad centers of density \(\theta\gg(\log\log p)^{-A}\). Include zero in \(\Lambda\) and enclose it in a fixed integer interval of \(k\ge5\) consecutive integers. Put \(N=\lfloor p^{\eta/6}\rfloor\). For uniform independent \(a,u\in\mathbb F_p\), the preimage of this bad set under \(n\mapsto a+un\) on \([N]\) has expected density \(\theta\). For \(\gg \theta p^2\) maps with \(u\ne0\) this density is at least \(\theta/2\). By the displayed bound each such preimage contains a proper progression of length \(k\) when \(p\) is sufficiently large. Write it using the enclosing interval as \(n_0+l\lambda\), with positive \(l\), so the index at \(\lambda=0\) is \(n_0\). The map supplies \(t=a+u n_0,\ w=ul\). Given this pair and \(n_0,l\) the map is determined. There are at most \(N^2\) possible witnesses \(n_0,l\), so there are \(\gg \theta p^2/N^2>p^{2-\eta}\) resulting pairs, contradicting badness.

## Reducing the list to large groups

For each signed gap \(r\) with \(0<|r|\le J_0\), group all ordered pairs of \(S\cap F\) with this gap by
\[
       \left(q,\ i\bmod q\right),\qquad
       q=|s|/\gcd(|s|,|r|)\ge h^{1-d},
\]
where \(i\) is the first column and \(s\ne0\) is the vertical change. The lower bound on \(q\) is necessary for a projection at the specified cutoff. Call a group large if it contains at least \(h^{1-8d}\) pairs. Over the entire block there are at most \(h^{9d+o(1)}\) large groups, since at each gap there are at most \(|S|\le h(\log h)^6\) pairs.

**Reduction.** It suffices in the hypotheses above to cover just the endpoints of pairs in large groups, still allowing \(h^{1-3d}\) arbitrary exceptions among these endpoints. Use the original test, with all its forced colors and the original \(D\). The remaining points of the old list need satisfy no lattice condition.

Indeed fix \(r\) and for a target \(v\) form the set of pairs projecting onto it from the smaller groups. Two distinct targets \(v,v'\) share at most \(h^{1-8d+o(1)}\) pairs. The modulus \(q\) of each shared group divides \(v-v'\), which is nonzero and \(O(h^2)\), and the first residue is then prescribed. Use the divisor bound. With \(N\) targets receiving at least \(h^{1-3d}\) such pairs each, let \(U\) count incidences with those targets. By Cauchy applied to the multiplicities of the pairs,
\[
         U^2\le |S|\left(U+N^2 h^{1-8d+o(1)}\right),
          \qquad U\ge Nh^{1-3d}.
\]
The second term on the right is \(o(U^2)\) if \(N>0\), so \(N\le h^{3d+o(1)}\). Over all gaps we exclude the \(6h\)-neighborhoods of at most \(h^{4d+o(1)}\) targets, costing \(o(h^2)\) positions for the double. Elsewhere the discarded groups contribute \(O(h^{1-2d})\) raw projections per target. This is negligible for both the threshold \(h^{1-d}\) defining \(D\) and the number of rows constructed below. Only projections are discarded in this estimate. In particular a triple with vertices outside the large groups can still force a bit.

## Separating the primes and the height residues

If two classes have different primes \(p,p'\), coincidences at each fixed signed horizontal offset are specified modulo \(pp'\). In a block of length \(O(h^2)\) this gives \(O(1)\) occurrences. Thus all cross-prime pairs of absolute gap at most \(J_0\) together number at most \(h^{d+o(1)}\). An additional arbitrary point costs at most \(O(J_0)\) ordered pairs, so these extra points also contribute at most \(O(h^{1-2d})\) bans per target. We need only count projections, without imposing the colors.

For a common prime, each ordered pair of residues specifies at most one signed gap \(r\) with \(0<|r|\le J_0\). For fixed source heights the vertical difference \(s\) is fixed. If the height residues differ, then \(p\nmid s\). With \(q=|s|/\gcd(|s|,|r|)\), a projection onto \(v\) requires the first column to equal \(v\bmod q\). By the cutoff, \(q\ge h^{1-d}\). The first column is already fixed modulo \(p\), and \(\gcd(p,q)=1\). Thus there are \(O(1+h^2/(pq))=O(h^d)\) pairs for this target, or \(h^{d+o(1)}\) over all such types, including the bounded choices of heights.

For equal height residues write \(s=p k\). The first source column \(ip+j\) and \(v\) agree modulo \(p\), since \(p\nmid r\). Write \(v=tp+j\), so its partner is in the second residue at step \(t+e\) where \(|e|\le1\). The projection equation is
\[
                     r(t-i)+k(y-a_j-pz)=0.                    \tag{1}
\]
For \(|r|\ge h^\delta\) it requires \(y\equiv a_j+p z\bmod (|r|/\gcd(|r|,|k|))\). There are at most \(h^{1-\delta+o(1)}\) such rows over all these pairs at a target. This is a bound on the number of rows, with no need for a bound on the number of projections onto each row.

Two minor distinctions are useful. Multiple hits on one row count once when testing the number of survivors. Also the definition of \(D\) in the color test counts projections before merging them. Any \(v\in D\) must lie in some class, since the raw counts from discarded groups, cross-prime pairs, extra points and different-height-residue pairs total \(o(h^{1-d})\). For the long gaps with \(p\mid s\) we use \(v\equiv j\bmod p\) here, even if very few distinct rows are hit.

For the color assignment the only possible ambiguity is a site belonging to two different primes. Discard all \(x\) within \(6h\) of any such coincidence. This costs \(h^{1+o(1)}\) positions by the same Chinese remainder count at offset zero. A packet may meet several primes at **different** columns. What is needed for the hypothesis on forced bits is uniqueness of the prime at each prescribed column, not throughout a packet.

## Choosing many rows

Let \(D_1\) be four times the least common multiple of \(1,\dots,R\). Take
\[
         0<\eta<\min(\delta,b)/4,\qquad A>B+3 .
\]
For each class separately color \(t\) by \(R_j(t)\) and the entries \(R_{j'}(t+e)\) for all neighbors of equal height residue and signed gap at most \(R\). Here \(j+r=j'+ep\) as in (1). There are at most \(2R\) neighbors. Include also the bin of the representative of \(t\) in a partition of \([0,p-1]\) into boundedly many intervals of length at most \(\min(p/3,h/(8D_1))\). In the recurrence estimate include \(1,-1\) and all integer coefficients \(kD_1/r\) for \(0<|k|\le 2K,\ 0<|r|\le R\), taking both signs. The dimension and the number of colors are fixed independently of the number and locations of classes.

For a good \(t\), use a signed representative \(l\) of \(w\) of absolute value at most \(h/(8D_1)\), given by the difference at coefficient 1. Choose \(Y=a_j+p z_t\) representing \(R_j(t)\) in the strip. Take \(y=Y\pm D_1 l\) toward the longer half. This gives at least \(p^{1-\eta}/2\) different rows of the desired residue. In any short-gap projection onto such a row, (1) implies \(i\equiv t\pm(kD_1/r)l\bmod p\). The two source heights therefore have residues \(R_j(t),R_{j'}(t+e)\). It follows that \(y+s\) is in the desired residue of the partner. The boundedly many relevant shifts cost at most \(O_K(G)\) rows to avoid all exceptional targets and partners. The prescribed partner is in \(T_x\) by its definition.

The previous bounds discard \(o(h^{1-\eta})\) further rows. Thus more than \(h^{1-b}\) rows remain at every such \(v\). For all the classes combined the number of exceptional columns is
\[
         O\!\left(h(\log\log h)^{B-A}\right)=o(h),
\]
since each index modulo \(p\) occurs only a bounded number of times in a given class on the block. Discard the \(6h\)-neighborhoods of these columns. This completes the proof.
