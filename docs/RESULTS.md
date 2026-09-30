# PATH2 selected Lean layer — checked status

Current paper-facing contract: [MAIN_RESULT.md](MAIN_RESULT.md); exact supporting
declarations: [MAIN_RESULT_CLAIMS.json](MAIN_RESULT_CLAIMS.json). Documentation
checkpoint 0.0.46 adds no Lean result and preserves the checked 0.0.45 source.

The sections below describe successive construction and solver layers. Later
sections close obligations left open at earlier checkpoints. The latest
component composes actual native-mask formula compilation, concrete model/cache
preparation and dense-label preparation with concrete construction and final ATL
decision. The same returned result satisfies ATL correctness and an explicit
uniform O(L+N*T) source counter at fixed agents/prices for typed dense explicit
inputs. Backend/encoding and manuscript/Python scopes remain separate.

Checked source: `5ef6a401c92819ed90774bbdc88d3a544fa123cb`.
[CI run 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618) succeeded with Lean 4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.
Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exited 0.
The verifier accepted exactly **1356 selected declarations**, all within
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
| Winning labels | Actual final labels characterize both positional winning regions exactly |
| Initial Boolean | Executable solve-and-query answer iff compiled ATL satisfaction |
| Solve-and-query counter | Unit bound `395+16806*N*T` on the constructed game; construction separately charged |
| Combined construction and decision | Same-result correctness and unit source counter `801+52047*N*T` |
| Coded-input compilation and decision | Actual Program reuse, ATL correctness and unit source counter `803+52051*N*T` |
| Dense label input and decision | Actual prepared array reuse, ATL correctness and unit source counter `807+5*n*k+52111*N*T` |
| Mixed-radix joint profiles | Inverse arithmetic indexing, exact jointMoveCount, complete no-duplicate enumeration and unchanged CGS semantics |
| Prepared transition row | Actual array preparation/query, CGS correspondence and unit same-result counter `9+10*a+5*D` |
| Global transition directory | Ordered row preservation, two indexed reads per query, exact moveVolume mass and preparation bound `3+(15+4*a)*T` |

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
elements. These reference lists can contain duplicates. The canonical enumeration below is separately proved duplicate-free; the constructed adjacency layer is described below.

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

All **40 prepared-origin/occurrence theorem declarations** remain selected: 26 in `PreparedOrigin` and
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

## Canonical origin vertices and unique position meanings

All **52 canonical-enumeration/index theorem declarations** remain selected: 8 in `LocalUnique`, 19 in
`OriginCanonical`, 14 in `CanonicalConstruction` and 11 in `CanonicalIndex`.

The chosen duplicate-handling route is local canonicalization. `uniqueTimed`
recursively retains the first occurrence and filters later copies. Its value
preserves membership, has no duplicates and has no greater length. For input
length `m` its checked counter is at most `1+(k+8)*m*m`, where `k` prices the
equality predicate. This quadratic routine is applied only to the at-most-two
support entries and at-most-five filtered schema atoms. It is never applied
to the global vertex list. The existing Listing contract already supplies
duplicate-free CGS-state and move lists.

`OriginCanonical.vertices_nodup` combines local uniqueness with tags proving
that distinct source, support and atom blocks are disjoint. Membership is
exactly the old valid-vertex predicate. The original semantic successor rows
remain closed in this list, and edge-list membership is the original `Edge`
relation. Vertex owners and priorities remain those of the same raw semantic
vertices. The old enumeration and its exact ordered-output results are
retained; canonical output has the same membership, not the same multiplicity.
Repeated edge entries from distinct moves with the same outcome are allowed.

`CanonicalConstruction.verticesTimed` actually prepares the Program array and
signed-state list, computes supports/atoms, deduplicates the bounded local
lists and emits the complete canonical list. Its output equals the canonical
reference list. Traversals, filters, equality-predicate calls, move access,
concatenations and numbering are counted under the stated primitive prices.

With `c.base` the preceding prepared-origin prices, define

```
H = 200 + 5*c.base.member + 5*PreparedOrigin.choiceBudget(c.base)
        + 25*(c.atomEq+8)
B = IndexedSupports.supportBudget(c.base.arrays,c.base.support)
        + PreparedOrigin.atomsBudget(c.base) + 2*H + 100 + 4*(c.supportEq+8).
```

The constructor has counter bound
`12+(reserveCell+push+19)*R+(5+(B+211)*Q)*T` and output length at most
`23*Q*T+2`, where `R=p.store.next`, `Q=2*R` and `T=moveVolume C E`.
The actual construction followed by numbering satisfies

```
cost <= 24 + K(c)*N*T
K(c) = 2*(c.base.arrays.reserveCell+c.base.arrays.push+19)+5+4*(B+326).
```

With all primitive prices one, substitution gives `H=475`, `B=1276` and
`K=6455`. The larger conservative constant includes local canonicalization;
the asymptotic counter remains linear. This is not a physical runtime or
bit-complexity result. Compilation and preparation of supplied CGS data,
labels and primitive representations remain outside this entry point.

`CanonicalIndex.decode_bijective` proves that positions `Fin vertices.length`
biject with valid origin vertices. `edge_destination_unique` proves existence
and uniqueness of a position for every legal edge target. Both are proof
specifications: the decoder uses list indexing, and no efficient inverse is
implemented or hidden as an oracle.

`programSlot(q)=2*q.nodeId+sign(q)` and, for an explicitly dense CGS state
`s : Fin n`, `blockSlot(s,q)=s*(2*R)+programSlot(q)` are bounded and injective.
These are direct keys for a directory of state-block starting offsets.
They are not themselves the offsets of variable-sized blocks. The following
layer constructs the state-block directory values; local child offsets and
complete transition-row generation remain separate obligations.

## Constructed state-offset directory and direct state queries

All **23 state-directory theorem declarations** remain selected: 9 in `PositionDirectory`
and 14 in `OriginStateDirectory`.

The new executable entry point takes `C : CGS P Agt (Fin n)`. This is an
explicit dense-state representation contract, not a new hypothesis imposed on
the preceding semantic theorems. The supplied complete/no-duplicate Listing
may enumerate those states in any order. Converting an arbitrary state type
to this representation, and charging that conversion, remain obligations.

`OriginStateDirectory.prepareTimed` runs the actual counted canonical vertex
constructor, initializes an array of `n*(2*R)` optional offsets, and scans the
returned list once. On a state vertex `(q,s)` it writes the current list
position to cell `blockSlot(s,q)`; other vertex kinds only advance the position.
Thus directory cells contain actual variable-sized block starts even when
the Listing order differs from the numerical state order.

The generic scanner proves that a recorded position survives the remaining
scan when nonempty keys determine their source values and the input is
duplicate-free. Both premises are proved for the actual canonical vertices.
`Bundle` retains the vertex list and array together with erased correctness
proofs. It receives no completed-offset oracle and executes no vertex search.

`stateIndex` computes the arithmetic key and reads one array cell. Its
`Option.get` is justified by the proved presence of every state vertex; there
is no fallback index. `stateIndex_decode` and `queryTimed_decode` prove that
the returned canonical position denotes exactly the requested `.state q s`.
The list lookup in the decoding statement remains proof-only. The executable
query does not run that decoder or traverse a list.

Let `u = c.directory.key + c.directory.write + 6`, with explicit primitive
prices. The scan conservatively charges a write on every item, including
non-state vertices. For a supplied list `xs` and `m` directory cells:

| Operation | Checked counter or size bound |
| --- | --- |
| Scan from any starting directory | exactly `1+u*xs.length` |
| Initialize and scan | exactly `3+initCell*m+u*xs.length` |
| State query on a prepared bundle | exactly `key+read+8` |
| Allocated directory cells | exactly `n*(2*R)`; at most `4*N*T` for compiled input |

