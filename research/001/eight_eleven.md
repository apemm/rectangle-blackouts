# Eight rows and eleven columns

13 December 2026

I get
\[
                            \boxed{f(8,11)=21.}
\]
The previous value is [\(f(8,10)=19\)](eight_ten.md). The jump of two is one place where the proposed rule of three columns per extra point gives the wrong answer. That rule would predict \(8+11-1+\lfloor(11-3)/3\rfloor=20\).

The 21-point example, listing one-based rows column by column, is
\[
          17,\quad 567,\quad 345,\quad 23,\quad 2,\quad 28,\quad
                            2,\quad 2,\quad 2,\quad 148,\quad 68 .
\]
Its mask is A0890202028202061C7041 in the convention of the [witness table](square_witnesses.md). The [independent verifier](check_search.py) enumerates the 2,370 rectangles by perpendicular sides. Their sets of visible corners are all different.

## The exclusion

Revealing black points preserves validity. It suffices to rule out size 22. Deleting an end column leaves at most 19 points, and deleting a boundary row leaves at most 20 by the [seven-row result](seven_row_completion.md). Thus every candidate needs both end columns of size at least three and both boundary rows of size at least two. The latter condition includes equality.

Write \(r\) for reversal of eight bits. The two column masks differ, since a common pair makes a hidden rectangle. Choose a minimum among the two masks and their reversals as the left mask by reflecting horizontally and vertically. Hence the search covers
\[
          0\le a<b<256,\qquad a\le r(a),r(b),\qquad |a|,|b|\ge3 .
\]
Here the middle inequalities mean that \(a\) is at most each reversal. No comparison between row and column masks is made.

The [boundary solver](boundary_search.cs) constructs the same rectangle set by equal-midpoint diagonals and by perpendicular sides. A pair of rectangles gives identical visible sets exactly when the symmetric difference is black. For two shared vertices the search forbids the corresponding four points. Hidden rectangles also belong to that list, as checked at initialization. For a single shared vertex the two triples would claim the same omitted point, and the second claim is forbidden. For disjoint rectangles both would be hidden. These tests only exclude invalid extensions.

After the two end columns the search enumerates the two boundary rows, counting corners already present toward their minimum. The remaining six rows have nine columns to fill. For each size from six down to three it designates all columns of that size in increasing order. In the size-\(j\) stage an upper bound is the sum over remaining columns of their available cell counts capped at \(j-1\), plus one per column still eligible for size \(j\). Availability only decreases. After these stages the search branches over all possible sizes zero through two in a least available column, using the analogous sum capped at two. Thus the capacity tests and ordering lose no candidate. See also the [nine-row calculation](nine_ten_22.md) using the same source.

## Record and replay

The [archive by left mask](eight_eleven.tsv) groups the original right-mask intervals of size eight, beginning at \(a+1\) and truncated at 256. I checked the local logs against the full mask-pair set with no overlap. The 114 left masks give 2,274 intervals and 17,799 pairs before the checks on \(b\). Of these 12,251 pass the remaining two mask tests. The run made 7,205,412,597 calls to the interior recursion. No interval produced a solution.

The source digest for the completed run, including line endings, was

~~~text
2B41C46F10DF144B61AD7A5E5BDB381A1DFFD427CE7D048278AD7C75DD3B74D6
~~~

A fresh run combining the right-mask intervals reproduced the counts for all 67 left masks with at most ten million interior calls each, totaling 113,174,107 calls. This is a replay with the same solver. The archive contains no independent formal certificate of the negative search. I have not enumerated all the 21-point boards.

To replay all masks in a fresh PowerShell 7.3 or newer process from the repository root, run

~~~powershell
Add-Type -Path (Resolve-Path research/001/boundary_search.cs) -CompilerOptions '/optimize'
$solver = [BoundarySearch]::new(8,11,22,3,2,$null)
foreach ($row in (Import-Csv research/001/eight_eleven.tsv -Delimiter "`t")) {
    $a = [int]$row.a
    $result = $solver.RunChunk($a,$a+1,256)
    if ($result -ne "solutions=0 visits=$($row.visits) boards=") {
        throw "Mismatch for mask $a in $result"
    }
}
~~~
