import KageyProblems.Problem001.Equality
import KageyProblems.Problem001.AxisCycles

/-!
# Kagey's Problem 001 — the converse of the equality structure theorem, and small widths

Theorem "equality" (`papers/extremal/sections/sec3_rowbound.tex`), the direction
"(a), (b), (c) imply axis-valid", and Corollary "small m".

The paper's proof: by (a) and (b) no two columns share two black rows, so there is no black
four-cycle; a black six-cycle needs doubles on `{a, b}`, `{b, c}`, `{a, c}`, which is
impossible for a bipartite row graph; then the girth lemma applies.  Here the girth lemma is
`axis_collision_cycle` of `AxisCycles.lean` (two distinct axis-aligned corner sets with the same
presentation give a black four- or six-cycle).

## Contents

* `axisValid_of_no_cycles`: no black four-cycle and no black six-cycle imply `AxisValid`.
* `axisValid_of_structure`: (a), (b) and "every double has one row in `A` and one outside"
  imply `AxisValid` (no hypothesis on `h`, `m`, the size of `A`, or the number of points).
* `equality_converse`: the converse direction with (c) exactly as in `equality_structure`,
  for `h ≥ 4`, `m ≥ 3` (these two hypotheses are not used by the proof).
* `axisValid_iff_structure`: both directions together, for `S ⊆ grid h m` with
  `m + ⌊h²/4⌋` points.
* `small_m_bound`: Corollary "small m": for `h ≥ 4` and `3 ≤ m < ⌊h²/4⌋`, every valid
  blackout of the `h × m` grid has at most `m + ⌊h²/4⌋ - 1` points.

The only hypotheses beyond the paper's statements: the blackout is a subset of the grid, and
"axis-valid" means no two axis-aligned rectangles of the grid have the same presentation
(`AxisValid`, as in `RowBound.lean`).  The converse does not need the cardinality of `S`; the
complete-bipartite part of (c) (every cross pair occurs) is not used either.
-/

namespace Kagey001

open Finset

section Converse

variable {h m : ℕ} {S : Finset Pt}

/-- Two black rows in a column give a black-row set with at least two elements. -/
lemma two_le_card_blackRows (hS : S ⊆ grid h m) {i r s : ℤ} (hr : (i, r) ∈ S)
    (hs : (i, s) ∈ S) (hrs : r ≠ s) : 2 ≤ (blackRows h S i).card := by
  obtain ⟨k, hk, hkm⟩ := row_of_mem hS hr
  obtain ⟨l, hl, hlm⟩ := row_of_mem hS hs
  have hkl : k ≠ l := by
    rintro rfl
    omega
  have hsub : ({k, l} : Finset (Fin h)) ⊆ blackRows h S i := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl <;> assumption
  calc 2 = ({k, l} : Finset (Fin h)).card := (card_pair hkl).symm
    _ ≤ _ := card_le_card hsub

/-- In a column with exactly two black rows, the black rows are the two given ones. -/
lemma blackRows_pair (hS : S ⊆ grid h m) {i r s : ℤ} (hc : (blackRows h S i).card = 2)
    (hr : (i, r) ∈ S) (hs : (i, s) ∈ S) (hrs : r ≠ s) :
    ∃ k l : Fin h, ((k : ℕ) : ℤ) + 1 = r ∧ ((l : ℕ) : ℤ) + 1 = s ∧
      blackRows h S i = {k, l} := by
  obtain ⟨k, hk, hkm⟩ := row_of_mem hS hr
  obtain ⟨l, hl, hlm⟩ := row_of_mem hS hs
  have hkl : k ≠ l := by
    rintro rfl
    omega
  have hsub : ({k, l} : Finset (Fin h)) ⊆ blackRows h S i := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl <;> assumption
  exact ⟨k, l, hk, hl, (eq_of_subset_of_card_le hsub (by rw [hc, card_pair hkl])).symm⟩

/-- The girth step: a blackout without black four- and six-cycles is axis-valid. -/
theorem axisValid_of_no_cycles (hn4 : ¬ BlackFourCycle S) (hn6 : ¬ BlackSixCycle S) :
    AxisValid h m S := by
  intro C₁ h₁ C₂ h₂ hp
  by_contra hne
  obtain ⟨a, b, c, d, hab, hcd, -, -, -, -, rfl⟩ := h₁
  obtain ⟨a', b', c', d', hab', hcd', -, -, -, -, rfl⟩ := h₂
  rcases axis_collision_cycle ⟨a, b, c, d, hab, hcd, rfl⟩ ⟨a', b', c', d', hab', hcd', rfl⟩
    hne hp with h4 | h6
  exacts [hn4 h4, hn6 h6]