Write `B = CanonicalConstruction.stateBudget(c.vertices)` and
`D = B+211+c.directory.initCell+23*u`. The SAME execution constructing the
canonical vertices and their state directory has checked bound

```
cost <= 17+2*u + (reserveCell+push+19)*R + (5+D*Q)*T
     <= 17+2*u + K(c)*N*T
K(c) = 2*(reserveCell+push+19)+5+4*D.
```

Here `R=p.store.next`, `Q=2*R`, `N=inputNodeCount f` and `T=moveVolume C E`.
The proof establishes `E.states.length=n<=T`; array initialization is therefore
included in the linear bound. Unit substitution gives `u=8`, `D=1672` and
`33+6735*N*T`, with query counter `10`. These are source-operation counters,
not benchmarks, allocator/copy-on-write theorems or bit-complexity bounds.
Fixed primitive prices remain an explicit representation obligation.

## Constructed auxiliary parent offsets

All **27 parent-offset theorem declarations** remain selected: 12 in `ParentOffsets` and
15 in `OriginParentOffsets`.

The canonical list has preorder structure: a state precedes its supports,
each support precedes its atoms, and each modal atom precedes its move choices.
`ParentOffsets.scanTimed` uses three optional references for the current
state, support and atom. Every output entry retains its own numerical address,
its vertex and its optional parent's numerical address and vertex. Constructor
tags select and update these references. No payload equality, list search,
subtree-length computation or supplied offset map runs in this scan.

The generic proof separates two properties. `scanTimed_sound` proves that the
own address and every stored parent address refer to the corresponding values
in the actual input list, with each parent strictly before its child.
`scanTimed_parents` relates those references to an explicitly specified parent
function when the preorder follows that function. `vertices_follow` proves
this premise for the actual canonical origin blocks and their concatenation;
it is not an additional assumption on callers of the combined preparation.

| Auxiliary vertex | Recorded parent | Original arena edge |
| --- | --- | --- |
| Support | Its `(q,s)` state | `state_support` |
| Atom | Its support in that state | `support_atom` |
| Box choice | Its box atom | `atom_box_choice` |
| Diamond choice | Its diamond atom | `atom_dia_choice` |

`prepareTimed_parent_spec` proves every recorded parent link is an original
arena edge and both addresses have the claimed list values.
`prepareTimed_auxiliary_complete` covers every valid auxiliary vertex and its
structural parent. States and sinks have no structural parent. These are
addressed parent records in canonical vertex order; adjacency rows and the
other edge families are not yet emitted by this layer.

`OriginParentOffsets.prepareTimed` calls the actual state-directory constructor
once, scans its returned list once and retains both the bundle and parent
records. Erasing the record metadata gives exactly the bundle's vertex list.
The existing direct state queries remain available on that retained bundle.
The composed entry point inherits the explicit `CGS P Agt (Fin n)` contract;
the preorder and parent-edge proofs themselves work with the preceding general
finite-state presentation.

Let `u = c.directory.key+c.directory.write+6`, `w = tagPrice+20`,
`A = reserveCell+push+19`, and `D = OriginStateDirectory.blockBudget(c)`.
The scanner has exact counter `1+w*xs.length` and emits `xs.length` records.
The combined actual execution has checked bound

```
cost <= 20+2*u+2*w + A*R + (5+(D+23*w)*Q)*T
     <= 20+2*u+2*w + (2*A+5+4*(D+23*w))*N*T.
```

Thus vertex construction, directory initialization/filling and auxiliary-parent
annotation together remain `O(N*T)` for fixed explicit primitive prices.
Unit substitution gives `u=8`, `w=21`, `D=1672` and `78+8667*N*T`.
This is an upper bound for the instrumented source counter. Backend allocation,
reference representation, arithmetic bit cost and primitive prices remain
separate obligations. Compiler execution and preparation/conversion of supplied
CGS data are not included in this entry point's counter.

## Complete indexed edge-list construction

All **35 edge-list theorem declarations** remain selected across `OriginEdgeMass`,
`OriginEdgeTargets` and `OriginIndexedEdges`.

`OriginIndexedEdges.prepareTimed` constructs the canonical vertex list and
state directory, scans auxiliary parents, counts the produced list to obtain
the two terminal addresses, and emits a list of numerical `(source,target)`
pairs. It retains the directory bundle. Each of these steps consumes the
actual result of the preceding step within the same execution.

Structural edges are emitted from each child's parent reference. Silent and
move-response targets use one direct state query; move responses actually
retrieve moves, combine coalition codes and apply `C.tau`. Every surrender
edge and both sink loops are included. Array/key operations, move retrieval,
complement, combination and transition charges are explicit. List lookups
in the correctness statements are proof-only; the emitter executes no search.

`prepareTimed_correspondence` proves membership equivalence between the
numeric edge list and the original `OriginArena.Edge` relation interpreted
through the returned vertex list. `prepareTimed_endpoints` proves both
addresses are in range. The canonical vertex list is unchanged. The edge
list returned by that entry point is ungrouped; the adjacency layer below
groups it into outgoing rows. No edge-list Nodup claim is needed for this
extensional correspondence.

Let `u=key+write+6`, `w=tag+20`, `A=reserveCell+push+19`,
`Dparent=OriginParentOffsets.blockBudget(c.preparation,c.tag)`, and

```
lookup = key+read+8
B = lookup+combine+transition+moves+flip+40
Dedge = Dparent+69+55*B.
```

Here `R=p.store.next`, `Q=(programStateList p).length=2*R`,
`N=inputNodeCount f`, and `T=moveVolume C E`, the sum of joint-move counts
over the listed CGS states.

The proof bounds the sum of reference successor lengths over the canonical
list by `55*Q*T+2`, using local move-pair accounting. Those successor lists are
proof weights; the implementation does not run their reference definitions.
The actual complete preparation satisfies

```
cost <= 34+2*u+2*w+2*B + A*R + (5+Dedge*Q)*T
     <= 34+2*u+2*w+2*B + (2*A+5+4*Dedge)*N*T.
```

With all explicit primitive prices equal to one, `B=54`, `Dparent=2155`,
`Dedge=5194`; substitution gives **`200+20823*N*T`**. This is the conservative
source-operation counter of the combined constructor, not a new output-size
bound or a measured runtime. The previous `92*N*T+2` and `220*N*T+2` statements
still concern reference enumeration sizes. Dense states `Fin n` and explicit
fixed primitive prices remain part of the executable contract. Compiler
execution, supplied CGS-data preparation, conversion, adjacency assembly and
solving are outside this entry point's counter.

## Constructed outgoing adjacency arrays

All **24 adjacency theorem declarations** remain selected across `IndexedAdjacency`
and `OriginAdjacency`.

`IndexedAdjacency.prepareTimed` initializes an `Array (List Nat)` with one
empty row per vertex and scans the input edge pairs once. For each pair it
reads the source row, prepends the destination and writes the updated row.
Source-bound proofs erase; no runtime vertex search, membership scan or row
append runs. Rows use reverse insertion order and can retain repeated targets.

The generic scan proves membership preservation from any starting rows. With
empty initial rows, row membership is equivalent to membership of the exact
source/destination pair in the supplied list. Valid input destinations imply
bounded output destinations. A row query performs one array read and returns
the stored list; it does not traverse or copy that list in the source model.

`OriginAdjacency.prepareTimed` calls the already verified indexed edge-list
preparation once. It counts that computation's returned vertices, uses the
count to initialize the adjacency array, and scans the actual emitted pairs.
It retains the state-directory bundle, the computed vertex count and the
outgoing adjacency array. No externally preassembled graph is an input.

The composed proofs establish:

- the same canonical vertex list and exactly one array cell per vertex;
- row membership iff the original `OriginArena.Edge` relation under the
  retained vertex-list interpretation;
