# Module map

Each module description records its own scope. The winning modules close
classification/decision; OriginPipeline adds their combined construction counter.
InputCompiler and InputDecision include actual coded-input compilation.
DenseInputTable and LabelInputDecision add prepared finite label input and its cost.
MixedRadix, JointProfile and TransitionRow add concrete joint profiles and
counted per-state successor rows. TransitionDirectory and TransitionDirectoryCGS
add global preparation, direct state access, aggregate costs and CGS semantics;
MixedRadixEnumeration, CoalitionProfile and CoalitionEnumeration add concrete
mask/move generation, semantic equivalences and source/storage bounds. Global
coalition caching and access are now supplied by CoalitionIndex, CoalitionCache,
CoalitionDirectory and CoalitionDirectoryCGS. ProfileAdapters, MaskAdapters, CoalitionAdapters and CoalitionTransition add
counted coordinate views, packing contracts, concrete mask operations and
actual combination/transition composition. CoalitionListViews, CoalitionViewCache
and CoalitionViewDirectory retain ordinary views and query them directly. MaskInput
converts concrete-mask syntax and feeds InputDecision. ConcreteModel,
ConcreteChoices and ConcreteResponses execute prepared operations in new local
consumers and prove exact semantic refinements and source bounds. Concrete
compilation and atom emission are now supplied by PayloadMap, MaskProgram and
MaskEmission. MaskAtom, ListSupports and MaskSupports add actual counted concrete
support generation/pruning with exact erasure. CountedUnique, MaskCanonical and ConcreteCanonical add actual local canonical
blocks retaining concrete masks and tuple choices. ConcreteVertices now adds complete concrete traversal and consecutive identifiers.
ConcreteDirectories adds actual state-position arrays and structural parent records.
ConcreteEdgeTargets and ConcreteEdges add concrete response installation and complete
indexed edge emission. ConcreteAdjacency and ConcreteMetadata add actual outgoing
arrays and native owner/priority metadata. ConcreteCapped, ConcreteSolverData and
ConcreteDecision add native cap/solver preparation and the final correct Boolean.
ConcreteInputPrices and ConcreteInputDecision close typed concrete input preparation,
final decision and aggregate source cost. Backend/encoding scopes remain separate.

Physical source root: `Lean/`. Logical library target: `Path2`.
The aggregate `Lean/Path2.lean` imports all 120 proof modules below.
`Lean/Verification/M1.lean` imports `Path2` and issues signatures and the
1356 selected axiom queries; it is an inspection entry, not a proof module.

