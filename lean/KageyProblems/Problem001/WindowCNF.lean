import KageyProblems.Problem001.WindowCNFGen
import KageyProblems.Problem001.Equality
import KageyProblems.Problem001.Compute

/-!
# Kagey's Problem 001 — a window gives a model of the window CNF

`windowCNF h k` (in `WindowCNFGen.lean`) is the formula that `win.py`'s `build(h, k)` writes,
with the same clauses in the same order and the same variable numbers; the program
`WindowCNFMain.lean` prints it as DIMACS, and its output for `(h, k) = (4, 5), …, (12, 13)` has
the SHA-256 hashes recorded in `window_certificates.json`.  This file proves the direction of
the encoding that the SAT bound uses: a window of width `k` at height `h` gives a satisfying
assignment, so an unsatisfiable `windowCNF h k` means there is no such window.

## Contents

* `litTrue`, `Satisfies`, `Satisfiable`: the semantics of a CNF over the variables `1, 2, …`.
* `seqAtMost_sat`: the sequential counter is satisfied by the counter values
  "at least `j` of the first `i` inputs" whenever at most `rhs` inputs are true.
* `rectList_tilt`: every entry of the rectangle list is the corner list of a tilted rectangle
  of the `h × k` grid (with four distinct corners).
* `satisfiable_of_kcnf`: a model of the formula over named keys gives a model of the numbered
  formula (the numbering is by first occurrence, and every key of a clause is numbered).
* `windowCNF_satisfiable`: **`IsWindow h k A P` implies `Satisfiable (windowCNF h k)`**.
* `no_window_of_unsat`, `isWindow_restrict`, `width_le_of_unsat`: if `windowCNF h (w + 1)` is
  unsatisfiable, every window at height `h` has width at most `w`.
* `window_lower_bound_of_unsat`: `window_lower_bound` with that hypothesis in place of the bound
  on window widths.
* `windowCNF_lit_ne_zero`: every literal is nonzero.
-/

namespace Kagey001.WinCNF

open Finset

/-! ### Semantics -/

/-- Truth value of a DIMACS literal under an assignment `τ` of the variables. -/
def litTrue (τ : Nat → Bool) (l : Int) : Bool := if 0 < l then τ l.natAbs else !τ l.natAbs

/-- `τ` satisfies every clause of `F`. -/
def Satisfies (τ : Nat → Bool) (F : CNF) : Prop := ∀ c ∈ F, c.any (litTrue τ) = true

/-- `F` has a model. -/
def Satisfiable (F : CNF) : Prop := ∃ τ, Satisfies τ F

/-- Truth value of a key literal. -/
def klitTrue (val : Key → Bool) (l : KLit) : Bool := if l.1 then val l.2 else !val l.2

@[simp] lemma klitTrue_true (val : Key → Bool) (x : Key) : klitTrue val (true, x) = val x := rfl

@[simp] lemma klitTrue_false (val : Key → Bool) (x : Key) :
    klitTrue val (false, x) = !val x := rfl

@[simp] lemma klitTrue_neg (val : Key → Bool) (l : KLit) :
    klitTrue val l.neg = !klitTrue val l := by
  obtain ⟨b, x⟩ := l
  cases b <;> simp [KLit.neg, klitTrue]

/-! ### From keys to numbers -/

lemma mem_dedupAux {x : Key} : ∀ acc l : List Key, (x ∈ acc ∨ x ∈ l) → x ∈ dedupAux acc l
  | acc, [], h => by
    simp only [dedupAux, List.mem_reverse]
    simpa using h
  | acc, y :: l, h => by
    unfold dedupAux
    by_cases hy : acc.contains y = true
    · rw [if_pos hy]
      apply mem_dedupAux
      rcases h with h | h
      · exact Or.inl h
      · rcases List.mem_cons.mp h with rfl | h
        · exact Or.inl (by simpa using hy)
        · exact Or.inr h
    · rw [if_neg hy]
      apply mem_dedupAux
      rcases h with h | h
      · exact Or.inl (List.mem_cons_of_mem _ h)
      · rcases List.mem_cons.mp h with rfl | h
        · exact Or.inl (List.mem_cons_self ..)
        · exact Or.inr h

lemma mem_dedupFirst {x : Key} {l : List Key} (h : x ∈ l) : x ∈ dedupFirst l :=
  mem_dedupAux [] l (Or.inr h)

