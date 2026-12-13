# Splitting the 20-point search on the 9 by 9 square

The [nine-column argument](nine_columns.md) leaves two possible values, 19 and 20. This file explains how to split the remaining existence test. The [source](nine_twenty.cs) alone supplies no conclusion about the full test.

The [completed search](nine_complete.md) gives the per-mask visit counts and excludes 20 points.

## Coverage

Number columns and rows from 0 to 8. Write \(a,b\) for the two extreme column masks, with the top cell at bit 0, and \(c,d\) for the top and bottom row masks, with the left cell at bit 0. Removing an extreme row or column leaves at most \(f(8,9)=18\) points. Every one of the four masks therefore has at least two set bits.

By a dihedral symmetry choose \(a\) least among the four masks and their bit reversals. This accounts for all eight directed sides. The two extreme columns are distinct since otherwise their common rows give a hidden rectangle. Thus \(a<b\). If two extreme lines through a corner have size 2 and the corner is black, deleting both leaves 17 points in an 8 by 8 square. The [extension table](nine_columns.md) rules this out on 20 points. In the code, such a black corner on a size-2 column raises the minimum size of its boundary row to 3.

For each fixed \(a\) and half-open interval of \(b\), the search tries all pairs of extreme columns satisfying these restrictions and all compatible choices of the two extreme rows. It then searches the interior with the same exclusions as in [the eight-square calculation](square_eight.md). A common corner belongs to its column before its row is fixed, so each row enumeration gets its corner bits from the existing mask. Both boundary rows are frozen before any interior choices.

For the recursive phase of maximum column size \(k\ge3\), let \(r_x\) be the number of still available interior points in each unassigned column \(x\). Put
\[
 L=\sum_x\min(k-1,r_x).
\]
Let \(Q\) consist of those columns still eligible to be the next size-\(k\) column, meaning \(r_x\ge k\) and \(x\) follows all size-\(k\) columns already assigned. At most \(L+|Q|\) points can remain to be placed. On passing over a possible next size-\(k\) column the search drops that column from \(Q\). If the size bound falls to \(k-1\), at most \(L\) more points can be placed. These tests can only discard branches that cannot reach 20.

A complete negative computation must cover all \(0\le a<b<512\), allowing the stated skips. Chunks for which \(a\) has fewer than 2 set bits or exceeds its reversal are empty. The solver also skips \(b\) with fewer than 2 set bits or \(a>\operatorname{rev}(b)\). Ties between a directed column mask and a directed row mask may retain more than one orientation. Thus a positive result establishes existence directly, but summing the solution fields would not give the labelled count.

## Interface and checks

In PowerShell 7.3 or newer, run from the repository root.

~~~powershell
Add-Type -Path (Resolve-Path research/001/nine_twenty.cs) -CompilerOptions '/optimize'
$q = [NineTwenty]::new()
$q.RunChunk(71,255,384)
$q.RunChunk(71,384,512)
$q.RunChunk(71,255,512)
~~~

The second and third arguments are the inclusive lower and exclusive upper limits on \(b\). Reuse the instance for successive calls within one worker. Distinct concurrent workers need separate instances. The return value is a single line. The visits field counts calls of the interior recursion. The boards field lists hexadecimal masks with bit \(9x+y\) for a black point at column \(x\) and row \(y\), separated by commas. Every output mask passes a direct comparison of all 2,044 presentations.

~~~
solutions=0 visits=873041 boards=
solutions=0 visits=181093 boards=
solutions=0 visits=1054134 boards=
~~~

I also ran the original nine-row code at target 20 with the two boundary-column loops restricted to \(a=71,\ 255\le b<512\). It reported zero solutions, with 80,982 starts of the interior search. Its internal visit counts differ because it uses looser capacity bounds and omits the corner restriction.

For a positive control I ran the interior recursion on a rotated and reflected copy of the 19-point witness. I temporarily set the target to 19, allowed singletons at the boundary, removed the 20-point corner restriction, and fixed \((a,b,c,d)=(1,260,3,384)\). The answer was one mask, 104C020104C0201E01E01, in 341,639 visits. This control is separate from the 20-point search.

An optional constructor argument is the absolute path of a stop file. When it exists the computation throws an OperationCanceledException on entry, before a new eligible right column or after a block of \(2^{19}\) recursive visits. Discard any interrupted chunk and repeat it from the beginning.
