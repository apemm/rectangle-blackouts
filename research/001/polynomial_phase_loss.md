# A polynomial loss for missing the boundary component in a protected phase

12 December 2026

Use the [periodic protected phases](periodic_protected_components.md) with a fixed row coloring \(c\) and a compatible time phase \(t\), in rows one through \(h\). We use only their geometric support description, the bounded anchor estimate (1) there, and the connection of each anchor to the constant history in the full graph. Let \(C_c\) be the component through that history, \(p\) the phase period, \(L=2(1+\lfloor(h-1)^2/4\rfloor)\), \(N=p\lceil L/p\rceil\). Letters are independent and uniform over the indicated color class at each site before conditioning. Write \(s_t(n)\) for the number of legal words of length \(n\) in this phase, and \(\lambda_t\) for its exponential rate. The estimates are uniform over the starting clock.

**Theorem.** For each fixed \(\epsilon>0\) and all sufficiently large \(h\), the fraction of the \(s_t(n)\) words for which every full history misses \(C_c\) is at most
\[
              \exp(-n h^{-3/2-\epsilon})\qquad (n\ge 8N).
              \tag{1}
\]
Consequently a competing component with rate at least \(\lambda=\max_t\lambda_t\) must have frequent changes of phase. Among paths in such a component, words which can be split into at most \(n h^{-5/2-\epsilon}\) intervals of protected phase have exponentially small relative frequency as \(n\to\infty\) at fixed large \(h\). We also give a bound for changing individual letters.

We prove (1) by testing whether an existing block can be joined to the boundary on both sides. Each additional forbidden support has only a few points in the old block. This allows us to estimate high moments under the legal word law by conditioning on the small lists of letters used in a moment, even though the block itself has length of order \(h^2\).

## The test at a block

Take a block \(I\) of length \(N\) at distance at least \(L\) from each end of a legal word. On each side of \(I\) use a new independent protected buffer of length \(N\) followed by a prescribed periodic anchor of length \(N\). Keep only \(I\) from the original word in this extension. Crossing events have at least one prescribed black point in \(I\) and at least one in an adjacent buffer. None can also touch the other buffer or an anchor by the span bound. If all black points of a forbidden support are in \(I\), the original word has already excluded it, even when some common points lie outside \(I\), by the end margins.

At a buffer column \(v\) let \(Z_v\) be the sum over crossing events prescribing a point there of their probabilities on the new variables, with the word on \(I\) fixed. For a support \(A\), write \(A_I\) for its prescribed letters on \(I\), \(A_F\) for those in the buffer. Thus its contribution is
\[
                  \mathbf1_{\{A_I\ {\rm occurs}\}}
                     \prod_{x\in A_F}|{\cal A}_x|^{-1},
\]
where \({\cal A}_x\) is the prescribed phase alphabet, and the product is over columns. As before, discard impossible supports and count the geometric configurations allowing each support. A crossing event uses at most five letters in \(I\).

If every \(Z_v\le1/100\), the extension exists. Indeed the geometric events using no black letter from \(I\) have load \(h^{-1/3+o(1)}\) at a buffer column by the [bounded anchor estimate](periodic_protected_components.md). Every purely anchored support is excluded by legality of the periodic anchor. Each event uses at most six random variables. Assigning twice the probability to each remaining event satisfies the local lemma since its neighbor charges sum to less than \(1/2\). Both ends of the extension thus reach the boundary component, so every full history inside \(I\) is in \(C_c\).

## Conditioning on a short list of letters

Suppose \(K\le\sqrt h\) letters of \(I\) have already been fixed in a way that occurs in at least one legal original word. We claim the following estimate for each buffer column \(v\),
\[
 \sum_{A\ni v}
      \prod_{x\text{ still free in } A}|{\cal A}_x|^{-1}
                   \ \le\ (1+K)^2 h^{-1+o(1)} .                   \tag{2}
\]
Here we sum the crossing events compatible with the list. All buffer letters and the unspecified letters of \(I\) are still free for this count. The letters are independent in (2). We use the original legality only for a uniqueness bound when five letters have been fixed.