/-- Conditions (a), (b) and the bipartition part of (c) give axis-validity. -/
theorem axisValid_of_structure (hS : S ⊆ grid h m)
    (ha : ∀ i ∈ Finset.Icc (1 : ℤ) m,
      (blackRows h S i).card = 1 ∨ (blackRows h S i).card = 2)
    (hb : ∀ i ∈ Finset.Icc (1 : ℤ) m, ∀ i' ∈ Finset.Icc (1 : ℤ) m, i ≠ i' →
      (blackRows h S i).card = 2 → (blackRows h S i').card = 2 →
      blackRows h S i ≠ blackRows h S i')
    (A : Finset ℤ)
    (hc : ∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 → ∀ r s : ℤ,
        (i, r) ∈ S → (i, s) ∈ S → r ≠ s → (r ∈ A ↔ s ∉ A)) :
    AxisValid h m S := by
  -- a column with two distinct black rows is a double
  have dbl : ∀ {i r s : ℤ}, (i, r) ∈ S → (i, s) ∈ S → r ≠ s →
      i ∈ Finset.Icc (1 : ℤ) m ∧ (blackRows h S i).card = 2 := by
    intro i r s hr hs hrs
    have hg := mem_grid'.mp (hS hr)
    have hi : i ∈ Finset.Icc (1 : ℤ) m := mem_Icc.mpr ⟨hg.1, hg.2.1⟩
    have h2 := two_le_card_blackRows hS hr hs hrs
    rcases ha i hi with h1 | h1
    · omega
    · exact ⟨hi, h1⟩
  refine axisValid_of_no_cycles ?_ ?_
  · rintro ⟨i, i', j, j', hii, hjj, h1, h2, h3, h4⟩
    obtain ⟨hi, hci⟩ := dbl h1 h2 hjj
    obtain ⟨hi', hci'⟩ := dbl h3 h4 hjj
    obtain ⟨k, l, hk, hl, hB⟩ := blackRows_pair hS hci h1 h2 hjj
    obtain ⟨k', l', hk', hl', hB'⟩ := blackRows_pair hS hci' h3 h4 hjj
    have e1 : k = k' := Fin.ext (by omega)
    have e2 : l = l' := Fin.ext (by omega)
    exact hb i hi i' hi' hii hci hci' (by rw [hB, hB', e1, e2])
  · rintro ⟨a, b, c, x, y, z, hab, hbc, hca, -, -, -, h1, h2, h3, h4, h5, h6⟩
    obtain ⟨hx, hcx⟩ := dbl h1 h2 hab
    obtain ⟨hy, hcy⟩ := dbl h3 h4 hbc
    obtain ⟨hz, hcz⟩ := dbl h5 h6 hca
    have t1 := hc x hx hcx a b h1 h2 hab
    have t2 := hc y hy hcy b c h3 h4 hbc
    have t3 := hc z hz hcz c a h5 h6 hca
    tauto

