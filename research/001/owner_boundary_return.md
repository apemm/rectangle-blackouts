# The component of the 17-offset example contains the constant word

13 December 2026

The periodic word in [the example admitting every label](owner_all_returns.md) belongs to the component of the constant row-one word. In particular this component has period one. This gives a stronger conclusion about that example. It does not prove that a component of maximum rate contains the constant word.

I give paths in both directions. There is a small asymmetry. For the path back, time reversal changes the sign of the slope at offset zero. I use the upper end of the strip to reverse the height slope as well. Both paths then use the same computation on 43 residues.

## Notation and plan

Keep the notation of [the example](owner_all_returns.md#the-17-offsets). In columns \(tp+c\) write \(n\) for the index of row \(Y(n)=1+pn\), where \(0\le n\le N\), \(N=4A+1,\ A=10^{12}\), and \(p\) is a sufficiently large prime, in particular \(p>100N^2\). The offsets satisfy \(|c|<p/2\). The lattice color is \(n\bmod2\). The words below have a singleton at every column and use the full graph of remote owners. We check the [relative obstructions](segment_width.md#relative-obstructions).

Write \(P\) for the given periodic word and \(P^r\) for its reflection in the column coordinate, \(P^r(x)=P(-x)\). Start with either word. The base at offset zero has index
\[
             n(t)=A+2[\sigma 3t]_{43},
             \qquad \sigma=1\text{ for }P,\quad -1\text{ for }P^r .
\]
The 18 other special offsets have constant indices \(n_c\) within \(2\cdot10^8\) of \(A\), all distinct, outside \([A-86,A+84]\). Their offsets have magnitude at most 78. Reflection changes the signs of the offsets. Every other offset uses only the extremes, of indices \(0,N\).

I call the offsets with \(0<|c|\le N^2+82\) that are currently background the guards. They start at zero. Except when switching one guard, we give each guard a fixed extreme index for the whole local check. Farther offsets may use arbitrary extremes.

Here are the operations, always separated by more than \(10L\) columns, where \(L=2(1+\lfloor(h-1)^2/4\rfloor)\). We can wait as many groups of \(p\) columns as needed. All operations are steps at group boundaries, so every window of span at most \(L\) sees at most one of them. Each check below is on the bi-infinite word with just the indicated change and the relevant profiles extended to both sides. This suffices since every local obstruction has span at most \(L\). The remote owner tests use the same graph throughout.

1. Move the base by single steps among
\[
             n_l(t)=A+2l+2[\sigma 3t-l]_{43}.
\]
While constant offsets are present use \(-42\le l\le0\). These moves let us change individual guards.
2. Remove a constant special offset by changing it to one of the two extremes. Prepare its guards first. Repeat until just the base remains.
3. Move the base toward an end of the strip and pass from the varying base to a constant, with an explicit check at this last change. For the upper end a further step brings the constant to zero.

With just extremes left we may put all columns at row one. Indeed two extremes alone permit no vertical alternative or tilted triple with a fourth point in the strip. In a mixed comparison the vertical changes would have equal parity, so both chords would be horizontal or both would traverse the whole strip. The latter have equal midpoint height and cannot satisfy perpendicularity with distinct midpoints. This argument uses that \(Np\) is odd.

The two paths thus go from \(P\) and \(P^r\) to the constant word. Reflect the second path to go from the constant word to \(P\). All the changes are finite in number at fixed \(h\), and a long unchanged tail realizes every phase of the periodic word. Hence the two periodic orbits communicate. The constant word gives a loop of length one.

## Checks used at every step

Here are the reductions that allow separate checks on the offsets. An active offset carries interior indices, possibly changing to an extreme at a step. On each such offset the parity is fixed. An offset carrying only extremes is treated as background, even if it is changing guards.

**Vertical alternatives.** A chord meeting an extreme cannot have a vertical alternative in the strip. Interior indices at distinct offsets are disjoint in each window. For two such offsets an integral chord length \(\ell\le Np\) at horizontal distance \(k\) would require \(p^2\mid(\ell-k)(\ell+k)\). Both factors are positive and smaller than \(p^2\), and at most one is divisible by \(p\). At one active offset divide by \(p\). The normalized horizontal span is even by the midpoint condition and the vertical change is even by parity. Any integral length before division must be \(p\) times an even integer. Its vertical alternative therefore has lattice endpoints of equal color.

**Mixed comparisons.** For private side \(U=B'-A'\), private diameter \(V=D'-C'\), put \(J=C'+D'-A'-B'\). We must preclude
\[
             |U|=|V|,\qquad U\cdot J=0,\qquad
             J\in(2\mathbb Z)^2\setminus\{0\},\qquad V\ne\pm U.       \tag{1}
\]
Both horizontal changes are nonzero. If \(p\mid U_x\), also \(p\mid V_x\). For unequal vertical magnitudes,
\[
      0<|(U_x/p)^2-(V_x/p)^2|\le N^2
\]
implies \(0<|U_x/p|\le N^2<p\). Thus \(p\mid J_x\) by perpendicularity, putting both chords at the same offset. For equal nonzero vertical magnitudes at two different offsets, the only possible common magnitude is the full height \(Np\). Indeed, among active offsets the only time two offsets vary together is the removal of a constant while the base is periodic. The base differences then have magnitude at most 84 in index units, whereas the change at the other offset has magnitude greater than \(A/2\). Full-height chords give \(J_y=0\), hence \(J_x=0\), and two horizontal chords are parallel. It remains to check (1) within a single active offset.

For \(p\nmid U_x\) orient \(V\) so \(p^2\mid U_x-V_x\) by equality of norms. Also \(p^2\mid J_x\) by perpendicularity. Thus \(A',C'\) are at one offset, \(B',D'\) at another. Equal vertical magnitudes require \(U_x=V_x,\ V_y=-U_y\ne0\). The sums of the two indices on the two offsets must then agree. This is impossible for the following reasons.

* Two ordinary active offsets have disjoint intervals of interior indices. A sum from an interior pair is even, strictly between 0 and \(2N\), while a background sum is \(0,N\) or \(2N\).
* During a removal from index \(n_c\) to \(E\in\{0,N\}\), a sum \(n_c+E\) is near \(A\) or \(5A\), whereas other interior sums are near \(2A\). Here the respective errors are at most \(2\cdot10^8\) and \(4\cdot10^8\). The final removal of the base to zero has no other active offset. A sum of one interior and one extreme on the same offset is never \(0,N\) or \(2N\).
* If both sums use only extremes, nonhorizontal chords of equal magnitude traverse the strip and are excluded as above.

For unequal vertical magnitudes,
\[
            0<|(U_x-V_x)(U_x+V_x)|\le N^2p^2 .
\]
Thus \(|U_x+V_x|\le N^2,\ |U_x|\ge(p^2-N^2)/2\) and \(|J_x|\le2N^2p^2/|U_x|<p^2\). Hence \(J_x=0,\ U_y=0\). The equal height across two offsets must be an extreme \(E\). Unless one of these offsets is in a step between interior and extreme, \(V\) would traverse the strip, impossible by parity. We deal with the step case below.

**Tilted triples.** A nonaxial leg traversing the strip cannot have a fourth point in the strip. At the turn the product of horizontal changes is divisible by \(p^2\), so either all points have the same offset or one leg has horizontal change divisible by \(p^2\) and the other has horizontal magnitude at most \(N^2\). In the latter case the long leg is on an active offset \(c\). Write the three columns, starting at the turn, as
\[
                       tp+c,\quad t'p+c,\quad tp+f.
\]
The short offset \(f\ne c\) has \(|f|\le N^2+82\). Put \(\Delta=n_c(t')-n_c(t)\ne0\). The equations are
\[
       (t'-t)(f-c)=-p\Delta(n_f(t)-n_c(t)),\qquad
       \text{fourth index at }t'p+f=n_f(t)+\Delta .              \tag{2}
\]

For now take \(f\) of fixed parity, as is always the case except for the one guard being switched. The fourth index has the color of the singleton at its column. It cannot be black since \(\Delta\) is a nonzero difference at \(c\), disjoint in magnitude from the possible differences at \(f\). If two triples give the same fourth point, \(t'\) and \(f\) are known. Different long offsets would have to be the two varying active offsets, with \(f\) then constant. Their nonzero differences have different magnitudes. With one long offset \(c\), two choices of turn would require the difference between two values of \(n_c(t)\) to equal a difference at \(f\). Hence both indices at the turn and its short neighbor are fixed, and (2) determines \(t\).

A fourth point from an internal triple at one offset cannot coincide with one from (2). Whenever internal triples are possible, only the base varies among active offsets. Thus the fourth point in (2) lies away from the base. During removal of a constant with a periodic base there are no internal triples, as checked below. The checks on triples include whiteness and uniqueness, so cover hidden rectangles, one-corner tests against axis owners and two tilted rectangles sharing one corner. The same-role two-corner tests would give a hidden rectangle. This leaves only (1) and the vertical tests already described.

## Sweeps and guards

On a fixed profile \(n_l\) the normalized points of the base satisfy \(n_l(t)\equiv A+6\sigma t\bmod43\). On one offset, a nonhorizontal chord has horizontal change nonzero modulo 43 since the profile is periodic. Thus two such legs cannot be perpendicular, by \(1+6^2=37\not\equiv0\). For a mixed comparison on this offset, the vectors \(U,V,J\) after division by \(p\) are multiples of \((1,6\sigma)\) modulo 43. Equal norms give equal horizontal changes up to orientation modulo 43. They cannot both be zero modulo 43, as that would give parallel horizontal chords. Perpendicularity then forces \(J=0\) modulo 43 in the normalized coordinates. The corresponding endpoints have the same classes and so the same heights. This gives \(J_y=0\) exactly, which is impossible in (1).

A change between adjacent \(l\)'s is the [period-43 switch](owner_offset_switch.md), after a translation and, for \(\sigma=-1\), time reflection. Indeed only the class \(\sigma 3t\equiv l-1\) changes in passing from \(l\) to \(l-1\), by 86 in index units. Subtract \(A+2(l-1)\) from both profiles and center time on that class. The switch proof gives all internal checks, including even fourth indices, unchanged by this even vertical translation. If a fourth index goes outside the strip there is no test. Thus we may sweep as long as all indices of the two adjacent profiles remain interior and avoid the ranges at other active offsets.

To switch a guard \(f\), use a fixed profile while switching and keep all other active offsets constant apart from the periodic base. In (2) the only possible long offset is 0. Let \(E\in\{0,N\}\) be the guard value at the turn time. For a fourth index in the strip, \(\Delta>0\) if \(E=0\), and \(\Delta<0\) if \(E=N\). In either case \(t'-t\) has the sign of \(f\). A problem can therefore occur only for the **old** value of \(E\) if \(f>0\) and the **new** value if \(f<0\). Further,
\[
                      f\equiv-6\sigma p(E-n_l(t))\pmod{43}
\]
by (2), since \(t'-t\not\equiv0\bmod43\). This prescribes a single residue for \(n_l(t)\). In the 43 profiles with \(-42\le l\le0\), the maxima run through all residues and the minima do too. For \(E=0\) make the prescribed residue the maximum, and for \(E=N\) make it the minimum. Then \(\Delta\) cannot have the required sign. Thus no triple crosses the change with its short neighbor on this guard. Triples that do not cross it obey the earlier checks, since their guard value is the value at the fourth column. This proves the guard operation. We can return to \(l=0\) after each such operation.

## Removing constants

With the base periodic, take one constant offset \(c\ne0\) of index \(n_c\). Change it at one group boundary to \(E=0\) if \(n_c\) is even and \(E=N\) otherwise. Prepare the guards within distance \(N^2\) of \(c\) as follows. For \(E=0\) put high guards to the left of \(c\) and low guards to its right, and reverse these choices for \(E=N\). The remaining active offsets retain their values.

At the changing offset itself the two levels form a chain, after reflection if needed. A chain has no tilted triple or mixed comparison by the [coordinatewise order argument](owner_lift_double.md#the-local-comparisons). All other internal comparisons have already been checked. Formula (2) applies, including when \(f\) is the changing offset, since its parity is fixed.

The remaining issue is the horizontal side \(U\) found in the unequal-magnitudes case between two offsets. One of its points must be on offset \(c\) after the change. The corresponding endpoint of \(V\) must be on \(c\) before the change. Indeed, if both indices on \(c\) were extreme the other chord would either be horizontal or traverse the strip. The other offset has the extreme \(E\) on \(U\) and also on \(V\) by parity of the vertical changes. Translate the earlier column on \(c\) to 0 and orient the chords so that \(C'\) is there. Write \(d\) for the column of \(D'\), and \(t,d-t\) for the columns of \(A',B'\), using \(J_x=0\). Then \(t>0,\ p^2\mid t\), and
\[
                    4t(t-d)=p^2(n_c-E)^2 .
\]
Hence \(0<t-d\le N^2/4\). The point \(B'\) would have to be on a guard to the left of \(c\), where its index cannot be \(E\). This contradiction finishes the removal. We may now treat \(c\) as a guard, and repeat until only the base remains.

## The end of each path

Prepare high guards at negative offsets and low guards at positive ones before the last downward sweep for \(P\). With just the base active, sweep to minimum index 38, hence maximum 122. Choose an integer group \(T\) with \(A+6T\equiv0\bmod43\) for the last step to the constant zero. We may wait to realize this congruence. In time \(t\) measured relative to \(T\), the index at the base becomes
\[
          n(t)=\begin{cases}
             2i(t),&t<0,\quad 19\le i(t)\le61,\quad i(t)\equiv3t\bmod43,\\
             0,&t\ge0 .
          \end{cases}                                            \tag{3}
\]
The same horizontal-side calculation just made applies with \(c=0\) and \(n_c\) the actual earlier index. The remaining checks outside this offset apply as well, since it is the only varying active offset, its parity is fixed, and the guards do not change.

For \(P^r\), instead sweep upward to maximum index \(N-39\), hence minimum \(N-123\). Change to constant \(N-1\) at a group \(T\) satisfying \(N-1-A+6T\equiv0\bmod43\). The single-offset picture after reflecting the index by \(n\mapsto N-1-n\) is exactly (3). The reflected strip allows indices down to \(-1\), which we include in the check. In the physical strip the entire upper step is at even interior indices, so the background checks and (2) apply directly. Once the base is constant, prepare high guards to its left and low ones to its right. With no varying active offset there is no tilted triple at a guard change and the mixed calculation for an interior constant is unchanged. Remove \(N-1\) to 0 as for a constant above. In this case there is no other active offset, so the only sum to compare with \(N-1+0\) is a background sum, and they differ.

## Checking (3)

Here we divide coordinates by \(p\) on the base and work in \((t,n)\), allowing indices down to \(-1\) for the reflected case. It suffices to check configurations meeting both sides of time zero.

**Tilted triples.** A turn in the zero tail with two old neighbors cannot give a right angle, since the legs have the same signs in each coordinate. The same holds for an old turn and two tail neighbors. Thus an old turn \((t,2i)\) has one neighbor at \(t+k\ge0\) and one at \(t+l<0\) of index \(2j\). The fourth index is \(2(j-i)\), so \(j>i\) for a nonaxial completion in the strip. We must have
\[
           kl=4i(j-i),\qquad 0<l<k,\qquad 3l\equiv j-i\bmod43 .
\]
The fourth column \(u=t+k+l\) has
\[
                l\le u<k,\qquad 3(u-k-l)\equiv i\bmod43 .
\]
Thus its fourth index is positive even, at a zero letter. These inequalities enumerate all possible fourth points. The [finite check](check_owner_boundary.py) gives 2588 distinct points with no duplicate. As a smaller way to check uniqueness, \(u\) and \(j-i\) determine \(i\) by \(3u\equiv37i+j-i\bmod43\), so one need only compare different factorizations for fixed \(i,j\). The only pairs with more than one factorization before fixing \(u\) are
\[
              (26,53),(27,60),(34,58),(40,55),(44,59),(47,59).
\]

**Mixed comparisons.** Orient both chords from left to right and write their four points as
\[
      (t,2a),\ (t+k,2b),\ (t+u,2c),\ (t+u+l,2d),
                   \qquad k,l>0 .
\]
A horizontal \(U\) would have to be strictly longer in horizontal span than \(V\), with the same midpoint column. Its endpoints lie on one side of the step, so all four would be on that side. Thus \(a\ne b\) and \(a\in[19,61]\). If \(V\) is entirely in the zero tail, a common segment with midpoint at height 0 requires \(|b-a|\le1\), allowing the extra index \(-1\). But \(l^2-k^2=4\) is impossible for positive \(k,l\). Hence \(c\in[19,61]\), and at least one of \(b,d\) is zero. The other is zero or in \([19,61]\).

Put \(y=b-a,\ z=d-c,\ H=c+d-a-b\). Equation (1) requires \(H\ne0\) and
\[
        k\mid 2yH,\qquad l^2=k^2+4(y^2-z^2),\qquad
                    u=-2yH/k+(k-l)/2 .
\]
The common segment requires \(c+d+1\ge|y|\). For each positive divisor \(k\) the positive integer \(l\), if any, determines \(u\). Check that the residues of the old half-indices agree with the position differences multiplied by three. Let \(s\) be the largest relative column among the old endpoints and \(f\) the first column among the zero endpoints, using columns \(0,k,u,u+l\). It remains to have \(s<-t\le f\) and \(3(-t)\equiv-a\bmod43\). The entire list before this last congruence is
\[
\begin{array}{rrrrrrrrr}
a&b&c&d&k&l&u&s&f\\ \hline
20&46&33&0&66&52&33&66&85\\
22&32&24&0&75&61&15&75&76\\
22&42&32&0&64&40&32&64&72\\
27&47&29&0&150&144&15&150&159\\
35&59&47&0&94&48&47&94&95 .
\end{array}
\]
None has the required residue in \((s,f]\). The same script checks this table by integer arithmetic. To reproduce both checks from the repository root run

~~~sh
python research/001/check_owner_boundary.py
~~~

This proves both end steps, completing the connection with the constant component.

## An unweighted count with both histories in the component

Let \(C\) be the component just identified and \(M\) its singleton adjacency matrix. Let \(A_C(m)\) count saturated boards of this cut with the first and last \(L\) columns singleton and the corresponding two histories in \(C\). I impose no weights and no prescribed endpoints inside \(C\). With \(q=\lfloor h^2/4\rfloor\), \(\lambda=\rho(M)\) and positive Perron vectors normalized by \(\ell^\top r=1\), I get
\[
 A_C(m)=
 \lambda^{-L}(\mathbf 1^\top r)(\ell^\top\mathbf 1)
       \Big(\prod_e\kappa_e\Big)\,
       m^q\lambda^m\big(1+O_h(1/m)\big).
\]
All factors are positive. Indeed the first \(L\) columns determine exactly one starting vertex. The remaining \(m-L\) columns give
\[
          A_C(m)=\mathbf 1^\top B_{E_{\rm all}}(m-L)\mathbf 1
\]
in the [path formula](component_label_product.md#the-path-formula). The return for each pair gives its positive insertion factor. The loop at the constant history gives primitivity, so \(\lambda^{-n}M^n\) converges exponentially to \(r\ell^\top\). Replacing \((m-L)^q\) by \(m^q\) costs a relative \(O_h(1/m)\). This proves the formula.

In fact this calculation applies to the boundary component of **every** balanced cut, by the [chain returns](optimal_phase_departures.md#the-lower-rate-is-available-to-the-full-count). The new point here is that the word with two incompatible demands belongs to this very component. To pass to the unrestricted count one must still compare the [other possible visits](component_chain_formula.md), including the two ends.
