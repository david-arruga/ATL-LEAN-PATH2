# PATH2 selected Lean layer — checked status

Checked source: `ddb4621f5c9d74035a6506c1adeddef64612609c`.
[CI run 35880660191](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35880660191) succeeded with Lean 4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.
Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exited 0.
The verifier accepted exactly **164 selected declarations**, all within
`propext`, `Classical.choice`, and `Quot.sound`. This is a selected audit, not
an inventory of every theorem in the dependency closure.

## Checked semantic and finite-graph chain

| Layer | Checked result |
| --- | --- |
| Compiler rank | Formula and occurrence-Program rank/descent on executable supports |
| Origin arena | Concrete validity/edges, totality and bounded-round recolouring witness |
| Origin/shared | Local successor lifting/erasure and global Accept Büchi winning equivalence |
| Büchi/weak | Same positional and historical winning strategies for both players; equal winning regions |
| Shared/indexed | Explicit two-way positional Accept winning transport through the closed vertex listing |
| Initial input | Origin weak victory iff compiled ACG acceptance iff coded ATL meaning |
| Initial ATL | Origin weak victory iff the original ATL formula holds at the initial CGS state |
| Origin enumeration | Listed vertices iff valid; listed successors iff legal edges; finite valid subtype |
| Origin output size | Vertex-list length at most `92*N*T+2`; edge-list length at most `220*N*T+2` |
| Prepared program | Array indexed by existing allocation identifiers; exact original node/schema/acceptance values |
| Support-query counter | Prepare once, then actual ordered support computation; bound linear in program size plus query count under explicit prices |

The existing `Path2.WeakAcceptance.atl_weak_initial_iff_models` and its
coded-input/ACG-acceptance versions are unchanged. Their finite-CGS contract
requires an explicit complete listing and Boolean labels matching `C.labeling`.
The coded `Input` is the executable-facing front end; abstract ATL coalitions
use the inherited logical encoding. The ACG Program remains an intermediate
object, and PATH1 solver correctness is used propositionally as a semantic
bridge, without invoking that solver in a PATH2 execution.

## Origin enumeration and bounds

All **37 enumeration/size theorem declarations** remain selected: 15 in `OriginEnumeration`
and 22 in `OriginSize`. Principal statements are:

- `Path2.OriginEnumeration.mem_vertices_iff_valid`
- `Path2.OriginEnumeration.valid_vertices_finite`
- `Path2.OriginEnumeration.mem_successorList_iff_edge`
- `Path2.OriginEnumeration.successors_closed`
- `Path2.OriginEnumeration.successorList_total`
- `Path2.OriginEnumeration.mem_edges_iff`
- `Path2.OriginSize.compiled_vertices_length_le`
- `Path2.OriginSize.compiled_edges_length_le`

Enumeration traverses each program state at each listed CGS state. It creates
auxiliary vertices only from actual generated supports and their local schema
atoms. It then lists the relevant coalition/complement moves. It does not
enumerate the full Cartesian origin-vertex type or scan all possible supports.
Successor lists have exact edge membership; every successor of a listed vertex
is listed, and every valid vertex has a successor.

Let `Q = (programStateList p).length`, `N = inputNodeCount f`,
`d_s = jointMoveCount C s` and `T = moveVolume C E = sum_s d_s`.
The proved bounds count repeated entries, and thus also bound distinct graph
elements. No duplicate-free indexed representation is asserted.

| Quantity | Proved upper bound |
| --- | --- |
| Local generated supports | `2` |
| Local schema atoms filtered to one support | `5` |
| Vertex entries per `(q,s)` block | `23*d_s` |
| Outgoing edge entries per `(q,s)` block | `55*d_s` |
| All vertex entries | `23*Q*T+2` |
| All edge entries | `55*Q*T+2` |
| Compiled vertex entries, using `Q <= 4*N` | `92*N*T+2` |
| Compiled edge entries, using `Q <= 4*N` | `220*N*T+2` |

The response-row proof uses the checked product identity between coalition
and complementary coalition move counts and `d_s`. It sums those rows locally,
rather than multiplying all vertices by a global maximum degree. Constants
include silent-atom vertices, empty supports, surrender edges and both sinks
of the actual implemented presentation. They are deliberately loose and are
not imported from the reduced manuscript arena.

