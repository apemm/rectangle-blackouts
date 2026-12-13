# Simultaneous recurrence for periodic column classes

12 December 2026

The [example with a varying height](component_residue_signs.md) uses a periodic choice between two heights. Rather than choosing the changes of height one example at a time, I give a common argument for arbitrary profiles on a bounded number of column residues. The positions of the residues can vary with the height. The proof uses simultaneous recurrence in a growing cyclic group, uniformly in the directions of recurrence.

## A counting lemma

Fix \(k\) and a fixed bound on the number of colors. Color \(\mathbb F_p\) arbitrarily for a prime \(p\), and take any list of at most \(k\) elements \(\lambda_i\in\mathbb F_p\). For all but \(o(p)\) values of \(t\), there are at least \(p^{1-\eta}\) different \(w\ne0\) such that
\[
                    t,\quad t+\lambda_i w\quad(1\le i\le k)    \tag{1}
\]
all have the same color. This holds for each fixed \(\eta>0\), uniformly over the choices. In fact one can replace \(p^{1-\eta}\) by any \(o(p)\).

Here and below multiplicities and zero directions in the list are harmless. The only external input is the finite multidimensional Szemerédi theorem of Furstenberg and Katznelson, in the form of [Theorem 2 in Fox and Zhao](https://arxiv.org/pdf/1307.4679#page=1). I give the averaging argument for the uniformity in the coefficients.

If the claim fails, a single color contains a subset \(B\) of at least \(\delta p\) bad centers for some fixed \(\delta>0\) on a subsequence. Use a fixed cube \([N]^k\) large enough that every subset of density at least \(\delta/2\) contains \(\boldsymbol n,\boldsymbol n+l\boldsymbol e_i\) for all \(i\) with \(l\) a positive integer. For independent uniform \(a,u\in\mathbb F_p\) map the cube by
\[
                 \boldsymbol n\mapsto a+u\sum_i n_i\lambda_i .
\]
The expected density of the preimage of \(B\) is at least \(\delta\). Thus for \(\gg_\delta p^2\) pairs with \(u\ne0\) the cube contains the configuration in this preimage. For any fixed witness \(\boldsymbol n,l\), the image pair \(t,w\) with \(w=lu\) determines \(a,u\), since \(p>N\). There are only \(O_{k,\delta}(1)\) witnesses. Hence there are \(\gg_{k,\delta}p^2\) pairs satisfying (1) with center in \(B\), a contradiction.

## Which old lists this covers

Suppose \(c p\le h\le C p\) with fixed \(c,C>0\). In the [local color test](component_color_test.md), assume every old point used for (1) there belongs to a family of the following form.

* Its column is \(ip+j\), with \(i\in\mathbb Z\) and \(j\) in a set \(\mathcal J\subseteq[0,p-1]\) of bounded cardinality. There is a single integer \(a\) such that each such height is \(a+p z\) with \(|z|\le K\), for fixed \(K\). One may take \(a\in[1,p]\) for any single height residue.
* At each \(j\), the height **modulo four** is a specified function of \(i\bmod p\). Thus there are profiles \(R_j:\mathbb F_p\to\mathbb Z/4\mathbb Z\) with \(a+p z\equiv R_j(i)\bmod4\). There can be gaps in the family. Its height in the strip need not be a periodic function if these residues agree.

At unused sites assign a profile entry represented by a row of the height lattice in the strip, before testing the forced colors. For sites \(v=tp+j\) in the repair packet \(T_x\) with \(j\in\mathcal J\), propose colors
\[
                            c_v=c_0(R_j(t)).                   \tag{2}
\]
This is unambiguous since \(c_0\) has period four. Suppose the forced colors of the local test at these sites agree with (2). Any remaining forced colors must be internally consistent. These last requirements concern only the tilted triples already fixed after removing \(T_x\).

**Theorem.** Except for \(o(h^2)\) positions \(x\in I\), (2) satisfies every projection requirement of the color test. Thus under the forced-color assumption there is a solution at all remaining candidate sites. In particular a missing label on a good block cannot be explained by any such bounded family alone when the forced colors agree. The result is uniform for bounded \(|\mathcal J|,K,c^{-1},C\). It has no bounded-period assumption on the pattern of heights within a period of \(p\) steps.

## Proof

At gap \(r\), \(0<|r|\le J_0=o(p)\), a pair from \(ip+j\) to \(ip+j+r\) has height change \(s=p k\) for \(0<|k|\le 2K\). For each ordered pair of different residues there is at most one permissible signed \(r\), for large enough \(p\). The second residue can belong to the next or preceding step, so write \(j+r=j'+ep\), \(e\in\{-1,0,1\}\). The projection equation implies \(p\mid v-(ip+j)\), hence the target is \(v=tp+j\). Its partner is \((t+e)p+j'\).

Take as directions in (1) all
\[
                k/r\bmod p,\qquad 0<|k|\le2K,
\]
for all these gaps, with either sign, and also the direction 1. Their number is bounded independently of \(p\), even when the gaps grow. Color the index \(t\) by the vector of \(R_j(t+e)\) for all \(j,e\), and include two more entries. Record the residue modulo four of the representative in \([0,p-1]\) of \(t\), and its bin in a fixed partition of \([0,p-1]\) into intervals each of length at most \(\min(p/3,h/8)\). All counts of colors are bounded.

For \(t\) outside the exceptional set of the counting lemma, use (1) with \(\eta=b/2\), with \(b\) as in the local test. For each such \(w\) the direction 1 and the bin and residue entries give a signed representative \(u\) of \(w\) with \(0<|u|\le h/8\), \(4\mid u\). Use the difference of the two integer representatives of \(t+w\) and \(t\). The directions are symmetric, so we can reverse the sign of \(u\) if needed for the following choice.

Choose any representative \(Y=a+p z_t\) in the strip of the assigned residue \(R_j(t)\). At an unused site one can choose a profile value that has such a representative. At least one of \(y=Y+u,Y-u\) stays in the strip. Choose that sign for \(u\). We obtain at least \(p^{1-b/2}/2\) distinct rows \(y\) this way, all in the assigned residue. If the old ordered pair at step \(i\) projects to any such \(y\), the exact perpendicularity equation reads
\[
                     r(t-i)+k(y-a-pz_i)=0 .
\]
Reducing modulo \(p\) shows \(i\equiv t+(k/r)u\bmod p\). By (1) the heights of the old ordered pair have the same residues as \(R_j(t),R_{j'}(t+e)\), respectively. Since \(y\) has the first residue, \(y+s\) has the second. The finitely many possible \(s\)'s cost \(O_K(G)\) candidates if we discard all exceptional targets and partners. Hence **simultaneously for all projected pairs**, at least
\[
                      p^{1-b/2}/2-O_K(G)> h^{1-b}
\]
allowed ordinary rows remain for large enough \(h\).

The inspected region has length \(O(h^2)\), so each residue of \(t\bmod p\) arises only \(O_{c,C}(1)\) times per column class. The \(o(p)\) exceptional indices therefore account for \(o(h)\) target columns. Omit their \(6h\)-neighborhoods in choosing \(x\), at total cost \(o(h^2)\). This proves the theorem.

In the [varying-height example](component_residue_signs.md), the two values in the varying column need not have long constant runs for this counting argument. That detail in the example is used to establish legality, which is a separate requirement. In general neither boundedly many classes nor a common large divisor for their height changes has yet been deduced from the leading-rate hypothesis.


## Dropping periodicity when the old triangles are controlled

There is a second version in which no two equal column residues modulo \(p^2\) need have related heights. Keep \(p\asymp h\), boundedly many column classes and the common height lattice, and for simplicity suppose the height lattice is \(1+p\mathbb Z\) with \(h=1+Np\) for bounded \(N\). Assume that throughout the block every column of those classes has its original letter on that lattice. Only the old source points of the local test need be in \(S\cap F\).

Use one of the following hypotheses.

1. There is no tilted triple of the original points of these classes with fourth point in the strip and board. Prescribe the reference color of each such column's original row.
2. Every lattice row is ordinary and the original word is legal for its full owner graph. Prescribe the actual color of the old letter.

Assume again that these colors agree with the forced colors at the relevant sites, with no contradictory forcing elsewhere. The same conclusion holds under either hypothesis. The first one allows exceptional rows, while the second allows tilted triples.

**Proof.** Suppose a positive fraction of \(x\)'s fail along some sequence. Pass to a subsequence with \(N\) and the number of classes fixed. For every ordered pair of classes, its least absolute signed gap is either fixed or tends to infinity in absolute value. In the latter case the equation
\[
                         r(t-i)+k(y-1-p z_i)=0
\]
with \(0<|k|\le N\) and \(0\le z_i\le N\) restricts \(y\) to \(O_N(1)\) classes modulo divisors of \(|r|\) at least \(|r|/N\). Thus such pairs affect only \(o(p)\) rows per target, even together.

For the fixed gaps take \(D_1\) a common multiple of 4 and their absolute values. The relevant coefficients \(\lambda=kD_1/r\) are bounded nonzero integers. Work with the actual integer step indices \(t\), translating the horizontal origin by a multiple of \(p\) to put them in a fixed interval of length \(O(p)\). For each \(t\) record all heights, or absences, in each class at the indices
\[
             t+\ell p+e,\qquad |\ell|\le N^2,\quad |e|\le 1 .
\]
Record just the lattice indices in \([0,N]\), so there are boundedly many colors. A site outside the original block gets the absence symbol.

For all but \(o(p)\) integer indices \(t\) there are more than any prescribed \(o(p)\) number of distinct positive \(a'\le p/(10D_1)\) for which these colors agree at \(t\) and every \(t\pm\lambda a'\). To see this, partition the index interval into a bounded number of bins of length at most \(p/(10D_1)\). If a positive proportion of indices fail, a positive-density subset of a bin of one color consists of failures. Embed the integer interval into a prime field of order between \(C_1p\) and \(2C_1p\) by Bertrand's postulate, with \(C_1\) sufficiently large in terms of the interval length ratio and all \(|\lambda|\). Apply the counting lemma with separate colors for the failing set and its complement and with directions \(1,-1,\pm\lambda\). Take the signed difference of representatives supplied by the direction 1. Both representatives are in the bin, and no wrap can occur in checking the other directions since the prime exceeds the interval length plus \(\max|\lambda|\) times the bin length. Using both signs permits positive differences, with at most a factor of two lost. This proves the assertion.

Fix such a \(t\) and a target \(v=tp+j\) in the classes. Write \(Y=1+p z_t\) for the original height. Use \(y=Y+D_1 a'\) or \(Y-D_1 a'\), choosing a sign toward the longer side of the strip. For a fixed-gap projection from step \(i\), set
\[
                   i'=i-\frac{k}{r}(y-Y)
                       =t+\frac{k}{r}(Y-1-p z_i).
\]
The right side is \(t+\ell p\) with \(\ell\) integral and \(|\ell|\le N^2\), since \(i'\) is integral and the fixed \(r\) is prime to \(p\). By the simultaneous recurrence, the source points have identical copies at step \(i'\), including the wrap of the second endpoint. Indeed \(i-i'=\pm\lambda a'\). The two copies need only be black in the original word. They need not be retained in the projection list.

Now the copied pair projects onto the **old** row \(Y\) at \(v\). The fourth row \(Y+s\) lies in the strip because it lies on the lattice, both boundaries are on that lattice, and the projected row \(y+s\) is in the strip within \(p/10\) of \(Y+s\). If \(i'=t\), the second point is the actual letter at \(v+r\). Otherwise the two copied points and the old point at \(v\) form a tilted triple. Here the four columns are distinct because \(|r|<p\). Such a triple is impossible in case 1. In case 2 legality requires the actual color of \(Y+s\) to be that of the old letter at \(v+r\). The colors prescribed in either case therefore work, since \(y-Y\) is a multiple of four and one discards exceptional target and partner rows. There are only \(O_N(1)\) shifts.

The excluded rows from unbounded gaps, exceptional rows, and the requested \(h^{1-b}\) survivors together are \(o(p)\). Use a larger \(o(p)\) cutoff for the number of returning differences in the counting lemma. Thus only the \(o(p)\) exceptional indices need be charged, which can affect only \(o(h^2)\) candidate positions. This contradicts the choice of sequence and proves the second version.
