# An extreme row with two black points on the 8 by 10 grid

I exclude a 20-point blackout with two points in an extreme row. Together with the [other boundary cases](eight_ten.md) this gives \(f(8,10)=19\). This part of the proof takes nine finite searches. The [crop enumeration](seven_ten_count.md) also checks every two-point extension of all 8,630 labeled optima on seven rows. The [program](eight_ten_pairs.cs) keeps the geometry of the 8 by 10 grid while assigning the first seven rows.

## Reducing to nine cases

Reflect rows if necessary so the exceptional row is row 8. The first seven rows contain 18 black points. Every end column of the full grid contains at least two points since [\(f(8,9)=18\)](nine_columns.md). Thus both end columns of the crop are occupied, and if one is a singleton it must receive a point in row 8.

The following argument takes place in the crop. No row pair occurs in two different columns, since that would give a hidden rectangle. Nor can all three pairs on three rows have different owner columns. For example, with pairs \(ab,bc,ac\) in columns \(i,j,k\), the rectangles on rows \(a,b\) and columns \(i,k\) and rows \(b,c\) and columns \(j,k\) agree at the only possibly visible point \((k,b)\) and have no other visible point. Two pairs with the same owner already put all three rows in that column. Thus, on choosing one spanning tree per nonempty column, the union is a simple triangle-free graph. The number of tree edges is
\[
                      e=18-(10-z)=8+z,
\]
where \(z\) counts empty columns.

If a column has row set \(T\) of size \(l\), any other column meeting \(T\) contains just one of its rows. Each row outside \(T\) occurs in at most one column meeting \(T\). Indeed, two occurrences with the same row of \(T\) repeat a pair, and two with different rows of \(T\) give a triangle with three owners. Choose the tree of each mixed column to have one crossing edge and a tree on its outside rows. This gives the [row-deletion bound](near_saturation_staircase.md)
\[
 e\le (l-1)+(7-l)+\left\lfloor(7-l)^2/4\right\rfloor.
\]
Consequently \(l\le4\).

If there is a column of size 4, equality holds and \(z=0\). The three outside rows must meet \(T\) in three different mixed columns. Each mixed column is therefore a double. The columns on the outside rows alone contribute exactly two tree edges, either two doubles or one triple. In particular there is exactly one column of size 4.

