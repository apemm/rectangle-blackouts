# Tracking the square and strip searches

Run the following in PowerShell 7.3 or newer on Windows, at the root of this repository. The status command lists running workers, the last log entries and the best verified witness per grid.

~~~powershell
.\research\001\board_search.ps1 -Action Start
.\research\001\board_search.ps1 -Action Status
python research/001/check_search.py
.\research\001\board_search.ps1 -Action Stop
~~~

Start launches three hidden processes at idle priority. Repeating Start while they are working leaves them running. Stop writes a shared stop request. The exact solvers check it inside the recursion and the walk checks it every 256 trials. Wait for Status to show all three stopped before restarting. Each process holds an exclusive writer lock on its own lock file and releases it on exit. These are local processes. There is no scheduled restart at login or after a reboot. The walk repeats until stopped, while the two exact workers exit after covering their queues.

### The exact jobs

[The split proof](nine_twenty.md) gives the boundary masks for the 20-point decision on the \(9\times9\) square. For an eligible left mask \(a\), divide the right masks \(a+1,\ldots,511\) into consecutive groups of 16, allowing a shorter final group. Send group \(i\), starting at zero, to worker \((a+i)\bmod 2\). There are 2,780 and 2,845 groups, covering 87,965 mask pairs before the remaining right-mask checks. Costs vary greatly by group. A percentage of mask pairs covered does not estimate elapsed time to completion.

The logs are `research/001/runs/exact0.log` and `exact1.log`. A completed line records the SHA-256 of the solver, the left mask and the half-open interval of right masks, the solution count, visits and hexadecimal masks. Restarting skips complete records from the same source. Interrupted groups start from the beginning. A hit, after verification, proves existence. Only full coverage with no hits can exclude the size. Different orientations of the same board can occur in the outputs.

### The search for witnesses

The third worker uses [a random walk](board_walk.cs). It tests squares of sides 9 through 11 and strips with heights 8 through 10 at nearby widths, up to 128 cells. In each 20-second trial it repeatedly deletes part of a current set, grows a new maximal extension in random order, and accepts improvements, ties and occasional losses of one point. It restarts periodically from an empty set or from the best board so far. The four-point and completion tables give the same validity test as in [the eight-square enumeration](square_eight.md). Before reporting a board it checks its size and every presentation directly.

The walk records lower bounds only. In particular, repeated visits to the same size give no upper bound or estimate of the number of optima. Even at the same size the row and column histograms can reveal different possible profiles. Histograms start with the number of empty lines. In the hexadecimal mask, bit \(hx+y\) represents column \(x\) and row \(y\), both starting at zero. Each trial records its random seed. The time limit and the board used to initialize a trial affect its exact trajectory.

`runs/best.log` retains strict improvements. `runs/walk.log` has every trial, rolling over after 4 MiB with one previous file retained. Logs stay local and are ignored by Git. Times are UTC. [The checker](check_search.py) independently constructs rectangles by perpendicular sides to verify the reported improvements, and checks the exact logs against the entire set of eligible mask pairs. Run it without disabling Python assertions.

### The next rectangles

After the 9 by 9 queue, the exact workers use [the rectangular version](boundary_search.cs) of the same search. These jobs run on the same stop request and write to the same two exact logs. Each completed line starts its record with `covered`, the job name, the solver digest and the mask range. A job name lists the height, width, target, minimum size of an end column and minimum size of a boundary row.

| Worker | Job | Reason for the boundary conditions |
|---|---|---|
| exact0 | 8x10-20-2-3 | Removing a column leaves at most 18 by the [nine-column result](nine_columns.md). The job covers only boards with both boundary rows of size at least three. The [seven-row formula](seven_row_completion.md) gives 18 at width 10, so a size-two boundary row needs a separate test. |
| exact0 | 9x10-22-3-0 | Removing a column leaves at most 19 by the [nine-square result](nine_complete.md). The boundary rows may be empty. The [completed run](nine_ten_22.md) excludes 22. |
| exact1 | 9x10-21-2-0 | The same nine-square bound gives two points at each end. There is no restriction on the boundary rows. |
| exact0 | 8x11-22-3-2 | Deleting a column leaves at most 19 by the [ten-column result](eight_ten.md). Deleting a row leaves at most 20 by the [seven-row formula](seven_row_completion.md). The [completed run](eight_eleven.md) gives the exact value 21. |
| exact0 | 9x11-24-3-0 | Deleting a column leaves at most 21 by the [22-point exclusion](nine_ten_22.md). There is no restriction on the boundary rows. |

The 22-point search gives an independent upper bound whether or not 21 is attained. The eight-row width-ten job on its own supplies a restricted exclusion. The [completed proof](eight_ten.md) combines it with a separate search of the two-point case. Consequently the nine-row width-ten jobs could now use row minima of three at size 22 and two at size 21. The current jobs still use zero, a larger search that preserves every possibility. In particular neither width-ten job on nine rows depends on the eight-row job finishing first. The heuristic worker can revisit a grid while its exact jobs are in progress.

For rectangles the symmetry reduction uses just reflections. Of the two end-column masks and their two reversals, put a minimum mask first. The two end masks cannot coincide because each has at least two points. As in the square calculation the recursion fixes the two outside rows, freezes them, and designates all columns of size at least three in the interior in decreasing size order, then finishes with columns of size at most two. There is no comparison of a row mask to a column mask and no prohibition on a shared corner of two lines of size two. Each reported solution is checked against literal presentations. A negative job excludes its target only when every eligible mask pair is covered. A positive job gives a lower bound, without a count up to symmetry.

One positive control at height eight uses the following commands from the repository root. The first call returns one mask `8881C04040701E03` after 668,122 visits. The second returns five masks after 5,155,547 visits.

~~~powershell
Add-Type -Path research/001/boundary_search.cs -CompilerOptions '/optimize'
([BoundarySearch]::new(8,8,17,2,2)).RunChunk(3,136,137)
([BoundarySearch]::new(8,10,19,2,0)).RunChunk(73,131,132)
~~~
