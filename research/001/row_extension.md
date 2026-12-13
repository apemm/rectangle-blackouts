# What can forbid a new boundary row?

12 December 2026

The [two-point row calculation](eight_ten_pairs.md) suggests a general extension question. Suppose the old blackout is given and we may choose any points on a new boundary row. There is an exact description by unary, binary and ternary constraints on the new row. The ternary constraints have just two forms. Each form is necessary even on the \(4\times4\) grid.

## The extension hypergraph

Let the enlarged grid have \(h\ge3\) rows and \(m\ge1\) columns. Number the new row 0 and the old rows \(1,\ldots,h-1\). Let \(B\) be the old black set. For a rectangle \(R\) on the enlarged grid put
\[
 S_R=\{\text{old corners of } R\}\setminus B,\qquad
 L_R=\{x:(x,0)\in R\}.
\]
Write \(B_y\) for the black columns of old row \(y\). Build a hypergraph \(H_B\) on the \(m\) columns, allowing the empty edge.

1. Include every pair in each \(B_y\).
2. Group the rectangles by \(S_R\). Within a group take distinct \(R,R'\) and include \(L_R\triangle L_{R'}\) whenever its size is at most two. In particular repeated \(L_R\) in a group gives the empty edge.
3. For each \(d>0\) with \(2d<h\), include \(\{z-d,z,z+d\}\) if \(z\in B_{2d}\) and the three columns are in the grid.
4. For a tilted rectangle with exactly one corner \((z,0)\) on the new row and \(S_R=\{(x,y)\}\), include \(\{x,z,u\}\) for every \(u\in B_y\) with \(x,z,u\) distinct.

Repeated edges can be dropped. An empty edge forbids even the empty choice. In particular an old valid board can already fail on enlarging the grid before any points are added.

**Theorem.** For any set \(T\) of columns the extension \(B\cup(T\times\{0\})\) is valid if and only if \(T\) contains no edge of \(H_B\).

Indeed, two presentations agree exactly when \(S_R=S_{R'}\) and \(L_R\triangle L_{R'}\subseteq T\). An edge of type 1 would give a hidden axis rectangle, impossible since a third row exists. More explicitly, the two rectangles on the same pair of columns joining each hidden row to that third row would agree. Type 2 follows immediately. Type 3 compares an axis rectangle with opposite row \(d\) on the two outer columns against the tilted square with those same two points as a horizontal diagonal, bottom vertex at column \(z\), and the other vertex in \(B\) at height \(2d\). Type 4 compares the given tilted rectangle with the axis rectangle on columns \(x,u\) and rows \(0,y\).

Conversely let two rectangles agree, and suppose the difference on the new row has at least three points. At most two corners of a rectangle are on that row. Two such corners must form a side, since a vertical displacement on a perpendicular diagonal through their midpoint would go outside the grid. The rectangle is then axis parallel. If both rectangles have two such corners, the two pairs must be disjoint to give a difference of more than two. The common old visible set is therefore empty, and type 1 applies.

The remaining possibility is an axis pair and a disjoint singleton on the new row. The latter belongs to a tilted rectangle. The common old visible set is a subset of the axis pair on its opposite row \(y\). If it has size zero or one, types 1 or 4 apply respectively. If it has size two, the two points must be a horizontal diagonal of the tilted rectangle. Its perpendicular diagonal has the same length, is centered at height \(y\), and has one endpoint at height zero. This forces exactly type 3 with \(d=y\). This exhausts the possibilities.

For example type 4 can be stored as a list of pairs \((x,z)\) tagged by \(y\). The pair forbids choosing both columns whenever the selected row also hits \(B_y\), with the distinctness convention of the rule. If the hit is at \(z\) itself, the same axis comparison already gives a type 2 edge. This formulation avoids storing a separate triple for every choice of \(u\).

## Why pair tests cannot suffice

On a \(4\times4\) grid numbered from zero take \(B=\{(1,2)\}\). The three new columns \(0,1,2\) are forbidden by type 3. Each of their three pairs gives 44 distinct presentations on the 44 rectangles. The same example proves sharpness on every grid with at least three rows and three columns. Indeed, after dropping a new point at most three black points remain, whereas distinct rectangles have symmetric difference of size at least four since three corners determine a rectangle. Now take
\[
                 B=\{(3,1),(3,2),(2,3)\}.
\]
The new columns \(0,1,3\) give type 4. The axis rectangle on columns 0 and 3, rows 0 and 1, agrees at \((0,1)\) with the tilted rectangle having its other three corners at \((1,0),(3,2),(2,3)\). Again each pair alone gives 44 distinct presentations. These columns are not an arithmetic progression. The [direct check](check_row_extension.py) also compares the four rules with literal presentations on every subset of the \(4\times4\) grid.

## Size and count recursions

Let \(\mathcal B\) be the valid blackouts on the old grid. With \(I_H(z)\) the independence polynomial, use zero when \(H\) contains the empty edge. Let \(\alpha(H)\) and \(p(H)\) be its degree and leading coefficient, with \((-\infty,0)\) for zero. Then the polynomial of all valid blackouts by size, the maximum and the number of maximizers are
\[
 \begin{split}
 P_{h,m}(z)&=\sum_{B\in\mathcal B} z^{|B|} I_{H_B}(z),\\
 f(h,m)&=\max_{B\in\mathcal B}\{|B|+\alpha(H_B)\},\\
 a_h(m)&=\sum_{\substack{B\in\mathcal B\\|B|+\alpha(H_B)=f(h,m)}}p(H_B).
 \end{split}
\]
Each board has a unique crop, which is valid. This proves all three identities. For a target size \(k\) only old sets with \(k-m\le |B|\le k\) need be considered. More precisely, the count at size \(k\) with boundary row size \(j\) depends only on the old coefficient of size \(k-j\) together with its extension hypergraphs. At \(j=k-f(h-1,m)\) only the old optimizers are needed. The same argument works for a new column by transposition.

These are labeled counts. The recurrence keeps geometric information about the old sets, so it is still exponential. Its computational benefit near an extreme size is that the new constraints have rank at most three regardless of the number of old rows. In particular a target boundary pair can be checked using only the first two rules, as in [the count of extensions of seven-row optima](seven_ten_count.md).
