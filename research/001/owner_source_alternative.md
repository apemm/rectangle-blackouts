# The owner test at an erroneous source

13 December 2026

I combine the [individual substitution argument](owner_individual_changes.md) with the [six-point estimate](owner_six_unary.md). For separated errors in a maximizing component, the obstacle to changing one letter can be stated just in terms of the tilted triangles and their remote owners. This time **all other letters are original**. The conclusion uses neither projections onto a prescribed packet nor a specified old sublist.

## The alternative

Fix the cut, rate \(\rho\ge\lambda_Q\), reference coloring \(c_0\) and constants of [pair planting](owner_planting.md). Use
\[
                 \nu=10^{-16},\quad e=\nu/1000,\quad
                 b=10^{-23},\quad \sigma=b/10,\quad z=b/200 .
\]
Take the long pieces of a typical length-\(n\) word with their reference phases \(T\). Use the entire graph of remote owners. Write \(Y_i\) for the row at column \(i\) and \(\Gamma_i=\pi(Y_i)\). At a column \(v\) on such a piece consider the following set of prospective rows.
\[
           R_v=\{y:\pi(y)=c_0(y)=T(v)\}.
\]
This set has \(h/2+O((\log h)^2(\log\log h)^2)\) elements. A reference error means \(c_0(Y_v)\ne T(v)\). In particular no proposal in \(R_v\) equals the old row at such a column.

Say that a reference error has an owner obstruction if at least one of the following holds.

1. A tilted triple of original letters outside column \(v\) completes there in a row of color different from \(T(v)\). In this case the original actual color at \(v\) is opposite to \(T(v)\).
2. All but at most \(2h^{1-z}\) rows \(y\) of \(R_v\) have a tilted triple using \((v,y)\) and two original letters in other columns. Its missing point is in the strip and the color of that row differs from the color of its column, evaluated after the proposed substitution at \(v\).

In both tests require the whole rectangle to be on the board. For every fixed \(c>0\) and all sufficiently large \(h\), except for an exponentially small fraction at fixed \(h\) in any component of rate \(\rho\), **no** set of \(cn/(h\log\log h)\) reference errors separated by at least \(h^{1-\sigma}\) is free of these two obstructions. Equivalently, from any such separated collection discard fewer than this number to leave only the obstructed errors. The word length tends to infinity at fixed height. The second alternative concerns a union over the pairs and does not require the same pair at different rows.

## Removing all the geometric comparisons

