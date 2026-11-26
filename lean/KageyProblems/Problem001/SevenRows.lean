import KageyProblems.Problem001.ColumnLists

/-!
# Kagey's Problem 001 — the blackouts on seven rows

The explicit blackouts of Table S1 of `papers/extremal/supplement.tex` on seven rows (and the
padded boards used with them in Section "Seven rows").  A blackout is written as the list of
black rows of its columns, left to right (`colsToPts` of `ColumnLists.lean`); the lists were
produced from the strings of the supplement, whose text and point counts were checked by the
generating script.

## Contents

* `s7x7`, `s7x8`: the blackouts with 14 and 16 points.  Their validity is proved with
  `decide +kernel` through the test `boardOK` of `Boards.lean`
  (`s7x7_valid`, `s7x8_valid`), so `f(7,7) ≥ 14` and `f(7,8) ≥ 16` (`seven_lower_small`).
* `s7x21`, `s7x22`, `s7x23`, `s7x24`, ..., `s7x28`, `s7x38`: the columns of the blackouts with
  `m + 12` points on `7 × m` for `m = 21, ..., 28` (`s7x22`, `s7x23` are `s7x21` followed by one
  or two singletons in row `1`) and of `s7x28` with `10 = W_7` singletons in row `7` on its left
  (`m = 38`), each with the theorem `*_card` (number of points and `⊆ grid 7 m`).

**Not proved here:** the validity of the boards `s7x21`, ..., `s7x38`.  The kernel decision
through `boardOK` exceeded `6 GB` of memory already while building the list of anchored
triples (`anchored`) for `s7x21` (`33` points, `7 × 21` grid; measured with `lean -M 6144`, for
the moduli `53`, `211`, `1009` of `bucketOK`), so these decisions were stopped, as agreed.  The
upper bounds (`f(7,7) ≤ 14`, `f(7,8) ≤ 16`) rest on SAT certificates and are not formalized.
-/

namespace Kagey001

open Finset

/-- Columns of the 7 x 7 blackout 17,1,12,2,23,3456,67 (14 points). -/
def s7x7C : List (List ℕ) :=
  [[1, 7], [1], [1, 2], [2], [2, 3], [3, 4, 5, 6], [6, 7]]

theorem s7x7_card : (colsToPts s7x7C).toFinset.card = 14 ∧
    (colsToPts s7x7C).toFinset ⊆ grid 7 7 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s7x7_valid : Valid 7 7 (colsToPts s7x7C).toFinset :=
  valid_of_boardOK (M := 101) (by norm_num) (by decide +kernel)

/-- Columns of the 7 x 8 blackout 27,367,46,2,6,24,125,16 (16 points). -/
def s7x8C : List (List ℕ) :=
  [[2, 7], [3, 6, 7], [4, 6], [2], [6], [2, 4], [1, 2, 5], [1, 6]]

theorem s7x8_card : (colsToPts s7x8C).toFinset.card = 16 ∧
    (colsToPts s7x8C).toFinset ⊆ grid 7 8 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s7x8_valid : Valid 7 8 (colsToPts s7x8C).toFinset :=
  valid_of_boardOK (M := 101) (by norm_num) (by decide +kernel)

/-- Columns of the 7 x 21 blackout 16,36,5,25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45,34,23 (33 points). -/
def s7x21C : List (List ℕ) :=
  [[1, 6], [3, 6], [5], [2, 5], [2], [2], [1, 4], [7], [1, 2], [2, 7], [2], [7], [6, 7], [7], [4, 7], [7], [7], [5, 6], [4, 5], [3, 4], [2, 3]]

theorem s7x21_card : (colsToPts s7x21C).toFinset.card = 33 ∧
    (colsToPts s7x21C).toFinset ⊆ grid 7 21 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 22 blackout 16,36,5,25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45,34,23,1 (34 points). -/
def s7x22C : List (List ℕ) :=
  [[1, 6], [3, 6], [5], [2, 5], [2], [2], [1, 4], [7], [1, 2], [2, 7], [2], [7], [6, 7], [7], [4, 7], [7], [7], [5, 6], [4, 5], [3, 4], [2, 3], [1]]

theorem s7x22_card : (colsToPts s7x22C).toFinset.card = 34 ∧
    (colsToPts s7x22C).toFinset ⊆ grid 7 22 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 23 blackout 16,36,5,25,2,2,14,7,12,27,2,7,67,7,47,7,7,56,45,34,23,1,1 (35 points). -/
def s7x23C : List (List ℕ) :=
  [[1, 6], [3, 6], [5], [2, 5], [2], [2], [1, 4], [7], [1, 2], [2, 7], [2], [7], [6, 7], [7], [4, 7], [7], [7], [5, 6], [4, 5], [3, 4], [2, 3], [1], [1]]

