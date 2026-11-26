import KageyProblems.Problem001.ColumnLists

/-!
# Kagey's Problem 001 — small blackouts of Table S1 on five, six and eight rows

Explicit blackouts of Table S1 of `papers/extremal/supplement.tex` that are not covered by
`Kernel.lean`, `Boards.lean` and `SevenRows.lean`.  A blackout is written as the list of black
rows of its columns, left to right (`colsToPts` of `ColumnLists.lean`); the lists were produced
from the strings of the supplement, whose text and point counts were checked by the generating
script.

## Contents

* `s5x6`, `s5x7`, `s6x6`, `s6x7`, `s6x9`: valid, proved with `decide +kernel` through the test
  `boardOK` of `Boards.lean`; so `f(5,6) ≥ 11`, `f(5,7) ≥ 12`, `f(6,6) ≥ 12`, `f(6,7) ≥ 13`,
  `f(6,9) ≥ 16` (`small_lower_bounds`).  (`s6x9` is `S₉`.)
* `s6x12`, `s6x13`, `s6x14` (the blackouts `16,36,25,12,1^{m-8},23,34,45,56` with `m + 8`
  points), `s6x16` (`S₁₆`, 25 points), `s8x8` (17 points): the columns, with the theorem
  `*_card` (number of points and `⊆ grid h m`).

**Not proved here:** the validity of `s6x12`, `s6x13`, `s6x14`, `s6x16` and `s8x8`.  The kernel
decision through `boardOK` exceeded `6 GB` of memory (measured with `lean -M 6144`, for the
moduli `31`, `101` of `bucketOK`), so these decisions were stopped, as agreed.  (`s6x16` is the
restriction of the kernel-checked board `kT23` of `Boards.lean` to the first 16 columns.)  The
upper bounds and Lemma "sixbelow" (the row graphs of the `6`-row blackouts with `m + 8`
points) rest on SAT certificates or are not formalized.
-/

namespace Kagey001

open Finset

/-- Columns of the 5 x 6 blackout 15,12,23,3,34,45 (11 points). -/
def s5x6C : List (List ℕ) :=
  [[1, 5], [1, 2], [2, 3], [3], [3, 4], [4, 5]]

theorem s5x6_card : (colsToPts s5x6C).toFinset.card = 11 ∧
    (colsToPts s5x6C).toFinset ⊆ grid 5 6 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s5x6_valid : Valid 5 6 (colsToPts s5x6C).toFinset :=
  valid_of_boardOK (M := 53) (by norm_num) (by decide +kernel)

/-- Columns of the 5 x 7 blackout 1,12,23,3,34,45,15 (12 points). -/
def s5x7C : List (List ℕ) :=
  [[1], [1, 2], [2, 3], [3], [3, 4], [4, 5], [1, 5]]

theorem s5x7_card : (colsToPts s5x7C).toFinset.card = 12 ∧
    (colsToPts s5x7C).toFinset ⊆ grid 5 7 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s5x7_valid : Valid 5 7 (colsToPts s5x7C).toFinset :=
  valid_of_boardOK (M := 53) (by norm_num) (by decide +kernel)

/-- Columns of the 6 x 6 blackout 14,1,12,2,23,3456 (12 points). -/
def s6x6C : List (List ℕ) :=
  [[1, 4], [1], [1, 2], [2], [2, 3], [3, 4, 5, 6]]

theorem s6x6_card : (colsToPts s6x6C).toFinset.card = 12 ∧
    (colsToPts s6x6C).toFinset ⊆ grid 6 6 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s6x6_valid : Valid 6 6 (colsToPts s6x6C).toFinset :=
  valid_of_boardOK (M := 53) (by norm_num) (by decide +kernel)

/-- Columns of the 6 x 7 blackout 16,1,1,12,2,23,3456 (13 points). -/
def s6x7C : List (List ℕ) :=
  [[1, 6], [1], [1], [1, 2], [2], [2, 3], [3, 4, 5, 6]]

theorem s6x7_card : (colsToPts s6x7C).toFinset.card = 13 ∧
    (colsToPts s6x7C).toFinset ⊆ grid 6 7 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s6x7_valid : Valid 6 7 (colsToPts s6x7C).toFinset :=
  valid_of_boardOK (M := 53) (by norm_num) (by decide +kernel)

