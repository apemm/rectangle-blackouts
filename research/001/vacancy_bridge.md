# Reaching the largest singleton rate with a limited number of blanks

On a labeled board, prescribe the full set of \(q=\lfloor h^2/4\rfloor\) double columns of a balanced row cut \(\pi\), each label once. Write \(B_\pi(m,d)\) for the number of valid boards with precisely these doubles, \(d\) blank columns and the other columns singletons. They have \(m+q-d\) black points. Write \(\rho_\pi\) for the largest singleton rate with the full set of owner tests, and \(R_h^*=\max_\pi\rho_\pi\).

**Theorem.** For all sufficiently large \(h\), if \(\rho_\pi\ge\lambda_Q\), every singleton component of this cut with rate at least \(\lambda_Q\) has a path out to the constant history \(1^L\) and a path in from it using at most
\[
                             b_h=\lceil 2h^{1.02}\rceil
\]
blanks on each path. All other steps are singleton steps. Here \(L=2(1+\lfloor(h-1)^2/4\rfloor)\), and \(\lambda_Q\) is the [protected quadratic rate](quadratic_rate_window.md).

Consequently, for each fixed \(d\ge b_h\), as \(m\to\infty\),
\[
 \begin{split}
   B_\pi(m,d)&\gg_{h,d} m^{d-b_h}\rho_\pi^m
                                      \qquad(\rho_\pi\ge\lambda_Q),\\
   \lim_{m\to\infty}\left(\sum_{\pi} B_\pi(m,d)\right)^{1/m}
                         &= R_h^*.                               \tag{1}
 \end{split}
\]
Sum over unordered balanced cuts. The proof needs only one of the two paths for the lower bound. It applies to the fully specified double sets. Other owner graphs may contribute to the unrestricted count at size \(m+q-d\). At the optimum \(d=0\) for all sufficiently large widths, so (1) does not give the proposed equivalent for that coefficient.

## Joining to one phase

Use the [quadratic rate window](quadratic_rate_window.md) to get \(r=O(G)\) exceptional rows relative to an exact quadratic coloring \(c_0\), where \(G=(\log h)^2(\log\log h)^2\). Retain all owner tests from \(\pi\). Work on paths in the specified component at the full history length \(L\).

For a sufficiently long path choose an interior cut before column \(x\) satisfying all the following estimates outward to its right. Take the load threshold \(\eta=10^{-4}\) throughout, reducing it by a constant factor if applying separate estimates to each family.