Otherwise let \(t\) be the number of triples. For \(t\ge1\) I use the [triple bound](seven_row_threshold.md#nine-columns), which also applies at \(e=8\). To check it, fix one triple \(T\) and let \(b,c\) count other triples meeting it and disjoint from it respectively. There are at most \(4-b\) crossing edges since a mixed triple uses two outside rows. Also \(c\le1\) since two triples on four rows would share a pair. There are at most \(4-c\) edges internal to the outside rows. Indeed if there were four, their graph would be \(K_{2,2}\). A triple on those four rows would supply a two-edge path. Replacing an edge of that path by the edge between its ends would create a triangle with the fourth vertex, impossible for any choice of the trees. Hence
\[
                 e\le 2+(4-b)+(4-c)=11-t .
\]
If \(z\ge2\), this would allow at most one triple, including the case \(t=0\), whence \(e\le(10-z)+1<8+z\). Thus \(z=0,1\) and \(0\le t\le3-z\).

Writing \(q\) for the number of size-4 columns, the remaining counts of doubles and singletons are
\[
                 d=8+z-3q-2t,\qquad s=10-q-t-d-z.
\]
This proves the list in the table below. It uses no restriction on the other extreme row.

## Testing the last row while filling the crop

The search uses the [four-set and completion exclusions](square_eight.md#exclusions) on all 80 cells. The rectangle lists obtained from diagonals and perpendicular sides agree. There are 1,944 rectangles and 7,428 four-point symmetric differences. The latter include every rectangle. A newly inserted point activates all triples containing it and two earlier points. The fourth point of a four-set is excluded, as is the fourth point of a rectangle. A repeated claim on the same fourth point also rejects the branch. The current points occupy the prefix of a shared stack of length given by the state. Extensions write only beyond that prefix.

The program keeps all \(\binom{10}2=45\) possible pairs in the last row as bits of one integer. A pair is removed in any of the following circumstances.

* One of its cells is individually excluded.
* A four-set consists of that pair and two points already in the crop. The table called **block** records the row-8 pairs excluded by each pair of crop points.
* The pair omits an end column known to be a singleton in the crop.

In the last test a column set aside for a singleton or blank at an end must be a singleton. Empty end columns cannot occur. Every deletion is necessary. At the end I try inserting both cells of every surviving pair, using the same exclusions, and compare all presentations directly for any output.

## Order of the search

1. Place the size-4 column, if present, and then the triples, in increasing position within a size. With a size-4 column, reflection puts it in the first five positions. Otherwise if triples occur, reflection puts the sum of the first and last triple positions at most 9, with positions numbered from zero. In particular the first is in the first five positions. No further reflection is needed.
2. Maintain the graph of all owned row pairs, including every pair inside a triple or larger column. A candidate pair is ineligible if already owned or if its ends have a common neighbor. A new column must have all its pairs eligible. For a chosen row set \(A\), let \(B\) be the union of its old neighborhoods. The sets are disjoint because \(A\) contains no previously owned pair. Remove every pair within \(A\) and across \(A,B\) from eligibility. Indeed if \(b\in B\) is adjacent to \(a\in A\), then \(ab\) is already used and \(ba'\) for every other \(a'\in A\) would complete a triangle with three owners. This explains the table called **cross**.
3. For each undecided column take the list of still eligible doubles contained in its available rows. Both the number of nonempty lists and the size of their union must cover the remaining double quota. Select a shortest list, breaking ties by position. Try each listed double. Also try deferring that column to the singleton and blank search if the other lists could still cover the quota. A column with no available row must be blank. Reject it if this is prohibited.
4. When no doubles remain, process the remaining columns in order of fewest available rows. Try a blank when permitted and each available singleton when the other columns can still hold the required blanks. Once the full crop is assigned, perform the last-row check.

All availability lists can overestimate the actual possibilities. Nothing eliminated by a necessary condition is needed in a valid extension.

## Results and replay

Each visit is a call to **Tall**, **Doubles** or **Singles**, including calls at transitions between those stages. The times in seconds are from one run with one worker at idle priority and exclude table construction. Every profile completed with zero solutions.

| \(q\) | \(t\) | \(z\) | \(d\) | \(s\) | Visits | Seconds |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 3 | 5 | 4,014,483 | 0.87 |
| 1 | 0 | 0 | 5 | 4 | 12,509,280 | 3.69 |
| 0 | 3 | 0 | 2 | 5 | 6,746,221 | 1.53 |
| 0 | 2 | 0 | 4 | 4 | 74,086,695 | 22.67 |
| 0 | 1 | 0 | 6 | 3 | 58,628,050 | 25.58 |
| 0 | 0 | 0 | 8 | 2 | 17,692,668 | 8.93 |
| 0 | 2 | 1 | 5 | 2 | 18,922,719 | 6.06 |
| 0 | 1 | 1 | 7 | 1 | 8,874,698 | 3.57 |
| 0 | 0 | 1 | 9 | 0 | 1,670,659 | 0.69 |
| | | | | Total | 203,145,473 | 73.59 |

From the repository root in PowerShell 7.3 or newer, run

~~~powershell
Add-Type -Path (Resolve-Path research/001/eight_ten_pairs.cs) -CompilerOptions '/optimize'
$test = [SevenTenFill]::new()
foreach ($q in 1,0) {
    foreach ($z in 0..(1-$q)) {
        foreach ($t in (3-$z-2*$q)..0) {
            $answer = $test.Run($q,$t,$z)
            if ($answer -notmatch '^complete .* solutions=0 masks=$') { throw $answer }
            $answer
        }
    }
}
~~~

The optional fourth argument limits the number of visits per profile. My runs used a cap of one billion, above every reported count. The replay omits the cap. An interrupted result gives no exclusion.

As a positive control I temporarily changed the target to 19, the crop size to 17, and the 8 in the formula for \(d\) to 7. I restricted the crop to mask 120A0848014028250141, using bit \(8x+y\) for column \(x\) and row \(y\), both from zero. This is the crop of the reflected 19-point example. With \(q=0,t=1,z=0\), the two masks 920A08480140282501C1 and 920A0848014028258141 survived. The same two masks result from testing the 45 possible pairs by comparing all presentations directly.
