# Six-point tests with a near and a distant pin

13 December 2026

In the [thick interval argument](interval_core.md) the large remaining set of individual exceptions for hidden rectangles and six-point comparisons came from a near pin and a distant pin in the rectangle of the tested letter. I give a smaller set for these geometric tests. The idea is to count the possible completions at the **distant** end before estimating how many tested rows they can obstruct.

I use the word pin for a point already supplied. A point that is to be exposed during the current factor is charged its atom. All exceptions in the theorem can be calculated from the supplied list alone.

## Statement

Fix
\[
         \nu=10^{-16},\qquad e=\nu/1000,\qquad
                      \gamma=10^{-11}.
\]
Work in an interval of \(O(h^2)\) columns with any needed fixed-factor margins. Let \(S\) be a list of at most \(h^{1+e}\) points in rows \(1,\ldots,h\), at most one per column, consistent with a legal singleton word there. Set \(M=|S|\). For each target column \(v\), the pins may be any subset of \(S\) off \(v\). In particular there are **no additional pins outside \(S\)** in the deterministic assertion. Unpinned prescriptions cost at most \(3/h\) each. As in [the two-sided estimate](bridge_two_sided.md), charge just once for a completely banned target row and merge repeated prescriptions at a common completion. This is a bound for one expanded factor of the capped load.

**Theorem.** There is a union of intervals of lengths at least \(h\), of total length at most
\[
                          h^{2-\nu+e+o(1)},                    \tag{1}
\]
outside of which the conditional cost for hidden tilted rectangles and six-point comparisons is at most \(h^{-\gamma/3}\). In particular the estimate does not require a pin-free neighborhood of \(v\).

Here is the part proved below that replaces the earlier individual exceptions. In the rectangle of the target \(V=(v,y)\), suppose its two other private points are supplied. Put one pin \(P=(p,b)\) at the near end with \(V\), and the other \(Q=(q,c)\) at the far end with the common corner \(W\). Consider spans above \(h^{2-\gamma}\). There are fewer than \(h^{0.98}\) exceptional columns, outside of which, **at each fixed signed gap \(r=v-p\)**, this part of the six-point cost is \(O(h^{-4\gamma})\), including the charge for the target. The same bound holds for the hidden rectangle when \(W\) is also pinned. There are only \(O(h^\gamma)\) gaps. We can include the \(h\)-neighborhoods of all exceptions in (1).

