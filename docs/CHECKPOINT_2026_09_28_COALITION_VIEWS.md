# PATH2 retained coalition views and concrete-mask input — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `3ee6e66693e0cd5d08dbd45f7cff0b6a7bf64eea`.
- Lean-checked source: `e4137a6561efa10deee4cb404eb08e4df7f5eb00`.
- Source tree: `7a9c99ead08b52746596420dcb766dc1e39f869c`.
- [Successful CI 36425390109](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36425390109), job `108937970799`.
- Artifact `path2-m1-l0-36425390109-1`, ID `10971373741`.
- GitHub-reported archive SHA-256: `dfc7cb07690e5d89080ea6a6bd059a367ec7ba41a83f1a744a7045aff4db786c`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.35; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**93 preceding proof modules are byte-identical** to the starting head. Four
modules and **60 selected declarations** are added, retaining all 985 preceding
selections. There are now **97 proof modules and 1045 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
The successful selected inspection was reparsed against its exact inventory,
accepting only `propext`, `Classical.choice` and `Quot.sound`. The committed
[audit](evidence/coalition-views-ci/audit.json) retains all selected reports
and exact source/run identifiers. This does not audit every theorem in the
dependency closure. Compilation runs in GitHub Actions because no local Lean
executable is available. The artifact digest is metadata, not independently
recomputed; the committed audit persists beyond the 14-day artifact retention.

## Completed component

`CoalitionListViews` creates ordinary coalition-code and selected-move functions
from concrete masks/profiles. These functions return the inherited values,
not pairs containing counters. A view is one retained closure, capturing the
actual tuple; no coordinate is read during its creation. Its instrumented
body separately proves the returned coordinate and evaluation counter.
A selected-move view evaluates in `5+3*i.val` source units, and a coalition
bit view in `4+3*i.val`. Mapping a supplied list actually creates each closure
and list cell once, costing exactly `1+4*length`. The resulting list equals
the inherited representation-equivalence map, with no semantic map executed
again at query time.

The radix-coordinate function is specification/type data. The counted runtime
getter traverses the captured tuple; it does not evaluate an arbitrary radix
function or `C.num_moves`. Cast/naturality lemmas connect these views to the
existing CGS coalition-move equivalence. Equality of semantic functions alone
is not used to assert a cost for an arbitrary extensionally equal implementation.
The evaluation counters describe these implemented view bodies.

`CoalitionViewCache.prepareTimed` extends an actual concrete `CoalitionCache`.
It enumerates binary masks, creates and retains their ordinary code-function
list, queries the supplied concrete cache for each mask, and builds views of
the actual returned move list. The original concrete cache remains retained.
The view rows are stored in an array in the proved descending mask order.
Preparation includes mask enumeration, all original-cache reads, closure/list
construction, array reservation and pushes. No move profile is re-enumerated
while extending the source cache. The array size uses the source cache's
stored size; it does not recompute an exponent at runtime.

A view-cache query reads its actual stored functional list by the direct binary
mask key and reverse index. The result is complete, duplicate-free and has the
exact masked-volume length. It performs no mapping, copying of list elements,
length calculation or move generation. Subsequent consumer traversal and view
evaluation remain separate costs. Its retained coalition-code list is also
complete and duplicate-free.

`CoalitionViewDirectory` prepares these caches from the actual state-ordered
raw rows. For each row, it constructs one concrete cache and extends that
actual returned cache once. Both concrete and ordinary functional lists remain
available. Binary-mask enumeration and code-view lists are repeated per state
in this version; their work is included in the bound. The outer directory
preserves input shape order. State/mask access uses two array reads and returns
the stored move-function list. Access to a state's retained coalition-code list
uses one state-array read.

The CGS wrapper returns exactly the inherited `CoalitionMoveCode` list, rather
than merely a concrete list with a semantic map stated about it. The list equals
the preceding `cgsMoves` specification, is complete and duplicate-free, and has
exactly `coalitionMoveCount` entries. Shape/type casts erase. Aggregate preparation
is bounded against the existing exact `T=moveVolume` correspondence, and the
prepare/query theorem relates correctness and cost of the same returned result.

`MaskInput` accepts `Input P (Mask a)`. It walks the actual input syntax once,
creating an ordinary coalition-code view at each strategic occurrence and
preserving all propositional constructors and their order. A reference mapping
using `maskCode` occurs only in proofs. With `N` input nodes and `M` strategic
occurrences, the actual conversion costs exactly `N+2*M<=3*N` and preserves
node count and ATL meaning. Already supplied concrete masks are retained;
external parsing/encoding and mask construction are not included in this
conversion counter. There is no arbitrary functional coalition reader at this
new formula boundary.

`MaskInput.runTimed` passes that actual converted input to the existing
`InputDecision.runTimed`, once. It proves the correct ATL Boolean and combines
both returned counters. Its arbitrary-price bound is
`OriginPipeline.constant c + 3 + (OriginPipeline.coefficient c+7)*N*T`.
The inherited supplied-interface unit convention gives `804+52054*N*T`.
This is a real formula-entry composition, but the CGS listing, transition and
other primitive interfaces used inside that decision are still supplied.
The new view directory is not yet installed in those origin consumers, and the
new mask/view evaluation prices are not silently substituted into unitPrices.

