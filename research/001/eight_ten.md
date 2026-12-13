# Eight rows and ten columns

12 December 2026

I get
\[
                         \boxed{f(8,10)=19.}
\]
This is a finite calculation. It does not enumerate all the maximizing sets. A [separate count](seven_ten_count.md) gives 2,028 optima with a singleton on at least one of the two extreme rows.

One valid set with 19 points, listing one-based rows column by column, is
\[
             128,\quad8,\quad368,\quad35,\quad2,\quad8,\quad25,\quad5,\quad57,\quad147.
\]
This set has distinct visible corner sets on all 1,944 rectangles. The [witness table](square_witnesses.md) gives its mask 49501012800214A48083. The [independent check](check_search.py) enumerates rectangles by perpendicular sides and compares their visible corners.

## Two boundary cases

Validity is inherited under deleting black points. A collision after such a deletion would still be a collision on putting the points back. Thus a 20-point exclusion suffices for the upper bound. Restricting to a subrectangle also preserves validity, since it just discards tests.

In a 20-point candidate both end columns have size at least two by \(f(8,9)=18\) from [the nine-column calculation](nine_columns.md). Both end rows have size at least two by \(f(7,10)=18\) from [the seven-row calculation](seven_defect.md). At this second step the expression \(10+6+2\) is important. My original job assumed three points on each end row. Its completed log proves a restricted exclusion. It has to be supplemented as follows.

1. Both end rows have at least three points. This is the completed boundary search below.
2. At least one end row has exactly two points. Reflect this row to the bottom. The first seven rows form an 18-point optimum, and one must exclude every way of adding two points on the last row. See [the separate profile calculation](eight_ten_pairs.md).

## Boundary enumeration with both end rows of size at least three

Use the [rectangular solver](boundary_search.cs). A column is an unsigned eight-bit mask, top point at bit zero. Reflect the board horizontally and vertically to put a smallest directed end mask on the left. With \(a,b\) the left and right masks, \(d\) the population count and \(r\) reversal of eight bits, the ranges before further skips are
\[
            0\le a<b<256,\qquad d(a)\ge2,\qquad a\le r(a).
\]
Equality of \(a,b\) is impossible because it gives a black rectangle. There are 130 left masks and 21,392 pairs. The solver additionally requires \(d(b)\ge2\) and \(a\le r(b)\). It never compares row masks to column masks at these dimensions.

After fixing the end columns, the program tries all subsets on the two end rows compatible with the existing corners and having the stipulated minimum size. It then prevents any further point on those rows. In the unassigned part it works in decreasing order of column size, equal sizes in increasing order of column index for sizes at least three. With \(t\) the current maximum and \(b_i\) still admissible cells in column \(i\), the capacity is at most
\[
               \sum_i\min(b_i,t-1)+
                \#\{i:b_i\ge t,\ i\text{ still eligible at size }t\}.
\]
This bounds the points still to be placed, since at most one extra point per eligible column can occur. At size two and below the solver instead takes a column with fewest available cells and tries every subset whose cardinality allows the target using the other capacities. See also [the square search](nine_twenty.md).

Every inserted point creates new triples. The program rules out four black points forming a symmetric difference of rectangles, and two black triples demanding the same fourth point. The first test includes hidden rectangles, verified by set inclusion in the initialization. Both tests persist on adding more points. No rejection requires the later letters to be chosen in a particular way.

The [per-mask table](eight_ten.tsv) records 2,730 disjoint chunks, 21,392 pairs and 3,827,668,711 visits to the interior recursion. Every chunk was negative. The table is a replay target for the finite calculation. There is no separate proof trace. This result concerns just the first case above.

## Replaying the first case

Run in a new PowerShell 7.3 or later process at the root. The live logs are not needed.

~~~powershell
$ErrorActionPreference='Stop'
Add-Type -Path research/001/boundary_search.cs -CompilerOptions '/optimize'
$solver=[BoundarySearch]::new(8,10,20,2,3)
$table=Import-Csv -LiteralPath research/001/eight_ten.tsv -Delimiter ([char]9)
$index=0
[long]$total=0
for ($a=0; $a -lt 255; $a++) {
    if ([Numerics.BitOperations]::PopCount([uint32]$a) -lt 2) { continue }
    $rev=0
    for ($j=0; $j -lt 8; $j++) { $rev=2*$rev+(($a -shr $j) -band 1) }
    if ($a -gt $rev) { continue }
    $line=$table[$index++]
    $chunks=0
    [long]$visits=0
    for ($lo=$a+1; $lo -lt 256; $lo+=8) {
        $hi=[Math]::Min($lo+8,256)
        $answer=$solver.RunChunk($a,$lo,$hi)
        if ($answer -notmatch '^solutions=0 visits=(\d+) boards=$') { throw $answer }
        $visits+=[long]$Matches[1]
        $chunks++
    }
    if ($a -ne [int]$line.a -or $chunks -ne [int]$line.chunks -or
        255-$a -ne [int]$line.pairs -or $visits -ne [long]$line.visits) { throw "Mask $a" }
    $total+=$visits
}
if ($index -ne 130 -or $index -ne $table.Count -or $total -ne 3827668711L) {
    throw 'Inconsistent totals'
}
Write-Output "$total visits, no solutions in the first case"
~~~

## Checking the second search on a witness

I also checked that the separate extension program can reach the 19-point witness above. Reflect the rows so row 8 has size two. Its first seven rows now have one triple, five doubles and four singletons. Change the search target to 19 and the crop size to 17, and allow only the indicated cells. This is a positive control for the search code. It plays no role in the exclusion. In another fresh PowerShell process the command below returns one solution in 31 visits.

~~~powershell
$ErrorActionPreference='Stop'
$s=Get-Content -Raw -LiteralPath 'research/001/eight_ten_pairs.cs'
$s=$s.Replace('target=20','target=19').Replace('s.k!=18','s.k!=17').Replace('int d=8+blanks','int d=7+blanks')
$s=$s.Replace('if(p%8!=7){','if (((new int[]{193,1,37,40,64,1,72,8,10,146})[p/8] & (1<<(p%8)))==0) return false; if(p%8!=7){')
Add-Type -TypeDefinition $s -CompilerOptions '/optimize'
$z=[SevenTenFill]::new()
$answer=$z.Run(0,1,0)
Write-Output $answer
if($answer -notmatch 'solutions=1 masks=920A08480140282501C1$'){throw $answer}
~~~
