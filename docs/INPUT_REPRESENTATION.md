# Input representation boundary

This note records the directed interface audit following checkpoint 0.0.28.
It does not replace the academic manuscript or claim complete input-cost closure.
The historical generic `InputDecision` entry and its theorems are unchanged.

## Interfaces actually consumed

| Interface | Current executable use | Remaining representation obligation |
| --- | --- | --- |
| `Input P (CoalitionCode Agt)` | Normalize and compile the supplied syntax once | Parse/encode atoms and coalition payloads; justify their representation prices |
| `Listing.states` | Complete no-duplicate list, with states already `Fin n` | Construct/load the list; account for any conversion from external identifiers |
| `Listing.coalitions` | Complete list of Boolean masks in the inherited listing contract | Supply an executable finite-mask enumeration without silently treating an arbitrary function as constant-cost |
| `Listing.moves A s` | Fetch a coalition move list during vertex construction and response generation | Generate/cache complete no-duplicate lists and justify lookup and code-access prices |
| `letter s p` | Evaluate atoms during support construction | The new dense-label entry prepares a cell array and charges its actual arithmetic/read wrapper |
| `C.tau s (combineCodes ... )` | Compute response destinations during indexed-edge generation | Global directory preparation and state/profile access are checked in 0.0.31; actual decision integration and concrete combination costs remain open |
| Array and natural-number primitives | Prices passed through construction and solving | Realize the stated abstract prices in a specified backend/word model |

`CoalitionCode Agt` is a Boolean-valued function. `CoalitionMoveCode C A s`
is a dependent function returning a legal local move for each selected agent.
The existing semantic finiteness proofs do not by themselves specify the cost
of obtaining these functions or evaluating them. Likewise `Listing.moves` and
`C.tau` are not implementation-cost certificates merely because Lean accepts
their types.

The input design uses finite coalition masks and mixed-radix joint-profile
indexing. Checkpoint 0.0.30 now checks concrete indexing/decoding,
complete no-duplicate joint enumeration (without an enumeration counter), and
per-state transition-row preparation/lookup. Checkpoint 0.0.31 adds the global
directory, aggregate cell mass and preparation/query counters. Coalition listings
and input-to-decision integration still require implementation and proof. This
note does not mark the complete candidate design as verified. The checked
profile/row counters retain agent-count dependence explicitly.

### Candidate sizing for the next move component (not Lean-checked here)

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
has an agent-count factor. This is a written cardinality calculation only,
not yet a bound for an implemented enumerator. Fixed `a` would make these
factors constants; a growing `a` would not.

The transition input design stores one successor per full joint profile,
with state offsets and mixed-radix profile addresses. Checkpoint 0.0.30 closes
the profile bijection, valid row addresses, complete no-duplicate joint
enumeration, semantic agreement with `combineCodes` and `C.tau`, and the
per-row preparation/query counters. Checkpoint 0.0.31 adds an array of row descriptors with direct dense-state
access and aggregate preparation costs. Coalition enumeration costs and actual
pipeline integration remain open.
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
inputs, dense-state/proposition conversion, movement tables and transition
preparation remain open. A subsequent complete representation must define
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
