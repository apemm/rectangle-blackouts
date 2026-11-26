import KageyProblems.Problem001.Tilt

/-!
# Kagey's Problem 001 — windows: black corners of tilted rectangles

The three steps behind Proposition "window" (`papers/extremal/drafts/window_conjecture.tex`).

## Contents

* `rect_mem_of_coords`: a corner set `{p, p+u, p+v, p+u+v}` written in coordinates lies in
  `Rects h m` once its four corners lie in the grid.
* `false_of_symmDiff_black`: a valid blackout cannot contain the symmetric difference of the
  corner sets of two distinct rectangles of the grid (Lemma 1).
* `tilt_not_subset`: **Lemma "fully black"** — for `h, m ≥ 4`, no tilted rectangle of the grid
  has all four corners black under a valid blackout.
* `IsTilt.ne_axisRect`: a tilted corner set is never an axis-aligned one.
* `three_black_no_pair`: **the three-black-corners step** — if a tilted rectangle of the grid
  shows exactly one corner `(x, ρ)`, there are no `σ ≠ ρ` and `z ≠ x` with `(x, σ)`, `(z, ρ)`,
  `(z, σ)` all black.
* `runs_count`: **the counting step** — a list of `m` booleans with `q` entries `true` and no
  `w + 1` consecutive entries `true` (`w ≥ 1`) has `m ≥ q + ⌊(q - 1)/w⌋`.
* `tilt_black_le_two`: with the structure of Theorem "equality" as hypotheses (every double has
  a black point in each part, and every pair of rows from different parts is the pair of some
  column), every tilted rectangle with its corners in doubles has at most two black corners.
  Theorem "equality" itself is not formalized.
-/

namespace Kagey001

open Finset

-- The corner bookkeeping below runs one tactic on many goals; not every simp lemma is used in
-- every goal.
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

/-! ### Two rectangles with a black symmetric difference -/

/-- A corner set written in coordinates is a rectangle of the `h × m` grid once its four
corners lie in the grid. -/
lemma rect_mem_of_coords {h m : ℕ} (p1 p2 u1 u2 v1 v2 : ℤ) (hu : u1 ≠ 0 ∨ u2 ≠ 0)
    (hv : v1 ≠ 0 ∨ v2 ≠ 0) (hperp : u1 * v1 + u2 * v2 = 0)
    (hg : ∀ q ∈ ({(p1, p2), (p1 + u1, p2 + u2), (p1 + v1, p2 + v2),
      (p1 + u1 + v1, p2 + u2 + v2)} : Finset Pt), 1 ≤ q.1 ∧ q.1 ≤ m ∧ 1 ≤ q.2 ∧ q.2 ≤ h) :
    ({(p1, p2), (p1 + u1, p2 + u2), (p1 + v1, p2 + v2), (p1 + u1 + v1, p2 + u2 + v2)} :
      Finset Pt) ∈ Rects h m := by
  refine ⟨⟨(p1, p2), (u1, u2), (v1, v2), ?_, ?_, hperp, ?_⟩, ?_⟩
  · intro h0
    simp only [Prod.mk_eq_zero] at h0
    omega
  · intro h0
    simp only [Prod.mk_eq_zero] at h0
    omega
  · simp only [Prod.mk_add_mk]
  · intro q hq
    exact mem_grid.mpr (hg q hq)

/-- **Lemma 1, used negatively.** Under a valid blackout, two distinct rectangles of the grid
cannot have their whole symmetric difference black. Distinctness is given by a corner `X` of
`R₁` that is not a corner of `R₂`. -/
theorem false_of_symmDiff_black {h m : ℕ} {S : Finset Pt} (hv : Valid h m S)
    {R₁ R₂ : Finset Pt} (h₁ : R₁ ∈ Rects h m) (h₂ : R₂ ∈ Rects h m) {X : Pt} (hX₁ : X ∈ R₁)
    (hX₂ : X ∉ R₂) (hs₁ : ∀ x ∈ R₁, x ∈ R₂ ∨ x ∈ S) (hs₂ : ∀ x ∈ R₂, x ∈ R₁ ∨ x ∈ S) :
    False := by
  have hne : R₁ ≠ R₂ := fun e => hX₂ (e ▸ hX₁)
  obtain ⟨x, hx, hxS⟩ := (valid_iff_hitting h m S).mp hv R₁ h₁ R₂ h₂ hne
  rcases mem_symmDiff.mp hx with ⟨a, b⟩ | ⟨a, b⟩
  · exact ((hs₁ x a).resolve_left b) |> hxS
  · exact ((hs₂ x a).resolve_left b) |> hxS