- every stored target is below the cached vertex count;
- every vertex has at least one successor in its actual stored row;
- the same edge correspondence for the direct row-query result.

Let `V` be the actual vertex-list length and `M` the actual numerical edge-list
length, `I=a.initCell` and `U=a.read+a.write+8`. The generic constructor's exact
counter is `3+I*V+U*M`; row-query counter is `a.read+1`. These are explicit
source-operation charges. Backend allocation, list-reference handling,
array uniqueness/copy-on-write and machine bit costs remain representation
obligations.

For composition, the new proof bounds the existing numerical edge-list length
by `110*Q*T+4`, hence `440*N*T+4`. This conservative estimate follows from at
most twice the reference successor weight per parent record. It does not
change the edge emitter or enlarge its output. The earlier `220*N*T+2`
theorem continues to apply to its original reference enumeration.

Write `u=directory.key+directory.write+6`, `w=tag+20`,
`A=reserveCell+push+19`, `B=OriginIndexedEdges.edgeBudget(c)` and
`Dedge=OriginIndexedEdges.blockBudget(c)`. Then

```
Dadj = Dedge+23*(I+3)+110*U
cost <= 47+2*u+2*w+2*B+2*I+4*U + A*R + (5+Dadj*Q)*T
     <= 47+2*u+2*w+2*B+2*I+4*U + (2*A+5+4*Dadj)*N*T.
```

Here `R=p.store.next`, `Q=(programStateList p).length=2*R`,
`N=inputNodeCount f`, and `T=moveVolume C E`. The added work above the preceding
edge-list preparation is exactly `7+(I+3)*V+U*M`: it includes the counted
vertex-length pass, allocation and every inserted edge.

At unit primitive prices, `I=1`, `U=10`, `Dedge=5194`, `Dadj=6386`;
the composed bound is **`255+25591*N*T`** and the row-query counter is `2`.
The larger constant charges the added work while preserving `O(N*T)`.
It is not a measured runtime or a completed model-checker complexity result.
The executable contract remains `CGS P Agt (Fin n)` with a supplied complete
listing and fixed explicit primitive prices. Compiler/input preparation and
dense conversion are outside this entry point's counter.

## Constructed rank and vertex metadata arrays

All **22 rank/metadata theorem declarations** remain selected across `IndexedRank` and
`OriginMetadata`. The executable code computes the existing semantic ranks;
it does not change the rank function, priorities, graph or weak objective.

`IndexedRank.packTimed` visits the actual newest-first program rows, recursively
prepares the older rows and pushes one record per allocation ID. Each record
stores the exact semantic rank and both polarity acceptance bits. A row reads
at most two previously computed ranks. Formula reconstruction, coalition
denotation and semantic list lookup occur only in specifications/proofs.
The proof relates the actual table to `rowMeaning` and `programLabel` and
establishes exact rank/flag correspondence for every signed program state.

With rank-table array prices `m`, write

```
rowUnit = 2*m.read + m.push + 20
K = m.reserveCell + rowUnit
rank-table preparation counter = 2 + K*R
rank/flag query counter = m.read + 5.
```

Here `R=p.store.next`. The reserve uses the cached count. For a compiled input,
`R <= 2*N`, so preparation is linear in the coded input size under fixed
primitive prices. Both flags are computed from row constructor tags; the query
uses one bounded array read and selects the flag for the requested polarity.

`OriginMetadata.prepareTimed` calls the checked adjacency constructor once,
prepares the rank/flag table once, maps the returned canonical vertices to
owner/priority records, then packs those records into an array in the same
order. The map uses one rank-table read for a live origin and fixed work for
sinks. It does not run `programRank` or reconstruct a formula per vertex.
The result retains the actual adjacency bundle and a metadata array with one
record per vertex. Direct metadata queries use one bounded array read.

Correspondence is with `OriginArena.ownerAcc` and exactly
`OriginWeakGame.originPriority`, including every auxiliary vertex and both
sinks. Priorities are bounded by `2*cap+3`; they are nondecreasing along the
actual stored outgoing rows when `cap` bounds all program ranks. The earlier
compiled cap `N+1` meets that semantic condition. A complete game interface
and winning-strategy transport to this concrete array presentation are still
separate obligations.

Let `V` be the actual canonical vertex count and `H=m.read+28+copyCell`, where
`copyCell` is the explicit per-cell price of the `List.toArray` allocation/copy
primitive. Its charge uses the cached vertex count; no new length scan runs.
The exact same-execution composition is

```
metadata constructor counter = adjacency counter + 7 + K*R + H*V
                             <= adjacency counter + (7+2*H)
                                + (2*K+92*H)*N*T.
```

At unit prices, `K=24`, `H=30`: the additional bound is `67+2808*N*T`.
Together with the preceding adjacency bound, the constructor has conservative
counter **`322+28399*N*T`**. Metadata queries have counter `2`. This remains
`O(N*T)` under fixed prices; the constants are source-operation budgets, not
measured execution times or a finished model-checker complexity theorem.

The executable contract remains `CGS P Agt (Fin n)` with a supplied complete
listing. A `Program` and a numerical `cap` are inputs to this entry point.
The cost theorem does not include compilation, obtaining a sufficient cap,
input preparation or dense-state conversion. Nat arithmetic uses the agreed
fixed-word model; rank bit sizes for arbitrary shared Programs are not bounded
by this module. Backend array allocation/copy-on-write and the list-to-array
primitive price remain explicit representation obligations.

## Computed cap and constructed indexed weak game

All **29 computed-cap/game theorem declarations** remain selected: eight in `RankCap`, four in
`CappedOrigin`, two in `GameTransport`, fourteen in `ConstructedWeakGame`, and
the new metadata assembly cost theorem. Previous selected statements remain
selected and checked.

`RankCap.scanTimed` reads the actual rank array in allocation order and takes
the maximum. Its bound is the cached `Program.store.next`, not a recomputed
list length. The returned number bounds every signed program-state rank and
is below any common upper bound on those ranks. For `compileInput f`, the
computed cap is therefore at most `N+1`. It can be smaller, including zero;
the existing weak-objective equivalence applies to every sufficient cap.

The exact scan counter is `1+(m.read+8)*R`, where `R=p.store.next`. The semantic
rank and formula denotations are proof-only; array cells supply runtime values.

`OriginMetadata.assembleTimed` separates metadata packing from preparation of
its inputs. The old `prepareTimed` still computes those inputs, returns the
same owner/priority values and satisfies its unchanged cost statements.
`CappedOrigin.prepareTimed` uses this assembly helper to prepare adjacency
once, prepare the rank table once, compute its cap, then build metadata using
that same table. No cap, completed graph or completed rank table is supplied
to the new entry point. Returned proof fields certify rank coverage, exact
edge correspondence and totality of stored rows and are erased at runtime.

The exact extra counter over the previous metadata constructor, evaluated
with the computed cap, is

```
3 + (m.read+8)*R.
```

Since `R <= 2*N` and `T >= 1`, the combined constructor still has an `O(N*T)`
counter under fixed explicit primitive prices. At unit prices its conservative
bound is **`325+28417*N*T`**. This includes the cap computation and every earlier
vertex, directory, edge, adjacency, rank and metadata construction stage.
Program compilation and CGS/input conversion remain outside this entry point.
Array/list-to-array prices, fixed-word arithmetic and backend representation
obligations are unchanged. This is not a machine-time measurement.

`ConstructedWeakGame` defines an arena on `Fin vertexCount` using actual
metadata reads for ownership and actual outgoing-row membership for edges.
Its weak winning objective uses the stored priorities. Totality comes from the
constructed rows. A proof-only decoder bijects these indices with the valid
origin vertices, preserves owners/edges/priorities, and transports the winning
objective on every play. Priorities are nondecreasing along stored edges using
the returned cap certificate.

