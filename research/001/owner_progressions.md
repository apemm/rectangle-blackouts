# Where can two old black points obstruct a quadratic continuation?

Use the [owner tests](bridge_owners.md) and the [quadratic slope bound](quadratic_slope.md). The hard part of the two-old-point estimate has a short description in terms of the past colors. It can be located **before any row in the continuation is inspected**.

Fix \(0<\epsilon\le 10^{-6}\), \(c=\epsilon/1000\), \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). As in the product cover, fix a balanced cut \(\pi\) differing in \(O(G)\) rows from \(c_0(y)=Q(y)+wy+z\), where \(G=(\log h)^2(\log\log h)^2\) and \(Q(y)=\binom y2\bmod 2\). Use all its owner tests. Define
\[
                 g_i=c_0(y_i)+c_0(y_{i+1})+i\bmod 2.
\]
Take a cut before \(x\), and a candidate quadratic continuation clock \(t(i)=Q(i)+ui+v_0\). The past consists of letters strictly before \(x\). Let
\[
       S_x=\{x-L\le i<x-1:g_i\ne u\}.
\]
Use the majority bit of \(g\) on this past interval as \(u\), breaking ties by zero. The intercept does not affect the list constructed next.

## An explicit list in the future

In the first \(L\) positions from \(x\), take all the following progressions, trimmed to those positions.

1. For each integer \(h^{1-5\epsilon}\le q\le h\) retain each residue class modulo \(q\) containing at least \(h^{1-13\epsilon}\) members of \(S_x\).
2. Include all translates of every retained class by integers of absolute value at most \(h^{5\epsilon}\).

Write \({\cal P}_x\) for their union. There are no choices in the list. In particular it does not depend on horizontal or vertical displacements computed from the actual row heights, or on a witness in a moment expansion.

Count at a future column \(v\) the distinct candidate rows of the continued alphabet that are ruled out as follows. A tilted rectangle has one short horizontal pair in the past, both points black, the other pair in the future with one point in column \(v\). Here a short pair consists of the endpoints of a side whose absolute horizontal change is the smaller of the two absolute leg changes, with ties allowed. Setting the point at \(v\) black would leave a missing corner whose actual color is opposite the continuation color in its column. This is the triangle comparison with an axis owner. We use only candidates of reference color \(t(v)\) and assume ordinary singleton choices of the prescribed colors in the continuation.

**Theorem.** For any fixed \(\eta>0\), at all sufficiently large fixed heights, outside an exponentially small fraction of long paths in any component of rate at least \(\lambda_Q\), all but \(O(nh^{-c})+O_h(1)\) cuts have the following properties. Here \(n\) is word length.

* The chosen bit \(u\) is the slope of the clock used at that cut in the owner proof. The list consists of at most \(h^{32\epsilon}\) progressions. In every interval of length \(U\) its union has at most \(h^{38\epsilon}(1+U/h)\) positions.
* There are at most \(h^{2\epsilon}\) future positions outside \({\cal P}_x\) where the above count exceeds \(\eta h\). This holds simultaneously for either intercept.
* For the bans with an exceptional missing row alone, the same bound of \(h^{2\epsilon}\) positions holds **without** removing the progressions.

One may also count these bans when the member of the short pair opposite the specified future point lies just beyond the first \(L\) positions, using the same clock. The observation below uses only the two past points, the geometry and the common slope. The theorem does not assume that a heavy position can be safely frozen at its original letter.

## Preliminary counts

The slope theorem gives a total of \(O(nG/h)+O_h(1)\) wrong bits relative to the slopes of the consecutive \(h^2\)-blocks. Discard cuts within \(5h^2\) of a change of block slope and near the ends, as in the owner proof. By double counting, discard also those cuts with more than
\[
                           h^{\epsilon/20}(1+D/h)                 \tag{1}
\]
wrong bits in a neighborhood of radius \(10D\), for any dyadic \(D\) from \(h\) up to the first scale exceeding \(2h^2\). Indeed the fraction discarded is \(O(G h^{-\epsilon/20}\log h)+O_h(1)/n\) by summing over scales, besides the cost \(O(G/h)\) of changes in slope. In this count one may use the original blockwise wrong bits and then restrict the conclusion to the past interval, which has just one block slope. It follows that \(u\) is this slope. The owner proof already selects a clock of this slope on the remaining typical cuts. In particular \(|S_x|\le h^{1+\epsilon/10}\).

For the list size, each pair of distinct marked indices belongs to at most \(h^{o(1)}\) candidate classes, because the modulus divides their nonzero difference, of size \(O(h^2)\). Thus the number of retained classes is at most
\[
             h^{o(1)} |S_x|^2 h^{-2+26\epsilon}
                           \le h^{26.2\epsilon+o(1)}.
\]
Adding the translates gives the claimed \(h^{32\epsilon}\). Each progression has at most \(1+U h^{-1+5\epsilon}\) points in an interval of length \(U\).