Here are details on uniformity for this use of [the moment calculation](owner_six_unary.md#using-the-estimate-in-a-moment). Work on length-\(L\) blocks with margins of \(2L\) as in the individual proof. For each \(v\) count the different rows blocked by the geometric tests of the full singleton word when just that letter is changed. These are hidden rectangles and four- and six-point comparisons with all required black points local. Include the vertical alternative involving a remote double separately below. A change in a missing color alone is relevant only to the owner triangle tests above.

Give each blocked row weight \(3/h\). Take the union bound over the three geometric families, with repeated row bans within each merged as in the capped load estimate. For a prefix of at most \(h^{1+e}\) supplied old letters, the conditional cost away from the interval exclusions of the six-point estimate for the hidden and six-point terms is at most \(h^{-\gamma/3}\), \(\gamma=10^{-11}\). For the mixed comparisons use the [mixed estimate](bridge_two_sided_mixed.md), with cost \(h^{-\nu/2}\). Its needed exceptions are the occupancy exclusions and the individual mixed list of size at most \(h^{1-a/4}\), \(a=10^{-13}\). Indeed the proof of the mixed estimate uses the dyadic in-range counts and the separate mixed lists, without the individual rich-line list for the six-point argument. When using a test at \(v\), ignore the old letter there even if supplied.

Fix a set of sites separated by \(h^{1-\sigma}\). For \(\tau=e/20\) the exclusions just given meet \(o(h^{1-\tau})\) sites of the set, by their thickness or cardinality. In a product of independent letters with atoms bounded by \(3/h\), consider the event of legality and at least \(h^{1-\tau}\) sites on the list losing more than \(h^{1-\nu/10}\) rows to this union. As in the cited moment calculation multiply its indicator by twice \(h^{-1+\tau+\nu/10}\) times the sum of loads at nonexcluded sites. On the event this multiplier is at least one. Expand a **single** factor and recompute the exceptions with the new list. Its summed conditional cost after normalization is
\[
                 O(h^{\sigma+\tau+\nu/10-\nu/2}),
\]
a negative fixed power. There are at most five new original prescriptions. Repeating \(\lfloor h^{1+e}/5\rfloor\) times and taking a union over the separated lists gives a probability at most \(\exp(-\Omega(h^{1+e}\log h))\). This argument uses no estimate with arbitrarily placed additional pins.

## The vertical comparison

It suffices to consider sites whose radius-\(h\) interval lies on a single long piece and contains at most \(h^{.3}\) letters with \(c_0(Y_i)\ne T(i)\). Indeed there are \(O(nG/h^2)+O_h(1)\) ends and \(O(nG/h)+O_h(1)\) reference mismatches on these pieces, where \(G=(\log h)^2(\log\log h)^2\), by the [cover](bridge_products.md). Spacing therefore removes at most
\[
              O((nG/h^2+nG/h^{1.3})h^\sigma)+O_h(1)
\]
members of any separated set. Each mismatching neighbor can ban only \(h^{o(1)}\) rows at \(v\) via a vertical alternative. At horizontal gap \(d\ne0\) factor the difference of the squared integral length and the squared vertical change as \(d^2\).

For a matching neighbor, the two endpoints of any vertical alternative have equal reference color by the quadratic rectangle identity. Indeed on any lattice rectangle the sum of \(c_0(y)+T(x)\) over its corners is zero modulo two, by perpendicularity and the second difference of \(Q\). Apply this to the rectangle with the two diameters. On the vertical one the time bits coincide. Thus a vertical ban requires an exceptional row as at least one vertical endpoint.

For a fixed gap \(d\) and a specified exceptional row at one endpoint, the same factorization fixes the vertical change and the length in \(h^{o(1)}\) ways. The midpoint height and both black heights are then fixed up to order. Hence the possible **old neighbor rows**, over all proposals and exceptional endpoints, number only \(h^{o(1)}\). In the covering product, independently at the at most \(2h\) neighbor columns, membership in these lists has probability at most \(h^{-1+o(1)}\). More than \(h^{.9}\) lost rows would need at least \(h^{.8}\) such hits for large \(h\), of probability \(\exp(-\Omega(h^{.8}\log h))\) at the site by the binomial bound. We have ignored phase restrictions for this probability estimate.

If at least \(h^{1-\tau}\) separated sites in the block have that many hits, we can take \(\gg h^{1-\tau-\sigma}\) of them with disjoint radius-\(h\) neighborhoods. The probabilities multiply. Even after the choice of sites this is smaller than the block error for the other geometric tests.

## Passing to the word

Under any covering product, a fraction \(h^{-e/4}\) of failing blocks gives \(\gg nh^{-2-e/4}\) disjoint failures including margins. As in the [simultaneous substitution proof](owner_individual_changes.md#from-a-factor-to-actual-words), the probability bound absorbs the number of choices, the cover and the rate comparison. Failing blocks contribute \(O(nh^{-1+\sigma-e/4})+O_h(1)\) separated sites. Successful blocks together lose \(O(nh^{-1-\tau})\). Thus all geometric and vertical losses above the stated thresholds occur at only \(o_h(n/(h\log\log h))+O_h(1)\) members of any separated set, outside the exponential exception.

If a remaining reference error has neither owner obstruction, more than \(2h^{1-z}\) of its ordinary proposals pass the owner tests. Indeed a newly forbidden triple can change either a prescribed black point or only the missing color. Those are exactly the two tests in the statement. Even when the missing point and a black point are in the same column the second test uses the updated color. The other comparisons remove at most \(h^{1-\nu/10}+h^{.9}=o(h^{1-z})\) proposals. Thus there are at least \(h^{1-z}\) individually legal changes. The [either-color estimate](owner_individual_changes.md#allowing-the-actual-color-to-change) bounds the number of such errors as asserted.

In particular, in the second alternative of the [marked-source theorem](component_marked_sources.md#the-alternatives), the [separated source count](owner_separated_marks.md) gives \(\gg h/\log\log h\) reference errors per block at spacing sufficient here. On a positive fraction of blocks in a maximizing component we can still demand this many **owner-obstructed** source errors whenever that alternative applies. More precisely, blocks where one can select \(c_0' h/\log\log h\) separated source errors free of the two obstructions, for fixed \(c_0'>0\), have vanishing upper density as \(h\) grows on the typical paths. Otherwise choose disjoint enlarged blocks with gaps \(L\) between them. A fixed positive density of starts gives \(\gg n/h^2\) such choices, contradicting the theorem with a sufficiently small fixed \(c\).

This is an obstruction on the source letters themselves. The older alternatives at a failed insertion concerned the targets and a retained list. The argument does not make the two sets of witnesses the same. It does not exclude a system of mutually obstructing sources. The [triple argument](owner_triple_planting.md#consequence-for-both-kinds-of-error) extends the alternative to errors in the actual color alone.