`GameTransport` proves both directions of positional Accept winning-region
transport along a bijection preserving ownership, edges and the play objective.
Its inverse and transported strategies occur only in proofs/specifications;
neither semantic list decoding nor choice supplies runtime successor indices.
No new determinacy assumption or model-checking-result hypothesis is added.
Reject/history-strategy transport is not a new claim of this block.

The actual initial index is computed from the retained state directory, with
counter `directory.key+directory.read+9` (`11` at unit prices). This separate
constant-priced query is not included in the constructor bound above.
Its decoder is exactly the semantic initial origin vertex. The new theorem
`ConstructedWeakGame.initial_win_iff_accepts` identifies indexed initial
victory with acceptance by the operational ACG Program. The coded-input
theorem `compiled_initial_win_iff_models` identifies it with ATL satisfaction.
The explicit theorem `prepared_initial_win_iff_models` applies this to the
actual `CappedOrigin.prepareTimed` result: the constructor supplies every
bundle certificate, and no externally prepared graph or cap is a hypothesis.
The executable array game and its initial winning characterization are now
connected. The logical bridge still reuses the earlier verified semantic
chain; it does not execute PATH1's solver as the PATH2 decision algorithm.

## Predecessor and outdegree preparation for the weak solver

All **32 predecessor/degree theorem declarations** remain selected: seven in `IndexedRowMass`,
sixteen in `IndexedSolverData`, and nine in `OriginSolverData`. The previous
416 selected statements remain selected and checked. That checkpoint had 38 proof modules.

`IndexedRowMass.mass` counts stored edge occurrences by summing actual outgoing
row lengths. It is a proof-only quantity. Its constructor theorem proves that
outgoing-array mass equals the length of the numerical edge list that produced
it. Repeated pairs are counted, so the earlier bound `440*N*T+4` on that actual
list applies to the work of the new row scan.

`IndexedSolverData.prepareTimed` initializes a predecessor array and a degree
array. The cached vertex count drives its outer loop. For each outgoing row it
reads the row once, visits each destination occurrence once, prepends the source
to that destination's predecessor row and counts the visited entries. It writes
the resulting degree once. It does not execute the mass sum, reconstruct edge
pairs, search semantic vertices or deduplicate any list.

The checked occurrence invariant is

```
count(i, predecessors[j]) = count(j, outgoing[i]).
degree[i] = length(outgoing[i]).
```

This is stronger than equality of edge membership. In particular, a repeated
edge contributes once per occurrence to both the counter and the corresponding
future predecessor processing. The returned predecessor indices are all in
range. Their membership is exactly the reverse of the constructed game's edge
relation. Original totality implies strictly positive initial outdegrees.
This block initializes counters; it does not prove a decrement/queue invariant.

Let `V` be the cached vertex count and `M` the stored outgoing occurrence mass.
With predecessor-array prices `p` and degree-array prices `q`, define

```
arcUnit    = p.read + p.write + 11
vertexUnit = p.initCell + q.initCell + p.read + q.write + 8.
```

The actual generic preparation has exact counter
`2 + vertexUnit*V + arcUnit*M`. At unit prices this is `2+12*V+13*M`.
Direct predecessor queries reuse the existing row query with counter `read+1`;
the degree query also has counter `read+1`.

`OriginSolverData.prepareTimed` calls the capped game constructor once, then
prepares these data from its returned outgoing rows. Its game projection is
exactly the previous constructed game, and the initial winning iff compiled ATL
satisfaction theorem applies directly to this new entry point as well. Bundle
certificates are derived from actual computations and erased at runtime.

The exact extra counter over the capped constructor is
`4+vertexUnit*V+arcUnit*M`, including the outer assembly. Since `V<=92*N*T+2`
and `M<=440*N*T+4`, the composed conservative unit-price bound is
**`405+35241*N*T`**. It remains `O(N*T)` under fixed explicit primitive prices.
The old constructor and its `325+28417*N*T` bound are unchanged. Initial-state
lookup remains a separate constant query (`11` at unit prices).

These are source-operation counters, not measured runtimes. `Fin n` state
inputs, explicit Listing/labels, array mutation/allocation, fixed-word arithmetic
and input/backend representation obligations are unchanged.

## Counted queue and residual-counter propagation

All **51 queue/counter theorem declarations** remain selected across `WorkQueue` (14),
`RemainingCounters` (7), `CounterPropagation` (20), `PredecessorMass` (3) and
`OriginPropagation` (7). The preceding 448 declarations remain selected.
That checkpoint had 43 proof modules; the preceding proof modules were unchanged.

`WorkQueue` uses an append-only array of bounded vertex indices, a cached read
cursor and a directly indexed mark array. A request reads a mark and appends
only if the vertex has never been queued. The returned queue certifies no
duplicates and exact mark/list membership. Its array length and cursor are at
most the vertex count. A successful pop reads the cursor position and advances
the cursor once. The processed prefix grows by precisely that vertex, which
was not in the preceding processed prefix. Requests preserve that prefix.
Array/list views in these invariants are proof-only.

`CounterPropagation.visitTimed` reads a source counter once, writes its decrement
and requests the source if its owner matches the current player or its old
counter is at most one. It still visits repeated predecessor occurrences.
Queue marks suppress repeated requests. Point-decrement lemmas identify exact
subtraction and the zero transition when the old counter is positive.

The row invariant counts every occurrence:

```
newCounter[i] = oldCounter[i] - count(i, processedPredecessorRow).
```

The stronger state invariant relates counters to the actual outgoing graph:

```
counter[i] = number of occurrences in outgoing[i]
             whose destination is not in the processed queue prefix.
```

`stepTimed_invariant` proves preservation using the preceding block's exact
transpose multiplicities and the freshness of a popped vertex. Hence a zero
counter means exactly that all outgoing targets have been processed. This is
a statement about processed vertices, not a supplied winning-region oracle.
The residual-list specification is never run by the counter code.

`runTimed` performs these steps until the queue is empty or the explicit fuel
is exhausted. The proof shows that fuel at least `V-cursor` suffices to exhaust
the queue, including vertices discovered during the run. `OriginPropagation`
chooses exactly that bound, reads owners from the actual metadata array and
uses the actual prepared predecessor rows. Its initialization reuses prepared
degree counters and constructs an empty marked queue. `seedTimed` provides a
counted request operation for subsequent priority/seed selection.

The loop's cost proof uses a proof-only remaining-work sum: each successful
pop removes exactly its predecessor-row length from that sum. This accounts
for the complete run without multiplying a per-row upper bound by V.
`PredecessorMass` proves that the actual transposition preserves total edge
occurrence mass, so the loop's edge volume equals the already bounded outgoing
volume. No residual-work sum or semantic decoder is executed by the loop.

For propagation prices `c`, the generic complete run satisfies

```
cost <= popUnit(c.queue) + 2
        + vertexUnit(c)*V + arcUnit(c)*M,
vertexUnit(c) = popUnit(c.queue) + c.rowRead + 5,
arcUnit(c) = c.counters.read + c.counters.write + c.owner + 9
             + requestUnit(c.queue) + 3.
```

Here M is predecessor occurrence mass, and every primitive price is explicit.
With unit array prices and the existing `read+1` owner/row-query convention,
the wrapped phase counter is at most `10+14*V+27*M`; the compiled-game
specialization is at most `146+13168*N*T`. Queue initialization separately
costs `4+2*V`, and each seed request costs at most 12 at those unit prices.
The preceding construction/predecessor preparation bound `405+35241*N*T`
is unchanged. These separate costs have not yet been composed with priority
selection and all phases into the complete weak solver.

## Exact seeded attractors of the constructed game

