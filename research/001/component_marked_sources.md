# A necessary concentration of marked sources near a failed label

12 December 2026

This combines [the local color test](component_color_test.md) and [the sparse charge for both bits](sparse_reference_charge.md). It tests just the reference phase, and it is useful to do this only close to the horizontal blockers. Write \(J=(\log\log h)^2\). The conclusions below hold at sufficiently large fixed \(h\), for a component of rate at least \(\lambda_Q\) in a balanced cut.

Choose a block with all conclusions of those two results and the [two-sided insertion proof](component_insertions.md). The assertions needed here hold on a fixed positive fraction of blocks together. The choice of block and \(S,F\) precedes the choice of label. Include the following strengthening in the moment as explained below. Use \(d,b,D,D_0,J_0\) as in the color test, so \(D_0=h^{2-d}\) and \(J_0=\lceil h^d\rceil\).

On this block let \(K\) be the union of intervals of length at least \(h\), total length \(O(h^{1.80})\), in the sparse charge. Include the ends of pieces, all positions outside long pieces, and the pieces of the other slope. To justify the last inclusion, on a region of constant majority slope a position in a different-slope piece is next to a wrong slope bit, a reference error, or a piece end. Their total local count is \(O(h(\log h)^5)\) and the number of pieces is \(O((\log h)^5)\) on the chosen block by [the block estimates](component_heavy_rows.md). Thus adding these intervals with margins of \(h\) fits the stated bound. Away from \(K\) write \(T\) for the assigned phase on a piece. The slope is common, while the intercept can differ.

Call a point outside \(K\) **marked** here if \(c_0(y_i)\ne T(i)\). There are \(O(hJ)\) such points. The bound also holds for the union of these and all sites with \(\Gamma_i\ne T(i)\) outside \(K\). The distinction matters when the original row is exceptional.

## The alternatives

Suppose a label has no return. At least one of the following alternatives holds.

1. There are \(\gg h\) sites \(w\), separated by more than \(h\), outside \(K\), with \(\Gamma_w\ne T(w)\). Each lies within \(h^{0.24}\) of an occurrence in \(F\) of one of the label rows. A tilted triple of retained letters forces the original color at \(w\).
2. There are \(\gg h\) sites \(v\), separated by more than \(h\), outside \(K\), each within \(h^{0.24}\) of an occurrence in \(F\) of one of the label rows. At each site at least \(h/2-o(h)\) different rows of its **reference phase** receive a conflicting projection from an ordered pair in \(S\cap F\) outside \(K\) with **exactly one marked endpoint**. The two endpoints lie in one piece, possibly different from the piece of \(v\). The translated partner row is ordinary.

