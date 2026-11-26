import KageyProblems.Problem001.SevenRows
import KageyProblems.Problem001.Collar

/-!
# Kagey's Problem 001 — seven rows at large widths (conditional on one test board)

Section "Seven rows" of `papers/extremal/supplement.tex`: for `m ≥ 28` the paper obtains
`f(7, m) = m + 12` from Theorem "finite collar" applied to `S₂₈` with `W₇ = 10` singletons in
row `7` on its left.  The upper bound is the row bound.

## Contents

* `collar_extend_left`: the left-padding analogue of `collar_extend` of `CollarBoards.lean`
  (padding row `1` or `h`), unconditional.
* `seven_rows_large_of_test_board`: **conditional** on the validity of the test board `s7x38`
  (hypothesis `hv`, not proved in this development: the kernel decision exceeded the memory
  limit, see `SevenRows.lean`): for `m ≥ 28`, a valid blackout of the `7 × m` grid with
  `m + 12` points exists and every valid blackout has at most `m + 12` points.

The statement is given without the function `fval` of `CollarBoards.lean` (which would import
`Kernel.lean`); with it, it reads `fval 7 m = m + 12`.
-/

namespace Kagey001

open Finset

lemma spanW_seven : spanW 7 = 10 := by decide

/-- The padded board `S_{L,0}` translated to the columns `1, …, L + m`. -/
lemma pad_left_shift {h m₀ L : ℕ} {ρ : ℤ} {S₀ : Finset Pt} (hS₀ : S₀ ⊆ grid h m₀) :
    (pad h m₀ L 0 ρ S₀).map (shiftE L) =
      S₀.map (shiftE L) ∪ (Finset.Icc (1 : ℤ) L ×ˢ {ρ}) := by
  have hI : Finset.Icc ((m₀ : ℤ) + 1) (m₀ + ((0 : ℕ) : ℤ)) = ∅ := by
    ext x; simp only [mem_Icc, Nat.cast_zero, add_zero, Finset.notMem_empty, iff_false]; omega
  rw [pad, Finset.inter_eq_left.mpr hS₀, hI, Finset.union_empty]
  ext p
  constructor
  · intro hp
    obtain ⟨q, hq, rfl⟩ := mem_map.mp hp
    rcases mem_union.mp hq with hq | hq
    · exact mem_union_left _ (mem_map_of_mem _ hq)
    · refine mem_union_right _ ?_
      simp only [mem_product, mem_Icc, mem_singleton, shiftE_apply, Prod.fst_add,
        Prod.snd_add, add_zero] at hq ⊢
      omega
  · intro hp
    rcases mem_union.mp hp with hp | hp
    · obtain ⟨q, hq, rfl⟩ := mem_map.mp hp
      exact mem_map_of_mem _ (mem_union_left _ hq)
    · simp only [mem_product, mem_Icc, mem_singleton] at hp
      refine mem_map.mpr ⟨(p.1 - L, p.2), mem_union_right _ ?_, ?_⟩
      · simp only [mem_product, mem_Icc, mem_singleton]
        omega
      · ext <;> simp [shiftE_apply]

