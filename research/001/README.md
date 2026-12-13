# Sizes and counts for rectangle blackouts

These notes use labeled boards and count all Euclidean rectangles, including tilted ones. They are research drafts. The [problem statement](../../PROBLEM.md) gives the rules. Run the examples below from the repository root. The exact cutoff used in these notes needs only the elementary chain construction, so the arguments are independent of the separate work on quadratic width.

## The size and the exact count

For \(4\le h\le m\), put \(q=\lfloor h^2/4\rfloor\). Let \(N_{h,k}(m)\) be the integer given by (2) and (3) of [the segment formula](segment_width.md). It is computed from connected families of local forbidden segment configurations with a fixed set of row pairs. A connected family fixing a span of \(d\) columns contributes a signed multiple of \(\max(0,m+1-d)\). Products come from its independent connected components. Thus all widths are covered by
\[
 f(h,m)= m+h-1+\sum_{s=h}^q
     \left\lceil\frac{N_{h,m+s}(m)}{1+N_{h,m+s}(m)}\right\rceil ,
 \qquad a_h(m)=N_{h,f(h,m)}(m).
\]
The attainable sizes are exactly the integers from zero to \(f\). Swap the dimensions when \(h>m\). For smaller dimensions see the elementary formulas in the [two-row](../../papers/enumeration/sections/sec3_two.tex) and [three-row](../../papers/enumeration/sections/sec4_three.tex) sections. With one row all points can be black and there is one optimum.