All **49 theorem declarations from the preceding attractor checkpoint** remain selected across `PropagationMembership`
(14), `AttractorClosure` (11), `SeededPropagation` (17) and `OriginAttractor`
(7). The preceding 499 declarations remain selected. There are 47 proof
modules; earlier proof modules and executable propagation definitions are unchanged.

`AttractorClosure.Pre` is the chosen player's controllable predecessor:
a vertex owned by that player has some successor in S; a vertex owned by the
other player has all successors in S. `Region` is the intersection of all
predecessor-closed predicates containing the supplied seeds. Its theorems prove
seed inclusion, closure, leastness and the fixed-point equation

```
Region = seeds union Pre(Region).
```

This is an independent proof-only specification over an edge relation and
owner map. The executable routines never evaluate it, test membership in it,
or receive a winning-region oracle.

`PropagationMembership.rowTimed_mem` identifies all marks introduced by a row:
the source occurs in that row and either has the selected owner or its initial
residual degree is at most the source's occurrence count in the row. Previous
marks persist. This handles repeated edges and requests exactly.

`AttractorClosure.Settled` records that every already processed successor has
triggered its owned predecessors and that every zero residual counter is
marked. The loop preserves this property. When the queue is exhausted, the
processed prefix is the entire marked list; the residual invariant and Settled
then make that list predecessor-closed. Separately, every step preserves
containment in any closed predicate containing the initial queue. Together,
these prove that the exhausted result is exactly the least attractor.

`SeededPropagation` actually allocates the empty marked queue, inserts every
supplied seed, reuses the previously prepared degrees and executes the existing
propagation loop with V fuel. Initial totality establishes positive degrees,
so the initial Settled invariant holds. The generic correctness theorem assumes
bounded outgoing/predecessor rows, exact transpose multiplicities, correctly
initialized degrees and totality; all of these are discharged by the actual
constructed-game bundle in `OriginAttractor`.

The concrete theorem applies for either Boolean player and any list of bounded
seed indices, including repeated seeds. Owner true/false is proved to match
the constructed game's Accept/Reject partition. The returned marked vertices
are exactly `Region` for that game's actual edge relation and owner metadata.
The constant-price `markedTimed` query reads a queue mark and returns a Boolean
that is true exactly for membership in that attractor. It does not scan the
returned list and is not yet the final weak-game winning decision.

The complete concrete attractor call counts queue allocation, every supplied
seed request, the full propagation run and outer assembly. For S supplied seed
occurrences and M stored predecessor occurrences, its counter has the following
upper bound, where `vertexUnit` and `arcUnit` refer to `CounterPropagation`:

```
popUnit(c.queue) + 10
  + (c.queue.initCell + c.queue.reserveCell + vertexUnit(c))*V
  + arcUnit(c)*M + (requestUnit(c.queue)+3)*S.
```

With unit array prices and the established owner/row-read conventions this is
**`17+16*V+27*M+14*S`**. On the compiled construction it is bounded by
**`157+13352*N*T+14*S`**, hence `O(N*T+S)` under fixed explicit prices.
The mark query costs `read+2` (3 at unit prices). S counts every supplied seed,
even a duplicate; no unproved S<=V assumption is used. Computing or selecting
the seeds is not included. Previous game/predecessor preparation remains a
separate `405+35241*N*T` bound and has not yet been composed with all weak phases.

## Positional semantics of the computed attractor

The new proof modules are `AttractorRanks` (9 theorems),
`AttractorStrategies` (12) and `OriginAttractorStrategies` (8).
All 29 new theorems join the unchanged preceding 548 selected declarations.
There are 50 proof modules. Earlier executable definitions and proof modules
are unchanged.

`Layer 0` is the seed predicate, and `Layer (k+1)` is seeds union the chosen
player's controllable predecessor of `Layer k`. Layers are monotone and lie
inside the least fixed point. A finite complete vertex list gives a common
finite layer for every finite family of successors. This proves that the
independently defined least fixed point is exactly the union of finite layers.
No finite-branching inference is made for an infinite arena.

The least layer number supplies a natural rank. At a nonseed vertex in the
attractor, the selected player has an edge to a strictly smaller rank; at a
vertex of the other player, every edge goes to a strictly smaller rank.
One legal positional strategy works simultaneously for all vertices in the
attractor. Every valid play following it reaches a seed in at most the initial
rank, staying in the attractor until that visit. No claim that this rank is
bounded by V, and no runtime evaluation of ranks, is needed for this result.

Outside the attractor, every selected-player move stays outside, and the
opponent has a move staying outside. The complement is a total subarena.
One legal positional opponent strategy keeps every play that starts outside
outside forever, hence avoids all seeds. Pairing this strategy with any
proposed forcing strategy proves the converse. Thus `Region` holds exactly
when a legal positional strategy forces eventual visitation of a supplied
seed against every valid consistent play.

`OriginAttractorStrategies.mark_iff_forces` composes that characterization
with the existing actual queue result: its constant-price array mark query
is true exactly for positional reachability in the constructed arena.
`mark_accept_iff` and `mark_reject_iff` state this using PATH1's existing
`validMemorylessStrategy`, `playConsistentAcc` and `playConsistentRej`.
The constructed arena supplies totality, its finite index type supplies the
complete vertex list, and the actual metadata supplies the owner partition.
Uniform reachability, uniform opponent avoidance, and totality of the
unmarked induced subarena are also checked on that actual constructor bundle.

These are logical strategy witnesses; finite layers, minimum ranks, classical
choice and paired plays are proof-only. The Boolean solver does not receive
a strategy or a rank oracle and does not execute these witnesses. Runtime
strategy extraction and its cost are not claimed. All executable counters
remain unchanged: the complete single call is bounded by
`17+16*V+27*M+14*S`, or `157+13352*N*T+14*S` on the compiled game, under the
previous explicit unit-price convention. This is still reachability to
supplied seeds, not the eventual-priority weak winning decision.

## Persistent relative phases and aggregate schedule cost

Five modules add 39 selected theorems: `RelativeAttractor` (7),
`RelativePropagation` (8), `PropagationAmortized` (3), `PersistentAttractor`
(14), and `OriginPersistentAttractor` (7). All preceding 577 declarations
remain selected and all 50 earlier proof modules are unchanged. The aggregate
now contains 55 proof modules.

The relative specification explicitly guards source and target vertices by
the active predicate. At a selected-player vertex it requires an active
successor in the region; at an opponent vertex it quantifies over active
successors. Supplied seeds outside the active set are ignored semantically.
The least closed set has seed inclusion, closure, its fixed-point equation,
and containment in the active set. `region_induced_iff` identifies it with
the ordinary attractor on the active subtype, under an explicit correspondence
between seed lists. This is a proof interface, not a seed-list oracle consumed
by the executable routines.

At a phase boundary, all earlier marks have already been processed: the cursor
equals the queue size. Residual counters still count outgoing occurrences whose
targets are unprocessed, and the unmarked vertices form a total subarena.
The selected player may change at every phase. The relative processed-successor
invariant refers only to targets that were active at the start of this phase;
it does not incorrectly treat older marks as part of the new player's attractor.
Every newly popped target is active because the queue has no duplicates and
all old marks are already in its processed prefix.

`PersistentAttractor.phaseTimed` inserts supplied seeds into the existing queue
and runs the existing propagation loop using the remaining vertex fuel. It
does not allocate a fresh marked queue, rebuild the graph, or reset the counters.
The newly marked active vertices are exactly the relative attractor. Old marks
persist, and the resulting unmarked complement is again total. Thus the full
boundary invariant is preserved and phases can be chained for arbitrary
supplied players and seed lists. Repeated seeds and seeds already removed are
allowed; every supplied occurrence is still charged.

The proof-only potential is

```
vertexUnit(c) * (V - cursor) + arcUnit(c) * remainingWork(predecessors, state).
```

