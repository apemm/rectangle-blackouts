/-!
# Kagey's Problem 001 — the window CNF, generator

This file needs only the Lean core library, so the program `WindowCNFMain.lean` that prints the
formula compiles without Mathlib.  The proofs about the formula are in `WindowCNF.lean`.

`windowCNF h k` is the formula written by `build(h, k)` of
`research_archive/2026-11-15/scripts_window_sat/win.py` with the partition left free, clause
for clause and with the same variable numbers:

* variables are first built over named keys (`Key`): `p x r` (point `(x, r)` is in the window),
  `s r` (row `r` is in the part `A`) and `aux c t i j` (counter variable of a cardinality
  constraint: `c = x` for the column `x`, `c = 0` for the rows; `t = 0` for the at-least half,
  `t = 1` for the at-most half; it means "at least `j` of the first `i` inputs are true");
* the cardinality constraints are the sequential counter that PySAT 1.9 writes for
  `CardEnc.equals(..., encoding=EncType.seqcounter)`: the at-least half is the at-most encoding
  of the negated inputs with bound `n - b`, followed by the at-most encoding with bound `b`;
  `seqAtMost` lists the counter clauses diagonal by diagonal, in PySAT's order;
* the keys are then numbered `1, 2, …` in the order in which `IDPool` meets them, which is the
  order of first occurrence in `alloc` (the input list of each column, then the literals of the
  clauses in order).

`dimacs` prints a formula as `export_cnf.py` does.
-/

namespace Kagey001.WinCNF

/-- Named variables of the window formula. -/
inductive Key where
  | p (x r : Nat)
  | s (r : Nat)
  | aux (c t i j : Nat)
  deriving DecidableEq, Repr, Inhabited

/-- A literal over keys: `(true, v)` is `v`, `(false, v)` is `¬ v`. -/
abbrev KLit := Bool × Key

/-- Negation of a key literal. -/
def KLit.neg (l : KLit) : KLit := (!l.1, l.2)

/-- The `i`-th input (one-based) of a cardinality constraint. -/
def inp (lits : List KLit) (i : Nat) : KLit := lits.getD (i - 1) (true, Key.s 0)