## Counters and scope

Let `a` be agent count, `n` state count, `D_s` a full joint-move count,
`B=2^a`, `T=sum_s D_s`, and `K=multiply+add+4`. All are abstract source
counters with explicitly priced primitives, not native/bit/heap certificates.

| Operation | Checked exact counter or upper bound |
| --- | --- |
| Create one ordinary retained function view | `1` |
| Evaluate an ordinary coalition-bit view at coordinate i | `4+3*i.val` |
| Evaluate an ordinary selected-move view at selected coordinate i | `5+3*i.val` |
| Build ordinary views for a supplied list of length q | `1+4*q` |
| Extend one concrete state cache with all retained views, unit bound | `11+7*a+(30+12*a)*B*D_s` |
| Prepare all concrete caches and ordinary views, unit bound | `3+(28+17*a)*n+(51+32*a)*B*T <= 3+C(a)*T` |
| Agent coefficient for the preceding bound | `C(a)=28+17*a+(51+32*a)*2^a` |
| Query one stored move-view list from a state cache | `4+K*a+2*subtract+read`; unit `7+6*a` |
| Global state/mask query | `7+K*a+2*subtract+2*read`; unit `11+6*a` |
| CGS-facing ordinary move-function-list query | `8+K*a+2*subtract+2*read`; unit `12+6*a` |
| Retrieve a retained coalition-code list from the directory | `read+3`; unit `4` |
| Prepare once and return actual CGS-facing stored list | `<=16+C(a)*T+6*a` |
| Convert concrete-mask formula to ordinary code views | `N+2*M<=3*N` |
| Converted formula through existing supplied-interface decision, unit convention | `<=804+52054*N*T` |

The directory coefficient is constant only under the established fixed-agent
contract. Storage statements count list entries, not native bytes or peak heap.
The original immutable tuples remain retained and are shared by their views.
The runtime preparation does not traverse the proof-only cost sums or semantic
list specifications. General backend realization is still an open obligation.

## Next step and remaining obligations

The next integration point is the origin consumer boundary. Construct a concrete
runtime operation interface for `PreparedOrigin.choiceTimed` and
`OriginEdgeTargets.remainingTimed` that carries concrete mask identity and actual
movement backing through the operations. Install the retained directory lookups
and the checked `CoalitionTransition` operation as actual calls, preserving their
returned data and counters. Support emission/complement operations must retain
or recover concrete masks with a counted implementation. Complete the necessary
state listing and formula/atom/support equality and membership operations.

Do not define `Listing.moves A s` for an arbitrary functional `A` by silently
calling unpriced `packMask A`; the total inherited Listing type permits such
functions, while the new bounded lookup takes a concrete mask. Likewise, do not
infer implementation cost merely from extensional function equality, nor just
increase an old price constant while leaving the semantic callback executed.
The concrete-mask formula entry gives a controlled initial source of coalition
views; emitted complements and payloads must preserve this provenance through
the remaining consumer integration.

The existing generic and dense-label decision entries remain unchanged. The new
mask-input entry still requires an explicit complete `Listing C`, Boolean labels
and the existing supplied-interface primitive price contract. Its unit bound is
not a certificate that those abstract prices are realized by the newly prepared
model directories. `mask_formula_input_integrated` is true for the new formula
conversion entry; `coalition_input_pipeline_integrated` and
`transition_input_pipeline_integrated` remain false for model-data consumers.

Full input parsing/validation, external name conversion, backend price realization,
runtime strategy extraction and manuscript reconciliation remain open as applicable.
The complete `O(L+N*T)` execution certificate is not claimed. PATH1, both main
branches, Lean/mathlib pins, verifier/workflow, manuscript v0.02 and the Python
model checker remain unchanged. The 12 Python tests cover evidence helpers only.
PR #1 stays draft/unmerged. `m1_complete`, `whole_execution_cost_certificate` and
`efficient_origin_construction_cost_checked` remain false.

## Compilation history

- `ff4a6a507ed626bc63093c6953402103ad02622b`, CI `36423158094`: failure. Disambiguate CoalitionProfile.shape from JointProfile.shape in dependent cast families and instantiate the view-value cast explicitly. Normalize unit-price expressions consistently in the row bound. Definitions, counters and all 60 intended selected statements are retained.
- `e0d98b7dcf80feadeedfe47819a66554027c7974`, CI `36424242890`: failure. CoalitionListViews and MaskInput compile, including the actual formula-to-decision entry. Cache proof repairs: explicitly instantiate row cost; compose the actual filled-array equality without rewriting its input; expose reflexive list cast as map id; supply the dependent coordinate-equality proof explicitly. Implementations, counters and all 60 selected statements unchanged.
- `e4137a6561efa10deee4cb404eb08e4df7f5eb00`, CI `36425390109`: success. All 97 proof modules compile and all 1045 selected declarations pass. All 93 prior proof modules and 985 prior selections retained; fixes only repair new proofs, without changing implementations, counters or selected statements.