In the second case let \(\mathcal B\) be the unordered pairs used in those projections, and write \(r,s\) for each pair's horizontal and vertical changes. Then for some absolute \(c>0\)
\[
       \sum_{\{A,B\}\in\mathcal B}\frac{|s|}{|r|}\ge c h^2,
       \qquad
       \sum_{\substack{\{A,B\}\in\mathcal B\\
                   |s|\ge c' h/(J\log h)}}\frac{|s|}{|r|}
                        \ge c h^2/2                            \tag{1}
\]
for a sufficiently small absolute \(c'>0\). In particular at least \(\gg h/\log h\) distinct marks participate, even restricting to the large vertical changes in (1). If each participating mark has at most \((\log h)^C\) possible partners for fixed \(C\), the same proof replaces \(\log h\) in these last conclusions by \(\log\log h\), with constants allowed to depend on \(C\).

## Localizing the changes of color

In the color test start from \(Z\), the horizontal blockers. Include any point of \(D\) within \(h^{0.20}\) of the current set until stable. Denote by \(C\) the resulting members of \(D\), including those in \(Z\), and use
\[
                       T_x=Z\cup C^{+J_0}.
\]
For \(Z=\varnothing\) take both sets empty. Since \(|Z|\le(\log h)^7\) and \(D\) has at most \(h^{3d+o(1)}\) members within \(5h\) of \(x\), each added member is within \(h^{0.22}\) of \(Z\) and lies within \(2h\) of \(x\). Indeed before leaving that range a path would have to take more steps than the local bound. Thus all sites in \(T_x\) lie within \(h^{0.23}\) of a horizontal blocker and \(|T_x|\le h^{5d}\).

This version of the test is valid with the same proof. At a moment prefix the further closure to \(P\) travels at most \(h^{0.12}\), so it cannot encounter any unselected member of \(D\). In particular \(P\cap D=C\). All changes remain far from the proposed double by the original distance exclusions. The set \(T_x\) is determined for fixed \(S,x,Z\) and the union bound over assignments and the weighted moment iteration are unchanged. Include this version in the simultaneous requirements. No bound for arbitrary choices of a large set of colors is needed.

Omit \(x\) within \(6h\) of \(K\), losing \(o(h^2)\) positions by thickness. Thus the phase throughout the repaired region is the same. For the test take \(c_w=T(w)\) at every \(w\in T_x\), keeping other colors unchanged. If this fails by a forced color then the triple forcing it consists of original retained letters. Indeed a triple with one point of the new double and two old letters is excluded by the prescribed-pair test. A triple using both points of the double has the vertical diameter specified and is excluded by the additional diameter test. The original word therefore forces the old color at \(w\) by positivity and legality. This gives the first kind of witness.

If the row-count condition fails at \(v\in C\), at least \(h/2-o(h)\) rows of phase color there must receive projections with conflicting partner color. Every partner column is in \(T_x\). As in [the signed-graph proof](component_signed_graph.md), discard positions \(x\) within \(6h\) of any site receiving \(h^{1/2}\) projections with exceptional partner row. This removes \(o(h^2)\) positions. Also discard \(x\) within \(6h\) of any column with \(h^{0.99}\) projections from sources meeting \(K\). The final estimate of [the sparse charge](sparse_reference_charge.md) makes this cost \(o(h^2)\) too. The same proof allows the constant enlargement of \(K\) made above. It covers endpoints in different pieces by including the \(O(h^d)\) neighborhoods of the piece boundaries.

For all remaining projections the quadratic rectangle identity gives
\[
   \pi(y)+\pi(y+s)+T(v)+T(v+r)
         = c_0(A_y)+T(A_x)+c_0(B_y)+T(B_x).
\]
Here the two short pairs each lie in one piece. The intercept of each piece occurs twice, so the identity requires only the common slope. The left side is one for a conflicting projection. This gives precisely the second kind of witness.

The test has failed at every remaining \(x\), otherwise the label would have a return. Choose \(\gg h\) such positions with mutual distances greater than \(12h\). At least half give the same kind of witness. These witnesses have the required separations since they lie within \(2h\) of the proposed positions.

## The cost in source pairs

By [the projection interval](component_projection_lines.md#the-two-projections-of-one-source), both orders together give at most one row at a column and their whole horizontal extent is at most \(|r|+h |s|/|r|\). As the target columns have spacing greater than \(h\), a pair contributes at most \(2+|s|/|r|\) bans among the chosen witnesses. Also \(|s|\ge h^{1-d}\), \(|r|\le J_0\). Thus the bound per pair is at most \(2|s|/|r|\) for large \(h\). The total number of required bans is \(\gg h^2\), giving the first inequality in (1).

At a mark there are at most two partners at any given absolute horizontal gap. Thus
\[
                     \sum_{\mathcal B}1/|r|\ll hJ\log h.
\]
For pairs below the vertical cutoff in (1) this costs \(O(c'h^2)\) in the weighted sum, proving the second inequality. The maximum weight per mark is \(O(h\log h)\), which proves the claim about their number. With the extra partner hypothesis, summing over the closest available distinct gaps gives a harmonic sum of order at most \(\log\log h\) instead.

The two alternatives do not exclude one another. Neither is yet a contradiction. In particular the estimates so far allow \(O(hJ)\) isolated marks, and a retained triple forcing a phase error at one site need not prevent a different local repair.
