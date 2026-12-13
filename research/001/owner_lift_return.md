# A return for the very label that fails the local color test

13 December 2026

I give a periodic word on which the [local color test](component_color_test.md) fails at every horizontal placement of a particular label, for the specified old list. The singleton component of that word nevertheless admits the label on a return without blanks. The return changes some of the old points and uses rows that the test does not offer as ordinary replacements. All the owners remain in force.

This uses a variant of the [full singleton example](owner_first_lift.md). The changes in its parameters are important. I am not asserting a return for the original example from the existence of one for this variant.

## Statement

Let \(Q(n)=\binom n2\bmod2,\ L=2(1+\lfloor(h-1)^2/4\rfloor)\). Fix \(0<b<d<.01\). At arbitrarily large heights there are a balanced cut \(\pi\) agreeing with \(Q\) except on \(O(1)\) rows, a periodic legal singleton word, and a label \(e\) with the following properties.

1. In **every** block of \(5L\) columns, there are \(O(h)\) disagreements with the time phase \(Q(x)\), counting either row bit \(\pi\) or \(Q\). A specified list \(S\) of \(O(h)\) old points in the block suffices for the next assertion.
2. Every position \(x\) in the middle \(L\) columns has a horizontal blocker for \(e\) in \(S\). At distance at most one from the blocker is a column \(v\) where, for all but \(O(h^{1-d})\) rows, two pairs from \(S\) give opposite color demands at one common partner column. These pairs satisfy the distance cutoff \(h^{2-d}\), and their second points agree with the reference phase. Except at \(O(h)\) choices of \(x\), one may take \(v\) equal to the blocker. The test requiring \(h^{1-b}\) surviving ordinary rows therefore fails for all assignments when these sources are used, wherever its preliminary site restrictions apply.
3. There is a finite modification of the word having just one double \(e\), otherwise singletons, agreeing with the old word on both infinite tails and passing all the tests with the full owner graph. In particular the [insertion factor](component_label_product.md) for \(e\) in its component is positive.

This example distinguishes failure of a sufficient test on a particular list from an obstruction in the component. The size of the set of cooperating points and their horizontal arrangement are not assumptions about a leading component. Nothing here identifies the rate of the constructed component as maximal.

## The periodic word

Use the parameters
\[
  K=43,\quad J=32K,\quad r_j=4j+1,\quad R=r_J,\quad
  H_j=10^8\cdot100^j,\quad A=400K H_J,\quad N=4A+1 .
\]
Choose arbitrarily large primes \(p\equiv1\bmod4\) with \(p>100N^2\). Set \(h=Np+1\), \(Y(n)=1+pn\). Use \(\pi(Y(n))=n\bmod2\) for \(0\le n\le N\), and \(Q\) elsewhere. The cut and its balance are as in the full singleton example. Write each column as \(tp+c\) with \(-p/2<c<p/2\) and write \([z]_K\) for the representative modulo \(K\) in \([0,K-1]\).

At special offsets \(0,1,r_1,\ldots,r_J\) use the lattice indices
\[
             n_0(t)=A+2[3t]_K,\qquad n_1(t)=A+121,
                          \qquad n_{r_j}(t)
\]
specified below. Other positions within \(|c|\le N^2+R\) use row one. Farther away use the extreme row of time color \(Q(tp+c)\). This gives period \(4Kp\), and even the whole band \(|c|\le N^2+R\) accounts for only \(O(h)\) columns of a \(5L\) block. Take all the special points in that block as \(S\). The label is
\[
                           e=\{Y(A),Y(A+121)\}.
\]

Use the \(J\) offsets in order for the tuples
\[
            (w,\rho,\nu,\epsilon)\in
       \mathbb F_K\times(\mathbb Z/4\mathbb Z)^2\times\{1,-1\}.
\]
Write \(r=r_j,\ z_a=2[3a]_K,\ Y_a=Y(A+z_a)\). For each \(\sigma=0,1\), choose distinct **nonzero** residues \(a_\sigma\) with
\[
                    z_a\ne w\bmod K,\qquad
                    Q(Y_a)=Q(\nu+r)+\sigma\rho\bmod2.
\]
Indeed \([3a]_K\) runs through \(1,\ldots,42\) on nonzero residues, and its parity gives the height color. For these two classes take
\[
 \alpha_\sigma\equiv 2\sigma\bmod4,\qquad
 \alpha_\sigma\equiv a_\sigma/(p(w-z_{a_\sigma}))\bmod K,\qquad
              n_r(a_\sigma)=A+z_{a_\sigma}+r\alpha_\sigma .
\]
Use even indices at \(r\), depending only on \(a=[t]_K\), within
\[
                |n_r(a)-A-\epsilon(a+1)H_j|\le H_j/100 .        \tag{1}
\]
Choose their reductions modulo \(K\) to be affine in \(a\). For the two displayed classes the index progression has step \(4Kr\), smaller than \(H_j/50\). Interpolate their two reductions and use the required parity to fill each remaining class with step \(2K\). This also works for \(K\mid r\). In particular each \(\alpha_\sigma\) has the chosen sign and \(|r\alpha_\sigma|<44H_J\).