A successful propagation step decreases this potential enough to pay for the
step and its loop overhead. A complete run preserves the unused potential in
its inequality. Seeding changes neither the processed prefix nor the potential.
Consequently, the inequalities telescope across all phases of the executable
`phasesTimed` list traversal. This is an aggregate argument; it does not multiply
an O(V+M) single-call estimate by the number of phases.

On the actual constructed bundle, `OriginPersistentAttractor.phaseTimed_mark_iff`
says a final mark is present exactly when it was present before the phase or
the vertex belongs to that phase's relative attractor. `runScheduleTimed`
initializes one queue, executes all supplied phases and returns a certified
boundary state. Its complete source counter is bounded by

```
6 + (initCell + reserveCell + vertexUnit)*V + arcUnit*M
  + (popUnit+8)*K + (requestUnit+3)*S.
```

Here K is the supplied schedule length and S is the sum of all supplied seed
list lengths, including repeats and already removed vertices. With the existing
unit-price convention the bound is **`6+16*V+27*M+15*K+14*S`**. On the compiled
game it becomes **`146+13352*N*T+15*K+14*S`**, hence `O(N*T+K+S)` for fixed
explicit prices. V and M are paid once across the whole supplied schedule.
No bound on K or S is assumed or silently substituted. The earlier fresh-call
bound remains unchanged as a separate entry point.

## Generated descending priority schedule and complete propagation counter

Four modules add 31 selected theorems: `PriorityBuckets` (5),
`PrioritySchedule` (11), `ScheduledPropagation` (4), and
`OriginPrioritySchedule` (11). All preceding 616 declarations remain selected;
the 55 earlier proof modules are unchanged. There are now 59 proof modules.

`PriorityBuckets.fillTimed` initializes B buckets and visits each vertex index
once. Its actual colour lookup selects the bucket, and a prepend stores the
vertex identifier. Stored targets are bounded by V, independently of B.
Bucket membership is exactly colour equality after the complete scan, and
the total bucket occurrence mass is exactly V. The construction does not
receive a precomputed bucket partition or execute proof-only finite sums.

`PrioritySchedule.collectTimed` traverses all B levels in descending order,
including empty levels. It converts the stored bounded identifiers into seed
indices and sets the phase player to true exactly at even levels. `Ordered`
specifies every level, its player and its exact seed membership. The generated
schedule has **K=B** phases and **S=V** total seed occurrences. Each bucket
entry is copied once; there is no repeated scan of the whole vertex set and
no sort. Already removed entries are passed to the existing marked queue,
whose repeated-request branch and cost were already checked.

On the actual constructed game, colour comes directly from the metadata array,
and **B=2*cap+4** is computed from its retained cap. Metadata bounds supply the
erased proofs for each bucket address. For compiled inputs, **B<=2*N+6**.
With unit array prices and the existing metadata accessor convention,
schedule generation has exact source counter **`4+10*B+18*V`**.

`OriginPrioritySchedule.runTimed` executes this generation, initializes one
persistent queue and executes the actual generated phases. The complete
operation has unit counter

```
11 + 48*V + 27*M + 25*B.
```

The symbolic theorem retains all primitive prices explicitly. Substituting
V<=92NT+2, M<=440NT+4 and B<=2N+6, and using T>=1, gives the checked unit-price
corollary **`365+16346*N*T`**. Thus this generated schedule plus its complete
propagation execution has an **O(NT)** source counter for fixed prices.
K and S are no longer external parameters of this entry point. Game and
predecessor construction retain their separate `405+35241*N*T` bound; they
are not executed again by this routine.

The active-colour bound decreases at every phase: all currently active vertices
of that level are seeds, earlier marks persist, and seeds become marked. At
the end all vertices are marked. The returned state also preserves the checked
phase-boundary invariant, including exact residual counters and totality of
the remaining subarena (vacuously when empty). Each phase still runs the exact
relative attractor through the previously verified persistent routine.

This exhaustion theorem is a control/removal theorem. A final true queue mark
means that a vertex has been removed; it does **not** indicate its winning
player. The present proof of exhaustion does not require priority monotonicity
on edges. That game-specific property must enter the eventual-priority winner
classification proof, which remains a separate obligation.

## Persistent phase-player labels and aggregate write accounting

Four modules add 39 selected theorems: `PhaseLabels` (7),
`LabelledPropagation` (7), `LabelledAttractor` (13), and
`OriginLabelledSchedule` (12). All preceding 647 declarations remain selected;
the 59 earlier proof modules are unchanged. The aggregate has 63 proof modules.

`PhaseLabels` is an actual indexed `Array (Option Bool)`. Initially every cell
is `none`. A successful queue pop writes `some player` at that vertex. The
checked read/set equations and direct query expose those stored assignments;
`none` distinguishes an unassigned vertex from a false-player assignment.
Initialization has counter `2+initCell*V`, and a query after execution has
counter `read+1` (2 at unit prices).

`LabelledPropagation.runTimed` calls the existing propagation step and records
its returned vertex when the pop succeeds. Erasing the label table gives
exactly the old propagation result, including all marks, queue entries, cursor
and residual counters. The assignment invariant says that a cell contains a
player exactly when its vertex belongs to the processed prefix. A previously
processed vertex retains its label; a newly processed vertex receives the
current phase player. The existing queue has no duplicate entries, so the
write happens on the vertex's unique successful pop.

For arbitrary fuel and input state, the exact extra counter of this labelled
loop is

```
writeUnit(labels) * (finalCursor - initialCursor),
where writeUnit(labels) = labels.write + 3.
```

`LabelledAttractor` inserts seeds into the retained state and executes that
labelled loop. It preserves the old phase and schedule results under erasure,
and retains the assignment invariant. At a valid boundary, all old marked
vertices keep their assignments, also across every later phase of a supplied
schedule. For an initially active vertex i, the precise phase theorem is

```
finalLabel(i) = some w
  iff w = phasePlayer and i belongs to the phase's relative attractor.
```

This is an assignment/relative-attractor statement, not a weak winning theorem.
The exact extra counter telescopes across the actual phase-list traversal:
it is still `writeUnit*(finalCursor-initialCursor)`. It does not multiply the
vertex count by the phase count, nor rescan the whole graph to fill the table.

`OriginLabelledSchedule.runTimed` generates the already checked descending
schedule, initializes one queue and one label table, and executes all labelled
phases on the actual predecessor and owner arrays. Its core result equals
`OriginPrioritySchedule.runTimed` exactly. The boundary invariant is preserved,
and every vertex has a stored player at the end. Direct queries therefore
return `some player` for every valid index.

Including label initialization and execution, the extra counter relative to
the preceding generated entry is exactly

```
3 + labels.initCell*V + writeUnit(labels)*finalCursor,
```

and hence at most `3+(labels.initCell+writeUnit(labels))*V`. At unit prices this
is **`3+5*V`**. The complete labelled generated execution has unit counter

```
14 + 53*V + 27*M + 25*B,
```

and checked compiled bound **`378+16806*N*T`**. Here B=2*cap+4<=2N+6, and the
generated schedule still has K=B and S=V. Thus phase-player storage preserves
the **O(NT)** source counter under fixed explicit primitive prices. Queries
and game/predecessor construction retain their separate counters; the latter
remains `405+35241*N*T`. Backend array/word costs remain an explicit contract.

## Safety of cumulative phase regions

Three proof-only modules add 26 selected theorems: `PhaseRegionSafety` (10),
`LabelledRegionSafety` (9), and `OriginRegionSafety` (7). All earlier 686
declarations remain selected. The 63 preceding proof modules, their executable
definitions and every source counter are unchanged. There are now 66 proof
modules and 712 selected declarations.

For active vertices U and stored player regions W(q), the guard invariant is

```
i in U and edge(i,j) imply j is not in W(owner(i)).
```

