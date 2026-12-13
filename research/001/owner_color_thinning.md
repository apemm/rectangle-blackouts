# Keeping a positive fraction of changes of either color

13 December 2026

The [individual substitution argument](owner_individual_changes.md#allowing-the-actual-color-to-change) allows either color if we increase the spacing between the changes. Here I keep a positive fraction of the changes when the initial spacing is \(h\). The main point is to count the triangles in which just one black point changes and a different column changes the color of the missing corner. I first remove all such conflicts at distances up to \(h^2/(\log h)^{12}\). At the remaining distances there are few enough conflicts to select the columns at random.

## Statement

Use the full singleton language of a balanced cut \(\pi\) with its remote owners. Suppose the greatest recurrent radius \(\rho\) for this cut satisfies \(\rho\ge\lambda_Q\), with the notation of [pair planting](owner_planting.md#statement). Write
\[
    X=\log h,\qquad L_2=\log X,\qquad
    L=2(1+\lfloor(h-1)^2/4\rfloor).
\]
Take \(c,\alpha>0\) fixed, and take \(h\) sufficiently large in terms of them. An alternative at \(v\) is a row different from the original there that gives a legal word when only that letter changes. The actual color may change.

**Theorem.** Except for at most
\[
            O_h(1)\lambda_Q^n\exp(-nX^2L_2^2/h)
\]
legal words of length \(n\), the following holds. Take any set of at least \(cn/(hL_2)\) columns at mutual distances at least \(h\), and specify at least
\[
                            \alpha h L_2/X                         \tag{1}
\]
alternatives at each. One can change the letters at \(\lfloor c_1 n/(hL_2)\rfloor\) of these columns to specified alternatives, for a constant \(c_1=c_1(c,\alpha)>0\). The resulting word is legal, as is the word obtained by making any subset of these changes.

**Consequence.** If these columns are reference errors in either version of the planting theorem, the count of words with such columns is at most
\[
              O_h(1)\rho^n \exp(-c_2 n X^2/(hL_2))                 \tag{2}
\]
for a fixed \(c_2>0\). This uses the full rate of the same-color argument. The theorem requires spacing \(h\) here. The earlier result at spacing \(h^{1-\sigma}\) is still useful for more closely spaced columns.

## Triangles with a changed missing color

Write \(Y\) for the original word. Work in a central block of \(L\) columns with \(2L\) columns of margin at each end. Fix a set \(V\) of columns in this block with spacing at least \(h\), so \(|V|=O(h)\). For distinct \(v,w\in V\), consider tilted rectangles with one corner \((v,y)\), a second corner in column \(w\), and the remaining two corners \(P,Q\) black in \(Y\). We require the three black columns for \((v,y),P,Q\) to be distinct. We may include every possible role for the corner at \(w\). We ignore both the original and proposed colors in counting these rectangles. All four columns must be in the enlarged block, which contains every such rectangle through \(v\) by the [span bound](segment_width.md#relative-obstructions).

Put \(D=|v-w|\). There are \(O(h^2/D)\) horizontal patterns, including the roles of the corners. Indeed the product of the two horizontal leg changes has magnitude at most \(h^2\) by perpendicularity. If the two specified corners are adjacent, the other horizontal leg has magnitude at most \(h^2/D\). For opposite corners one horizontal leg has magnitude at least \(D/2\), so the shorter has magnitude at most \(2h^2/D\). Its signed value and the roles determine the other. In either case one of the two original corners, say \(P\), is within \(2h\) of \(v\) horizontally, since \(D\ge h\). In the adjacent case take the neighbor of \((v,y)\) along the other leg. In the opposite case take the neighbor along the shorter horizontal leg. These choices include spans of order \(h\).

Once the horizontal pattern and the two original letters are known, there are at most two possibilities for \(y\). The three black points give a right angle, whose equation is quadratic in \(y\) if the turn is at \((v,y)\). At either other turn the equation is linear with nonzero coefficient, since the leg between the originals is tilted. Thus, for any original word, at most \(C h^2/D\) rows at \(v\) are involved for this \(w\), for an absolute constant \(C\).

## The shorter distances in a product of alphabets

Put \(D_0=h^2/X^{12}\). Let \(Z(V)\) be the number of rectangles just described over ordered \(v,w\in V\) with \(D\le D_0\), counted with their choices of \(y\). Counting a bounded number of descriptions per rectangle is harmless. Use independent original letters on the enlarged block with every atom at most \(3/h\). I claim
\[
  \Pr\left(\exists V\text{ as above with } Z(V)>h^2/X^3\right)
                 \le \exp(-\Omega(hX^6 L_2)).                    \tag{3}
\]

Fix \(V\) first. At any stage when at most \(hX^6\) original letters have been exposed, expand one factor of \(Z(V)\) as a sum of exact prescriptions. Each term prescribes at most two additional original letters. The numerical sum after charging their atom bounds is \(O(h^2/X^6)\), uniformly in the current list. Here are the counts.

* With neither original exposed, each horizontal pattern gives \(h^{1+o(1)}\) choices by factoring the nonzero product of horizontal leg changes into the two vertical changes with the appropriate sign, and allowing \(h\) vertical translates. Charge two atoms. With one original exposed the vertical translate is fixed and one atom remains. Either case costs at most \(h^{-1+o(1)}\) per pattern. At fixed \(v\) the sum of \(h^2/D\) over the other columns of \(V\) is \(O(hX)\) by spacing. Thus this part costs \(h^{1+o(1)}\) in total.
* With both originals exposed, start with the near point \(P\). Each such point has \(O(1)\) possible \(v\) within \(2h\), then \(O(1+D_0/h)\) choices of \(w\). Once \(v,w,P_x\) and the roles are fixed, the parallelogram determines \(Q_x\). If its letter has been exposed there are at most two candidate rows at \(v\) for these roles. This costs
\[
                 O(hX^6(1+D_0/h))=O(h^2/X^6).
\]

For \(k=\lfloor hX^6/2\rfloor\), expand \(Z(V)^k\) one factor at a time, adding the prescribed letters to the list. At repeated original columns require agreement and charge only the first prescription. Independence and the uniform bound give \(\mathbb E Z(V)^k\le (C' h^2/X^6)^k\). Markov's inequality gives (3) for fixed \(V\). The cost \(\exp(O(hX))\) of taking the union over \(V\) is absorbed. No individual legality or choice of lists was conditioned on in this calculation.

## Selecting the columns

Assume the block satisfies the bound on \(Z(V)\) for every \(V\). Discard the sites of \(V\) at which more than \(h/X\) rows are involved at the shorter distances. This costs at most \(h/X^2\) sites. At every remaining site remove all rows involved at the shorter distances from its given list. At least \(3\alpha h L_2/(4X)\) alternatives remain for sufficiently large \(h\).

For each such \(v\) and remaining row \(y\) let \(N_v(y)\) be the other remaining columns \(w\) at distance greater than \(D_0\) giving one of the rectangles above. We have
\[
                   \sum_y |N_v(y)|\le C_3 h L_2 .               \tag{4}
\]
Indeed the bound \(C h^2/D\) summed at spacing \(h\) between \(D_0\) and \(L\) costs \(O(h(1+\log(L/D_0)))\). It follows that at least \(\alpha h L_2/(2X)\) of the alternatives satisfy
\[
                       |N_v(y)|\le C_4 X
\]
if \(C_4\ge 4C_3/\alpha\). Keep only these alternatives.

Put \(u=10^{-7}\), as in the [local substitution proof](owner_individual_changes.md#a-local-assertion). Select each remaining site independently with the same fixed probability \(0<p\le1/2\), chosen so that \(2pC_4\le u/4\). At \(v\) keep an alternative \(y\) when no member of \(N_v(y)\) was selected. The number \(B_v\) of alternatives kept is independent of the selection at \(v\) itself. Its mean is at least
\[
               \frac{\alpha h L_2}{2X}(1-p)^{C_4 X}
                                      \ge h^{1-u/3}
\]
for sufficiently large \(h\). Changing the selection at a single other column affects at most \(C h^2/D_0=O(X^{12})\) alternatives. Thus
\[
                         \operatorname{Var}(B_v)=O(hX^{24}).
\]
For instance, reveal the \(O(h)\) selections successively. Each increment of the conditional expectation is bounded by \(O(X^{12})\), and the increments are orthogonal. Chebyshev's inequality gives \(\Pr(B_v<h^{1-u})=o(1)\), uniformly in the site and the lists.

Retain the selected sites with \(B_v\ge h^{1-u}\). By expectation some choice retains at least \(p/2\) times the number of sites left after the first discard. Their lists avoid every counted rectangle between two retained sites. Further deletions of sites or alternatives preserve this property.

## Combining the substitutions

Also require the successful local cover of the [simultaneous substitution proof](owner_individual_changes.md#from-a-factor-to-actual-words). It holds under the same products except with probability \(\exp(-\Omega(h^{1+e_0}\log h))\), \(e_0=10^{-9}\), uniformly for all sets with the required spacing. Its cost calculation concerns assignments with at least two new black letters. It includes all geometric owner triangles independently of their missing colors. Thus it applies to the retained sites and lists just obtained. As there, we lose at most \(2h^{1-\xi}\) sites, \(\xi=10^{-8}\), and can choose alternatives for all the others avoiding all such assignments, even under any reversion of chosen letters.

To check the remaining tests, consider any subset of the changes. A violation of a geometric or vertical test using at most one new black letter is ruled out by original or individual legality. For a tilted owner triangle with no new black letter, only the missing column's color can have changed, so individual legality there suffices. With one new black letter at \(v\), individual legality at \(v\) again suffices unless the color at a different missing column \(w\) changed as well. In that case the two original black points and the proposed row at \(v\) would have given a counted rectangle. Our lists exclude this possibility.

Finally, partition the whole word into length-\(L\) blocks and omit the bounded number at the ends without full margins. For legal words under any [covering product](bridge_products.md), failure of either local bound on a fraction \(1/X\) of the blocks gives \(\gg n/(h^2 X)\) failed blocks with disjoint margins. Use the local events of failure together with local legality, depending only on the enlarged blocks. Their probabilities multiply. Equation (3) and the smaller error for the local cover give an upper bound
\[
                        \exp(-\Omega(n X^5 L_2/h))
\]
even after the \(\exp(O(n/h^2))\) choices of blocks. This absorbs the logarithmic overhead \(O(nX^4/h+nX^3L_2^2/h)\) of the cover and rate comparison and leaves the stated exception after including the original cover exceptions.

On the other words, failed blocks cost \(O(n/(hX))\) sites by spacing. The losses \(h/X^2+2h^{1-\xi}\) per good block and the \(O_h(1)\) end loss are also negligible compared to \(cn/(hL_2)\) for large \(h\) and then large \(n\). We retain a positive fraction by the selection argument. Take the largest of the three classes of blocks modulo three measured by the number of available changes. Different chosen blocks are more than \(L\) apart, so no test meets changes in both. For example \(c_1=pc/20\) now suffices. Bounded smaller \(n\) can be absorbed in the prefactor. Making exactly the stated number of changes gives the second word in the planting theorem, with no other differences and hence within its total budget. This proves (2).