/-- A blackout of the `h × m₀` grid whose left test board (padding row `ρ ∈ {1, h}`, `W_h`
columns) is valid, preceded by `L` columns black only in row `ρ`, is a valid blackout of the
`h × (L + m₀)` grid with `L` more points. -/
theorem collar_extend_left {h m₀ : ℕ} (hh : 3 ≤ h) (hm₀ : 1 ≤ m₀) {ρ : ℤ}
    (hρ : ρ = 1 ∨ ρ = h) {S₀ : Finset Pt} (hS₀ : S₀ ⊆ grid h m₀)
    (hv : Valid h (spanW h + m₀)
      (S₀.map (shiftE (spanW h)) ∪ (Finset.Icc (1 : ℤ) (spanW h) ×ˢ {ρ}))) (L : ℕ) :
    S₀.map (shiftE L) ∪ (Finset.Icc (1 : ℤ) L ×ˢ {ρ}) ⊆ grid h (L + m₀) ∧
      Valid h (L + m₀) (S₀.map (shiftE L) ∪ (Finset.Icc (1 : ℤ) L ×ˢ {ρ})) ∧
      (S₀.map (shiftE L) ∪ (Finset.Icc (1 : ℤ) L ×ˢ {ρ})).card = S₀.card + L := by
  have hmap : S₀.map (shiftE L) ⊆ grid h (L + m₀) := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := mem_map.mp hp
    have := mem_grid.mp (hS₀ hq)
    rw [mem_grid, shiftE_apply]
    simp only [Prod.fst_add, Prod.snd_add, add_zero]
    push_cast
    omega
  have hρ' : 1 ≤ ρ ∧ ρ ≤ h := by omega
  refine ⟨?_, ?_, ?_⟩
  · intro p hp
    rcases mem_union.mp hp with hp | hp
    · exact hmap hp
    · simp only [mem_product, mem_Icc, mem_singleton] at hp
      rw [mem_grid]
      push_cast
      omega
  · have key := (finite_collar_valid hh hm₀ hρ S₀ true false (Or.inl rfl)).mpr
      (by
        rw [starLen_true, starLen_false, pad_left_shift hS₀, Nat.add_zero]
        exact hv) L 0 (fun h => absurd h (by simp)) (fun _ => rfl)
    rw [pad_left_shift hS₀, Nat.add_zero] at key
    exact key
  · have hdisj : Disjoint (S₀.map (shiftE L)) (Finset.Icc (1 : ℤ) L ×ˢ {ρ}) := by
      rw [Finset.disjoint_left]
      intro p hp hq
      obtain ⟨q, hq', rfl⟩ := mem_map.mp hp
      have := mem_grid.mp (hS₀ hq')
      simp only [mem_product, mem_Icc, mem_singleton, shiftE_apply, Prod.fst_add] at hq
      omega
    rw [card_union_of_disjoint hdisj, card_map, card_product, card_singleton, Int.card_Icc]
    omega

theorem s7x38_eq :
    (colsToPts s7x38C).toFinset =
      (colsToPts s7x28C).toFinset.map (shiftE ((10 : ℕ) : ℤ)) ∪
        (Finset.Icc (1 : ℤ) ((10 : ℕ) : ℤ) ×ˢ {7}) := by
  decide +kernel

/-- **Seven rows at large widths, conditional on the test board.**  If `S₂₈` with `W₇ = 10`
singletons in row `7` on its left (`s7x38`) is a valid blackout of the `7 × 38` grid (this
validity is not proved in this development, see `SevenRows.lean`), then for every `m ≥ 28` the
maximum size of a valid blackout of the `7 × m` grid is `m + 12`. -/
theorem seven_rows_large_of_test_board (hv : Valid 7 38 (colsToPts s7x38C).toFinset) {m : ℕ}
    (hm : 28 ≤ m) :
    (∃ S ⊆ grid 7 m, Valid 7 m S ∧ S.card = m + 12) ∧
      ∀ S ⊆ grid 7 m, Valid 7 m S → S.card ≤ m + 12 := by
  refine ⟨?_, fun S hS hv' => by simpa using row_bound (by omega) hS hv'⟩
  obtain ⟨L, rfl⟩ : ∃ L, m = L + 28 := ⟨m - 28, by omega⟩
  have hv' : Valid 7 (spanW 7 + 28)
      ((colsToPts s7x28C).toFinset.map (shiftE (spanW 7)) ∪
        (Finset.Icc (1 : ℤ) (spanW 7) ×ˢ {(7 : ℤ)})) := by
    rw [spanW_seven, ← s7x38_eq]
    exact hv
  obtain ⟨hsub, hval, hc⟩ := collar_extend_left (h := 7) (m₀ := 28) (by norm_num) (by norm_num)
    (ρ := 7) (Or.inr (by norm_num)) (s7x28_card).2 hv' L
  refine ⟨_, hsub, hval, ?_⟩
  rw [hc, (s7x28_card).1]
  omega

end Kagey001
