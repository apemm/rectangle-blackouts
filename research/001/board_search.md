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