For a support of size \(d=4,6\), let \(r\) count its prescribed points among the \(K\) fixed letters. We need bounds for the number of configurations divided by \(h^{d-r}\), since every alphabet has size at least \(h/3\). For \(r=0\) the [ordinary shape count](protected_sea_primitivity.md) gives \(h^{-1+o(1)}\) after division. For \(r=1\), a specified point fixes both translations, which leaves \(h^{2+o(1)}\) shapes for either kind of four-point event and \(h^{4+o(1)}\) for the six-point event. This costs \(K h^{-1+o(1)}\).

### Four prescribed points

A tilted rectangle with two specified points has at most \(h^{1+o(1)}\) possibilities. For an adjacent pair, prescribe the vertical change of the other leg, then perpendicularity fixes the horizontal one. For a diagonal, the opposite diagonal has fixed squared length and midpoint, giving \(h^{o(1)}\) choices by the sum of two squares bound. With three fixed points, some pair is a diagonal, so \(O(K^2 h^{o(1)})\) choices suffice in all.

For a mixed event denote the private side by \(U=B-A\), the private diameter by \(V=D-C\), and twice their midpoint displacement by \(H=C+D-A-B\). We have \(|U|=|V|\), \(U\cdot H=0\), \(V\ne\pm U,\ H\ne0,\ U_x\ne0\). If two fixed points form one of these chords, choose the other chord vector in \(h^{o(1)}\) ways by its length. There are \(O(h)\) choices of \(H_y\), and \(H_x\) is then determined. If they belong to different chords, the given column \(v\) leaves \(O(h)\) choices for the height of a third point. Three such points give at most two possibilities for the fourth. Indeed, given the side and one other point, the diameter center lies on the perpendicular bisector of the side and on a circle centered at the other point. Given the diameter, with midpoint \(P\), and a side endpoint \(A\), the vector \(U\) has fixed norm and \(U\cdot(P-A)=|U|^2/2\).

If three points have been fixed, first choose a fully specified chord in \(O(K^2)\) ways, then the vector of the other chord in \(h^{o(1)}\) ways. Its position is determined by the column \(v\) of its free endpoint when \(U_y\ne0\), since that column fixes \(H_x\) and hence \(H_y\). For \(U_y=0\), the chord midpoints have equal first coordinates. The column of the other endpoint on the partly specified chord is determined by reflection about this coordinate. That column carries at most one of the fixed letters, again fixing the chord. These counts prove (2) for all four-point supports.

### Six prescribed points

The two tilted rectangles have one common point \(W\). Call the rectangle containing the prescribed point in column \(v\) the second rectangle. For fixed \(W\), let \(A_i(W)\) count possibilities for the first rectangle with \(i\) of its three private points fixed. Define \(B_j(W)\) for the second with \(j\) fixed, always retaining the point in column \(v\). Thus \(0\le i\le3,\ 0\le j\le2\). We can sum \(A_i(W)B_j(W)\) over \(W\) as an upper bound. Factors \(h^{o(1)}\) are implicit in this calculation.

First, if \(i+j=2\), specify the two fixed letters in \(O(K^2)\) ways and choose the row of \(W\). For either rectangle with \(s\le2\) of the private points specified, its vertical changes have \(O(h^{2-s})\) possibilities. This is because one further row fixes a change or their sum, and three given vertex rows fix both changes. The divisor bound then controls the horizontal changes. A fixed point determines the horizontal translation. The count is at most \(K^2h^{3+o(1)}\), as needed.

