# Using the old targets to test all the projection directions

13 December 2026

The [simultaneous recurrence argument](component_recurrence.md) compares a projected pair with a copy of that pair. Here I keep the pair fixed and change the target. There is no hypothesis on the heights or periods of the sources. I give two versions. One uses a row repeated at many targets. The other allows the target heights to vary, and puts a geometric restriction on any large set of failures.

The distinction between a legal partial list and a list inside a legal word matters here. The [example for the unedited quadratic cut](owner_first_quadratic.md) violates the test on a partial list but also prevents completion at the old target row itself.

## The test on one set of columns

Take a full legal singleton word in a block of length \(O(h^2)\), with all cross pairs of the row cut \(\pi\) as remote owners. Write \(Y_v\) for its height in column \(v\) and \(\Gamma_v=\pi(Y_v)\). Off \(o(h)\) exceptional rows the cut agrees with \(c_0(y)=Q(y)+wy+z\) modulo two, where \(Q(y)=\binom y2\bmod2\). Call these rows ordinary. Fix \(0<d<.01\). At interior columns \(v\) consider arbitrary ordered pairs of old points
\[
    (i,u),\quad (i+r,u+s),\qquad rs\ne0,\qquad
                        |v-i|\ge h^{2-d}.
\]
The list may be different at every column. The column \(v\) is at distance at least \(2h\) from the block ends. A row \(y\) of actual color \(\Gamma_v\) is banned if for some pair
\[
   r(v-i)+s(y-u)=0,\qquad 1\le y+s\le h,\qquad
                         \pi(y+s)\ne\Gamma_{v+r}.                 \tag{1}
\]
Write \(r/s=p/q\) in lowest terms with \(q>0\). Call this signed ratio a direction. Necessarily \(q\mid v-i\), \(q\ge h^{1-d}\) and \(|r|\le h^d\) whenever the pair projects into the strip. Only such pairs need be considered.

Use a sequence of heights tending to infinity. Suppose there are \(\gg h\) columns separated by more than \(h\) where only \(o(h)\) ordinary rows of the original color escape the bans. All little-oh estimates on rows per column are uniform. In particular this includes a survivor cutoff \(h^{1-b}\) with any fixed \(b>0\). Impose the following extra hypotheses.

* At each of these columns at most \(k\) directions suffice to give the same conclusion, where \(k\) is fixed. The directions may depend on the column.
* The witnessing pairs for these directions each meet a common set \(U\) of \(O(h)\) old points. Either endpoint can be the one in \(U\).

It suffices to cover all but \(o(h)\) of the banned rows in the first condition. There is also a version without the second condition, given below.

## A common progression and finitely many slopes

After passing to a subsequence we can retain \(\gg h\) failed targets and use the **same** nonempty list of directions at every one of them. There are integers \(m\asymp h\) and \(v_0\) such that
\[
    v=v_0+mt,\qquad 0\le t\le C h,\qquad
                       a_j=mp_j/q_j\in\mathbb Z\setminus\{0\}
                                                                  \tag{2}
\]
for all retained targets and directions \(j\). The \(a_j\) are bounded. The actual displacement vectors \((r,s)\) needed for each \(j\) belong to a list of bounded length, with \(|r|=O(1)\) and \(|s|\asymp h\). They need not be the same multiple of the primitive vector at every target.

To see this, order the selected directions at each target by decreasing number of distinct banned rows, padding with zero counts. Choose the largest rank \(l\) such that along a subsequence a positive fraction of the \(h\) targets have count at that rank at least \(\epsilon h\) for some fixed \(\epsilon>0\). Rank one is possible. Retain these targets. The next count is \(o(h)\) after losing \(o(h)\) targets, by maximality and a diagonal choice of a threshold tending to zero. All later directions together cost \(o(h)\) rows per surviving target. Use the first \(l\).

