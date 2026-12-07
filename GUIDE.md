# Where things are

This guide says where each part of the repository lives and which paper uses it. The results and
the build commands are in `README.md`, and the problem with its conventions is in `PROBLEM.md`.

## Start here

- To read the results, open `papers/extremal/blackouts_extremal.pdf` and
  `papers/enumeration/blackouts_enumeration.pdf`.
- To check the narrow grids in about 20 seconds with the standard library only, run
  `python verify_narrow.py` from the repository root. The output of the last run is in
  `data/narrow_verification.txt`.
- To play the problem, open `game/index.html` in a browser.

## The 2 papers

### `papers/extremal/`

The maximum size of a blackout, the threshold theorem and the windows.

- `blackouts_extremal.tex` with `sections/` is the source, and `blackouts_extremal.pdf` is the
  build. The sections are numbered as in the paper, and `sections/disclosure.tex` is the disclosure
  statement at the end of the paper.
- `supplement.tex` and `supplement.pdf` hold the windows, the small heights, the SAT encodings,
  the instances and certificates, the bound at every width and the list of formal proofs
  (Sections S1 to S7).
- `scripts/check_constructions.py` checks every explicit blackout of the paper against the
  definition, in about 3 minutes. `scripts/check_window14.py` checks the window of width 15 on
  14 rows, and `scripts/weights_example.py` computes the weights of the example in Section 5.
- `scripts/window_sat/` has the generator `win.py`, the CNF files of the windows for
  4 <= h <= 13 and the record `window_certificates.json` of their LRAT certificates.
- `data/seven_row_blackouts.txt` holds the 7 x 7 and 7 x 8 blackouts.
- `figs/` has the figures, which `figs/make_figures.py` writes.
- `make_arxiv.py OUTDIR` builds the arXiv package in the standard article class.
- `e-jc.sty` is the class file of the Electronic Journal of Combinatorics.

### `papers/enumeration/`

The number of maximum blackouts on 2, 3 and 4 rows.

- `main.tex` with `sections/` is the source. `make_single_file.py` turns it into the single file
  `blackouts_enumeration.tex` that the journal asks for, and `blackouts_enumeration.pdf` is its
  build.
- `anc/` holds the ancillary files. `four_row_certificate.py` proves the recurrence of order 420
  in about 5 minutes from `four_row_gf.txt`, which lists the numerator, the denominator and its
  factors. `four_row_certificate.json` records a run. `four_row_witness.py` checks the
  blackouts that show f(4,m) = m+4 in Corollary "4 rows".
- `jis.bst` is the bibliography style of the Journal of Integer Sequences.

## Evidence shared by both papers

### `jis/`

This folder holds the earlier combined manuscript, `jis/pemmasani.tex` with `jis/sections/` and
`jis/supplement.tex`. Both papers grew out of it, and it is kept since its scripts and data are
the evidence for the computer-assisted statements of both papers.

- `jis/scripts/` holds the programs, and `jis/scripts/README.md` is the reproduction manifest.
  For each computer-assisted result it gives the command, the inputs, the evidence file and its
  SHA-256, grouped by result (R0 to R12).
- `jis/data/` holds the evidence files that the scripts write, and `jis/data/README.md` explains
  the gzipped files and the folders `four_row_machines` and `three_row_reference`. The folder
  `jis/data/unsat/` has the CNF files of the unsatisfiable instances, and
  `jis/data/unsat_certificates.json` records their certificates.
- `jis/unsat/` has the pipeline that writes and checks the LRAT certificates, with a checker
  built on the verified LRAT checker of the Lean core library (`jis/unsat/lean/`). Its README
  lists the certified instances.
- `jis/oeis/` has the b-files and PARI programs submitted to the OEIS.
- `jis/tests/` tests the batch drivers and the solver with deadlines.

### `lean/`

The Lean 4 proofs, built against Mathlib. `lean/README.md` says what each file under
`lean/KageyProblems/Problem001/` proves and how to build it. Section S7 of the extremal
supplement and Section 8 of the enumeration paper name the files they use.

### `solver/` and `tests/`

The ILP engine (`solver/engine.py`), the brute-force oracle (`solver/brute.py`), the list of
rectangles (`solver/enumerate.py`) and the table of difference sets (`solver/table.py`), with their
tests in `tests/`. They need the packages in
`requirements.txt`.

### `game/`

The playable page. `game/README.md` says what the page knows, and `verify_narrow.py` checks
every blackout that the page stores.

## Not in the repository

Working notes and drafts are kept out of the repository on purpose (see `.gitignore`).
