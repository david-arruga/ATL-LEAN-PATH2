# PATH2 concrete adjacency and metadata — 30 September 2026

## Reproducible state

- Private repository `david-arruga/ATL-LEAN-PATH2`, branch `development/m1-verification`.
- Starting documentation head `89dbd892c6b786c37b4d51e24b716e27b4711ee3`.
- Previous checkpoint 0.0.42, checked source `c32cce4dfc413bb93197c5687997448b81d9781d`.
- Checked source `22d5f1fb4794237d1c5d22528a97c773fb312fa6`, tree `de725c290dab9abb692a7c74622bc26e1dc62d9e`.
- [Successful CI 36693075885](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36693075885), attempt 1, job `109814556942`.
- Artifact `path2-m1-l0-36693075885-1`, ID `11086489000`.
- GitHub-reported SHA-256 `378c7ff593bdafb64660df48853bc4bbb30c9ba3ffbf49d3a1047ee0de24ab3c` (not independently recomputed).
- PATH1 pin/main `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency pins, verifier and workflow unchanged.

All 115 proof modules compile and both Lean commands exit zero. The unchanged
verifier accepts all 1308 selected reports, including 32 new declarations in
ConcreteAdjacency and ConcreteMetadata. All 1276 preceding reports, 113 preceding
modules and all initial new statements/runtime definitions are unchanged.
Allowed dependencies remain `propext`, `Classical.choice`, `Quot.sound`.
This selected audit is not a census of the dependency closure. Lean ran in
GitHub Actions; no local Lean verification is claimed.

The [retained audit](evidence/concrete-metadata-ci/audit.json) preserves every
selected report and exact successful source/run metadata. A documentation
commit records checkpoint 0.0.43; the pending record is historical.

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

## Compilation history

- Source `ea0fb54f42026011174b924c7bd2a99d26ea0111`, CI `36691999958`: ConcreteAdjacency compiles; two remaining boolean cases in ConcreteMetadata.evalCell_map fail definitional equality. Split the polarity Boolean for globally and until nodes in the proof. All 32 statements and runtime definitions retained.
- Source `22d5f1fb4794237d1c5d22528a97c773fb312fa6`, CI `36693075885`: Success: all 115 proof modules compile, both Lean commands exit zero and all 1308 selected reports accepted. Only evalCell_map's two boolean cases corrected; all 32 initial statements and every runtime definition retained.

## Continuation

Install the actual concrete metadata bundle into predecessor construction and the existing solver through proof-only semantic views, preserving same-result counters. Then compose actual model/formula/label preparation and sufficient cap production through the final concrete decision. Preserve all preceding semantic and supplied-interface results.
