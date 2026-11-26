import KageyProblems.Problem001.Boards

/-!
# Kagey's Problem 001 — blackouts given as lists of columns

The notation of Section "Explicit blackouts" of the supplement describes a blackout by the list of
black rows of its columns from left to right, so that `14,45,5` has `B₁ = {1, 4}`, `B₂ = {4, 5}`,
`B₃ = {5}`.  `colsToPts` turns such a list of lists (`[[1, 4], [4, 5], [5]]`) into the list of
points `(column, row)`, which is the input format of `boardOK` of `Boards.lean`.
-/

namespace Kagey001

/-- The points of a blackout given by the rows of its columns: column `i + 1` has the black
rows `cols[i]`. -/
def colsToPts (cols : List (List ℕ)) : List Pt :=
  (List.range cols.length).flatMap fun i => (cols.getD i []).map fun r => ((i : ℤ) + 1, (r : ℤ))

theorem colsToPts_example :
    colsToPts [[1, 4], [4, 5], [5]] = [(1, 1), (1, 4), (2, 4), (2, 5), (3, 5)] := by
  decide +kernel

end Kagey001
