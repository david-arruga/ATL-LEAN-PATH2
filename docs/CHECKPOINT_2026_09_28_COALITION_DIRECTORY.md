# PATH2 global coalition cache — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `2fe0540b1653cc597e444fa856c01fc39cd7c80e`.
- Lean-checked source: `7e67ddec6b5bdcc3d73d10cb3f8674f54ee62d2f`.
- Source tree: `6410361e650410980403a7008e5a66e027735c3c`.
- [Successful CI 36408546654](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36408546654), job `108882976022`.
- Artifact `path2-m1-l0-36408546654-1`, ID `10964001404`.
- GitHub-reported archive SHA-256: `f913689f715ae5c4a955248315f5e203f8783f49be74059f2ff6b34d603edbd8`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.33; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**85 preceding proof modules are byte-identical** to the starting head. The
source delta adds four modules, their imports and **40 selected reports**,
retaining all 912 preceding selections. There are now **89 proof modules and
952 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Successful inspection logs were reparsed against the exact selected inventory,
accepting only `propext`, `Classical.choice`, and `Quot.sound`. The committed
[audit](evidence/coalition-directory-ci/audit.json) preserves every selected
report and source/run identifiers. This is a selected audit, not every theorem
in the dependency closure. Compilation ran in GitHub Actions because no local
Lean executable was available. The artifact digest is metadata, not independently
recomputed; artifacts have 14-day retention, while the committed audit persists.

## Completed component

`CoalitionIndex` proves the exact descending order of the counted mixed-radix
enumerator. In a list of length `k`, position `j` has encoded value `k-1-j`.
This applies to the actual generated binary mask list, not to a separately
supplied enumeration. `maskKeyTimed` reads the nested binary digits directly
and computes the usual least-significant-first key. It agrees with the previous
mixed-radix encoding. It does not construct a binary radix tuple or evaluate an
exponent at query time. `capacityTimed` computes and charges `2^a` separately
when preparing each row cache.

`CoalitionCache.prepareTimed` calls the checked concrete generator once for a
supplied radix tuple, reserves an array using the actual computed capacity, and
pushes every returned mask/list entry. The invariant preserves the entire list,
including order and all generated move lists. Its size is exactly `2^a`.
A query calculates the mask key, reverses it using the stored array size, and
performs one bounded array read. The retrieved entry has exactly the requested
mask and exactly its generated move list. It returns that stored list without
search, regeneration, mapping, copying its elements or computing its length.
The casts that reconcile dependent mask types are proof-only and erase.

`CoalitionDirectory.prepareTimed` traverses the actual state-ordered raw input
rows. Each descriptor retains the actual row shape and its returned coalition
cache. The outer array has exactly `n` descriptors and preserves the input shape
order. A query reads one descriptor by its dense state index and queries that
actual descriptor's cache. It performs two array reads in total. There is no
runtime use of `Raw.row`, semantic `C.num_moves`, a list search or the work-sum
specification. Shape casts are erased. Binary mask generation/capacity is repeated
once per state in this implementation, and all of that work is included.

The global query returns exactly the complete duplicate-free concrete move list
for that state and mask, with exact masked-volume length. The prepare/query
wrapper prepares once and queries the actual returned table; its correctness
and counter statements concern the same result.

`CoalitionDirectoryCGS` uses the existing proof-only transition representation
contract. It obtains positivity from the unchanged CGS, substitutes the already
checked equality between raw cell mass and `moveVolume`, and proves the global
preparation bound using `n<=T`. The concrete CGS-facing query has exactly
`coalitionMoveCount C (maskCode mask) s` entries. Mapping its representation
equivalence is exactly the inherited complete duplicate-free `cgsMoves` list.
This map is a semantic theorem, not part of the counted runtime query.

## Counters and scope

Let `a` be agent count, `n` state count, `D_s` the full joint radix product of a
state, and `T=sum_s D_s`. Under the representation contract, `T=moveVolume C E`
for every complete no-duplicate supplied state `Listing E`.
Write `K=multiply+add+4`, `B=2^a` and
`C(a)=17+10*a+(21+20*a)*2^a`.
Subtraction has an explicit price `subtract`; array reservation, push and read
retain the existing prices. Fixed control/record units follow the source model.

