# Three more exact widths on seven rows

I obtain the following values by a finite search with the [segment characterization](segment_class_optimization.md).

| Width | Maximum | Witness, with rows numbered from one |
|---:|---:|---|
| 10 | 18 | 7,2456,1,1,34,13,1,15,17,67 |
| 11 | 20 | 123,345,56,7,7,7,47,67,6,26,17 |
| 12 | 21 | 123,34,45,56,6,6,7,7,167,6,25,47 |

The first and last words are from the [previous check](seven_row_examples.py). The middle word has two triples. It gives 1,680 distinct presentations on the 1,680 rectangles. Its black column masks, starting with the low bit for row one, are \(7,28,48,64,64,64,72,96,32,34,65\). Thus an exclusion restricted to doubles and singletons misses the answer at width 11.

## Column counts and boundary conditions

I use the [seven by nine result](seven_row_threshold.md#nine-columns) that \(f(7,9)=17\), including its computer-assisted upper bound. The same note proves the following facts for seven rows. Write \(u\) for the number of nonempty columns, \(e=|S|-u\). Then \(e\le12\). For \(e\ge9\) there are only empty columns, singletons, doubles and triples. If there are \(t\ge1\) triples then \(e\le11-t\). In particular \(e\ge10\) allows at most one triple and \(e\ge11\) allows none. If the numbers of singletons, doubles and blanks are \(s,d,z\), then
\[
                    e=d+2t,\qquad m=z+s+d+t .
\]

It suffices to exclude one more point than the stated maximum since subsets of valid blackouts are valid. At width 10 a set of size 19 would have at least two points in each end column by deleting the other nine columns from the count. Here \(e=9+z\). For \(z=0\), \(t=0,1,2\) give \(s=1+t\). For \(z=1\) there must be one triple and no singleton. For \(z\ge2\) there would have to be more doubles than occupied columns. The search below excludes each of the four cases.

At width 11 a set of size 21 would now have at least three points in each end column since \(f(7,10)=18\). But \(e\ge10\), so two triples are impossible. This proves the middle entry using the displayed witness.

At width 12 a set of size 22 again needs at least two points in each end column and \(e=10+z\). With no blanks the possibilities are \(t=0,1\) and \(s=2+t\). With one blank there are eleven doubles. More blanks are impossible. The same search excludes all three cases.

## How the search works

The [checker](seven_defect.cs) takes parameters \(m,t,s,z\) and infers \(d\). It places the triples in increasing order of column, then fills each remaining column from left to right. Interpreting a triple as its three row pairs, no new pair may be repeated or have an old common neighbor. The latter test would give an owner triangle with three different owners, an axis obstruction. An unused double already joining two rows with a common neighbor can never be used, so the number of remaining candidate doubles must cover the outstanding quota.

Column reflection puts the sum of the first and last triple positions at most \(m-1\) in zero-based indexing. With one triple its position is at most \((m-1)/2\). After this choice row reflection puts the first triple mask at most its reflection. When there are no triples, the first column is a double and the same row reflection convention is used there. No comparison in this paragraph removes both members of a reflection orbit.

For each unordered segment record the side key and diagonal key of the segment characterization. A new black segment is excluded if it shares a key with a black segment, or if some grid segment has its side key and the old diagonal key or vice versa. These are exactly the conflicts in the induced matching test. The two nested loops defining `conflicts` include shared keys by permitting the intermediate segment to equal either end. Sharing a key would make a fully black rectangle, impossible [in these dimensions](../../papers/extremal/sections/sec4_windows.tex). The other conflicts give duplicate presentations. When inserting a point the checker tests the new segments against all existing black segments, then updates the counters of forbidden segments.

For each black diagonal, mark its alternative diagonals as pairs of mates. A marked pair with one black endpoint gives a claim on the other point by a rectangle with three black corners. When adding a point the new claims come either from its old mates or from the mates introduced by the new black diagonals. Reject any double claim. Two different alternatives cannot mark the same pair on a surviving branch because that would already give two black diagonals in one class. Nor can a new diagonal give a mate pair incident to its own endpoint. Thus removing a diagonal undoes exactly its own mate marks. Even in a partial assignment every rejection uses only points already black. The search needs only necessity of the tests for its upper bounds.

## Replay

Run from the checkout in PowerShell 7 on .NET 7 or later. The search is an exhaustive computation without a separate proof log. The counts are visits to the routine that places the remaining columns, including its initial call at depth \(t\). Summing the array of depths gives the reported count. There are no leaves at depth \(m\) in the seven excluded cases.

~~~powershell
Add-Type -Path research/001/seven_defect.cs -CompilerOptions '/optimize'
[SevenDefect]::new(10).Test(0,1,0)
[SevenDefect]::new(10).Test(1,2,0)
[SevenDefect]::new(10).Test(2,3,0)
[SevenDefect]::new(10).Test(1,0,1)
[SevenDefect]::new(12).Test(0,2,0)
[SevenDefect]::new(12).Test(1,3,0)
[SevenDefect]::new(12).Test(0,0,1)
[SevenDefect]::new(11).Test(2,4,0)
~~~

| \(m\) | \(t\) | \(s\) | \(z\) | Visits |
|---:|---:|---:|---:|---:|
| 10 | 0 | 1 | 0 | 835815 |
| 10 | 1 | 2 | 0 | 2867053 |
| 10 | 2 | 3 | 0 | 27947942 |
| 10 | 1 | 0 | 1 | 545326 |
| 12 | 0 | 2 | 0 | 6173591 |
| 12 | 1 | 3 | 0 | 14327932 |
| 12 | 0 | 0 | 1 | 807165 |

The last command is a positive control. To verify the three witnesses separately, run the following Python from the checkout.

~~~python
import sys
sys.path.insert(0, 'research/001')
from seven_row_examples import WITNESSES, check
check(10, WITNESSES[10])
check(11, '123,345,56,7,7,7,47,67,6,26,17')
check(12, WITNESSES[12])
~~~
