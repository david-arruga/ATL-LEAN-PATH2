# Input representation boundary

Current checked implementation: checkpoint 0.0.45; contract audit: 0.0.46.
See [the consolidated main result](MAIN_RESULT.md) for the compiler/decision
quantifiers and the source-cost boundary. The sections after the current interface table
are historical component records; their old open integration items are closed
where stated here. The academic manuscript and old supplied-interface entry are
unchanged. The concrete typed-input source composition is now checked.

## Interfaces actually consumed by ConcreteInputDecision

| Input/interface | Actual execution | Remaining external obligation |
| --- | --- | --- |
| `Input (Fin k) (Mask a)` | Normalize and compile once; retain masks throughout construction | Parsing and external symbol/coalition encoding |
| State-ordered concrete transition rows | Build arrays and retained coalition caches once; use actual tuple combination and indexed transition queries | Supply dense identifiers and valid row shapes with semantic agreement |
| Dense Boolean cell list | Build one array; actual query price is `inputLabels.read+3` | Supply dense state/proposition indices and labeling agreement |
| `referenceListing` and payload erasure | Proof specifications only; never supplied runtime callbacks | No runtime Listing integration remains necessary for this concrete entry |
| Concrete constructor/solver | Produce graph, rank/cap, metadata, predecessors, labels and initial answer internally | No external arena, strategy or winner supplied |
| Primitive arrays and Nat operations | Explicit source prices, with unit convention for model preparation | Backend allocation/COW and word/bit-cost realization |

N counts coded formula nodes, T counts all supplied explicit joint-transition
cells and L counts the supplied dense Boolean cells. The checked source bound is
C0(a,c)+Cl(c)*L+C1(a,c)*N*T, uniformly O(L+N*T) for fixed agents/prices. It is not
a byte/bit-encoding bound, a compact-transition-model bound or a measured runtime.

The historical supplied-interface pipeline keeps its original contract. The new
concrete input entry builds the data consumed by its own constructor and solver.

### Historical coalition sizing argument (written at 0.0.28)

For `a` agents and positive local move counts `d_i(s)`, let
`D_s = product_i d_i(s)`. A complete enumeration for one coalition has
`product_{i in A} d_i(s)` entries. Summing over all coalitions gives

```
sum_A product_{i in A} d_i(s) = product_i (1+d_i(s)) <= 2^a * D_s.
```

The equality follows by expanding the product and choosing either `1` or
`d_i(s)` at each factor; positivity gives `1+d_i(s) <= 2*d_i(s)` for the
inequality. Thus explicit lists for all coalitions have at most `2^a*T`
entries across states. Materializing an `a`-coordinate code per entry also
has an agent-count factor. The product-expansion equality above remains a written argument in this note.
Checkpoint 0.0.32 subsequently checks a concrete per-state enumerator and its
`2^a*D_s` move-list length bound; 0.0.33 checks global caching and construction
costs. Fixed `a` makes the agent factors constants; a growing `a` does not.

The transition input design stores one successor per full joint profile,
with state offsets and mixed-radix profile addresses. Checkpoint 0.0.30 closes
the profile bijection, valid row addresses, complete no-duplicate joint
enumeration, semantic agreement with `combineCodes` and `C.tau`, and the
per-row preparation/query counters. Checkpoint 0.0.31 adds an array of row descriptors with direct dense-state
access and aggregate preparation costs. Coalition enumeration, global caching and access costs are now checked through
0.0.33. Functional adapters are checked through 0.0.35; their actual prepared
model-operation installation in the origin pipeline remains open.
Output size alone does not establish these remaining execution-cost claims.

## First concrete component: dense Boolean labels

`DenseInputTable.Raw X n k` is a row-major list of exactly `n*k` cells.
Its shape proof is an admissible-input certificate, not a new runtime validator.
The generic table supports any cell type; `LabelInputDecision` instantiates it
with Boolean cells and propositions represented by `Fin k`.

`fillTimed` traverses the input list once and pushes cells in order into an
array reserved once. `prepareTimed` returns the actual array together with its
counter. Its proof fields preserve cell order and shape and erase at runtime.
The array reader computes `s*k+p` and makes one proved-valid access. It has no
fallback cell and does not search the original list. Empty column counts are
allowed; the query type then has no inhabitants.

`Raw.read` specifies the meaning of an input cell using a list access. It appears
on the semantic side of the theorems only; the composed runtime callback uses
the prepared array. Equality in a proof is not an instruction to replace that
array with the specification's list reader.

`LabelInputDecision.runTimed` prepares labels once and passes the returned
table's actual reader to `InputDecision.runTimed`. It charges both executions
plus one wrapper operation. `prices` replaces the nested label-query charge
with `array.read+3`, which is the exact counter of `queryTimed`; all other
primitive prices are retained. At unit array prices a query therefore costs
four source units. The change in the composed coefficient comes from paying
that wrapper, not from changing the solver or its semantic theorem.

For a raw label matrix representing `C.labeling`, the new entry proves both
Boolean outcomes and a bound for the same result. Its dense alphabet is an
additional executable entry; the earlier arbitrary-`P` theorems remain intact.
A representation/renaming theorem from arbitrary external proposition names
is not supplied by this component.

## What the input-size term means

Write `L_labels = n*k`, the number of explicitly supplied Boolean cells.
Preparation costs `3+(reserveCell+push+3)*L_labels`; a query costs `read+3`.
With unit array prices, the composed bound is

```
807 + 5*L_labels + 52111*N*T.
```

The previous bound `803+52051*N*T` remains valid for its earlier entry and
earlier callback-price convention. The two bounds describe different charged
executions; the new bound includes label preparation and the concrete reader.

`L_labels` is not yet the full encoded input size `L`. This is a dense-input
contract: converting sparse labels to the full matrix is not claimed linear
in the sparse file size. Reading/parsing external bytes, checking malformed
inputs, dense-state/proposition conversion and full input-cost composition remain open.
Concrete move/cache and transition preparation are checked components through 0.0.33. A subsequent complete representation must define
its own size and prove how all supplied components contribute to it.

## Continuation

Keep the same actual-data discipline for move and transition preparation:
construct the data, prove correspondence, charge preparation/access, and pass
that returned representation to the decision that consumes it. Do not add a
cost for an unrelated preparation expression while retaining an arbitrary
unpriced callback. Runtime strategy extraction and manuscript reconciliation
are separate obligations. No whole-execution or native-runtime certificate
is asserted by this component.

## Checked joint-profile and row component (0.0.30)

## Completed component

`MixedRadix.Radices a` stores `a` explicit natural-number radices as nested
pairs, and `Profile r` stores one bounded digit per radix. The first agent's
digit is least significant: `encode(head,tail)=head+radix*encode(tail)`.
The recursion reads one pair at each step; it does not recompute suffix
products or evaluate a supplied profile function. Division and remainder
recover the digits. Zero agents have one empty profile. The generic layer
also permits a zero radix, in which case there are no profiles to query.
CGS positivity supplies the usual nonempty local move spaces.

`encodeTimed` and `decodeTimed` return the actual encoded index/materialized
tuple together with a source counter. The two inverse laws give a bijection
with `Fin(volume r)`. Mapping the decoder over `List.finRange` gives a
complete no-duplicate joint-profile list of exactly that length. Enumeration
is executable, but its generation cost is not certified in this block.

