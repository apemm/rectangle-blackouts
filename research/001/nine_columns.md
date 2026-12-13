# Nine columns at heights eight and nine

I find \(f(8,9)=18\), extending the [classification of the 8 by 8 optima](square_eight.md) by one column. A second search gives \(19\le f(9,9)\le20\). The new witnesses come from just one of the eight masks.

The [completed 20-point exclusion](nine_complete.md) gives the exact value 19 on the square.

## Extending an optimum

I use \(x\) for the column and \(y\) for the row, both starting at 0. Take an optimum \(S\) in the original square \(0\le x,y<8\) and add a column on the right, or a column on the right and a row at the bottom. The following table gives every new point that can be added to \(S\) on the enlarged board. A dash means \(S\) itself is invalid there. An empty set means \(S\) is still valid and cannot be enlarged.

| Mask in the original square | \(8\times9\) | \(9\times9\) |
|---|---|---|
| 031E704040C08188 | \(\varnothing\) | \(\varnothing\) |
| 073C20604140C082 | \(\varnothing\) | \(\varnothing\) |
| 11810302020E78C0 | \((8,0)\) | – |
| 4103028206043CE0 | – | – |
| 82C0404160203C07 | – | – |
| 8881C04040701E03 | \((8,7)\) | \((8,7),(8,8)\) |
| C0780E0202038111 | \(\varnothing\) | – |
| E03C040682020341 | \(\varnothing\) | \((7,8),(8,8)\) |

The [border check](square_eight_border.py) enumerates all rectangles by diagonals and compares presentations directly. In every row of the table the permitted points coexist. Every omitted point is impossible by heredity, since adding it alone already violates validity. In particular, the sixth line gives the stated lower bounds.

Consequently, for a valid 19-set on \(8\times9\), deleting either end column must leave at most 16 points. Leaving 17 would contradict the table, and more than 17 would contradict \(f(8,8)=17\). Both end columns must therefore have size at least 3.

## Excluding 19 points on eight rows

I run the same two exclusions and recursive search as on the 8 by 8 square. I use 128-bit masks with bit \(hx+y\) at height \(h\), and first place the two end columns with sizes at least 3. If their masks are \(a,b\), we may assume
\[
 a<b,\qquad a\le\operatorname{rev}(a),\qquad a\le\operatorname{rev}(b),
\]
where \(\operatorname{rev}\) reverses the order of the \(h\) row bits. Reflection in each axis puts the smallest of the four masks on the left. The case \(a=b\) would contain a hidden rectangle, which is forbidden by the four-set test. These reflections suffice for an existence test. I do not count labelled solutions with this restriction.

I then apply the original recursion on the seven remaining columns. The two rectangle constructions agree on 1,550 rectangles and the pair comparison gives 5,838 distinct four-sets. Each rectangle belongs to that family. The numbers of calls indexed by assigned columns starting at zero are

~~~
0,0,17962,298329,1746370,5807367,19245754,1586711,390,0
~~~

There are no solutions. This excludes all larger sets by deletion.

## Excluding 21 points on nine rows

A valid 21-set would have at least 3 points on each of its four boundary lines, by the eight-row result and transposition. By a symmetry, take the left column mask to be the least among the four boundary masks and their reversals. Every directed side can be carried to that column in its prescribed order. Opposite columns cannot have identical masks for the same reason as on eight rows.

The code for nine rows records the two extreme columns first. It then fixes the top and bottom rows, respecting the already fixed corner bits. Each of those rows must reach 3 points, and each row mask and its reversal must be at least the left column mask. For the two rows it tries every subset of the permitted interior positions satisfying these restrictions and the total cardinality budget. It then freezes both rows, by blocking all their bits for the rest of the search, and applies the column recursion with size bound 7 on the interior columns.

The two rectangle constructions agree on 2,044 rectangles and there are 8,028 distinct four-sets. Again every rectangle occurs on the list. The recursive calls start only after fixing the whole boundary. The visit counts still index by fully assigned columns.

~~~
0,0,22728162,26548218,29505228,47686747,21828293,187849,0,0
~~~

There are no solutions. The same code can test a 20-set by lowering the minimum size of each boundary line to 2. In that case, any boundary row and column of size 2 cannot meet at a black corner. Otherwise removing them would expose a 17-point square, which the table shows cannot extend to 20.

## Replay

Run the Python check with assertions enabled. The search uses PowerShell 7.3 or newer.

~~~powershell
python research/001/square_eight_border.py
Add-Type -Path (Resolve-Path research/001/nine_columns.cs) -CompilerOptions '/optimize'
$search = [NineColumns]::new(19)
$search.Run()
~~~

In a fresh PowerShell process, compile the same source for nine rows.

~~~powershell
Add-Type -Path (Resolve-Path research/001/nine_columns.cs) -CompilerOptions '/optimize','/define:HEIGHT_NINE'
$search = [NineColumns]::new(21)
$search.Run()
~~~