## The failure in the periodic word

Use exactly the positions in the [blocker calculation](owner_first_lift.md#the-blocker-and-the-test), with \(K\) in place of seven. If \(p\nmid x\), take offset \(c=0\), otherwise \(c=1\). The closest \(v+c\equiv x+2\bmod4\) with \(v=Tp,\ K\mid T\) lies within \(2Kp\) of \(x\). Half the distance is odd and prime to \(p\). The two ends of the vertical alternative are in the strip and off the lattice, and have opposite actual colors.

At \(v\) take \(w=(y-1)/p\bmod K,\ \rho=y\bmod4,\ \nu=v\bmod4\), with sign toward the longer side of the strip from \(y\). For the associated offset \(r\) use
\[
                   i=v+p\alpha_\sigma(y-Y_{a_\sigma}),
                       \qquad s=pr\alpha_\sigma .
\]
The two old points at \(i,i+r\) have heights \(Y_{a_\sigma},Y_{a_\sigma}+s\), since \(i/p\equiv a_\sigma\bmod K\) and \(K\mid A\). They obey the projection equation. The bound \(44pH_Jh<h^2/4\) ensures that both points lie in the block and \(y+s\) lies in the strip by the sign choice. The second point has reference color \(Q(i+r)\) since \(Q(Y_a+s)=Q(\nu+r)+\sigma(\rho+1)\) and \(Y_a\) is odd. Off the lattice the two shifted rows have opposite colors since the shifts differ by two modulo four. Omitting the lattice and all \(y\) within \(h^{2-d}/p\) of any of the \(K\) base heights gives the distance restriction at a cost \(O(h^{1-d})\) rows. Now \(r\le h^d\) for large \(h\). This proves the claimed failure. In particular none of the pairs used here requires a point in class zero of the base offset.

## Changing the two blocking heights

Take an interval of times \(t\) containing every group that meets \([-10L,10L]\), with no more than two extra groups on either side. At offset zero, change \(A\) to \(A+86\) throughout the interval at the times \(K\mid t\). At offset one change \(A+121\) to \(A+1121\) throughout the same interval. Leave all other special offsets unchanged. For this part of the proof allow arbitrary choices of the two extremes at all background positions outside \(|c|\le N^2+R\).

I verify the singleton tests for both the original and the modified word. The calculations also apply to any longer finite time interval. I use the [separate proof at offset zero](owner_offset_switch.md). The following properties will be useful.

* The special height intervals at different offsets are disjoint and all lie strictly between indices 0 and \(N/2\). At each fixed special offset the index parity is fixed.
* A nonzero absolute difference between indices at the same offset is at most 86 at offset zero, is 1000 at offset one, and belongs to \([.98H_j,42.02H_j]\) at \(r_j\). In any selection of two or three nonzero differences from distinct special offsets the largest exceeds the sum of the others. For the last assertion use \(H_{j+1}=100H_j\).

### Chords and triples

The [vertical test](owner_first_lift.md#vertical-alternatives) applies unchanged by parity on each offset and by distinct heights and divisibility by \(p^2\) for different special offsets. An extreme endpoint precludes an in-strip vertical alternative.

In a tilted triple with fourth corner in the strip, no leg traverses the whole height. The product of the horizontal changes is divisible by \(p^2\). If both changes are divisible by \(p\) the triple stays in one offset. At a background offset this is impossible. At \(r_j\) use the affine reduction modulo \(K\) as in the [full singleton proof](owner_first_lift.md#tilted-triples-and-uniqueness-of-the-fourth-point), since \(-1\) is not a square modulo \(K\). At offset one the two neighbors of the turn would have the other height, on opposite sides and at distances with product \(1000^2\) in group units. At least one of the two boundaries would have to be crossed on each side. This is impossible since the changed interval has length greater than \(2\cdot1000^2\). At zero use the offset proof, which gives distinct white completions of indices in \([A-86,A+172]\). Each completion has the actual color of its column by parity.

Otherwise the long leg has horizontal change divisible by \(p^2\), at a varying special offset \(c\). The short neighbor has offset \(f\ne c\) with \(|f|\le N^2+R\). Write \(n_c(t)\) for the possibly changed index and use zero for the background here. The turn, its long neighbor and its short neighbor are at \(tp+c,t'p+c,tp+f\). The fourth point is in column \(t'p+f\) with index
\[
                        n_f(t)+n_c(t')-n_c(t).
\]
It is white and has the right actual color by difference separation and parity. It cannot equal a completion inside offset zero, since for \(f=0\) its change from \(n_0(t)\) is at least 1000 in magnitude. If two such completions agree, their \(t',f\) agree. Distinct choices of \(c\) would give cancellation among two or three differences from distinct offsets. For the same \(c\) we must have identical \(n_c(t)\) and identical \(n_f(t)\), again by separation. Then the equation
\[
             (f-c)(t'-t)+p(n_f(t)-n_c(t))(n_c(t')-n_c(t))=0
\]
determines \(t\). This proves uniqueness, including when one of the two offsets has undergone a change. No periodicity at those offsets is needed.

### Mixed comparisons

Use \(U,V,J'\) as in the [mixed calculation](owner_first_lift.md#mixed-comparisons), so the private chords have equal length, \(U\cdot J'=0\), \(J'\ne0\) and the chords are nonparallel. If \(p\nmid U_x\), that calculation uses only the disjoint special height intervals, the upper bound \(N/2\) on special indices, and the two extreme background levels. It applies verbatim. In particular when corresponding endpoints have the same offsets, the sets of index sums of two special points from one offset lie in twice its height interval.

For \(p\mid U_x\), both chords are internal to offsets. As in that calculation unequal vertical magnitudes force a common offset. Equal nonzero magnitudes also require a common offset by separation, except when both chords traverse the whole height, in which case \(J'_y=J'_x=0\). On background offsets parity excludes unequal magnitudes and horizontal chords are parallel. At the offsets \(r_j\) the affine argument works with \(K\) replacing seven. At zero apply the offset proof.

It remains to check offset one. In units of groups and height indices, any comparison with unequal vertical magnitudes has horizontal widths \(m,n>0\) satisfying \(|m^2-n^2|=1000^2\), so \(m,n\le1000^2\). Perpendicularity gives \(|J'_x|/p\le 2\cdot1000^2\). The comparison can therefore see at most one boundary. Around a single boundary the two levels occur on opposite sides. A horizontal side and an oblique diameter are impossible because the chords have the same horizontal midpoint and the horizontal chord is longer, so it straddles the boundary as well. For an oblique side and a horizontal diameter, project the difference of the midpoints onto the side. If the diameter is on the higher level, its midpoint is strictly farther toward that level horizontally than the side midpoint, and strictly higher. Indeed the diameter is longer and lies wholly on one side of the boundary while the side crosses it. The two terms of the dot product have the same nonzero sign. The lower level works the same way. If both chords are oblique they have equal midpoint heights, so \(J'_y=J'_x=0\). This proves the singleton assertions.

## Inserting and returning

In the middle of the modified interval the indices \(A,A+121\) are both absent. Use the [separate double calculation](owner_lift_double.md) there, changing only background letters in its specified region and using \(e\) at the selected column. That proof allows the two extreme rows to switch sides across the double. The mixed test is a reason to do this. With a single constant extreme throughout an offset, an integral chord to the double could have a longer horizontal chord at the other level with the prescribed midpoint.

There are more than \(L\) unchanged singleton columns before and after the whole finite modification. All frames are checked, including at the two changes of the blocking heights. Start on the original periodic path and stop on it beyond the modification. Extending the path along that period returns to the initial singleton history. The factor for the label in this component is therefore positive.

The changes at offset zero did not alter a single one of the nonzero source classes used for the contradictory projections. The operation replaces the old row at the blocker by a single lattice row without needing a large supply of ordinary choices. This is why the horizontal obstruction disappears even though the projections from the displayed old pairs survive.
