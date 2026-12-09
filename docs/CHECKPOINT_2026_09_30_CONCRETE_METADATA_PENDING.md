# Concrete adjacency and metadata — historical pending record

Superseded by [checked checkpoint 0.0.43](CHECKPOINT_2026_09_30_CONCRETE_METADATA.md), source `22d5f1fb4794237d1c5d22528a97c773fb312fa6`, [CI 36693075885](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36693075885). Earlier pending statements below are historical.

Source candidate only. Last checked checkpoint is 0.0.42, source
`c32cce4dfc413bb93197c5687997448b81d9781d`, CI `36688689259`.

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

## Proposed source bounds — pending Lean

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