`JointProfile` connects this representation to agents ordered as `Fin a`.
Packing and unpacking the inherited zero-based functional codes are inverse.
Decoding a packed coalition/complement merge gives exactly the unchanged
`ACGFiniteMoves.combineCodes`. The radix product equals PATH1's
`jointMoveCount C s`, so the row has exactly one entry per full joint profile,
including profiles that happen to share a successor. These semantic adapters
are not assigned constant cost: materializing them from arbitrary callbacks
and loading concrete radix tuples remain obligations of the input layer.

`TransitionRow.Raw` contains an explicit successor list of this exact length.
Preparation computes the reservation size once using `volumeTimed`, retains
that returned size, and then reserves/fills the actual array. Its counter
includes computing the product, reserving cells and traversing/pushing the
list. A query calls `encodeTimed` on the concrete tuple and performs one
proved-valid array access. It has no fallback cell and does not read the raw
list. `Raw.read` is only the list-based semantic specification.

The `Represents` input contract relates every raw cell to `C.tau` under the
proved decoding. The prepared query agrees with `C.tau`, including on a
coalition/complement merge. `prepareQueryTimed_correct_cost` proves value
and exact cost for the same prepare-and-query execution, with a unit-price
specialization. The semantic contract and shape proofs erase; there is no
malformed-input validator here.

## Counters and scope

Let `a` be the agent count and `D=volume r=jointMoveCount C s` for the one
state row. Arithmetic prices are explicit (`multiply`, `add`, `divide`,
`modulo`); array prices retain `reserveCell`, `push`, `read`. Fixed summands
are source record/control units, not a verified compiler instruction count.

| Operation | Exact source counter | Unit prices |
| --- | --- | --- |
| Radix product | `1+(multiply+3)*a` | `1+4*a` |
| Tuple encoding | `1+(multiply+add+4)*a` | `1+6*a` |
| Tuple decoding | `1+(divide+modulo+4)*a` | `1+6*a` |
| Row preparation, including product | `4+(multiply+3)*a+(reserveCell+push+3)*D` | `4+4*a+5*D` |
| Query on prepared row | `3+(multiply+add+4)*a+read` | `4+6*a` |
| Prepare and query, same returned array | Sum of previous two counters plus `1` | `9+10*a+5*D` |

These bounds concern already concrete radix/digit tuples and an explicit
row. They do not hide the agent factor in a constant. They are source
counter theorems under abstract primitive prices, not native runtime or
bit-complexity certificates. The old dense-label decision and its
`807+5*n*k+52111*N*T` bound are unchanged: that entry still consumes its
supplied transition callback, and this row layer has not replaced it yet.


The historical row-level checkpoint is
[0.0.30](CHECKPOINT_2026_09_28_MOVE_PROFILES.md); the global directory is recorded below.

## Global prepared directory (0.0.31)

## Completed component

`TransitionDirectory.Raw X a n` is an explicit list of exactly `n` rows, in
state order `0,...,n-1`. Each row contains an `a`-coordinate radix tuple and a
successor list of exactly its product length. For the CGS specialization the
successors are already `Fin n`. The shape/count certificates are admissible
input contracts, not a parser or runtime validator. No external identifier
conversion is hidden in this input definition.

Preparation reserves the descriptor array once. It traverses the raw row list
once, uses the existing `TransitionRow.prepareTimed` for every row, and pushes
a descriptor containing that row's concrete radix tuple and actual successor
array. The aggregate counter includes the per-row radix products, both levels
of array reservation, successor pushes, descriptor pushes and source wrappers.
It does not sum or recompute semantic cardinalities at runtime.

A prepared table's invariant preserves the entire ordered list of row
snapshots. In particular it preserves every radix and every successor, including
repeated successor values and their positions. The snapshot is a proof-only
view used in the invariant. It is not called by the query implementation and
does not reconstruct raw lists during execution.

A query fetches one descriptor by the dense state index. It uses that actual
returned descriptor's radix tuple to encode the supplied concrete joint profile,
then reads that descriptor's actual successor array. The two array accesses
are counted. Dependent-type casts reconcile stored/input profile types in
proofs and erase at runtime. The raw list lookup `Raw.row` appears in types and
specifications only after preparation. There is no fallback row or successor.
`prepareQueryTimed` prepares once and queries that very returned table.

`TransitionDirectoryCGS.Represents` relates the explicit row shapes and cells
to an unchanged `CGS P (Fin a) (Fin n)`. The CGS-facing query returns exactly
`C.tau` of the decoded profile, also for coalition/complement combinations.
The latter is a semantic theorem: the separate cost of forming a tuple with
`JointProfile.combine` is not included in the query's counter.

The total raw cell mass equals `moveVolume C E` for every supplied complete,
duplicate-free `Listing C`, regardless of its state order. This proof uses
state-list permutation and the previously checked equality between a radix
product and `jointMoveCount`. Positive CGS move counts also imply `n<=T`.
No cost for constructing the supplied `Listing` is claimed by these equalities.

## Counters and scope

Let `a` be the agent count, `n` the dense state count and `T` the total number
of supplied successor cells. Under `Represents`, `T=moveVolume C E` exactly.
Write `A=(multiply+3)`, `B=(reserveCell+push+3)` and
`K=(multiply+add+4)` for the existing explicit primitive prices.

| Operation | Exact source counter or bound | Unit prices |
| --- | --- | --- |
| Complete directory preparation | `3+(reserveCell+push+8+A*a)*n+B*T` | `3+(10+4*a)*n+5*T` |
| Descriptor lookup | `read+2` | `3` |
| Directory profile query, including lookup | `6+K*a+2*read` | `8+6*a` |
| CGS-facing query, including its wrapper | `7+K*a+2*read` | `9+6*a` |
| Prepare and directory query, same result | Sum of preparation and directory query plus `1` | `12+(10+4*a)*n+5*T+6*a` |
| Prepare and CGS-facing query, same result | Sum of preparation and CGS query plus `1` | `13+(10+4*a)*n+5*T+6*a` |
| CGS preparation using `n<=T` | Unit bound | `3+(15+4*a)*T` |
| Prepare and CGS query using `n<=T` | Unit bound with same-result correctness | `13+(15+4*a)*T+6*a` |

The two preparation/query functions return actual computed results and counters;
their correctness and cost statements refer to the same returned pair. Agent
count is retained explicitly. Fixed `a` makes the preparation bound linear in
`T` and each query bounded independently of the state count and row lengths.
The arithmetic/array prices are still abstract source prices, not certified
native time, allocation behavior or bit complexity.

These are transition-input component results. `InputDecision` and
`LabelInputDecision` are unchanged; their existing transition callback has not
yet been replaced with the prepared directory. The previous dense-label
`807+5*n*k+52111*N*T` bound retains its original scope and supplied interfaces.
The complete encoded input size `L` and the final `O(L+NT)` execution theorem
remain open.


The next coalition/input-integration obligations are in the
[latest checkpoint](CHECKPOINT_2026_09_28_TRANSITION_DIRECTORY.md).

## Concrete coalition generation (0.0.32)

## Completed component

