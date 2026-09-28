# PATH2 counted coalition adapters — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `b70b189fb9264ec9e164fd66ae720b79e2063bf0`.
- Lean-checked source: `5e04f30692494d1d2e30bac1aab3981d2a60381d`.
- Source tree: `4457f50c29cd76330902a99404fa281b8ee16868`.
- [Successful CI 36419351217](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36419351217), job `108918056587`.
- Artifact `path2-m1-l0-36419351217-1`, ID `10968573375`.
- GitHub-reported archive SHA-256: `2d31908a1aee939c85b98082dafb2d388f122fe4f622d0318fd8a30491c92f2e`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.34; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**89 preceding proof modules are byte-identical** to the starting head. Four
modules and **33 selected declarations** are added, retaining all 952 preceding
selections. There are now **93 proof modules and 985 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
The successful selected inspection was reparsed against its exact inventory,
accepting only `propext`, `Classical.choice` and `Quot.sound`. The committed
[audit](evidence/coalition-adapters-ci/audit.json) retains all selected reports
and exact source/run identifiers. This does not audit every theorem in the
dependency closure. Compilation runs in GitHub Actions because no local Lean
executable is available. The artifact digest is metadata, not independently
recomputed; the committed audit persists beyond the 14-day artifact retention.

## Completed component

`ProfileAdapters` implements coordinate access on the actual nested tuple and
proves equality with the existing functional `unpack` view. Access follows the
tuple spine; coordinate `i` costs exactly `2+3*i.val`. A retained timed-reader
closure costs one source construction unit. Evaluating that closure incurs the
separately proved access cost; closure construction does not include evaluation.

Packing accepts a reader returning a value and its counter. It uses every actual
returned digit, accumulates every reader counter, and charges the successor-index
adapter at every application through each recursive tail closure. A bound on an
arbitrary input reader is an explicit hypothesis, never inferred from its type.
For a reader bounded by `b`, packing costs at most `1+(b+5)*a+a*a`. Round-tripping
a concrete tuple through its own counted view returns that very tuple and has
packing cost at most `1+7*a+4*a*a` (add one for creating the view first).

`MaskAdapters` exposes counted mask readers and packing, constructs the concrete
complement once by walking its tuple, and proves exact agreement with inherited
`flipCoal` and involution. Its equality operation actually computes both direct
binary keys and compares them, with an explicit natural-number equality price.
It neither compares arbitrary functions nor constructs binary radices at query
time. Bool/digit conversion and fixed record/control work use source units.

`CoalitionAdapters` constructs counted selected-move views of actual masked
profiles. Its evaluation follows the tuple spine to the selected coordinate;
shape casts and membership certificates erase. The returned digit equals the
existing `moveEquiv` / `cgsMoveEquiv` value. Inactive coordinates are never read
by a selected-move query. A merge reader first reads the concrete mask, then
reads exactly the selected coalition or complement tuple. The packing operation
consumes those returned values and all returned counters. It is proved equal
to the inherited functional `mergeMoveCodes` / `combineCodes` semantics.

This deliberately general bridge has a quadratic bound in agent count: repeated
coordinate lookup and the recursive input-reader adapters are charged. It is
constant under the fixed-agent contract, but no linear-in-agents claim is made.
The mask argument of a selected view and the radix function are used only in
its dependent typing/correspondence; runtime coordinate access uses the actual
stored tuple and index. The complement in a move's type is proof-level; concrete
complement construction is the separate counted `flipTimed` operation, which a
future list-query consumer must actually call and charge.

`CoalitionTransition` combines actual concrete coalition/complement profiles and
passes the actual returned joint tuple to the prepared transition directory.
Its semantic and counter theorems concern the same returned state. This closes
the previously unpriced combination step for this concrete response operation.
No supplied semantic transition callback is executed by this operation. The CGS
and representation certificate establish correspondence with the unchanged
semantics. Existing origin and decision consumers are not yet rewired to it.

## Counters and scope

Let `a` be agent count, `i` a dense coordinate, `b` a bound on a supplied timed
reader, and `K=multiply+add+4`. All bounds are abstract source counters with
explicitly priced arithmetic/array primitives; they do not certify native time,
bit complexity, native closure allocation, or peak heap use.

