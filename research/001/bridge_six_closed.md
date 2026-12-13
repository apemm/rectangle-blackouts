# Keeping every column in the six-point bridge test

12 December 2026

Apply the fixed-gap [distant-angle theorem](bridge_distant_angles.md) to the last family of [the selective freezing proof](bridge_six_freezing.md). The point of the fixed-gap estimate is that it counts starting columns in a *translated* interval. A gap much larger than the length of the interval does not enlarge the interval. This makes the price of summing over gaps cancel the number of starting positions required to give a large load.

**Theorem.** Fix \(0<\epsilon\le 10^{-6}\), put \(c=\epsilon/1000\), and fix any constant \(\eta>0\). In the same independent product experiment and with the same margins as in the selective freezing proof, except for a joint probability of at most
\[
                         \exp(-n h^{-1+c}),
\]
a legal word has fewer than \(n h^{-c}\) eligible cuts with the following failure. There is a prescribed initial set of at most \(h^{0.03}\) future positions for which no enlargement to at most \(\lceil h^{0.06}\rceil\) positions \(F\) gives \(Z_{xv,F}\le\eta\) at all remaining free positions \(v\). Here the letters at \(F\) are kept at their original values. The cap now includes **every six-point comparison**, with no omission for the roles of frozen positions.

The theorem concerns six-point comparisons only. A projected triangle in this proof is a way to count target rows in a conditional moment. It does not give a way to charge every such triangle as an independent unary ban.

## Parameters for the exposure argument

Keep \(t=\lceil h^{0.06}\rceil\). Increase the constant moment order to \(k=\lceil10^5/\epsilon\rceil\). For the outer moving cuts use
\[
             m=\left\lfloor
                 \frac{n h^{-1+c}}{(5k+2)t}
               \right\rfloor .
\]
As before the total number of old pins is at most \(n h^{-1+c}\). Discard a cut if at any dyadic length \(D\) up to a constant times \(h^2\) the number of old pins within \(100D\) exceeds \(h^{\epsilon/40}(1+D/h)\), enlarging the constant in the radius if needed. The total cost by incidence counting is \(O(n h^{c-\epsilon/40}\log h)=o(nh^{-c})\). The old no-pin neighborhood and the rich-line exclusions of the preceding proof still cost \(o(nh^{-c})\). All older occupancy estimates, in particular \(M_D=O(h^{\beta+0.002})\) for \(D=h^{1+\beta}\), remain valid as upper bounds. The number of additional pins in a list of \(t\) trials is still at most \(h^{0.061}\) eventually, since \(k\) is a constant at fixed \(\epsilon\).

## The long near-frozen triangles

The omitted family has \(P=(p,b)\) frozen, \(V=(v,y)\) free and the third point \(Q=(q,a)\) in the past. Its span exceeds \(h^{1.90}\). Write \(r=v-p\) and \(s=y-b\). If \(P,Q\) are adjacent, the right angle is at \(P\). If opposite, it is at \(V\). Thus the two equations are
\[
                  r(q-p)+s(a-b)=0,\qquad
                  r(q-p-r)+s(a-b-s)=0.
\]
There are at most two target rows per role and fixed \(P,Q,v\).

Care is needed here. With the past sampled but unrevealed, the row ban for an actual past \(Q\) is a union over candidate past letters, each of which must occur. A bound on the number of already pinned \(Q\)'s alone does not control that union. For the six-point theorem use the following definition instead. At each factor keep the ordinary capped six-point load with no omissions. If the tested column \(v\) is in a triangle with the frozen near partner and a far *already pinned* \(Q\), use the second merging rule of the preceding proof. All branches with \(Q\) not yet pinned pay its atom and fall in the zero- or one-pin cases of that proof. The same applies if the tested column is in the other triangle. Thus for the six-point load it suffices to consider only projected rows from currently pinned \(Q\)'s.

For the two-pin case, any additional past pin \(Q\) costs at most \(O(h^{0.122})\) rows over all current \(P\), using their cardinalities. If at the tested \(v\) at least \(h^{1-\epsilon/10}\) distinct target rows arise from some frozen \(P\) and **old** past \(Q\) over the long family, interrupt that trial, freezing its original letter. Otherwise these projections cost \(O(h^{-\epsilon/10})\). We must bound the number of interruptions of this new kind.

For each such interruption choose a role and a dyadic span interval \([D,2D)\) carrying at least \(h^{1-\epsilon/8}\) target rows, possible for large \(h\). Put
\[
                         h^{2-\delta}=D/4.
\]
Here \(0\le\delta\le0.15\) for large \(h\), since the span is above \(h^{1.90}\) and at most \(2h^2\). The long horizontal leg is at least \(D/2\), so the short gap satisfies \(1\le |r|\le2h^2/D\le h^\delta\). We have \(|p-q|\ge D/4\) even when \(P,Q\) are opposite, since the short leg is \(o(D)\). All old \(Q\)'s used here are within \(O(D)\) of the cut because \(P\) is in the future and \(Q\) in the past. Their set \(S_D\) has size at most \(h^{1-\delta+\epsilon/20}\) by the new occupancy bound, absorbing the constant \(D/h=4h^{1-\delta}\).

