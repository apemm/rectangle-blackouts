# Lean 4 formalizations

Machine-checked versions of the proved results in this repository, built against
Mathlib `v4.33.1` (Lean `v4.33.1`).  All files compile with no `sorry`, no `axiom` and no
`native_decide`; `#print axioms` gives only `propext`, `Classical.choice` and `Quot.sound`.

- Blackouts preserving rectangle identifiability (the manuscripts are in `papers/`).
  Files are under `KageyProblems/`.  Points are `(column, row)` with `(1, 1)` at the top left.
  Each value is a witness together with a bound for every valid blackout; `fval h m` (the
  maximum size of a valid blackout, in `CollarBoards.lean`) is stated only for the values for
  every width.  Open conjectures are not stated.
  - `Problem001.lean` (proof): the difference lemma and its hitting-set corollary, at most one
    hidden rectangle, every rectangle on a two-row strip is axis-aligned, and the Strip Theorem
    (`m ≥ 3`: maximum `m + 1`, exactly `m · 2^(m-1)` maxima, characterized), plus `2 × 2`.
  - `Problem001/Foundations.lean` (proof): monotonicity, restriction and transport of `Valid`.
  - `Problem001/Compute.lean` (proof): a finite rectangle list with `mem_Rects_iff` (a corner set
    is in the list iff it is in `Rects`), and the decidable form `valid_iff_validWith` of `Valid`.
  - `Problem001/RowBound.lean` (proof): axis-valid blackouts have no black four-cycle (`m ≥ 3`)
    or six-cycle, and the row bound `S.card ≤ m + h²/4` (`row_bound_axis`, `row_bound`) and its
    transpose `h + m²/4` (`row_bound_swap_axis`, `row_bound_swap`), via Mathlib's Turán bound.
  - `Problem001/Kernel.lean` (kernel decision, `decide +kernel`): `S₀` and `S₈` are valid, the
    diamond `D(1,1)` is hidden by a valid blackout of the `4 × 3` grid, `f(5,8) = 14` in full
    (`kfvalue_5_8`) and `f(5,5) ≥ 10`.
  - `Problem001/Boards.lean` (proof of a faster test, then kernel decision): the blackout of
    Theorem "small grids" and the stored `6 × 15` blackout are valid, so `f(6,8) ≥ 15`
    and `f(6,15) = 24` in full; the `5 × 13` and `6 × 23` collar test boards are valid.
  - `Problem001/ThreeCorners.lean` (proof): Lemma "three corners suffice": two rectangles sharing
    three corners are equal (`eq_of_three_le_card_inter`), so distinct rectangles share at most
    two (`card_inter_le_two`), and two distinct rectangles with the same presentation both show
    at most two corners (`pres_card_le_two_of_ne`); also every corner set has four points.
  - `Problem001/Tilt.lean` (proof): every rectangle is axis-aligned or tilted
    (`IsRect.axis_or_tilt`), a tilted rectangle has at most one corner in row `1` and at most
    one in row `h`, and its corners are at most `W_h = 1 + ⌊(h-1)²/4⌋` columns apart
    (`IsTilt.col_sub_le`, Lemma "span bound").
  - `Problem001/Padding.lean` (proof): the padded boards `S_{L,R}` (`pad`), validity on a window
    of columns and its translation to `Valid` (`valid_pad_iff`), the column structure of a
    padded board, and the two localization steps of the collar proof (`weak_tilt_local`,
    `axis_tie_local`).
  - `Problem001/AxisCycles.lean` (proof): two distinct axis-aligned rectangles with the same
    presentation give a black four- or six-cycle (`axis_collision_cycle`), and Step 1 of the
    collar proof (`pad_axis_tie`).
  - `Problem001/Collar.lean` (proof): Theorem "finite collar" (`finite_collar`, with the
    one-based form `finite_collar_valid` and the right-padding form `finite_collar_right`):
    for `h ≥ 3`, `m ≥ 1`, padding row `1` or `h` and at least one side chosen, every admissible
    `S_{L,R}` is valid iff `S_{L*,R*}` is.
  - `Problem001/CollarBoards.lean` (proof from the kernel-checked test boards): `f(5,m) = m + 6`
    for every `m ≥ 8` (`fval_five`) and `f(6,m) = m + 9` for every `m ≥ 15` (`fval_six`).
    In `fval_six` the width `m = 15` comes from the stored 24-point board and every `m ≥ 16` from
    the collar theorem.
  - `Problem001/GeneralLocal.lean` and `Problem001/GeneralTheorem.lean` (proof): the general
    theorem of Section "Every height at large widths" (Theorem "large widths"), `f(h,m) = m + ⌊h²/4⌋` for every `h ≥ 3` and every
    `m ≥ M_h = q_h + (q_h - 1)(2W_h + 1)` (`fval_general`, with the bound in
    `general_theorem`). The lower bound is the Proposition on alternating boundary seas
    (`AltHyp.alt_sea`): for any triangle-free graph on the rows with `q` distinct edges and
    doubles at least `2W_h + 2` columns apart, the blackout is valid and has `m + q` points.
    It is applied to `K_{⌊h/2⌋,⌈h/2⌉}`. `GeneralLocal.lean` holds the case analysis near one
    double.
  - `Problem001/Windows.lean` (proof): the steps of Proposition "window"
    (`papers/extremal/drafts/window_conjecture.tex`). Lemma "fully black" (`tilt_not_subset`:
    for `h, m ≥ 4` no tilted rectangle of the grid has four black corners under a valid
    blackout), the three-black-corners step (`three_black_no_pair`: if a tilted rectangle shows
    only `(x, ρ)`, no `σ ≠ ρ` and `z ≠ x` have `(x, σ)`, `(z, ρ)`, `(z, σ)` all black) and the
    counting step (`runs_count`: `q` doubles with no `w + 1` in a row give
    `m ≥ q + ⌊(q - 1)/w⌋`). `tilt_black_le_two` combines the first two, with the structure of
    Theorem "equality" taken as hypotheses.
  - `Problem001/Equality.lean` (proof): Theorem "equality" (`equality_structure`): for `h ≥ 4`,
    `m ≥ 3` and an axis-valid `S ⊆ grid h m` with `m + ⌊h²/4⌋` points, every column has one or
    two black rows, distinct doubles have distinct row pairs, and there is a set `A` of
    `⌈h/2⌉` rows such that every double has one row in `A` and one outside, and every pair
    `(r, s)` with `r ∈ A`, `s ∉ A` is the pair of a double. The equality case of Mantel's theorem
    is Mathlib's `isTuranMaximal_iff_nonempty_iso_turanGraph` applied to the row graph of
    `RowBound.lean`. Then `tilt_black_le_two_of_equality` (`tilt_black_le_two` without its two
    structural hypotheses), the definition `IsWindow` of Definition "window", `window_of_run`
    (a run of doubles, translated to columns `1..k`, is a window) and `window_lower_bound`
    (Theorem "lower bound": if every window at height `h` has width at most `w ≥ 1`, a valid
    blackout with `m + ⌊h²/4⌋` points has `m ≥ ⌊h²/4⌋ + (⌊h²/4⌋ - 1)/w`).
  - `Problem001/WindowCNFGen.lean`, `Problem001/WindowCNF.lean` and
    `Problem001/WindowCNFMain.lean` (definition, proof, and a program): the window CNF of
    `research_archive/2026-11-15/scripts_window_sat/win.py` written in Lean. `windowCNF h k`
    (core Lean only, in `WindowCNFGen.lean`) gives the clauses of `build(h, k)` with the
    partition left free, in the same order and with the same variable numbers, including the
    counter variables of PySAT's `CardEnc.equals` with `EncType.seqcounter` (PySAT 1.9: the
    at-least half is the at-most counter on the negated inputs, and the counter variables are
    numbered in order of first use). `windowCNF_satisfiable`: `IsWindow h k A P` implies
    `Satisfiable (windowCNF h k)`. Its two steps are `seqAtMost_sat` (the counter variables set
    to "at least `j` of the first `i` inputs" satisfy the counter clauses whenever at most `rhs`
    inputs are true) and `rectList_tilt` (every entry of the rectangle list is a tilted rectangle
    of the `h × k` grid). Then `no_window_of_unsat`, `width_le_of_unsat` (if
    `windowCNF h (w + 1)` is unsatisfiable, every window has width at most `w`, through
    `isWindow_restrict`) and `window_lower_bound_of_unsat` (`window_lower_bound` with that
    hypothesis). `lake exe windowcnf OUTDIR 4 5 5 6 … 12 13` writes the DIMACS files.
    For `(h, k) = (4, 5), …, (12, 13)` they are byte-identical to the files of `export_cnf.py`:
    their SHA-256 hashes equal the `cnf_sha256` values in `window_certificates.json`. So the
    LRAT proofs recorded there are proofs for the Lean-defined formula. What remains outside the
    kernel is that the formula is unsatisfiable: the run of CaDiCaL's LRAT proofs through the
    LRAT checkers, among them the compiled program built on
    `Std.Tactic.BVDecide.LRAT.check`, on the printed files. The hash comparison itself also
    rests on the compiled `windowcnf` program. The proofs, up to 1.46 GB, are not checked in
    the kernel, so `w(h) = h` is still not a Lean theorem. The converse (a model gives a window)
    is not proved.
  - `Problem001/EqualityConverse.lean` (proof): the converse of Theorem "equality"
    (`equality_converse`: for `S ⊆ grid h m`, conditions (a), (b), (c) as concluded by
    `equality_structure` imply `AxisValid h m S`; the proof uses only (a), (b) and the
    bipartition, through `axis_collision_cycle`, `axisValid_of_structure`), both directions
    together for `m + ⌊h²/4⌋` points (`axisValid_iff_structure`), and Corollary "small m"
    (`small_m_bound`: `h ≥ 4`, `3 ≤ m < ⌊h²/4⌋`, a valid blackout of the `h × m` grid has at most
    `m + ⌊h²/4⌋ - 1` points; `m_h ≥ q_h` is not stated, since `m_h` is not defined here).
  - `Problem001/ColumnLists.lean`, `SevenRows.lean`, `SixRows.lean` (kernel decision through
    `boardOK`): the blackouts of Table S1 as lists of columns (`colsToPts`). Valid, with the
    point counts: `7 × 7` (`14`), `7 × 8` (`16`) (`seven_lower_small`), `5 × 6`, `5 × 7`, `6 × 6`,
    `6 × 7`, `6 × 9` (`small_lower_bounds`). The columns and `_card` theorems (number of points,
    `⊆ grid`) are also given for `6 × 12`, `6 × 13`, `6 × 14`, `6 × 16`, `8 × 8` and for the
    `7`-row boards `7 × 21`, …, `7 × 28`, `7 × 38`, but their validity is not proved: for these the
    kernel decision through `boardOK` exceeded `6 GB` (checked with `lean -M 6144`, moduli
    `31`, `53`, `101`, `211`, `1009`).
  - `Problem001/SevenRowsCollar.lean` (proof): `collar_extend_left` (left padding with row `1`
    or `h`, the analogue of `collar_extend`), and `seven_rows_large_of_test_board`: **if** the
    test board `s7x38` (`S₂₈` with `W₇ = 10` singletons in row `7` on its left) is valid, then
    `f(7, m) = m + 12` for every `m ≥ 28`. The validity of `s7x38` is the hypothesis and is
    not proved here.
  - Not formalized: the validity of the explicit blackouts named above whose kernel decision
    exceeded the memory limit (so `f(7, m) = m + 12` for `m ≥ 21`, `f(6, m) ≥ m + 8` for
    `12 ≤ m ≤ 14` and `f(8, 8) ≥ 17` are not Lean theorems), Lemma "sixbelow", the
    spacing `W_h + 1` of Proposition "seas" (the development has `2W_h + 2`), the values of `w(h)`,
    Lemma "leftmost corner" itself (only the row and span facts the collar
    proof uses), the rectangle counts, Sections 5–6, the generating functions, `f(5,5) ≤ 10`,
    and every SAT-based upper bound.

## Building

```
cd lean
lake exe cache get      # downloads the prebuilt Mathlib oleans (several GB)
lake build
```

`decide +kernel` makes the kernel evaluate each finite check, so the compiler is not trusted,
but it is slow: on an unloaded machine `Kernel.lean` takes about 30 minutes and `Boards.lean`
about 5, and both take about an hour on a loaded machine.  `GeneralLocal.lean` takes about
2 minutes and the other files take seconds.

The `.lake/` directory (Mathlib checkout and build cache) is git-ignored; if this folder lives
inside a synced directory you may prefer to copy it elsewhere before building.
