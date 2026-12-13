# Separating the marked endpoints of owner conflicts

13 December 2026

Consider the second alternative of [the marked-source theorem](component_marked_sources.md). Write \(L_2=\log\log h,\ J=L_2^2,\ H=\lfloor h^{1-5d}\rfloor\). At each of the columns \(v\) in that alternative, take one witnessing ordered pair per lost row, always with exactly one marked endpoint. There are \(\gg h^2\) witnesses. In at least one of the two orders, mark first or mark second, there are \(\gg h^2\) witnesses. Restrict to any such order. For some fixed \(c>0\) we have the following conclusions.

* If the mark is first, keep only \(|s|\ge ch/(J L_2)\). There are still \(\gg h^2\) witnesses. Their marked endpoints contain \(\gg h/L_2\) points at mutual horizontal distances greater than \(H\).
* If the mark is second, keep only \(|s|\ge ch/J\). There are still \(\gg h^2\) witnesses and \(\gg h\) distinct marked endpoints. They contain \(\gg h/\log(2+J)\) points at mutual horizontal distances greater than \(H\).

In particular the weaker separated bound always holds in the second alternative. It needs no hypothesis on the number of partners per mark.

## Removing coincidences

Write \(A=(i,u), B=(i+r,u+s), q=|s|/\gcd(|r|,|s|)\). Any hit requires \(v\equiv i\bmod q\) with \(q\ge h^{1-d}\). Consider two sources with \(0<|i-i'|\le H\). The number of common target columns in the working interval is at most
\[
              1+O\big(h^2\gcd(q,q')/(qq')\big)
\]
by the Chinese remainder theorem. If any such target exists then \(\gcd(q,q')\mid i-i'\), so the count is \(O(h^{2d}\gcd(q,|i-i'|))\).

For a fixed source sum over \(i'\) on both sides. Each \(i'\) has \(O(h^d)\) choices of second point by the short gap and the singleton assumption. Use
\[
 \sum_{t=1}^{H}\gcd(q,t)\le\sum_{b\mid q}b\lfloor H/b\rfloor
                                      \le H h^{o(1)} .
\]
This gives at most \(h^{3d+o(1)}H\) coincidences per source. There are \(O(|S|h^d)\le h^{1+d+o(1)}\) sources. Discard both witnesses of every coincidence. A source gives at most one witness per target by perpendicularity, so the loss is at most \(h^{1+4d+o(1)}H=o(h^2)\). At any remaining target two contributing first columns agree or differ by more than \(H\).

## Counting in bins

Partition the source columns into consecutive bins \(I\) of length \(H\). Let \(I^*\) comprise \(I\) and its two neighboring bins. As \(J_0=o(H)\), a witness from \(I\) has both endpoints in \(I^*\). Let \(w_I\) count the possible second points in \(I^*\), using \(S\cap F\) when the mark is first and just its eligible marked points when the mark is second. Then \(W=\sum_I w_I\) is \(O(h(\log h)^6)\) or \(O(hJ)\) respectively by bounded overlap. The number \(k\) of contributing bins is \(O(hJ)\) in either case since each \(I^*\) meets a mark.

Fix \(0<\lambda\le1\) and count witnesses with \(|s|\le\lambda h\). At each \(v\) a bin uses only one first column if it contributes. Thus it gives at most \(w_I\) witnesses and, by perpendicularity, at most \(2\lambda h^2/\operatorname{dist}(v,I)\), since each nonzero \(r\) is used at most once. The distance cutoff excludes \(v\) within \(h\) of \(I\). Group the rest by \(jh\le\operatorname{dist}(v,I)<(j+1)h\). The target spacing gives \(O(1)\) per \(j\ge1\), and \(j\ll h\). A bin therefore contributes at most
\[
       O\left(\sum_{1\le j\le Ch}\min(w_I,\lambda h/j)\right)
                        \ll \lambda h\log(2+w_I/\lambda).
\]
Split at \(\lambda h/w_I\), allowing an empty initial sum. By concavity the total is at most
\[
                  C'\lambda h k\log(2+W/(k\lambda)).
\]
This bound is increasing in \(k>0\).

When the mark is first use \(k=O(hJ), W\ll h(\log h)^6\) and \(\lambda=c/(J L_2)\). This gives \(O(ch^2)\) for small fixed \(c\) and sufficiently large \(h\), absorbing \(\log(1/c)\) into \(L_2\). Discard these witnesses. Apply the bound at \(\lambda=1\) to the remaining \(\gg h^2\), using just the remaining bins. If \(k\le c'h/L_2\) the bound is \(O(c'h^2)\), impossible for small fixed \(c'\). This proves \(k\gg h/L_2\).

When the mark is second, a fixed \(B\) gives at most one remaining witness per target. Indeed two first columns would be at distance at most \(2J_0\le H\), so they agree by the coincidence deletion, which included pairs across bin boundaries. For \(|s|\le\lambda h\) the target must be within \(\lambda h^2+J_0\) of \(B_x\). Spacing gives \(O(1+\lambda h)\) witnesses per second point. Summing over \(O(hJ)\) marked points with \(\lambda=c/J\) gives \(O(hJ+ch^2)\), small enough for suitable \(c\). The remaining witnesses need \(\gg h\) different second points since there are only \(O(h)\) targets. Apply the bin estimate with \(\lambda=1,\ W\ll hJ\) to the remaining bins. If \(k\le c'h/\log(2+J)\) it gives \(O(c'h^2)\) at sufficiently large \(h\), again impossible for small fixed \(c'\).

In both cases take a largest class of contributing bin indices modulo four and one witness per bin in that class. The selected marks lie in the corresponding \(I^*\), at mutual distances greater than \(H\). Removing any further union of intervals of length at least \(h\) and total length \(O(h^{2-\delta})\) with \(\delta>5d\) preserves the separated lower bounds, as such a union covers only \(O(h^{1-\delta+5d})\) selected marks.
