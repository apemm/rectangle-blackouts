# A signed graph for the changes of color

12 December 2026

Use the [local color test](component_color_test.md) including its \(d,b,D_0,J_0,S,F,C_x,T_x\). A label without a return would force a family of incompatible cycles of **repeated** projections. The example with horizontal obstruction at every column passes the new test.

## An edge for every projected pair

Use the reference coloring \(c_0(y)=\binom y2+wy+z\bmod 2\). All sums of bits in this note are modulo two. Write an ordered source as \(A=(i,u), B=(i+r,u+s)\). A projection onto \(v\) gives the target row \(y\) at \(v\) and missing row \(y+s\) at \(v+r\), with
\[
                       s(y-u)=-r(v-i).
\]
If both rows are ordinary, then
\[
    \pi(y)+\pi(y+s)
      =c_0(u)+c_0(u+s)+r(v-i)=:\Delta(A,B;v).                 \tag{1}
\]
This follows by subtracting the two first differences of \(c_0\). The source heights need not be ordinary. Equivalently, for \(t(v)=\binom v2+\alpha v+\beta\bmod 2\), putting \(e_v=c_v+t(v)\), the requested equation \(c_v+c_{v+r}=\Delta\) becomes
\[
                 e_v+e_{v+r}
                 =\big(c_0(u)+t(i)\big)+\big(c_0(u+s)+t(i+r)\big).
\]
Thus two reference letters of equal offset demand equal offsets at the targets, regardless of the intercepts of their phases.

For a fixed ordered pair the translated partner takes each possible height at most once, since the primitive perpendicular has nonzero vertical component. Hence there are \(O(G)\) projections with exceptional partner row per source, \(G=(\log h)^2(\log\log h)^2\). There are \(O(h^{1+d}(\log h)^6)\) sources in total. At most \(h^{1/2+d+o(1)}\) columns receive \(h^{1/2}\) or more exceptional-partner projections. Omit all candidate \(x\)'s within \(6h\) of these columns, at cost \(o(h^2)\).

## A test by addition of bits

For fixed \(x\), put one vertex at each column of \(T_x\) and one extra vertex \(o\) of fixed color zero. For each \(v\in C_x\), \(0<|r|\le J_0\) and bit \(\Delta\), count the distinct **ordinary target rows** with an ordinary partner that receive (1) of this sign and gap. If this number is at least
\[
                              h^{1-2d},                         \tag{2}
\]
put an edge of sign \(\Delta\) between \(v\) and \(v+r\). Keep edges of opposite signs even if their endpoints coincide. For every forced color in the second condition of the local test put an edge to \(o\) of that sign. A consistent coloring of the graph is one whose endpoint colors sum to the sign on every edge.

**Proposition.** A consistent coloring suffices for the label to return at this \(x\), under the simultaneous conclusions and site restrictions of the local color test. Equivalently, it is sufficient that the sum of the signs around every cycle be zero, including the two-edge cycles. If any label lacks a return, then all but \(o(h^2)\) choices of \(x\in I\) have an inconsistent cycle. One can take \(\gg h\) cycles on disjoint sets of columns, not counting the extra vertex. Every nonforced edge of such a cycle has the multiplicity (2).

Indeed assign potentials along a spanning forest, using value zero at \(o\). The equations off the forest are exactly the cycle checks. At \(v\), all projections in retained classes give compatible demands whenever the proposed row has the selected color. Dropped classes account for at most \(4J_0 h^{1-2d}\) banned rows, even counting the same row several times. Exceptional partners remove at most \(h^{1/2}\) more. Of the \(h/2-O(G)\) ordinary rows of the chosen color, at least \(h^{1-b}\) remain for large enough \(h\). Apply the local test. To obtain disjoint cycles select successful candidate positions for the hypotheses greedily more than \(12h\) apart, since \(T_x\subset[x-5h,x+5h]\). Here success of the hypotheses refers to the site and block restrictions, before checking any of the color equations.

For clarity, inconsistent cycles need not prevent a return. An edge can be ignored for one of its origin colors if its projected rows all have the other color. More generally the exact finite color condition counts the union of banned rows, while this graph uses the stronger requirement of satisfying every frequent sign.

## How many different source steps are needed for an edge?

