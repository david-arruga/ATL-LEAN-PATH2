# PATH2 selected Lean layer — checked status

Current checked source commit:
`fe33df0818489a4e96987da9c83885b53458cd07`.

[GitHub Actions run 35865420213](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35865420213)
completed successfully with Lean 4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.
Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` returned
exit code 0. The verifier accepted exactly **86 selected declarations**;
their dependencies are contained in `propext`, `Classical.choice`, and
`Quot.sound`. This is a selected audit, not an inventory of every theorem in
the dependency closure.

The checked layer contains:

- Generic monotone-priority/recolouring lemmas.
- Formula-level compiler rank/descent and occurrence-Program rank/descent
  on executable minimal supports.
- The concrete origin-tagged arena, totality and bounded-round witness.
- Local two-way successor correspondence with PATH1's shared arena.
- Global two-way transport of Accept winning regions between the origin-tagged
  Büchi game and the raw shared PATH1 Büchi game.
- Bounded, nondecreasing priorities on the valid origin arena, and eventual
  stabilization on every legal play.
- Equivalence of Büchi and weak objectives on every legal origin play;
  equivalence for the same positional and historical strategies, for both
  players; and equivalence of both positional winning regions.
- Specialization to compiled coded input, with proved cap
  `inputNodeCount f + 1`, and composition of Accept winning regions from the
  raw shared PATH1 Büchi game to the origin weak game.

The global origin/shared reverse direction uses a historical strategy with
explicit origin memory and PATH1's historical-to-positional Büchi result;
it does not assume injectivity of the erase map. The new Büchi/weak step keeps
the same arena and strategies and needs no new determinacy argument.

Here the weak objective is eventual constancy at an even priority. Its use is
justified by the checked bound and monotonicity; it is not a claim about
arbitrary priority sequences. The bound `2 * inputNodeCount f + 5` concerns
priority values, not vertex/edge cardinality or running time.

## Remaining M1 obligations

The next block must connect the raw shared game to PATH1's indexed/semantic
acceptance game at the compiled initial vertex, then compose the inherited
compiler correctness with the new weak-game result. The two game types are
not definitionally identical; this transport must be proved explicitly.

Full written M1 also requires finiteness/output-size results for the chosen
concrete presentation. The reduced manuscript arena and the present Lean
arena differ in silent-atom, empty-support and totalization details, so the
manuscript's numerical bounds cannot simply be transferred. Accordingly,
`m1_complete=false` remains intentional.

An executable weak-game constructor and solver, their correctness and cost
accounting, and the complete same-execution `O(L + NT)` certificate remain
later blocks. There is no new Python model-checker experiment or runtime
complexity certificate in this checkpoint. The manuscript remains v0.02.

See the [new checkpoint](CHECKPOINT_2026_09_23_M1_WEAK_OBJECTIVE.md) and
[retained selected audit](evidence/m1-weak-objective-ci/audit.json).
