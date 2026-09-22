# M1-L0 source statements and evidence boundary

At repository bootstrap all 26 selected declarations remain **CANDIDATE_UNCOMPILED**. These are the unchanged v0.02 source candidates, not a new mathematical claim. The presence of complete proof bodies is not evidence of successful elaboration.

| Module | Selected declarations | Source content |
|---|---:|---|
| `Path2.Sequences` | 4 | Monotone sequences, eventual constancy/evenness, cofinal bounded-past transfer |
| `Path2.Colouring` | 6 | Rejection bit, priority range/parity/monotonicity/cap shift and general recolouring |
| `Path2.CompilerRank` | 10 | Written measure, polarity invariance, target descent, candidate bounds and finite-transition transport |
| `Path2.CompilerColouring` | 6 | Buchi flag consistency, ranked target steps and priorities for actual compiler transitions |

`Lean/Verification/M1.lean` and `EXPECTED_AXIOMS.json` select exactly these 26 reports. A successful future run must identify its exact source commit and used dependency revisions. The full helper rejects missing or duplicate reports and any axiom outside `propext`, `Classical.choice`, `Quot.sound`.

## Limits that survive a successful M1-L0 check

`finite_target_descent` concerns labels of indices of the inherited `finiteAutomaton`; it does not identify duplicate indices. `compiled_target_priority_nondecreasing` concerns automaton targets, not every edge of an instantiated origin-tagged arena. `inputSize` currently refers to `ATLForm`; the final coded `ATLExecutable.Input` and occurrence `Program` require their own transport.

`playwise_recolouring` is general and has explicit rank and round-witness premises. The actual arena must be constructed and proved to satisfy them. `OriginTag` has no supports, strategic choices or ownership fields. `EventuallyEven` is linked to the objective only under the bounded-monotone contract. A priority-range theorem is not an execution-cost theorem.

## Evidence interpretation

The source package v0.02 recorded a local environment failure before Lean. That history is not replaced by a green static check. Repository CI separates static validation, private-dependency access, toolchain setup, build and axiom inspection. Its artifact contains the recorded outcome; a missing credential or failed setup leaves `lean_checked=false`. No M1 completion, solver correctness or O(NT) execution certificate is inferred from infrastructure setup.
