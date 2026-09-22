# M1-L0 checked statements and evidence boundary

The selected M1-L0 layer is now **LEAN_CHECKED_SELECTED_LAYER** on development
commit `9d4879146c9cdf6506158602879209d2f6ab7c16`, using Lean 4.33.1 and PATH1
commit `38522f90a0b2c1115db61d56809e2e57ec133aeb`.

GitHub Actions run `35732806795` completed successfully:
`lake build Path2` and `lake env lean Lean/Verification/M1.lean` both
returned exit code 0. All 26 selected declarations produced exactly one axiom
report and stayed within `propext`, `Classical.choice`, and `Quot.sound`.

| Module | Selected declarations | Checked content |
|---|---:|---|
| `Path2.Sequences` | 4 | Monotone sequences, eventual constancy/evenness, cofinal bounded-past transfer |
| `Path2.Colouring` | 6 | Rejection bit, priority range/parity/monotonicity/cap shift and general recolouring |
| `Path2.CompilerRank` | 10 | Written measure, polarity invariance, target descent, candidate bounds and finite-transition transport |
| `Path2.CompilerColouring` | 6 | Büchi flag consistency, ranked target steps and priorities for actual compiler transitions |

The v0.02 theorem statements were retained. Small proof/elaboration repairs and
one import narrowing were needed before Lean accepted the layer; see
`CHECKPOINT_2026_09_22_M1_L0.md`.

## Limits that survive the successful M1-L0 check

`finite_target_descent` concerns labels of indices of the inherited
`finiteAutomaton`; it does not identify duplicate indices.
`compiled_target_priority_nondecreasing` concerns automaton targets, not every
edge of an instantiated origin-tagged arena. `inputSize` currently refers to
`ATLForm`; the final coded `ATLExecutable.Input` and occurrence `Program`
require their own transport.

`playwise_recolouring` is a checked general theorem with explicit rank and
bounded-past premises. The actual arena must still be constructed and proved
to satisfy them. `OriginTag` has no supports, strategic choices or ownership
fields. `EventuallyEven` is linked to the objective only under the checked
bounded-monotone contract. A priority-range theorem is not an execution-cost
theorem.

## Evidence interpretation

The successful result is evidence for the selected source layer only. It is
not completion of the manuscript's full M1 arena correspondence, not a weak
solver correctness theorem, and not an `O(NT)` or `O(L + NT)` certificate
for a complete executable model checker.

The exact CI source commit, dependency revisions and axiom reports are recorded
in the run artifact and the M1-L0 checkpoint.