`MixedRadixEnumeration` adds a descending bounded-index loop. It computes each
profile with the actual `decodeTimed` result, then retains that profile in the
returned list. Its length, exact membership characterization, completeness and
absence of duplicates are checked. `enumerateTimed` computes the radix product
once and uses the actual returned product as the loop limit. There is no
supplied joint-profile listing and no post-generation deduplication. Enumeration
is descending in mixed-radix index, including the mask list; later indexed
storage must preserve this order or prove its chosen reindexing explicitly.

`CoalitionProfile.Mask a` is a concrete nested tuple of binary digits.
`binaryTimed` constructs and charges the radix-two tuple used to enumerate
these masks. The mask/function equivalence covers every inherited
`CoalitionCode (Fin a)` exactly once. A selected coordinate retains its move
radix; an unselected coordinate receives radix one. The latter has one possible
digit and therefore introduces no duplicate coalition representations.
`shapeTimed` builds this masked shape by traversing the actual radix/mask tuples.

`moveEquiv` and `cgsMoveEquiv` give an exact correspondence between each masked
profile and the unchanged `CoalitionMoveCode`. The semantic view of the
returned list is complete and duplicate-free, and its length equals
`coalitionMoveCount`. Empty coalitions, zero agents and arbitrary positive CGS
radices are included. Generic mixed-radix enumeration also permits zero radices;
the size/cost domination by the full joint volume explicitly requires positive
radices, proved from the CGS contract.

`CoalitionEnumeration.movesTimed` generates from the actual shape returned by
`shapeTimed`. `allTimed` constructs binary radices, generates the actual mask
list, and traverses that list once, storing each mask together with its actual
computed move list. The returned mask projection is exactly the generated mask
list. It has exactly `2^a` distinct entries, covers all masks, and every stored
move list is complete and duplicate-free. No list is recomputed by these
correctness statements. Type casts reconcile dependent shapes and erase at
runtime; the uninstrumented shape definitions are specification views.

## Counters and scope

Write `a` for agent count, `D` for the full joint radix product in one state,
`D_A` for a coalition's masked product, and `q=4+(divide+modulo+4)*a`.
The source counter charges arithmetic at the existing explicit prices, every
constructed list/tuple cell, and fixed source control/wrapper units.

| Operation | Exact counter or checked bound |
| --- | --- |
| Descending loop for `k` profiles | `1+q*k` |
| Complete mixed-radix enumeration | `3+(multiply+3)*a+q*D` |
| Construct binary radix tuple | `1+3*a` |
| Construct and enumerate all masks | `5+(multiply+6)*a+q*2^a` |
| Construct a masked radix tuple | `1+4*a` |
| Construct shape and generate one coalition's moves | `5+(multiply+7)*a+q*D_A` |
| Number of stored mask/list entries | exactly `2^a` |
| Sum of lengths of the stored move lists | at most `2^a*D` |
| Generate all masks and all stored move lists, unit prices | at most `7+7*a+(16+20*a)*2^a*D` |

The generator receives the concrete radix tuple already present in an explicit
transition row. Constructing this input tuple by querying an arbitrary semantic
`C.num_moves` function is not priced here. The CGS specialization is the
representation/cost correspondence and substitutes `D=jointMoveCount C s` into
the last bound. A later global wrapper must pass the actual input row tuple.
The counter and the invariants refer to the actual returned data. The previously
written per-state `2^a*D` storage inequality is now checked for the generated
lists, rather than only for a supplied semantic enumeration. Agent dependence
is explicit; fixed `a` makes this per-state generation linear in `D`.
The storage inequality counts move-list elements, not individual tuple digits,
bytes or peak heap usage. No wall-clock, native-allocation, bit-complexity or
Python certificate follows.

`coalitionCodes` and `cgsMoves` are semantic views obtained by mapping the
representation equivalences over generated data. Their maps, closure evaluation,
packing of arbitrary functional inputs, complement operations and combination
are not included in the concrete generator's counter. They are not installed
as unpriced runtime callbacks. The old `Listing` consumer, transition directory
and `InputDecision` are unchanged.

## Next step and remaining obligations

Prepare the generated coalition lists in a state/mask directory and prove the
cost and correctness of accessing the actual stored lists. Aggregate construction
over the input states against `T`, retaining `a` and `2^a`. Then provide counted
runtime conversions/combination and connect the actual prepared coalition,
transition and label data to `InputDecision`, replacing its supplied interfaces
with justified prices. Do not merely add these preparation costs while retaining
an unrelated arbitrary callback.

Full inherited `Listing` construction/reuse at the runtime boundary, external
identifier conversion, input parsing/validation, backend price realization,
runtime strategy extraction and manuscript reconciliation remain open. The
final complete `O(L+NT)` execution certificate is not claimed. Existing dense
label/decision bounds retain their original supplied-interface scope.

PATH1, both main branches, the pinned Lean/mathlib versions, verifier gates,
workflow and manuscript v0.02 remain unchanged. PR #1 remains draft/unmerged.
No Python model checker was changed; the 12 Python tests exercise evidence
helpers only. `m1_complete`, `whole_execution_cost_certificate`,
`efficient_origin_construction_cost_checked` and
`transition_input_pipeline_integrated` remain false.

The current continuation point is
[checkpoint 0.0.32](CHECKPOINT_2026_09_28_COALITION_GENERATION.md).

## Global coalition directory (0.0.33)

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

The current continuation point is
[checkpoint 0.0.33](CHECKPOINT_2026_09_28_COALITION_DIRECTORY.md).

## Counted coalition adapters (0.0.34)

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

The current continuation point is
[checkpoint 0.0.34](CHECKPOINT_2026_09_28_COALITION_ADAPTERS.md).

## Retained ordinary views and concrete-mask formula entry (0.0.35)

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

The current continuation point is
[checkpoint 0.0.35](CHECKPOINT_2026_09_28_COALITION_VIEWS.md).

## Concrete prepared operations in local origin consumers (0.0.36)

## Completed component

`ConcreteModel.prepareTimed` prepares the existing coalition/view directory and
the existing transition directory from the same concrete raw rows. The returned
record retains both actual results. It charges both complete preparations plus
one record/composition unit. Existing ordinary coalition/move views remain
stored, together with their original concrete tuple caches.

`ConcreteModel.movesTimed` reads a state descriptor from that retained directory,
then reads its original tuple cache by the concrete mask key. It returns the
actual stored concrete list by erased shape transport. No tuple is reconstructed
from a function; no generation, mapping or list copying runs during the query.
The list is complete, duplicate-free, in the original enumerator's order, and
has the exact masked-volume length. The two-read query costs `12+6*a` at unit
model prices, including its descriptor/cast wrappers. The transition operation
calls the existing counted concrete combination and prepared transition query
on the actual supplied tuple pair.

`ConcreteChoices.Choice` retains the strategic target, original concrete mask
and selected concrete move tuple. A diamond choice retains the complement's
tuple with its dependent type. `choiceTimed` accepts an actual concrete-mask
atom. For a box it queries the retained cache and traverses the actual returned
list to create choices. For a diamond it first constructs the concrete complement
with `MaskAdapters.flipTimed`, then queries that returned mask and creates the
choices. The actual tuples are shared with the cached list. Silent atoms produce
no choices. Complement construction and list/record work are charged.

Erasure to `OriginArena.Vertex` is specification/proof data: it is not an
unpriced runtime conversion. The erased output equals the ordered output of
`OriginEnumeration.choiceVertices`, and therefore of the earlier
`PreparedOrigin.choiceTimed`, under the explicit `Aligned` list-order contract.
Correctness and the new counter bound concern the same concrete execution.