For the other cases we use
\[
 \begin{aligned}
 &\sum_W A_1(W)\ll Kh^2,\quad
   \sum_W A_2(W)\ll K^2 h,\quad
   \sum_W A_3(W)\ll K^2,\\
 &\sup_W A_1(W)\ll Kh,\quad
   \sup_W A_2(W)\ll K^2,\quad
   \sup_W A_3(W)\le 1,\\
 &\sup_W B_0(W)\ll h^2,\quad
   \sup_W B_1(W)\ll K,\quad
   \sum_W B_2(W)\ll K^2 .
 \end{aligned}                                                    \tag{3}
\]
In these displays count each geometric rectangle just once at \(W\). The first line follows by fixing one point, two points or a diagonal as in the four-point counts. The second uses that \(W\) itself is another given point. In the last entry of that line, a legal original word extending the list has at most one tilted rectangle with three black points and the same completion \(W\). These rectangles fit in the original word because the fixed points are in \(I\) and \(I\) has margins \(L\). If \(W\) were black there would be a hidden rectangle, and if it were white two rectangles would have the same presentation. This is where we use the legal extension hypothesis.

For the last line of (3), two given vertices of a tilted rectangle and the column of a third determine at most \(h^{o(1)}\) possibilities. A diagonal gives the previous bound. For an adjacent pair the given column prescribes the horizontal displacement along the other leg, and perpendicularity fixes its vertical displacement. Apply this with \(W\) and one fixed point for \(B_1(W)\), and with two fixed points for the sum of \(B_2(W)\).

Here are the resulting upper bounds, with \(h^{o(1)}\) still implicit. In each case multiply the sum for one factor by the supremum of the other.
\[
\begin{array}{c|c|c}
 i+j &(i,j)&\sum_W A_i(W)B_j(W)\\ \hline
 3 &(3,0)&K^2 h^2\\
   &(2,1)&K^3 h\\
   &(1,2)&K^3 h\\
 4 &(3,1)&K^3\\
   &(2,2)&K^4\\
 5 &(3,2)&K^2
\end{array}
\]
Each is at most \(K^2 h^{5-i-j}\) since \(K^2\le h\). This finishes (2).

## Moments under the legal word law

We use the following consequence of the conditional local lemma. Let \(\mu_h=h^{-1+o(1)}\) bound the ordinary geometric load per variable. For any event \(E\) on \(a\) specified variables of the original word,
\[
                 \Pr(E\mid{\rm legal})\le
                   \Pr(E)\exp(O(a\mu_h)).                        \tag{4}
\]
In fact, conditioning on the avoidance of all geometric events disjoint from those variables leaves the probability of \(E\) unchanged. The conditional probability of avoiding the remaining events is at least the product of one minus twice their probabilities by the [conditional local lemma](protected_sea_primitivity.md). Their total probability is at most \(a\mu_h\). This proves (4).

Take disjoint test blocks \(I_1,\ldots,I_b\) with the stated end margins. In each block specify any one adjacent buffer column \(v_l\), using separate hypothetical buffers for all blocks. Write \(Z_l\) for the corresponding load. For any \(k\ge1\) with \(5k\le\sqrt h\),
\[
 \mathbb E\left[\prod_{l=1}^b Z_l^k\ \middle|\ {\rm legal}\right]
      \le \exp(O(kb\mu_h))
               \left((1+5k)^2h^{-1+o(1)}\right)^{kb}.           \tag{5}
\]
Indeed expand the product as lists of crossing tests. Each term specifies at most \(5kb\) letters of the original word. Discard every term with no legal extension. Apply (4) separately to each remaining term, taking the common exponential cost out front. Under the independent law each distinct original letter is charged only on first occurrence. Buffer probabilities are charged anew in each factor since they are the numerical weights in \(Z_l\). Given any surviving prefix, there are at most \(5k\) earlier points in the current block, and these have a legal extension. The sum of additional weights is bounded by (2) for this list of earlier points. Distinct test blocks have no original variables in common. This proves (5) by summing the deterministic weights successively.

We may take \(0<\epsilon<1/4\). Put \(k=\lfloor h^{1/2-\epsilon/2}\rfloor\), so \(5k\le\sqrt h\) eventually. For every block missing the boundary component some one of its \(2N\) buffer columns must have \(Z_v>1/100\). If all \(b\) blocks miss it, Markov's inequality applied to (5) and the union bound give conditional probability at most
\[
       (2N)^b\exp(O(kb\mu_h))
             \left(100(1+5k)^2h^{-1+o(1)}\right)^{kb}
           \le \exp(-c_\epsilon k b\log h).                     \tag{6}
\]
For \(n\ge8N\) at least \(n/(2N)\) disjoint blocks fit between the margins. Since \(N=O(h^2)\), this proves (1).