| Module | Direct proof imports | Role |
| --- | --- | --- |
| `Path2.Sequences` | `Lean.Elab.Tactic.Omega` | Bounded monotone stabilization and bounded-past recurrence |
| `Path2.Colouring` | `Path2.Sequences` | Origin tags, priorities, generic playwise recolouring |
| `Path2.CompilerRank` | PATH1 `ATLCompilation` | Actual formula compiler rank/descent |
| `Path2.CompilerColouring` | `Path2.CompilerRank`, `Path2.Colouring` | Formula/candidate-index priority specialization |
| `Path2.ProgramRank` | `Path2.CompilerColouring`, PATH1 `ACGExecutableTransition`, Omega | Occurrence-Program supports, rank and proved compiled cap |
| `Path2.OriginArena` | `Path2.ProgramRank`, PATH1 `ACGFiniteMoves`, `ACGFiniteArena`, Omega | Concrete vertices/validity/edges, totality, bounded rounds and local erasure/lifting |
| `Path2.OriginGame` | `Path2.OriginArena` | Origin/shared Büchi games and global Accept winning-region equivalence |
| `Path2.OriginWeakGame` | `Path2.OriginGame` | Same-arena weak objective, priority stabilization, both-player strategy and region equivalences, compiled shared-game composition |
| `Path2.SharedIndexedGame` | `Path2.OriginGame`, PATH1 `ACGFiniteInitialIndex` | Closed-list indexing, explicit Accept strategy transport, shared/indexed and semantic acceptance bridges |
| `Path2.WeakAcceptance` | `Path2.SharedIndexedGame`, `Path2.OriginWeakGame` | Initial origin vertex and composition to ACG acceptance, coded input meaning and ATL satisfaction |
| `Path2.OriginEnumeration` | `Path2.OriginGame`, PATH1 `ACGFiniteUsedAtoms` | Support-local vertex and successor lists, exact coverage, finite valid subtype and edge correspondence |
| `Path2.OriginSize` | `Path2.OriginEnumeration`, PATH1 `ACGFiniteEnumerationSize`, `ACGFiniteMoveVolume` | Local block accounting and linear vertex/edge output-volume bounds |
| `Path2.IndexedProgram` | PATH1 `ATLExecutable`, `Init.Data.Array.Lemmas`, Omega | Counted node-array preparation and exact lookup/node/schema/acceptance correspondence |
| `Path2.IndexedSupports` | `Path2.IndexedProgram`, PATH1 `ACGFiniteProgramSupportCost` | Real support preparation from array reads and prepare-once batch counters with explicit primitive prices |
| `Path2.PreparedOrigin` | `Path2.IndexedSupports`, `Path2.OriginSize`, PATH1 `ACGFiniteAtomPreparationCost` | Actual prepared vertex enumeration, weighted counter bounds and exact vertex/successor correspondence |
| `Path2.OriginOccurrenceIndex` | `Path2.PreparedOrigin` | Counted consecutive occurrence addresses, erasure/position laws and composed linear construction counter |
| `Path2.LocalUnique` | `Path2.PreparedOrigin` | Counted local deduplication, membership/nodup/length laws and quadratic local bound |
| `Path2.OriginCanonical` | `Path2.LocalUnique` | Duplicate-free origin enumeration with exact valid-vertex and semantic-edge coverage |
| `Path2.CanonicalConstruction` | `Path2.OriginCanonical`, `Path2.OriginOccurrenceIndex` | Actual prepared canonical construction with local deduplication charged |
| `Path2.CanonicalIndex` | `Path2.CanonicalConstruction` | Unique destination specifications, composed numbering counter and arithmetic directory keys |
| `Path2.PositionDirectory` | `Path2.CanonicalIndex`, `Init.Data.Array.Lemmas` | Counted array initialization and selected-position scan; no-overwrite lookup proofs |
| `Path2.OriginStateDirectory` | `Path2.PositionDirectory` | Constructed state-block offsets, executable direct state queries and composed linear preparation counter for dense CGSs |
| `Path2.ParentOffsets` | `Path2.OriginStateDirectory` | Counted three-slot preorder annotation; reference/address soundness and parent-value correspondence |
| `Path2.OriginParentOffsets` | `Path2.ParentOffsets` | Canonical preorder proof, every auxiliary parent link, original-edge correspondence and composed linear preparation counter |
| `Path2.OriginEdgeMass` | `Path2.OriginParentOffsets` | Proof-only successor-volume bound on canonical vertices using local move-pair accounting |
| `Path2.OriginEdgeTargets` | `Path2.OriginEdgeMass` | Counted terminal positions, direct state-response destinations, semantic split and per-row counters |
| `Path2.OriginIndexedEdges` | `Path2.OriginEdgeTargets` | Complete numerical edge-list emission, exact edge correspondence, bounded endpoints and composed linear counter |
| `Path2.IndexedAdjacency` | `Path2.PositionDirectory` | Actual array-of-lists allocation and pair scan; exact membership, bounded destinations and direct-query counters |
| `Path2.OriginAdjacency` | `Path2.IndexedAdjacency`, `Path2.OriginIndexedEdges` | Composed origin adjacency, cached size, original-edge equivalence, bounded/total rows and linear preparation counter |
| `Path2.IndexedRank` | `Path2.IndexedProgram`, `Path2.ProgramRank` | Actual row-based rank/acceptance array, exact semantic values, linear preparation and direct-query counters |
| `Path2.OriginMetadata` | `Path2.IndexedRank`, `Path2.OriginAdjacency`, `Path2.OriginWeakGame` | Combined indexed owner/priority preparation, same weak priorities, nondecrease on stored edges and linear counter |
| `Path2.RankCap` | `Path2.OriginMetadata` | Counted scan of cached ranks, least upper-bound property, sufficient compiled cap |
| `Path2.CappedOrigin` | `Path2.RankCap` | Single combined construction with computed cap, retained edge/totality certificates and linear counter |
| `Path2.GameTransport` | `Path2.OriginWeakGame` | Proof-only two-way positional Accept winning transport through owner/edge/objective-preserving bijections |
| `Path2.ConstructedWeakGame` | `Path2.CappedOrigin`, `Path2.GameTransport`, `Path2.WeakAcceptance` | Actual array weak game, semantic bijection, direct initial index and winning iff ACG acceptance / ATL satisfaction |
| `Path2.IndexedRowMass` | `Path2.IndexedAdjacency` | Proof-only stored occurrence mass, prefix sums and equality with emitted edge-list length |
| `Path2.IndexedSolverData` | `Path2.IndexedRowMass` | Actual predecessor/degree arrays, exact multiplicities, boundedness and linear scan counter |
| `Path2.OriginSolverData` | `Path2.IndexedSolverData`, `Path2.ConstructedWeakGame` | Preparation from the constructed game's actual rows, inherited initial ATL theorem and composed linear counter |
| `Path2.WorkQueue` | `Path2.IndexedSolverData` | Marked append-only FIFO, no repeated insertion, bounded cursor, exact processed prefix and counted requests/pops |
| `Path2.RemainingCounters` | `Path2.IndexedSolverData` | Erased residual occurrence specification and executable point-decrement laws |
| `Path2.CounterPropagation` | `Path2.WorkQueue`, `Path2.RemainingCounters` | Actual predecessor propagation, exact residual invariant, queue exhaustion and linear phase counter |
| `Path2.PredecessorMass` | `Path2.IndexedSolverData` | Actual transpose preserves total occurrence mass |
| `Path2.OriginPropagation` | `Path2.CounterPropagation`, `Path2.PredecessorMass`, `Path2.OriginSolverData` | Concrete game-array initialization, seed requests and complete single-player propagation phase |
| `Path2.PropagationMembership` | `Path2.CounterPropagation` | Exact row/step mark effects, queue monotonicity and finite-index residual consequences |
| `Path2.AttractorClosure` | `Path2.PropagationMembership` | Independent least controllable-predecessor fixed point; soundness, processed effects and exact exhaustion characterization |
| `Path2.SeededPropagation` | `Path2.AttractorClosure` | Counted fresh-queue allocation, supplied seed insertion, exact attractor call and direct Boolean mark query |
| `Path2.OriginAttractor` | `Path2.SeededPropagation`, `Path2.OriginPropagation` | Actual constructed-game attractor equality for either player and complete single-call counter |
| `Path2.AttractorRanks` | `Path2.AttractorClosure` | Finite-layer characterization of the attractor and least natural ranks with strict predecessor descent |
| `Path2.AttractorStrategies` | `Path2.AttractorRanks` | Uniform positional reachability and avoidance, complement totality, and exact forcing characterization |
| `Path2.OriginAttractorStrategies` | `Path2.AttractorStrategies`, `Path2.OriginAttractor` | Actual mark iff positional seed reachability for either player; uniform strategies and total unmarked subarena |
| `Path2.RelativeAttractor` | `Path2.AttractorClosure` | Guarded active-set least attractor, induced-subtype equivalence and total complement |
| `Path2.RelativePropagation` | `Path2.RelativeAttractor` | Processed-old-vertex coverage, relative closure/soundness and exact new-mark characterization |
| `Path2.PropagationAmortized` | `Path2.PropagationMembership` | Retained vertex/edge work potential and telescoping run inequality |
| `Path2.PersistentAttractor` | `Path2.RelativePropagation`, `Path2.PropagationAmortized`, `Path2.SeededPropagation` | Actual persistent seeding/phases, preserved boundary and aggregate supplied-schedule counter |
| `Path2.OriginPersistentAttractor` | `Path2.PersistentAttractor`, `Path2.OriginAttractor` | Concrete game-array relative phases and complete one-initialization schedule execution/counter |
| `Path2.PriorityBuckets` | `Path2.IndexedRowMass` | Counted vertex-to-colour grouping, exact membership and total seed mass |
| `Path2.PrioritySchedule` | `Path2.PriorityBuckets`, `Path2.PersistentAttractor` | Descending parity-selected phases, exact K/B and S/V accounting, generation counter |
| `Path2.ScheduledPropagation` | `Path2.PrioritySchedule` | Decreasing active-priority bound and complete removal by generated phases |
| `Path2.OriginPrioritySchedule` | `Path2.ScheduledPropagation`, `Path2.OriginPersistentAttractor` | Actual metadata schedule, persistent execution and aggregate compiled O(NT) source counter |
| `Path2.PhaseLabels` | `Path2.IndexedSolverData` | Actual optional-player array, exact reads/writes and direct query counter |
| `Path2.LabelledPropagation` | `Path2.PhaseLabels`, `Path2.PropagationMembership` | Label on unique pop, exact core erasure, assignment invariant and cursor-based extra counter |
| `Path2.LabelledAttractor` | `Path2.LabelledPropagation`, `Path2.PersistentAttractor` | Persistent relative phase attribution, old-label preservation and telescoping schedule cost |
| `Path2.OriginLabelledSchedule` | `Path2.LabelledAttractor`, `Path2.OriginPrioritySchedule` | Complete actual generated phase-player table, coverage and compiled O(NT) source counter |
| `Path2.PhaseRegionSafety` | `Path2.RelativeAttractor`, `Path2.AttractorStrategies` | Exit guard, top-seed stability, cumulative closure, staying strategies and preservation under strategy extension |
| `Path2.LabelledRegionSafety` | `Path2.PhaseRegionSafety`, `Path2.LabelledAttractor`, `Path2.ScheduledPropagation` | Exact stored-region updates and safety induction through actual descending labelled phases |
| `Path2.OriginRegionSafety` | `Path2.LabelledRegionSafety`, `Path2.OriginLabelledSchedule` | Actual generated-game region safety, unique partition and uniform positional permanence |
| `Path2.RelativeAttractorRanks` | `Path2.RelativeAttractor` | Active finite layers, least proof ranks and strict relative descent |
| `Path2.RelativeProgress` | `Path2.RelativeAttractorRanks`, `Path2.PhaseRegionSafety` | Extend old strategies, force seed reachability on active plays and stabilize top seeds |
| `Path2.PhaseWinning` | `Path2.RelativeProgress`, `Path2.Sequences` | Both eventual-parity objectives and positional winning composition for a descending phase |
| `Path2.LabelledWinning` | `Path2.PhaseWinning`, `Path2.LabelledRegionSafety` | Winning invariant through the actual labelled phase-list execution |
| `Path2.OriginWinning` | `Path2.LabelledWinning`, `Path2.OriginRegionSafety`, `Path2.OriginAttractorStrategies` | Exact stored-label/winning-region equivalences and initial ATL truth |
| `Path2.OriginDecision` | `Path2.OriginWinning` | Executable initial Boolean, ATL correctness and solve-and-query source counter |
| `Path2.OriginPipeline` | `Path2.OriginDecision` | Shared construction and Boolean decision, exact summed counter, symbolic and unit bounds, correctness and cost of one result |
| `Path2.InputCompiler` | PATH1 `ATLExecutable` | Counted normalization and build returning the actual Program; exact value/cost and linear compiler bound |
| `Path2.InputDecision` | `Path2.InputCompiler`, `Path2.OriginPipeline` | Compile once and reuse the result in counted construction/decision; both Boolean outcomes and accumulated source cost |
| `Path2.DenseInputTable` | `Path2.IndexedProgram` | Row-major input list to actual array; complete cell preservation, valid queries and exact preparation/access counters |
| `Path2.LabelInputDecision` | `Path2.DenseInputTable`, `Path2.InputDecision` | Reuse the actual prepared Boolean label reader, install its query price, and prove both Boolean outcomes and same-result total counter |
| `Path2.MixedRadix` | `Path2.DenseInputTable`, finite equivalence/list lemmas | Concrete radix/digit tuples; inverse arithmetic indexing, exact source counters, complete no-duplicate joint enumeration (uncounted) |
| `Path2.JointProfile` | `Path2.MixedRadix`, `ACGFiniteMoveVolume` | Functional-code equivalence, unchanged CGS/combineCodes semantics, exact jointMoveCount cardinality |
| `Path2.TransitionRow` | `Path2.JointProfile` | Actual per-state successor-array preparation and query with computed index, semantic correspondence and same-result source cost |
| `Path2.TransitionDirectory` | `Path2.TransitionRow`, ring arithmetic | Actual global descriptor/successor arrays, ordered row preservation, direct state/profile queries and exact aggregate source counters |
| `Path2.TransitionDirectoryCGS` | `Path2.TransitionDirectory` | Exact moveVolume mass, unchanged CGS/combineCodes semantics, same-result prepare/query correctness and aggregate bounds |
| `Path2.MixedRadixEnumeration` | `Path2.MixedRadix`, ring arithmetic | Counted actual descending profile generation; length, exact membership, nodup and completeness |
| `Path2.CoalitionProfile` | `Path2.MixedRadixEnumeration`, `Path2.JointProfile` | Counted binary/masked radix construction; mask and coalition-code equivalences; positive-volume bounds |
| `Path2.CoalitionEnumeration` | `Path2.CoalitionProfile` | Actual all-mask/all-move generation, stored-list invariants, exact counters and storage/generation bounds; inherited CGS semantic views |
| `Path2.CoalitionIndex` | `Path2.CoalitionEnumeration` | Exact descending enumeration positions, separately counted capacity and direct binary mask encoding |
| `Path2.CoalitionCache` | `Path2.CoalitionIndex` | Actual per-state mask/list arrays, complete preservation, direct reverse-index lookup and preparation/query counters |
| `Path2.CoalitionDirectory` | `Path2.CoalitionCache`, `Path2.TransitionDirectory` | Actual state-ordered cache descriptors, direct state/mask queries and aggregate counters |
| `Path2.CoalitionDirectoryCGS` | `Path2.CoalitionDirectory`, `Path2.TransitionDirectoryCGS` | CGS move-list correspondence, exact coalition counts, preparation bound against T and same-result prepare/query bound |
| `Path2.ProfileAdapters` | `Path2.JointProfile`, Ring | Counted tuple access, timed view formation, packing with explicit reader costs and round trip |
| `Path2.MaskAdapters` | `Path2.ProfileAdapters`, `Path2.CoalitionIndex` | Counted mask access/packing, concrete complement/involution and direct-key equality |
| `Path2.CoalitionAdapters` | `Path2.MaskAdapters` | Selected-move timed views, actual coordinate merge/packing, explicit quadratic bound and CGS combination correspondence |
| `Path2.CoalitionTransition` | `Path2.CoalitionAdapters`, `Path2.TransitionDirectoryCGS` | Actual combined tuple through prepared transition query; same-result semantic and source-counter bound |
| `Path2.CoalitionListViews` | `Path2.CoalitionAdapters` | Ordinary retained view creation/evaluation, actual list mapping and dependent CGS cast correspondence |
| `Path2.CoalitionViewCache` | `Path2.CoalitionListViews`, `Path2.CoalitionCache` | Build and retain ordinary coalition/move lists from actual source-cache queries; direct stored-list access |
| `Path2.CoalitionViewDirectory` | `Path2.CoalitionViewCache`, `Path2.CoalitionDirectoryCGS` | Global concrete/view cache preparation, direct state/mask access, actual inherited CGS move lists and aggregate costs |
| `Path2.MaskInput` | `Path2.CoalitionListViews`, `Path2.InputDecision` | Counted concrete-mask formula conversion, preserved meaning/size and actual supplied-interface decision composition |
| `Path2.ConcreteModel` | `Path2.CoalitionViewDirectory`, `Path2.CoalitionTransition` | Joint prepared model, retained tuple backing queries, actual transitions and explicit reference-list alignment |
| `Path2.ConcreteChoices` | `Path2.ConcreteModel`, `Path2.PreparedOrigin` | Actual concrete-mask atom choices retaining tuples, ordered legacy refinement and local counters |
| `Path2.ConcreteResponses` | `Path2.ConcreteChoices`, `Path2.OriginEdgeTargets` | Actual tuple responses, timed transition/state-index composition, exact decoded rows and local costs |
| `Path2.PayloadMap` | `Path2.PreparedOrigin` | Proof-only payload maps preserving compiler allocation, references, acceptance and ordered atom emission |
| `Path2.MaskProgram` | `Path2.PayloadMap`, `Path2.MaskInput` | Actual concrete-mask Program compilation and indexed table preparation, erasure, semantics and counters |
| `Path2.MaskEmission` | `Path2.MaskProgram`, `Path2.ConcreteChoices` | Actual counted indexed schema/atom emission, complement and reference resolution with exact erasure |
| `Path2.MaskAtom` | `Path2.MaskEmission` | Concrete state/mask atom equality, erasure injectivity and actual comparison counter |
| `Path2.ListSupports` | `ACGFiniteSupportPreparationCost` | Counted callback membership/subset/minimality scans, ordered pruning and proof-only finite-set erasure |
| `Path2.MaskSupports` | `Path2.MaskAtom`, `Path2.ListSupports` | Actual indexed candidate/support preparation, exact ordered erasure and same-result local counter |
| `Path2.CountedUnique` | `Path2.LocalUnique`, `Path2.ListSupports` | Counted first-occurrence deduplication and concrete support equality |
| `Path2.MaskCanonical` | `Path2.CountedUnique`, `Path2.MaskSupports`, `Path2.OriginCanonical` | Actual canonical concrete support/atom rows and exact ordered erasure |
| `Path2.ConcreteCanonical` | `Path2.MaskCanonical` | Concrete local vertex blocks with tuple choices, exact canonical erasure and source bound |
| `Path2.ConcreteVertices` | `Path2.ConcreteCanonical`, `Path2.OriginOccurrenceIndex` | Actual complete concrete vertex traversal and numbering, exact canonical erasure, no-duplicates and aggregate source bounds |
| `Path2.ConcreteDirectories` | `Path2.ConcreteVertices`, `Path2.OriginParentOffsets` | Actual state-position array and concrete parent records, exact reference erasure, sound queries/parent edges and aggregate source bounds |
| `Path2.ConcreteEdgeTargets` | `Path2.ConcreteDirectories`, `Path2.ConcreteResponses` | Actual concrete-directory response traversal and terminal offsets, exact ordered destinations and counted refinement |
| `Path2.ConcreteEdges` | `Path2.ConcreteEdgeTargets`, `Path2.OriginIndexedEdges` | Complete concrete indexed edge emission, exact reference list/multiplicities, semantic correspondence, endpoint and source bounds |
| `Path2.ConcreteAdjacency` | `Path2.ConcreteEdges`, `Path2.OriginAdjacency` | Actual outgoing arrays, semantic membership, bounded/total rows and source bounds |
| `Path2.ConcreteMetadata` | `Path2.ConcreteAdjacency`, `Path2.OriginMetadata` | Native rank preparation and owner/priority arrays, semantic reads, nondecreasing priorities and combined source bounds |
| `Path2.ConcreteCapped` | `Path2.ConcreteMetadata`, `Path2.CappedOrigin` | Native cap computation shared with metadata, capped graph and bounds |
| `Path2.ConcreteSolverData` | `Path2.ConcreteCapped`, `Path2.OriginSolverData`, `Path2.PredecessorMass` | Concrete predecessor and degree arrays, exact multiplicities/mass and aggregate source bounds |
| `Path2.ConcreteDecision` | `Path2.ConcreteSolverData`, `Path2.OriginDecision` | Native solver/initial lookup, exact reference result/counter, ATL Boolean correctness and construction-plus-decision bound |
| `Path2.ConcreteInputPrices` | `Path2.ConcreteDecision`, `Path2.OriginPipeline` | Explicit price bundle, preparation/decision coefficients and unit polynomial identities |
| `Path2.ConcreteInputDecision` | `Path2.ConcreteInputPrices`, `Path2.DenseInputTable`, `Path2.InputCompiler` | Actual formula/model/label preparation, same-result original ATL correctness and uniform aggregate source counter |