/-- **Theorem "equality", converse direction.**  For `h ≥ 4`, `m ≥ 3` and `S ⊆ grid h m`:
if (a) every column has one or two black rows, (b) distinct doubles have distinct row pairs, and
(c) there is a set `A` of `⌈h/2⌉` rows such that every double has one row in `A` and one
outside and every pair `(r, s)` with `r ∈ A`, `s ∉ A` is the pair of a double (the
hypothesis in the form concluded by `equality_structure`), then `S` is axis-valid.  The
hypotheses `4 ≤ h`, `3 ≤ m`, `A.card = (h + 1) / 2` and the completeness of the cross pairs
are not used. -/
theorem equality_converse (_hh : 4 ≤ h) (_hm : 3 ≤ m) (hS : S ⊆ grid h m)
    (ha : ∀ i ∈ Finset.Icc (1 : ℤ) m,
      (blackRows h S i).card = 1 ∨ (blackRows h S i).card = 2)
    (hb : ∀ i ∈ Finset.Icc (1 : ℤ) m, ∀ i' ∈ Finset.Icc (1 : ℤ) m, i ≠ i' →
      (blackRows h S i).card = 2 → (blackRows h S i').card = 2 →
      blackRows h S i ≠ blackRows h S i')
    (hc : ∃ A : Finset ℤ, A ⊆ Finset.Icc (1 : ℤ) h ∧ A.card = (h + 1) / 2 ∧
      (∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 → ∀ r s : ℤ,
        (i, r) ∈ S → (i, s) ∈ S → r ≠ s → (r ∈ A ↔ s ∉ A)) ∧
      (∀ r s : ℤ, 1 ≤ r → r ≤ h → 1 ≤ s → s ≤ h → r ∈ A → s ∉ A →
        ∃ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 ∧ (i, r) ∈ S ∧ (i, s) ∈ S)) :
    AxisValid h m S := by
  obtain ⟨A, -, -, hA, -⟩ := hc
  exact axisValid_of_structure hS ha hb A hA

/-- **Theorem "equality" (both directions)** for `h ≥ 4`, `m ≥ 3` and `S ⊆ grid h m` with
`m + ⌊h²/4⌋` points: `S` is axis-valid if and only if (a), (b), (c) hold. -/
theorem axisValid_iff_structure (hh : 4 ≤ h) (hm : 3 ≤ m) (hS : S ⊆ grid h m)
    (hcard : S.card = m + h ^ 2 / 4) :
    AxisValid h m S ↔
      ((∀ i ∈ Finset.Icc (1 : ℤ) m,
        (blackRows h S i).card = 1 ∨ (blackRows h S i).card = 2) ∧
      (∀ i ∈ Finset.Icc (1 : ℤ) m, ∀ i' ∈ Finset.Icc (1 : ℤ) m, i ≠ i' →
        (blackRows h S i).card = 2 → (blackRows h S i').card = 2 →
        blackRows h S i ≠ blackRows h S i') ∧
      ∃ A : Finset ℤ, A ⊆ Finset.Icc (1 : ℤ) h ∧ A.card = (h + 1) / 2 ∧
        (∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 → ∀ r s : ℤ,
          (i, r) ∈ S → (i, s) ∈ S → r ≠ s → (r ∈ A ↔ s ∉ A)) ∧
        (∀ r s : ℤ, 1 ≤ r → r ≤ h → 1 ≤ s → s ≤ h → r ∈ A → s ∉ A →
          ∃ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 ∧ (i, r) ∈ S ∧
            (i, s) ∈ S)) := by
  constructor
  · intro hv
    obtain ⟨h1, h2, h3⟩ := equality_structure hh hm hS hv hcard
    exact ⟨h1, h2, h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact equality_converse hh hm hS h1 h2 h3

end Converse

section SmallM

variable {h m : ℕ} {S : Finset Pt}

/-- **Corollary "small m".**  Let `h ≥ 4` and `3 ≤ m < ⌊h²/4⌋`.  Every valid blackout of the
`h × m` grid has at most `m + ⌊h²/4⌋ - 1` points, i.e. `f(h, m) ≤ m + q_h - 1`.  (The
statement `m_h ≥ q_h` of the paper depends on the definition of `m_h`, which is not in the Lean
development.) -/
theorem small_m_bound (hh : 4 ≤ h) (hm : 3 ≤ m) (hmq : m < h ^ 2 / 4)
    (hS : S ⊆ grid h m) (hv : Valid h m S) :
    S.card + 1 ≤ m + h ^ 2 / 4 := by
  have hle := row_bound hm hS hv
  by_contra hcon
  have hcard : S.card = m + h ^ 2 / 4 := by omega
  obtain ⟨hA, -⟩ := equality_structure hh hm hS hv.axisValid hcard
  classical
  have hsum := card_eq_sum_blackRows hS
  have hS2 : S.card = m + ((Finset.Icc (1 : ℤ) m).filter
      (fun i => (blackRows h S i).card = 2)).card := by
    rw [hsum]
    have : ∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card =
        1 + (if (blackRows h S i).card = 2 then 1 else 0) := by
      intro i hi
      rcases hA i hi with h1 | h1 <;> simp [h1]
    rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_boole]
    simp
  have hD : ((Finset.Icc (1 : ℤ) m).filter
      (fun i => (blackRows h S i).card = 2)).card ≤ m := by
    calc _ ≤ (Finset.Icc (1 : ℤ) m).card := card_le_card (filter_subset _ _)
      _ = m := by simp
  omega

end SmallM

end Kagey001