/-- The assignment of the numbered variables read off a model over keys. -/
def numVal (D : List Key) (val : Key → Bool) : Nat → Bool := fun v => val (D.getD (v - 1) default)

lemma litTrue_encLit (D : List Key) (val : Key → Bool) (l : KLit) (hl : l.2 ∈ D) :
    litTrue (numVal D val) (encLit D l) = klitTrue val l := by
  obtain ⟨b, x⟩ := l
  have hi : D.idxOf x < D.length := List.idxOf_lt_length_iff.mpr hl
  have hD : D.getD (D.idxOf x) default = x := by
    rw [List.getD_eq_getElem _ _ hi, List.getElem_idxOf]
  cases b
  · have h1 : ¬ (0 : Int) < -((D.idxOf x + 1 : Nat) : Int) := by omega
    simp only [encLit, Bool.false_eq_true, if_false, litTrue, h1, klitTrue, numVal]
    rw [Int.natAbs_neg, Int.natAbs_natCast, Nat.add_sub_cancel, hD]
  · have h1 : (0 : Int) < ((D.idxOf x + 1 : Nat) : Int) := by omega
    simp only [encLit, if_true, litTrue, h1, klitTrue, numVal]
    rw [Int.natAbs_natCast, Nat.add_sub_cancel, hD]

/-- A model of the formula over keys gives a model of `windowCNF h k`. -/
theorem satisfiable_of_kcnf {h k : Nat} (val : Key → Bool)
    (hv : ∀ c ∈ kcnf h k, c.any (klitTrue val) = true) : Satisfiable (windowCNF h k) := by
  refine ⟨numVal (dedupFirst (alloc h k)) val, ?_⟩
  intro c hc
  simp only [windowCNF, List.mem_map] at hc
  obtain ⟨kc, hkc, rfl⟩ := hc
  obtain ⟨l, hl, hlt⟩ := List.any_eq_true.mp (hv kc hkc)
  rw [List.any_map]
  refine List.any_eq_true.mpr ⟨l, hl, ?_⟩
  have hmem : l.2 ∈ alloc h k := by
    simp only [kcnf, List.mem_flatMap] at hkc
    obtain ⟨sg, hsg, hkc⟩ := hkc
    exact List.mem_flatMap.mpr ⟨sg, hsg, List.mem_append_right _
      (List.mem_flatMap.mpr ⟨kc, hkc, List.mem_map_of_mem hl⟩)⟩
  simp only [Function.comp]
  rw [litTrue_encLit _ _ _ (mem_dedupFirst hmem)]
  exact hlt

/-- Every literal of `windowCNF h k` is nonzero. -/
theorem windowCNF_lit_ne_zero (h k : Nat) : ∀ c ∈ windowCNF h k, ∀ l ∈ c, l ≠ 0 := by
  intro c hc l hl
  simp only [windowCNF, List.mem_map] at hc
  obtain ⟨kc, -, rfl⟩ := hc
  obtain ⟨⟨b, x⟩, -, rfl⟩ := List.mem_map.mp hl
  cases b <;> simp [encLit] <;> omega

/-! ### The sequential counter -/

lemma countP_take_succ {α : Type*} (l : List α) (f : α → Bool) (i : Nat) (hi : i < l.length) :
    (l.take (i + 1)).countP f = (l.take i).countP f + if f l[i] then 1 else 0 := by
  rw [← List.take_append_getElem hi, List.countP_append]
  simp

lemma countP_take_mono {α : Type*} (l : List α) (f : α → Bool) {i j : Nat} (h : i ≤ j) :
    (l.take i).countP f ≤ (l.take j).countP f := by
  have : l.take i = (l.take j).take i := by rw [List.take_take, Nat.min_eq_left h]
  rw [this]
  exact (List.take_sublist _ _).countP_le

lemma countP_take_le {α : Type*} (l : List α) (f : α → Bool) (i : Nat) :
    (l.take i).countP f ≤ l.countP f :=
  (List.take_sublist _ _).countP_le

lemma inp_eq (lits : List KLit) (i : Nat) (hi : i < lits.length) :
    inp lits (i + 1) = lits[i] := by
  simp [inp, List.getElem?_eq_getElem hi]

