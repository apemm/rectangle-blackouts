# Sparse exceptions for six-point tests over the whole future

12 December 2026

I extend [the six-point estimate near a cut](bridge_six_near.md) to most of the remaining future positions. This note uses the same legal-word requirement, capped loads on distinct future prescriptions, and independent sample. In particular it uses only the past at each cut when defining the loads. The exceptional *positions* here may depend on the cut.

**Theorem.** Fix \(\eta>0\). Except for a joint probability of at most \(\exp(-n h^{-1+0.0001})\), a legal word has fewer than \(nh^{-0.0002}\) eligible cuts of the following kind. At such a cut \(x\), either a column in \([x,x+h^{0.77}]\) has \(Z'_{xv}>\eta\), or more than \(h^{0.03}\) future columns have \(Z'_{xv}>\eta\).

This does not permit simply ignoring those columns. Some of the tests may involve two nearby future points and earlier pairs of points far from them. A bridge would still have to satisfy those tests.

## The choice of a column in the moment

The proof allows an exceptional set of future positions at every stage, depending only on the old pins \(S\) and on \(x\). I show that it has at most \(h^{0.03}\) elements, all beyond \(x+h^{0.77}\). Every \(v\) outside it has the usual one-factor estimate, uniformly even after adding the bounded list of fresh pins in that moment. The set need not be the same after the next choice of cut. On the exceptional event in the theorem, at least \(nh^{-0.0002}/2\) available cuts have some heavy column outside their respective sets, irrespective of \(S\). In the moving cut iteration sum over just those eligible columns outside the current sets, using all columns within the span of a crossing test. The span is at most \(4h^2\), so the extra constant in the union bound does not matter.

I use \(A_i(W)\), \(K\), \(M\), \(J\), \(\alpha,\beta\) and the convention of suppressing \(h^{o(1)}\) factors from the preceding proof. A pin is always a past point, even at a column tested far into the future. In applying the line estimates I count distinct line-shift pairs as before.

## Adjustments to the available cuts

Increase \(0.75\) to \(0.77\) in the horizon, the smaller neighborhood in (3), and the corresponding cut exclusions. In the weighted line bound with \(p=0.62\), the larger exponent is now \(-0.08\). In the fixed-gap bound with \(q=0.33\), the larger exponent is now at most \(-0.008\). Both suffice. Since \(1-0.27<0.77\), the argument for the stronger estimate (3) is unchanged. This proves the near-column assertion.

Add the following two fixed-gap exclusions for the second rectangle with a far pinned pair at scale \(D=h^{1+\beta}\). For its near endpoint \(W\) within \(O(h^d)\) of the cut, require fewer than \(h^q\) old-pair lines through \(W\) at each fixed nonzero signed gap up to \(J\). Use
\[
     (d,q,\beta_{\min})=(1.02,0.60,0.45),\qquad
                         (0.98,0.505,0.49).
\]
As in the near proof, the fractions of cuts lost have exponents at most \(d-\beta_{\min}+0.002-q\) and \(d+0.004-3q\), both at most \(-0.013\). Fresh far pins still give only boundedly many choices per gap. Thus these exclusions are affordable.

## A distant column

Take \(v>x+h^{0.77}\). All the bounds for \(W\) local in the preceding proof still apply except for its use of (3) and the smaller fixed-gap neighborhood in the case of two far pins on the second rectangle. In particular (2) holds unchanged. For a short second rectangle with a pinned point, the cut and \(v\) necessarily lie within its span, so the short-range counts with local \(W\) are still valid.

If \(W\) is nonlocal and lies at the opposite end of a long second rectangle from \(v\), the nonlocal proof there applies verbatim. That proof used only the large separation \(|W_x-v|\asymp D\), the fact that any pinned near partner of \(v\) must be fresh, and the total occupancy \(K\) within the span of a crossing test.