If the missing row is ordinary, an active pair \(A,B\) in the past has at least one wrong bit \(g_i\) between its columns. Indeed the sum of \(c_0(y)+t(i)\) over a rectangle is zero by the quadratic identity. The prospective point at \(v\) contributes zero. The missing point contributes one since the missing row is ordinary and the test is active. The contributions of \(A,B\) therefore differ. The difference between consecutive columns of \(c_0(y_i)+t(i)\) is precisely \(g_i+u\). **No assumption is needed on whether \(A,B\) themselves have ordinary rows.**

## An estimate for previously revealed points

Fix a list of revealed old letters, at most one per column. Assume the number in the past within distance \(10D\) of the cut satisfies (1), with an absolute constant permitted, at all the indicated scales. We count only the projected rows coming from these old points. Allow any pair of them if the missing row is exceptional, and otherwise require one of the recorded wrong bits between their columns. This last rule uses only the recorded indices, even if the revealed letters do not agree with the record.

Let the span lie in a dyadic interval \([D,2D)\), with \(D=h^{1+\beta}\), and put \(J=C h^2/D\). The horizontal length of the short pair is at most \(J\) since the product of the horizontal changes is at most \(h^2\). An ordered source is a pair \(A,B\) of old points at this scale, with \(A\) translating perpendicular to \(B-A\) into the target column \(v\). A source gives at most one row in that column. The number of eligible old points and of sources at a scale with \(D\ge h\) are at most
\[
         M\ll h^{\beta+\epsilon/20},\qquad
         N\ll M\min(M,J)\ll h^{1+\epsilon/10}.                 \tag{2}
\]
At spans below \(2h\) there are \(O(h^{\epsilon/10})\) possible ordered pairs by (1). More generally, all spans with \(\beta<0.49\) together give \(o(h^{1-\epsilon})\) sources.

For the missing-exception case a given source yields at most \(O(G)\) columns over the entire future. The translated row of \(B\) changes strictly with the perpendicular multiplier, since the short horizontal displacement is nonzero. Thus there are at most \(h^{1.1\epsilon+o(1)}\) columns with at least \(h^{1-\epsilon}\) such sources, summing scales.

For the other case, write \(B-A=g(p,q)\), with \(g>0\), \((p,q)=1\), both components nonzero. The potential targets are \(A+l(-q,p)\), so
\[
           |q|\gg h^\beta,\qquad |q|\le h,\qquad
                     v\equiv A_x\pmod{|q|}.
\]
These follow from \(|lp|\le h\) and \(|lq|\gg D\). A source used at two distinct columns \(v,v'\) has \(q\mid v-v'\), so there are at most \(h^{o(1)}\) possible \(q\)'s.

