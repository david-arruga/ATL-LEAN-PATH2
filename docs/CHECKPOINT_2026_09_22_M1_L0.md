# PATH2 M1-L0 Lean checkpoint — 22 September 2026

## Checked source state

Development branch: `development/m1-verification`.

Lean-checked source commit: `9d4879146c9cdf6506158602879209d2f6ab7c16`.

PATH1 dependency: `david-arruga/ATL-LEAN` at `38522f90a0b2c1115db61d56809e2e57ec133aeb`.

Toolchain: Lean 4.33.1 (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`).

GitHub Actions run: `35732806795`.

Evidence artifact: `path2-m1-l0-35732806795-1`, artifact ID `10695683103`, archive SHA-256 `eb53fbcd0f7d5b969b1e706631faab51ee91eb599fea102ab73ca05131d9e3b7`.

## Result

The run completed successfully. `lake build Path2` returned exit code 0 and
`lake env lean Lean/Verification/M1.lean` returned exit code 0.

All 26 selected declarations produced exactly one axiom report. Their
transitive dependencies stayed inside the allowed foundational set
`propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx`,
project axiom, or native-decision axiom appeared in the selected reports.

The dependency revisions actually checked out by CI match the pinned
manifest, including PATH1 at the exact commit above. The CI checkout was
clean after verification.

## Corrections required to reach the checked state

The v0.02 theorem statements were not weakened or given new hypotheses.

Three implementation/elaboration corrections were made on the development
branch:

1. In `Path2.Sequences`, expose the concrete modulo goal before rewriting
   by the eventual-constant tail theorem.
2. In `Path2.Colouring`, close the equal-rank/equal-flag branch explicitly
   by reflexivity of `≤`.
3. Replace the overly broad `Mathlib.Tactic` import with the Lean-core
   `Lean.Elab.Tactic.Omega` import, avoiding the `Path` namespace collision
   between Mathlib topology and PATH1.

These are proof/import repairs, not changes to the mathematical statements.

## Evidence boundary

This checkpoint closes **M1-L0 only**: the generic sequence/colouring layer,
the rank/descent bridge to the real PATH1 compiler, and the selected
finite-automaton priority statements are Lean-checked.

It does **not** close the full M1 theorem from the manuscript. In particular,
the concrete origin-tagged acceptance arena has not yet been defined and
proved to satisfy the edge-rank and bounded-round premises of
`playwise_recolouring`.

The executable occurrence-indexed transport, weak-game solver, arena
constructor accounting, and the same-execution `O(L + NT)` cost certificate
remain later blocks.

No PATH1 write or PATH2 `main` update was performed. MAIN_MEJORADO remains
document revision v0.02; this checkpoint is a Lean-repository result, not a
new manuscript delivery.