`ConcreteResponses.remainingTimed` consumes those concrete choices. A box
constructs and queries its complement once for the whole response row; a
diamond queries its original mask once. It traverses the actual returned tuple
list. For every tuple it executes `ConcreteModel.transitionTimed`, then feeds
the actual returned state into `OriginStateDirectory.queryTimed`. It appends the
appropriate terminal and charges the traversal, transition, index lookup and
append work. It never executes `E.moves`, `C.tau` or `combineCodes` as supplied
semantic callbacks. Those occur on the theorem's specification side only.

The decoded numerical response row equals `OriginEdgeTargets.remaining` on the
erased choice, in exactly the same order and with the same multiplicities. Both
soundness and completeness of returned destinations are checked. The counter is
bounded by a coefficient times the actual returned row length, also rewritten
to the corresponding semantic row length in the same-result theorem.

`ConcreteModel.Aligned` fixes only list order relative to the existing concrete
enumerator. It is not an oracle or a new mathematical assumption: the module
constructs a complete, duplicate-free `referenceListing` and proves it aligned.
That Listing is a specification witness only. Its total functional-coalition
implementation uses `packMask` and is deliberately never executed or priced by
these consumers. Arbitrary complete Listings need not share the same order;
the exact-list refinement theorem explicitly requires alignment.

## Counters and scope

Let `a` be agent count, `T=moveVolume`, `D_s=jointMoveCount C s`, and
`I(c)=c.key+c.read+8` the existing counted state-index query price.
Model arithmetic/array primitives use their established unit source prices;
state-index prices remain explicit. Define
`R(a,c)=41+32*a+7*a*a+I(c)`.

| Operation | Checked counter or upper bound |
| --- | --- |
| Prepare retained concrete/view caches and transition directory together | `<=7+(43+21*a+(51+32*a)*2^a)*T` |
| Read actual concrete move list from retained view-directory backing | `12+6*a` |
| Concrete pair through actual prepared transition | `<=12+21*a+7*a*a` |
| Box choices, cached list length q | `15+6*a+4*q` |
| Diamond choices, complement cached list length q | `16+11*a+4*q` |
| Any concrete-mask atom's choice row | `<= (20+11*a)*D_s` |
| Generic response row with genuinely timed outcome bound k, q moves | `<=5+(I(c)+k+8)*q` |
| Concrete remaining-response row, including its terminal | `<=R(a,c)*row.length` |
| The preceding coefficient with unit index key/read prices | `51+32*a+7*a*a` |

These are source counters, not native runtime, bit-complexity or heap-size
certificates. Agent-count factors are constant only under the fixed-agent
contract. The global model preparation is charged separately and intended to
be reused. Local consumer theorems take its returned table, a previously
prepared state-index bundle and terminal addresses; their counters do not
include preparing that index bundle again. No whole-graph aggregate bound is
asserted for this new consumer execution yet.

## Next step and remaining obligations

The concrete local choice/response boundary now exists and actually calls the
prepared model operations. The existing generic constructor and `InputDecision`
remain unchanged and still execute their supplied interfaces. The new consumers
are not yet installed in the full vertex/edge construction and solving pipeline.

Next, retain concrete mask identity through occurrence compilation, node/schema
emission, complements and support/atom generation. Connect the resulting atoms
to `ConcreteChoices.choiceTimed`, carry its concrete choices through canonical
numbering, and invoke `ConcreteResponses.remainingTimed` in indexed-edge
emission. Preserve list order and multiplicity and reprove the composed bounds
for that actual execution. Implement/prioritize counted support and atom
equality/membership and concrete state listing as required by this path.

The existing `InputCompiler.compileTimed` and `IndexedProgram.prepareTimed`
are already polymorphic in the coalition payload `CC`, so they can retain
`CC := Mask a` directly. Reuse those actual implementations. The next proof
bridge should show that payload mapping preserves the compiled store's size,
root, row order and reference addresses, and commutes with node/schema emission
via the concrete complement theorem. Do not attempt to recover masks after
the earlier functional `MaskInput` conversion has discarded their identity.

The previous `MaskInput` entry preserves meaning and has a checked conversion
counter, but its converted functional Program does not retain the mask/tuple
backing required by these new consumers. It must not be treated as an already
completed bridge. Neither an unpriced `packMask` on arbitrary functional inputs,
extensional equality alone, nor increasing old callback prices closes this gap.

`concrete_local_choice_consumer_checked` and
`concrete_local_response_consumer_checked` record this local integration.
`coalition_input_pipeline_integrated`, `transition_input_pipeline_integrated`,
`efficient_origin_construction_cost_checked`, `whole_execution_cost_certificate`
and `m1_complete` remain false. Complete parsing/validation, external identifier
conversion, backend primitive-price realization, runtime strategy extraction
and manuscript reconciliation remain separate obligations. The complete
`O(L+N*T)` execution certificate is not claimed.

PATH1, both main branches, Lean/mathlib pins, verification gates, the Python
model checker and manuscript v0.02 remain unchanged. PR #1 stays draft/unmerged.

The current continuation point is
[checkpoint 0.0.36](CHECKPOINT_2026_09_28_CONCRETE_CONSUMERS.md).

## Concrete-mask Program and counted atom emission (0.0.37)

## Component and runtime scope

`PayloadMap` proves that changing only coalition payloads commutes with the
occurrence compiler and normalization. Allocation identifiers, root, row order,
reference resolution, node lookup, acceptance bits and ordered atom emission
are preserved. These maps are specifications, not additional runtime traversals.

`MaskProgram.prepareTimed` calls the existing counted input compiler with actual
concrete masks as its coalition payload. It then prepares the indexed table of
the exact returned Program once and retains both results. Functional erasure
agrees with the earlier compiled functional input. The concrete-mask ACG has
the same ATL acceptance semantics. No reconstruction of a mask from a supplied
coalition function and no second executable compilation are used.

`MaskEmission` reads the actual indexed node and executes the concrete counted
complement on the negative strategic branches. Its reference resolver actually
compares the index with the retained store bound, including the fallback branch.
The collector recursively traverses the returned schema, performs those
resolutions and counted list appends, and returns the actual ordered atom list.
Its proof-only erasure is exactly the old atom list, including order and
multiplicity, with at most five entries. The output retains masks and can be
passed to the concrete choice interface from 0.0.36.

Let `N=inputNodeCount`, `a` be agent count and `c` the existing explicit array
price record. The counter bounds belong to the computations returning these
values, not to independent semantic specifications.

| Operation | Bound |
| --- | --- |
| Concrete-mask compilation and indexed-table preparation | `4+(4+2*(c.reserveCell+c.push+3))*N` |
| Local emission, including actual complement when required | `13+5*a` |
| Indexed schema emission | `c.read+19+5*a` |
| Actual reference resolution | `4` |
| Atom collection on an emitted node | `60` |
| Indexed ordered atom emission | `c.read+80+5*a` |
| Unit array prices: compilation plus table | `4+14*N` |
| Unit array prices: ordered atom emission | `81+5*a` |