For \(0.49\le\beta\le1-4\epsilon\), the number of sources shared between \(v\) and \(v'\) is bounded by
\[
           M(1+J/h^\beta)h^{o(1)}
             \ll h^{\max(\beta,1-\beta)+\epsilon/20+o(1)}.       \tag{3}
\]
Indeed after choosing the other endpoint \(B\), the column of \(A\) must belong to one given residue class and lie within \(J\) of \(B\). This is [source reuse](bridge_pair_closure.md#reuse-of-a-source).

For \(1-4\epsilon<\beta\le 1+o(1)\), collect sources according to \((|q|, A_x\bmod |q|)\). Here \(|q|\ge h^{1-5\epsilon}\) and \(J\le h^{4.1\epsilon}\), for sufficiently large \(h\). If a group contains at least \(h^{1-4\epsilon}\) sources with a wrong bit between their endpoints, it uses at least \(h^{1-8.2\epsilon}\) different columns of \(A\), since each has at most \(2J\) partners. Choose a wrong bit for each such \(A\). These indices are distinct since the columns of \(A\) are at least \(|q|\) apart. By sorting the chosen bits according to their signed displacement from \(A\), some fixed translate of this residue class contains at least \(h^{1-13\epsilon}\) wrong bits. The list therefore contains the original class. It follows that outside \({\cal P}_x\) every shared-source count is bounded by \(h^{1-4\epsilon+o(1)}\), by factoring \(v-v'\) as before.

In both ranges, two columns outside the list have at most \(I=h^{1-3.9\epsilon}\) common sources in the case under consideration. If \(b\) such columns use at least \(R=h^{1-\epsilon}\) sources each at a fixed scale, trim the sets to size \(\lceil R\rceil\). By Cauchy on source multiplicities,
\[
               (b\lceil R\rceil)^2\le
                     N(b\lceil R\rceil+b^2 I).
\]
Since \(NI=o(R^2)\), we get \(b=O(N/R)\). Summing over scales gives \(h^{1.1\epsilon+o(1)}\) exceptional columns. This estimate is uniform over the fixed old list.

## From revealed points to actual words

Use the independent products of [the product cover](bridge_products.md). Each letter has atoms bounded by \(3/h\). Record the \(h^2\)-block slopes and the wrong bits of each block, at cost \(\exp(O(nR\log h)+O_h(1))\), where \(R=G/h\). Indeed there are \(O(nR)+O_h(1)\) wrong bits, and at most \(2^{n/h^2}\) choices of complete block slopes. We take a union bound over records. In particular, we do not condition the letters to agree with a record before applying independence. On the event that the record is correct, the wrong-bit requirement gives the desired pointwise upper bound. For each record and cut the list in the theorem is fixed.

Use [moving cuts](bridge_cut_dispersion.md#moving-the-cut) with
\[
          k=\lceil 10^5/\epsilon\rceil,\qquad
          m=\left\lfloor\frac{n h^{-1+c}}{2k}\right\rfloor .
\]
At each step at most \(2k\) further past letters are exposed. At every prefix the total list has size at most \(n h^{-1+c}\). Discard cuts violating (1) for that list as well as the earlier cuts discarded for the wrong bits. By double counting the extra cost is \(O(nh^{c-\epsilon/20}\log h)=o(nh^{-c})\). Here old letters mean just the previously exposed letters in the past of the cut under consideration.

With a cut and the list at the start of the step fixed, omit columns on \(\mathcal P_x\) and the columns counted in the revealed-point estimate. For the missing-exception assertion use only that part of the estimate and do not omit \(\mathcal P_x\). In either case the omitted columns besides the allowed list number less than \(h^{2\epsilon}\). These omissions may be recomputed before each step. Let \(Z_v\) be \(3/h\) times the number of distinct candidate rows witnessed at \(v\) by the past, counting the allowed upper lists of configurations. We bound the conditional expansion of one factor of \(Z_v\) at a retained column. There may now be at most \(2k\) extra pins introduced within this step.

* A witness with both old points pinned gives a row ban of weight \(3/h\). The previous estimate bounds its total contribution over the old list by \(O(h^{-\epsilon}\log h)\). With an additional pin, there are at most \(O(k(\min(M,J)+k))\ll h^{0.51}\) pairs at any scale. A given pair has boundedly many possible rows for fixed \(v\), by perpendicularity.
* With one prescribed past point pinned, choose the short horizontal change in \(O(J)\) ways. The target and pin fix the other horizontal change up to bounded roles. The vertical changes have only divisor counts, since their product equals the negative product of the horizontal changes. The pin fixes translation. This costs \(O((M+k)J h^{-2+o(1)})\), since one new past letter and the target row each cost \(3/h\). At the smallest scale use \(J=O(h)\) and \(M=O(h^{\epsilon/20})\).
* Without pins and with exceptional missing row, there are \(O(h^{2+o(1)})\) shapes, by choosing the vertical changes and factoring the product, and \(O(G)\) translations in height. The weight per configuration is \(O(h^{-3})\).
* Without pins in the other case we use the additional restriction from the [owner proof](bridge_owners.md#which-tests-can-occur). Use the decomposition into long pieces of a recorded covering product. In the inspected region, if both past endpoints are fixed to their phase within the same piece, and this phase has slope \(u\), the two values of \(c_0(y_i)+t(i)\) agree. Thus one endpoint must be spoiled or within \(J\) of a piece end. The endpoint estimate of that proof allows at most \(O(h^{0.005}D/h)\) such columns, using \(D=h\) for spans up to \(2h\). The exceptional cuts there are \(o(n h^{-c})+O_h(1)\). This argument needs no record of which rows were actually chosen. In detail, count the free sites of the product and the wrong bits as marks, with at most \(O(h^{0.005}D/h)\) in the neighborhood, and allow \(O(h^{0.005}D/h^2)\) long-piece ends. An interior site of a different-slope piece is marked or adjacent to a mark, since consecutive correct sites of that piece would otherwise give the wrong bit. End neighborhoods cost \(O(Jh^{0.005}D/h^2)\). These cut restrictions follow by the same double counting as (1), using the product's \(O(nR)+O_h(1)\) free sites and \(O(nR/h)+O_h(1)\) ends. Once an endpoint and the short horizontal gap are chosen, \(v\) fixes the other horizontal change up to roles. There are only divisor counts of vertical changes, and \(h\) choices of translation, giving cost \(O(h^{0.005}(D/h)J h^{-2+o(1)})\).

In the last case impose **both** the wrong-bit and endpoint restrictions throughout the expansion. In the first bullet use the cap before expanding other witnesses. Rows already forced by the pins cost just their single ban, and for all other rows the union sum is an upper bound. The full factor thus costs at most \(h^{-\epsilon/2}\) at every retained column, uniformly over every prefix of its \(k\)-th moment.

For clarity, maintain the event that a word agrees with the record and that at least \(nh^{-c}\) eligible cuts surviving the record restrictions have more than \(h^{2\epsilon}\) columns outside the allowed list with more than \(\eta h\) banned rows. On this event at least \(nh^{-c}/2\) of the cuts are available at each step, each with one retained column satisfying \(Z_v>\eta\). Multiply its indicator by the upper factor
\[
           \frac{2h^c}{n\eta^k}
                    \sum_{x\ \mathrm{available}}
                         \sum_{v\ \mathrm{retained}} Z_v^k .
\]
Expand the powers successively and leave the event indicator inside the conditional probabilities. The sum of the resulting multipliers in one step is at most
\(2h^c L\eta^{-k} h^{-k\epsilon/2}\le h^{-100}\).
After \(m\) steps this gives a probability at most \(h^{-100m}\). Taking \(h\) sufficiently large with fixed \(\epsilon\), this is at most \(\exp(-n h^{-1+c})\) for large \(n\). The recording cost and both product-cover costs, including \(O(n(\log h)^4/h)\) in comparison with \(\lambda_Q^n\), are absorbed. This proves the theorem for leading paths by the same comparison as in the product cover. Neither of the geometric estimates here used a value of the intercept, so either choice is allowed.

## How many new projections come from retaining letters on the list?

Here is a conditional nonpropagation statement for this mechanism. At a cut of the theorem retain actual letters on any subset \(F\) of the listed progressions and on at most \(h^{0.06}\) more future sites. These choices may depend on the word. Two kept points will again form the short horizontal pair of a rectangle. We count the new projected row bans when at least one of these two is in \(F\), and both translated columns are to be filled in the ordinary continuation clock. Include the extra retained sites in \(F\) in what follows.

* Pairs with one point in the past contribute \(o(h)\) rows per target at all but \(O(nh^{-c})+O_h(1)\) cuts of typical paths, uniformly in the choices.
* Pairs wholly in \(F\) with an exceptional missing row contribute more than \(\eta h\) rows at at most \(h^{78\epsilon}\) target columns.
* For an ordinary missing row, if at most \(h^{0.9}\) of the retained letters have \(c_0(y_i)\ne t(i)\), then all pairs wholly in \(F\) together contribute \(o(h)\) rows at any one target. This is a hypothesis on the retained letters, not a conclusion of the slope estimate.

For the first assertion, a short pair straddling the cut has both points within \(h\) columns of it. Fix the future point arbitrarily, including its row, and fix the future target column. For each possible past column the prescribed three columns determine both horizontal leg increments up to roles. They are nonzero, and their product determines the two vertical increments up to divisor counts. The fixed future row sets the translation. Thus only \(h^{o(1)}\) past rows in that column can contribute, each giving at most divisor counts of target rows. Under any independent product of the cover, the probability that at least \(h^{0.9}\) past columns contribute to these choices is at most \(\exp(-\Omega(h^{0.9}\log h))\), by the binomial estimate on \(h\) columns with probabilities \(h^{-1+o(1)}\). A union over the fixed point and the target column costs only a polynomial in \(h\). If \(nh^{-c}\) cuts fail, we can choose at least \(nh^{-c}/(2h)\) with disjoint past intervals. Those tests are independent since all future points were allowed in the union. The binomial cost for choosing the cuts has logarithm \(O(n\log h/h)+O_h(1)\). The resulting exponential loss absorbs the product comparison costs. At a remaining cut there are at most \(O(h^{38\epsilon}+h^{0.06})\) retained sites in the first \(h\) columns, proving the first assertion.

For the other assertions, the listed part of \(F\) has size at most \(O(h^{1+38\epsilon})\) and every interval of length \(2h+1\) contains at most \(O(h^{38\epsilon})\) of its sites. Thus the number of candidate pairs within this part is \(O(h^{1+76\epsilon})\). Those involving any of the extra sites number \(O(h^{0.06}(h^{0.06}+h^{38\epsilon}))\) by the same local bound. For exceptional missing rows each pair gives \(O(G)\) targets in total, proving the second assertion. With ordinary missing row a contributing pair needs an endpoint at which \(c_0(y_i)\ne t(i)\), by the same quadratic identity as before. Under the last hypothesis there are only
\[
               O(h^{0.9}(h^{38\epsilon}+h^{0.06}))
\]
such pairs. Each gives boundedly many rows at a fixed column, proving the assertion.

This is only about projected row bans from a **pair** of kept points. Among the remaining issues are free letters interacting with one kept letter, changes in replacement colors when letters are frozen, and the effect of a large sparse frozen set on joint geometric tests. In particular the theorem is not a certificate of a blank-free continuation.