/-- PySAT's sequential counter for `∑ lits ≤ rhs`.  `mk i j` names the counter variable
"at least `j` of the first `i` inputs".  Diagonal `d` holds the counters `(d + j, j)`. -/
def seqAtMost (lits : List KLit) (rhs : Nat) (mk : Nat → Nat → Key) : List (List KLit) :=
  (List.range (lits.length - rhs)).flatMap fun d =>
    [(inp lits (d + 1)).neg, (true, mk (d + 1) 1)] ::
    (List.range' 1 rhs).flatMap fun j =>
      (if d + 1 < lits.length - rhs then
        [[(false, mk (d + j) j), (true, mk (d + j + 1) j)]] else []) ++
      (if j < rhs then
        [[(inp lits (d + j + 1)).neg, (false, mk (d + j) j), (true, mk (d + j + 1) (j + 1))]]
      else [[(inp lits (d + j + 1)).neg, (false, mk (d + j) j)]])

/-- PySAT's `CardEnc.equals` with the sequential counter: at least `b`, then at most `b`. -/
def seqEquals (lits : List KLit) (b c : Nat) : List (List KLit) :=
  seqAtMost (lits.map KLit.neg) (lits.length - b) (Key.aux c 0) ++
    seqAtMost lits b (Key.aux c 1)

/-- The tilted rectangles of the `h × k` grid as `win.py`'s `rects(h, k)` lists them, each as
its corners `Z, Z + (a, b), Z + e, Z + (a, b) + e` with `e = t (-b/g, a/g)`, `g = gcd(a, b)`.
Here `c = t·b/g` and `dy = t·a/g`, so `e = (-c, dy)`.  (`win.py` stops the loop over `t` at the
first `t` with no room; for those `t` the ranges below are empty, and `t < h` always.) -/
def rectList (h k : Nat) : List (List (Nat × Nat)) :=
  (List.range' 1 (k - 1)).flatMap fun a =>
  (List.range' 1 (h - 1)).flatMap fun b =>
  (List.range' 1 h).flatMap fun t =>
    let c := t * (b / Nat.gcd a b)
    let dy := t * (a / Nat.gcd a b)
    (List.range' (1 + c) (k - a - c)).flatMap fun x =>
    (List.range' 1 (h - (b + dy))).map fun y =>
      [(x, y), (x + a, y + b), (x - c, y + dy), (x + a - c, y + b + dy)]

/-- The positive literal of a point. -/
def pl (q : Nat × Nat) : KLit := (true, Key.p q.1 q.2)

/-- The four clauses of one rectangle: no three of its corners are all chosen. -/
def rectClauses (v : List (Nat × Nat)) : List (List KLit) :=
  let n := fun i => (pl (v.getD i (0, 0))).neg
  [[n 1, n 2, n 3], [n 0, n 2, n 3], [n 0, n 1, n 3], [n 0, n 1, n 2]]

/-- The clauses `win.py` writes in the loop body for column `x`, with the input list of the
column's cardinality constraint. -/
def colSeg (h k x : Nat) : List KLit × List (List KLit) :=
  let pre := (List.range' 1 h).map fun r => pl (x, r)
  (pre, seqEquals pre 2 x ++
    (List.range' 1 h).flatMap fun r =>
    (List.range' (r + 1) (h - r)).flatMap fun r2 =>
      [(pl (x, r)).neg, (pl (x, r2)).neg, (true, Key.s r), (true, Key.s r2)] ::
      [(pl (x, r)).neg, (pl (x, r2)).neg, (false, Key.s r), (false, Key.s r2)] ::
      (List.range' (x + 1) (k - x)).map fun x2 =>
        [(pl (x, r)).neg, (pl (x, r2)).neg, (pl (x2, r)).neg, (pl (x2, r2)).neg])

/-- The balanced partition: `|A| = ⌈h/2⌉`. -/
def sSeg (h : Nat) : List KLit × List (List KLit) :=
  ([], seqEquals ((List.range' 1 h).map fun r => (true, Key.s r)) ((h + 1) / 2) 0)

/-- The rectangle clauses. -/
def rectSeg (h k : Nat) : List KLit × List (List KLit) :=
  ([], (rectList h k).flatMap rectClauses)

/-- The parts of `build(h, k)`, in order. -/
def segs (h k : Nat) : List (List KLit × List (List KLit)) :=
  (List.range' 1 k).map (colSeg h k) ++ [sSeg h, rectSeg h k]

/-- The formula over keys. -/
def kcnf (h k : Nat) : List (List KLit) := (segs h k).flatMap (·.2)

/-- The keys in the order in which `IDPool` is asked for them. -/
def alloc (h k : Nat) : List Key :=
  (segs h k).flatMap fun sg => sg.1.map (·.2) ++ sg.2.flatMap fun c => c.map (·.2)

/-- Remove repetitions, keeping first occurrences (`acc` holds the kept keys, reversed). -/
def dedupAux : List Key → List Key → List Key
  | acc, [] => acc.reverse
  | acc, x :: l => if acc.contains x then dedupAux acc l else dedupAux (x :: acc) l

/-- The keys in order of first occurrence; key number `i + 1` is entry `i`. -/
def dedupFirst (l : List Key) : List Key := dedupAux [] l

/-- The DIMACS literal of a key literal. -/
def encLit (D : List Key) (l : KLit) : Int :=
  if l.1 then ((D.idxOf l.2 + 1 : Nat) : Int) else -((D.idxOf l.2 + 1 : Nat) : Int)

/-- A CNF formula: a list of clauses, each a list of nonzero integers (DIMACS literals). -/
abbrev CNF := List (List Int)

/-- **The window formula** of `win.py`'s `build(h, k)`, partition free. -/
def windowCNF (h k : Nat) : CNF :=
  let D := dedupFirst (alloc h k)
  (kcnf h k).map fun c => c.map (encLit D)

/-- DIMACS text as `export_cnf.py` writes it: `p cnf V C`, then each clause followed by ` 0`. -/
def dimacs (F : CNF) : String :=
  let nv := F.foldl (fun m c => c.foldl (fun m l => max m l.natAbs) m) 0
  F.foldl (fun s c => c.foldl (fun s l => s ++ toString l ++ " ") s ++ "0\n")
    s!"p cnf {nv} {F.length}\n"

end Kagey001.WinCNF
