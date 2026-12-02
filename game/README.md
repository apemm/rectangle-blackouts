# The rectangle game

This is a playable version of Problem 001 on grids from 2 x 2 up to 10 x 10. Open `index.html` in
a browser, which runs it from the file system with no server and no build step.

Select points to black them out. **Check this blackout** tests it against every rectangle on the
grid, and if two rectangles show the same visible corners it draws them in turn. **Play** picks a
rectangle in secret and shows you its visible corners, and you find the hidden ones. The hint says
what is known for the current size.

## What the page knows

Here n is the smaller side and m the larger.

- For n = 2 the maximum is m+1 (4 on 2 x 2), with m*2^(m-1) optima. Proved.
- For n = 3 it is m+2. Proved.
- For n = 4 it is m+4 from m = 6 on. Proved. By computer search it is 7 on 4 x 4 and 8 on 4 x 5.
- By computer search, the maximum is 10 on 5 x 5 (8 optima, one orbit), 11 on 5 x 6, 12 on 5 x 7,
  and m+6 on 5 x m for m >= 8. On 6 rows it is 12, 13, 15, 16 and 17 for m = 6 to 10, and it is 14
  on 7 x 7 and 16 on 7 x 8 (18 optima).
- The other sizes are open. There the page gives the upper bound m + floor(n^2/4) and the best
  blackout known, which has 17 points on 8 x 8 and otherwise is a monotone staircase from one
  corner to the opposite one plus one more point, with n+m points.

**Show a maximum** uses the constructions from the paper in every orientation, a random choice
among the two-row optima, a short random search on small grids, the 5 x 5 orbit, and a stored
maximum from the computer searches on the other known sizes. On the open sizes it becomes **Show
the best known**, which searches for a staircase plus one point and keeps 1 stored example per
size in case the search fails. Every blackout it offers is checked
against all rectangles before it is shown.

Your best valid blackout on each size is saved in the browser's local storage. If you find one
with more than n+m points on an open size, it beats the best blackout the page knows.

## Files

- `index.html`: the page.
- `blackout.js`: rectangle enumeration, the validity checks and the searches.
- `game.js`: the game, the table of known values and the stored examples.
- `style.css`: light and dark themes, and the system's reduced-motion setting is respected.
