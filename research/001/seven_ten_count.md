# Counting the seven by ten optima and their one-row extensions

12 December 2026

The [seven-row formula](seven_row_completion.md) gives \(f(7,10)=18\). Counting labeled boards, I find
\[
                           \boxed{a_7(10)=8630.}
\]
Exactly 4,146 of these optima stay valid when an empty eighth row is added on a specified side. There are 1,030 extensions by a single black point on that row, and no extensions by two. In particular there are exactly 2,028 labeled optima on the \(8\times10\) grid with a singleton in at least one of the two extreme rows. This is only part of \(a_8(10)\).

## Enumeration

Use the nine profiles from [the two-point extension search](eight_ten_pairs.md). Its classification of crops used only the 18-point size and seven-row geometry. Both end columns are occupied because deleting an empty end would contradict \(f(7,9)=17\). The new search uses the same [source](eight_ten_pairs.cs) with the second constructor argument set to true. It deletes every rectangle meeting row 8 **before** making the tables of exclusions, does not require end singletons to acquire a point in row 8, and saves the 18-point crop directly. In particular the pair filter cannot remove any crop. It has no forbidden pairs or individual cells in row 8 and all 45 choices stay available.

The completeness proof of the search therefore applies to every optimal crop. Each output also has every one of its 1,385 visible corner sets checked directly. The only symmetry restriction used is reversal of column order, and that restriction allows ties. To undo it, take the set union of the outputs with all their column reversals, without multiplying a count by two. Distinct profiles cannot overlap. The following table distinguishes the raw counts and these labeled counts. The last two columns count extensions at one specified end.

| Four-point columns | Triples | Blanks | Visits | Raw | Labeled | Empty row | Singleton row |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 4,635,899 | 202 | 404 | 194 | 52 |
| 1 | 0 | 0 | 15,339,561 | 1,082 | 2,164 | 1,040 | 232 |
| 0 | 3 | 0 | 7,825,240 | 480 | 620 | 310 | 76 |
| 0 | 2 | 0 | 92,563,597 | 2,908 | 4,164 | 2,034 | 526 |
| 0 | 1 | 0 | 79,039,911 | 566 | 1,132 | 504 | 130 |
| 0 | 0 | 0 | 22,451,308 | 42 | 42 | 16 | 4 |
| 0 | 2 | 1 | 21,731,651 | 48 | 80 | 32 | 4 |
| 0 | 1 | 1 | 10,073,278 | 12 | 24 | 16 | 6 |
| 0 | 0 | 1 | 1,814,723 | 0 | 0 | 0 | 0 |

The tall columns account for 8,588 of 8,630 boards. In particular an enumeration restricted to doubles and singletons would recover the maximum at this width and miss over 99 percent of the optima.

## Testing the extensions

Use [the new-row criterion](row_extension.md) at sizes zero, one and two. The [checker](seven_ten_count.py) constructs all 1,944 rectangles of the larger grid by perpendicular sides. Group them according to their visible sets outside the last row. In each group compare the last-row sets of all pairs. A zero symmetric difference makes even the empty extension impossible. A difference of size one forbids that individual cell. If two individual choices survive, their pair must itself occur as a difference of size two for the joint extension to be impossible. The program verifies this for every such pair. It also checks all presentations for every surviving singleton extension.

Among the 4,146 crops that still work with an empty last row, the numbers allowing exactly \(0,1,2,3\) singleton choices are \(3192,880,72,2\), respectively. No other numbers occur. Thus
\[
                          880+2\cdot72+3\cdot2=1030.
\]
Each such extension is optimal by [the eight-row maximum](eight_ten.md). Conversely every 19-point board with that end row a singleton leaves one of our 18-point crops upon deletion. Of the 1,030 extensions, 32 have both extreme rows singletons. Row reflection and inclusion-exclusion now give \(2\cdot1030-32=2028\).

The absence of two-point extensions independently checks the supplemental exclusion using the same profile search with different tables and a separate final comparison. The visit counts are replay targets. The program does not supply a formal proof trace for the search.

## Replay

Run in a fresh PowerShell 7.3 or later process at the repository root. The verifier requires Python 3.10 or later with assertions enabled. The saved mask convention uses bit \(8x+y\) with zero-based column and row. The high bit of each byte is zero in each seven-row crop.

~~~powershell
$ErrorActionPreference='Stop'
Add-Type -Path research/001/eight_ten_pairs.cs -CompilerOptions '/optimize'
$test=[SevenTenFill]::new($null,$true)
$rows=foreach ($q in 1,0) {
    foreach ($z in 0..(1-$q)) {
        foreach ($t in (3-$z-2*$q)..0) {
            $test.Run($q,$t,$z)
        }
    }
}
$rows | python research/001/seven_ten_count.py
~~~

The SHA-256 of the sorted numerical masks, concatenating ten big-endian bytes per mask, is

~~~
dedfd3c84d9eb14bd93f9a41e426a21749c6301b5502fcc9ce61942b2c573df3
~~~


## A second enumeration by end masks

I also ran a separate enumeration using [the boundary search](boundary_search.cs). It uses no classification by the numbers of columns of each size. For this check the two constructor and search restrictions on the left mask were relaxed in memory. Allow a one-point end column and allow equal end masks. No empty end column is needed by the seven by nine maximum. In a fresh PowerShell 7 process I used

~~~powershell
$src=Get-Content -Raw -LiteralPath research/001/boundary_search.cs
$src=$src.Replace('colLow<2','colLow<1').Replace('Math.Max(a+1,bStart)','Math.Max(a,bStart)')
Add-Type -TypeDefinition $src -CompilerOptions '/optimize'
$solver=[BoundarySearch]::new(7,10,18,1,0)
foreach ($a in 1..127) {
    $answer=$solver.RunChunk($a,$a,128)
    Write-Output "$a $answer"
}
~~~

Save these lines to a text file and pass its path to [the reflection check](check_seven_ten_masks.py). Here the source packs seven bits per column. I unpacked them into bytes, restored both row and column reflections, and deduplicated. The 127 jobs made 9,695,478,252 visits and returned 2,250 masks. Their reflections give exactly 8,630 boards and the same SHA-256 as above.
