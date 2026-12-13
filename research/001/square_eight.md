# The 8 by 8 square

I get
\[
 f(8,8)=17,\qquad a_8(8)=8.
\]
Here I count labelled blackouts. Up to the eight symmetries of the square there is one optimum. This is a finite exhaustive calculation. The source is [square_eight.cs](square_eight.cs). I did not produce a separate SAT proof.

The representative, read from left to right as sets of rows numbered from 1, is
\[
 48,\quad18,\quad78,\quad7,\quad7,\quad567,\quad2345,\quad12.
\]
The lower bound in [the supplement](../../papers/extremal/supplement.tex) uses this blackout. What I prove here is that every optimum is one of its images and adding a point to any 17-point blackout is impossible.

## Exclusions

Write \(S\) for the black points. Distinct rectangles \(A,B\) collide precisely when \(A\triangle B\subseteq S\). Thus validity passes to every subset of \(S\). Restricting to a smaller rectangular board also preserves validity, since every pair of rectangles on the smaller board occurs on the larger board.

I list rectangles in two ways. In the first, group all pairs of distinct points by their sum and squared distance. Any two different pairs in one group give the diagonals of a rectangle. They are disjoint since a common endpoint and the sum determine the other endpoint. The second list comes from all perpendicular pairs of nonzero sides at each pivot whose fourth point lies on the board. The two lists agree and have 1,192 distinct rectangles.

For every pair of rectangles I form its symmetric difference. Among these differences there are 4,360 distinct four-sets. The code checks that **each rectangle itself belongs to this family**. In particular a valid board has no hidden rectangle. Two distinct rectangles share at most two points, since three corners determine their right angle and the remaining corner. This leaves just two exclusions.

1. No four-set on the list is black.
2. No two triples of black corners claim the same fourth point.

Indeed, a collision with at least two visible points has a four-point difference. A collision with a singleton presentation is exactly a repeated claim, and the empty presentation is impossible. Conversely, either exclusion failing gives two equal presentations. For repeated claims these are both the claimed singleton or both empty. The two triples come from distinct rectangles because they omit the same point.

For each ordered triple I store the union of possible fourth points for the first exclusion and the unique fourth point, if any, for a rectangle. When adding \(p\), the new triples consist of \(p\) and two earlier points. I reject a repeated claim immediately. Every fourth point prohibited by one of the new triples stays prohibited on this branch. If a four-set ever becomes black, its last point was prohibited by the first three. The stack is shared between recursive calls. A call with \(k\) points uses only its first \(k\) entries and writes from entry \(k\) onwards, with indices starting at zero.

## Exhaustiveness

I do not quotient by symmetries. For a fixed target \(t\), the state records the set \(U\) of unassigned columns, the number \(k\) of points so far and an upper bound \(b\) on the size of every remaining column.

For \(b=8,7,\ldots,3\), place the columns of size exactly \(b\) in increasing column order. At any stage one can instead declare there are no more such columns and decrease \(b\) by one. For the next choice \(x\) of a column of size \(b\), the necessary bound is
\[
 t-k\le (b-1)|U|+|\{j\in U:j\ge x\}|.
\]
All earlier unassigned columns have size at most \(b-1\). The bound only decreases as \(x\) increases, so failure ends the loop. Every subset of \(b\) available points is tried in the chosen column.

Once \(b=2\), take the unassigned column with the fewest available points, breaking ties by index. Write \(c_j\) for the number available in column \(j\), capped at 2. Try all available subsets in column \(x\) of sizes from
\[
 \max(0,t-k-\textstyle\sum_{j\in U\setminus\{x\}}c_j)
 \quad\text{to}\quad
 \min(t-k,c_x).
\]
At \(k=t\), all unassigned columns are empty. Each possible board has a unique sequence of these choices. The last check compares all 1,192 presentations directly and rejects duplicate output masks as an error.

## Replay

In PowerShell 7.3 or newer run the following from the repository root.

~~~powershell
Add-Type -Path (Resolve-Path research/001/square_eight.cs) -CompilerOptions '/optimize'
foreach ($t in 17,18) {
    $search = [SquareEight]::new($t)
    $search.Run()
    $search.Boards()
}
~~~

The visit counts are calls of the recursive search indexed by the number of assigned columns from 0 through 8. Decreasing the size bound counts as a fresh call, even if no new column was assigned.

~~~
t=17  7,5928,581985,8260715,29067670,121774892,45561732,341878,8
t=18  6,5816,567169,7502053,15813068,24712412,1149004,112,0
~~~

With zero-based coordinates \((x,y)\) for column and row, bit \(8x+y\) indicates a black point. At 17 the output in hexadecimal is

~~~
031E704040C08188
073C20604140C082
11810302020E78C0
4103028206043CE0
82C0404160203C07
8881C04040701E03
C0780E0202038111
E03C040682020341
~~~

The four rotations of the first mask and their reflections give exactly this list. At 18 the output is empty. In fact the 17-point run suffices, as a valid set of 18 points would give 18 distinct valid sets of 17 by deleting one point at a time.
