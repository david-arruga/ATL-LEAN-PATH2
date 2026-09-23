# PATH2 selected Lean layer — checked status

Checked source: `61abd58b293735acd670beeee3818291a34a2955`.
[CI run 35884257336](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35884257336) succeeded with Lean 4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.
Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exited 0.
The verifier accepted exactly **204 selected declarations**, all within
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
| Prepared vertex construction | Complete actual origin vertex list; exact order/multiplicity equality and weighted counter |
| Occurrence numbering | Consecutive position addresses with erasure, lookup, bounds and injectivity laws; composed `O(N*T)` counter |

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

All **22 indexed-program/support theorem declarations** remain selected: 14 in `IndexedProgram` and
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

## Prepared origin construction and occurrence addresses

All **40 new theorem declarations** are selected: 26 in `PreparedOrigin` and
14 in `OriginOccurrenceIndex`.

`PreparedOrigin.verticesTimed` prepares the node array and signed program-state
list once. It then traverses the listed CGS states and program states, actually
computing local supports, the schema atom list, support-membership filters,
the appropriate coalition/complement move lists and all concatenations. Its
value is exactly `OriginEnumeration.vertices`, including order, multiplicity
and both sinks. It uses no completed-support oracle or global deduplication.
No separate preconstructed query list is an input to this constructor.

`successorPrepared` uses the prepared table in the state/support rows and
retains the existing move/response code in the other cases. Its lists equal
`OriginEnumeration.successorList`; membership is equivalent to the existing
edge relation on valid vertices. This is a semantic correspondence theorem,
not a bound on the cost of producing or indexing every edge row.

For prices `c`, define the checked per-block budgets from the implementation:

```
D = 7 + c.moves + c.support.flip
A = c.arrays.read + 58 + c.support.flip + 5*c.support.resolve
H = 100 + 5*c.member + 5*D
B = IndexedSupports.supportBudget c.arrays c.support + A + 2*H + 78
```

With `R = p.store.next`, `Q = (programStateList p).length` and
`T = moveVolume C E`, the counted vertex constructor satisfies

```
cost <= 12 + (c.arrays.reserveCell+c.arrays.push+19)*R
           + (5+(B+211)*Q)*T.
```

The proof sums local work weighted by each state's joint-move count; it does
not multiply the complete vertex count by a global maximum degree.

`numberFromTimed base xs` visits each emitted entry once and assigns
`base+i` to position `i`. Its exact counter is `1+5*xs.length`, charging the
list step, identifier increment, pair, cons and continuation. The position
law, erasure, bounds, address injectivity and disjoint interval properties are
proved. Combining it with the actual constructor gives, for coded input:

```
cost(numberedVerticesTimed) <= 24 + K(c)*N*T
K(c) = 2*(c.arrays.reserveCell+c.arrays.push+19)+5+4*(B+326).
```

Here `N = inputNodeCount f`. The proof uses the existing compiler size bound,
positive input size, and a proved `T >= 1` from the CGS initial state and move
nonemptiness. With every listed primitive price assigned one, substitution
gives `B=568`, `K=3623`, hence `24+3623*N*T`. These constants are conservative
counter bounds, not benchmarks or bounds on physical Lean execution time.

These are occurrence identifiers. Different positions may contain the same
semantic vertex, so no canonical inverse from a raw origin vertex to its ID
is asserted. List `getElem` in the position theorem is a specification, not an
executable constant-time decoder or a search used by the construction.

Principal new statements include:

- `Path2.PreparedOrigin.verticesTimed_value`
- `Path2.PreparedOrigin.compiled_verticesTimed_bound`
- `Path2.PreparedOrigin.mem_verticesTimed_iff_valid`
- `Path2.PreparedOrigin.mem_successorPrepared_iff_edge`
- `Path2.OriginOccurrenceIndex.numberFromTimed_at`
- `Path2.OriginOccurrenceIndex.address_injective`
- `Path2.OriginOccurrenceIndex.address_disjoint`
- `Path2.OriginOccurrenceIndex.numberedVerticesTimed_erase`
- `Path2.OriginOccurrenceIndex.compiled_numberedVerticesTimed_linear`

## Remaining obligations

The complete origin vertex list and its occurrence numbering now have a
same-execution linear counter under explicit primitive prices. The input
Program, CGS Listing and label callbacks remain supplied inputs. Compilation,
preparing the CGS/labels/move-access representation and justifying primitive
prices must be included when composing the whole-execution bound.

Next construct indexed successor rows with direct destinations. Choose and
justify local canonical representatives, or retain duplicate occurrences with
a proved game/strategy correspondence. Resolve state, support, atom and move
addresses without whole-vertex-list scans, and account for transition queries,
row generation and any deduplication. Then complete efficient weak solving
and compose one actual `O(L+NT)` execution.

`efficient_origin_construction_cost_checked=false` still refers to the FULL
graph, including indexed edge construction. The new vertex-only counter and
occurrence-address flags are true. `whole_execution_cost_certificate=false`
and the full written M1 flag remain unchanged. The manuscript stays v0.02;
its reduced-presentation reconciliation remains separate from these results.
No runtime benchmark or Python model-checker experiment was performed.

See the [checkpoint](CHECKPOINT_2026_09_23_PREPARED_ORIGIN.md) and
[retained audit](evidence/prepared-origin-ci/audit.json).