theorem s7x23_card : (colsToPts s7x23C).toFinset.card = 35 ∧
    (colsToPts s7x23C).toFinset ⊆ grid 7 23 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 24 blackout 56,45,34,23,1,1,14,1,12,1,6,16,7,1,47,6,67,7,7,6,25,7,36,27 (36 points). -/
def s7x24C : List (List ℕ) :=
  [[5, 6], [4, 5], [3, 4], [2, 3], [1], [1], [1, 4], [1], [1, 2], [1], [6], [1, 6], [7], [1], [4, 7], [6], [6, 7], [7], [7], [6], [2, 5], [7], [3, 6], [2, 7]]

theorem s7x24_card : (colsToPts s7x24C).toFinset.card = 36 ∧
    (colsToPts s7x24C).toFinset ⊆ grid 7 24 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 25 blackout 16,25,7,27,1,7,7,7,12,2,14,1,1,23,34,45,56,7,7,47,6,6,4,36,67 (37 points). -/
def s7x25C : List (List ℕ) :=
  [[1, 6], [2, 5], [7], [2, 7], [1], [7], [7], [7], [1, 2], [2], [1, 4], [1], [1], [2, 3], [3, 4], [4, 5], [5, 6], [7], [7], [4, 7], [6], [6], [4], [3, 6], [6, 7]]

theorem s7x25_card : (colsToPts s7x25C).toFinset.card = 37 ∧
    (colsToPts s7x25C).toFinset ⊆ grid 7 25 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 26 blackout 67,47,23,12,1,7,1,2,2,25,5,36,6,6,45,1,6,27,1,1,1,7,34,14,56,16 (38 points). -/
def s7x26C : List (List ℕ) :=
  [[6, 7], [4, 7], [2, 3], [1, 2], [1], [7], [1], [2], [2], [2, 5], [5], [3, 6], [6], [6], [4, 5], [1], [6], [2, 7], [1], [1], [1], [7], [3, 4], [1, 4], [5, 6], [1, 6]]

theorem s7x26_card : (colsToPts s7x26C).toFinset.card = 38 ∧
    (colsToPts s7x26C).toFinset ⊆ grid 7 26 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 27 blackout 57,1,16,37,3,67,1,7,1,1,34,7,24,1,15,27,7,1,7,7,45,1,46,7,13,6,12 (39 points). -/
def s7x27C : List (List ℕ) :=
  [[5, 7], [1], [1, 6], [3, 7], [3], [6, 7], [1], [7], [1], [1], [3, 4], [7], [2, 4], [1], [1, 5], [2, 7], [7], [1], [7], [7], [4, 5], [1], [4, 6], [7], [1, 3], [6], [1, 2]]

theorem s7x27_card : (colsToPts s7x27C).toFinset.card = 39 ∧
    (colsToPts s7x27C).toFinset ⊆ grid 7 27 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 28 blackout 34,2,2,2,47,2,2,27,25,7,7,7,7,7,67,36,23,2,12,1,1,16,1,1,14,1,45,56 (40 points). -/
def s7x28C : List (List ℕ) :=
  [[3, 4], [2], [2], [2], [4, 7], [2], [2], [2, 7], [2, 5], [7], [7], [7], [7], [7], [6, 7], [3, 6], [2, 3], [2], [1, 2], [1], [1], [1, 6], [1], [1], [1, 4], [1], [4, 5], [5, 6]]

theorem s7x28_card : (colsToPts s7x28C).toFinset.card = 40 ∧
    (colsToPts s7x28C).toFinset ⊆ grid 7 28 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 7 x 38 blackout 7,7,7,7,7,7,7,7,7,7,34,2,2,2,47,2,2,27,25,7,7,7,7,7,67,36,23,2,12,1,1,16,1,1,14,1,45,56 (50 points). -/
def s7x38C : List (List ℕ) :=
  [[7], [7], [7], [7], [7], [7], [7], [7], [7], [7], [3, 4], [2], [2], [2], [4, 7], [2], [2], [2, 7], [2, 5], [7], [7], [7], [7], [7], [6, 7], [3, 6], [2, 3], [2], [1, 2], [1], [1], [1, 6], [1], [1], [1, 4], [1], [4, 5], [5, 6]]

theorem s7x38_card : (colsToPts s7x38C).toFinset.card = 50 ∧
    (colsToPts s7x38C).toFinset ⊆ grid 7 38 := by
  rw [grid_eq_gridC]; decide +kernel

/-- **`f(7, 7) ≥ 14` and `f(7, 8) ≥ 16`**, kernel-checked (the upper bounds are SAT
computations and are not formalized). -/
theorem seven_lower_small :
    (∃ S ⊆ grid 7 7, Valid 7 7 S ∧ S.card = 14) ∧ (∃ S ⊆ grid 7 8, Valid 7 8 S ∧ S.card = 16) :=
  ⟨⟨_, (s7x7_card).2, s7x7_valid, (s7x7_card).1⟩, ⟨_, (s7x8_card).2, s7x8_valid, (s7x8_card).1⟩⟩

end Kagey001
