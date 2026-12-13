# Replacing letters in a leading component

12 December 2026

I use the full singleton graph of a fixed balanced row cut, including all its remote owners. The two-sided estimates give a common replacement of most columns in a window. They also put a bound on the total number of cyclic classes of large components. The graph has up to \(h^L\) full histories, where
\[
               L=2(1+\lfloor(h-1)^2/4\rfloor).
\]
The new bound on the number of classes is \(\exp(o(L))\).

## Statement

Fix sufficiently large \(h\), and take any strongly connected component of radius at least \(\lambda_Q\). Use actual colors in the row cut throughout. Write \(I\) for an interval of length \(L\) in a length-\(n\) path, with margins of \(2L\) on either side. All the following statements about typical intervals hold outside an exponentially small fraction of paths as \(n\) grows at fixed height, and on each such path outside \(o_h(1)n+O_h(1)\) choices of left end. Here \(o_h(1)\) tends to zero as \(h\) grows.

**Theorem.** For some absolute \(\xi>0\), on a typical interval one can retain the original letters on a set \(F\subset I\) of size at most \(h^{2-\xi}\) and do the following.

1. At each remaining column prescribe an arbitrary list of at least \(h^{1-\xi}\) ordinary rows of its original actual color. There is a choice of \(\lfloor h^\xi\rfloor\) different rows from each list, besides its original row, for which **every combination**, including the option of the original row, is legal with the original exterior. All resulting histories are in the same cyclic class of the component.
2. Keep just the record of the internal color sequence, \(F\) and the actual letters at \(F\). If two typical intervals of the same cut have this record, using the sets in the proof, a single replacement word works for both exteriors. Thus their histories belong to the same component and the same cyclic class.

In particular the sum of the periods of all components with radius at least \(\lambda_Q\) is at most \(\exp(O(h^{2-\xi}\log h))\), even summing over all balanced row cuts. One can use the same result with an interval of any fixed multiple of \(L\). More precisely, the two replacement assertions hold, with the class conclusion for any complete internal history, and the record count has the same order in the exponent.

The record uses the actual colors **inside** the interval. It need not include the neighboring histories, their colors or the pins used in the estimates. Its size bound alone does not imply that there is just one cyclic class.

## Choosing the common exceptional set

Use parameters \(\nu=10^{-16}, e=\nu/1000\). Put \(\xi=\nu/100\). These are within the ranges of [the mixed estimate](bridge_two_sided_mixed.md). Use \(\epsilon=20\nu\) in [the owner estimate](owner_two_sided.md), where the allowed old-list exponent is larger than \(e\). We restrict the old list to \(h^{1+e}\) in all arguments. Use the more restrictive bound \(h^{1+e}\) also on the mark and exceptional counts, and \(h^e\) on the number of internal boundaries. The cost of a constant number of intervals or margins can be absorbed by first imposing these bounds with exponent \(e/2\).

Here are details of the records used to justify these restrictions. By [the product cover](bridge_products.md) and [the slope theorem](quadratic_slope.md), we can assume the cut is within \(O(G)\) edits of a quadratic coloring \(c_0\), where \(G=\log^2 h(\log\log h)^2\). Within a region of constant majority slope \(u\), relative to \(t(i)=\binom i2+ui\bmod2\), the actual colors \(\Gamma_i\) have the following description.

* Off an exceptional set \(E\), the bit \(\Gamma_i+t(i)\) is constant on each of the consecutive pieces of a partition. Include in \(E\) all original letters in exceptional rows, all mismatches on long pieces, and the free positions of the product cover. Also include positions of long pieces of the other slope. Such a position is adjacent to a mismatch, a piece end, or an incorrect slope bit, up to end positions.
* In the whole path, except for exponentially few paths, the number of sites in \(E\) and of changes of \(\Gamma_i+t(i)\) together is \(O(nh^{-1+e/20})+O_h(1)\). Indeed exceptional rows occur with probability \(O(G/h)\) under the products, giving the stated bound by the binomial tail and the product comparison. The other counts use the two results just cited. The number of piece boundaries is \(O(nG/h^2)+O_h(1)\), and the number of changes of majority slope is \(O(nG/h^3)+O_h(1)\).
* Discard intervals touching a majority slope change in their margins. Double counting now gives the stated local bounds except for a fraction \(o_h(1)\) of left ends. On one enlarged interval the number of possible records of colors, positions of \(E\), marks and piece boundaries is at most \(\exp(O(h^{1+e/2}\log h))\) using the preceding tighter restrictions.

Given such a record and a list \(S\) of at most \(h^{1+e}\) previously revealed points in the enlarged interval, let \(F(S)\) be the union inside \(I\) of all the deterministic exceptional sets in [the two-sided proof](bridge_two_sided.md), [the mixed proof](bridge_two_sided_mixed.md), and the first estimate of [the owner proof](owner_two_sided.md). The union has size
\[
                   |F(S)|\le h^{2-\nu+e+o(1)}.                 \tag{1}
\]
For a longer interval take the union over a fixed number of constituent intervals. The displayed bound uses the actual input sizes for the occupancy exclusions, since the radius multiplier there is \(h^{1-\nu}\). All other exclusion counts have stronger savings. Include every site in \(E\) in this union. All positions outside \(I\) are kept. We never charge the probability of a letter merely because its position is kept.

## One load for partial replacements