Thus an active vertex owned by q cannot move directly into an earlier region
labelled q. This is initially vacuous and is preserved after each relative
attractor phase: otherwise an existential predecessor into the newly removed
q-attractor would itself have been removed. The proof handles old and new
assignments separately through an exact update equation for the actual table:

```
W_next(q) = W_old(q) union (if q = phasePlayer then relativeAttractor else empty).
U_next = U_old minus relativeAttractor.
```

The old inactive vertices are covered by the table, and the two player regions
are disjoint. Combining coverage and the guard proves a useful exit theorem:
at a vertex owned by the opponent of player p, an edge from the active graph
to an earlier labelled region can only enter W(p). This rules out the adverse
exit that a relative-subarena proof alone would leave uncontrolled.

The new proof uses nondecreasing priorities on actual stored edges. When all
active priorities are at most k, every active successor of a level-k seed also
has priority k. Together with active-subarena totality and the relative
attractor equation, this yields closure of the enlarged cumulative region:

- At a vertex owned by its labelled player, at least one legal successor
  has that same label.
- At a vertex owned by the other player, every legal successor has that
  same label, including successors outside the current active subarena.

`LabelledRegionSafety.phases_safe` carries boundary validity, assignment,
the exit guard and both closure properties through the actual descending
phase-list execution. `OriginRegionSafety.runTimed_safe` instantiates this
induction using the actual constructed rows, metadata, generated schedule and
empty initial table. It needs no supplied guard or region certificate.
`runTimed_unique_region` says every vertex belongs to exactly one final stored
region. `runTimed_staying_strategy` gives each player one uniform legal
positional strategy that keeps every consistent play in that player's stored
region, from every vertex in that region.

The strategies are proof-only choice witnesses. A separate checked extension
lemma says that an extended strategy which agrees with an old staying strategy
throughout its closed region produces the same consistent plays there. Any
objective already enforced there is consequently preserved. This is a
conditional composition lemma; it does not assume or prove that an arbitrary
phase-player label already denotes an eventual-priority winner.

No runtime scans, stored strategy tables or new counters are introduced.
The labelled generated entry remains bounded by `14+53*V+27*M+25*B`, hence
`378+16806*N*T` under the existing unit-price contract. The separate complete
construction/predecessor counter remains `405+35241*N*T`.

## Eventual-priority winning labels and the initial Boolean

Six modules add 39 selected theorems: `RelativeAttractorRanks` (9),
`RelativeProgress` (5), `PhaseWinning` (7), `LabelledWinning` (2),
`OriginWinning` (8), and `OriginDecision` (8). All earlier 712 declarations
remain selected and all 66 preceding proof modules are unchanged. The library
now has 72 proof modules and 751 selected declarations.

`RelativeAttractorRanks` proves that every vertex in a relative attractor has
a finite predecessor layer inside the active subarena. Layer zero requires
both seed membership and activity. The least layer is a proof-only natural
rank. At a nonseed vertex of the attractor, the chosen player has a successor
with smaller rank, while all active successors at an opponent vertex have
smaller rank. No layer enumeration or rank computation is executed by the
array solver.

`RelativeProgress.extension_strategy` constructs one legal positional strategy
that agrees with an old strategy on its inactive region and progresses inside
the new relative attractor. For every consistent play that remains active,
`reaches_within_rank` bounds the first seed visit by the initial relative rank.
Once a play reaches a top seed, seed stability keeps its remaining active
suffix at the same priority. The strategies remain proof-only witnesses.

`PhaseWinning.EventuallyFor colour player rho` means that the colour eventually
becomes constant, with evenness equal to the indicated Boolean player. Its
true-player case is exactly the constructed game's `EventuallyEven` objective;
the false-player case excludes that objective. The condition is preserved
when restoring a finite prefix. `Dominion` records a uniform legal positional
strategy, closure of its chosen moves and this eventual-parity guarantee from
every vertex in its region. Opponent closure comes from the separate safety
invariant.

The winning induction now handles both kinds of play explicitly. If a play
enters an earlier region of the same player, closure and strategy agreement
retain the old winning suffix; adding back the finite prefix preserves the
objective. If it never enters that old region, the exit guard and closure keep
it inside the relative attractor. Its rank forces a seed visit, after which
the actual current-level parity gives the eventual winning colour. The other
player's region is unchanged by that phase. Thus each descending phase
preserves uniform positional victory of both cumulative regions.

`LabelledWinning.phases_winning` carries this stronger invariant through the
actual labelled phase-list execution, using the parity field of the generated
schedule as well as its seed coverage. `OriginWinning.runTimed_winning`
starts it at the empty label table and actual constructed arena. Neither
winning regions, strategies nor ranks are supplied to the executable solver.

The final stored labels now have the exact interpretation

```
label(i) = some true  iff Accept has a positional winning strategy from i;
label(i) = some false iff Reject has a positional winning strategy from i.
```

Both implications are checked, using label coverage and the existing general
disjointness of the two winning regions. At the directory-computed initial
index, `some true` is consequently equivalent to satisfaction of the compiled
ATL input at the CGS initial state. The prepared-result theorem instantiates
the actual game/predecessor constructor, rather than an externally supplied
arena or winner certificate.

`OriginDecision.runTimed` is a new executable entry on an already constructed
bundle. It runs the existing labelled solver once, computes the initial index,
reads the stored label and returns a Boolean. Coverage proves that the optional
read has a value; its `getD false` case cannot turn a missing label into an
undetected negative answer. The checked semantic statement is

```
OriginDecision.runTimed(...).value = true
  iff the CGS satisfies the compiled ATL formula at its initial state.
```

The exact counter is the existing labelled counter plus

```
directory.key + directory.read + labels.read + 14.
```

This is an additional **17 units** at the established unit prices, including
the initial lookup, label query and four wrapper/default operations. The new
solve-and-answer entry has unit bound **`31+53*V+27*M+25*B`**, hence
**`395+16806*N*T`** on the compiled constructed game. The earlier labelled
entry remains bounded by `378+16806*N*T`. These are source-operation counters
under explicit primitive prices, not measurements of native running time.

The semantic prepared-result theorem constructs the actual bundle, but the
displayed `.2` counter belongs to `OriginDecision.runTimed` on that result:
it does **not** charge the construction expression. The separate complete
construction/predecessor counter remains `405+35241*N*T`. The following
`OriginPipeline` layer now charges these two calls in one execution.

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

## Counted coded-input compilation through the final Boolean

`Path2.InputCompiler.compileTimed` calls PATH1's `normalizeTimed` once and
`buildTimed` once on the returned normalized syntax. It packages that actual
store and root as the `Program` consumed by PATH2. The well-formedness argument
uses the inherited build theorem in a proof field; proof erasure does not run
a second build. The checked value is exactly `ATLExecutable.compileInput f`.

If `N = inputNodeCount f`, `S = syntaxSize (normalizeInput f false)` and
`R = temporalCount (normalizeInput f false)`, its source counter is exactly

```
N + 2*S + R + 1 <= 1 + 4*N.
```

The equality composes the inherited normalization and allocation counters.
The inequality uses `R <= S <= N`. The final unit is fixed setup/output work
in the inherited record-operation model. No transition table is emitted at
this stage; PATH2's existing counted array/support preparation consumes the
returned program later. Atom and coalition payloads are supplied values.

`Path2.InputDecision.runTimed` now accepts the coded formula `f`, the dense
finite CGS, its listing and its Boolean letter function. It calls the counted
compiler once, passes its actual returned program to `OriginPipeline.runTimed`
once, and sums both counters with one additional wrapper unit. Rewriting the
program to `compileInput f` occurs only in the proofs. Its exact equation is

```
input-decision counter = counted compiler + counted origin pipeline + 1.
```