## Words changing phase

Take \(\lambda=\max_t\lambda_t\). By (4) of the [periodic phase proof](periodic_protected_components.md), the total count \(s_t(n)\) on any interval is at most \(\exp(h^{1+o(1)})\lambda^n\). Combining with (1), with \(\epsilon/3\) there and absorbing short intervals in the prefactor, gives a bound
\[
             \exp(h^{1+o(1)})\lambda^n
                          \exp(-n h^{-3/2-\epsilon/3})
\]
for words in a fixed phase with every full history outside \(C_c\). A split into \(b\) nonempty phase intervals costs at most \(\binom{n-1}{b-1}4^b\) possibilities before multiplying these bounds and ignoring the tests at the joins. Thus at \(b\le n h^{-5/2-\epsilon}\) the sum has rate strictly below \(\lambda\), by \(\binom{n}{b}\le(en/b)^b\). Forgetting an initial history of length \(L\) changes path multiplicity by at most a constant depending on \(h\). This proves the frequency conclusion in the theorem.

For a fixed reference phase, a different estimate applies to words with relatively few individual exceptions. Consider words of length \(n\ge 8N\) with no full history in \(C_c\), differing in color from that phase at exactly the positions of a set \(S\) of size \(m\le n/(4N)\). Drop the prescribed colors at \(S\) and count all \(h^m\) choices there, retaining only the geometric tests whose prescribed letters avoid \(S\). These tests are necessary in the original word because they involve hidden rectangles or duplicate presentations, regardless of the colors of other cells. They leave a set of partial words on the remaining columns. Each of the original \(b\ge n/(2N)\) test blocks that avoids \(S\) must still have all its full histories outside \(C_c\). There are at least \(n/(4N)\) such blocks.

For completeness, a direct use of (6) requires care because a partial word need not have a legal completion within the reference phase. Use the product law of phase letters on the columns off \(S\), conditioned on avoidance of the retained geometric tests. Estimate (4) still holds since we removed tests. In (2) the only use of a legal extension of the fixed list was for the bound \(A_3(W)\le1\). Two different triples of fixed points in a block avoiding \(S\) with the same completion would already violate one of the retained tests. Indeed if their rectangles have one common corner we have a six-point support. If they have two, the four private corners are black and give a hidden rectangle or a mixed comparison. All required black letters for either support lie in the fixed list and their full geometry fits by the margins. The same proof of (6) therefore applies using just the retained tests. When testing an individual block, any event with all prescribed black letters in that block is still excluded, also if a common point belongs to a column in \(S\).

The total number of partial words is bounded above by
\[
                 s_t(n)\exp(O(m\mu_h))
                        \prod_{x\in S}|{\cal A}_x|^{-1}.
\]
Indeed, independently restoring the phase letters at \(S\) and imposing all omitted geometric tests costs at most \(\exp(O(m\mu_h))\) in reciprocal probability by the conditional local lemma. Combining with (6) and the choices of colors and letters at the exceptions bounds the desired number at fixed \(S\) by
\[
             s_t(n)3^m\exp\!\left(O(m\mu_h)
                     -c_\epsilon k\frac{n}{4N}\log h\right).
\]
Summing over sets of size at most \(n/(4N)\) costs at most \(\exp(O(n\log h/h^2))\) including the factor \(3^m\). Thus for large \(h\) these words have rate strictly below \(\lambda_t\). In particular an unrestricted component outside \(C_c\) of rate at least \(\lambda\) cannot be sustained by changing fewer than a constant times \(h^{-2}\) of the colors of any one protected phase.

The two conclusions are necessary conditions for a competing component. The argument uses the independent law inside a protected phase and the small loads of the geometric tests there. For frequent departures from the phase there are additional tests against owners. Bounding their effect remains a separate step.