At each \(v\in I\setminus F(S)\) make a family of forbidden prescriptions on the new letters, always requiring a new letter at \(v\) for its load. In the geometric tests we may use either an original or a new letter at every other replaceable column. In a triangle with an owner, check the color of the missing vertex against the prescribed column color and then use only the three black letters. Include the analogous alternatives in the vertical test. Match original prescriptions against the original word. Keep one copy of each resulting nonempty prescription on new letters. This family over all \(v\) rules out all choices mixing original and new letters. Indeed a violation on original letters alone is excluded by legality. A missing corner with unchanged column color sees the same owner relation, even when its column was resampled. The horizontal diagonal alternative needs two black points in one column. An oblique pair with an axis rival uses the mixed test when the tilted pair is a side, and equal diagonal classes give the hidden test. These are exactly the singleton cases of [the segment criterion](segment_width.md#relative-obstructions).

Use the capped load
\[
       Z_v=\frac3h\sum_y\min\left(1,\sum_{A\ni(v,y)}
                                  (3/h)^{|A|-1}\right)
\]
over the union of prescriptions. In expanding one factor, fix the roles of original and new points in the template. This adds at most \(2^6\) patterns. An unexposed required original point costs its independent atom, a new point costs \(3/h\), and an already exposed original point is a pin. A newly prescribed letter in a previously exposed column is charged as new. These conventions are also valid if we merely bound the union from above by allowing every available original point to be kept.

For clarity, the merging steps for six points still hold in this union. When two exposed private points in the rectangle of \(v\) have the same target and completion, the same other-rectangle expression bounds their union. Its original and new roles can be specified separately. When dropping the first rectangle outright charge just the target row. In either case we have a pointwise majorant of the cap by [the two merging rules](bridge_six_near.md#expansion). Any complete pinned first rectangle uses actual letters, so legality gives at most one at each completion. Cases involving a new point at one of the available original columns have that point among the unpinned prescriptions. The analogous merging of a single forbidden row in the four- and three-point estimates also works over the union.

Thus at \(v\notin F(S)\) every conditional factor has cost at most \(h^{-\nu/3}\), for any fixed number of additional pins. For the vertical test, which is worth detailing, a gap at most \(h\) gives only divisor counts for the row difference by factoring the square of the gap. A pinned partner has \(O(h^\nu)\) possible columns. An unpinned partner in \(E\) has the same bound on columns and \(O(h)\) translations. For every other unpinned partner both prescribed rows are ordinary and follow a common phase since \(v\) is far from the piece ends. An exceptional endpoint is required on the other diameter by [the parity identity](bridge_products.md#vertical-diameters-at-a-cut), giving just \(O(G)\) translations. In the expansion these last restrictions are used only on the event that the record is correct. Together the cost is \(h^{-1+\nu+o(1)}\).

## Passing to actual words

For a fixed enlarged interval and fixed record, maintain the event that the record is correct, the original is legal, and **every** list of at most \(h^{1+e}\) original points fails to yield \(Z_v\le h^{-\nu/5}\) at all replaceable \(v\). In an independent product start with the empty list. At a step multiply this event indicator by
\[
                     h^{k\nu/5}\sum_{v\notin F(S)} Z_v^k
\]
with \(v\in I\). Expand successively, leaving the event indicator in place at every prefix. The list is updated only after a step. Within it the \(5k\) additional pins are allowed in the conditional estimate. For a fixed \(k\) with \(k\nu>1000\) each step has sum of coefficients at most \(h^{-10}\). Use \(\lfloor h^{1+e}/(5k)\rfloor\) steps. The resulting upper bound \(\exp(-\Omega_k(h^{1+e}\log h))\) absorbs the local record count. If \(nh^{-e/4}\) left ends fail we can take \(\gg nh^{-2-e/4}\) disjoint enlarged intervals. Independence under the product beats the binomial choice of left ends and the [product comparison](bridge_products.md#applying-the-cover). This proves the claimed typicality. We need one successful list at each such interval and take \(F=F(S)\).

## Selecting rows and counting classes

For any row at which the cap was reached, forbid that row individually. Drop events containing any such banned choice. At each replaceable column the sum of the numerical event weights is now at most \(h^{-\nu/5}\). To choose \(\lfloor h^\xi\rfloor\) alternatives per site, sample that many different rows uniformly from each list after deleting the original row, independently across columns. The probability of including any one prescribed row is at most \(2h^{-1+2\xi}\). Since there are at most six columns in a prescription, the sum of probabilities at a site is at most \(2^6 h^{12\xi-\nu/5}=o(1)\). Twice the probabilities therefore give valid local lemma parameters, using the sum over at most six sites to bound the neighborhood product below by \(1/2\). There is a simultaneous choice. Including the original option is legitimate by the union used to define \(Z_v\). This proves the first assertion.

For two records agreeing as stated use the same random rows at each replaceable site, excluding both originals when selecting the alternatives. Impose the two families of prohibitions simultaneously. This at most doubles the preceding small bound. All tests entirely on retained letters are valid separately on each path. Choosing one new row everywhere possible now gives the same word on \(I\) in both paths.

One can complete either original path to a walk internal to its component on both sides of \(I\). The replacement still connects its unchanged endpoints at unchanged times, so every intervening state belongs to that same component and the same cyclic class at each fixed time as before. A common history thus identifies both the component and class. The possible records number at most \(\exp(O(h^{2-\xi}\log h))\) by (1) and the piece description. The sets \(F\) can even be encoded by the list and the original local record.

In a component of period \(p\), an arbitrarily long typical path spends a fraction \(1/p+o_n(1)\) of its time in each class. Hence at least half the classes occur at a typical interval, for sufficiently large \(h\), by taking \(n\) large at fixed \(h\). The constants in the typical fraction are uniform over the surviving cuts. Use one record per such class, count the cuts by \(2^h\), and absorb the factor two. This proves the period bound.

The record count limits how many components could supply leading poles. It does not ensure that any one component is primitive. The [insertion proof](component_insertions.md) permits a single color change in almost every position. A previously safe missing corner is then a possible obstruction.