* [Four-point tests](bridge_cut_dispersion.md) including [all mixed comparisons](bridge_long_mixed.md) have load at most \(\eta\) at each future column, when the past is fixed and the new variables have atoms at most \(3/h\). This includes a mixed comparison where one of the rectangles is an axis rectangle and its two private points lie in distinct columns.
* The [capped six-point loads](bridge_six_near.md) exceed \(\eta\) in at most \(h^{0.03}\) future columns, [none in the first \(h^{0.77}\)](bridge_six_sparse.md).
* For the clock \(t\) from [the owner argument](bridge_owners.md), erase at most \(h^{1.02}\) specified columns and use ordinary rows of the prescribed color. All crossing triangle tests with owners are then absent or have load at most \(\eta\).
* By [the vertical-diameter estimate](bridge_products.md#vertical-diameters-at-a-cut), the necessary unary bans for vertical rivals cost at most \(\eta\) per future position. Indeed take its row threshold at most \(\eta/3\). The clock agrees with the owner clock, because the cut and its preceding \(h\) letters are in the same long piece and its phase is used in both arguments.

Here is why these choices can be simultaneous. The [product comparison](bridge_products.md) applies to the failure estimates on legal words, also when it is the joint probability of legality and failure that is bounded. A path in the component supplies exactly such a word on its interior. For each listed conclusion except an exponentially small fraction of long paths, the fraction of cuts lost is \(o_h(1)+O_h(1)/n\) for length \(n\). This leaves at least one common cut, first taking \(h\) sufficiently large and then \(n\) sufficiently large at that height. We choose the decomposition used for the vertical-diameter test and the owner test identically, by fixing the rule of the product cover and recording any further data needed in the latter test. Deleting rows of the alphabet before the vertical test is harmless since that test bounded the number of forbidden rows.

Use an initial block of \(L\) future columns with independent choices on the ordinary rows of \(c_0\)-color \(t\). Erase the exceptional columns of the six-point and owner estimates. Deleting a point can never create a new exclusion with the owner graph fixed, since the [local tests](segment_width.md#relative-obstructions) can all be written using positive requirements. At all retained positions the atom bound is \(3/h\). For the capped estimate, insert the indicated individual row bans as events and omit any longer events they imply. The total load at retained sites from crossing events is at most \(4\eta\). In particular the bans are included in this load. We do not condition the independent law on them.

A crossing event here uses prescribed letters on both sides, or in an owner test has a replacement column on the other side. If a geometric test prescribes only past points it was excluded by the original word with its end margins, even if its frame reaches beyond the cut. A vertical rival whose two prescribed points are old was also excluded. A triangle with three old points and a new replacement is handled by the owner estimate. If a geometric test prescribes only new letters it is included in the estimates below, regardless of the position of any unprescribed common point. These observations cover tests that meet a join only through the frame.

## Decreasing the height

After the initial block add consecutive blocks of length \(L\) with heights
\[
                         H_j=\lceil h/2^j\rceil ,
\]
starting with \(H_0=h\) for the initial block itself. End at the first height at most \(2\sqrt h\). In each new block restrict independent choices to ordinary rows at most \(H_j\) with \(c_0\)-color \(t\) in that column. Continue the same clock without restarting. The largest atom in a block is \(O(1/H_j)\) uniformly, since \(r=O(G)=o(\sqrt h)\).

Now insert \(100h\) blanks and then \(L\) singletons in row 1. A full test has span at most \(L\), so cannot meet both the past and the second new block, or three distinct height blocks. If it meets the last height block and row 1, its prescribed points have height at most \(H\le 2\sqrt h\). All its other corners are in rows at most \(2H\). For a triangle or one of the six-point triples this follows by the parallelogram identity. For a mixed comparison, the common chord has midpoint the midpoint of the private diameter, so positivity places its two heights at most \(2H\). The vertical rival also has this midpoint property. For an owner triangle the relevant missing point uses the parallelogram identity even when the replacement is in a different row. The span bound at height \(2H\) now gives at most \(2(1+\lfloor(2H-1)^2/4\rfloor)<100h\), which precludes this crossing. The terminal row-one history is legal on its own.

For events among the new letters take \(H\) the largest height of the involved blocks. For the same reasons all corners have rows at most \(2H\), and each prescribed letter costs \(O(1/H)\) in probability since adjacent heights are comparable. The following are loads at any one involved variable, allowing a fixed number of choices of adjacent blocks.

1. The ordinary geometric load is \(H^{-1+o(1)}\) by the [shape estimates](protected_sea_primitivity.md) at height \(2H\), which use just the atom bound and distinct columns. The same argument counts tests whose unprescribed corners are outside a height block.
2. A triangle with a rival at the missing vertex can occur only if that vertex has exceptional row, by the [quadratic identity](periodic_protected_components.md#the-periodic-anchors). The two vertical changes and factorization give \(H^{2+o(1)}\) shapes. There are at most \(r\) vertical placements, and three prescribed letters. We can ignore the replacement letter after testing that the column is occupied. The load is \(rH^{-1+o(1)}\).
3. A black chord with a forbidden vertical alternative diameter requires an exceptional endpoint of the diameter. For each horizontal gap at most \(2H\), the difference of the black rows has \(H^{o(1)}\) choices by factoring the square of that gap. Specifying the exceptional endpoint fixes the row translation. Two prescribed letters again give \(rH^{-1+o(1)}\).

These loads tend uniformly to zero. All tests use at most six variables. With independent variables, take twice each event probability as its local-lemma parameter. Each event has neighbor sum of parameters at most \(12(4\eta+o(1))<1/2\), hence neighbor product at least \(1/2\). The local lemma gives a simultaneous choice. This constructs an exit with at most \(h^{1.02}+h^{0.03}+100h\le b_h\) blanks for sufficiently large \(h\). The construction also leaves the first \(\lfloor h^{0.4}\rfloor\) positions after the cut occupied. For an entrance use the same argument on reversed histories of the given component and reverse the resulting path. Reflection carries legal bi-infinite words to legal bi-infinite words and reverses the edges on reversed full histories. The two constructions need not use the same state in the component.

## Counting after an exit

Choose a component of radius \(\rho_\pi\ge\lambda_Q\) and one specific exit from its state \(s\), using \(b\le b_h\) blanks. At its end take each of the \(q\) labels once, using a fixed order and the [return for any balanced cut](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count). These returns use no blanks. This fixes a terminal word of length depending only on the height and the chosen path. The full owner tests are imposed throughout.

Precede this by a singleton word of the remaining length ending in \(s\). The number of length-\(l\) paths internal to the component and ending at \(s\), allowing any start, is at least \(c_h\rho_\pi^l\) for every \(l\), by its positive left Perron vector. Include the initial history of \(L\) letters in the board. Each path now yields a distinct word, with the left end legal since it occurs in the component. This argument is uniform in the residue of the width.

Finally erase \(d-b\) singleton points at any distinct positions of the long prefix, excluding its initial and final \(L\) columns. This preserves validity and leaves every label intact. The output determines the erased positions and permits at most \(h^{d-b}\) reconstructions. This gives the lower bound in (1). For the upper bound split at the \(q+d\) exceptional columns. By the finite singleton transfer, each run has at most a fixed polynomial in its length times \(\rho_\pi\) to that length in possible words. Positions, labels and initial or final histories cost at most another polynomial for fixed \(h,d\). Sum over balanced cuts and use \(R_h^*\ge\lambda_Q\) for the lower bound. This proves (1).