/-! ### Lemma "fully black" -/

/-- The case of a diagonal `p, p + u + v` that is not parallel to an axis: the axis-aligned
rectangle with this diagonal and the rectangle with the diagonals `p+u, p+v` and the other
diagonal of the axis-aligned one have the symmetric difference `{p, p+u, p+v, p+u+v}`. -/
lemma false_of_black_diag {h m : ℕ} {S : Finset Pt} (hv : Valid h m S) (p1 p2 a b c d : ℤ)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0) (hperp : a * c + b * d = 0)
    (hac : a + c ≠ 0) (hbd : b + d ≠ 0)
    (hg : ({(p1, p2), (p1 + a, p2 + b), (p1 + c, p2 + d), (p1 + a + c, p2 + b + d)} :
      Finset Pt) ⊆ grid h m)
    (hS : ({(p1, p2), (p1 + a, p2 + b), (p1 + c, p2 + d), (p1 + a + c, p2 + b + d)} :
      Finset Pt) ⊆ S) : False := by
  have g1 := mem_grid.mp (hg (by simp : ((p1, p2) : Pt) ∈ _))
  have g2 := mem_grid.mp (hg (by simp : ((p1 + a, p2 + b) : Pt) ∈ _))
  have g3 := mem_grid.mp (hg (by simp : ((p1 + c, p2 + d) : Pt) ∈ _))
  have g4 := mem_grid.mp (hg (by simp : ((p1 + a + c, p2 + b + d) : Pt) ∈ _))
  simp only at g1 g2 g3 g4
  have h₁ := rect_mem_of_coords (h := h) (m := m) p1 p2 (a + c) 0 0 (b + d)
    (Or.inl hac) (Or.inr hbd) (by ring) (by
      intro q hq
      simp only [mem_insert, mem_singleton] at hq
      rcases hq with rfl | rfl | rfl | rfl <;> dsimp only <;> omega)
  have h₂ := rect_mem_of_coords (h := h) (m := m) (p1 + a) (p2 + b) c (-b) (-a) d
    (Or.inl hc) (Or.inl (by omega)) (by linear_combination -hperp) (by
      intro q hq
      simp only [mem_insert, mem_singleton] at hq
      rcases hq with rfl | rfl | rfl | rfl <;> dsimp only <;> omega)
  refine false_of_symmDiff_black hv h₁ h₂ (X := (p1, p2)) (by simp) ?_ ?_ ?_
  · simp only [mem_insert, mem_singleton, Prod.mk.injEq]
    omega
  all_goals
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    all_goals first
      | (left; simp only [mem_insert, mem_singleton, Prod.mk.injEq, true_or, or_true,
          true_and, and_true] <;> omega)
      | (right; apply hS; simp only [mem_insert, mem_singleton, Prod.mk.injEq, true_or,
          or_true, true_and, and_true] <;> omega)