For the deduction of the full theorem, the [thick exclusions](interval_core.md#basic-exclusions-and-projection-counts) for the other cases are unchanged. In particular the two far pins opposite the target, with \(W\) near, use the [large second scale estimate](interval_core.md#the-large-second-scale-in-the-six-point-estimate). The cases with fewer than two pins in the target rectangle, other than the target, use the local and nonlocal counts in [the two-sided proof](bridge_two_sided.md#one-factor). In that proof the last rich-line exclusion is used for hidden rectangles with three pins and for the six-point case with a near and a far pin. For those two cases up to span \(h^{2-\gamma}\), the occupancy exclusions alone suffice. Indeed at a long span of order \(D\le h^{2-\gamma}\) there are \(O(h^\nu)\) near pins and \(O(h^\nu D/h)\) far pins. A pair and the third column give only divisor counts of target rows. Thus the cost is at most \(h^{-\gamma+2\nu+o(1)}\) after summing the scales. The shorter spans up to \(O(h^{1.02})\) have only \(O(h^{0.044})\) pin pairs. These arguments give the claimed deduction with the new estimate. The proof does not remove exceptions for unrelated owner comparisons just by counting completions.

## Angles with the distant points in a short union of intervals

I first prove the following auxiliary statement. Let \(K\) be a union of intervals of lengths at least \(h\), of total length at most \(h^{1.91}\). Fix \(0<|r|\le h^{2\gamma}\). In either one of the roles
\[
 \begin{array}{ll}
 {\rm A}:&r(q-p)+s(c-b)=0,\\
 {\rm B}:&r(q-p-r)+s(c-b-s)=0 ,
 \end{array}                                                   \tag{2}
\]
count distant \(Q=(q,c)\in S\) with \(q\in K\), \(|q-p|\ge h^{2-2\gamma}\), that have a solution \(s\) with \(b+s\) in the strip. Fewer than \(h^{10\gamma}\) distinct columns \(p\) admit any point \(P=(p,b)\) in the strip having at least \(h^{1-5\gamma}\) such witnesses. The point \(P\) here need not be in \(S\).

Select one such \(P\) per column, assuming there are at least \(h^{10\gamma}\) of them. Take \(k=4\,000\,000\). Some \(k\) distinct selected points have at least \(h^{0.999}\) common witnesses. Indeed the average witness degree on \(S\) is at least \(h^{5\gamma-e}\). By discrete convexity of the binomial coefficient of order \(k\), the average common count over distinct tuples is at least
\[
       (1-o(1))\frac{h^{k(1-5\gamma)}}{M^{k-1}}>h^{0.999}.
\]
The factor \(1-o(1)\) follows from the average degree going to infinity with \(k\) fixed. Write the tuple as \(P_i=(p_i,b_i)\).

In role A the \(b_i\) must be distinct. If two coincide then \(c-b_i\) divides the nonzero integer \(r(p_i-p_j)\), giving \(h^{o(1)}\) choices for \(c\). At fixed \(c\) even one equation confines \(q\) to a progression of step \(|c-b_i|/\gcd(|c-b_i|,|r|)\ge h^{1-2\gamma}\), since the translation has nonzero vertical component at most \(h\) and horizontal component at least \(h^{2-2\gamma}\). The progression has \(O(h^{0.91+2\gamma})\) elements in \(K\), impossible.

### The determinant and the number of surviving points

Use the [modular determinant calculation](bridge_distant_angles.md#common-witnesses-lie-on-an-algebraic-curve), with the following modifications to the parameters. Translate the columns into an interval of size \(O(h^2)\), allowing both signs. With one choice of solutions for each witness, take \(t_i=s_i\) in A and \(t_i=2s_i-c+b_i\) in B. Thus
\[
 \begin{array}{ll}
 {\rm A}:&t_i=r(p_i-q)/(c-b_i),\\
 {\rm B}:&t_i^2=(c-b_i)^2+4r(q-p_i-r).
 \end{array}                                                   \tag{3}
\]
We have \(|t_i|\le3h\). If in B at least half of the witnesses have a zero \(t_i\), the corresponding radicand for some fixed \(i\) already vanishes on \(\gg_k h^{0.999}\) witnesses. Otherwise retain the witnesses with no zero \(t_i\).

Use a prime \(\ell\asymp_k h^{0.003}\) for which a fixed positive fraction of the retained witnesses have all denominators in A or all \(t_i\) in B nonzero modulo \(\ell\). For example take one prime from each of \(4000k\) disjoint dyadic intervals starting at \(h^{0.003}\), and average. Each nonzero integer of magnitude at most \(3h\) loses at most 400 of the primes. Choose a common residue vector of \(c,q,t_1,\ldots,t_k\). There are at most \(2^k\ell^2\) possibilities. We obtain \(\gg_k h^{0.993}\) witnesses.

Here are the details needed for the changed sizes. For \(d=64\) take the same functions as in the determinant proof, namely \(t_i^a t_1^j\) for \(2\le i\le k,\ a\ge1,\ j\ge0,\ a+j\le d\) in A, and \(t_i c^a q^j\) for \(1\le i\le k,\ a,j\ge0,\ a+j<d\) in B. Their independence uses distinct \(b_i\) in A and distinct radicands in B. Indeed the pole at \(c=b_i\) in A distinguishes the highest power of \(t_i\), with \(t_1(b_i,q)\) nonconstant. In B the irreducible radicands are nonassociate since the \(p_i\) are distinct and the coefficient of \(q\) is common, so their square roots have independent sign changes over the rational function field. Let \(N\) be the number of functions. Then \(N\ge (k-1)d(d+1)/2\). Each \(N\)-row minor has absolute value \(O_{k,d}(h^{2dN})\). The expansion in the two local variables \(c,q\) at a chosen witness, with the selected roots simple in B, gives divisibility by \(\ell^{E_*}\) with
\[
        E_*\ge(2\sqrt2/3) N^{3/2}-2N,\qquad 0.003 E_*>2dN.
\]
The divisibility follows by expanding each column modulo an arbitrarily high power of \(\ell\). Distinct monomials are necessary in each nonzero determinant term, and the increments are multiples of \(\ell\). Thus all minors vanish. As in that proof, clearing denominators or taking the product over sign conjugates yields a nonzero polynomial \(H(c,q)\) of bounded degree vanishing on the selected witnesses. The earlier zero-root case gives the same conclusion. In both cases there are \(\gg_k h^{0.993}\) witnesses on this curve.

### The interval restriction

For each \(i\), eliminate \(q\) in \(H\) using (3). This gives a nonzero bounded-degree polynomial in \(c,t_i\), since the substitution is nonconstant in \(t_i\) over the field of rational functions in \(c\). The map from a witness to \((c,t_i)\) is injective. The [elementary convex arc bound](bridge_distant_angles.md#the-two-parabolas) gives \(O_k(h^{2/3})\) lattice points off the line components in the square of side \(O(h)\).

A vertical component of fixed \(c\) in A costs \(O(h^{0.91+2\gamma})\) witnesses by the progression count above. In B, for fixed \(c\) we have
\[
                 q=p_i+r+\frac{t_i^2-(c-b_i)^2}{4r}.
\]
There are \(O(h^{0.98})\) choices with \(|t_i|\le h^{0.98}\). On each branch outside this range the absolute derivative is at least \(h^{0.97}\). Its integer arguments with value in \(K\) number \(O(h^{1.91-0.97}+h^{0.91})\), by summing length divided by derivative plus one over the disjoint intervals of \(K\). This also excludes the vertical components in B.

Pigeonholing among the remaining boundedly many line choices gives affine functions \(t_i=A_i c+B_i\) simultaneously on \(\gg_k h^{0.993}\) witnesses. All these \(c\)'s are distinct. Substitution gives a common quadratic polynomial, allowing smaller degree,
\[
                            q=F(c)=a c^2+u c+w.
\]
The identities agree as polynomials since there are more than two \(c\)'s. In A we have \(p_i=F(b_i)\). In B, writing \(D_*=1+4ra\), comparison of coefficients gives, when \(D_*\ne0\),
\[
                p_i=w-r+\frac{b_i^2-(2ru-b_i)^2/D_*}{4r}.    \tag{4}
\]

If \(|a|\ge h^{-0.02}\), the number of integer \(c\) with \(|F'(c)|<h^{0.96}\) is \(O(h^{0.98})\). Otherwise \(D_*=1+o(1)\) and we must have \(|u|>h^{0.99}\). Indeed if \(|u|\le h^{0.99}\), then \(|q-w|=O(h^{1.99})\) and in both cases
\[
          |p_i-w|\ll |r|+|a|h^2+|u|h+|r|u^2
                                          \ll h^{1.99+2\gamma}.
\]
This uses (4) in B and contradicts the required distance. So in the small-\(|a|\) case the derivative exceeds \(h^{0.96}\) in magnitude throughout the range. In either case there are at most two remaining branches with \(|F'|\ge h^{0.96}\), contributing \(O(h^{1.91-0.96}+h^{0.91})\) integer arguments mapping into \(K\). This contradicts \(\gg_k h^{0.993}\) witnesses, proving the auxiliary statement.

## Counting possible completions

For the rest of the proof take \(K\) to cover every abscissa \(q\) with more than \(h^{0.475}\) points of \(S\) within \(10h^{11/8}\). We may choose \(K\) of total length \(O(Mh^{11/8-0.475})\le h^{1.91}\), by marking whole bins of length \(h^{11/8}\) whose fixed enlargements have too many points. Such enlargements have bounded overlap.

Fix \(r\) as in (2) and take a column \(q\notin K\) of a point \(Q\in S\). Consider the points \(W\) in the strip at horizontal coordinate \(q+r\) or \(q-r\). At most \(2Mh\) distinct points arise over all these \(Q\). Let \(A_i(W)\) be the sum over tilted rectangles through \(W\) with \(i\) of the remaining corners designated as supplied points of \(S\), using weight \((3/h)^{3-i}\). This upper bound permits choosing the other corners as arbitrary points even when their columns are represented in \(S\). Write \(A(W)=\sum_{i=0}^3 A_i(W)\). I claim
\[
                           \sum_W A(W)\le h^{1.96}.             \tag{5}
\]
All estimates below allow \(h^{o(1)}\) factors from divisors, scales and bounded role counts.

At one point there are \(h^{2+o(1)}\) tilted rectangles by choosing vertical leg changes and factoring their product. At two distinct points the count is \(O(h^{1+o(1)})\), by perpendicular translation for a side and the sum of two squares bound for a diagonal. If the horizontal difference is at least \(D\ge h\), this improves to \(O((1+h^2/D)h^{o(1)})\), since a primitive perpendicular step has vertical component at least \(D/h\) for a side. The \(A_0\) sum thus costs \(h^{1+e+o(1)}\).

For \(A_1\), each \(W\) has at most \(h^{0.475}\) possible supplied points within \(2h^{11/8}\), since \(q\notin K\). Others have the improved two-point bound. The cost at \(W\) is at most
\[
           \left(h^{0.475} h + M h^{5/8}\right)h^{-2+o(1)}.
\]
Multiplying by \(2Mh\) is sufficient.

For \(A_2,A_3\) first take rectangles of horizontal span less than \(h^{11/8}\). For a supplied point in such a rectangle, at most \(h^{0.475}\) possible other supplied points lie within the span distance from it, by the same bound at \(q\). More precisely, if the point belongs to any such contributing rectangle, one corresponding \(q\) suffices to bound its entire \(h^{11/8}\)-neighborhood. Thus there are at most \(M h^{0.475}\) ordered pairs and \(M h^{0.95}\) ordered triples. Each pair costs at most \(h^{1+o(1)}\) shapes times \(3/h\), and three corners give boundedly many rectangles.

At larger spans use dyadic \([D,2D)\), and put \(J=C h^2/D\) with a sufficiently large absolute \(C\). One horizontal leg change has magnitude at least \(D/2\), the other at most \(J\), by perpendicularity. For two supplied points on opposite ends of the long leg, meaning one in each of the two end groups, the two-point count is \(O(J h^{o(1)})\), since the horizontal difference is at least \(D/2-J\). Their total cost is \(O(M^2 J h^{-1+o(1)})\). On the same end there are \(O(MJ)\) possible pairs and each costs \(h^{o(1)}\) after the charge. Here \(J=O(h^{5/8})\).

It remains to count the three supplied points at these large spans. Each such triple consists of a turn with a long and a short outgoing leg. For a line \(\ell\) of the long leg write \(m_\ell=|S\cap\ell|\), and let \(w_\ell\) count the directed short legs from its points, perpendicular to \(\ell\) and with horizontal change at most \(J\) in magnitude. Require both endpoints in \(S\). We can restrict to the finitely many lines that contain a possible long leg. Then
\[
                   \sum_\ell w_\ell=O(MJ),\qquad w_\ell=O(J).
\]
Indeed the first count follows by specifying the two points of a short leg. They determine the line at its initial point. For the second count its signed horizontal change fixes the vector on a given line. Two copies of the same vector from distinct points on this line would give a hidden rectangle in \(S\).

There are at most \(\sum_\ell w_\ell m_\ell\) triples. This sum is at most \(O(J)\) times the sum of the largest \(O(M)\) incidences \(m_\ell\), by the two bounds on the weights. The Szemerédi–Trotter theorem gives \(O(M^{4/3}+M)\) for this latter sum. Consequently there are at most
\[
                         O(J(M^{4/3}+M))
                            \ll h^{47/24+4e/3}
\]
triples per scale. The exponent \(47/24\) is strictly less than \(1.96\). This finishes (5).

## The exceptional columns

At the spans in the statement the near pair \(V,P\) and the far pair \(Q,W\) have the same horizontal gap up to sign, of magnitude \(O(h^\gamma)\). Also \(|q-p|\ge h^{2-2\gamma}\) for large \(h\). Put \(s=y-b\). In role A the point \(P\) is adjacent to \(Q\), so \(W=Q+(r,s)\) and the first equation of (2) holds. In role B the point \(V\) is adjacent to \(Q\), so \(W=Q-(r,s)\) and the second equation holds. These are all the possible arrangements.

Fix the role and \(r\). For \(q\in K\) exclude the target columns \(p+r\) given by the auxiliary statement. At a remaining target the near pin \(P\in S\) is determined by \(v,r\), if it exists. There are fewer than \(h^{1-5\gamma}\) distant witnesses of this kind. Each gives at most two target rows by (2). Drop the condition on the first rectangle altogether and use the cap, charging \(3/h\) per distinct row. This costs \(O(h^{-5\gamma})\).

For \(q\notin K\), call a possible \(W\) heavy if \(W\in S\) or \(A(W)\ge h^{-0.001}\). There are \(O(h^{1.961})\) such points by (5). At a fixed gap and role each such \(W\) fixes \(Q\), since its abscissa is fixed and there is at most one point of \(S\) there. A nonzero tilted vector \(W-Q\) now gives a line for \(P\). It is the perpendicular through \(Q\) in A and through \(W\) in B. Merge coincident lines. At fixed \(v,r,P\), distinct rows \(y\) require distinct directions since \(s=y-b\) and \(r\) is fixed. Thus, with \(N=O(h^{1.961})\) lines and \(R=h^{1-5\gamma}\), the rich-point form of Szemerédi–Trotter bounds the number of points \(P\) giving \(R\) or more distinct rows by
\[
                       O(N/R+N^2/R^3)\ll h^{0.962}.
\]
Exclude the target column \(p+r\) for each such point. On the remainder the cap again gives cost \(O(h^{-5\gamma})\). For a hidden rectangle with every point except \(V\) supplied, these two counts already suffice, since then \(W\in S\).

In the six-point case there remain the nonheavy \(W\) with \(q\notin K\). At a given \(v,r,P\) there are at most \(M\) choices of \(Q\) and two target rows per choice. For each one use the sum of the first-rectangle weights at \(W\). The cost is at most
\[
                           O(M h^{-1-0.001}).
\]
This last estimate is a sum over expansions with the currently supplied list. The two other counts used the cap before expanding the first rectangle. Splitting the cap this way is valid by subadditivity, and the heavy list is computed before exposing any new letters. Allowing all of \(S\) in (5) includes every compatible choice of a subset of pins.

The cost at a fixed gap is therefore \(O(h^{-4\gamma})\). Over all roles and gaps the number of individual exceptions is \(O(h^\gamma(h^{10\gamma}+h^{0.962}))<h^{0.98}\). Their neighborhoods of radius \(h\) fit (1), as claimed.

### A related owner estimate

In the same near and far arrangement, suppose instead that \(W\) is the missing point of an owner triangle. Assume that, for \(q\notin K\), any owner conflict in the family being counted must have \(W_y\) in a specified set of \(h^{o(1)}\) rows. Then the same exception and cost bounds hold for this family, after adding a further set of fewer than \(h^{0.98}\) individual columns. The hypothesis is automatic, for example, if an ordinary \(W_y\) passes the color test by the quadratic identity. It is not automatic for arbitrary fixed actual colors.

Indeed the \(q\in K\) proof did not use the first rectangle. For \(q\notin K\), fix \(W_y=z\) and \(r\), and write (2) as a curve for \(Q\) in coordinates \(c,q\):
\[
  {\rm A}:\quad q=p-(z-c)(c-b)/r,\qquad
  {\rm B}:\quad q=p+r-(c-z)(z-b)/r .
\]
Within a fixed role, curves from distinct target columns take distinct values at \(c=z\). Thus they have at most two common points. If \(t\) targets receive at least \(R=h^{1-5\gamma}\) witnesses each, take exactly \(\lceil R\rceil\) per target. Cauchy's inequality on their multiplicities gives
\[
                t^2\lceil R\rceil^2\le M(t\lceil R\rceil+2t^2).
\]
Hence \(t=O(M/R)\). Exclude these columns, sum over the allowed \(z\)'s and gaps, and use \(3/h\) per target row as before.

## Using the estimate in a moment

The absence of arbitrary extra pins in the theorem matters. Here is one way to use the deterministic assertion without adding any. This observation applies to a **fixed separated list of candidate targets**. It need not give a single exceptional set of the form (1) valid on actual words for all targets.

In a block of length \(O(h^2)\), take \(0<\sigma,\tau<e/10\) and a list of targets at mutual distance at least \(h^{1-\sigma}\). There are \(O(h^{1+\sigma})\) of them. Under an independent product with atom bounds \(3/h\), keep legality and any required record agreement inside the expectation. Consider a nonnegative load \(Z_v\) whose conditional one-factor expansion obeys the theorem for every supplied prefix and prescribes at most five new original letters on each branch. In particular one can take the capped load for hidden rectangles and six-point comparisons with all other black letters original. If considering a choice of kept and free roles, the one-factor bound must hold pointwise for the union actually used. No probabilities are conditioned on the complete word being legal.

The probability of the joint event with at least \(h^{1-\tau}\) targets having \(Z_v>h^{-\gamma/6}\) is at most \(\exp(-\Omega(h^{1+e}\log h))\). To see this, at each prefix recompute (1). A union of intervals of length at least \(h\) and total length as in (1) covers only
\[
                     O(h^{1-\nu+e+\sigma+o(1)})
                           =o(h^{1-\tau})
\]
of the listed targets by spacing. Therefore one can multiply the event indicator at that prefix by
\[
               2h^{-1+\tau+\gamma/6}
                        \sum_{v\ {\rm listed,\ not\ excluded}} Z_v
\]
and only increase it. Upon expansion the sum of multipliers is \(O(h^{\sigma+\tau-\gamma/6})\), a negative fixed power. This uses **one** factor before recomputing the exceptions. At most five newly prescribed original letters are added to the list. Iterate \(\lfloor h^{1+e}/5\rfloor\) times, dropping incompatible branches and keeping the event indicator until the last estimate. The product law charges only newly specified letters. Even a union over all such separated lists costs \(\exp(O(h^{1+\sigma}\log h))\), smaller than the saving.

This last argument does not cover an unrestricted maximum over individual targets. It also does not give the same power of \(h\) for the mixed or owner tests, which need their own conditional bounds.