The source model charges Nat comparisons and fixed-size records as inherited
unit operations; arrays retain explicit prices. This is not a bit-complexity,
native runtime, heap, Python or whole-input execution certificate. The new
local bounds introduce no additional multiplicative `N` or `T`; agent-dependent
factors are constant only under the fixed-agent contract. The prior `2^a`
model-cache factor remains unchanged.

## Next step

Implement counted concrete support generation and atom equality/membership,
including support pruning, on these actual concrete-mask schemas. Prove exact
erased support/list correspondence before feeding the results into the local
concrete choice consumers. Preserve tuple-bearing choices through canonical
vertex numbering and use the prepared concrete response consumers in edge
generation, then compose the costs of that actual complete execution.

The inherited `InputDecision` remains unchanged. Its supplied-callback theorem
does not imply that these new operations are installed in the complete pipeline.
Full concrete vertex/edge/decision integration, input parsing/validation and
dense identifier preparation, and primitive backend price realization remain
open. The complete `O(L+N*T)` execution certificate is not claimed. Runtime
strategy extraction and manuscript/Python reconciliation are separate work.

Current continuation point: [checkpoint 0.0.37](CHECKPOINT_2026_09_29_MASK_PROGRAM.md).

## Concrete-mask support preparation (0.0.38)

## Checked component scope

`MaskAtom` compares state indices, Boolean polarity, constructor tags and actual
concrete mask keys. The erasure to functional coalition atoms is injective and
the timed comparison returns true exactly when those erased atoms agree.
Functional coalition equality is not executed by this comparison.

`ListSupports` represents each support as a raw atom list. Actual timed equality
callbacks feed membership, subset and minimality scans. The ordered pruning
filter includes every callback's returned charge. Proof-only finite-set erasure
agrees with the inherited pruning semantics and preserves outer list order and
multiplicity, including equivalent candidate supports.

`MaskSupports.supportsTimed` reads the indexed concrete Program through the
existing counted schema emitter, generates its actual raw candidates and prunes
that actual list with `MaskAtom.equalTimed`. Reference resolution, the supplied
counted label reader and all support/candidate list appends are included.
Conjunction computes each child list once and shares it during the cross-product.
The erased result equals the exact inherited `programSupportList` for the erased
Program and the label reader's actual Boolean outputs.

At most two candidates and two atoms per raw support are produced by each
emitted node. Pruning preserves these bounds. Internal atom duplicates are
intentional and disappear only in proof erasure. No executable Finset union,
subset test or function equality is substituted for the counted concrete scans.

Let `a` be the number of agents, `c.read` the indexed array read price, `k` a
uniform bound on the actual label callback, and `m` the mixed-radix price record.
Set `E = 12 + 2*(m.multiply+m.add+4)*a + equal`.

| Actual computation | Source counter bound |
| --- | --- |
| Concrete atom equality | `E` |
| Membership in raw support `ys` | `1+(E+3)*length(ys)` |
| Subset of `xs` in `ys` | `1+(4+(E+3)*length(ys))*length(xs)` |
| Subset when both raw lengths are at most two | `21+4*E` |
| Prune at most two candidates of raw length at most two | `199+32*E` |
| Generate candidates of one emitted node | `60+k` |
| Indexed schema, candidate generation and pruning together | `c.read+280+5*a+k+32*E` |

`supportsTimed_correct_cost` proves exact ordered erasure, both raw-list shape
bounds and the counter bound for the same returned computation. Under unit
array/key primitive prices the last bound simplifies to `697+389*a+k`.
Agent-dependent factors are constant only under the fixed-agent contract.
This is the inherited unit Nat/record source model with explicit array/key
prices, not a native, bit-complexity, heap or whole-input runtime certificate.

## Remaining integration

Bridge these raw supports into canonical atom and choice construction, including
the required actual local deduplication and ordering. Raw internal atom lists
must not be silently treated as the reference's unique atom enumeration. Retain
concrete tuple choices through vertex numbering, install the prepared concrete
response consumers in edge generation, and compose the counters for that full
execution. The existing supplied-callback `InputDecision` theorem is unchanged.

The next local bridge is precisely `OriginCanonical.supports` and
`OriginCanonical.atoms`, as used by `CanonicalConstruction.stateBlockTimed` and
`supportBlockTimed`. The reference first deduplicates the ordered support list.
For each support it filters the full ordered schema atom list by membership,
then applies `LocalUnique.unique`. Preserve that sequence and its first-occurrence
convention with actual timed concrete support equality, filtering and atom
equality. Do not use the raw support's internal atom order as the canonical
reference. The existing `MaskEmission.atomsTimed` supplies the necessary ordered
concrete schema atoms, with at most five entries; this checkpoint supplies the
at-most-two-support list. Then feed the retained concrete atoms directly to
`ConcreteChoices.choiceTimed`, preserving concrete masks/tuples in the output.

Full concrete constructor/decision installation, external input parsing and
validation, dense identifier preparation and backend primitive realization remain
open. The complete `O(L+N*T)` execution certificate and M1 completion are not
claimed. Runtime strategy extraction, Python reconciliation and manuscript v0.02
are separate work. PATH1, both main branches, dependency pins and the verification
workflow/gates remain unchanged.

Current continuation point: [checkpoint 0.0.38](CHECKPOINT_2026_09_29_MASK_SUPPORTS.md).

## Concrete local canonical blocks (0.0.39)

CountedUnique implements first-occurrence deduplication with actual timed equality. The erasure may identify different raw representations. Support equality is two actual subset scans. The generic quadratic bound is applied only to local bounded lists.

MaskCanonical deduplicates supports, filters the complete ordered emitted schema atom list for each support, then deduplicates the filtered list. It prepares rows containing raw supports and their canonical concrete atoms. Exact ordered erasure is the existing OriginCanonical supports and atoms. At most two rows; raw support length at most two; each atom list length at most five.

ConcreteCanonical constructs local state/support/atom/choice vertices carrying actual mask data and cached concrete tuple choices. Its proof erasure is exactly the existing ordered canonical state block. The same result has duplicate-free semantic erasure, length at most 23*D, and the stated source-operation bound. Here D=jointMoveCount C s >=1.

Lean-checked source-operation bounds:

| Component | Bound |
| --- | --- |
| Atom equality E | 12+2*(multiply+add+4)*a+equal |
| Canonical supports | read+498+5*a+k+64*E |
| Canonical atoms from <=5 schema atoms and raw support <=2 | 283+35*E |
| Complete canonical rows B | 2*read+1156+10*a+k+134*E |
| Concrete atom block | (27+11*a)*D |
| Concrete support block | (188+55*a)*D |
| Complete local state block | (B+453+110*a)*D |

Actual counted label reader, prepared indexed program and prepared concrete model are supplied. Unit Nat/record source model with explicit primitive prices; not backend/bit/heap cost. Semantic finite sets/functions are proof erasures only. Global vertex numbering, concrete edge wiring, complete decision integration and the full O(L+NT) execution certificate remain open. No preceding claim or verifier gate is changed.

Continuous active-session CI monitoring and autonomous correction were explicitly requested by the user on 29 September at 12:42 Europe/Madrid. PR #1 remains draft/open/unmerged; main, PATH1, Python and manuscript v0.02 remain unchanged.

## Continuation

Lift these local concrete blocks over the actual state/Program-state traversal, retain source tags and tuple-bearing choices, and prove exact global vertex erasure. Then install concrete response consumers into indexed edge construction, compose prepared input costs and connect the complete concrete decision entry. Existing semantic and supplied-callback decision theorems remain unchanged.