PATH1 is imported at the fixed commit in `VERSION.json`; no local stub or
second source copy is supplied. Source modules import the actual upstream
compiler and game definitions.

`OriginTag` remains a colouring projection. The concrete graph is defined
separately in `OriginArena`; `OriginGame.OVertex` restricts it to valid
vertices. `OriginWeakGame.weakGame` uses that same valid arena and changes
only the objective.

`OriginWeakGame` stops at the raw shared PATH1 Büchi game. `SharedIndexedGame`
connects that presentation to the indexed/semantic acceptance game, and
`WeakAcceptance` closes the initial ATL satisfaction composition. The inherited
solver characterization is used as a logical bridge, not as a PATH2 runtime.
`OriginEnumeration` and `OriginSize` add exact enumeration and output-size
bounds for the actual origin graph. Their lengths include repeated entries;
neither a fast indexer nor construction/solver running time is certified.

`IndexedProgram` and `IndexedSupports` provide the prepared-table path now
consumed by `PreparedOrigin`. Its output equals `OriginEnumeration.vertices`;
the reference definition remains unchanged. `OriginOccurrenceIndex` numbers
output positions; it does not implement a canonical raw-vertex index map or
indexed edge destinations. Primitive prices stay explicit, and no backend
machine-runtime or allocator bound is supplied.