For each gap \(r\), group by the primitive vertical step \(q=|s|/\gcd(|s|,|r|)\) and residue \(i\bmod q\). Retain groups of at least \(h^{1-6d}\) sources. At every fixed gap fewer than \(h^{2d+o(1)}\) target columns can receive \(h^{1-2d}/2\) distinct sources from the remaining groups. In fact there are \(N=O(h(\log h)^6)\) sources at that gap. Two distinct target columns have at most \(h^{1-6d+o(1)}\) common sources among the discarded groups, since \(q\) divides the difference of the two columns and their residue is specified. If \(t'\) targets receive at least \(R=h^{1-2d}/2\) such sources, select \(\lceil R\rceil\) at each and apply Cauchy's inequality to their multiplicities. This gives
\[
            (t'R)^2\le N\big(t'\lceil R\rceil+
                                  (t')^2 h^{1-6d+o(1)}\big).
\]
Absorption yields the claim. Discard the \(6h\)-neighborhoods of these columns for all \(O(h^d)\) gaps, still omitting \(o(h^2)\) sites.

Each remaining edge arising from a projection therefore has at least \(h^{1-2d}/2\) distinct rows supported by the large groups. There are at most \(h^{6d+o(1)}\) such groups per gap, so one group gives at least \(h^{1-8d-o(1)}\) of these rows. For fixed \(q,r\) the signed height change \(s\) has at most \(2\tau_{\rm div}(|r|)=h^{o(1)}\) possibilities, by \(s=\pm gq\), \(g\mid r\). Thus even one fixed vector and residue contributes \(h^{1-8d-o(1)}\) rows. This observation does not assign a common vector to all the edges of a cycle.

## The two-sided example

Take the [word with obstructed horizontal sites](owner_two_sided_example.md), height \(h=101p+1\), and its specified list, with \(p\) a sufficiently large prime congruent to one modulo four. For the local calculation take only the specified columns as \(F\). Every short source vector in (1) has \(0<|r|<p\) and \(p\mid s\), hence \(p\mid v-i\). Thus \(v\) and \(v+r\) have exactly the specified heights of the two source columns. Write \(Y_j\) for the specified height when column \(j\) is specified. The actual color \(\pi(Y_j)\) need not be the reference color.

Assign \(c_j=c_0(Y_j)\) to the specified sites in \(T_x\). For the other sites keep the old colors. Every projection edge satisfies (1). In fact \(y-Y_v\) need not be a multiple of four. To check the equation for **all** projected rows, note that every specified short gap \(r\) is even. Indeed \(|r|\le h^d\), so both endpoints must be in the same copy of the eight specified residues, all of which are even. Thus \(r(v-i)\) is even. Also \(Y_v=u\) and \(Y_{v+r}=u+s\). This proves the equality of assigned colors with the edge sign.

No tilted triple of the old specified sites can force a conflicting bit by the legality proof there. With the proposed double, exclude positions where one of its points forms a tilted triple with two specified points, or both form one with a specified point. The latter exclusions cost \(O(h^{1+o(1)})\) by the vertical diameter count. For the former, all three heights are one modulo \(p\). A tilted right angle requires a repeated column residue, and the two old points cannot form a nonhorizontal leg if their residues coincide. It suffices to avoid all eight specified residues for \(x\), at cost \(O(h)\) since \(p\asymp h\). Thus the forced colors do not interfere with the assigned bits. The estimate for exceptional partner rows above applies here independently of any typicality hypothesis. This proves solvability of the local color test on this sparse instance, despite failure of the fixed-color obstruction test. It makes no assertion that the entire periodic word is in a leading component.


## An additional residue

In the preceding example add the point \((tp+1,a+p)\) for every \(t\), in place of that filler. The new residue has its own fixed interior height, so all the same legality arguments apply. For the pair at offsets zero and one the horizontal change is one, and the vertical change is \(p\). Project from step \(t-k\) to \(t\), giving rows \(a-k,a-k+p\). For \(p\le k<2p\) these are in range and the distance cutoff holds at sufficiently large heights. Both parities of \(k\) give \(\gg h\) distinct ordinary targets with ordinary partners. By (1) these give both signs on a single edge. Thus the signed graph test can fail.

Nevertheless the assignment of the reference colors of the specified heights still works for the local color test. At column \(v\) keep only \(y\equiv Y_v\bmod4\). Every projected shift is exactly \(Y_{v+r}-Y_v\) by the common residue calculation. Hence \(y+s\equiv Y_{v+r}\bmod4\), and removing the exceptional target and partner rows for these boundedly many shifts still leaves \(h/4-O(1)\) choices. The proof on forced colors is unchanged. The [varying-height example](component_residue_signs.md) tests this second method.

The [finite replay](check_projection_colors.py) uses \(p=401,601,1009\) with and without this ninth residue, all gaps through 28, and translations of at least 16 periods. It checks the horizontal coverage, the opposite signs and the simultaneous residue choices directly. Across the six runs there are 11,174,426 projections. The check concerns the local arithmetic. It does not check typicality, the asymptotic thresholds, or the legality of every rectangle of a bi-infinite word.
