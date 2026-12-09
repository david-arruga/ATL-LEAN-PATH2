# PATH2 M1 origin/projection checkpoint — 22 September 2026

## Checked source state

Development branch: `development/m1-verification`.

Lean-checked source commit: `2771a7af36c8bebb0a8f31786d62edd1e57fbe4c`.

PATH1 dependency: `david-arruga/ATL-LEAN` at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.

Toolchain: Lean 4.33.1.

GitHub Actions run: `35749054717`.

Evidence artifact: `path2-m1-l0-35749054717-1`, artifact ID
`10703569783`, archive SHA-256
`89571378fbacc764d350ae7847fe02afcdd5c01b8bb14e339ef59093c62c426f`.

## Result

The run completed successfully. `lake build Path2` and
`lake env lean Lean/Verification/M1.lean` both returned exit code 0.

The selected audit now contains exactly **50 declarations**. Every declaration
produced exactly one axiom report, and every report stayed within
`propext`, `Classical.choice`, and `Quot.sound`. The checked-out PATH1
and transitive dependency revisions matched the committed lock, and the CI
working tree was clean at the end of verification.

## Four newly audited projection theorems

The following local correspondence facts between the PATH2 origin-tagged arena
and PATH1's verified finite arena are now explicitly Lean-checked:

1. `Path2.OriginArena.Projection.owner_erase`:
   erasing origin metadata preserves the player owner.
2. `Path2.OriginArena.Projection.originalMark_erase_buchi`:
   the original Büchi mark is exactly PATH1's executable Büchi bit after erase.
3. `Path2.OriginArena.Projection.edge_erase`:
   every origin-tagged edge erases to a PATH1 finite-arena successor.
4. `Path2.OriginArena.Projection.successor_lift`:
   from a valid origin-tagged vertex, every PATH1 finite-arena successor has an
   origin-preserving lift.

The fourth theorem is a local converse and is essential: the origin-tagged
arena is not merely a subgraph mapped into PATH1; locally, valid vertices expose
exactly the same successor choices after forgetting the redundant origin data.

## Already checked immediately before this checkpoint

The occurrence-program bridge is checked on the real PATH1
`ATLExecutable.Program` / `ProgramState` / `programSupports` route.
The origin-tagged arena is also checked for validity preservation, totality on
valid vertices, ranked edges, strict silent descent, bounded-past witnesses, and
playwise Büchi-to-weak recolouring. The coded-input specialization uses cap
`inputNodeCount f + 1`.

## Evidence boundary

This checkpoint does **not** yet prove the global equivalence of winning
strategies between the origin-tagged arena and PATH1's finite arena. The local
owner/Büchi/edge/successor correspondence is the input to that next proof.

Therefore `m1_complete=false` remains correct. No weak-game solver theorem,
arena construction-cost theorem, or complete `O(L + NT)` execution
certificate follows from this checkpoint alone.

No write was made to PATH1 or to PATH2 `main`. The manuscript remains
`MAIN_MEJORADO` v0.02; this is a Lean-repository checkpoint, not a manuscript
revision.