/-- **The sequential counter is sound**: if at most `rhs` inputs are true, setting the counter
variable `mk i j` to "at least `j` of the first `i` inputs are true" satisfies every clause. -/
theorem seqAtMost_sat (lits : List KLit) (rhs : Nat) (mk : Nat → Nat → Key) (val : Key → Bool)
    (hmk : ∀ i j, val (mk i j) = decide (j ≤ (lits.take i).countP (klitTrue val)))
    (hc : lits.countP (klitTrue val) ≤ rhs) :
    ∀ c ∈ seqAtMost lits rhs mk, c.any (klitTrue val) = true := by
  intro c hc'
  simp only [seqAtMost, List.mem_flatMap, List.mem_range, List.mem_cons, List.mem_range'_1,
    List.mem_append] at hc'
  obtain ⟨d, hd, hc'⟩ := hc'
  have step := fun i hi => countP_take_succ lits (klitTrue val) i hi
  have mono := fun i j (hij : i ≤ j) => countP_take_mono lits (klitTrue val) hij
  have top := fun i => countP_take_le lits (klitTrue val) i
  rcases hc' with rfl | ⟨j, ⟨hj1, hj2⟩, hc'⟩
  · rw [inp_eq lits d (by omega)]
    have := step d (by omega)
    by_cases hx : klitTrue val lits[d] = true
    · simp only [hx, if_true] at this
      simp only [List.any_cons, List.any_nil, klitTrue_neg, klitTrue_true, hmk, hx,
        Bool.not_true, Bool.false_or, Bool.or_false, decide_eq_true_eq]
      omega
    · simp [hx]
  · rcases hc' with hc' | hc'
    · split_ifs at hc' with h1
      · simp only [List.mem_singleton] at hc'
        subst hc'
        have := mono (d + j) (d + j + 1) (by omega)
        simp [hmk]
        omega
      · simp at hc'
    · rw [inp_eq lits (d + j) (by omega)] at hc'
      have := step (d + j) (by omega)
      have htop := top (d + j + 1)
      split_ifs at hc' with h1 <;> simp only [List.mem_singleton] at hc' <;> subst hc'
      · by_cases hx : klitTrue val lits[d + j] = true
        · simp only [hx, if_true] at this
          simp [hmk, hx]
          omega
        · simp [hx]
      · by_cases hx : klitTrue val lits[d + j] = true
        · simp only [hx, if_true] at this
          simp [hmk, hx]
          omega
        · simp [hx]

lemma countP_map_neg (val : Key → Bool) (L : List KLit) :
    (L.map KLit.neg).countP (klitTrue val) = L.length - L.countP (klitTrue val) := by
  have := List.length_eq_countP_add_countP (klitTrue val) (l := L)
  rw [List.countP_map]
  have e : (klitTrue val ∘ KLit.neg) = fun a => decide ¬ (klitTrue val a = true) := by
    funext a
    simp only [Function.comp, klitTrue_neg]
    cases klitTrue val a <;> rfl
  rw [e]
  omega

/-! ### The rectangle list -/