| Operation | Checked exact counter or upper bound |
| --- | --- |
| Read one joint-profile coordinate | `2+3*i.val` |
| Construct retained timed profile/mask/selected view | `1`; evaluation charged separately |
| Pack a timed profile reader bounded by `b` | `<=1+(b+5)*a+a*a` |
| Read one concrete mask bit | `3+3*i.val` |
| Pack a timed mask reader bounded by `b` | `<=2+(b+7)*a+a*a` |
| Construct the concrete complement | `1+5*a` |
| Compare concrete masks | `4+2*K*a+equal` |
| Read one selected-move coordinate | `4+3*i.val` |
| Read one merged coordinate | `10+6*i.val` |
| Construct the combined joint tuple | `<=2+15*a+7*a*a` |
| Combined tuple plus prepared transition query | `<=10+(multiply+add+19)*a+7*a*a+2*read` |
| Same response operation at unit prices | `<=12+21*a+7*a*a` |

The response bound starts with both concrete move tuples and a prepared transition
directory. It excludes obtaining their lists, constructing their mask complement,
preparing the directories, and iterating through responses. Those operations
have separate checked counters where already implemented. No cost for converting
an arbitrary external functional mask is asserted without a reader-cost contract.
The retained views in this checkpoint are instrumented functions returning both
value and counter; they are not installed as the legacy `Listing` callbacks.

## Next step and remaining obligations

Prepare the inherited coalition and move-list views from the actual cached lists,
including list traversal and closure construction, and retain the evaluation
contracts proved here. Resolve concrete mask identity at the inherited functional
`CoalitionCode` boundary; arbitrary extensional functions must not acquire a free
packing or equality implementation. Formula coalition inputs need an explicit
concrete-mask representation or an explicit timed-reader contract.

Then install the actual prepared coalition/transition/label operations in the
origin construction consumed by `InputDecision`, preserving actual returned values
and proved costs. `PreparedOrigin.choiceTimed` still consumes inherited `E.moves`;
`OriginEdgeTargets.remainingTimed` still consumes inherited `E.moves`, `flipCoal`,
`combineCodes` and `C.tau`. The new combined operation is an available replacement,
not a rewrite of those callers. Merely raising their price constants would not
establish execution of the concrete backend.

Payload membership/equality, support/atom equality, full listing construction,
formula mask conversion, input parsing/validation, external identifier conversion,
backend price realization, runtime strategy extraction and manuscript reconciliation
remain open as applicable. The complete `O(L+N*T)` execution certificate is not
claimed. The fixed-agent contract remains essential for all agent factors.

PATH1, both main branches, Lean/mathlib pins, verifier/workflow, manuscript v0.02
and the Python model checker remain unchanged. The 12 Python tests exercise
evidence helpers only. PR #1 stays draft/unmerged. `m1_complete`,
`whole_execution_cost_certificate`, `efficient_origin_construction_cost_checked`,
`transition_input_pipeline_integrated` and `coalition_input_pipeline_integrated`
remain false.

## Compilation history

- `29c52777c624ba7f0a5daeb97ece0bf56cca2e88`, CI `36415533440`: failure. Proof-only repair: use the explicitly instantiated dependent coordinate-access induction equality, and generalize the input-reader bound in the packing induction. Algorithms, counters, hypotheses and all 33 selected theorem statements unchanged.
- `766ae7a3ae967cd13fd871d33f4679b6b19f2630`, CI `36416368225`: failure. ProfileAdapters compiles. Proof-only mask repairs: explicitly instantiate coordinate value/cost and complement induction equalities across the binary-mask type alias, and normalize the packing-bound polynomial before omega. No algorithm, counter, hypothesis or selected statement changed.
- `b0c36f4ce972294aff91c3016a5b2ea39f5a9b78`, CI `36417430291`: failure. ProfileAdapters and MaskAdapters compile. Proof-only repairs for the complement branch: transport the computed-bit disequality explicitly, simplify both Boolean branches including let bindings, and normalize the unit-price response bound. Algorithms, counters, hypotheses and all selected statements retained.
- `daf098e6370c13582eb64768395884b4f6a1f1d0`, CI `36418376240`: failure. Only the merged-coordinate cost proof fails in CoalitionAdapters: fully simplify the residual false=true dependent branch before arithmetic. Also normalize unitPrices consistently in the response-bound hypothesis and goal. All implementations, counters and selected statements unchanged.
- `5e04f30692494d1d2e30bac1aab3981d2a60381d`, CI `36419351217`: success. All 93 proof modules build and all 985 selected declarations pass the unchanged allowed-axiom gate. All 89 preceding proof modules and 952 earlier selections retained. Repairs are proof-only; the algorithms, counters and 33 selected theorem statements are unchanged.