Both Boolean outcomes agree with ATL satisfaction. The theorem
`InputDecision.unit_correct_cost` certifies the Boolean and bound for the same
returned result, under the existing complete no-duplicate Listing and correct
Boolean-label contract. The cost statements do not require label correctness.

For arbitrary existing primitive prices `c`, with `K(c)` and `D(c)` the
`OriginPipeline` constant and coefficient, the checked bounds are

```
cost <= K(c) + 2 + 4*N + D(c)*N*T
     <= K(c) + 2 + (D(c)+4)*N*T.
```

The second inequality uses the already proved `T >= 1`, obtained from the
nonempty CGS and nonempty local move sets. No additional model assumption is
introduced. At the established unit prices:

| Charged stages | Bound |
| --- | --- |
| Normalization and Program compilation | `1+4*N` |
| Game construction, solving and initial Boolean | `801+52047*N*T` |
| New input wrapper | `1` |
| Combined, retaining compiler term | `803+4*N+52047*N*T` |
| Combined, absorbing `N <= N*T` | `803+52051*N*T` |

Here `T = moveVolume C E` counts joint-move profiles over the listed states.
This closes source-operation accounting from an already represented coded
formula and the supplied explicit CGS interface through the final answer.
All 73 preceding PATH2 proof modules, their algorithms/counters, PATH1, the
dependency pins and verification gates remain unchanged. The existing
`OriginPipeline` counter still excludes compilation; the new outer entry
charges it explicitly instead of changing that older statement.

## Remaining obligations

Program compilation is now charged and its actual output is reused. The
remaining cost boundary concerns the supplied input representation and priced
primitives: parsing/encoding the formula's atoms and coalitions, constructing
or loading the complete Listing, Boolean label lookup, explicit transition
access, any dense-state conversion, and the array/word-operation backend.
An arbitrary mathematical function supplied as a CGS operation does not by
itself justify a constant implementation price.

The next concrete task is to audit these existing input interfaces, choose an
explicit finite representation and show which preprocessing is bounded by the
encoded input size `L` and which indexed access costs realize the current
prices. For a fixed number of agents, the cost of providing coalition and move
tables must be made explicit rather than hidden in `Listing.moves`.
Only then combine that preparation with `InputDecision` to claim the complete
`O(L+N*T)` input-cost contract. No claim of full native runtime certification
or independent manuscript audit is made at this checkpoint.

Executable winning-strategy extraction remains separate from the Boolean
decision. Full written M1 and reconciliation with the manuscript remain open;
manuscript v0.02 is unchanged. The solver bound continues to come from the
persistent work potential of the actual descending weak-game execution.

See the [checkpoint](CHECKPOINT_2026_09_25_INPUT.md) and [retained audit](evidence/input-ci/audit.json).

## Dense label preparation and composed input decision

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


The remaining movement/transition and full input-size obligations are described in
[INPUT_REPRESENTATION.md](INPUT_REPRESENTATION.md) and the
[latest checkpoint](CHECKPOINT_2026_09_28_LABEL_INPUT.md).

## Mixed-radix profiles and prepared transition rows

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

## Next step and remaining obligations

Build an explicit, prepared directory of all state rows and local move counts,
with direct state access and an aggregate preparation bound. Then supply
concrete coalition masks and coalition/complement move listings, prove their
complete no-duplicate enumeration and count their actual construction and
access. Packing/merging must consume concrete data with accounted access,
not arbitrary unpriced semantic functions. Reuse the new profile bijection
and row queries; do not redo the solver or alter the generic old statements.

Only after those layers are connected to the actual `InputDecision` consumer
can the full input-size term and primitive transition/move prices be closed.
Parsing, external-name/dense-agent conversion, validation and backend
array/word realization remain separate. Runtime strategy extraction and
manuscript reconciliation remain open. The written `2^a*T` coalition-size
calculation in INPUT_REPRESENTATION.md is still not a checked enumerator cost.

`m1_complete`, `whole_execution_cost_certificate` and
`efficient_origin_construction_cost_checked` remain false. Continue in
`development/m1-verification`; PATH1, both main branches and manuscript v0.02
stay fixed, and PR #1 stays draft/unmerged. No Python algorithm was changed
or certified; the 12 helper tests only check evidence tooling.

See [checkpoint 0.0.30](CHECKPOINT_2026_09_28_MOVE_PROFILES.md) for exact evidence.

## Global prepared transition directory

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

## Next step and remaining obligations

Implement explicit finite coalition masks and complete no-duplicate coalition
move lists from the concrete radix tuples. Charge their enumeration, storage
and access, retaining any `a` or `2^a` factors until the fixed-agent contract is
applied. The existing joint-profile enumeration is executable but has no
checked construction counter. Functional packing/unpacking/combination are
semantic adapters so far; their use at a runtime boundary must be counted.

Then connect the actual prepared directory, coalition data and labels to the
actual `InputDecision` consumer and install justified move/transition prices.
Reuse the checked directory and solver; avoid charging unrelated preparation
while retaining an arbitrary unpriced runtime callback. The directory has an
explicit dense state order, but generating the full inherited `Listing` contract
and translating external names remain separate obligations.

Parsing/validation, backend array/word realization, runtime strategy extraction
and manuscript reconciliation remain open. The written `2^a*T` coalition-size
calculation is still not a checked enumerator counter. No Python algorithm or
academic manuscript was modified in this block; the 12 tests exercise evidence
tooling only. `m1_complete`, `whole_execution_cost_certificate`,
`efficient_origin_construction_cost_checked` and
`transition_input_pipeline_integrated` remain false.

Continue on `development/m1-verification`. PATH1, both main branches and
manuscript v0.02 stay fixed; PR #1 stays draft/unmerged.

See [checkpoint 0.0.31](CHECKPOINT_2026_09_28_TRANSITION_DIRECTORY.md) for exact evidence.

## Counted concrete coalition generation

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

See [checkpoint 0.0.32](CHECKPOINT_2026_09_28_COALITION_GENERATION.md) for exact evidence.

## Global coalition cache and counted access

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

See [checkpoint 0.0.33](CHECKPOINT_2026_09_28_COALITION_DIRECTORY.md) for exact evidence.

## Counted coalition adapters and combined transitions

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

See [checkpoint 0.0.34](CHECKPOINT_2026_09_28_COALITION_ADAPTERS.md) for exact evidence.

## Retained coalition views and concrete-mask formula input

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

See [checkpoint 0.0.35](CHECKPOINT_2026_09_28_COALITION_VIEWS.md) for exact evidence.

## Concrete model and local origin consumers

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

See [checkpoint 0.0.36](CHECKPOINT_2026_09_28_CONCRETE_CONSUMERS.md) for exact evidence.

## Concrete-mask compilation and ordered atom emission (0.0.37)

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

See [checkpoint 0.0.37](CHECKPOINT_2026_09_29_MASK_PROGRAM.md) for exact evidence.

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

See [checkpoint 0.0.38](CHECKPOINT_2026_09_29_MASK_SUPPORTS.md) for exact evidence.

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

See [checkpoint 0.0.39](CHECKPOINT_2026_09_29_CONCRETE_CANONICAL.md) for exact evidence.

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

See [checkpoint 0.0.40](CHECKPOINT_2026_09_29_CONCRETE_VERTICES.md) for exact evidence.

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

See [checkpoint 0.0.41](CHECKPOINT_2026_09_29_CONCRETE_DIRECTORIES.md) for exact evidence.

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

See [checkpoint 0.0.42](CHECKPOINT_2026_09_30_CONCRETE_EDGES.md) for exact evidence.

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

See [checkpoint 0.0.43](CHECKPOINT_2026_09_30_CONCRETE_METADATA.md) for exact evidence.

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

See [checkpoint 0.0.44](CHECKPOINT_2026_09_30_CONCRETE_DECISION.md) for exact evidence.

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

See [checked checkpoint 0.0.45](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md).
