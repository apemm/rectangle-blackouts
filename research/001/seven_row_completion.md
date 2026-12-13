# The size formula for seven rows

I get the following formula for every integer \(m\ge1\).
\[
 \boxed{\displaystyle f(7,m)=m+6+
          \#\{b\in\{4,8,11,13,18,21\}: b\le m\}.}               \tag{1}
\]
The proof uses finite searches. There are replay programs for the new exclusions and no separate proof logs. The result concerns maximum size. It gives no formula for the number of maximizing sets.

| Widths | \(f(7,m)-m\) |
|---:|---:|
| 1–3 | 6 |
| 4–7 | 7 |
| 8–10 | 8 |
| 11–12 | 9 |
| 13–17 | 10 |
| 18–20 | 11 |
| 21 and above | 12 |

The [extremal supplement](../../papers/extremal/supplement.tex) gives widths through 8, using transposition below 7, and every width from 21 on. The [seven-row threshold computation](seven_row_threshold.md) gives width 9, width 20 and the strict upper bound \(f(7,19)<31\). The [segment computation](seven_defect.md) gives widths 10 through 12, including the jump \(f(7,11)=20\) attained by two triples. I supply widths 13 through 19 here. In particular all attainable cardinalities on seven rows are the integers from zero through (1), since revealing black points preserves validity.

## Two witnesses

Use the following words, with rows numbered from one.

~~~
17   2,1,1,1,123,34,45,56,6,67,7,6,5,47,36,15,17
19   1,23,34,45,56,7,7,47,67,6,16,1,1,7,14,6,36,27,12
~~~

Taking the rightmost \(m\) columns of the first word gives \(m+10\) points at \(13\le m\le17\). For the second word one gets \(m+11\) at \(m=18,19\). The first four columns of the first word are singletons. The first column of the second word is also a singleton. Thus cropping has the claimed cost and preserves validity. I checked all presentations also on each of the crops.

A separate search shows that every optimal word at width 13 needs a triple. This also illustrates why reducing to doubles and singletons too early loses solutions. I give the replay below.

## Excluding larger sets

Write \(e\) for the number of black points less the number of occupied columns. A column with at least three black points implies \(e\le6+q_4=10\) by the [row-deletion bound](near_saturation_staircase.md). Thus any set of size \(m+11\) or more has columns of size at most two. For width 13 a set with 24 points would therefore leave at least 22 after deleting the first column, contrary to \(f(7,12)=21\).

Induct on \(14\le m\le17\), having already proved \(f(7,m-1)=m-1+10\). It suffices to exclude size \(m+11\). Each end column must then be a double, since deleting it gives a board of width \(m-1\). Let \(z\) be the number of blanks. By the [row bound](../../papers/extremal/sections/sec3_rowbound.tex) the graph of double labels is simple and triangle-free, with \(11+z\) edges and at most 12. Hence \(z=0,1\).

A triangle-free graph with 11 or 12 edges on seven rows is bipartite. A shortest odd cycle of length seven would be chordless. For one of length five each of the two outside vertices could have at most two neighbors on it, giving at most ten edges. A bipartition supporting eleven edges has sizes three and four. Thus the two possibilities are

* eleven doubles forming \(K_{3,4}\) with one omitted edge and \(m-11\) singletons,
* twelve doubles forming \(K_{3,4}\), one blank and \(m-13\) singletons.

The search below excludes both at each of these four widths. This completes the induction. At width 18 a set of 30 points would have at most two points in its first column and at least 28 in the remaining 17, contradicting \(f(7,17)=27\). At width 19 use the two independent encodings of the exclusion at size 31 in the threshold computation. The two witnesses above now give equality throughout.

## The segment search

The [checker](seven_edge_omission.cs) uses the [induced matching and fourth-corner tests](segment_class_optimization.md). Every rejection is necessary for validity. We need only the exclusion direction. Here are the tests in detail.

1. A segment on two black points occupies its side and diagonal classes. Two such segments conflict if they share a class or a grid segment has one of their side classes and the other diagonal class. The former would give a hidden rectangle, forbidden [in these dimensions](../../papers/extremal/sections/sec4_windows.tex). The latter gives two identical presentations. The code forms the conflict lists by traversing side then diagonal classes and in the reverse order. All distinct pairs of conflicting segments have four different endpoints, which is also checked in the code. For each choice of three of these endpoints the fourth is inserted into a mask of forbidden black points. Each newly black point activates the masks for all triples containing it and two earlier black points.
2. A separate table gives the remaining point of any rectangle with three corners specified, determined by the two diagonals. Each such point is called claimed once the three corners are black. A duplicate claim gives equal presentations. The claimed point cannot be black either. The code distinguishes tilted claims by the three black corners having three distinct rows or three distinct columns. An axis triple has exactly two of each. A tilted triple has the two nonaxial legs through its right angle, so only the two leaves could share a row or a column, and they cannot share both.
3. A tilted claim in row \(y\) of a column black in row \(r\) forbids a double on \(yr\) anywhere. Its owner would give an axis rectangle presenting just the claimed point. This is tested in both insertion orders, when making a claim and when adding a black point to a column with an earlier claim. A future double cannot contain a tilted claim for the full cut. With one missing edge a double can contain at most one tilted claim. Indeed a white row must be joined to the double's opposite-part member by the omitted pair. Two different white rows could only require the same omitted pair if the double itself were that pair, which is impossible.
4. A black segment of nonzero horizontal span with the same length and midpoint as a vertical diagonal between rows \(y,z\) forbids an owner of \(yz\). Such an owner either completes a hidden rectangle at that column or yields the competing axis rectangle at another column. The code marks this exclusion using equal squared lengths, equal row sums and an integral column midpoint. The common column lies in the grid because it is the midpoint of the two black columns.
5. The state records all 35 candidate cuts as a bit set. A cut must contain every selected pair and still have at least \(11+z\) possible edges. A selected edge cannot repeat or close a triangle. Adding an edge also excludes the pairs that would close triangles with it and one earlier edge. The union of the surviving cut masks bounds the final owner set from above. For each remaining column the available rows bound its possible double labels, subject to the tilted claims of step 3. The union of these label sets must cover all unused doubles of the eventual graph. Too few available columns, too few distinct labels, an impossible last double, or more forced blanks than the blank allowance ends the branch. The same cut test is applied again with the smaller label set. These estimates ignore interactions between future columns.
6. Read columns in order. With eleven doubles one may put at least six of them among the first \(\lceil m/2\rceil\) columns by reflection. With twelve one may put at least six in the first \(\lfloor m/2\rfloor\), since the two disjoint end intervals of this length exclude at most one double in the middle. Reject a prefix using too many nondoubles for this to be possible. Then use row reflection to make the first double mask at most its reflection. This independent reflection does not move the double columns.

The remaining moves at a column try each available row pair, and away from the two ends try each allowed singleton and the blank if the corresponding quota is positive. The row masks are independent of the numbering of the cut. Both orientations of a surviving cut give the same search, since the side of size three specifies it. At width 18 the program also found the rightmost 18 columns of the second witness as a positive control.

## Replay

From the checkout, in PowerShell 7 with .NET 7 or later, run

~~~powershell
Add-Type -Path research/001/seven_edge_omission.cs -CompilerOptions '/optimize'
foreach ($width in 14..17) {
    [SevenEdgeOmission]::new($width).Test(0)
    [SevenEdgeOmission]::new($width).Test(1)
}
[SevenEdgeOmission]::new(18).Test(0)
~~~

The argument to the test is the number of blanks. A visit is a call to the search on a prefix, including the empty prefix and those stopped immediately by the reflection bound. The eight excluded cases gave the following visit counts.

| Width | No blank | One blank |
|---:|---:|---:|
| 14 | 811627 | 469317 |
| 15 | 4465514 | 680481 |
| 16 | 4483601 | 5870185 |
| 17 | 22932492 | 6107831 |

As an independent check at width 9, a set of size 18 needs two points at each end by \(f(7,8)=16\). The [nine-column analysis](seven_row_threshold.md#nine-columns) proves that it has no blanks and equally many triples and singletons, at most two of each. These three runs of the earlier segment program also gave no solution.

~~~powershell
Add-Type -Path research/001/seven_defect.cs -CompilerOptions '/optimize'
[SevenDefect]::new(9).Test(0,0,0)
[SevenDefect]::new(9).Test(1,1,0)
[SevenDefect]::new(9).Test(2,2,0)
~~~

At width 13 suppose a set of size 23 has no triple. Its excess is at least 10, so it has no larger column either. Both ends are doubles by the value at width 12. There are ten doubles with no blanks, or eleven with one blank. Twelve doubles with two blanks would require fourteen columns. The following two runs of the earlier program excluded both possibilities. Thus every optimum there has a triple, necessarily just one by the triple bound in the nine-column analysis.

~~~powershell
[SevenDefect]::new(13).Test(0,3,0)
[SevenDefect]::new(13).Test(0,1,1)
~~~

To check the witnesses from the definition, run the following Python from the same directory. The two rectangle generators must agree and all presentations must be different.

~~~python
import sys
sys.path.insert(0, 'research/001')
from seven_row_examples import check
for left, last, word in [
    (13, 17, '2,1,1,1,123,34,45,56,6,67,7,6,5,47,36,15,17'),
    (18, 19, '1,23,34,45,56,7,7,47,67,6,16,1,1,7,14,6,36,27,12'),
]:
    columns = word.split(',')
    for m in range(left, last+1):
        check(m, ','.join(columns[-m:]))
~~~

The numbers of rectangles in increasing width order are \(2333,2691,3070,3470,3891,4333,4796\).
