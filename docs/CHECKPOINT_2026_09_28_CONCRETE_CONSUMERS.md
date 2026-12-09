# PATH2 concrete model and local origin consumers — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `f088086186c52dc284a4cf0a5ce79b8b7f063279` (0.0.35).
- Lean-checked source: `65ab70a57632644c594563a1cf74bef8c9a4b5d5`.
- Source tree: `593a830cb19afd7873fc9df06cf86d1475c14e07`.
- [Successful CI 36431706738](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36431706738), job `108959260260`.
- Artifact `path2-m1-l0-36431706738-1`, ID `10973484487`.
- GitHub-reported archive SHA-256: `6a1191ee50d089876b02ff6dbdf5e51b4cf977e0b326361a6064765b8120d69e`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.36; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**97 preceding proof modules are byte-identical** to the starting head. Three
modules and **29 selected declarations** are added, retaining all 1045 preceding
selections. There are now **100 proof modules and 1074 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
The selected inspection was reparsed against its exact inventory, allowing only
`propext`, `Classical.choice` and `Quot.sound`. The committed
[audit](evidence/concrete-consumers-ci/audit.json) retains all selected reports
and exact source/run identifiers. This is not an inventory of every theorem
in the dependency closure. Lean compilation runs in GitHub Actions because no
local Lean executable is available. The artifact digest is metadata, not an
independently recomputed checksum; the audit survives artifact expiration.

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

## Compilation history

- `3f0b8266a2c8047ad305d6dc06b4786413dc26f4`, CI `36428200424`: failure. Instantiate both dependent type-equality arguments in the reference Listing's completeness and no-duplicates proofs. Algorithms, counters and all 29 selected statements unchanged.
- `5e607e1152d1e37a6531c711f59d17fb5808aaeb`, CI `36429292880`: failure. Replace dependent simplification in referenceListing_aligned with an explicit mask-equality transport lemma proved by equality elimination. All runtime definitions, counters and 29 selected statements unchanged.
- `3221663c7420543bdb6592c0c9994bec02a655fc`, CI `36430396199`: failure. ConcreteModel compiles. Instantiate concrete map value/cost equalities for complement choices, expose definitional flip transports explicitly, and use the same explicit response traversal pattern. Give the destination membership witness its full type. Runtime algorithms, counters and all 29 selected statements unchanged.
- `65ab70a57632644c594563a1cf74bef8c9a4b5d5`, CI `36431706738`: success. All 100 proof modules compile and all 1074 selected reports pass. All 97 preceding proof modules and 1045 preceding selections retained. Corrections only make new dependent proofs explicit; algorithms, counters and selected statements unchanged.
