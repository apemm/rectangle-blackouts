# Data

This folder holds the output of the scripts in `../scripts`, as JSON and a few run logs. Coordinates are one-based
(column, row) with (1,1) the top-left point, as in the paper.

Files larger than 2 MB are stored gzipped (`name.json.gz`), so unzip them with
`gunzip -k name.json.gz` before you rerun a check script that reads them. A rerun of the scripts
writes the uncompressed files again.

The folder `four_row_machines` holds the 3 four-row machines, one for each pair set, which
`../scripts/four_row_machines.py` reads. The folder `three_row_reference` holds the three-row transfer
matrix, its recurrence and counts, the class generating functions and the window tables that
`three_row_closed_form`, `three_row_closed_form_check`, `three_row_formula_check` and
`three_row_orbits` compare against.

`../scripts/README.md` lists, for each computer-assisted result, the command that writes each file
here, the inputs, and the SHA-256 of the committed file. `python jis/scripts/evidence_manifest.py
--check` (from the repository root) compares the files with those hashes.
