import KageyProblems.Problem001.Windows
import KageyProblems.Problem001.RowBound
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan

/-!
# Kagey's Problem 001 — the equality structure of the row bound

Theorem "equality structure" (`papers/extremal/sections/sec3_rowbound.tex`), the direction
"axis-valid with `m + ⌊h²/4⌋` points implies (a)–(c)", and its use in Proposition "window".

The route is the paper's, with the equality case of Mantel's theorem taken from Mathlib
(`SimpleGraph.isTuranMaximal_iff_nonempty_iso_turanGraph`, for `r = 2`): the row graph `H` of
`RowBound.lean` is triangle-free, and equality throughout the proof of the row bound gives
`e(H) = ⌊h²/4⌋`, so `H` is the complete bipartite graph `turanGraph h 2` up to isomorphism
(rows split by the parity of their image).  A column with three black rows `a < b, c` would
make `a` adjacent to `b` and `c`; since `h ≥ 4` the part of `a` has a second row `z`, adjacent
to `b` and `c` through columns other than the column of `a`, and the rows `b, c, z` close a
black four- or six-cycle (`tri_false`).  The paper re-chooses the tree of the column; here the
same contradiction is read off from the cycle lemmas directly.

## Contents

* `tri_false`: three distinct rows pairwise joined through columns `x, y, w` with `x ≠ y`,
  `x ≠ w` are impossible for an axis-valid blackout (`m ≥ 3`).
* `equality_facts`: equality in the proof of `row_bound_axis` forces every column to satisfy
  `|B_i| = 1 + |star_i|` and `e(H) = ⌊h²/4⌋`.
* `bip_structure`: a Turán-maximal graph on `h ≥ 4` rows is bipartite by a parity function with
  at least two rows of each parity.
* `equality_structure`: **Theorem "equality structure"** (a), (b), (c), with `A` the set of
  rows in one part, which has `⌈h/2⌉` rows.
* `tilt_black_le_two_of_equality`: `tilt_black_le_two` with its two structural hypotheses
  removed (valid blackout with `m + ⌊h²/4⌋` points, corners in doubles).
* `IsWindow`, `window_of_run`, `window_lower_bound`: the window of Definition "window", a run
  of doubles is a window, and the lower bound `m ≥ q_h + ⌊(q_h - 1)/w⌋` for any bound `w ≥ 1`
  on the width of windows (no value of `w(h)` is computed).

The converse direction of the theorem (which is not needed by the later sections) is not
formalized.
-/

namespace Kagey001

open Finset

section Equality

variable {h m : ℕ} {S : Finset Pt}

/-- Three distinct rows `p, q, r`, with `p, q` black in column `x`, `q, r` in column `y`,
`p, r` in column `w`, and `x ≠ y`, `x ≠ w`, give a black four- or six-cycle. -/
lemma tri_false (hm : 3 ≤ m) (hv : AxisValid h m S) {x y w : ℤ}
    (hx : x ∈ Finset.Icc (1 : ℤ) m) (hy : y ∈ Finset.Icc (1 : ℤ) m)
    (hw : w ∈ Finset.Icc (1 : ℤ) m) (hxy : x ≠ y) (hxw : x ≠ w) {p q r : Fin h}
    (hpq : p ≠ q) (hqr : q ≠ r) (hpr : p ≠ r)
    (h1 : p ∈ blackRows h S x) (h2 : q ∈ blackRows h S x)
    (h3 : q ∈ blackRows h S y) (h4 : r ∈ blackRows h S y)
    (h5 : p ∈ blackRows h S w) (h6 : r ∈ blackRows h S w) : False := by
  by_cases hyw : y = w
  · subst hyw
    exact shared_pair_false hm hv hx hy hxy hpq h1 h2 h5 h3
  · rw [mem_Icc] at hx hy hw
    rw [mem_blackRows] at h1 h2 h3 h4 h5 h6
    have := p.isLt
    have := q.isLt
    have := r.isLt
    have n1 : (p : ℕ) ≠ q := fun e => hpq (Fin.ext e)
    have n2 : (q : ℕ) ≠ r := fun e => hqr (Fin.ext e)
    have n3 : (p : ℕ) ≠ r := fun e => hpr (Fin.ext e)
    exact no_six_cycle (h := h) (m := m) hv (a := (p : ℤ) + 1) (b := (q : ℤ) + 1)
      (c := (r : ℤ) + 1) ⟨by omega, by omega⟩ ⟨by omega, by omega⟩ ⟨by omega, by omega⟩
      hx hy hw (by omega) (by omega) (by omega) hxy hyw (Ne.symm hxw)
      h1 h2 h3 h4 h6 h5

