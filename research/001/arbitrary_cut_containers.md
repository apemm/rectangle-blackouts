# Singleton words for an arbitrary balanced cut

Let \(c\) color the \(h\) rows with two colors, each used either \(\lfloor h/2\rfloor\) or \(\lceil h/2\rceil\) times. A singleton word chooses one point in each column. We use just one consequence of the complete cut in the [singleton tests](row_pair_series.md).

> If three chosen points are corners of a tilted rectangle, the chosen point in the fourth column cannot have a different color from the missing corner.

Here we only use rectangles with four distinct columns lying inside the word. In a saturated blackout the missing corner is white if its column is a singleton and has a different chosen row. When the two rows have different colors, their double in another column gives an axis rectangle showing exactly that same white point. The singleton tests impose this restriction even before placing the doubles.

Write \(\rho_c\) for the exponential growth rate of legal singleton words, or the maximum Perron root of their recurrent history components. We prove, uniformly in \(c\),
\[
                          \rho_c\le (1/2+o(1))h .                \tag{1}
\]
The same bound holds for the maximum over balanced cuts. We also show that a container allowing nearly this many choices per column is within \(o(h^2)\) cells of one full color class in each column. The choice of color can vary with the column. This argument alone does not select a maximizing cut or a recurrent component.

We give the proof on a square of \(h\) consecutive columns, with \(L=\log h\). It uses the degree reduction from [the double-column argument](double_column_count.md) in the singleton setting. All details of the reduction are included below.

## A four-point obstruction

For every dyadic \(R\) with
\[
               h^{1/20}\le R,\qquad 2R\le h^{1/10},
\]
take all primitive directions \((i,j)\) with \(R\le i,j<2R\). The other side direction is \((-j,i)\). Use every lattice rectangle with these directions contained in the square and occupying four different columns. Choose a corner to omit and replace it by a point of different color in its column. The resulting four-point sets are the edges of a hypergraph \(G\) on the \(h^2\) cells. Keep multiplicities. A transversal consists of one cell in each column, and every legal singleton word is an independent transversal of \(G\).

Write \(\Delta_s\) for the maximum number of edges containing any prescribed \(s\) vertices, counting multiplicities. We claim
\[
     \Delta_1\ll h^3 L,\qquad \Delta_2\ll h^2,\qquad
     \Delta_3\ll h,\qquad \Delta_4\le4.                         \tag{2}
\]
We call the three unchanged points actual corners. All bounds below allow a fixed number of assignments of the prescribed points to their roles.

* A prescribed corner of a rectangle has \(O((h/R)^2)\) pairs of signed side multipliers for a given direction. There are \(O(R^2)\) directions in the scale, so \(O(h^2L)\) rectangles use that corner. A prescribed actual corner permits at most \(h\) choices for the replacement. A prescribed replacement instead permits at most \(h\) choices for the missing row. This proves the first bound.
* If two actual corners are prescribed and they form a side, the primitive directions are fixed and there are \(O(h)\) perpendicular translates. If they form a diagonal, each direction fixes the other corners by orthogonal projection. There are \(O(h^{1/5})\) directions in total. In either case there are at most \(h\) choices for the replacement.
* With just one actual corner and the replacement prescribed, the missing column is known. In each direction the horizontal difference from the actual corner to the missing one is a fixed value of \(a i\), \(-b j\), or \(a i-b j\), where \(a,b\) are the signed side multipliers from that corner. Thus there are \(O(h/R)\) choices for the pair, without another factor for the missing row. Summing over directions gives \(O(\sum_R hR)=O(h^{11/10})\). This completes the pair bound.
* Three actual corners determine the rectangle, leaving at most \(h\) replacements. For **two actual corners and a prescribed replacement**, suppose the two form a side. The missing corner is obtained from one of its endpoints by a perpendicular translation. The horizontal component of that translation is known, and the primitive perpendicular has nonzero horizontal component. This fixes the multiplier for each endpoint choice. If the two form a diagonal, the missing corner lies on its diameter circle and in a prescribed column, leaving at most two possibilities. In either case only boundedly many rectangles are possible.
* For four prescribed points there are at most four choices for the replacement. The other three determine at most one rectangle and its positive-slope primitive direction is unique.