`OriginCanonical` enumerates the same semantic arena, keeping the reference
enumeration intact. `CanonicalIndex.decode` is a specification using list
lookup, not a constant-time runtime decoder. `programSlot` and `blockSlot`
compute arithmetic directory keys, with an explicit dense state number for
the latter. `OriginStateDirectory` now fills those directory values from the
actual canonical list, independently of Listing order. `OriginParentOffsets`
now retains the numerical parent and child addresses of all structural
auxiliary links. `OriginIndexedEdges` consumes them and emits all numerical
edge pairs. `OriginAdjacency` now groups those pairs into directly indexed
outgoing rows. State-number conversion remains open.

The new entry point explicitly uses `CGS P Agt (Fin n)`. `stateIndex` performs
one array read and an Option.get whose presence proof is erased. It does not
execute the specification decoder or a proof-only existence search. Array
primitive prices remain abstract, including initialization and write costs.


`ParentOffsets` has one executable scan and proof-only preorder specifications.
Its three optional references track the current state, support and atom;
constructor tags select the parent without payload equality or a search.
`OriginParentOffsets.prepareTimed` preserves the actual state-directory bundle
and annotates its returned vertices. Parent records remain in vertex order;
the complete edge-list layer now adds silent/response/surrender edges and
sink loops. `OriginAdjacency` now groups those pairs by source in one scan. The combined entry point inherits `Fin n`
states; its preorder and parent-edge lemmas retain general finite state types.


