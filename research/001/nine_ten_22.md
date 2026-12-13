# The 22-point exclusion on nine rows and ten columns

13 December 2026

The [9 by 9 calculation](nine_complete.md) and a complete boundary search give
\[
                         20\le f(9,10)\le21 .
\]
The hexadecimal mask 3041A04020100C018048364 has 20 points, with bit \(9x+y\) at column \(x\), row \(y\) from zero. The [witness checker](check_search.py) constructs rectangles by perpendicular sides and checks that the sets of visible corners are distinct. The search here is for 22 points. It does not rule out 21.

## Why the search suffices

Deleting either end column leaves a valid 9 by 9 board with at most 19 black points. Thus both end columns have size at least three on a hypothetical 22-point board. They cannot have identical masks, since a shared pair of rows makes a hidden rectangle. Under the two axis reflections choose the least of the two masks and their nine-bit reversals as the directed left mask \(a\). If \(b\) is the right mask and \(r\) reverses nine bits, this requires
\[
       0\le a<b<512,\qquad a\le r(a),\quad a\le r(b),
                      \quad |a|,|b|\ge3,
\]
where \(|a|\) counts set bits. No analog of the diagonal reflection of a square is used. The search allowed both end rows to be empty.

The [boundary solver](boundary_search.cs) sets both end masks. It tries the outer rows, then the interior columns in decreasing order of the number of points still to assign to that column. Columns of each such size at least three are chosen in increasing order of column number. The capacity for remaining choices of size at most \(k-1\) is bounded by summing the minimum of \(k-1\) and the number of available sites at each column. A column still eligible for size \(k\) adds at most one to this bound. When the remaining sizes are at most two, the search branches over all feasible sizes in a least available column. These are upper bounds throughout, since adding a black point can only remove later possibilities. The [search description](board_search.md) gives the stack and validity tests. Every accepted leaf is checked against the original presentations.

## The completed run

The [table by left mask](nine_ten_22.tsv) uses one line for each \(a\) with a nonempty interval of larger masks, at least three points, and \(a\le r(a)\). The intervals of \(b\) start at \(a+1\) in groups of four, truncated at 512. The solver imposes the remaining restrictions at entry. There are 245 such left masks and 19,756 chunks. Of the 78,727 ordered pairs, 55,917 pass the remaining two mask checks. The total number of interior calls is 15,286,751,971. Every chunk returned zero solutions. Revealing arbitrary extra points preserves validity, so the exclusion also rules out larger sizes.

The run used the SHA-256 digest
~~~text
2B41C46F10DF144B61AD7A5E5BDB381A1DFFD427CE7D048278AD7C75DD3B74D6
~~~
of the local solver source, including its line endings. The table is a record of the exhaustive run. There is no independent formal proof log.

To replay the whole calculation in PowerShell 7.3 or later, from the repository root, run the following in a fresh process.
~~~powershell
Add-Type -Path (Resolve-Path research/001/boundary_search.cs) -CompilerOptions '/optimize'
$solver = [BoundarySearch]::new(9,10,22,3,0,$null)
foreach ($row in (Import-Csv research/001/nine_ten_22.tsv -Delimiter "`t")) {
    $a = [int]$row.a
    $result = $solver.RunChunk($a,$a+1,512)
    if ($result -ne "solutions=0 visits=$($row.visits) boards=") {
        throw "Mismatch for mask $a"
    }
}
~~~
The table checker in [check_search.py](check_search.py) independently regenerates the eligible masks, counts the pairs and compares completed local search totals if present. It does not rerun the recursion.
