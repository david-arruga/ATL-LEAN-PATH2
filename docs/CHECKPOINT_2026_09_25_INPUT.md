# PATH2 counted input compilation and decision — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `e2e2eb5a9e525455252d126110c286e149b0f20d`.
- Lean-checked source: `ae5ca9d8e7512bda1684134b1b93c2414b99459e`.
- Source tree: `9ea637a9b7d1218837fdc7e37dfecdf2d02402dc`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36177797160](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36177797160), job `108212542228`.
- Artifact `path2-m1-l0-36177797160-1`, ID `10883077513`.
- GitHub-reported archive SHA-256: `fe016b1614c96e22b5e4dc1788910827cadb52d9c97b9bfd555a167eb2398192`.
- Package checkpoint 0.0.28; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 stays
open, draft and unmerged. All 73 preceding proof modules are unchanged. Two new
modules, their aggregate imports and 13 additional selected declarations in
the inspection/axiom inventory are the source changes.

## Counted coded-input compilation through the final Boolean

`Path2.InputCompiler.compileTimed` calls PATH1's `normalizeTimed` once and
`buildTimed` once on the returned normalized syntax. It packages that actual
store and root as the `Program` consumed by PATH2. The well-formedness argument
uses the inherited build theorem in a proof field; proof erasure does not run
a second build. The checked value is exactly `ATLExecutable.compileInput f`.

If `N = inputNodeCount f`, `S = syntaxSize (normalizeInput f false)` and
`R = temporalCount (normalizeInput f false)`, its source counter is exactly

```
N + 2*S + R + 1 <= 1 + 4*N.
```

The equality composes the inherited normalization and allocation counters.
The inequality uses `R <= S <= N`. The final unit is fixed setup/output work
in the inherited record-operation model. No transition table is emitted at
this stage; PATH2's existing counted array/support preparation consumes the
returned program later. Atom and coalition payloads are supplied values.

`Path2.InputDecision.runTimed` now accepts the coded formula `f`, the dense
finite CGS, its listing and its Boolean letter function. It calls the counted
compiler once, passes its actual returned program to `OriginPipeline.runTimed`
once, and sums both counters with one additional wrapper unit. Rewriting the
program to `compileInput f` occurs only in the proofs. Its exact equation is

```
input-decision counter = counted compiler + counted origin pipeline + 1.
```

Both Boolean outcomes agree with ATL satisfaction. The theorem
`InputDecision.unit_correct_cost` certifies the Boolean and bound for the same
returned result, under the existing complete no-duplicate Listing and correct
Boolean-label contract. The cost statements do not require label correctness.

For arbitrary existing primitive prices `c`, with `K(c)` and `D(c)` the
`OriginPipeline` constant and coefficient, the checked bounds are

```
cost <= K(c) + 2 + 4*N + D(c)*N*T
     <= K(c) + 2 + (D(c)+4)*N*T.
```

The second inequality uses the already proved `T >= 1`, obtained from the
nonempty CGS and nonempty local move sets. No additional model assumption is
introduced. At the established unit prices:

| Charged stages | Bound |
| --- | --- |
| Normalization and Program compilation | `1+4*N` |
| Game construction, solving and initial Boolean | `801+52047*N*T` |
| New input wrapper | `1` |
| Combined, retaining compiler term | `803+4*N+52047*N*T` |
| Combined, absorbing `N <= N*T` | `803+52051*N*T` |

Here `T = moveVolume C E` counts joint-move profiles over the listed states.
This closes source-operation accounting from an already represented coded
formula and the supplied explicit CGS interface through the final answer.
All 73 preceding PATH2 proof modules, their algorithms/counters, PATH1, the
dependency pins and verification gates remain unchanged. The existing
`OriginPipeline` counter still excludes compilation; the new outer entry
charges it explicitly instead of changing that older statement.

## Remaining obligations

Program compilation is now charged and its actual output is reused. The
remaining cost boundary concerns the supplied input representation and priced
primitives: parsing/encoding the formula's atoms and coalitions, constructing
or loading the complete Listing, Boolean label lookup, explicit transition
access, any dense-state conversion, and the array/word-operation backend.
An arbitrary mathematical function supplied as a CGS operation does not by
itself justify a constant implementation price.

The next concrete task is to audit these existing input interfaces, choose an
explicit finite representation and show which preprocessing is bounded by the
encoded input size `L` and which indexed access costs realize the current
prices. For a fixed number of agents, the cost of providing coalition and move
tables must be made explicit rather than hidden in `Listing.moves`.
Only then combine that preparation with `InputDecision` to claim the complete
`O(L+N*T)` input-cost contract. No claim of full native runtime certification
or independent manuscript audit is made at this checkpoint.

Executable winning-strategy extraction remains separate from the Boolean
decision. Full written M1 and reconciliation with the manuscript remain open;
manuscript v0.02 is unchanged. The solver bound continues to come from the
persistent work potential of the actual descending weak-game execution.


## Verification

- `ae5ca9d8e7512bda1684134b1b93c2414b99459e` / CI `36177797160`: success on the first source run. All 75 proof modules build; all 780 selected declarations pass the axiom audit, including all 13 new theorems. No CI corrections were needed.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **780 selected declarations**, including all **13 new theorems**, pass the
inspection within `propext`, `Classical.choice` and `Quot.sound`. All 767 earlier
selections are retained. The [audit](evidence/input-ci/audit.json) reparses the
successful inspection against the exact inventory. No proof holes, new axioms,
removed previous selections or weakened previous statements are added.
CI checks actual dependency revisions and the unchanged PATH1 manifest.

The archive digest is GitHub metadata, not an independently recomputed hash;
artifact retention is 14 days. Static checks are not Lean verification.

## Continuation contract

Use `InputDecision.correct_cost` for arbitrary existing primitive prices and
`InputDecision.unit_correct_cost` for the established unit convention. Use
`runTimed_cost` and `runTimed_cost_separated` to retain exact composition and
the compiler's separate `4*N` term when adding input preparation. The runtime
must consume the actual prepared data; an assumed cost on an unrelated
preprocessing expression would not account for preparing those inputs.

The flags `coded_input_compilation_counter_checked`, `compiled_program_reuse_checked`,
`coded_input_decision_counter_checked` and `coded_input_correctness_cost_checked`
are true. `whole_execution_cost_certificate`,
`efficient_origin_construction_cost_checked` and `m1_complete` remain false.
The remaining gap is input/representation and primitive implementation cost,
together with the written manuscript obligations.