## Finding many rectangles in a dense set

Let \(U\) have at least \(\alpha h^2\) cells for a fixed \(0<\alpha\le1\). For all sufficiently large \(h\) the number of our rectangles contained entirely in \(U\) is at least
\[
                              c_0\alpha^4 h^4 L                \tag{3}
\]
with an absolute \(c_0>0\). We keep the errors to see the range of uniformity.

For one direction the two perpendicular vectors generate a sublattice of index \(i^2+j^2\asymp R^2\), by their determinant. In each coset use the two vectors as coordinate steps. Orthogonal projection bounds the ranges of the new coordinates by \(O(h/R)\). Thus the points in each coset fit in an \(n\)-by-\(n\) box in these coordinates, where \(n=\lceil4h/R\rceil\).

If \(u\) cells of the box belong to \(U\), count ordered rectangles allowing both sides to have zero length as well. For two first coordinates \(a,b\), let \(z_{ab}\) count the common second coordinates. By summing the squares of the counts on second coordinates we get \(\sum_{a,b}z_{ab}\ge u^2/n\). Thus \(\sum_{a,b}z_{ab}^2\ge u^4/n^4\). At most \(2n^3\) choices use a repeated coordinate. Each nondegenerate rectangle was counted four times. Summing over the cosets and using convexity on their occupancies gives at least
\[
                    c_1\alpha^4 h^4/R^2-O(h^3/R)
\]
rectangles in the original square for this direction.

Repeated physical columns can occur only when the positive side multipliers satisfy \(a i=b j\), using the corner from which both signed vertical changes are positive. Coprimality gives \(a=jv,\ b=iv\), with \(O(h/R^2)\) choices of \(v\). This costs at most \(O(h^3/R^2)\) rectangles. Both errors are negligible compared with the main term for fixed \(\alpha\), and uniformly whenever \(h^{-9/10}=o(\alpha^4)\).

At least a fixed positive fraction of the \(R^2\) pairs in the scale are primitive, since the number of nonprimitive pairs is at most
\[
             \sum_{d=2}^{2R}(R/d+1)^2
                    \le \tfrac34 R^2+O(R\log(2R)).
\]
Here \(\sum_{d\ge2}d^{-2}\le1/4+\int_2^\infty x^{-2}\,dx\). Distinct directions give different rectangles. There are order \(L\) scales, proving (3).

For a set \(D\) of available cells, let \(v_x(D)\) be its smaller color count at column \(x\). If at least \(\delta h\) columns have \(v_x(D)\ge\delta h\), restrict \(D\) to those columns. This gives at least \(2\delta^2 h^2\) cells. Each rectangle from (3) allows at least \(\delta h\) conflicting replacements in \(D\) at any one specified omitted corner. It follows that \(|G[D]|\gg_\delta h^5 L\) for fixed \(\delta>0\).

For a quantitative version, if \(\sum_x v_x(D)>\eta h^2\), retain just the columns with \(v_x(D)\ge\eta h/2\). The retained smaller counts sum to at least \(\eta h^2/2\), so there are at least \(\eta h^2\) retained cells of \(D\). Each rectangle in the restriction gives at least \(\eta h/2\) edges of \(G[D]\). Thus for an absolute \(c_2>0\),
\[
         \sum_x v_x(D)>\eta h^2
                 \quad\Longrightarrow\quad
         |G[D]|\ge c_2\eta^5 h^5 L .                           \tag{4}
\]
This holds for fixed \(0<\eta\le1/2\), and also if \(h^{-9/10}=o(\eta^4)\).

## A small record that determines a container

