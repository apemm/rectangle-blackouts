import KageyProblems.Problem001.WindowCNFGen

/-!
# Printing the window CNF

`lake exe windowcnf OUTDIR h k [h k ...]` writes `OUTDIR/window_h<h>_k<k>.cnf`, the DIMACS text
of `Kagey001.WinCNF.windowCNF h k`, with LF line endings, as `export_cnf.py` does.
-/

open Kagey001.WinCNF

def pairs : List Nat → List (Nat × Nat)
  | h :: k :: rest => (h, k) :: pairs rest
  | _ => []

def main (args : List String) : IO Unit := do
  match args with
  | out :: rest =>
    for (h, k) in pairs (rest.map String.toNat!) do
      let F := windowCNF h k
      let name := s!"window_h{h}_k{k}.cnf"
      IO.FS.writeBinFile (System.FilePath.mk out / name) (dimacs F).toUTF8
      IO.println s!"{name} clauses {F.length}"
  | [] => IO.eprintln "usage: windowcnf OUTDIR h k [h k ...]"
