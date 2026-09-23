# PATH2 selected Lean layer — checked status

Current checked source commit:
`9a8d5b93be9696ba64ac76d6146e2687a597c974`.

GitHub Actions run `35832965072` completed successfully with Lean 4.33.1 and
PATH1 fixed at `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
The fail-closed verifier accepted exactly **71 selected declarations**.

The checked layer now contains:
- generic monotone-priority/recolouring lemmas;
- formula-level compiler rank/descent;
- occurrence-Program rank/descent on executable minimal supports;
- the concrete origin-tagged arena and bounded-round witness;
- local two-way successor correspondence with PATH1's shared finite arena;
- global two-way transport of Accept winning regions between the origin-tagged
  Büchi game and the shared PATH1 Büchi game.

The global reverse direction uses a historical strategy with explicit origin
memory and PATH1's verified historical-to-positional Büchi result; no
injectivity of the erase map is assumed.

## Remaining M1 gate

The already checked playwise Büchi↔weak recolouring must now be turned into an
equivalence of winning regions on the same origin arena. Until that is checked,
`m1_complete=false` remains intentional.

Solver complexity and the complete `O(L + NT)` execution certificate remain
later blocks.