open Classical in
/-- Equality in the proof of `row_bound_axis`. -/
lemma equality_facts (hm : 3 ≤ m) (hS : S ⊆ grid h m) (hv : AxisValid h m S)
    (hcard : S.card = m + h ^ 2 / 4) :
    (∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 1 + (starEdges h S i).card) ∧
      (rowGraph h m S).edgeFinset.card = h ^ 2 / 4 := by
  have hsum := card_eq_sum_blackRows hS
  have hle : ∀ i ∈ Finset.Icc (1 : ℤ) m,
      (blackRows h S i).card ≤ 1 + (starEdges h S i).card := fun i _ => card_blackRows_le i
  have h2 : ∑ i ∈ Finset.Icc (1 : ℤ) m, (starEdges h S i).card =
      ((Finset.Icc (1 : ℤ) m).biUnion (starEdges h S)).card := by
    rw [card_biUnion]
    intro x hx y hy hxy
    exact starEdges_disjoint hm hv hx hy hxy
  have h3 : ((Finset.Icc (1 : ℤ) m).biUnion (starEdges h S)).card ≤
      (rowGraph h m S).edgeFinset.card := by
    apply card_le_card
    intro e he
    rw [mem_biUnion] at he
    obtain ⟨i, hi, he⟩ := he
    exact starEdges_subset i hi he
  have h4 := (rowGraph_cliqueFree (S := S) hm hv).card_edgeFinset_le (r := 2)
  simp only [Fintype.card_fin] at h4
  rw [turan_two_eq] at h4
  have h5 : ∑ i ∈ Finset.Icc (1 : ℤ) m, (1 + (starEdges h S i).card) =
      m + ∑ i ∈ Finset.Icc (1 : ℤ) m, (starEdges h S i).card := by
    rw [Finset.sum_add_distrib]
    simp
  have h6 : ∑ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card ≤
      ∑ i ∈ Finset.Icc (1 : ℤ) m, (1 + (starEdges h S i).card) := Finset.sum_le_sum hle
  have heq : ∑ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card =
      ∑ i ∈ Finset.Icc (1 : ℤ) m, (1 + (starEdges h S i).card) := by omega
  exact ⟨(Finset.sum_eq_sum_iff_of_le hle).mp heq, by omega⟩

lemma card_even_range (n : ℕ) :
    ((Finset.range n).filter (fun y => y % 2 = 0)).card = (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.range_add_one, filter_insert]
    by_cases hn : n % 2 = 0
    · rw [if_pos hn, card_insert_of_notMem (by simp)]
      omega
    · rw [if_neg hn]
      omega

lemma card_even_fin (n : ℕ) :
    (Finset.univ.filter (fun y : Fin n => (y : ℕ) % 2 = 0)).card = (n + 1) / 2 := by
  have e : (Finset.univ.filter (fun y : Fin n => (y : ℕ) % 2 = 0)).map Fin.valEmbedding =
      (Finset.range n).filter (fun y => y % 2 = 0) := by
    ext y
    simp only [mem_map, mem_filter, mem_univ, true_and, Fin.valEmbedding_apply, mem_range]
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a.isLt, ha⟩
    · rintro ⟨hy, hy2⟩
      exact ⟨⟨y, hy⟩, hy2, rfl⟩
  rw [← card_map Fin.valEmbedding, e]
  exact card_even_range n

/-- A Turán-maximal graph for triangles on `h ≥ 4` vertices is complete bipartite, with at
least two vertices on each side; the part `par = 0` has `⌈h/2⌉` vertices. -/
lemma bip_structure (hh : 4 ≤ h) (G : SimpleGraph (Fin h)) [DecidableRel G.Adj]
    (hmax : G.IsTuranMaximal 2) :
    ∃ par : Fin h → ℕ, (∀ x, par x < 2) ∧ (∀ x y, G.Adj x y ↔ par x ≠ par y) ∧
      (∀ b < 2, ∃ x y, x ≠ y ∧ par x = b ∧ par y = b) ∧
      (Finset.univ.filter (fun x : Fin h => par x = 0)).card = (h + 1) / 2 := by
  obtain ⟨φ⟩ := (SimpleGraph.isTuranMaximal_iff_nonempty_iso_turanGraph
    (G := G) (r := 2) (by norm_num)).mp hmax
  rw [Fintype.card_fin] at φ
  refine ⟨fun x => (φ x : ℕ) % 2, fun x => Nat.mod_lt _ (by norm_num), ?_, ?_, ?_⟩
  · intro x y
    rw [← φ.map_adj_iff, SimpleGraph.turanGraph_adj]
  · intro b hb
    refine ⟨φ.symm ⟨b, by omega⟩, φ.symm ⟨b + 2, by omega⟩, ?_, ?_, ?_⟩
    · intro e
      have := φ.symm.injective e
      simp only [Fin.mk.injEq] at this
      omega
    · simp only [RelIso.apply_symm_apply]
      omega
    · simp only [RelIso.apply_symm_apply]
      omega
  · rw [← card_even_fin h]
    exact Finset.card_equiv φ.toEquiv (fun x => by simp)

