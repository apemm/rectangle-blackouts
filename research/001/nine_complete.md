# The 9 by 9 square

I get
\[
                         \boxed{f(9,9)=19.}
\]
One optimum, with row numbers from 1 listed in successive columns, is
\[
 139,\quad34,\quad4,\quad4,\quad2456,\quad67,\quad7,\quad78,\quad289.
\]
Its hexadecimal mask is 18260100C03A040201905, with bit \(9x+y\) for column \(x\) and row \(y\) numbered from zero. The 2,044 rectangles have 2,044 distinct visible corner sets on this mask. The [border calculation](nine_columns.md) also gives a 19-point construction.

The upper bound is a finite exhaustive search. A valid set stays valid on deleting points, since two visible sets that become identical after revealing more points would already have been identical before. It suffices to exclude 20 points.

## The search

The [boundary reduction](nine_twenty.md) uses \(f(8,9)=18\) and the [extensions of the eight optima on the 8 by 8 square](nine_columns.md). In particular, every extreme line has at least two black points. A black corner cannot lie on two extreme lines of size 2. Deleting them would expose a 17-point square with a 20-point extension.

As in [the eight-square proof](square_eight.md), the code forms all four-point symmetric differences of two rectangles. There are 8,028 distinct such sets, including every rectangle. A point completing a black four-set is forbidden. A second black triple claiming the same fourth point is forbidden as well. These tests are necessary at every step because each violation persists on adding points. The source builds the rectangles both from diagonal pairs and from perpendicular sides, checks that the lists agree and checks that every rectangle occurs among the four-sets. I separately reproduced the counts and compared all presentations of the witness above.

Write \(a,b\) for the two extreme column masks, increasing in row-bit order from the top. Let \(r\) reverse nine bits, and let \(d\) count set bits. A symmetry puts a smallest directed boundary mask on the left. Equal extreme column masks would give a black rectangle. Therefore all cases lie in
\[
 0\le a<b<512,\qquad d(a)\ge2,\qquad a\le r(a).
\]
This gives 87,965 ordered pairs and 265 possible values of \(a\). Testing \(d(b)\ge2,\ a\le r(b)\) leaves 65,258 pairs before the geometric tests. The two remaining boundary rows must also have masks at least \(a\) in both directions. For example, \(a\ge256\) would make all four corners black, so those entries in the table have zero interior visits.

The [solver](nine_twenty.cs) tries the boundary before filling the interior. The size bounds used inside the recursion concern only points still to be added in the seven interior columns. The two boundary rows are blocked at that point. The [capacity argument](nine_twenty.md) explains why no attainable column size is skipped. On each recursive branch the first \(k\) entries of the shared point stack belong to the current set of \(k\) points. Every child writes only from position \(k\) onwards. Each call starts with a fresh copy of the masks, and the stack can be reused even across consecutive chunks.

## Completed calculation

For fixed \(a\), chunk number \(j\), starting at zero, uses the interval
\[
 [a+1+16j,\ \min(512,a+17+16j))
\]
of right masks whenever it is nonempty. Worker \((a+j)\bmod 2\) takes that chunk. A visit is one call of the interior recursion, including calls that reduce the maximum column size without assigning a column. The [per-mask table](nine_complete.tsv) records the counts in decimal. The suffixes 0 and 1 refer to the two workers. The passing-pairs column counts those surviving the two extra right-mask tests above.

| Worker | Chunks | Pairs | Passing pairs | Visits | Solutions |
|---|---:|---:|---:|---:|---:|
| 0 | 2,780 | 43,455 | 32,285 | 1,760,998,655 | 0 |
| 1 | 2,845 | 44,510 | 32,973 | 1,715,616,912 | 0 |
| Total | 5,625 | 87,965 | 65,258 | 3,476,615,567 | 0 |

I checked both local records from the initial empty queues through the final completion entries. Every chunk had one matching start and finish, zero solutions and an empty output list. There were no errors, interruptions or restarts. Expanding all intervals into ordered pairs gave exactly the set above, each pair once. The solver digest on every record agreed with the tracked file. Its SHA-256 with LF line endings is

~~~
2089EA00BBF140A873406CE3D2840ADCC7206E238F4A13B44F96CA6CA90A8A54
~~~

This establishes the upper bound by exhaustion. The visit counts allow a deterministic replay. They are not an independent certificate of unsatisfiability. This computation does not count the 19-point optima.

## Replay

From the repository root in PowerShell 7.3 or newer, run the following in a fresh process. This checks every entry of the table serially. It uses no saved worker logs and starts no background jobs.

~~~powershell
$ErrorActionPreference = 'Stop'
$dir = 'research/001'
Add-Type -Path (Resolve-Path "$dir/nine_twenty.cs") -CompilerOptions '/optimize'
$q = [NineTwenty]::new()
$rows = @(Import-Csv "$dir/nine_complete.tsv" -Delimiter "`t")
function Get-ReversedNine([int]$x) {
    $r = 0
    for ($i = 0; $i -lt 9; $i++) { $r = 2*$r + (($x -shr $i) -band 1) }
    return $r
}
$index = 0
[long]$total = 0
for ($a = 0; $a -lt 511; $a++) {
    if (($a -band ($a-1)) -eq 0 -or $a -gt (Get-ReversedNine $a)) { continue }
    $row = $rows[$index++]
    if ([int]$row.a -ne $a) { throw "Missing mask $a" }
    $chunks = @(0,0)
    $pairs = @(0,0)
    $visits = @([long]0,[long]0)
    $passing = 0
    for ($lo = $a+1; $lo -lt 512; $lo += 16) {
        $hi = [Math]::Min(512,$lo+16)
        $j = ($a + [int](($lo-$a-1)/16)) -band 1
        $chunks[$j]++
        $pairs[$j] += $hi-$lo
        for ($b = $lo; $b -lt $hi; $b++) {
            if (($b -band ($b-1)) -ne 0 -and $a -le (Get-ReversedNine $b)) { $passing++ }
        }
        $answer = $q.RunChunk($a,$lo,$hi)
        if ($answer -notmatch '^solutions=0 visits=(\d+) boards=$') { throw $answer }
        $visits[$j] += [long]$Matches[1]
    }
    $sum = $visits[0]+$visits[1]
    $actual = @($a,$chunks[0],$chunks[1],$pairs[0],$pairs[1],$passing,
                $visits[0],$visits[1],$sum,0)
    $expected = $row.PSObject.Properties.Value
    if (($actual -join ',') -ne ($expected -join ',')) { throw "Mismatch at $a" }
    $total += $sum
}
if ($index -ne 265 -or $rows.Count -ne $index -or $total -ne 3476615567L) {
    throw 'Incorrect totals'
}
Write-Output "Verified $index masks, $total visits, no solutions"
~~~
