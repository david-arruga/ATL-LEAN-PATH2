# PATH2 combined construction and decision — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `f6d10b5c0f5d2845f17efc6eb1392feea00411fd`.
- Lean-checked source: `2b5cfd485b9abbd6931ce00ac07b6fb55907299e`.
- Source tree: `4f9fd99e027c8dea96c23646739b988bc32eb9af`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36176146555](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36176146555), job `108207109596`.
- Artifact `path2-m1-l0-36176146555-1`, ID `10881839443`.
- GitHub-reported archive SHA-256: `2458bc5823fd3078a05fc77501e5d61d6cf248f15d7054b7fe6d5176e091aacb`.
- Package checkpoint 0.0.27; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 stays
open, draft and unmerged. All 72 preceding proof modules are unchanged. The
source changes are one new `OriginPipeline` module, its aggregate import and
16 additional selected declarations in the inspection/axiom inventory.

## Combined construction and Boolean decision

`Path2.OriginPipeline.runTimed` is one executable entry on a supplied `Program`,
dense finite CGS listing and Boolean letter function. It calls
`OriginSolverData.prepareTimed` once, retains the returned bundle, passes it to
`OriginDecision.runTimed` once and returns the Boolean with a combined counter.
Its exact cost equation is

```
pipeline counter = actual construction counter + actual decision counter + 1.
```

The additional unit is the fixed wrapper charge. The two calls share the same
constructed bundle. Proof statements may repeat its expression, but the body
contains one let-bound construction. No new graph construction, winner oracle,
strategy extraction or change to the previous algorithms is introduced.

`compiled_runTimed_true_iff_models` and `compiled_runTimed_false_iff_not_models`
prove both Boolean outcomes agree with ATL satisfaction for `p = compileInput f`.
The complete no-duplicate `Listing` and the agreement of `letter` with the CGS
labeling are explicit inputs. The cost theorem itself does not need `hletter`.

A `Prices` record collects the existing primitive-price contracts without
replacing the metadata read wrapper prices. The named construction and decision
constants and coefficients yield, for every such price record `c`,

```
result.cost <= constant(c) + coefficient(c)*N*T,
constant(c) = constructionConstant(c) + decisionConstant(c) + 1,
coefficient(c) = constructionCoefficient(c) + decisionCoefficient(c).
```

Thus the bound is linear in `N*T` for fixed primitive prices. `unitPrices`
instantiates every base price by 1 and retains the already counted accessor
overheads. Six checked numerical identities give the following constants:

| Part | Constant | Coefficient of `N*T` |
| --- | ---: | ---: |
| Complete game and predecessor construction | 405 | 35241 |
| Labelled solving and initial Boolean | 395 | 16806 |
| Combined wrapper | 1 | 0 |
| Combined execution | 801 | 52047 |

`compiled_unit_correct_cost` relates both components of the **same result**:
the Boolean is true iff the ATL input holds, and its combined source counter
is at most **`801+52047*N*T`**. This is a conservative bound, not an exact
operation count or an optimal multiplicative constant. All 72 earlier proof
modules and their algorithms/counters remain unchanged.

`N` is `inputNodeCount f`; `T` is `moveVolume C E`, the sum of joint-move profile
counts across listed states. The argument `compileInput f` is already supplied
to this execution. Its evaluation is not charged by `OriginPipeline.runTimed`.
Likewise, producing the listing/letter data, dense-state conversion and backend
implementations of the priced primitives are outside this counter. The theorem
is not yet a complete input-to-answer machine-runtime certificate.

## Remaining obligations

The combined construction/decision counter is now closed. Next, connect an
actual counted compiler returning the `Program` consumed by `OriginPipeline`
and charge that computation once. PATH1 already proves `normalizeTimed` and
`buildTimed` values/costs. Its `compileTimed` returns a root and symbolic table,
not the `Program` consumed here, so directly adding its cost to a fresh call
to `compileInput` would not establish sharing or account for that second call.
Use the existing normalization/build phases to retain their actual program
result and prove its equality to `compileInput f`.

The explicit CGS listing/label representation, any dense conversion and the
backend primitive-price contract still need a complete cost account. Executable
strategy extraction remains separate from Boolean decision. Full written M1,
reconciliation with the reduced manuscript presentation and the whole-execution
`O(L+NT)` certificate remain open. Manuscript v0.02 is unchanged. The bound
continues to use the persistent weak-game work potential, not a generic Büchi
number-of-rounds argument.


## Verification

- `2b5cfd485b9abbd6931ce00ac07b6fb55907299e` / CI `36176146555`: success on the first source run. All 73 proof modules build; all 767 selected declarations pass the axiom audit, including all 16 new theorems. No corrections were needed.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **767 selected declarations**, including all **16 new theorems**, pass the
inspection within `propext`, `Classical.choice` and `Quot.sound`. All 751 earlier
selections are retained. The [audit](evidence/pipeline-ci/audit.json) reparses
the successful inspection against the exact inventory. No proof holes, new
axioms, removed previous selections or weakened previous statements are added.
CI checks the actual dependency revisions and unchanged PATH1 manifest.

The archive digest is GitHub metadata, not an independently recomputed hash;
artifact retention is 14 days. Static checks are not Lean verification.

## Continuation contract

Use `OriginPipeline.compiled_correct_cost` for arbitrary primitive prices and
`OriginPipeline.compiled_unit_correct_cost` for the explicit unit convention.
Use `runTimed_cost` to preserve the exact summed accounting when adding the
compiler. The runtime body must reuse the actual counted compiler result;
proving an equality of outputs does not pay for an additional computation.

The flags `combined_construction_decision_checked`,
`combined_construction_decision_counter_checked` and
`combined_correctness_cost_checked` are true. `whole_execution_cost_certificate`,
`efficient_origin_construction_cost_checked` and `m1_complete` remain false.
The combined source counter is closed, while complete input preparation,
backend cost realization and manuscript obligations remain open.