/-- In a column with exactly two black rows `k ≠ l`, the rows `k, l` are adjacent in the row
graph. -/
lemma rowGraph_adj_of_two {i : ℤ} (hi : i ∈ Finset.Icc (1 : ℤ) m) (hc : (blackRows h S i).card = 2)
    {k l : Fin h} (hk : k ∈ blackRows h S i) (hl : l ∈ blackRows h S i) (hkl : k ≠ l) :
    (rowGraph h m S).Adj k l := by
  have hsub : ({k, l} : Finset (Fin h)) ⊆ blackRows h S i := by
    intro x hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl <;> assumption
  have hB : blackRows h S i = {k, l} :=
    (eq_of_subset_of_card_le hsub (by rw [hc, card_pair hkl])).symm
  refine ⟨hkl, i, hi, hk, hl, ?_⟩
  rcases lt_or_gt_of_ne hkl with hlt | hlt
  · left
    intro x hx
    rw [hB] at hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact le_rfl
    · exact hlt.le
  · right
    intro x hx
    rw [hB] at hx
    simp only [mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact hlt.le
    · exact le_rfl

lemma exists_fin_row {r : ℤ} (h1 : 1 ≤ r) (h2 : r ≤ h) : ∃ k : Fin h, ((k : ℕ) : ℤ) + 1 = r :=
  ⟨⟨(r - 1).toNat, by omega⟩, by simp only; omega⟩

lemma row_of_mem {i r : ℤ} (hS : S ⊆ grid h m) (hr : (i, r) ∈ S) :
    ∃ k : Fin h, ((k : ℕ) : ℤ) + 1 = r ∧ k ∈ blackRows h S i := by
  have hg := mem_grid'.mp (hS hr)
  obtain ⟨k, hk⟩ := exists_fin_row hg.2.2.1 hg.2.2.2
  refine ⟨k, hk, ?_⟩
  rw [mem_blackRows, hk]
  exact hr

open Classical in
/-- **Theorem "equality structure"** (Theorem "equality" in `sec3_rowbound.tex`), the direction
"axis-valid with `m + ⌊h²/4⌋` points implies (a)–(c)".  For `h ≥ 4`, `m ≥ 3` and an axis-valid
`S ⊆ grid h m` with `S.card = m + h ^ 2 / 4`, writing `blackRows h S i` for the set of black
rows of column `i` (as elements of `Fin h`, row `k + 1`):

* (a) every column has 1 or 2 black rows;
* (b) distinct columns with 2 black rows have different pairs of rows;
* (c) there is a set `A` of rows (a subset of `1..h`) such that in a column with 2 black rows
  exactly one of the two lies in `A` (stated: any two distinct black rows of such a column are
  on different sides), and every pair `(r, s)` with `r ∈ A`, `s ∉ A`, both in `1..h`, is the
  pair of some column with 2 black rows.

The part `A` has `⌈h/2⌉ = (h + 1) / 2` rows, so its complement in `1..h` has `⌊h/2⌋`.  The converse
implication of the theorem is not proved here. -/
theorem equality_structure (hh : 4 ≤ h) (hm : 3 ≤ m) (hS : S ⊆ grid h m)
    (hv : AxisValid h m S) (hcard : S.card = m + h ^ 2 / 4) :
    (∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 1 ∨ (blackRows h S i).card = 2) ∧
    (∀ i ∈ Finset.Icc (1 : ℤ) m, ∀ i' ∈ Finset.Icc (1 : ℤ) m, i ≠ i' →
      (blackRows h S i).card = 2 → (blackRows h S i').card = 2 →
      blackRows h S i ≠ blackRows h S i') ∧
    ∃ A : Finset ℤ, A ⊆ Finset.Icc (1 : ℤ) h ∧ A.card = (h + 1) / 2 ∧
      (∀ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 → ∀ r s : ℤ,
        (i, r) ∈ S → (i, s) ∈ S → r ≠ s → (r ∈ A ↔ s ∉ A)) ∧
      (∀ r s : ℤ, 1 ≤ r → r ≤ h → 1 ≤ s → s ≤ h → r ∈ A → s ∉ A →
        ∃ i ∈ Finset.Icc (1 : ℤ) m, (blackRows h S i).card = 2 ∧ (i, r) ∈ S ∧ (i, s) ∈ S) := by
  obtain ⟨hcol, hE⟩ := equality_facts hm hS hv hcard
  have hmax : (rowGraph h m S).IsTuranMaximal 2 := by
    refine ⟨rowGraph_cliqueFree hm hv, ?_⟩
    intro G' _ hG'
    have := hG'.card_edgeFinset_le (r := 2)
    simp only [Fintype.card_fin] at this
    rw [turan_two_eq] at this
    omega
  obtain ⟨par, hpar2, hadj, hpar, hparc⟩ := bip_structure hh (rowGraph h m S) hmax
  -- (a)
  have hA : ∀ i ∈ Finset.Icc (1 : ℤ) m,
      (blackRows h S i).card = 1 ∨ (blackRows h S i).card = 2 := by
    intro i hi
    have hc := hcol i hi
    by_contra hcon
    have h3 : 3 ≤ (blackRows h S i).card := by omega
    have hne : (blackRows h S i).Nonempty := card_pos.mp (by omega)
    set a := (blackRows h S i).min' hne with ha
    have ha1 : a ∈ blackRows h S i := min'_mem _ _
    have hamin : ∀ x ∈ blackRows h S i, a ≤ x := fun x hx => min'_le _ _ hx
    have hE2 : 1 < ((blackRows h S i).erase a).card := by
      rw [card_erase_of_mem ha1]; omega
    obtain ⟨b, hb, c, hc', hbc⟩ := one_lt_card.mp hE2
    rw [mem_erase] at hb hc'
    have hab : (rowGraph h m S).Adj a b :=
      ⟨Ne.symm hb.1, i, hi, ha1, hb.2, Or.inl hamin⟩
    have hac : (rowGraph h m S).Adj a c :=
      ⟨Ne.symm hc'.1, i, hi, ha1, hc'.2, Or.inl hamin⟩
    rw [hadj] at hab hac
    obtain ⟨x, y, hxy, hx, hy⟩ := hpar (par a) (hpar2 a)
    obtain ⟨z, hza, hzp⟩ : ∃ z : Fin h, z ≠ a ∧ par z = par a := by
      by_cases hxa : x = a
      · exact ⟨y, fun e => hxy (hxa.trans e.symm), hy⟩
      · exact ⟨x, hxa, hx⟩
    have hzb : (rowGraph h m S).Adj z b := by
      rw [hadj]; have := hpar2 a; have := hpar2 b; omega
    have hzc : (rowGraph h m S).Adj z c := by
      rw [hadj]; have := hpar2 a; have := hpar2 c; omega
    obtain ⟨-, j, hj, hzj, hbj, hmj⟩ := hzb
    obtain ⟨-, j', hj', hzj', hcj', hmj'⟩ := hzc
    have hji : i ≠ j := by
      rintro rfl
      rcases hmj with hm1 | hm1
      · exact hza (le_antisymm (hm1 a ha1) (hamin z hzj))
      · exact hb.1 (le_antisymm (hm1 a ha1) (hamin b hbj))
    have hji' : i ≠ j' := by
      rintro rfl
      rcases hmj' with hm1 | hm1
      · exact hza (le_antisymm (hm1 a ha1) (hamin z hzj'))
      · exact hc'.1 (le_antisymm (hm1 a ha1) (hamin c hcj'))
    have hzb' : z ≠ b := by
      intro e; subst e; have := hpar2 a; have := hpar2 z; omega
    have hzc' : z ≠ c := by
      intro e; subst e; have := hpar2 a; have := hpar2 z; omega
    exact tri_false hm hv hi hj hj' hji hji' (p := c) (q := b) (r := z)
      (Ne.symm hbc) (Ne.symm hzb') hzc'.symm hc'.2 hb.2 hbj hzj hcj' hzj'
  refine ⟨hA, ?_, ?_⟩
  -- (b)
  · intro i hi i' hi' hii hc hc' heq
    obtain ⟨k, hk, l, hl, hkl⟩ := one_lt_card.mp (by omega : 1 < (blackRows h S i).card)
    refine shared_pair_false hm hv hi hi' hii hkl hk hl ?_ ?_
    · rw [← heq]; exact hk
    · rw [← heq]; exact hl
  -- (c)
  · have memA : ∀ k : Fin h, (((k : ℕ) : ℤ) + 1 ∈ (Finset.univ.filter
        (fun k : Fin h => par k = 0)).image (fun k : Fin h => ((k : ℕ) : ℤ) + 1)) ↔
        par k = 0 := by
      intro k
      simp only [mem_image, mem_filter, mem_univ, true_and]
      constructor
      · rintro ⟨l, hl, e⟩
        have : l = k := Fin.ext (by exact_mod_cast (by omega : (l : ℤ) = k))
        rwa [← this]
      · intro hp
        exact ⟨k, hp, rfl⟩
    refine ⟨(Finset.univ.filter (fun k : Fin h => par k = 0)).image
      (fun k : Fin h => ((k : ℕ) : ℤ) + 1), ?_, ?_, ?_, ?_⟩
    · intro r hr
      simp only [mem_image, mem_filter, mem_univ, true_and] at hr
      obtain ⟨k, -, rfl⟩ := hr
      have := k.isLt
      rw [mem_Icc]
      omega
    · rw [card_image_of_injective _ (fun k l e => Fin.ext (by
        simp only [add_left_inj, Nat.cast_inj] at e; exact e)), hparc]
    · intro i hi hc r s hr hs hrs
      obtain ⟨k, rfl, hk⟩ := row_of_mem hS hr
      obtain ⟨l, rfl, hl⟩ := row_of_mem hS hs
      have hkl : k ≠ l := by
        rintro rfl; exact hrs rfl
      have hA' := (hadj k l).mp (rowGraph_adj_of_two hi hc hk hl hkl)
      rw [memA, memA]
      have := hpar2 k; have := hpar2 l
      omega
    · intro r s hr1 hr2 hs1 hs2 hrA hsA
      obtain ⟨k, rfl⟩ := exists_fin_row hr1 hr2
      obtain ⟨l, rfl⟩ := exists_fin_row hs1 hs2
      rw [memA] at hrA hsA
      have hadj' : (rowGraph h m S).Adj k l := by
        rw [hadj]; have := hpar2 l; omega
      obtain ⟨hkl, i, hi, hki, hli, -⟩ := hadj'
      have h2le : 2 ≤ (blackRows h S i).card := by
        have := card_le_card (show ({k, l} : Finset (Fin h)) ⊆ blackRows h S i by
          intro x hx
          simp only [mem_insert, mem_singleton] at hx
          rcases hx with rfl | rfl <;> assumption)
        rwa [card_pair hkl] at this
      have hc2 : (blackRows h S i).card = 2 := by
        rcases hA i hi with h1 | h1 <;> omega
      exact ⟨i, hi, hc2, mem_blackRows.mp hki, mem_blackRows.mp hli⟩

/-- **No tilted rectangle with three black corners in doubles.**  For `h, m ≥ 4` and a valid
blackout `S ⊆ grid h m` with `m + ⌊h²/4⌋` points, every tilted rectangle of the grid all of
whose corners lie in columns with exactly two black rows has at most two corners in `S`.  This
is `tilt_black_le_two` with its two structural hypotheses supplied by `equality_structure`. -/
theorem tilt_black_le_two_of_equality {h m : ℕ} (hh : 4 ≤ h) (hm : 4 ≤ m) {S : Finset Pt}
    (hS : S ⊆ grid h m) (hv : Valid h m S) (hcard : S.card = m + h ^ 2 / 4)
    {T : Finset Pt} (hT : T ∈ Rects h m) (htilt : IsTilt T)
    (hD : ∀ c ∈ T, (blackRows h S c.1).card = 2) : (T ∩ S).card ≤ 2 := by
  classical
  obtain ⟨-, -, A, -, -, hA1, hA2⟩ :=
    equality_structure hh (by omega) hS hv.axisValid hcard
  refine tilt_black_le_two hh hm hS hv A
    ((Finset.Icc (1 : ℤ) m).filter (fun x => (blackRows h S x).card = 2)) ?_ ?_ hT htilt ?_
  · intro x hx ρ
    rw [mem_filter] at hx
    have hc := hx.2
    obtain ⟨k, hk, l, hl, hkl⟩ := one_lt_card.mp (by omega : 1 < (blackRows h S x).card)
    have hsub : ({k, l} : Finset (Fin h)) ⊆ blackRows h S x := by
      intro y hy
      simp only [mem_insert, mem_singleton] at hy
      rcases hy with rfl | rfl <;> assumption
    have hB : blackRows h S x = {k, l} :=
      (eq_of_subset_of_card_le hsub (by rw [hc, card_pair hkl])).symm
    have hk' := mem_blackRows.mp hk
    have hl' := mem_blackRows.mp hl
    have hne : (((k : ℕ) : ℤ) + 1) ≠ ((l : ℕ) : ℤ) + 1 := by
      intro e; apply hkl; exact Fin.ext (by omega)
    have hiff := hA1 x hx.1 hc _ _ hk' hl' hne
    by_cases hρ : ρ ∈ A
    · by_cases hkA : (((k : ℕ) : ℤ) + 1) ∈ A
      · exact ⟨_, hl', by tauto⟩
      · exact ⟨_, hk', by tauto⟩
    · by_cases hkA : (((k : ℕ) : ℤ) + 1) ∈ A
      · exact ⟨_, hk', by tauto⟩
      · exact ⟨_, hl', by tauto⟩
  · intro ρ σ h1 h2 h3 h4 hσρ
    by_cases hσ : σ ∈ A
    · obtain ⟨i, -, -, hi1, hi2⟩ := hA2 σ ρ h3 h4 h1 h2 hσ (by tauto)
      exact ⟨i, hi2, hi1⟩
    · have hρ : ρ ∈ A := by tauto
      obtain ⟨i, -, -, hi1, hi2⟩ := hA2 ρ σ h1 h2 h3 h4 hρ hσ
      exact ⟨i, hi1, hi2⟩
  · intro c hc
    rw [mem_filter]
    refine ⟨?_, hD c hc⟩
    have := mem_grid.mp (hT.2 hc)
    rw [mem_Icc]
    exact ⟨this.1, this.2.1⟩

/-! ### Windows and the lower bound -/

/-- The rows of the points of `P` in column `i`. -/
def colRows (P : Finset Pt) (i : ℤ) : Finset ℤ := (P.filter (fun p => p.1 = i)).image Prod.snd

lemma mem_colRows {P : Finset Pt} {i t : ℤ} : t ∈ colRows P i ↔ (i, t) ∈ P := by
  simp only [colRows, mem_image, mem_filter, Prod.exists, exists_eq_right]

/-- **Window of width `k` at height `h`** (Definition "window" in `sec4_windows.tex`).  `A` is
the part of the partition `(A, B)` of the rows `1, …, h` with `|A| = ⌈h/2⌉`, and
`B = (1..h) \ A` (so `|B| = ⌊h/2⌋`); `P ⊆ grid h k` is the set of points.  (i) Every column has
exactly two points of `P`, one in a row of `A` and one in a row of `B`; (ii) the row pairs of the
columns are distinct; (iii) every tilted rectangle of the `h × k` grid has at most two corners
in `P`.  That `P` has `2k` points follows from (i). -/
def IsWindow (h k : ℕ) (A : Finset ℤ) (P : Finset Pt) : Prop :=
  A ⊆ Finset.Icc (1 : ℤ) h ∧ A.card = (h + 1) / 2 ∧ P ⊆ grid h k ∧
  (∀ i ∈ Finset.Icc (1 : ℤ) k, ∃ r s : ℤ, r ∈ A ∧ s ∈ Finset.Icc (1 : ℤ) h \ A ∧
    colRows P i = {r, s}) ∧
  (∀ i ∈ Finset.Icc (1 : ℤ) k, ∀ i' ∈ Finset.Icc (1 : ℤ) k, i ≠ i' → colRows P i ≠ colRows P i') ∧
  (∀ T ∈ Rects h k, IsTilt T → (T ∩ P).card ≤ 2)

/-- The black points of a column with two black rows. -/
lemma two_rows {h m : ℕ} {S : Finset Pt} (hS : S ⊆ grid h m) {i : ℤ}
    (hc : (blackRows h S i).card = 2) :
    ∃ r s : ℤ, r ≠ s ∧ ∀ t : ℤ, (i, t) ∈ S ↔ (t = r ∨ t = s) := by
  obtain ⟨k, hk, l, hl, hkl⟩ := one_lt_card.mp (by omega : 1 < (blackRows h S i).card)
  have hsub : ({k, l} : Finset (Fin h)) ⊆ blackRows h S i := by
    intro y hy
    simp only [mem_insert, mem_singleton] at hy
    rcases hy with rfl | rfl <;> assumption
  have hB : blackRows h S i = {k, l} :=
    (eq_of_subset_of_card_le hsub (by rw [hc, card_pair hkl])).symm
  refine ⟨((k : ℕ) : ℤ) + 1, ((l : ℕ) : ℤ) + 1, ?_, ?_⟩
  · intro e; apply hkl; exact Fin.ext (by omega)
  · intro t
    constructor
    · intro ht
      obtain ⟨u, hu, hub⟩ := row_of_mem hS ht
      rw [hB] at hub
      simp only [mem_insert, mem_singleton] at hub
      rcases hub with rfl | rfl
      · left; exact hu.symm
      · right; exact hu.symm
    · rintro (rfl | rfl)
      · exact mem_blackRows.mp hk
      · exact mem_blackRows.mp hl

/-- A run of `k` consecutive doubles, in columns `c + 1, …, c + k`, of a valid blackout with
`m + ⌊h²/4⌋` points is a window, after translating it to columns `1, …, k`. -/
lemma window_of_run {h m : ℕ} (hh : 4 ≤ h) (hm : 4 ≤ m) {S : Finset Pt} (hS : S ⊆ grid h m)
    (hv : Valid h m S) (hcard : S.card = m + h ^ 2 / 4) (c k : ℕ) (hck : c + k ≤ m)
    (hdbl : ∀ i : ℤ, 1 ≤ i → i ≤ k → (blackRows h S (i + c)).card = 2) :
    ∃ A P, IsWindow h k A P := by
  classical
  obtain ⟨-, hB, A, hAsub, hAcard, hA1, -⟩ :=
    equality_structure hh (by omega) hS hv.axisValid hcard
  set P : Finset Pt := (S.filter (fun p : Pt => (c : ℤ) + 1 ≤ p.1 ∧ p.1 ≤ (c : ℤ) + k)).map
    (addRightEmbedding (-(c : ℤ), (0 : ℤ))) with hP
  have mem_P : ∀ i t : ℤ, (i, t) ∈ P ↔ (i + c, t) ∈ S ∧ 1 ≤ i ∧ i ≤ k := by
    intro i t
    rw [hP, mem_map]
    constructor
    · rintro ⟨⟨a1, a2⟩, ha, he⟩
      rw [mem_filter] at ha
      simp only [addRightEmbedding_apply, Prod.mk_add_mk, Prod.mk.injEq, add_zero] at he
      obtain ⟨rfl, rfl⟩ := he
      refine ⟨?_, by simp only at ha; omega, by simp only at ha; omega⟩
      have : a1 + -(c : ℤ) + c = a1 := by ring
      rw [this]; exact ha.1
    · rintro ⟨h1, h2, h3⟩
      exact ⟨(i + c, t), by rw [mem_filter]; exact ⟨h1, by simp only; omega, by simp only; omega⟩,
        by simp⟩
  have hcolP : ∀ i ∈ Finset.Icc (1 : ℤ) k, ∃ r s : ℤ, r ≠ s ∧ colRows P i = {r, s} ∧
      (blackRows h S (i + c)).card = 2 := by
    intro i hi
    rw [mem_Icc] at hi
    have hc := hdbl i hi.1 hi.2
    obtain ⟨r, s, hrs, hrs'⟩ := two_rows hS hc
    refine ⟨r, s, hrs, ?_, hc⟩
    ext t
    rw [mem_colRows, mem_P, hrs']
    simp only [mem_insert, mem_singleton]
    tauto
  refine ⟨A, P, hAsub, hAcard, ?_, ?_, ?_, ?_⟩
  · rintro ⟨i, t⟩ hx
    rw [mem_P] at hx
    have := mem_grid'.mp (hS hx.1)
    rw [mem_grid']
    omega
  · intro i hi
    obtain ⟨r, s, hrs, hcol, hc⟩ := hcolP i hi
    rw [mem_Icc] at hi
    have hi' : i + c ∈ Finset.Icc (1 : ℤ) m := by rw [mem_Icc]; omega
    have hr : (i + c, r) ∈ S := by
      have := mem_colRows.mp (hcol ▸ (mem_insert_self r {s}) : r ∈ colRows P i)
      exact ((mem_P _ _).mp this).1
    have hs : (i + c, s) ∈ S := by
      have := mem_colRows.mp (hcol ▸ (mem_insert_of_mem (mem_singleton_self s)) :
        s ∈ colRows P i)
      exact ((mem_P _ _).mp this).1
    have hiff := hA1 (i + c) hi' hc r s hr hs hrs
    have gr := mem_grid'.mp (hS hr)
    have gs := mem_grid'.mp (hS hs)
    by_cases hrA : r ∈ A
    · exact ⟨r, s, hrA, by rw [mem_sdiff, mem_Icc]; exact ⟨⟨gs.2.2.1, gs.2.2.2⟩, by tauto⟩, hcol⟩
    · have hsA : s ∈ A := by by_contra hsA; exact hrA (hiff.mpr hsA)
      exact ⟨s, r, hsA, by rw [mem_sdiff, mem_Icc]; exact ⟨⟨gr.2.2.1, gr.2.2.2⟩, hrA⟩,
        by rw [hcol, pair_comm]⟩
  · intro i hi i' hi' hii heq
    obtain ⟨-, -, -, -, hc⟩ := hcolP i hi
    obtain ⟨-, -, -, -, hc'⟩ := hcolP i' hi'
    rw [mem_Icc] at hi hi'
    refine hB (i + c) (by rw [mem_Icc]; omega) (i' + c) (by rw [mem_Icc]; omega)
      (by omega) hc hc' ?_
    ext u
    rw [mem_blackRows, mem_blackRows]
    have := Finset.ext_iff.mp heq (((u : ℕ) : ℤ) + 1)
    rw [mem_colRows, mem_colRows, mem_P, mem_P] at this
    constructor
    · intro hu
      exact (this.mp ⟨hu, hi.1, hi.2⟩).1
    · intro hu
      exact (this.mpr ⟨hu, hi'.1, hi'.2⟩).1
  · intro T hT htilt
    set d : Pt := ((c : ℤ), (0 : ℤ)) with hd
    set T' : Finset Pt := T.map (addRightEmbedding d) with hT'
    have hT'tilt : IsTilt T' := by
      obtain ⟨p, u, v, h1, h2, h3, h4, h5, rfl⟩ := htilt
      refine ⟨p + d, u, v, h1, h2, h3, h4, h5, ?_⟩
      rw [hT']
      simp only [Finset.map_insert, Finset.map_singleton, addRightEmbedding_apply]
      ext x
      simp only [mem_insert, mem_singleton]
      constructor <;> rintro (rfl | rfl | rfl | rfl) <;> simp [add_assoc, add_comm, add_left_comm]
    have hTg : ∀ y ∈ T, 1 ≤ y.1 ∧ y.1 ≤ k := fun y hy => by
      have := mem_grid.mp (hT.2 hy)
      omega
    have hT'rect : T' ∈ Rects h m := by
      refine ⟨hT'tilt.isRect, ?_⟩
      intro x hx
      rw [hT', mem_map] at hx
      obtain ⟨y, hy, rfl⟩ := hx
      have g := mem_grid.mp (hT.2 hy)
      have := hTg y hy
      rw [mem_grid]
      simp only [addRightEmbedding_apply, Prod.fst_add, Prod.snd_add, hd, add_zero]
      omega
    have hD : ∀ x ∈ T', (blackRows h S x.1).card = 2 := by
      intro x hx
      rw [hT', mem_map] at hx
      obtain ⟨y, hy, rfl⟩ := hx
      have := hTg y hy
      simp only [addRightEmbedding_apply, Prod.fst_add, hd]
      exact hdbl y.1 this.1 this.2
    have key := tilt_black_le_two_of_equality hh hm hS hv hcard hT'rect hT'tilt hD
    refine le_trans (le_of_eq ?_) (le_trans (card_le_card (s := (T ∩ P).map (addRightEmbedding d))
      (t := T' ∩ S) ?_) key)
    · rw [card_map]
    · intro x hx
      rw [mem_map] at hx
      obtain ⟨⟨i, t⟩, hy, rfl⟩ := hx
      rw [mem_inter] at hy ⊢
      refine ⟨?_, ?_⟩
      · rw [hT']; exact mem_map_of_mem _ hy.1
      · have := ((mem_P i t).mp hy.2).1
        simpa [hd] using this

lemma count_range_map (m : ℕ) (p : ℕ → Prop) [DecidablePred p] :
    ((List.range m).map (fun t => decide (p t))).count true =
      ((Finset.range m).filter p).card := by
  induction m with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.count_append, ih, Finset.range_add_one,
      Finset.filter_insert]
    by_cases hp : p n
    · rw [if_pos hp, Finset.card_insert_of_notMem (by simp)]; simp [hp]
    · rw [if_neg hp]; simp [hp]

/-- **Lower bound from windows** (Theorem "lower bound" in `sec4_windows.tex`).  Let `h ≥ 4`,
`m ≥ 3`, and let `w ≥ 1` bound the width of every window at height `h` (`hwin`; the paper's
`w(h)` is the largest such width, and `w(h) ≥ h` there, so `w ≥ 1` is automatic for it, but it
is an explicit hypothesis here).  Then every valid blackout of the `h × m` grid with
`m + ⌊h²/4⌋` points satisfies `m ≥ q_h + ⌊(q_h - 1)/w⌋`, where `q_h = ⌊h²/4⌋`.  No value of
`w(h)` is computed. -/
theorem window_lower_bound {h m w : ℕ} (hh : 4 ≤ h) (hm : 3 ≤ m) (hw : 1 ≤ w)
    (hwin : ∀ k A P, IsWindow h k A P → k ≤ w) {S : Finset Pt} (hS : S ⊆ grid h m)
    (hv : Valid h m S) (hcard : S.card = m + h ^ 2 / 4) :
    h ^ 2 / 4 + (h ^ 2 / 4 - 1) / w ≤ m := by
  classical
  obtain ⟨hA, -⟩ := equality_structure hh hm hS hv.axisValid hcard
  have hq4 : 4 ≤ h ^ 2 / 4 := by
    apply (Nat.le_div_iff_mul_le (by norm_num)).mpr
    nlinarith
  set p : ℕ → Prop := fun t => (blackRows h S (((t : ℕ) : ℤ) + 1)).card = 2 with hp
  -- the number of doubles is `q_h`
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
  have hD : ((Finset.range m).filter p).card = h ^ 2 / 4 := by
    have e : ((Finset.range m).filter p).card = ((Finset.Icc (1 : ℤ) m).filter
        (fun i => (blackRows h S i).card = 2)).card := by
      refine Finset.card_bij (fun t _ => ((t : ℕ) : ℤ) + 1) ?_ ?_ ?_
      · intro t ht
        rw [mem_filter, mem_range] at ht
        rw [mem_filter, mem_Icc]
        exact ⟨⟨by omega, by omega⟩, ht.2⟩
      · intro a _ b _ hab
        simpa using hab
      · intro i hi
        rw [mem_filter, mem_Icc] at hi
        refine ⟨(i - 1).toNat, ?_, by omega⟩
        rw [mem_filter, mem_range]
        refine ⟨by omega, ?_⟩
        have : (((i - 1).toNat : ℕ) : ℤ) + 1 = i := by omega
        simp only [hp, this]
        exact hi.2
    omega
  have hle : ((Finset.range m).filter p).card ≤ m := by
    calc _ ≤ (Finset.range m).card := card_le_card (filter_subset _ _)
      _ = m := by simp
  have hm4 : 4 ≤ m := by omega
  set L : List Bool := (List.range m).map (fun t => decide (p t)) with hL
  have hlen : L.length = m := by simp [hL]
  have hcnt : L.count true = h ^ 2 / 4 := by rw [hL, count_range_map, hD]
  have hrun : ¬ List.replicate (w + 1) true <:+: L := by
    rintro ⟨s, t, hst⟩
    have hlen2 : s.length + (w + 1) + t.length = m := by
      rw [← hlen, ← hst]; simp; omega
    have hget : ∀ j, j < w + 1 → p (s.length + j) := by
      intro j hj
      have h1 : L[s.length + j]? = some true := by
        rw [← hst]
        rw [List.append_assoc, List.getElem?_append_right (by omega)]
        rw [show s.length + j - s.length = j by omega]
        rw [List.getElem?_append_left (by simp; omega)]
        simp [hj]
      have h2 : L[s.length + j]? = some (decide (p (s.length + j))) := by
        rw [hL, List.getElem?_map, List.getElem?_range (by omega)]
        rfl
      rw [h1] at h2
      simpa using h2.symm
    obtain ⟨A', P', hwindow⟩ := window_of_run hh hm4 hS hv hcard s.length (w + 1)
      (by omega) (by
        intro i hi1 hi2
        have := hget (i - 1).toNat (by omega)
        simp only [hp] at this
        have e : ((s.length + (i - 1).toNat : ℕ) : ℤ) + 1 = i + s.length := by
          push_cast; omega
        rw [e] at this
        exact this)
    have := hwin _ _ _ hwindow
    omega
  have := runs_count L hw hrun
  rw [hcnt, hlen] at this
  exact this

end Equality

end Kagey001
