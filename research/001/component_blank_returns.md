# Returns with blanks confined to horizontal blockers

12 December 2026

Let \(\pi\) be a balanced cut and \(C\) a singleton component of rate \(\lambda\ge\lambda_Q\). Use the full owner graph throughout. Write \(J=(\log\log h)^2\), \(q=\lfloor h^2/4\rfloor\). The height is sufficiently large.

**Proposition.** There is a common singleton history \(u\in C\) and, for each label \(f\), a word beginning and ending at history \(u\) and appending exactly that double once, \(b_f\) blanks and otherwise singletons, with
\[
                   b=\sum_f b_f=O(hJ).                         \tag{1}
\]
Here the return is in the transfer allowing blanks. It can pass through histories outside the singleton graph. We can take \(b_f=0\) for every label that already has a singleton return. The only blanks needed in the other words are within \(h\) columns of their double. There are \(O((\log h)^5)\) blanks in each such word.

Consequently for each fixed \(d\ge b\), at every sufficiently large width,
\[
            B_\pi(m,d)\gg_{h,d}m^{q+d-b}\lambda^m.             \tag{2}
\]
The [definition of \(B_\pi\)](vacancy_bridge.md) requires all the labels and exactly \(d\) blanks. Taking the maximum rate \(R_h^*\) over all cuts and components gives, for an absolute \(C_0\) and every fixed \(d\ge C_0 hJ\),
\[
                 \lim_{m\longrightarrow\infty}
                     \Big(\sum_{\pi}B_\pi(m,d)\Big)^{1/m}=R_h^* .
\]
This conclusion allows any periods. It does not settle the count when \(d=0\).

## A single block for the estimate

Take the good enlarged block and common retained set \(F\) from [the heavy-row estimate](component_heavy_rows.md). Its interior interval \(I\) has length \(L\). As there, \(n_y\) counts occurrences of \(y\) in \(F\), \(m_y\) those in \(F\) at sparse disagreements \(U\), and
\[
 H=\{y:n_y>h/64\},\qquad D=\{y:m_y>h/64\},\qquad
 |H|\ll(\log h)^6,\qquad \sum_y m_y\ll hJ .
\]
These letters denote row sets only in this note and the heavy-row estimate.

We can also require \(\max_y n_y\ll h(\log h)^5\). Indeed use the entire block of \(5L\) positions, independently of the retained set. Under any covering product the probability of at least \(k=\lceil h(\log h)^5\rceil\) occurrences of a specified row is at most
\[
                 \binom{5L}{k}(3/h)^k\le (C h/k)^k .
\]
Sum over the rows. Failure on a fixed positive fraction of blocks gives \(\gg n/h^2\) disjoint failures on a word of length \(n\). Their cost absorbs the product comparison and the choices of blocks, exactly as in the [block estimate](component_heavy_rows.md). Thus this extra restriction can be imposed on the same positive fraction after decreasing that fraction.

## Removing a blocker

Fix a label and take any insertion site allowed by the [two-stage argument](component_insertions.md) except for the final horizontal test. Blank every retained site giving an actual obstruction to that test. They are all within \(h\) of the site by [the formula for the horizontal chord](horizontal_retained.md). Hence all are internal, far from the endpoint histories, and outside the first set of early random columns.

The two stages still work. All tests without a random letter held except for the indicated obstructions. Deleting those points removes the obstructions. At a blank there is no occupant to give an owner comparison. In every other column the actual color or prescribed double is unchanged. Thus for either stage on the same random variables, each forbidden prescription after the deletions was already included in the estimates before deletion. This includes the capped single-letter bans and holds for each assignment of the early variables. It is important to leave the erased sites blank here. Refilling them would introduce new prescriptions. The local lemma now gives the required path, with both original endpoint histories unchanged. Connect its ends to and from any fixed \(u\in C\) along singleton walks.

## Summing over labels

Labels with both endpoints in \(H\) have \(\gg h^2\) candidate sites before the horizontal test. An occurrence of either row rules out at most \(h\) sites. Averaging the number of obstructing occurrences gives a choice using
\[
           b_{\{a,b\}}\ll (n_a+n_b)/h\ll(\log h)^5 .
\]
Together these cost \(O((\log h)^{17})\).

For another label take its endpoint \(b'\notin H\) and write \(a\) for the other row. Use sites following the clock \(T(x)=\pi(a)\), with the sparsity and end exclusions of [the row proof](component_heavy_rows.md#from-the-two-counts-to-returns). Delete from consideration every site obstructed by a retained occurrence of \(b'\). This costs at most \(h^2/64\) candidates. Also discard all exceptional horizontal gaps in row \(a\), at cost \(o(h^2)\). There remain \(\gg h^2\) candidates even after the nonhorizontal exclusions. Every obstructing retained occurrence of \(a\) is now in \(U\), because it must be a clock disagreement within \(h\) of the candidate site. Averaging again gives
\[
                        b_{\{a,b'\}}\ll m_a/h.
\]
The average bounds the integer minimum with no additive rounding term. In particular summing over at most \(h\) partners for each \(a\) costs \(O(\sum_a m_a)=O(hJ)\). One may replace any of these words by an existing return without blanks. This proves (1).

## Counting words

Fix the order of the \(q\) labels and one return word at \(u\) for each, now measuring its length only by appended columns. Write \(D_0\) for the sum of these lengths. Between and after the returns put \(q\) singleton walks from \(u\) to \(u\) with lengths \(n_1,\ldots,n_q\). Before them all start with any history of \(C\), printed once as \(L\) singleton columns, then take \(n_0\) steps to \(u\). We need \(\sum_{i=0}^q n_i=m-D_0-L\).

Choose \(n_1,\ldots,n_q\) to be multiples of the period in \([m/(4q),m/(2q)]\). There are \(\gg_h m^q\) choices. Then \(n_0\) is large, and every residue is allowed for the column sum at \(u\). The positive left Perron vector gives this last lower bound directly. The periodic Perron theorem on the loops gives \(\gg_h\lambda^{m}\) choices in total for each length vector. The double positions recover all lengths since the return words and offsets are fixed. The concatenated board has every label once. The axis tests hold by the balanced cut and the other tests by the fixed history transfer.

Delete an additional \(d-b\) singleton points at distinct sites well inside the first walk. There are \(\gg_{h,d}m^{d-b}\) choices. The lengths remain recoverable from the doubles, so the erased positions in the first walk are known from the result and at most \(h^{d-b}\) original words can give it. Positivity gives (2). For the upper exponential bound cut any such board at its \(q+d\) nonsingletons. There are only polynomially many positions and data at fixed \(h,d\), and each remaining singleton segment has at most polynomial times \((R_h^*)^{\text{length}}\) choices. This proves the limit.