Current continuation point: [checkpoint 0.0.39](CHECKPOINT_2026_09_29_CONCRETE_CANONICAL.md).

## Concrete global vertices and numbering (0.0.40)

## Actual construction

ConcreteVertices prepares the indexed concrete Program, signed Program states and dense CGS states once. It visits CGS states in ascending dense order and Program states in allocation/polarity order, invokes the actual concrete local constructor and tags each returned vertex with its source state pair. Payloads retain raw supports, mask atoms and actual cached tuple choices. Two terminal vertices are appended once. All map/flatMap/append, preparation, actual callback and local construction work is counted.

Exact ordered erasure is OriginCanonical.vertices for ConcreteModel.referenceListing. That Listing is proof-only and is not passed to the runtime algorithm. The result is proved duplicate-free both before and after erasure, and its semantic membership is exactly valid origin-game membership. Source tags are retained and agree with semantic origin tags.

numberedTimed then executes numberFromTimed once. Every valid output position i contains the identifier i and its actual concrete vertex. Dropping identifiers and erasing payloads returns the exact canonical semantic list. List indexing here is a proof specification, not a runtime constant-time lookup implementation or an inverse search.

## Lean-checked source bounds

Let r=p.store.next, D_s=jointMoveCount C s, T=sum_s D_s over the actual dense state traversal, and k bound the actual counted label reader. Let E=12+2*(multiply+add+4)*a+equal, B=2*read+1156+10*a+k+134*E, and K=B+547+110*a.

| Component | Bound |
| --- | --- |
| Signed Program states | length 2*r; cost <=3+16*r |
| Tagged local block | length <=23*D_s; cost <=K*D_s |
| All concrete vertices | length <=46*r*T+2 |
| Complete vertex construction | 13+(reserveCell+push+19)*r+(10+(K+211)*(2*r))*T |
| Construction plus consecutive identifiers | 25+(reserveCell+push+19)*r+(10+(K+326)*(2*r))*T |
| Numbered compiled-Program specialization, N=inputNodeCount f | 25+(2*(reserveCell+push+19)+10+4*(K+326))*N*T |
| Compiled-Program vertex length | <=92*N*T+2 |

The compiled specialization is a bound for a supplied compiled Program; it does not charge or execute formula compilation. The prepared concrete model and counted label reader are supplied. Source-operation prices use the inherited unit Nat/record convention and explicit array/key prices. The coefficient depends on a and callback prices; this is not a backend/bit/heap claim.

State directories, concrete indexed edges, model/input preparation composition, complete concrete decision installation and the full O(L+NT) execution certificate remain open. Existing supplied-interface decision results, PATH1, main, Python and manuscript v0.02 remain unchanged.

The user requested continuous active-session CI monitoring and autonomous correction. Clearly distinguish writing proofs, waiting for dependency setup, compiling and auditing. PR #1 stays draft/open/unmerged.

## Continuation

Build the state-position and parent-offset directories from these actual tagged concrete vertices, with erasure correspondence to the existing indexed construction. Install ConcreteResponses in indexed edge generation while retaining actual tuple choices. Compose model/formula/label preparation with global construction and the final decision entry; preserve the preceding semantic and supplied-interface theorems.

Current continuation point: [checkpoint 0.0.40](CHECKPOINT_2026_09_29_CONCRETE_VERTICES.md).

## Concrete state and parent directories (0.0.41)

## Actual construction

`ConcreteDirectories.stateTimed` calls the actual concrete vertex constructor
once and fills a state-position array with a single scan of its returned list.
Arithmetic slots use the concrete Program allocation count and dense model state.
Only state vertices receive a state key. Query performs one arithmetic key and
one array read; its returned position indexes the actual concrete state vertex.

`prepareTimed` retains that bundle and scans the same list for structural parent
references. Its three optional context references retain actual concrete payloads
and their earlier addresses. No semantic erasure, reference scan, payload search,
or list-length computation is performed by either scan or by the state query.
The semantic reference Listing, erasure and list-index expressions are proof-only.

Exact transport proofs equate the state directory with the reference directory
and the entire ordered parent-entry list with the reference parent scan. Every
record's address indexes its actual payload; every parent address is earlier and
indexes its actual parent payload. Erased parent references equal the canonical
structural-parent function and give valid semantic parent edges. Every valid
semantic vertex is represented by an actual returned entry.

## Lean-checked source bounds

Let `r=p.store.next`, `T=ConcreteVertices.volume C`, `N=inputNodeCount f`,
`K=ConcreteVertices.blockBudget c keyPrices equal a k`,
`U=PositionDirectory.scanUnit d`, `V=ParentOffsets.scanUnit tagPrice`, and
`B=K+211+d.initCell+23*(U+V)`. The label reader must cost at most `k` per call.

- State directory cells: `n*(2*r)`.
- State query: exactly `d.key+d.read+8` abstract source operations.
- Parent entries: at most `46*r*T+2`.
- Combined vertices, state directory and parent records:
  `21+2*(U+V)+(c.reserveCell+c.push+19)*r+(10+B*(2*r))*T`.
- Supplied compiled Program specialization:
  `21+2*(U+V)+(2*(c.reserveCell+c.push+19)+10+4*B)*N*T`.

The combined constructor does not run the earlier separate numbering pass:
parent records assign addresses during their own traversal. It charges actual
vertex construction, array initialization, both scans and result assembly once.
These abstract source bounds are not backend, bit or heap bounds.

## Remaining scope

Prepared concrete model tables and a counted label reader remain supplied.
The compiled-Program specialization does not run or charge formula compilation.
Concrete response installation in indexed edge generation, complete prepared-input
decision integration and the full `O(L+NT)` execution certificate remain open.
The preceding 110 modules, PATH1, both main branches, dependency pins,
verifier/workflow, Python model checker and manuscript remain unchanged.

## Continuation

Install ConcreteResponses in indexed edge generation using the actual ConcreteDirectories bundle and tuple-choice parent records. Retain exact edge multiplicities and source bounds. Then compose model/formula/label preparation with the full concrete construction and decision entry. Preserve the preceding semantic and supplied-interface theorems.

Current continuation point: [checkpoint 0.0.41](CHECKPOINT_2026_09_29_CONCRETE_DIRECTORIES.md).

## Concrete indexed edge construction (0.0.42)

## Actual construction

`ConcreteEdgeTargets` installs counted tuple-cache response traversal on the
actual concrete state-position bundle. Its response/choice calls refine the
existing ConcreteResponses calls in both returned indices and counter. The
runtime uses concrete masks and tuples, prepared model move/transition queries,
and the concrete arithmetic/array state lookup. The erased bundle, reference
Listing and reference evaluator occur only in specifications and proofs.

Terminal offsets are computed by one counted traversal of the actual vertex
list. Remaining destinations cover ordinary states, supports, silent and modal
atoms, concrete choice records and the two terminals. Ordered index lists agree
exactly with the old semantic destination evaluator, independently of that
evaluator's abstract price parameters; equality preserves repeated destinations.