/-- The square case: the corners `c ± (d, 0)`, `c ± (0, d)` with `d ≥ 1` are not all black
under a valid blackout of a grid with `h, m ≥ 4`. -/
lemma false_of_black_square {h m : ℕ} (hh : 4 ≤ h) (hm : 4 ≤ m) {S : Finset Pt}
    (hv : Valid h m S) (c1 c2 d : ℤ) (hd : 1 ≤ d) (b1 : 1 ≤ c1 - d) (b2 : c1 + d ≤ m)
    (b3 : 1 ≤ c2 - d) (b4 : c2 + d ≤ h)
    (hS : ({(c1 + d, c2), (c1 - d, c2), (c1, c2 + d), (c1, c2 - d)} : Finset Pt) ⊆ S) :
    False := by
  rcases lt_or_eq_of_le hd with hd2 | rfl
  · -- `d ≥ 2`: cut the square along the lattice line one step from a side.
    have h₁ := rect_mem_of_coords (h := h) (m := m) (c1 - d) c2 d (-d) 1 1
      (Or.inl (by omega)) (Or.inl (by omega)) (by ring) (by
        intro q hq
        simp only [mem_insert, mem_singleton] at hq
        rcases hq with rfl | rfl | rfl | rfl <;> dsimp only <;> omega)
    have h₂ := rect_mem_of_coords (h := h) (m := m) (c1 - d + 1) (c2 + 1) d (-d) (d - 1) (d - 1)
      (Or.inl (by omega)) (Or.inl (by omega)) (by ring) (by
        intro q hq
        simp only [mem_insert, mem_singleton] at hq
        rcases hq with rfl | rfl | rfl | rfl <;> dsimp only <;> omega)
    refine false_of_symmDiff_black hv h₁ h₂ (X := (c1 - d, c2)) (by simp) ?_ ?_ ?_
    · simp only [mem_insert, mem_singleton, Prod.mk.injEq]
      omega
    all_goals
      intro x hx
      simp only [mem_insert, mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      all_goals first
        | (left; simp only [mem_insert, mem_singleton, Prod.mk.injEq, true_or, or_true,
            true_and, and_true] <;> omega)
        | (right; apply hS; simp only [mem_insert, mem_singleton, Prod.mk.injEq, true_or,
            or_true, true_and, and_true] <;> omega)
  · -- `d = 1`: a diagonal translate and the union of the square with it.
    obtain ⟨s, hs, hs1, hs2⟩ : ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ 1 ≤ c1 + 2 * s ∧ c1 + 2 * s ≤ m := by
      by_cases hc : c1 + 2 ≤ m
      · exact ⟨1, Or.inl rfl, by omega, by omega⟩
      · exact ⟨-1, Or.inr rfl, by omega, by omega⟩
    obtain ⟨t, ht, ht1, ht2⟩ : ∃ t : ℤ, (t = 1 ∨ t = -1) ∧ 1 ≤ c2 + 2 * t ∧ c2 + 2 * t ≤ h := by
      by_cases hc : c2 + 2 ≤ h
      · exact ⟨1, Or.inl rfl, by omega, by omega⟩
      · exact ⟨-1, Or.inr rfl, by omega, by omega⟩
    have hperp : s * s + t * -t = 0 := by
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> norm_num
    have h₁ := rect_mem_of_coords (h := h) (m := m) c1 (c2 + t) s t s (-t)
      (Or.inl (by omega)) (Or.inl (by omega)) hperp (by
        intro q hq
        simp only [mem_insert, mem_singleton] at hq
        rcases hq with rfl | rfl | rfl | rfl <;> dsimp only <;> omega)
    have h₂ := rect_mem_of_coords (h := h) (m := m) (c1 - s) c2 (s + s) (t + t) s (-t)
      (Or.inl (by omega)) (Or.inl (by omega)) (by linear_combination 2 * hperp) (by
        intro q hq
        simp only [mem_insert, mem_singleton] at hq
        rcases hq with rfl | rfl | rfl | rfl <;> dsimp only <;> omega)
    refine false_of_symmDiff_black hv h₁ h₂ (X := (c1, c2 + t)) (by simp) ?_ ?_ ?_
    · simp only [mem_insert, mem_singleton, Prod.mk.injEq]
      omega
    all_goals
      intro x hx
      simp only [mem_insert, mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      all_goals first
        | (left; simp only [mem_insert, mem_singleton, Prod.mk.injEq, true_or, or_true,
            true_and, and_true] <;> omega)
        | (right; apply hS; simp only [mem_insert, mem_singleton, Prod.mk.injEq, true_or,
            or_true, true_and, and_true] <;> omega)

/-- **Lemma "fully black".** Let `h, m ≥ 4`. Under a valid blackout `S` of the `h × m` grid, no
tilted rectangle with its corners in the grid has all four corners black. -/
theorem tilt_not_subset {h m : ℕ} (hh : 4 ≤ h) (hm : 4 ≤ m) {S : Finset Pt}
    (hv : Valid h m S) {C : Finset Pt} (hC : IsTilt C) (hg : C ⊆ grid h m) : ¬ C ⊆ S := by
  intro hS
  obtain ⟨⟨p1, p2⟩, ⟨a, b⟩, ⟨c, d⟩, ha, hb, hc, hd, hperp, rfl⟩ := hC
  dsimp only at ha hb hc hd hperp
  simp only [Prod.mk_add_mk] at hg hS
  have g1 := mem_grid.mp (hg (by simp : ((p1, p2) : Pt) ∈ _))
  have g2 := mem_grid.mp (hg (by simp : ((p1 + a, p2 + b) : Pt) ∈ _))
  have g3 := mem_grid.mp (hg (by simp : ((p1 + c, p2 + d) : Pt) ∈ _))
  have g4 := mem_grid.mp (hg (by simp : ((p1 + a + c, p2 + b + d) : Pt) ∈ _))
  simp only at g1 g2 g3 g4
  by_cases h1 : a + c ≠ 0 ∧ b + d ≠ 0
  · exact false_of_black_diag hv p1 p2 a b c d ha hb hc hd hperp h1.1 h1.2 hg hS
  by_cases h2 : c - a ≠ 0 ∧ d - b ≠ 0
  · -- the other diagonal, from `p + u` to `p + v`
    have e : ({(p1 + a, p2 + b), (p1 + a + -a, p2 + b + -b), (p1 + a + c, p2 + b + d),
        (p1 + a + -a + c, p2 + b + -b + d)} : Finset Pt) =
        {(p1, p2), (p1 + a, p2 + b), (p1 + c, p2 + d), (p1 + a + c, p2 + b + d)} := by
      ext ⟨x, y⟩
      simp only [mem_insert, mem_singleton, Prod.mk.injEq]
      omega
    exact false_of_black_diag hv (p1 + a) (p2 + b) (-a) (-b) c d (by omega) (by omega) hc hd
      (by linear_combination -hperp) (by omega) (by omega) (e ▸ hg) (e ▸ hS)
  -- both diagonals are parallel to the axes: a square
  have hsq : (c = -a ∧ d = b) ∨ (c = a ∧ d = -b) := by omega
  rcases hsq with ⟨hc', hd'⟩ | ⟨hc', hd'⟩
  · have hab : (b - a) * (b + a) = 0 := by linear_combination hperp - a * hc' - b * hd'
    have hab' : b = a ∨ b = -a := by
      rcases mul_eq_zero.mp hab with e | e
      · exact Or.inl (by omega)
      · exact Or.inr (by omega)
    rcases lt_or_gt_of_ne ha with hneg | hpos
    · refine false_of_black_square hh hm hv p1 (p2 + b) (-a) (by omega) (by omega) (by omega)
        (by omega) (by omega) ?_
      intro ⟨x, y⟩ hq
      apply hS
      simp only [mem_insert, mem_singleton, Prod.mk.injEq] at hq ⊢
      omega
    · refine false_of_black_square hh hm hv p1 (p2 + b) a (by omega) (by omega) (by omega)
        (by omega) (by omega) ?_
      intro ⟨x, y⟩ hq
      apply hS
      simp only [mem_insert, mem_singleton, Prod.mk.injEq] at hq ⊢
      omega
  · have hab : (b - a) * (b + a) = 0 := by linear_combination -hperp + a * hc' + b * hd'
    have hab' : b = a ∨ b = -a := by
      rcases mul_eq_zero.mp hab with e | e
      · exact Or.inl (by omega)
      · exact Or.inr (by omega)
    rcases lt_or_gt_of_ne ha with hneg | hpos
    · refine false_of_black_square hh hm hv (p1 + a) p2 (-a) (by omega) (by omega) (by omega)
        (by omega) (by omega) ?_
      intro ⟨x, y⟩ hq
      apply hS
      simp only [mem_insert, mem_singleton, Prod.mk.injEq] at hq ⊢
      omega
    · refine false_of_black_square hh hm hv (p1 + a) p2 a (by omega) (by omega) (by omega)
        (by omega) (by omega) ?_
      intro ⟨x, y⟩ hq
      apply hS
      simp only [mem_insert, mem_singleton, Prod.mk.injEq] at hq ⊢
      omega

/-! ### Three black corners -/

/-- A tilted corner set is never the corner set of an axis-aligned rectangle. -/
theorem IsTilt.ne_axisRect {C : Finset Pt} (hC : IsTilt C) (x z ρ σ : ℤ) :
    C ≠ axisRect x z ρ σ := by
  intro e
  obtain ⟨⟨p1, p2⟩, ⟨a, b⟩, ⟨c, d⟩, ha, hb, hc, hd, hperp, rfl⟩ := hC
  dsimp only at ha hb hc hd hperp
  have m1 : ((p1, p2) : Pt) ∈ axisRect x z ρ σ := e ▸ (by simp)
  have m2 : ((p1, p2) + (a, b) : Pt) ∈ axisRect x z ρ σ := e ▸ (by simp)
  have m3 : ((p1, p2) + (c, d) : Pt) ∈ axisRect x z ρ σ := e ▸ (by simp)
  simp only [axisRect, mem_insert, mem_singleton, Prod.mk_add_mk, Prod.mk.injEq] at m1 m2 m3
  have e1 : c = a := by omega
  have e2 : d = b := by omega
  subst e1 e2
  nlinarith [mul_self_pos.mpr ha, mul_self_pos.mpr hb]

/-- **Three black corners.** Let `S ⊆ grid h m` be a valid blackout and `T` a tilted rectangle
of the grid whose only white corner is `(x, ρ)`, that is `pres S T = {(x, ρ)}`. Then there are
no row `σ ≠ ρ` and column `z ≠ x` with `(x, σ)`, `(z, ρ)` and `(z, σ)` all black: otherwise the
axis-aligned rectangle `{x, z} × {ρ, σ}` would also show only `(x, ρ)`. -/
theorem three_black_no_pair {h m : ℕ} {S : Finset Pt} (hS : S ⊆ grid h m) (hv : Valid h m S)
    {T : Finset Pt} (hT : T ∈ Rects h m) (htilt : IsTilt T) {x ρ : ℤ}
    (hw : pres S T = {(x, ρ)}) {z σ : ℤ} (hzx : z ≠ x) (hσρ : σ ≠ ρ)
    (h₁ : (x, σ) ∈ S) (h₂ : (z, ρ) ∈ S) (h₃ : (z, σ) ∈ S) : False := by
  have hxρ : (x, ρ) ∈ T \ S := by
    rw [← pres, hw]
    exact mem_singleton_self _
  rw [mem_sdiff] at hxρ
  have gx := mem_grid.mp (hT.2 hxρ.1)
  have gz := mem_grid.mp (hS h₂)
  have gσ := mem_grid.mp (hS h₁)
  simp only at gx gz gσ
  have hA : axisRect x z ρ σ ∈ Rects h m :=
    axisRect_mem (Ne.symm hzx) (Ne.symm hσρ) ⟨gx.1, gx.2.1⟩ ⟨gz.1, gz.2.1⟩
      ⟨gx.2.2.1, gx.2.2.2⟩ ⟨gσ.2.2.1, gσ.2.2.2⟩
  have hpA : pres S (axisRect x z ρ σ) = {(x, ρ)} := by
    ext ⟨a, b⟩
    simp only [pres, axisRect, mem_sdiff, mem_insert, mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨(⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩), hn⟩
      · exact ⟨rfl, rfl⟩
      all_goals exact (hn ‹_›).elim
    · rintro ⟨rfl, rfl⟩
      exact ⟨Or.inl ⟨rfl, rfl⟩, hxρ.2⟩
  exact htilt.ne_axisRect x z ρ σ (hv T hT _ hA (hw.trans hpA.symm))

/-! ### The counting step -/

/-- A list of booleans has as many entries as `true` and `false` entries together. -/
lemma count_true_add_count_false (L : List Bool) :
    L.count true + L.count false = L.length := by
  induction L with
  | nil => rfl
  | cons x L ih => cases x <;> simp <;> omega

/-- The invariant of the counting step: a list with no `w + 1` consecutive entries `true` has a
leading run of `r ≤ w` entries `true` with `#true ≤ w · #false + r`. -/
lemma runs_count_aux (w : ℕ) (L : List Bool) (hrun : ¬ List.replicate (w + 1) true <:+: L) :
    ∃ r, r ≤ w ∧ List.replicate r true <+: L ∧ L.count true ≤ w * L.count false + r := by
  induction L with
  | nil => exact ⟨0, Nat.zero_le _, List.nil_prefix, by simp⟩
  | cons x L ih =>
    obtain ⟨r, hr, hpre, hcnt⟩ := ih (fun hinf => hrun (hinf.trans (List.suffix_cons _ _).isInfix))
    cases x
    · refine ⟨0, Nat.zero_le _, List.nil_prefix, ?_⟩
      simp only [List.count_cons]
      simp only [beq_self_eq_true, if_true, Bool.false_eq_true, beq_iff_eq, if_false,
        mul_add, mul_one]
      omega
    · rcases lt_or_eq_of_le hr with hlt | rfl
      · refine ⟨r + 1, hlt, ?_, ?_⟩
        · rw [List.replicate_succ]
          exact List.cons_prefix_cons.mpr ⟨rfl, hpre⟩
        · simp
          omega
      · exact absurd (by
          rw [List.replicate_succ]
          exact (List.cons_prefix_cons.mpr ⟨rfl, hpre⟩).isInfix) hrun

/-- **The counting step.** Read the columns of a board of width `m` from left to right and mark
each double `true` and each single `false`. If there are `q` doubles and no `w + 1` consecutive
doubles (every maximal run of doubles has length at most `w`), with `w ≥ 1`, then
`m ≥ q + ⌊(q - 1)/w⌋`. -/
theorem runs_count (L : List Bool) {w : ℕ} (hw : 1 ≤ w)
    (hrun : ¬ List.replicate (w + 1) true <:+: L) :
    L.count true + (L.count true - 1) / w ≤ L.length := by
  obtain ⟨r, hr, -, hcnt⟩ := runs_count_aux w L hrun
  have hsum := count_true_add_count_false L
  have hdiv : (L.count true - 1) / w ≤ L.count false := by
    apply Nat.lt_succ_iff.mp
    rw [Nat.div_lt_iff_lt_mul (by omega)]
    have : L.count false * w = w * L.count false := Nat.mul_comm _ _
    rw [Nat.succ_mul, this]
    omega
  omega

/-! ### Assembly: tilted rectangles on doubles -/

/-- **Blocks of doubles are windows (property (iii)).** Let `h, m ≥ 4` and `S ⊆ grid h m` be
valid, let `A` be a set of rows, and let `D` be a set of columns ("doubles") such that

* every column of `D` has a black point in `A` and a black point outside `A`
  (`hdbl`; for a double, its two black points), and
* every pair of rows `ρ, σ` with exactly one of them in `A` is the pair of black rows of some
  column (`hpair`; the complete bipartite structure of the doubles).

Then every tilted rectangle of the grid whose corners lie in columns of `D` has at most two
black corners. The two hypotheses are the conclusion of Theorem "equality" for a valid blackout
with `m + ⌊h²/4⌋` points, which is not formalized here. -/
theorem tilt_black_le_two {h m : ℕ} (hh : 4 ≤ h) (hm : 4 ≤ m) {S : Finset Pt}
    (hS : S ⊆ grid h m) (hv : Valid h m S) (A : Finset ℤ) (D : Finset ℤ)
    (hdbl : ∀ x ∈ D, ∀ ρ : ℤ, ∃ σ, (x, σ) ∈ S ∧ (σ ∈ A ↔ ρ ∉ A))
    (hpair : ∀ ρ σ : ℤ, 1 ≤ ρ → ρ ≤ h → 1 ≤ σ → σ ≤ h → (σ ∈ A ↔ ρ ∉ A) →
      ∃ z, (z, ρ) ∈ S ∧ (z, σ) ∈ S)
    {T : Finset Pt} (hT : T ∈ Rects h m) (htilt : IsTilt T) (hD : ∀ c ∈ T, c.1 ∈ D) :
    (T ∩ S).card ≤ 2 := by
  by_contra hlt
  have h4 : T.card = 4 := hT.1.card_eq_four
  have hsplit : (T ∩ S).card + (T \ S).card = 4 := by
    rw [← h4, add_comm]; exact card_sdiff_add_card_inter T S
  rcases (show (T \ S).card = 0 ∨ (T \ S).card = 1 by omega) with h0 | h1
  · exact tilt_not_subset hh hm hv htilt hT.2 (sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp h0))
  · obtain ⟨⟨x, ρ⟩, hw⟩ := card_eq_one.mp h1
    have hxρ : (x, ρ) ∈ T \ S := hw ▸ mem_singleton_self _
    rw [mem_sdiff] at hxρ
    have gx := mem_grid.mp (hT.2 hxρ.1)
    simp only at gx
    obtain ⟨σ, hσ, hσA⟩ := hdbl x (hD _ hxρ.1) ρ
    have gσ := mem_grid.mp (hS hσ)
    simp only at gσ
    obtain ⟨z, hzρ, hzσ⟩ := hpair ρ σ gx.2.2.1 gx.2.2.2 gσ.2.2.1 gσ.2.2.2 hσA
    have hzx : z ≠ x := by rintro rfl; exact hxρ.2 hzρ
    have hσρ : σ ≠ ρ := by rintro rfl; tauto
    exact three_black_no_pair hS hv hT htilt hw hzx hσρ hσ hzρ hzσ

end Kagey001