Here is the elementary reduction. On \(N\) vertices let \(H\) be an \(r\)-uniform multihypergraph, \(1\le r\le4\), with
\[
          |H|\ge b N A,\qquad \Delta_s(H)\le A\tau^{s-1}
             \quad(1\le s\le r),\qquad
          N\tau\ge1,\qquad 0<\tau\le \kappa_r b.                     \tag{5}
\]
There are positive constants \(\kappa_r,C_r\) depending only on \(r\) for which the following procedure works. Given membership queries to an independent set \(I\), we can exclude at least \(\kappa_r b N\) vertices outside \(I\), each incident with some edge of \(H\), with at most \(C_rN\tau\) affirmative answers. All queries and exclusions are deterministic given the earlier answers.

For \(r=1\) the support of the edges contains at least \(bN\) vertices and is disjoint from \(I\). For \(r\ge2\) set \(a=2^{-r-3}\). Build an initially empty \((r-1)\)-uniform graph \(H'\) on the same vertices. Stop when either \(|H'|\ge a b N A\tau\) or at least \(bN/4\) vertices have been queried at this level.

Before each query delete from consideration in \(H\) any edge meeting a vertex already queried at this level. Also delete every edge containing an \(s\)-set of degree at least \(A\tau^s\) in \(H'\), for \(1\le s<r\). The first deletion costs at most \(bNA/4\). The second costs at most
\[
 \sum_{s=1}^{r-1}\binom{r-1}{s}\frac{|H'|}{A\tau^s}A\tau^{s-1}
                 \le 2^{r-1}a bNA .
\]
Indeed the sum of the \(s\)-degrees of \(H'\) is \(\binom{r-1}{s}|H'|\). These bounds concern all deletions so far at the current level.

Query a vertex of maximum remaining degree, with fixed tie breaking. It has degree at least \(bA/2\). On an affirmative answer add its current link to \(H'\), retaining multiplicities. Each new edge of \(H'\), with this queried vertex restored, is an edge of \(H\), so \(I\) stays independent in \(H'\). The \(s\)-degree of a set can increase by at most \(\Delta_{s+1}(H)\le A\tau^s\) in one addition. Once it reaches \(A\tau^s\), it cannot increase further. Hence \(\Delta_s(H')\le2A\tau^s\).

There have been at most \(2aN\tau+1\le(2a+1)N\tau\) affirmative answers upon stopping. If the query limit is reached, at least \(bN/8\) answers are negative when \((2a+1)\kappa_r\le1/8\), and these vertices can be excluded. Otherwise apply the reduction inductively to \(H'\) with parameters \(A'=2A\tau,\ b'=ab/2\). It satisfies (5) if \(\kappa_r\le \kappa_{r-1}a/2\). Its excluded vertices are incident to edges of \(H\) as well. Thus it suffices to start with \(\kappa_1=1,\ C_1=1\) for this induction and take
\[
        \kappa_r=\min\{1/(8(2a+1)),\kappa_{r-1}a/2\},\qquad
        C_r=C_{r-1}+2a+1 .
\]
This proves the reduction.

Return to \(G\). Fix \(0<\epsilon<1\). Start with all cells available in \(D\). While \(|G[D]|>\epsilon h^5 L\), use the reduction with \(r=4\), the original \(N=h^2\) vertices (discarded cells are isolated), and
\[
           A=C_0 h^3 L,\qquad \tau=1/(hL^{1/3}),
                        \qquad b=\epsilon/C_0 .
\]
An absolute \(C_0\) suffices in (5) by (2), since the last three degree thresholds are \(C_0 h^2 L^{2/3}, C_0 h L^{1/3}, C_0\). For fixed \(\epsilon\) the remaining parameter inequalities hold for large \(h\). Discard only the vertices excluded by the procedure. Since they are incident to current edges, at least \(\kappa_4 b h^2\) previously available cells are discarded each round. The positive answers over all rounds have union \(S\subseteq I\), with
\[
             |S|\ll \epsilon^{-1}h/L^{1/3},\quad
             I\subseteq D,\quad |G[D]|\le\epsilon h^5 L          \tag{6}
\]
at termination. The **set** \(S\) determines \(D\) without any order information. On replay any queried vertex belongs to \(I\) exactly when it belongs to \(S\), since every positive answer was recorded and every recorded vertex belongs to \(I\). This applies across calls of the induction and across rounds.

For fixed \(\eta>0\), choose \(\epsilon<c_2\eta^5\), then take \(h\) large. By (4) the final set always has \(\sum_x v_x(D)\le\eta h^2\). Equivalently one can obtain a single family with both errors tending to zero. For example take
\[
              \eta=L^{-1/18},\qquad \epsilon=(c_2/2)\eta^5 .
\]
Here (4) still applies and \(\tau/b\to0\) in (5). The constants in (6) are absolute from the fixed-rank induction. This gives simultaneously
\[
     |S|=O(h/L^{1/18}),\qquad |G[D]|=o(h^5 L),\qquad
                          \sum_x v_x(D)\le h^2/L^{1/18}.        \tag{7}
\]

## Counting the transversals and identifying near-optimal choices

Because \(S\) belongs to a transversal, a record of size \(s\) uses distinct columns. There are \(\binom hs\) choices of positions and at most \(h^s\) row lists. Once the record is fixed, those columns are filled. Write \(D_x\) for the available rows in column \(x\), and \(P\) for the set of recorded columns. The remaining number of choices is at most
\[
 \prod_{x\notin P}|D_x|
       \le\prod_{x\notin P}\big(\lceil h/2\rceil+v_x(D)\big)
       \le(h/2)^{h-s}
             \exp\left(1+\frac2h\sum_x v_x(D)\right).            \tag{8}
\]
The \(h^s\) for the recorded rows therefore costs only \(2^s\) after dividing by the baseline \((h/2)^h\). If \(s_0=o(h)\), the position count with these extra factors satisfies
\[
               \sum_{s\le s_0}\binom hs 2^s=\exp(o(h))
\]
by \(\binom hs\le(eh/s)^s\). Equations (7) and (8) bound the number of independent transversals by \((h/2)^h\exp(o(h))\), uniformly in the cut. One could instead use fixed \(\eta,\epsilon\) in (6), obtaining the bound \((h/2)^h\exp(2\eta h+o_\eta(h))\), and then let \(\eta\downarrow0\).

Break a word of length \(n\) into \(\lfloor n/h\rfloor\) full blocks and a remainder of fewer than \(h\) letters. Each full block passes this test. Multiplying the block bound and allowing \(h\) choices per remaining letter gives (1) on taking \(n\)-th roots first at fixed \(h\). For a finite history graph the same estimate applies component by component, since a starting history and the letters determine their path, and the number of starting histories is fixed for that \(h\).

Finally, suppose a sequence of records allows at least
\[
                      (h/2)^{h-s}\exp(-o(h))
\]
choices on its unrecorded columns, even if we only use the product upper bound as the measure of its capacity. By the arithmetic-geometric mean inequality \(|D|\ge(1/2-o(1))h^2\). For each column take the entire color class with larger count in \(D_x\), breaking ties in a fixed manner. Their union \(D^*\) satisfies
\[
          |D\mathbin{\triangle}D^*|
            = |D^*|-|D|+2\sum_x v_x(D)=o(h^2) ,
\]
since \(|D^*|\le h\lceil h/2\rceil\). This is a conclusion about the available cells of a near-optimal container. It gives no restriction on how often the preferred color changes from column to column.

For actual transversals, fix \(\gamma>0\). In (8) weight every minority choice on an unrecorded column by two. The bound still holds with \(2\sum_x v_x(D)/h\) replaced by \(4\sum_x v_x(D)/h=o(h)\). Thus the number differing from their own preferred color sequence at least \(\gamma h\) times is at most \((h/2)^h\exp(-\gamma h\log2+o(h))\), allowing all \(s=o(h)\) recorded columns as possible exceptions. This last estimate counts exceptional words and does not assert that every word is close to one predetermined sequence.