`OriginEdgeMass` uses reference successor lengths only as proof weights.
`OriginEdgeTargets` executes direct directory queries and actual move-response
computations; `countTimed` traverses the produced vertex list once to locate
the final two sinks. `OriginIndexedEdges.prepareTimed` calls the parent
preparation once and consumes its returned data. Each emitted pair is an
original arena edge, and every original edge between listed endpoints is
emitted. The numeric list need not be grouped by source or duplicate-free;
the semantic statement is exact membership equivalence. No runtime linear
decoder, full-vertex search or externally prepared offset map is used.


`IndexedAdjacency` initializes one empty row per supplied vertex count and
inserts each numerical edge with one source-row read, one cons and one write.
The generic invariant preserves existing row membership and adds exactly the
input pairs. Bound proofs erase; they are not runtime membership checks.
`OriginAdjacency.prepareTimed` obtains those proofs from the actual edge-list
constructor, counts its returned vertices and constructs the rows. Its result
retains the state directory, cached vertex count and array, with semantic edge
equivalence, bounded targets and nonempty rows. Semantic vertex-list decoding
remains proof-only. The subsequent `OriginMetadata` entry point now constructs owner/priority
arrays. `OriginSolverData` subsequently prepares predecessor rows and initial
degree counters; the new propagation modules consume these data. Winning
decisions remain open. Backend
primitive prices stay explicit.


