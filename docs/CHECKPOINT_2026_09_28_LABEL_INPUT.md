# PATH2 dense label input and decision — 28 September 2026

## Reproducible state

- Repository: `david-arruga/ATL-LEAN-PATH2`, private.
- Development branch: `development/m1-verification`.
- Starting documentation head: `880df2ea42fb6291b5baf2e17855797b00f956a8`.
- Lean-checked source: `6d371aef1d63a319951e7bbcddad7ec4d61d7445`.
- Source tree: `b8cf5cff84aaf18fe38caa515fbd33d48c21d973`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency pins and verification gates unchanged.
- [Successful CI 36392124702](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36392124702), job `108830096162`.
- Artifact `path2-m1-l0-36392124702-1`, ID `10957505191`.
- GitHub-reported archive SHA-256: `b0eff2c8eca283726fb3e8a3d62b4ec5deda3bbe8932f6086b8670dcb09d93d1`.
- Package checkpoint 0.0.29; manuscript v0.02 unchanged.

The final documentation-only commit records this checked source. PR #1 remains
open, draft and unmerged. All 75 previous proof modules are byte-identical to
the starting head. Two new modules, aggregate imports and 24 extra selected
axiom reports comprise the source change. All 780 previous selections remain.

## Completed component

`DenseInputTable.Raw X n k` supplies a row-major list of exactly `n*k` cells.
`prepareTimed` reserves one array, traverses the list once and pushes each cell
in order. Its actual returned table is used by the direct row/column reader.
Theorems preserve the complete cell list, array size and every valid query.
Queries use the arithmetic index `s*k+p`, with a proved-valid array access and
no fallback value. The list reader `Raw.read` is a semantic specification,
not the callback executed after preparation.

`LabelInputDecision.runTimed` specializes cells to Bool and propositions to
`Fin k`. It prepares labels once, passes that returned table's reader to the
existing `InputDecision`, and charges preparation + decision + one wrapper.
`prices` installs the query's exact source charge `read+3` in the existing
support-evaluation price field. All other primitive prices are retained.
The generic earlier `InputDecision` theorems and algorithms are unchanged.

For a matrix representing `C.labeling`, both Boolean outcomes agree with ATL
satisfaction. `LabelInputDecision.correct_cost` and `unit_correct_cost` prove
correctness and cost of the same returned result. No extra arena, strategy,
rank or winning-region oracle is supplied.

## Counters and their scope

Let `L_labels=n*k`, `N=inputNodeCount f`, and `T=moveVolume C E`.

| Component | Counter/bound |
| --- | --- |
| Matrix preparation | `3+(reserveCell+push+3)*L_labels` |
| One prepared label query | `read+3` |
| Unit matrix preparation | `3+5*L_labels` |
| Unit query, including its wrapper | `4` |
| Existing pipeline with that query price | `801+52107*N*T` |
| Preparation + coded-input decision | `807+5*L_labels+52111*N*T` |

The old `803+52051*N*T` remains valid for the earlier supplied-callback entry.
The new bound charges more work and a different explicit callback price.
These are source counters with abstract array prices and the inherited unit
arithmetic/record model, not native runtime or allocation certificates.

The matrix size is part of a dense-input contract. This does not prove an
O(sparse-file-size) conversion to a dense matrix. The input shape and its
agreement with the mathematical CGS are proof contracts, not runtime input
validation. External names and arbitrary proposition/state types have not
been converted by this component.

## Verification and evidence

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **77 proof modules** build. Exactly **804 selected declarations**, including
24 new ones, pass the audit using only `propext`, `Classical.choice`, and
`Quot.sound`. The successful logs were reparsed against the exact inventory.
The retained [audit](evidence/label-input-ci/audit.json) records every selected
report, dependency evidence identifiers and any correction history.
No old statements, selections, pins or CI gates were weakened or removed.

The artifact archive digest is GitHub metadata, not independently recomputed;
the workflow retains artifacts for 14 days. The committed audit survives that
retention period. No local Lean installation was available; actual compilation
and axiom inspection ran in GitHub Actions.


## Compilation history

- Source `66f1b1ceec0f6dab23d954a2af3a175c9a395f4e`, CI `36390571000`: failure. Expose the local preparation result in its array/list proof; replace unavailable ring tactic with distributivity and the existing omega tactic. No statement or algorithm changes.
- Source `d733cc60260b5101834ab0f49bcb8ca00d888183`, CI `36391348525`: failure. DenseInputTable compiled. In the final numeric specialization, rewrite the proved constant/coefficient identities before unfolding the unit-price record. No statement, hypothesis, bound or algorithm changes.
- Source `6d371aef1d63a319951e7bbcddad7ec4d61d7445`, CI `36392124702`: success. All 77 proof modules build; all 804 selected declarations pass the permitted-axiom inspection. The statements, bounds, earlier modules and verification gates are unchanged.

## Remaining obligations and next step

The directed [input audit](INPUT_REPRESENTATION.md) identifies the remaining
external interfaces. `Listing.moves A s` still supplies complete move lists;
`CoalitionCode` and `CoalitionMoveCode` still have functional representations;
`C.tau` still supplies the transition callback. Their mathematical correctness
does not establish constant implementation cost.

Next implement an explicit finite representation for coalition/local/joint
move codes and transition access, preserving the existing semantic decoding.
An ordered finite-agent representation and mixed-radix profile indexing are
candidates; their concrete preparation and cost proofs are not yet checked.
Keep any dependence on agent count explicit until the fixed-agent contract is
applied. Construct/load the complete state and coalition listings as well.

Then combine the actual returned move/transition data, prepared labels and
`InputDecision`, with one defined total input-size measure `L`. Parsing,
external-name/dense conversion, malformed-input validation and backend
array/word realization remain open. Runtime strategy extraction and written
M1/manuscript reconciliation remain separate.

The flags `m1_complete`, `whole_execution_cost_certificate` and
`efficient_origin_construction_cost_checked` deliberately remain false.
Continue in the development branch; do not alter PATH1, either main branch,
the draft/unmerged PR state, or the academic manuscript without its own block.