/-- Columns of the 6 x 9 blackout 12,23,34,45,6,6,36,56,25 (16 points). -/
def s6x9C : List (List ℕ) :=
  [[1, 2], [2, 3], [3, 4], [4, 5], [6], [6], [3, 6], [5, 6], [2, 5]]

theorem s6x9_card : (colsToPts s6x9C).toFinset.card = 16 ∧
    (colsToPts s6x9C).toFinset ⊆ grid 6 9 := by
  rw [grid_eq_gridC]; decide +kernel

set_option maxHeartbeats 0 in
theorem s6x9_valid : Valid 6 9 (colsToPts s6x9C).toFinset :=
  valid_of_boardOK (M := 31) (by norm_num) (by decide +kernel)

/-- Columns of the 6 x 12 blackout 16,36,25,12,1,1,1,1,23,34,45,56 (20 points). -/
def s6x12C : List (List ℕ) :=
  [[1, 6], [3, 6], [2, 5], [1, 2], [1], [1], [1], [1], [2, 3], [3, 4], [4, 5], [5, 6]]

theorem s6x12_card : (colsToPts s6x12C).toFinset.card = 20 ∧
    (colsToPts s6x12C).toFinset ⊆ grid 6 12 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 6 x 13 blackout 16,36,25,12,1,1,1,1,1,23,34,45,56 (21 points). -/
def s6x13C : List (List ℕ) :=
  [[1, 6], [3, 6], [2, 5], [1, 2], [1], [1], [1], [1], [1], [2, 3], [3, 4], [4, 5], [5, 6]]

theorem s6x13_card : (colsToPts s6x13C).toFinset.card = 21 ∧
    (colsToPts s6x13C).toFinset ⊆ grid 6 13 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 6 x 14 blackout 16,36,25,12,1,1,1,1,1,1,23,34,45,56 (22 points). -/
def s6x14C : List (List ℕ) :=
  [[1, 6], [3, 6], [2, 5], [1, 2], [1], [1], [1], [1], [1], [1], [2, 3], [3, 4], [4, 5], [5, 6]]

theorem s6x14_card : (colsToPts s6x14C).toFinset.card = 22 ∧
    (colsToPts s6x14C).toFinset ⊆ grid 6 14 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 6 x 16 blackout 36,14,25,6,6,16,6,6,56,45,4,4,4,34,23,12 (25 points). -/
def s6x16C : List (List ℕ) :=
  [[3, 6], [1, 4], [2, 5], [6], [6], [1, 6], [6], [6], [5, 6], [4, 5], [4], [4], [4], [3, 4], [2, 3], [1, 2]]

theorem s6x16_card : (colsToPts s6x16C).toFinset.card = 25 ∧
    (colsToPts s6x16C).toFinset ⊆ grid 6 16 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Columns of the 8 x 8 blackout 48,18,78,7,7,567,2345,12 (17 points). -/
def s8x8C : List (List ℕ) :=
  [[4, 8], [1, 8], [7, 8], [7], [7], [5, 6, 7], [2, 3, 4, 5], [1, 2]]

theorem s8x8_card : (colsToPts s8x8C).toFinset.card = 17 ∧
    (colsToPts s8x8C).toFinset ⊆ grid 8 8 := by
  rw [grid_eq_gridC]; decide +kernel

/-- Lower bounds from the kernel-checked blackouts of Table S1 on five and six rows. -/
theorem small_lower_bounds :
    (∃ S ⊆ grid 5 6, Valid 5 6 S ∧ S.card = 11) ∧ (∃ S ⊆ grid 5 7, Valid 5 7 S ∧ S.card = 12) ∧
    (∃ S ⊆ grid 6 6, Valid 6 6 S ∧ S.card = 12) ∧ (∃ S ⊆ grid 6 7, Valid 6 7 S ∧ S.card = 13) ∧
    (∃ S ⊆ grid 6 9, Valid 6 9 S ∧ S.card = 16) :=
  ⟨⟨_, s5x6_card.2, s5x6_valid, s5x6_card.1⟩, ⟨_, s5x7_card.2, s5x7_valid, s5x7_card.1⟩,
    ⟨_, s6x6_card.2, s6x6_valid, s6x6_card.1⟩, ⟨_, s6x7_card.2, s6x7_valid, s6x7_card.1⟩,
    ⟨_, s6x9_card.2, s6x9_valid, s6x9_card.1⟩⟩

end Kagey001