This formula is exact, with a large computational cost. The [finite cutoff](segment_width.md#a-single-finite-table-for-all-widths-at-a-given-height) specifies how many coefficients suffice for every width at a given height. For computation see [segment_width.py](segment_width.py) and the [row-pair formula](row_pair_series.md). Beyond the finite cutoff the answer is \(m+q\).

For seven rows the [finite exclusions and witnesses](seven_row_completion.md) give a much shorter formula
\[
    f(7,m)=m+6+\#\{b\in\{4,8,11,13,18,21\}:b\le m\}.
\]
At width ten the [labeled enumeration](seven_ten_count.md) gives \(a_7(10)=8630\). Only 42 of these boards have no column of size at least three. The finite checks have replay code. The exclusions were obtained without separate proof logs. At width 13 every optimum needs a triple.

For growing rectangles [axis transference](axis_transference.md) gives lower bounds on the size and a comparison with the axis-only optimum. The [count transfer](rectangular_count_transfer.md), [rectangular entropy calculation](rectangular_entropy.md) and [count above two points per column](above_two_per_column.md) give estimates for counts at prescribed sizes. In particular for fixed \(\delta>0\), \(h\le m\le h^{2-\delta}\), \(k=O(m)\),
\[
 \log N_{h,k}(m)= k\log h-(k-2m)_+\log Y+
                        O(m\sqrt{1+\log Y}),\qquad Y=\max(1,m^2/h^3).
\]
In this regime the optimal size can exceed any fixed multiple of \(m\).

For a given old board the [one-row formula](row_extension.md) describes all extensions by a boundary row using forbidden subsets of at most three new points. It classifies both kinds of necessary triples and gives a size and count recursion by independence polynomials. The [exhaustive check](check_row_extension.py) compares the rule with every subset of the four by four board.

## Squares and the next widths

The [eight-square computation](square_eight.md) gives \(f(8,8)=17\) with exactly eight labeled optima, one orbit under the symmetries of the square. [Checking the next column](nine_columns.md) gives \(f(8,9)=18\). The [ten-column calculation](eight_ten.md) gives \(f(8,10)=19\), with [nine separate searches](eight_ten_pairs.md) for the case of an end row of size two. The [eleven-column result](eight_eleven.md) gives \(f(8,11)=21\), with a [table of 114 masks](eight_eleven.tsv). The [9 by 9 computation](nine_complete.md) proves \(f(9,9)=19\) by ruling out 20 points. Its [table of all 265 left masks](nine_complete.tsv) and [search](nine_twenty.md) support a deterministic replay. The computation does not enumerate the 19-point optima.

For general squares write \(U=n^{4/3}(\log n)^{-1/3}\). The [angle argument](square_angles.md) gives a finite bound. Using [overlapping strips](square_projection.md) sharpens the upper bound on \(\limsup f(n,n)/U\) to \(2.630084\). The [line densities](square_density.md) give a further strict improvement to \(2.62987\), or \(2.122918\) when the black points become uniform after averaging over square symmetries. The latter hypothesis has not been established for optima. The [packing theorem](square_packing.md) gives at most \(2^{O(U)}\) valid blackouts of **all sizes together**. Therefore [this recursion](square_polynomial.py) computes every coefficient, including the optimal size and number, in \(2^{O(U)}\) time and polynomial space. It is an exponential formula. Neither the leading order of \(f(n,n)\) nor a short expression for the maximum is known from these arguments.

For the count at a prescribed size see [the sparse estimate](square_counts.md) and [its extension to larger sizes](square_records.md). In particular the change from almost all subsets to almost none occurs on the scale \(n/(\log n)^{3/4}\). The construction in the sparse estimate gives \(f(n,n)\gg n^{6/5}/(\log n)^{1/5}\).

The [22-point exclusion](nine_ten_22.md) gives \(20\le f(9,10)\le21\), with a [table of all boundary masks](nine_ten_22.tsv). The [background searches](board_search.md) keep local logs. [The first set of witnesses](square_witnesses.md) can be checked independently without the logs. The recorded 25 points at \(8\times14\) already exceed the proposed three-columns rule by one.

## The leading term at fixed height

In the saturated regime a balanced row partition is determined by the \(q\) doubles. Each partition has a graph of permitted singleton histories, with the entire set of owners used for testing rivals. Its boundary component is the strongly connected component containing the all-one history. For every cut that component is primitive and admits every double on a return path, by the short chain construction in [the full-count lower bound](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count).

The [component formula](component_chain_formula.md) gives the unrestricted leading term on every width residue \(j\) modulo a computable period. It is
\[
                a_h(m)=\rho_j^m m^{D_j}\big(C_j+O_h(1/m)\big),\qquad C_j>0 .
\]
For a projected path keep the \(t\) long visits of greatest rate. Let \(E\) be the labels that have no return to any of these components. For each list of visits the contribution has degree \(q+t-1-|E|\) on every residue for which the exterior pieces can supply \(E\). Maximize the rate and then the degree, adding the positive constants of tied lists. At sufficiently large heights [the row estimate](component_heavy_rows.md) gives \(|E|=O(h(\log\log h)^2)\) for every leading list. Only those labels need to be tracked in the exterior calculation. The [integer checks](check_component_chains.py) test the power sums for unequal periods.

A sufficient condition for a single asymptotic \(a_h(m)\sim C_h m^q\rho_h^m\) is that the largest singleton rate is attained only by boundary components, allowing several winning cuts. In that case add the positive projection products (7) of [the insertion proof](odd_singleton_dominance.md) over those cuts. A more general exact test at each height is the [reduced-denominator test](single_asymptotic_denominator_test.md). The missing step for arbitrary height is a proof about the leading components or the surviving poles at weight one.

## Where the large-height count is concentrated

The [quantitative comparison](quadratic_rate_window.md) restricts the cuts in the component formula. Put \(G=(\log h)^2(\log\log h)^2\). For every sufficiently large fixed height, the optimal boards outside cuts at distance \(O(G)\) from some
\[
                   c(y)=\binom y2+wy+z\bmod2
                   \qquad(w,z\in\{0,1\})
\]
form an exponentially small fraction as the width grows. Distance counts changed rows. In particular parity cannot win at all large heights. Inside the list one still needs to compare the recurrent components. A short proof outline follows.

1. [Arbitrary cuts](arbitrary_cut_containers.md) reduce the allowed choices at nearly maximal rates to almost full color classes, one per column. In [the rigidity argument](quadratic_cut_rigidity.md), an abundance of failures of a single diamond shape would amplify to an abundance of failures over all shapes. The resulting conditions on shifts of the row coloring force period four up to \(o(h)\) edits.
2. In [the phase comparison](phase_cost_comparison.md) six-point collisions have different leading costs for different protected alphabets. The quadratic choice beats both linear choices even after charging the mixed comparisons. [The finite checks](check_phase_costs.py) cover the elementary identities.
3. [Local stability at parity](parity_local_stability.md), [the global departure estimate](optimal_phase_departures.md) and [the end estimates](parity_exclusion.md) exclude the full parity graph and cuts in a fixed neighborhood of parity. The local proof uses vertical diameters to force four residue classes of columns and tilted triples to exclude twelve of the sixteen masks.
4. [Quadratic stability](quadratic_local_stability.md) forces most high-rate windows to follow a shift of the pattern \(0011\). [Long tilted frames](long_support_tail.md) cost \(O(G/h)\) per column past the cutoff \(h^2/\log^8 h\). [The rate estimate](quadratic_rate_window.md) then charges changes in the cut using short horizontal diameters.

Write \(\Lambda_h^-\) and \(\Lambda_h^+\) for the liminf and limsup of \(a_h(m)^{1/m}\) at fixed \(h\). A [finite sum](counting_rate_sum.md) computed from the quadratic phase, with [replay code](counting_rate_sum.py), gives
\[
        \Lambda_h^\pm=\frac h2-\frac h2 M_h+O(G),\qquad
                     M_h=\Theta((\log h)^4/h).
\]
In particular both bases equal \(h/2-\Theta((\log h)^4)\) in the large-height limit. This determines the order of the first loss without assuming a single equivalent at each fixed height.

## What is proved about a single equivalent

Give each even-row singleton weight \(z\), all other columns weight one, and let \(A_h(m,z)\) be the sum over saturated boards. For an absolute \(z_0>0\), every sufficiently large fixed \(h\) and \(0\le z\le z_0\), [the comparison over all partitions](constant_singleton_weight.md) gives
\[
                  A_h(m,z)\sim C_h(z)m^{q}\lambda_h(z)^m.
\]
At zero [all insertions use only odd letters](odd_singleton_dominance.md), with [finite checks](check_pure_insertions.py). The comparison for positive weights uses [periodic protected components](periodic_protected_components.md), [the loss outside their component](polynomial_phase_loss.md) and [the exclusion of sparse local changes](local_phase_departures.md). [Extracting the coefficients](even_singleton_counts.md) gives a single equivalent for the unweighted counts with any prescribed \(k=o(m)\) even singletons and for a range \(k\le\alpha_h m\) of positive densities. [The cost of these letters](even_singleton_cost.md) gives \(\log\alpha_h\sim-41\log^2 h/(3\pi^2)\), with a [separate check](check_singleton_cost.py). At weight one [a local restriction](unweighted_local_dominance.md) also gives a single equivalent. The coefficient and local-restriction results count proper subfamilies.

The [change of maximizing partition](parity_exclusion.md#a-change-of-maximizing-partition-at-an-intermediate-weight) explains why continuing the same analytic root from zero to one cannot settle the total. What remains is to handle histories with several changes of quadratic phase, and to prove a leading-pole statement in the surviving cuts. The size formula and the high-rate comparisons do not require this last step.

## Replacing letters and inserting labels

The [product cover](bridge_products.md) and [slope estimate](quadratic_slope.md) apply to every sufficiently large height and every singleton component of rate at least \(\lambda_Q\). I use these hypotheses throughout this section. The owner set is the full set of labels of the given balanced cut.

* In a typical length-\(L\) interval one may [replace all but \(O(h^{2-\xi})\) letters](component_replacement.md) for an absolute \(\xi>0\). Each replaceable column has a list of at least \(\lfloor h^\xi\rfloor\) alternatives of its original color. All combinations work, even when original letters remain at any subset. The sum of the periods of these components over all cuts is at most \(\exp(o(L))\).
* The [two-stage insertion proof](component_insertions.md) and [the disagreement bound](component_heavy_rows.md) give returns for all but \(O(h(\log\log h)^2)\) labels **in each such component**. Deleting one of the inserted points permits a change to the actual color of just one column at almost every position. The [prescribed-pair estimate](component_pair_sites.md) handles tests supported on the retained letters and the new double, apart from one explicit obstruction. A horizontal black chord in either prescribed row can have a vertical rival. The [row count and example](horizontal_retained.md) bound the loss and show that sparsity and legality alone cannot eliminate it. This example fixes a particular retained set. It does not show that a label fails to have a return.
* The [two-sided geometric argument](bridge_two_sided.md) and [all mixed comparisons](bridge_two_sided_mixed.md) work with the same retained set as the [owner argument](owner_two_sided.md). A [Gaussian divisor count](bridge_mixed_gaussian.md) replaces the [elliptic-curve estimate](bridge_mixed_integral.md). For the distant diameter the key counts are [the graph bound for large denominators](bridge_diameter_graph.md) and [concentration in a narrow interval for the others](bridge_narrow_witnesses.md). [Repeated-column tests](bridge_double_late.md) cover the cases requiring both added points. The [finite checks](check_component_insertions.py) verify arithmetic identities and examples only.

For every fixed component, even of period greater than one, [the insertion product](component_label_product.md) gives an entrywise leading term for the paths using a specified set \(E\) of labels, counting with all owners. Write \(M\) for the component matrix. With \(s=|E|\ge1\), the matrix of these counts between full histories is
\[
       B_E(m)=m^s\left(\prod_{f\in E}\kappa_f\right) M^m
                       +O_h(m^{s-1}\rho(M)^m).
\]
The insertion factors are positive precisely for returning labels. The formula separates the periodic multiplier from the effects of the labels, and gives a ratio limit with no dependence on the residue. It does not require the component to contain the constant history.

The new results give local replacements. They do not produce an interval of length \(L\) with every position free, or show that every large component reaches the constant history. In particular the period bound still allows periods greater than one.

## Testing a connection to the boundary

The [moving-cut argument](bridge_cut_dispersion.md) and [long mixed comparisons](bridge_long_mixed.md) handle four-point tests. The [near](bridge_six_near.md) and [sparse](bridge_six_sparse.md) estimates handle six-point tests away from exceptional sites. The [closure lemma](bridge_pair_closure.md), [selective freezing](bridge_six_freezing.md) and [distant right angles](bridge_distant_angles.md) [handle all six-point tests](bridge_six_closed.md) without blanks. The [earlier joint proof](bridge_joint.md) uses [long sides](bridge_long_side_freezing.md) and [rational changes of direction](bridge_mixed_rotations.md). Its \(h^{0.06}\) budget on frozen sites has not been established for all tests. The new two-sided estimates allow a larger set. For the distant terms see the [six-point projections](bridge_six_distant.md), [owner estimate](bridge_owners.md) and [progressions of old pairs](owner_progressions.md).

The [connection using blanks](vacancy_bridge.md) gets from a leading component to the constant history and back with at most \(\lceil 2h^{1.02}\rceil\) blanks each way. The [ascending construction](excursion_ascent.md) removes the entire terminal cost of the [earlier ending](vacancy_endings.md), for every polylogarithmic exceptional-row set. The first block must still be chosen jointly with the continuation and the initial crossing can still cost blanks.

For the count there is a shorter route. [Returns that erase horizontal blockers](component_blank_returns.md) suffice to realize all \(q\) labels with a total of \(b=O(h(\log\log h)^2)\) blanks. At every fixed \(d\ge b\) the count for a maximizing cut with all its labels, \(d\) blanks and otherwise singletons is at least a positive constant times \(m^{q+d-b}(R_h^*)^m\). Here \(R_h^*\) is the largest singleton rate. The \(m\)-th root tends to this rate. A proof for \(d=0\) would have to avoid the erasures.

## What would prevent a label from returning

The [recoloring lemma](component_recoloring.md) reduces a small change of retained letters to tests on those letters and their fixed neighbors. The [interval estimates](interval_core.md) let us [repair the horizontal blockers](component_obstructed_sites.md) unless many of them are near columns where almost every row of the prescribed color is banned by distant pairs. For a missing label, at least \((13/12-o(1))h\) distinct unordered pairs must participate, by [the boundary count](component_projection_lines.md).

Preserving the colors can fail on a [legal singleton word](owner_two_sided_example.md). Allowing [simultaneous changes of color](component_color_test.md) gives a finite sufficient test involving the far pairs and colors forced by retained triples. A [signed graph](component_signed_graph.md) and [an example with varying heights](component_residue_signs.md) illustrate the difference between the test and stronger conditions on the signs. The [recurrence proof](component_recurrence.md) solves the projection part for boundedly many column classes on a common prime lattice under explicit hypotheses. It includes a version without periodic heights.

The [growing example](owner_color_example.md) defeats the local color test itself, on a legal word with too many sparse color disagreements to be typical. The [sparse disagreement estimate](sparse_reference_charge.md) applies to both actual and reference colors. It remains to use that estimate or another property of the leading components to deal with the more general projection systems. For a separate one-sided formulation see [the directed chain](owner_directed_chain.md) and [a fixed-fraction obstruction](owner_sparse_example.md). These examples concern particular repair rules. None excludes a return through a different choice of retained sites.

A missing label forces [many separated witnesses](component_marked_sources.md) close to its horizontal blockers. Either retained triples force wrong colors, or nearly half the rows at each witness are lost to pairs with exactly one wrong reference color. The [quantitative recurrence argument](component_several_lattices.md) handles several prime lattices and a growing number of classes under explicit gap and color hypotheses. Only endpoints in large groups of source pairs need satisfy its lattice assumptions.

A different comparison would retain the same phase boundaries and the same fixed letters on both sides of an entropy estimate. The [conditional estimate for a common set of exclusions](common_reference_charge.md) gives a cost of order \(\log^2 h\) per isolated wrong reference letter under its load and overlap hypotheses. Those hypotheses have not been proved for a common choice of retained sites across a whole leading path.

## Which erroneous letters can move?

The [planting argument](owner_planting.md) compares actual legal words. If a sparse edit changes many separated reference errors, one can plant pairs of letters which were forbidden before the edit. Counting backwards makes such initial words exponentially rare at the maximum rate. The [simultaneous substitution proof](owner_individual_changes.md) turns this into a bound on individual choices. It includes changes of actual color and controls six-point collisions between proposed substitutions.

The [six-point estimate for one column](owner_six_unary.md) and the mixed comparison bounds give an [owner obstruction at the sources](owner_source_alternative.md). Among reference errors on the long pieces of a typical maximizing path, every set at the stated spacing has at most \(o_h(n/(h\log\log h))+O_h(1)\) exceptions to the following alternative. A triple forces the wrong color, or triples using a proposed new letter conflict with the owner at the missing point for all but \(2h^{1-z}\) ordinary rows of the reference phase, for an absolute \(z>0\). Here all other letters are held fixed.

This applies to the marked sources needed in the second alternative at a missing label. The old result concerned the receiving columns. The new one places an additional condition on the sources themselves. It still allows collections of letters that obstruct one another.

The [three-letter argument](owner_triple_planting.md) extends the alternative to **both** kinds of error. If the actual color alone is wrong, correcting it permits a new tilted triangle to complete in that column. The proof counts multiple possible completions and edits that create exactly one match. With spacing at least \(h\), [a separate selection argument](owner_color_thinning.md) recovers the full exponential penalty for either-color lists of size at least \(\alpha h\log\log h/\log h\), for fixed \(\alpha>0\).

### Clearing a group of errors

The [simultaneous reset](owner_fixed_reset.md) changes the two bits together outside a fixed union of intervals. It bounds the owner tests with at least one new letter, apart from a small set of columns. To clear an old triple forcing the opposite color, the [deletion rule](owner_deletion_code.md) removes its neighbor on the shorter horizontal leg. There is a saving in the joint cost of specifying the position and row of that deletion.

The [combined argument](owner_sparse_blanks.md) gives many fillings when a small number of columns may stay empty. For a cut with singleton rate \(\rho\ge\lambda_Q\), let \(P(z)\) be the log rate when a blank is allowed with weight \(z\). Under the [local cover and density hypotheses](owner_sparse_blanks.md#using-disjoint-intervals-on-a-path), a component of maximum rate with sufficiently many separated errors would force
\[
  P(\exp(-h^a))-P(0)\gg\frac{(\log h)^2}{h\log\log h},\qquad a=5\cdot10^{-27}.
\]
The same hypothesis forces [a large cost of filling the blanks](owner_sparse_blanks.md#a-consequence-for-the-cost-of-filling-an-empty-column) even if arbitrary distant letters may be changed. There is an [exact matrix test](owner_sparse_blanks.md#a-matrix-test-for-the-positive-weight-question) using singleton stretches followed by one blank. Neither the local sparsity outside the cover nor an upper bound contradicting this inequality has been proved for every competing component. Empty columns remove constraints. The estimate does not give a return with every column occupied.

## How far a repair can spread

The [separated marks estimate](owner_separated_marks.md) gives at least a constant times \(h/\log\log h\) widely separated marks in the second alternative of the [marked-source theorem](component_marked_sources.md), without a bound on partners per mark. In [the projection count](owner_modulus_concentration.md), many lost rows force many different second points with a common primitive modulus. A single enlargement of the retained set has a bound uniform over all sublists of exposed points.

An arbitrary number of rounds is a different question. On a [legal singleton word](owner_projection_growth.md) with \(o(h)\) color errors per block, retaining individual columns already when \(h^{1-1/\sqrt{\log\log h}}\) rows are lost can reach a quadratic span. This holds with the original colors as well as with the reference phase. The [finite check](check_owner_growth.py) tests some of the projections. This example still leaves many rows at an affected column.

For a cutoff at a fixed positive fraction of \(h\), two arguments keep all rounds inside a set of subquadratic length. The [first](owner_stable_intervals.md) uses a count of distinct products under bounds on large groups and their first heights. The [second](owner_scale_selection.md) works for arbitrary heights and moduli if \(o(h\log\log h)\) second points can participate. With boundedly many moduli per target it permits \(o(h\log h)\) such points, which is [sharp in order on partial lists](owner_scale_examples.md). These are results about the distant owner projections. The bounds on the number of second points or on the moduli are additional hypotheses for the application to a leading component.

There is a stronger bound when the process [retains each new column by itself](owner_single_columns.md), delaying the addition of neighborhoods until the end. Starting at total length \(h^{2-\delta}\), the final neighborhoods have length \(O(h^{2-\delta/5})\) if the number of marked points outside the initial intervals is \(O(h(\log\log h)^2)\) and there are at most \(h\exp(2(\log h)^{.4})\) eligible pairs outside them, each meeting a mark. Either endpoint can be marked. The bound on eligible pairs is an extra hypothesis.

## What happens at the two marked endpoints

Write \(L_2=\log\log h\). The [small-divisor bound](owner_small_divisors.md) allows \(c hL_2\log L_2\) possible second points at a fixed fraction cutoff and gives a power saving for \(C hL_2\), for any fixed \(C\). The [matching example](owner_marked_second_example.md) uses unmarked first points and marked second points. It [extends to a legal singleton word](owner_second_extension.md). A [sieve on the old heights](owner_second_sieve.md) bounds the number of disagreements in the entire word by \(O(hL_2\log L_2)\), inside the present allowance for a leading component. The growth rule here keeps the radius-\(h\) neighborhood of a column losing a small fixed fraction of the rows.

With the **first** point marked the [cluster construction](owner_marked_first_example.md) gives quadratic growth with only \(O(h)\) marks. Its [denser version](owner_marked_first_density.md) works for any fixed cutoff below \(h/2\) as a fraction of \(h\), even allowing the tested colors to be chosen locally. It uses a legal partial list. This does not address the smaller number of survivors required in the actual insertion problem.

The [two contradictory projections](owner_first_exact.md) do reach the insertion cutoff. The [unedited quadratic example](owner_first_quadratic.md) is legal on the specified points but cannot extend to a full word. A [different construction](owner_first_lift.md) gives a **full legal periodic word** with a bounded number of row edits and \(O(h)\) disagreements per block. For all but \(O(h^{1-d})\) rows at the tested column, two projections make opposite demands on the same partner. Even when the old sites are sparse, preserving those particular sites can therefore defeat the local test. This does not prove a missing return or a failure of the counting conjecture.

In the other direction, [the argument using the original target rows](owner_target_removal.md) gives simultaneous protection on repeated heights for boundedly many effective directions with the stated occupancy and separation hypotheses. At variable heights it uses arithmetic removal to put almost all the failed targets on a small set of lines. For an interior repeated row in the unedited cut, an obstruction under the direction and occupancy hypotheses needs two shifts just beyond opposite strip edges and a rational limiting relative height.

The [comparison with occupied columns](owner_charge_occupancy.md) allows nearby retained points in the two-endpoint calculation and estimates summed loads under a sparsity hypothesis. It still needs control of the largest common loads, of changes forced by old triples and of the retained set in a leading component. The [finite tests](check_owner_scales.py) check local identities in these arguments.

## When the local test fails but a return exists

The [period-43 switch](owner_offset_switch.md) changes a whole interval of one residue class. It gives a [return for the obstructed label](owner_lift_return.md) by clearing its two heights and [inserting the double between two different extremes](owner_lift_double.md). The two opposing projections at a row can survive the operation. The test asks for a large supply of ordinary rows, and the return needs just one carefully chosen row at a blocker.

There are two general insertion results at even height. Let \(M\) be the number of points strictly between the two extreme rows in a block of \(6L+1\) columns and \(d\) the number of different rows they occupy. Suppose that each nonextreme row of the chosen pair is absent in the middle \(4L+1\) columns. The [fixed-height argument](owner_lift_unrestricted.md) suffices if \(M(d+1)^2\le h^{2-\delta}\). The [span argument](owner_sparse_span.md) needs just \(M\le h^{4/3-\delta}\), irrespective of \(d\). Both allow all but \(o(h^2)\) of the middle \(2L+1\) positions. The count \(M\) refers to the actual word, so a bound on the size of the exposed list alone does not suffice.

In the [17-offset construction](owner_all_returns.md), a periodic word fails the local color test on its specified list, yet every label has a return in its component. The [scaled switch](owner_scaled_switch.md) adds the requirement that all second points giving the contradictory demands agree with the reference phase. The [arithmetic checks](check_owner_switch.py) cover the residue table, the switches and the prime congruences. These examples do not imply that the same operations work in an arbitrary maximizing component.

For the 17-offset example, [two paths to the boundary](owner_boundary_return.md) put the word in the component containing the constant history. This gives a single unweighted asymptotic for its cut with both end histories singleton and in that component. The [finite check](check_owner_boundary.py) tests the last step of each path.

## Changes between the extreme rows

At odd height \(h=2k+1\), the [invariant on the two extremes](owner_odd_invariant.md) gives a conserved even count \(C\) and examples where using only the extremes for all other columns cannot insert a specified double. For odd prime \(k\), exactly \(\lceil |C-C'|/4\rceil\) interior singletons suffice and are necessary to join two sectors. The [row-two bands](owner_extreme_bands.md) connect the alternating and constant tails in \(O(h^2)\) columns for every \(k\ge2\). These give paths inside the boundary component.

At even height, a [periodic example](owner_first_erasure.md) with just two interior rows blocks any first replacement of an interior letter by an extreme if no other interior heights are introduced. The [finite replay](check_owner_extremes.py) checks the eight obstructions in this example, the binary band rules through \(k=40\) and the 8,229 prime splices through \(k=43\).

## Checking the calculations

Python 3.10 or later suffices for the following checks. The seven-row exclusion programs have their own dependencies and commands in [the seven-row proof](seven_row_completion.md).

~~~sh
python research/001/segment_width.py
python research/001/segment_width.py 4 6 --surplus 4
python research/001/check_pure_insertions.py
python research/001/check_component_insertions.py
python research/001/check_component_chains.py
python research/001/check_projection_colors.py
python research/001/check_owner_growth.py
python research/001/check_owner_scales.py
python research/001/check_owner_switch.py
python research/001/check_owner_boundary.py
python research/001/check_owner_extremes.py
python research/001/check_periodic_collars.py
python research/001/check_phase_costs.py
python research/001/check_singleton_cost.py
python research/001/counting_rate_sum.py
python research/001/square_polynomial.py
python research/001/check_square_density.py
python research/001/check_row_extension.py
python research/001/square_eight_border.py
python research/001/check_search.py
~~~

For the two searches proving the eight by ten maximum, use [the boundary replay](eight_ten.md) and [the two-point replay](eight_ten_pairs.md). The [seven by ten replay](seven_ten_count.md) uses the same program in its seven-row mode.

The finite checks compare presentations, signed counts, local geometry and exact arithmetic identities. The asymptotic arguments depend on the proofs in the linked notes. In particular neither the numerical sweeps nor the growth estimates establish uniqueness of the leading pole at weight one.