## Prepared program and support-query execution

All **22 new theorem declarations** are selected: 14 in `IndexedProgram` and
8 in `IndexedSupports`. The former constructs an array from the actual
`Program.store.rows`, reserving the cached capacity and pushing each row once
in allocation order. `packRowsTimed_lookup` proves exact equality with
`ATLExecutable.lookupRow` for every natural index, including out-of-range
indices. Valid `Fin` reads have no default or fallback. Signed nodes, emitted
schemas and accepting bits match the original Program.

`supportTimed` uses one prepared-array read and then runs inherited emission,
transition evaluation, candidate generation and pruning. Its list is exactly
`programSupportList`, including order and multiplicity. `prepareAndQueryTimed`
constructs the table once and shares it across all supplied query rows. Its
value and counter belong to that same computation; it does not call the
reference support implementation or scan source rows at each query.

Write `R = p.store.next`, `M = qs.length`, `a` for the array prices and `c` for
the existing support primitive prices. The checked local budget is

```
K(a,c) = 103 + a.read + c.flip + 5*c.letter + 5*c.resolve
         + 2*c.union + 8*c.subset.
```

| Execution component | Checked counter bound |
| --- | --- |
| Prepare the node table | exactly `2 + (a.reserveCell+a.push+3)*R` |
| One support query on a prepared table | at most `K(a,c)` |
| Prepare once and answer `M` queries | at most `4 + (a.reserveCell+a.push+3)*R + (K(a,c)+3)*M` |
| Same batch for compiled input | replace `R` by `2*N`, with `N = inputNodeCount f` |

For illustration, assigning unit prices to every listed primitive gives
`K=125` and the compiled-batch bound `4+10*N+128*M`, by substitution in the
general theorem. The prices are explicit abstract charges, not measured
durations or proved machine/allocator costs. Fixed-size record/Boolean/Nat
work follows PATH1's unit-operation model. Compiling the supplied Program and
preparing the query list and CGS callbacks/data are outside the batch; the
compiled-input theorem specializes the budget without charging compilation.
Those costs must be added before claiming a complete model-checker bound.

The inherited per-query budget contained `4*R`; the checked indexed version
does not. This is the specific repeated traversal removed in this block.

Principal new statements:

- `Path2.IndexedProgram.packRowsTimed_lookup`
- `Path2.IndexedProgram.prepareTimed_cost`
- `Path2.IndexedProgram.prepareTimed_compiled_bound`
- `Path2.IndexedProgram.schema_eq`
- `Path2.IndexedProgram.accepting_eq`
- `Path2.IndexedSupports.supportTimed_value`
- `Path2.IndexedSupports.supportTimed_bound`
- `Path2.IndexedSupports.prepareAndQueryTimed_value`
- `Path2.IndexedSupports.compiled_prepareAndQueryTimed_bound`

## Remaining obligations

Concrete origin finiteness and output-volume accounting are now closed. A
linear number of produced entries does not prove linear execution time.
The prepared-array path now supplies exact program/schema access and a
support-query counter. Integrating that path into the graph builder, preparing
the queries/CGS data, justifying concrete primitive prices, move/transition
access, graph index assignment and duplicate handling remain open. In
particular, global linear searches per edge or quadratic deduplication would
not follow from this result.

The next bounded implementation block should consume one prepared program
table while generating the per-state graph blocks, assign direct vertex
indices and prove edge correspondence while counting actual operations. Then
formalize efficient weak solving and compose correctness and costs into the same-execution
`O(L + NT)` certificate under the agreed explicit, fixed-agent contract.

`whole_execution_cost_certificate=false` remains intentional. The full written
`m1_complete` flag is also left unchanged: this checkpoint proves the stated
finite weak-reduction ingredients for the implemented graph, but has not
reconciled every clause/numerical constant of the manuscript's reduced
presentation. That reconciliation is separate from the remaining algorithmic
cost obligations. No Python model-checker experiment or runtime benchmark was
performed. The manuscript remains v0.02.

See the [checkpoint](CHECKPOINT_2026_09_23_INDEXED_PROGRAM.md) and
[retained selected audit](evidence/indexed-program-ci/audit.json).