lemma countP_range'_eq_card (f : ℕ → Prop) [DecidablePred f] (n : ℕ) :
    (List.range' 1 n).countP (fun r => decide (f r)) = ((Finset.Icc 1 n).filter f).card := by
  rw [List.countP_eq_length_filter]
  have hnd : ((List.range' 1 n).filter (fun r => decide (f r))).Nodup :=
    (List.nodup_range' ..).filter _
  rw [← List.toFinset_card_of_nodup hnd]
  congr 1
  ext r
  simp only [List.mem_toFinset, List.mem_filter, List.mem_range'_1, decide_eq_true_eq,
    Finset.mem_filter, Finset.mem_Icc]
  constructor <;> rintro ⟨⟨h1, h2⟩, h⟩ <;> exact ⟨⟨by omega, by omega⟩, h⟩

/-- A point of `ℕ × ℕ` as a grid point. -/
def ptOf (q : ℕ × ℕ) : Pt := ((q.1 : ℤ), (q.2 : ℤ))

lemma perp_aux (a b t : ℕ) :
    (a : ℤ) * (-((t * (b / Nat.gcd a b) : ℕ) : ℤ)) + (b : ℤ) * ((t * (a / Nat.gcd a b) : ℕ) : ℤ)
      = 0 := by
  have hb : a * (b / Nat.gcd a b) = b * (a / Nat.gcd a b) := by
    rw [← Nat.mul_div_assoc _ (Nat.gcd_dvd_right a b),
      ← Nat.mul_div_assoc _ (Nat.gcd_dvd_left a b), Nat.mul_comm]
  have hz : (a : ℤ) * ((b / Nat.gcd a b : ℕ) : ℤ) = (b : ℤ) * ((a / Nat.gcd a b : ℕ) : ℤ) := by
    exact_mod_cast hb
  rw [Nat.cast_mul, Nat.cast_mul]
  linear_combination (-(t : ℤ)) * hz

/-- **Every entry of the rectangle list is a tilted rectangle of the grid**: its four corners
are `Z, Z + u, Z + v, Z + u + v` for a tilted rectangle `{Z, Z + u, Z + v, Z + u + v}` of the
`h × k` grid. -/
theorem rectList_tilt {h k : ℕ} {v : List (ℕ × ℕ)} (hv : v ∈ rectList h k) :
    ∃ q0 q1 q2 q3 : ℕ × ℕ, v = [q0, q1, q2, q3] ∧
      ∃ Z u w : Pt, u ≠ 0 ∧ w ≠ 0 ∧ u.1 * w.1 + u.2 * w.2 = 0 ∧
        u.1 ≠ 0 ∧ u.2 ≠ 0 ∧ w.1 ≠ 0 ∧ w.2 ≠ 0 ∧
        ptOf q0 = Z ∧ ptOf q1 = Z + u ∧ ptOf q2 = Z + w ∧ ptOf q3 = Z + u + w ∧
        ({Z, Z + u, Z + w, Z + u + w} : Finset Pt) ⊆ grid h k := by
  simp only [rectList, List.mem_flatMap, List.mem_range'_1, List.mem_map] at hv
  obtain ⟨a, ha, b, hb, t, ht, x, hx, y, hy, rfl⟩ := hv
  set g := Nat.gcd a b with hg_def
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  have hbg : 1 ≤ b / g := Nat.div_pos (Nat.gcd_le_right _ (by omega)) hg
  have hag : 1 ≤ a / g := Nat.div_pos (Nat.gcd_le_left _ (by omega)) hg
  set c := t * (b / g) with hc
  set dy := t * (a / g) with hdy
  have hc1 : 1 ≤ c := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have hdy1 : 1 ≤ dy := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  refine ⟨_, _, _, _, rfl, ((x : ℤ), (y : ℤ)), ((a : ℤ), (b : ℤ)),
    (-(c : ℤ), (dy : ℤ)), ?_, ?_, perp_aux a b t, by dsimp only; omega, by dsimp only; omega,
    by dsimp only; omega, by dsimp only; omega, rfl, ?_, ?_, ?_, ?_⟩
  · intro h0; have := congrArg Prod.fst h0; simp at this; omega
  · intro h0; have := congrArg Prod.snd h0; simp at this; omega
  · simp [ptOf]
  · simp only [ptOf, Prod.mk_add_mk, Prod.mk.injEq]
    constructor
    · rw [Nat.cast_sub (by omega)]; ring
    · simp
  · simp only [ptOf, Prod.mk_add_mk, Prod.mk.injEq]
    constructor
    · rw [Nat.cast_sub (by omega)]; push_cast; ring
    · push_cast; ring
  · intro z hz
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk_add_mk] at hz
    rw [mem_grid]
    rcases hz with rfl | rfl | rfl | rfl <;> simp <;> omega

/-! ### The model given by a window -/

/-- The inputs of column `x`'s cardinality constraint. -/
def colLits (h x : Nat) : List KLit := (List.range' 1 h).map fun r => pl (x, r)

/-- The inputs of the partition's cardinality constraint. -/
def rowLits (h : Nat) : List KLit := (List.range' 1 h).map fun r => (true, Key.s r)

/-- The inputs of the counter `aux c t · ·`. -/
def auxLits (h c t : Nat) : List KLit :=
  if t = 0 then (if c = 0 then rowLits h else colLits h c).map KLit.neg
  else (if c = 0 then rowLits h else colLits h c)

/-- The window `(A, P)` on the point and row variables. -/
noncomputable def baseVal (A : Finset ℤ) (P : Finset Pt) : Key → Bool
  | .p x r => decide (ptOf (x, r) ∈ P)
  | .s r => decide ((r : ℤ) ∈ A)
  | .aux _ _ _ _ => false

/-- The window `(A, P)` with the counter variables set to their counts. -/
noncomputable def winVal (h : Nat) (A : Finset ℤ) (P : Finset Pt) : Key → Bool
  | .p x r => decide (ptOf (x, r) ∈ P)
  | .s r => decide ((r : ℤ) ∈ A)
  | .aux c t i j => decide (j ≤ ((auxLits h c t).take i).countP (klitTrue (baseVal A P)))

lemma klitTrue_aux_eq (h c t : Nat) (A : Finset ℤ) (P : Finset Pt) :
    ∀ l ∈ auxLits h c t, klitTrue (winVal h A P) l = klitTrue (baseVal A P) l := by
  intro l hl
  unfold auxLits at hl
  split_ifs at hl <;>
    simp only [List.mem_map, rowLits, colLits] at hl <;>
    first
    | (obtain ⟨_, ⟨r, -, rfl⟩, rfl⟩ := hl; simp [pl, winVal, baseVal])
    | (obtain ⟨r, -, rfl⟩ := hl; simp [pl, winVal, baseVal])

lemma winVal_aux (h c t i j : Nat) (A : Finset ℤ) (P : Finset Pt) :
    winVal h A P (Key.aux c t i j) =
      decide (j ≤ ((auxLits h c t).take i).countP (klitTrue (winVal h A P))) := by
  simp only [winVal]
  congr 2
  exact (List.countP_congr (fun l hl => by
    rw [klitTrue_aux_eq h c t A P l (List.mem_of_mem_take hl)])).symm

lemma pair_eq_of_mem {ρ σ a b : ℤ} (ha : a ∈ ({ρ, σ} : Finset ℤ)) (hb : b ∈ ({ρ, σ} : Finset ℤ))
    (hab : a ≠ b) : ({ρ, σ} : Finset ℤ) = {a, b} := by
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact absurd rfl hab
  · rfl
  · exact Finset.pair_comm _ _
  · exact absurd rfl hab

lemma not_three {T P : Finset Pt} (hT : (T ∩ P).card ≤ 2) {a b c : Pt} (ha : a ∈ T) (hb : b ∈ T)
    (hc : c ∈ T) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : ¬ (a ∈ P ∧ b ∈ P ∧ c ∈ P) := by
  rintro ⟨pa, pb, pc⟩
  have hsub : ({a, b, c} : Finset Pt) ⊆ T ∩ P := by
    intro z hz
    simp only [Finset.mem_insert, Finset.mem_singleton] at hz
    rcases hz with rfl | rfl | rfl <;> exact Finset.mem_inter.mpr ⟨‹_›, ‹_›⟩
  have h3 := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem (by simp [hab, hac]), Finset.card_pair hbc] at h3
  omega

lemma bool3 {A B C : Prop} [Decidable A] [Decidable B] [Decidable C] (h : ¬ (A ∧ B ∧ C)) :
    (!decide A || (!decide B || !decide C)) = true := by
  by_cases A <;> by_cases B <;> by_cases C <;> simp_all

lemma col_count {h k : ℕ} {A : Finset ℤ} {P : Finset Pt} (hw : IsWindow h k A P) {x : ℕ}
    (hx1 : 1 ≤ x) (hxk : x ≤ k) :
    (colLits h x).countP (klitTrue (winVal h A P)) = 2 := by
  obtain ⟨hA, -, -, hcol, -⟩ := hw
  obtain ⟨ρ, σ, hρ, hσ, he⟩ := hcol (x : ℤ) (by simp; omega)
  have hρ' := Finset.mem_Icc.mp (hA hρ)
  have hσ' := Finset.mem_Icc.mp (Finset.mem_sdiff.mp hσ).1
  have hne : ρ ≠ σ := fun e => (Finset.mem_sdiff.mp hσ).2 (e ▸ hρ)
  rw [colLits, List.countP_map]
  have e1 : (klitTrue (winVal h A P) ∘ fun r => pl (x, r)) =
      fun r : ℕ => decide (((x : ℤ), (r : ℤ)) ∈ P) := by
    funext r
    simp only [Function.comp, pl, winVal, klitTrue_true, ptOf]
    exact decide_eq_decide.mpr Iff.rfl
  rw [e1, countP_range'_eq_card (fun r : ℕ => ((x : ℤ), (r : ℤ)) ∈ P)]
  have e2 : ((Finset.Icc 1 h).filter (fun r : ℕ => ((x : ℤ), (r : ℤ)) ∈ P)) =
      {ρ.toNat, σ.toNat} := by
    ext r
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_insert, Finset.mem_singleton]
    rw [← mem_colRows, he]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    omega
  rw [e2, Finset.card_pair (by omega)]

lemma row_count {h k : ℕ} {A : Finset ℤ} {P : Finset Pt} (hw : IsWindow h k A P) :
    (rowLits h).countP (klitTrue (winVal h A P)) = (h + 1) / 2 := by
  obtain ⟨hA, hcard, -⟩ := hw
  rw [rowLits, List.countP_map]
  have e1 : (klitTrue (winVal h A P) ∘ fun r => ((true, Key.s r) : KLit)) =
      fun r : ℕ => decide ((r : ℤ) ∈ A) := by
    funext r; simp [winVal]
  rw [e1, countP_range'_eq_card (fun r : ℕ => (r : ℤ) ∈ A), ← hcard]
  apply Finset.card_bij (fun (r : ℕ) _ => (r : ℤ))
  · intro r hr; exact (Finset.mem_filter.mp hr).2
  · intro a _ b _ e; exact_mod_cast e
  · intro b hb
    have := Finset.mem_Icc.mp (hA hb)
    refine ⟨b.toNat, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩, ?_⟩
    · rwa [Int.toNat_of_nonneg (by omega)]
    · show ((b.toNat : ℕ) : ℤ) = b; omega

/-- **A window gives a model of the formula over keys.** -/
theorem kcnf_sat_of_isWindow {h k : ℕ} {A : Finset ℤ} {P : Finset Pt} (hw : IsWindow h k A P) :
    ∀ c ∈ kcnf h k, c.any (klitTrue (winVal h A P)) = true := by
  intro c hc
  rw [kcnf, List.mem_flatMap] at hc
  obtain ⟨sg, hsg, hc⟩ := hc
  rw [segs, List.mem_append, List.mem_map] at hsg
  rcases hsg with ⟨x, hx, rfl⟩ | hsg
  · -- a column
    rw [List.mem_range'_1] at hx
    have hx0 : x ≠ 0 := by omega
    have hcount := col_count hw (x := x) (by omega) (by omega)
    simp only [colSeg, seqEquals, List.mem_append] at hc
    rcases hc with (hc | hc) | hc
    · refine seqAtMost_sat _ _ _ (winVal h A P) (fun i j => ?_) ?_ c hc
      · rw [winVal_aux]; simp [auxLits, hx0, colLits]
      · have := countP_map_neg (winVal h A P) (colLits h x)
        simp only [colLits] at this hcount ⊢
        rw [this]
        omega
    · refine seqAtMost_sat _ _ _ (winVal h A P) (fun i j => ?_) ?_ c hc
      · rw [winVal_aux]; simp [auxLits, hx0, colLits]
      · simp only [colLits] at hcount; omega
    · obtain ⟨hA, -, hP, hcol, hdist, -⟩ := hw
      obtain ⟨ρ, σ, hρ, hσ, he⟩ := hcol (x : ℤ) (by simp; omega)
      have hσA := (Finset.mem_sdiff.mp hσ).2
      have memc : ∀ r : ℕ, ((x : ℤ), (r : ℤ)) ∈ P → (r : ℤ) = ρ ∨ (r : ℤ) = σ := by
        intro r hr
        have := mem_colRows.mpr hr
        rw [he] at this
        simpa using this
      simp only [List.mem_flatMap, List.mem_range'_1, List.mem_cons, List.mem_map] at hc
      obtain ⟨r, hr, r2, hr2, hc⟩ := hc
      rcases hc with rfl | rfl | ⟨x2, hx2, rfl⟩
      · by_contra hcon
        simp [pl, winVal, ptOf] at hcon
        obtain ⟨h1, h2, h3, h4⟩ := hcon
        try replace h1 := of_decide_eq_true h1
        try replace h2 := of_decide_eq_true h2
        try replace h3 := of_decide_eq_true h3
        try replace h4 := of_decide_eq_true h4
        rcases memc r h1 with e1 | e1 <;> rcases memc r2 h2 with e2 | e2
        · omega
        · exact h3 (e1 ▸ hρ)
        · exact h4 (e2 ▸ hρ)
        · omega
      · by_contra hcon
        simp [pl, winVal, ptOf] at hcon
        obtain ⟨h1, h2, h3, h4⟩ := hcon
        try replace h1 := of_decide_eq_true h1
        try replace h2 := of_decide_eq_true h2
        try replace h3 := of_decide_eq_true h3
        try replace h4 := of_decide_eq_true h4
        rcases memc r h1 with e1 | e1 <;> rcases memc r2 h2 with e2 | e2
        · omega
        · exact hσA (e2 ▸ h4)
        · exact hσA (e1 ▸ h3)
        · omega
      · by_contra hcon
        simp [pl, winVal, ptOf] at hcon
        obtain ⟨h1, h2, h3, h4⟩ := hcon
        try replace h1 := of_decide_eq_true h1
        try replace h2 := of_decide_eq_true h2
        try replace h3 := of_decide_eq_true h3
        try replace h4 := of_decide_eq_true h4
        have hrr : (r : ℤ) ≠ (r2 : ℤ) := by omega
        have c1 : colRows P x = {(r : ℤ), (r2 : ℤ)} := by
          rw [he]
          exact pair_eq_of_mem (by rw [← he]; exact mem_colRows.mpr h1)
            (by rw [← he]; exact mem_colRows.mpr h2) hrr
        obtain ⟨ρ2, σ2, -, -, he2⟩ := hcol (x2 : ℤ) (by simp; omega)
        have c2 : colRows P x2 = {(r : ℤ), (r2 : ℤ)} := by
          rw [he2]
          exact pair_eq_of_mem (by rw [← he2]; exact mem_colRows.mpr h3)
            (by rw [← he2]; exact mem_colRows.mpr h4) hrr
        exact hdist (x : ℤ) (by simp; omega) (x2 : ℤ) (by simp; omega) (by omega)
          (by rw [c1, c2])
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at hsg
    rcases hsg with rfl | rfl
    · -- the partition
      have hcount := row_count hw
      simp only [sSeg, seqEquals, List.mem_append] at hc
      rcases hc with hc | hc
      · refine seqAtMost_sat _ _ _ (winVal h A P) (fun i j => ?_) ?_ c hc
        · rw [winVal_aux]; simp [auxLits, rowLits]
        · have := countP_map_neg (winVal h A P) (rowLits h)
          simp only [rowLits] at this hcount ⊢
          rw [this]
          simp only [List.length_map, List.length_range']
          omega
      · refine seqAtMost_sat _ _ _ (winVal h A P) (fun i j => ?_) ?_ c hc
        · rw [winVal_aux]; simp [auxLits, rowLits]
        · simp only [rowLits] at hcount; omega
    · -- the rectangles
      simp only [rectSeg, List.mem_flatMap] at hc
      obtain ⟨v, hv, hc⟩ := hc
      obtain ⟨q0, q1, q2, q3, rfl, Z, u, w, hu, hw0, hperp, hu1, hu2, hw1, hw2, e0, e1, e2, e3,
        hsub⟩ := rectList_tilt hv
      obtain ⟨-, -, -, -, -, htilt⟩ := hw
      have hT := htilt _ ⟨⟨Z, u, w, hu, hw0, hperp, rfl⟩, hsub⟩
        ⟨Z, u, w, hu1, hu2, hw1, hw2, hperp, rfl⟩
      obtain ⟨nab, nac, nad, nbc, nbd, ncd⟩ := corners_distinct (p := Z) hu hw0 hperp
      have m0 : Z ∈ ({Z, Z + u, Z + w, Z + u + w} : Finset Pt) := by simp
      have m1 : Z + u ∈ ({Z, Z + u, Z + w, Z + u + w} : Finset Pt) := by simp
      have m2 : Z + w ∈ ({Z, Z + u, Z + w, Z + u + w} : Finset Pt) := by simp
      have m3 : Z + u + w ∈ ({Z, Z + u, Z + w, Z + u + w} : Finset Pt) := by simp
      have key : ∀ a b : ℕ, winVal h A P (Key.p a b) = decide (ptOf (a, b) ∈ P) :=
        fun a b => rfl
      simp only [rectClauses, List.getD_cons_zero, List.getD_cons_succ, List.mem_cons,
        List.not_mem_nil, or_false] at hc
      rcases hc with rfl | rfl | rfl | rfl <;>
        simp only [List.any_cons, List.any_nil, klitTrue_neg, pl, klitTrue_true,
          Bool.or_false, key, Prod.mk.eta, e0, e1, e2, e3]
      · exact bool3 (not_three hT m1 m2 m3 nbc nbd ncd)
      · exact bool3 (not_three hT m0 m2 m3 nac nad ncd)
      · exact bool3 (not_three hT m0 m1 m3 nab nad nbd)
      · exact bool3 (not_three hT m0 m1 m2 nab nac nbc)

/-! ### Main results -/

/-- **Soundness of the window formula.**  A window of width `k` at height `h` gives a model of
`windowCNF h k`. -/
theorem windowCNF_satisfiable {h k : ℕ} {A : Finset ℤ} {P : Finset Pt}
    (hw : IsWindow h k A P) : Satisfiable (windowCNF h k) :=
  satisfiable_of_kcnf _ (kcnf_sat_of_isWindow hw)

/-- If `windowCNF h k` is unsatisfiable, there is no window of width `k` at height `h`. -/
theorem no_window_of_unsat {h k : ℕ} (hu : ¬ Satisfiable (windowCNF h k)) (A : Finset ℤ)
    (P : Finset Pt) : ¬ IsWindow h k A P :=
  fun hw => hu (windowCNF_satisfiable hw)

/-- The first `k'` columns of a window of width `k ≥ k'` form a window of width `k'`. -/
theorem isWindow_restrict {h k k' : ℕ} (hk : k' ≤ k) {A : Finset ℤ} {P : Finset Pt}
    (hw : IsWindow h k A P) : IsWindow h k' A (P.filter (fun p : Pt => p.1 ≤ (k' : ℤ))) := by
  obtain ⟨hA, hcard, hP, hcol, hdist, htilt⟩ := hw
  have hcr : ∀ i : ℤ, i ≤ k' → colRows (P.filter (fun p : Pt => p.1 ≤ (k' : ℤ))) i =
      colRows P i := by
    intro i hi
    ext t
    rw [mem_colRows, mem_colRows, Finset.mem_filter]
    exact ⟨fun h => h.1, fun h => ⟨h, hi⟩⟩
  refine ⟨hA, hcard, ?_, ?_, ?_, ?_⟩
  · intro p hp
    rw [Finset.mem_filter] at hp
    have := mem_grid.mp (hP hp.1)
    exact mem_grid.mpr ⟨this.1, hp.2, this.2.2⟩
  · intro i hi
    have hi' := Finset.mem_Icc.mp hi
    rw [hcr i hi'.2]
    exact hcol i (Finset.mem_Icc.mpr ⟨hi'.1, by omega⟩)
  · intro i hi i' hi' hne
    have h1 := Finset.mem_Icc.mp hi
    have h2 := Finset.mem_Icc.mp hi'
    rw [hcr i h1.2, hcr i' h2.2]
    exact hdist i (Finset.mem_Icc.mpr ⟨h1.1, by omega⟩) i'
      (Finset.mem_Icc.mpr ⟨h2.1, by omega⟩) hne
  · intro T hT ht
    have hT' : T ∈ Rects h k := ⟨hT.1, hT.2.trans (fun p hp => by
      have := mem_grid.mp hp
      exact mem_grid.mpr ⟨this.1, by omega, this.2.2⟩)⟩
    exact (Finset.card_le_card (Finset.inter_subset_inter subset_rfl
      (Finset.filter_subset _ _))).trans (htilt T hT' ht)

/-- If `windowCNF h (w + 1)` is unsatisfiable, every window at height `h` has width `≤ w`. -/
theorem width_le_of_unsat {h w : ℕ} (hu : ¬ Satisfiable (windowCNF h (w + 1))) :
    ∀ k A P, IsWindow h k A P → k ≤ w := by
  intro k A P hw
  by_contra hlt
  exact hu (windowCNF_satisfiable (isWindow_restrict (by omega : w + 1 ≤ k) hw))

/-- `window_lower_bound` with the window bound replaced by the unsatisfiability of
`windowCNF h (w + 1)`. -/
theorem window_lower_bound_of_unsat {h m w : ℕ} (hh : 4 ≤ h) (hm : 3 ≤ m) (hw : 1 ≤ w)
    (hu : ¬ Satisfiable (windowCNF h (w + 1))) {S : Finset Pt} (hS : S ⊆ grid h m)
    (hv : Valid h m S) (hcard : S.card = m + h ^ 2 / 4) :
    h ^ 2 / 4 + (h ^ 2 / 4 - 1) / w ≤ m :=
  window_lower_bound hh hm hw (width_le_of_unsat hu) hS hv hcard

end Kagey001.WinCNF