For any one of these directions at \(v\), choose one pair per banned row. A first point gives just one row. A second point has at most one possible first column, since that column agrees with \(v\bmod q\) and is within \(h^d\) of the second. Thus there are at least \(\epsilon h/2\) different points of \(U\) within \(h q/|p|+h^d\) of \(v\). For any fixed \(c>0\), the number of separated targets having such a direction with \(q/|p|<ch\) is \(O_\epsilon(ch+1)\). Indeed each point of \(U\) lies within \(ch^2+h^d\) of only \(O(ch+1)\) targets. Choose \(c\) sufficiently small to keep \(\gg h\) targets.

Now \(q\ge ch\) and \(|r|\le 1/c\), since \(s\) is a multiple of \(q\) and \(|s|<h\). In total there are \(O_c(h)\) available ordered pairs meeting \(U\) at these gaps. Group them by \((p,q,i\bmod q)\). Each selected direction uses a group of size at least \(\epsilon h\), so there are boundedly many group choices. Fix all \(l\) groups by pigeonholing. Their progressions meet in a residue class of step \(m=\operatorname{lcm}_j q_j\). Since it contains \(\gg h\) columns in a length \(O(h^2)\) block, \(ch\le m\ll h\). This proves (2). The vector bound follows from \(q_j\ge ch\).

**Alternative hypothesis.** The rest of the argument also works if we start with (2), a bounded list of vectors and \(\gg h\) failed targets, with no condition on \(U\) or on the number of old points. One only needs \(|r|\le h^d\), and the bounds in (2) on the time indices and the nonzero integer coefficients. The common step itself can then be any positive integer. It suffices that the vectors account for all but \(o(h)\) rows of the failure at each retained target. The targets need not then be separated.

## The identity at a second target

For a column \(v=v_0+mt\) use the forms
\[
                          F_j(t,y)=y+a_jt.
\]
If \(F_j(t,y)=F_j(t',Y_{v'})\) with \(v'=v_0+mt'\), the perpendicularity equation for the same pair at \((v,y)\) gives
\[
                  r(v'-i)+s(Y_{v'}-u)=0 .                        \tag{3}