`IndexedRank` computes rank and both acceptance bits from actual source rows,
pushing in allocation order and reading at most two older rank cells per row.
Its correctness invariant uses formula denotations only in erased proofs.
`OriginMetadata` calls the complete adjacency constructor once, prepares this
rank table once, maps the returned vertices and packs the metadata array in
the same order. It preserves exact owners and weak priorities; a sufficient
cap implies nondecrease along stored rows. The same computation's counter
includes rank preparation, every metadata record and list-to-array packing.
Program and cap are inputs, and the packing primitive has an explicit
per-cell price. No executable formula reconstruction or semantic vertex-list
decoder is used for metadata. The subsequent `RankCap`, `CappedOrigin` and `ConstructedWeakGame` modules
now close sufficient-cap computation and positional Accept transport.
Verified weak solving remains open.


`OriginMetadata.assembleTimed` exposes metadata assembly for reuse, keeping the
old constructor interface and cost statements. `CappedOrigin` prepares its
adjacency and rank table once, scans the latter through `RankCap`, and reuses
it to assemble metadata at the computed cap. Stored certificates are proved
from these computations and erase. `ConstructedWeakGame` defines the finite
arena/objective from actual array queries. Its semantic decoder and the
inverse used by `GameTransport` are proof-only. Runtime initial indexing uses
the existing state directory, with its own fixed counter. The new winning
characterization applies directly to the constructor result; no solver is
implemented or priced by these modules.


