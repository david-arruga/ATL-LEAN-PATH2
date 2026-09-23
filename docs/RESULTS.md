# PATH2 selected Lean layer — checked status

Checked source: `01b55ba11f305bb558394a877e0b5451f5cad64d`.
[CI run 35869946822](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35869946822) succeeded with Lean 4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.
Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exited 0.
The verifier accepted exactly **105 selected declarations**, all within
`propext`, `Classical.choice`, and `Quot.sound`. This is a selected audit, not
an inventory of every theorem in the dependency closure.

## Checked semantic chain

| Layer | Checked result |
| --- | --- |
| Compiler rank | Formula and occurrence-Program rank/descent on executable supports |
| Origin arena | Concrete validity/edges, totality and bounded-round recolouring witness |
| Origin/shared | Local successor lifting/erasure and global Accept Büchi winning equivalence |
| Büchi/weak | Same positional and historical winning strategies for both players; equal winning regions |
| Shared/indexed | Explicit two-way positional Accept winning transport through the closed vertex listing |
| Indexed/semantic | Composition with PATH1's checked ACG acceptance characterization |
| Initial input | Origin weak victory iff compiled ACG acceptance iff coded ATL meaning |
| Initial ATL | Origin weak victory iff the original ATL formula holds at the initial CGS state |

The principal new theorems are:

- `Path2.SharedIndexedGame.indexed_shared_win_iff`
- `Path2.SharedIndexedGame.indexed_win_iff_semantic`
- `Path2.SharedIndexedGame.shared_initial_win_iff_accepts`
- `Path2.WeakAcceptance.compiled_weak_initial_iff_accepts`
- `Path2.WeakAcceptance.compiled_weak_initial_iff_models`
- `Path2.WeakAcceptance.atl_weak_initial_iff_models`

All 19 new theorem declarations are included in the selected audit. The
shared/indexed proof uses the duplicate-free listing and closure under every
raw successor. Strategies are restricted to that set and extended outside it
with legal default moves. It does not identify raw vertices with indices or
assume that unlisted raw vertices are impossible.

The weak objective is eventual constancy at an even priority, justified by
proved boundedness and monotonicity on legal plays. For coded input the cap is
`inputNodeCount f + 1`; for abstract ATL it is `inputSize f + 1` after the
proved encoding-size equality. The priority bound from the preceding layer
is not a bound on graph size or running time.

## Conditions and execution boundary

The current theorem takes a finite-CGS listing and Boolean labeling compatible
with `C.labeling`. Its coded-input version uses `compileInput f` and
`inputMeaning decodeCoal f`; the abstract ATL version uses the inherited
noncomputable encoding of predicate-valued coalitions. The ACG Program and its
acceptance semantics remain actual intermediate objects.

PATH1's verified solver-region theorem is reused propositionally to connect
indexed winning regions to semantic acceptance. No call to that solver is
added to a PATH2 decision algorithm, and no efficient complexity conclusion
is inherited from that logical step.

## Remaining obligations

The semantic initial-state composition is now checked. Full written M1 still
requires finiteness/output-size results for the chosen origin presentation.
Its silent-atom vertices, empty supports and surrender/totalization edges
differ from the reduced manuscript arena. Prove bounds for this actual graph,
or a justified reduction, before transferring numerical constants.

The next bounded block should define a finite enumeration of valid origin
vertices and matching edges from actual generated supports/atoms, prove its
coverage and correspondence, and begin graph-size accounting under the
agreed contract. That mathematical finite presentation must then be refined
to a constructor with explicit cost; a complete Cartesian enumeration alone
would not establish the target efficiency.

An efficient weak-game solver, its correctness and cost, and the complete
same-execution `O(L + NT)` certificate remain later blocks.
`m1_complete=false` and `whole_execution_cost_certificate=false` remain
intentional. No Python model-checker experiment or runtime benchmark was
performed. The manuscript remains v0.02.

See the [checkpoint](CHECKPOINT_2026_09_23_M1_WEAK_ACCEPTANCE.md) and
[retained selected audit](evidence/m1-acceptance-ci/audit.json).