`ConcreteEdges` combines each actual parent reference with its remaining
destinations. It maps those destinations to address pairs and concatenates
the rows with the counted traversal. The complete ordered edge list equals
the old indexed-edge builder on the proof-erased bundle and parent records.
Membership is exactly the semantic origin edge relation at those addresses;
both endpoints of every returned occurrence are in bounds.

`prepareTimed` constructs concrete vertices and both directories once, computes
terminal offsets once, emits every edge occurrence, and returns the retained
concrete bundle together with the edge list. Its counter charges all these
operations on the same returned result. It does not execute the proof-erased
reference builder or a vertex search, and does not deduplicate edges.

## Lean-checked source bounds

Let `r=p.store.next`, `T=ConcreteVertices.volume C`, `N=inputNodeCount f`,
`U=PositionDirectory.scanUnit d`, `V=ParentOffsets.scanUnit tagPrice`,
`R=ConcreteResponses.rowBudget a d=41+32*a+7*a*a+d.key+d.read+8`,
`E=R+20`, `D=ConcreteDirectories.blockBudget c keyPrices equal a k d tagPrice`,
`B=D+69+55*E`, and `A=c.reserveCell+c.push+19`.
The actual label reader must cost at most `k` per call.

- Terminal preparation: exactly `4+3*|vertices|`.
- Remaining destination row: at most `R*|remaining semantic row|`.
- Reference successor mass: at most `110*r*T+2`.
- Edge emission from supplied concrete vertices/records:
  at most `7+3*|vertices|+E*successorMass`.
- Complete edge occurrence count: at most `220*r*T+4`.
- Combined vertices/directories/edge construction:
  at most `35+2*(U+V)+2*E+A*r+(10+B*(2*r))*T`.
- Supplied compiled Program specialization: at most `440*N*T+4` occurrences
  and cost `35+2*(U+V)+2*E+(2*A+10+4*B)*N*T`.

Successor mass is a proof-only aggregate using the existing move-pair identity.
The bound does not multiply all vertices by a maximum outdegree. These are
abstract source counters, not backend, bit or heap bounds.

## Remaining scope

Prepared concrete model tables and a counted label reader remain supplied.
The compiled-Program specialization does not run or charge formula compilation.
Concrete adjacency/metadata/solver installation, complete model/formula/label
preparation through final decision and the full `O(L+NT)` execution certificate
remain open. All 111 previous modules, PATH1, both main branches, dependency
pins, verifier/workflow, Python model checker and manuscript remain unchanged.

## Continuation

Build concrete adjacency arrays from these exact indexed edge occurrences, retain concrete vertex metadata for owner/priority queries, and connect the existing solver through a proof-only semantic view. Then compose actual model/formula/label preparation and the final concrete decision entry, with the same-result full source counter. Preserve all preceding semantic and supplied-interface theorems.

Current continuation point: [checkpoint 0.0.42](CHECKPOINT_2026_09_30_CONCRETE_EDGES.md).

## Concrete adjacency and metadata (0.0.43)

## Actual construction

ConcreteAdjacency consumes ConcreteEdges.prepareTimed exactly once. A counted
pass computes the actual vertex count; IndexedAdjacency allocates the outgoing
array and inserts each actual edge occurrence. The returned bundle retains the
concrete vertices, state-position directory, cached count and actual rows.
Rows keep reverse insertion order and multiplicities. Membership agrees exactly
with the semantic origin edge relation, all destinations are bounded, and every
row has a successor. Array query cost is the supplied read price plus one.

ConcreteMetadata computes ranks and both acceptance bits directly from the
original mask-Program rows. Changing coalition payloads preserves the complete
rank preparation result and counter; the semantic Program is used only in the
table's erased specification. Owners come from concrete constructor tests;
priorities use direct rank-table queries and the supplied cap. A counted map and
explicitly charged List.toArray conversion produce the actual metadata array.
The graph, rank table and metadata are each constructed once. Every read agrees
with the semantic owner/priority specification. Priorities are at most 2*cap+3
and nondecreasing along actual edges when the supplied cap bounds Program ranks.

Both modules provide proof-only semantic bundle views which share the actual
state directory, adjacency rows and metadata array. Runtime constructors do not
call these views, erase vertices/supports, build a semantic move Listing or run
a semantic graph builder. The old 113 proof modules remain byte-identical.

## Lean-checked source bounds

Let r=p.store.next, N=inputNodeCount f, T=ConcreteVertices.volume C,
U=PositionDirectory.scanUnit d, V=ParentOffsets.scanUnit tagPrice,
E=ConcreteEdges.edgeBudget a d, J=IndexedAdjacency.edgeUnit adj,
A=c.reserveCell+c.push+19, B=ConcreteEdges.blockBudget c kp equal a k d tagPrice,
G=B+23*(adj.initCell+3)+110*J, Q=OriginMetadata.rankUnit m,
M=OriginMetadata.mapUnit m copyCell=m.read+28+copyCell.
The actual label reader costs at most k per call.

- Cached vertex count is at most 46*r*T+2.
- Adjacency preparation costs at most
  48+2*(U+V)+2*E+2*adj.initCell+4*J+A*r+(10+G*(2*r))*T.
- Metadata preparation costs exactly adjacencyCost+7+Q*r+M*vertexCount.
- For a supplied compiled Program, adjacency costs at most
  48+2*(U+V)+2*E+2*adj.initCell+4*J+(2*A+10+4*G)*N*T.
- Metadata adds at most (7+2*M)+(2*Q+92*M)*N*T.
- The combined compiled-Program bound adds those two constants and coefficients.

These are counters for the actual returned result under explicit source-operation
prices. Backend allocation, copy-on-write, bit and heap bounds are not asserted.
Rank preparation includes array allocation and pushes; metadata copying has an
explicit per-cell price and uses the cached vertex count, not an uncounted scan.

## Remaining scope

Program, sufficient rank cap, prepared concrete model and counted label reader
remain supplied. The compiled-Program specialization does not execute or charge
formula compilation. Installation of the concrete metadata bundle in the solver,
complete model/formula/label preparation through final decision, and the full
O(L+NT) execution certificate remain open. PATH1, main branches, pins,
verifier/workflow, Python model checker and manuscript remain unchanged.

## Continuation

Install the actual concrete metadata bundle into predecessor construction and the existing solver through proof-only semantic views, preserving same-result counters. Then compose actual model/formula/label preparation and sufficient cap production through the final concrete decision. Preserve all preceding semantic and supplied-interface results.

Current continuation point: [checkpoint 0.0.43](CHECKPOINT_2026_09_30_CONCRETE_METADATA.md).

## Concrete construction and decision (0.0.44)

## Actual construction and decision

ConcreteCapped constructs the actual concrete adjacency once, prepares the native
rank table once, scans those cells to compute a sufficient maximum, and reuses
the same table for metadata assembly. It retains the cap and concrete metadata
with exact edge correspondence and totality. A supplied compiled mask Program
has computed cap at most N+1 and at most 92*N*T+2 vertices. Neither a cap nor a
rank table nor a completed graph is supplied to this constructor.

ConcreteSolverData transposes the actual outgoing rows and stores their lengths
in degree arrays. Every occurrence is preserved, including duplicate edges.
Predecessor membership is equivalent to the actual semantic edge relation;
multiplicities agree exactly, all predecessor indices are bounded and every
initial outdegree is positive. The predecessor mass equals the exact original
concrete edge occurrence count. No supplied inverse graph is used.