`IndexedRowMass` provides erased occurrence accounting for actual outgoing
arrays. `IndexedSolverData` scans those arrays once to build predecessor rows
and degree counters; repeated edges are retained on both sides of the exact
count invariant. `OriginSolverData` runs the capped constructor once and calls
this preparation on its returned rows. The game projection remains exactly
the old game, and the new entry point inherits its initial ATL characterization.
That data-preparation block is used by the new propagation modules below.
Winning decisions and the full solver cost proof remain open.


`WorkQueue` certifies fresh processing with a mark array and cached cursor.
`RemainingCounters` supplies proof-only residual occurrence accounting;
`CounterPropagation` executes decrements and marked requests over actual rows.
Its automatically bounded run exhausts the queue and has a complete linear
phase counter. `PredecessorMass` relates that counter's edge volume to the
already bounded outgoing rows. `OriginPropagation` connects the loop to the
actual game metadata, predecessor rows and degree arrays. The following modules now turn these primitives into a seeded attractor
characterization. The phase bound remains separate from all weak phases together.


`PropagationMembership` describes exactly which predecessors become marked.
`AttractorClosure` defines an independent least fixed point and proves the
existing loop's soundness and closure at exhaustion. `SeededPropagation`
initializes and seeds the actual queue, proves its exact attractor result and
counts the complete call; its direct mark query returns the membership Boolean.
`OriginAttractor` discharges the graph/counter hypotheses using the actual
constructed bundle and identifies either player's attractor in that arena.
Logical positional strategy witnesses and seed reachability are now checked
by the following modules. Runtime strategy extraction and the scheduled
weak-game winning decision remain open.
The new call uses fresh initialization, so its cost is not automatically a
linear bound for a sequence of weak phases.


