# PATH2 M1 global origin/shared game checkpoint — 23 September 2026

## Checked source state

Development branch: `development/m1-verification`.

Lean-checked source commit: `9a8d5b93be9696ba64ac76d6146e2687a597c974`.

PATH1 dependency: `david-arruga/ATL-LEAN` at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.

Toolchain: Lean 4.33.1.

GitHub Actions run: `35832965072`.

Evidence artifact: `path2-m1-l0-35832965072-1`, artifact ID
`10738068543`, archive SHA-256
`c6c620afeb124d932fec5e1aedca2a33732a0c0b26857cbf6bc074e663ea8ebe`.

## Result

The run completed successfully. `lake build Path2` and
`lake env lean Lean/Verification/M1.lean` both returned exit code 0.
The selected audit contains exactly **71 declarations**. Every selected axiom
report stayed within `propext`, `Classical.choice`, and `Quot.sound`.
The actual PATH1 and transitive dependency revisions matched the committed
lock.

## New global transport result

`Path2.OriginGame.origin_shared_win_iff` is Lean-checked. It states that,
from every valid origin-tagged vertex, Accept wins the Büchi game on the
origin-tagged arena iff Accept wins the corresponding Büchi game on PATH1's
shared executable finite-vertex arena after erasing the redundant origin data.

The easy direction lifts a shared positional strategy using the local
`successor_lift` theorem.

The reverse direction builds a shared historical strategy with explicit origin
memory using PATH1's `GameMemory` framework, proves the invariant
`erase(memory_n) = shared_play_n`, transports Büchi acceptance, and then
uses PATH1's finitely-branching historical-to-positional theorem.

## Evidence boundary

This closes the global origin-tagged Büchi game ↔ shared PATH1 Büchi game
transport. It does not yet make `m1_complete=true`.

The remaining M1 step is to define the weak objective on the same origin-tagged
arena and promote the already checked playwise theorem
`compiled_playwise_recolouring` to a winning-region equivalence. After that,
the weak-game presentation can be composed with the PATH1 acceptance pipeline.

The weak-game solver and the complete same-execution `O(L + NT)` cost
certificate are separate later blocks.

No PATH1 write and no PATH2 `main` write occurred. The academic manuscript
remains v0.02.