Call a frozen \(P\) contributing to this \(v\) rich if at least \(h^{1-\delta-\epsilon}\) distinct \(Q\in S_D\) admit that fixed gap and role. There is at most one \(P\) per signed gap at a given target column. The nonrich \(P\)'s give at most \(4h^{1-\epsilon}\) target rows. A rich \(P\) gives at most \(2 h^{1-\delta+\epsilon/20}\). Therefore each new interruption has at least
\[
                            h^{\delta-\epsilon/4}              \tag{1}
\]
earlier rich frozen neighbors. The bound is literal for large \(h\), with at least one neighbor in all cases.

## Local counts at every length

On a prefix take the final union of frozen points. Each is the actual original point of its column. The old list \(S\) does not change inside the prefix. Let \(T\) be the target columns of the new kind of interruption, selecting just one reason for stopping whenever several apply. For any interval \(I\) of length \(1\le U\le h^{2/5}\),
\[
                            |T\cap I|\le h^{6\epsilon}\sqrt U.     \tag{2}
\]
Indeed fix the chosen scale and role. For each signed gap \(r\), the corresponding \(P\)'s lie in \(I-r\), an interval of length exactly \(U\). The distant-angle theorem bounds their number by \(h^{5\epsilon}\sqrt U\). Each \(P\) for this gap leads to at most one column \(v\). Sum over at most \(2h^\delta\) gaps and divide by (1). Then sum over \(O(\log h)\) scale and role choices, obtaining (2). All hypotheses of the fixed-gap theorem use the same \(\epsilon\). In particular the old set satisfies its prescribed cardinality bound.

## Combining two propagation rules

The number of interruptions from \(\Gamma\), from the two-rich-pair estimate, from second sources at \(\beta\le0.95\), and from the two unshared-source classes in the preceding proof is bounded exactly as there. The new interruptions produce additional starting columns for the final propagation rule of that proof. To avoid charging them individually, first bound that rule **locally**.

Call the initial columns, the cut itself, and the interruptions in the preceding sentence with the previous direct counts the basic seeds. They number at most \(h^{0.03+o(1)}\). Every other interruption is either in \(T\) or a translated-pair step with \(\beta>0.95\), \(\alpha>0.70\). In the latter case it is within \(O(h^{0.30})\) of the cut or an earlier frozen position. In the former case it is within \(h^{0.15}\) of an earlier frozen position by (1). Since the prefix has at most \(t\) trials, every interruption is within \(O(h^{0.36})\) of a basic seed. In each such interval a second source of scale \(\beta>0.95\) gives at most one column by its perpendicular translation step. Thus there are still at most \(h^{0.014+o(1)}\) final translated-pair steps per seed interval. Include these among the basic seeds to form a set \(B\) of size at most \(h^{0.044+o(1)}\). All frozen positions except those in \(T\) are now in \(B\).

For \(\delta\ge40\epsilon\), partition target columns into intervals of length \(\lceil h^\delta\rceil\) at each scale. If one interval contains a new interruption of this scale, its tripled interval contains at least \(h^{\delta-\epsilon/4}\) earlier frozen positions by (1). By (2) at most \(O(h^{6\epsilon+\delta/2})\) are in \(T\). Thus at least half the required positions are in \(B\), for large \(h\). The enlarged intervals have bounded overlap. The number of occupied intervals is \(O(|B|h^{-\delta+\epsilon/4})\), and by (2) each contains at most \(O(h^{6\epsilon+\delta/2})\) targets. Summing over scales gives \(o(|B|)\) interruptions with such large gaps. Add these to \(B\).

Finally all remaining steps have a predecessor at distance at most \(h^{40\epsilon}\). Choose one earlier predecessor per step and trace backward to the enlarged \(B\). If \(l\) such descendants have the same root, all lie within \(l h^{40\epsilon}\) of the root, since their chains use only members of this group before reaching the root. By (2),
\[
                       l\le h^{6\epsilon}\sqrt{3l h^{40\epsilon}},
             \qquad l\le 3h^{52\epsilon}.
\]
The interval used here has length at most \(3t h^{40\epsilon}<h^{2/5}\). Therefore the entire prefix has at most \(h^{0.044+52\epsilon+o(1)}=o(t)\) interruptions. In particular there is room to freeze the initial set and every stopped trial.

## Completion of the six-point estimate

At every noninterrupted factor the additional cost is \(O(h^{-\epsilon/10})\), so the conditional coefficient bound is at most \(h^{-\epsilon/20}\) for large \(h\). The specified \(k\) gives a saving \(h^{-5000}\) per completed trial before the column and moment-threshold factors. The same selective freezing and moving-cut iteration gives \(h^{-90tm}\le\exp(-n h^{-1+c})\), as claimed. The conclusion permits actual frozen letters and requires no blanks for these comparisons. Its use for the full graph requires the other tests to be controlled with the same frozen set.