The additional possibility is that \(W\) is nonlocal but close to \(v\), either on a short second rectangle or at the same end of a long one. Then \(W\) lies strictly in the future at distance exceeding \(C h^{1.02}\) from the cut. A first rectangle with any pin has to be long and all its pins are at the opposite end from \(W\). Consequently \(A_3=0\), \(A_1\ll h^{-0.998}\) and \(\sum_{W_y} A_2(W)\ll h^{0.002}\) at fixed \(W_x\) by the \(M J\) counts of (2). Its relevant pins are within \(O(D')\) of the cut at first scale \(D'\), because one of them is in the past and \(W\) is in the future. For zero second pins use the local sum over second shapes with these bounds in place of (2). With one second pin the span must be long, the pin far, and the \(M J\) bound for the number of second rectangles applies unchanged.

It remains to consider two pinned far points of the second rectangle with \(W\) near \(v\), including local \(W\). For \(\beta<0.45\) the previous \(M^2\) argument suffices. For \(\beta\ge0.45\) we have
\[
               |W_x-v|\ll h^{0.55},\qquad
               W_x-x\ge \tfrac12 h^{0.77}.
\]
At most \(O(M\min(J,M))\ll h^{1.004}\) far pairs are possible. With the column \(v\) known, each fixes the rectangle up to roles. The other leg has known horizontal displacement and perpendicularity fixes its vertical displacement. The second rectangle costs \(h^{-1}\) in the expansion.

### Zero, one or three first pins

The bounds on \(A_0,A_1\) already suffice. For a short first rectangle, the number of possible \(W\) for \(A_3\) is at most \(O(h^{0.066})\), and all are local. Apply the new \(q=0.60\) exclusion to count target rows per \(W\), using the first merging rule.

With three first pins on a long first rectangle, its close partner of \(W\) must be in the past. Since \(W_x-x\gg h^{0.77}\), this forces \(\alpha\le0.23+o(1)\). Also \(W_x-x\ll h^{0.98}\), and the close partner must be fresh. Thus the total number of possible such \(W\) is \(O(k M_{D'}^2)\ll h^{0.464}\), with \(D'\) the first scale. For \(\beta\ge0.49\) the \(q=0.505\) exclusion gives at most \(O(h^{0.505})\) target heights per \(W\). Below \(0.49\) the elementary fixed-gap count \(O(M)\ll h^{0.492}\) suffices. The result after paying \(h^{-1}\) is \(O(h^{-0.031})\).

### Two first pins

For a short first rectangle use \(A_2\ll h^{0.044-1}\). If a long one has a close pin, the same restriction \(\alpha\le0.23+o(1)\) applies and the bound \(A_2\ll k M_{D'} h^{-1}\) suffices. Thus both first pins can be assumed far from \(W\).

Fix a first scale. At any \(W\), all such first pairs giving the same shift from \(W\) to the remaining private point prescribe an identical letter there. Count each shift only once. This is valid even if this last point is an unpinned past point, because its matching indicator is the same. For the current fixed pins and fixed roles the repeated witnesses prescribe exactly the same remaining letters. Dropping incompatibilities between first and second pairs after merging gives an upper bound.

If a first far pin is fresh, the number of choices is \(O(k\min(M_{D'},J'))\ll h^{0.502}\), where \(J'\) is the short gap bound for the first scale. For old first pairs let \(T(W)\) count distinct line-shift pairs through \(W\) using the old pins at this scale within \(O(D')\) of the cut. These pairs are the same objects as in (1) of the preceding note. We have at most \(N\ll h^{1.004}\) line-shift pairs in the plane and multiplicity at most \(\lambda\ll h^{0.502}\) on one line.

Call a point rich if \(T(W)\ge h^{0.99}\). For the nonrich points the cost is
\[
                       O(h^{1.004+0.99-2})=O(h^{-0.006}).
\]
Here \(h^{1.004}\) bounds the total number of second pairs, each giving one \(W\) up to roles, and each configuration has one unpinned point on either rectangle.

For the rich points the weighted incidence bound (1) gives
\[
        \#\{W\text{ rich}\}\ll h^{0.014},\qquad
        \sum_{W\text{ rich}} T(W)\ll h^{1.004}.
\]
Indeed use \(O(N/R+N^2\lambda/R^3)\) up to \(h^{o(1)}\) for \(T(W)\ge R\), with \(R\ge h^{0.99}\), and sum dyadic bands after multiplying by \(2R\). Since \(v\) is fixed, at each \(W\) the second gap is fixed and there are only \(O(M)\) second pairs. For \(\beta\le0.986\) this costs at most
\[
                       O(h^{1.004+0.988-2})=O(h^{-0.008}).
\]
For larger \(\beta\), any such \(v\) lies within \(O(h^{0.014})\) columns of a rich point. Declare all columns beyond the near horizon at those distances exceptional. The union over first scales and all relevant second scales has size at most \(h^{0.028+o(1)}<h^{0.03}\). Its definition uses only \(x,S\).

The remaining costs are \(O(h^{-0.006+o(1)})\) or smaller for this last case. Together with the previous estimates this gives \(h^{-0.003}\) per expanded factor for every nonexceptional column. The iteration described at the start proves the theorem.