\]
If \(Y_{v'}+s\) is in the strip, then
\[
                        \pi(Y_{v'}+s)=\Gamma_{v'+r}.              \tag{4}
\]
When \(v'=i\) this is the second source letter. Otherwise the original two points and the original letter at \(v'\) make the tilted triangle, so (4) follows from legality with the full owners. A nonzero displacement \(v'-i\) is a multiple of \(q_j\), hence larger in magnitude than \(|r|\), so the columns are distinct. There is no distance cutoff needed at the copied target.

Restrict to \(\gg h\) of the retained targets where \(Y_v\bmod4,\Gamma_v\) and every \(\Gamma_{v+r}\) for the listed vectors are fixed. There are only boundedly many choices. Suppose these old target rows are ordinary. Suppose also that every \(Y_v+s\) in the strip is ordinary and that every \(Y_v+s\) outside it has distance at least \(\eta h\) from the strip, for a fixed \(\eta>0\). Call this the separation condition. It concerns the selected targets and the listed shifts only.

To apply (4), take \(y\equiv Y_v\bmod4\) ordinary, discard all \(y\) with any shifted row \(y+s\) exceptional, and require \(|y-Y_{v'}|<\eta h\). Then if \(y+s\) is in the strip, so is \(Y_{v'}+s\). Their colors agree by period four of \(c_0\), and the two partner columns have the same actual color. Thus a coincidence in the form for each direction protects the row against **every** listed pair. Different directions may use different \(v'\). Only \(o(h)\) candidates per target were discarded for exceptions.

## Repeated heights

**Corollary.** Under the separation condition there cannot be \(\gg h\) failed targets with heights in a bounded set of ordinary rows. The rows may depend on \(h\). There is no lower bound required on the distance of these rows from the strip ends.

Indeed pass to one height \(Y\). Take a common positive multiple \(D\) of four and of the \(|a_j|\), bounded independently of \(h\). Apply [the recurrence lemma on integer indices](component_recurrence.md#dropping-periodicity-when-the-old-triangles-are-controlled) to the positive-density subset of \([0,Ch]\) formed by the retained indices, with coefficients \(\pm D/a_j\) and \(\pm1\). For clarity one uses a bin of length at most \(\min(\eta,1/4)h/(2D)\) containing \(\gg h\) of the indices, and the coloring distinguishing just these indices. Equivalently apply the prime-field averaging proof there to the bin. It gives \(\gg h^2\) pairs \(t,l\), \(l>0\), with \(t,t\pm l,t\pm (D/a_j)l\) in the set. The prime can be taken a sufficiently large fixed multiple of \(h\) to avoid wrap. The difference \(l\) is at most the bin length.

Use \(y=Y+Dl\) or \(Y-Dl\) toward the longer side of the strip. Then \(t'=t\pm(D/a_j)l\) with the same sign gives the required coincidence in \(F_j\). These are \(\gg h^2\) distinct pairs \((t,y)\). The exceptional rows and the unlisted bans remove only \(o(h^2)\), contradicting the assumed failure at every retained target.

In particular for the unedited cut, a failed test **at the horizontal blockers themselves** on either one of two ordinary label rows cannot have the two initial hypotheses and separation on a positive fraction of \(h\) separated blockers. The conclusion here uses original colors. It does not cover a failure at a nearby site whose row is different.

## Variable heights and removal of lines

Suppose instead that the separation condition holds and each \(Y_v\) is at distance at least \(\eta h\) from both strip ends. No assumption on height repetitions is made. Then after the extraction (2), all but \(o(h)\) of the retained points \((t,Y_v)\) lie on a union of \(o(h)\) lines
\[
                             F_j(t,y)=c .                         \tag{5}
\]
In particular uniformly bounded multiplicity of each of these intercepts is impossible. More generally, if \(\gg h\) of the points remain after deleting all lines containing more than some fixed number of them, the assumed failures are impossible.

Here is the proof. Partition the indices into boundedly many intervals so short that \(|a_j||t-t'|<\eta h/2\) inside each one. Further separate the time residues modulo four, and the height and color patterns above. In any resulting part write \(D_0\) for the time indices and
\[
                       D_j=\{Y_v+a_jt:t\in D_0\}.
\]
Consider the system in coordinates \(t,z_1,\ldots,z_l\)
\[
             t\in D_0,\qquad z_j\in D_j,\qquad
              z_j-a_jt=z_1-a_1t\quad(2\le j\le l).              \tag{6}
\]
Take a prime larger than a sufficiently large fixed multiple of \(h\) and at most twice that multiple, by Bertrand's postulate. All sets inject into the prime field. Every equation in (6) lifts to the integers by the size bounds. The rank is \(l-1\).

Every solution gives one pair \(t,y=z_1-a_1t\) and conversely this pair determines the solution. For each \(j\) some \(t'\) in the part gives \(y=Y_{v'}+a_j(t'-t)\). Thus \(y\) is in the strip, is congruent to \(Y_v\) modulo four, and passes the distance condition for (4) in every direction. By failure at every target, allowing for the \(o(h)\) exceptions and uncovered bans, there are only \(o(h^2)\) solutions of (6).

By [Král', Serra and Vena, Theorem 1](https://arxiv.org/pdf/0809.1846#page=2), deleting \(o(h)\) elements of each coordinate set suffices to kill every solution. Here the number of coordinates minus the rank is two. For \(l=1\) the conclusion follows from \(|D_0||D_1|=o(h^2)\) directly. Each original letter gives a solution with \(y=Y_v\), so deleting the time coordinates accounts for only \(o(h)\) letters and all others are on the lines removed from the other coordinates. Summing over the bounded number of parts proves (5).

The line conclusion concerns the actual old targets, with slopes perpendicular to the source directions in the original coordinates. The estimates on a leading component do not presently supply an \(O(h)\) set meeting the relevant pairs or a bounded number of directions covering almost all bans. Nor do they rule out concentration on (5), exceptional translated rows or strip-edge losses. The result gives restrictions on possible failures of the local test, not a proof of a single counting equivalent.

## A necessary arithmetic condition at a strip edge

For the unedited cut there is a restriction even without the separation condition. Suppose the initial two hypotheses hold and the failed columns all carry the same row \(Y=Y(h)\), with
\[
                   \liminf \min(Y,h+1-Y)/h>0 .
\]
Use (2) and pass to subsequences as there. The list of vectors can be taken to consist of all possible multiples for the directions retained at positive density. We can discard vectors that are unused on the whole retained family. Then it contains two different **vertical** shifts \(s_-<0<s_+\) such that
\[
         Y+s_-\le0,\qquad Y+s_+\ge h+1,\qquad
                1-Y-s_-=o(h),\quad Y+s_+-h=o(h).                \tag{7}
\]
There is at most one value of each sign with this property. In particular every limit of \(Y/h\) under the initial hypotheses is rational.

To see this, start with any convergent subsequence of \(Y/h\). On a further subsequence fix every bounded integer \(m/q_j,p_j\), the signed multipliers in the vectors and the status below, inside or above the strip of each \(Y+s\). For outside rows take limits of the distances to the strip divided by \(h\). In the repeated-height proof we can take **both** signs of \(Dl\) since the target height is interior. To use the positive sign only, it is enough to impose separation for shifted rows below the strip. Those already above it can never enter, and a shift inside the strip is always ordinary. Thus if none of the below-strip distances have limit zero, the proof with positive sign contradicts failure. For the negative sign one uses the above-strip distances instead. This proves (7).

Every shift satisfies \(s/m=g/(m/q_j)\) for a signed integer \(g\) with \(0<|g|\le h/q_j=O(1)\). The possible ratios therefore form a fixed finite set of rationals on the subsequence. Since \(m\asymp h\), different shifts differ by \(\gg h\). This proves uniqueness of the two shift values in (7), allowing several gaps at the same shift. Consequently
\[
                  \frac{Y}{h}=\frac{-s_-}{s_+-s_-}+o(1)
\]
and the first term on the right is a fixed rational on our further subsequence.

One may sharpen both distances in (7) to \(O(h^{1-b})\) if the survivor and omitted-row bounds on the common progression are \(O(h^{1-b})\), **and** one has the indicated fixed list of vectors with these bounds. Here one must include in the omitted rows those from the directions dropped in the extraction. The \(o(h)\) extraction alone does not justify this sharper conclusion.

Indeed let \(B\) be the lesser of \(\lfloor c h\rfloor\) and the smallest positive distance \(1-Y-s\) of a shifted row below the strip, with the minimum of the empty list taken as infinity. Take \(c>0\) small compared to the distance of \(Y\) from the strip ends divided by \(h\). If \(B/h^{1-b}\) tends to infinity along a subsequence, partition the \(O(h)\) indices into bins of length \(\lfloor B/(2D)\rfloor\), using the common \(D\) of the repeated-height proof. The final incomplete bin has at most \(B/(2D)\) sites and can be included by padding it to full length. Bins of density at least a fixed small constant contain \(\gg h\) selected indices in total, by averaging. Each gives \(\gg B^2\) returning pairs by the same recurrence lemma, uniformly since the coefficients and density bound are fixed. This yields \(\gg hB\) distinct protected positive displacements counted with their targets. It contradicts the \(O(h^{2-b})\) bound for the survivors and omissions together. Apply the negative sign for the other distance. This also shows why (7) refers to two sides of the strip even though a single direction can cross just one edge.

These arguments use ordinary rows at the old targets and their in-strip translates. An [example with a bounded number of cut edits](owner_first_lift.md) fails the local test in a full word. In that example some of the translated old rows are exceptional.