`AttractorRanks` proves that a finite attractor is the union of its finite
predecessor layers and assigns the least such layer as a proof-only rank.
`AttractorStrategies` constructs uniform positional reachability and avoidance
witnesses and proves the exact forcing equivalence. `OriginAttractorStrategies`
connects that equivalence to the actual mark query, both existing Accept/Reject
play predicates, and the induced subarena of unmarked vertices. These modules
add no runtime operations and do not close weak-phase composition or global cost.


`RelativeAttractor` restricts both controllable-predecessor alternatives to the
active subgraph and proves equivalence to the ordinary induced-subtype attractor.
`RelativePropagation` adapts the loop invariants to already removed vertices and
changing players. `PropagationAmortized` retains unused work in the cost bound.
`PersistentAttractor` seeds and drains the existing queue, preserves the total
remaining subarena, and traverses supplied phase lists with telescoping cost.
`OriginPersistentAttractor` applies these operations to the actual constructed
bundle, including one initial allocation. The priority modules below now generate
the phases. The labelled modules record phase players; strategy composition
and the final winning Boolean remain separate obligations.


`PriorityBuckets` stores bounded vertex ids by their actual metadata priority.
`PrioritySchedule` creates descending phase/seed lists and counts all generation.
`ScheduledPropagation` proves the active priority bound decreases to zero.
`OriginPrioritySchedule` uses the retained cap, metadata and predecessor arrays;
its complete generated propagation execution has unit bound `365+16346*N*T`.
It returns removal marks, with winning-player classification still pending.


`PhaseLabels` supplies indexed optional-player storage. `LabelledPropagation`
records the chosen player on each successful pop and proves exact core erasure.
`LabelledAttractor` connects the assignments to each relative phase and retains
old assignments across the schedule. `OriginLabelledSchedule` returns a complete
phase-player table with unit bound `378+16806*N*T`. Proving that those players
win the eventual-priority game is still a separate semantic obligation.


`PhaseRegionSafety` isolates the exit invariant and the closure needed to retain
old strategy behavior while extending it. `LabelledRegionSafety` connects those
predicates to the actual label table and proves the induction over descending
phases. `OriginRegionSafety` instantiates the invariant from empty labels on
the constructed game and proves positional permanence within the final stored
regions. These are proof-only results; eventual-priority classification still
needs the progress and parity argument.


The winning modules close the classification obligation of the preceding
safety layers. Relative finite ranks provide progress; strategy extension and
the exit guard handle old regions; level parity yields the eventual objective.
The actual final table classifies both positional winning regions exactly.
`OriginDecision` runs the labelled solver and returns the initial-state Boolean,
proved equivalent to ATL satisfaction. Its unit counter is `395+16806*N*T`
on a prepared compiled game; constructing that game remains separately charged.


`OriginPipeline` calls the constructor once and solver once on its result.
The combined source counter equals their counters plus one, with symbolic
bound `constant(c)+coefficient(c)*N*T` and unit bound `801+52047*N*T`.
Both Boolean outcomes agree with ATL satisfaction; `compiled_unit_correct_cost`
proves correctness and the cost bound for the same result. All 72 preceding
modules are unchanged. The supplied Program compilation, input representation
preparation and backend primitive implementations remain outside this counter.


`InputCompiler.compileTimed` retains the actual counted normalized/build result
as a Program, equal to `compileInput f`, with counter at most `1+4*N`.
`InputDecision.runTimed` reuses that Program and charges compilation, the origin
pipeline and one wrapper unit. It returns the correct ATL Boolean with unit
source bound `803+4*N+52047*N*T <= 803+52051*N*T`. All 73 earlier modules are
unchanged. Parsing/encoding, explicit CGS preparation, dense conversion and
backend realization of primitive prices remain separate obligations.