ConcreteDecision directly uses those native fields with the existing generic
counted schedule, queue, residual-counter and labelled-attractor primitives.
Owners and colours are direct metadata-array reads. The initial position comes
from the actual concrete state directory. No executable definition calls a
semantic bundle view, erases the concrete vertex list, or executes the reference
constructor. Proof-only views share actual directory, metadata and solver arrays.

The generated schedule, labelled solver and final Boolean/counter pair refine
the checked reference solver exactly. Every vertex is labelled; true/false labels
characterize the corresponding winning regions. With the compiled Program and
the actual label-reader agreement, the Boolean is true exactly when the CGS
satisfies the original concrete-mask ATL formula, and false exactly when it does
not. prepareAndRunTimed performs one full graph/solver-data construction followed
by one solve-and-answer call and charges both returned counters plus its wrapper.

## Lean-checked source bounds

Let r=p.store.next, N=inputNodeCount f, T=ConcreteVertices.volume C,
U=PositionDirectory.scanUnit d, V=ParentOffsets.scanUnit tagPrice,
E=ConcreteEdges.edgeBudget a d, J=IndexedAdjacency.edgeUnit adj,
A=c.reserveCell+c.push+19, G=ConcreteAdjacency.blockBudget c kp equal a k d tag adj,
MC=OriginMetadata.extraConstant m copyCell, MQ=OriginMetadata.extraCoefficient m copyCell,
R=RankCap.scanUnit m, SC=OriginSolverData.extraConstant pred deg,
SQ=OriginSolverData.extraCoefficient pred deg. Label queries cost at most k.

- Cap construction adds exactly 3+R*r to the metadata constructor at that cap.
- Capped construction costs at most
  51+2*(U+V)+2*E+2*adj.initCell+4*J+MC+(2*A+10+4*G+MQ+2*R)*N*T.
- Solver-data preparation adds at most SC+SQ*N*T.
- Let W=OriginLabelledSchedule.vertexUnit g propagation labels,
  F=CounterPropagation.arcUnit propagation and
  H=OriginPrioritySchedule.bucketUnit g propagation.
  For initial-position prices i and label-array prices l,
  DC=28+i.key+i.read+l.read+2*W+4*F+6*H and DQ=92*W+440*F+2*H.
- Solve-and-answer on the prepared concrete bundle costs at most DC+DQ*N*T.
- Full concrete preparation plus decision costs at most
  52+2*(U+V)+2*E+2*adj.initCell+4*J+MC+SC+DC+
  (2*A+10+4*G+MQ+2*R+SQ+DQ)*N*T.

All bounds concern the same returned executable result with explicit abstract
source-operation prices. Metadata access prices retain the existing wrapper
convention. Backend allocation, copy-on-write, bit and heap costs are separate.

## Remaining scope

The Program, prepared concrete model tables and counted label reader remain
supplied. The compiled-Program specialization does not run or charge formula
compilation. Complete model/formula/label input preparation through this concrete
decision and its full O(L+NT) execution certificate remain open. The old
supplied-interface entries and all 115 prior proof modules remain unchanged.
PATH1, both main branches, pins, verifier/workflow, Python and manuscript are fixed.

## Continuation

Compose actual mask formula compilation, concrete model/transition/cache preparation and dense label preparation with ConcreteDecision.prepareAndRunTimed. Prove original-input satisfaction and the aggregate same-result O(L+NT) source bound under the explicit finite fixed-agent contract. Preserve the old supplied-interface results and distinguish backend/encoding obligations.

Current continuation point: [checkpoint 0.0.44](CHECKPOINT_2026_09_30_CONCRETE_DECISION.md).

## Complete concrete coded-input decision (0.0.45)

## Complete concrete execution

`ConcreteInputDecision.runTimed` compiles the supplied native-mask formula,
prepares the supplied transition rows and coalition caches, prepares the supplied
dense Boolean label cells, then calls concrete graph construction and decision.
Each stage executes once, passes its actual returned value forward and contributes
its counter. The final wrapper adds four units. There is no supplied runtime
Listing, label callback, compiled Program, prepared model, arena, rank, cap,
predecessor graph, strategy or winner. The prepared label reader is charged
`inputLabels.read+3`, rather than an assumed unit callback price.

True is equivalent to satisfaction of the original concrete-mask ATL input;
false is equivalent to its negation. `correct_cost` certifies semantics and cost
of the same returned Boolean/counter pair. The semantic CGS, representation
agreement and label agreement are part of the theorem's typed input contract.

## Explicit source bounds

Let a be agent count, N coded formula node count, L the actual supplied Boolean
cell-list length and T the actual supplied transition cell mass. The theorem
`volume_eq_input_mass` identifies T with the CGS joint-profile volume. The source
bound is C0(a,c)+Cl(c)*L+C1(a,c)*N*T. The coefficient definitions are in
ConcreteInputPrices; model primitives retain ConcreteModel's unit convention,
while all remaining source primitive prices are explicit.

At the established unit convention (including metadata wrapper costs):

```
C0(a) = 851 + 64*a + 14*a*a
Cl = 5
C1(a) = 64539 + 13973*a + 1540*a*a + (51+32*a)*2^a
cost <= C0(a) + 5*L + C1(a)*N*T
```

The more precise separated bound keeps formula work 4*N and model preparation
(43+21*a+(51+32*a)*2^a)*T outside the construction/decision term
(64492+13952*a+1540*a*a)*N*T, with the same constant and label contributions.
Thus preprocessing is linear in T before absorption into N*T.

`runTimed_uniform` proves cost <= K(a,c)*(1+L+N*T), where
K(a,c)=C0(a,c)+Cl(c)+C1(a,c) is independent of input dimensions, formula and model.
This closes the concrete typed-input O(L+NT) source-counter composition for fixed
a and prices. It is an explicit uniform inequality, not a separate asymptotic
filter theorem. L here means dense label cells, not input bytes or bit length.
The exponential agent dependence is explicit; agents are not a free variable
hidden in the O constant. T is explicit joint-transition mass, not state count.

## Scope and remaining work

This result starts from typed concrete-mask syntax, finite dense identifiers,
state-ordered radix/successor lists and dense Boolean cells, with valid shape and
semantic agreement certificates. User-facing parsing, external-name conversion,
validation of untrusted bytes, backend allocation/copy-on-write and bit-cost
realization are outside this source model. Runtime strategy extraction, Python
reconciliation and manuscript revision are separate. No native wall-time or
byte-space certificate follows from these source counters.

The old supplied-interface pipeline and its 52111 coefficient are unchanged;
that coefficient must not replace the new concrete coefficient C1(a). Legacy
unqualified full-execution/M1 flags remain false; new explicitly scoped concrete
coded-input source flags record this closed composition. Both transition and
coalition preparation now feed the actual final concrete decision.

## Continuation

The preparation/composition step requested after 0.0.44 is complete. Next, audit
and consolidate the theorem inventory and manuscript-facing statement around
this exact finite explicit fixed-agent input contract, including parameter
comparisons and representation assumptions. A backend cost refinement or runtime
strategy extraction would be a distinct extension; do not repeat the now-closed
model/formula/label integration task. Keep PR draft and preserve PATH1/main,
pins, workflow, verifier, Python and manuscript unless separately authorized.

Current continuation point: [checkpoint 0.0.45](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md).