| Operation | Checked exact counter or bound |
| --- | --- |
| Compute one mask-array capacity | `1+(multiply+2)*a` |
| Encode one concrete binary mask | `1+K*a` |
| Prepare one state cache, arbitrary prices | previous actual `allTimed` counter `+4+(multiply+2)*a+(reserveCell+push+3)*B` |
| Prepare one state cache, unit bound | `11+10*a+(21+20*a)*B*D_s` |
| Read a stored list from one state cache | `4+K*a+2*subtract+read`; unit `7+6*a` |
| Global preparation, arbitrary prices | `3+(reserveCell+push+4)*n+sum_s cachePreparationCost(s)` |
| Global preparation, unit bound | `3+(17+10*a)*n+(21+20*a)*B*T <= 3+C(a)*T` |
| Global state/mask query | `7+K*a+2*subtract+2*read`; unit `11+6*a` |
| CGS-facing concrete query, including shape-cast wrapper | `8+K*a+2*subtract+2*read`; unit `12+6*a` |
| Prepare and CGS query, actual same result, unit bound | `16+C(a)*T+6*a` |

The sums in the cost statements are specifications, not additional runtime
traversals. The implementation accumulates counters from its actual recursive
calls. Query bounds do not depend on state count or stored-list length. The
returned value is a retained immutable list; traversal by a later consumer is
separate work. These are source counters with explicitly priced primitives,
not native timings, bit-complexity, allocation or peak-memory certificates.
`C(a)` is a constant only under the established fixed-agent contract.

The generator receives the concrete radix tuples already present in input rows.
The CGS is used for mathematical correspondence, not to supply an unpriced
runtime `num_moves` callback. No cost of parsing or constructing these raw tuples
from arbitrary external identifiers/functions is asserted.

`queryTimed_semantic` maps concrete profiles to inherited functional coalition
codes only in its statement. The runtime query returns concrete tuples. Creating
and evaluating functional adapters, packing input masks, complement formation
and combining coalition/complement profiles remain unpriced at the legacy
consumer boundary. No such map is silently included in the constant lookup cost.
The existing `Listing`, `InputDecision` and `LabelInputDecision` consumers are
unchanged; their previously checked bounds retain their supplied-interface scope.

## Next step and remaining obligations

Implement counted runtime adapters for concrete masks and move tuples, including
complement formation and coalition/complement combination. Prepare the inherited
listing interface from the actual stored data, accounting for any maps and closure
construction/evaluation. Then connect the actual coalition, transition and label
directories to `InputDecision` and install the proved primitive prices. Retain
actual returned values through that composition; do not just add preparation costs
while leaving arbitrary unpriced runtime callbacks in place.

Concrete continuation points: `PreparedOrigin.choiceTimed` consumes `E.moves`
and its `moves`/`support.flip` prices; `OriginEdgeTargets.remainingTimed` consumes
`E.moves`, `flipCoal`, `combineCodes` and `C.tau` with `moves`, `flip`, `combine`
and `transition` prices. The corresponding nested fields are assembled in
`OriginPipeline.Prices`. Payload membership/equality and support/atom equality
prices, including `CanonicalConstruction.Prices.supportEq`/`atomEq`, must also
match the chosen concrete mask representation. These consumers
have not been rewritten by this checkpoint.

Full input parsing/validation, external identifier conversion, backend price
realization, runtime strategy extraction and manuscript reconciliation remain
open. The final `O(L+NT)` execution certificate is not claimed (`L`: complete
encoded input size; `N`: coded formula size). Existing selected semantic and
solver results remain unchanged.

PATH1, both main branches, Lean/mathlib pins, workflow/verifier gates, manuscript
v0.02 and the Python model checker remain unchanged. The 12 Python tests exercise
evidence helpers only. PR #1 remains draft/unmerged. `m1_complete`,
`whole_execution_cost_certificate`, `efficient_origin_construction_cost_checked`,
`transition_input_pipeline_integrated` and `coalition_input_pipeline_integrated`
remain false.

## Compilation history

- `b4cae6c20146c47bbff08693d304c41dff4d869d`, CI `36406650678`: failure. Expose the head binary-digit bound as val<2 before omega; the binary radix projection was opaque to arithmetic normalization. This is a proof-only elaboration repair; no generator, index, counter, hypothesis or theorem statement is changed.
- `8f3cb1b94fe2837281b5d0ef194b5f9f2a9a1375`, CI `36407574813`: failure. CoalitionIndex, CoalitionCache and CoalitionDirectory compile, as do the other CGS statements. Supply the existing representation certificate explicitly in the final prepare/query value proof; it cannot be inferred from a proof-erased result. This is a proof-only repair; all algorithms, counters and 40 selected statements are unchanged.
- `7e67ddec6b5bdcc3d73d10cb3f8674f54ee62d2f`, CI `36408546654`: success. All 89 proof modules build and all 952 selected reports pass the unchanged allowed-axiom gate. All 85 preceding proof modules and 912 earlier selections are retained. Both repairs are proof elaboration changes; all new algorithms, counters and 40 selected theorem statements are retained.
