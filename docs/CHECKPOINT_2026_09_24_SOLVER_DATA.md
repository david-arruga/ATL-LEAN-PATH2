# PATH2 weak-solver data preparation — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `28b0bb05633f846c3e26e7196ff4f2d30cf07e4e`.
- Lean-checked source: `39a5c0d8c65199511c2da09f660f89851614ed22`.
- Source tree: `805f78170c502abb7661625ce8e03b74bf5da6e6`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 36017669784](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36017669784), job `107694246049`.
- Artifact `path2-m1-l0-36017669784-1`, ID `10815327978`.
- GitHub-reported archive SHA-256: `5bc38f352fcd40e95885d278d82c2a8879a85dad75dbcf94582525574210f050`.
- Package checkpoint 0.0.18; manuscript v0.02 unchanged.

The documentation-only checkpoint preserves the checked source above.
PR #1 remains open, draft and unmerged. Previous proof modules are unchanged;
three new modules extend the aggregate and selected inspection inventory.

## Predecessor and outdegree preparation for the weak solver

All **32 new theorem declarations** are selected: seven in `IndexedRowMass`,
sixteen in `IndexedSolverData`, and nine in `OriginSolverData`. The previous
416 selected statements remain selected and checked. There are 38 proof modules.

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


## Verification and corrections

- `cdcfab440e997b2c9b0a881fce2aa42830ef7d5f` / CI `36016766581`: failure. Rename the reserved token prefix to prefixMass and explicitly instantiate the adjacency-scan induction with the tail bound. No algorithm, counter or conclusion changed.
- `39a5c0d8c65199511c2da09f660f89851614ed22` / CI `36017669784`: success. All 38 modules build and all 448 selected reports pass, including the 32 new theorems.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **448 selected declarations**, including all **32 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/solver-data-ci/audit.json) reparses the successful
inspection log against the exact expected-name list. CI checks actual dependency
revisions and the unchanged PATH1 manifest. There are no source proof holes or
new axioms; all earlier selected statements remain selected.

The artifact digest is GitHub metadata, not independently recomputed. The
archive has 14-day retention. Static checks and the 12 evidence-helper tests
are separate from Lean proof checking. No local Lean/lake or Python model-checker
experiment supplies proof evidence for this block.

## Continuation

Literature cross-check (planning, not a new Lean result): Gazda and Willemse,
[Section 2.2](https://arxiv.org/html/1307.4465v1), distinguish monotone-priority
weak games from weak-parity objectives and describe the dedicated linear
attractor-removal solver. Their priorities descend; ours ascend. The candidate
adaptation is to start from the highest remaining priority, using our proved
nondecrease and eventual-priority objective. This adaptation and its accounting
still need formal proof. Their general Zielonka analysis has an extra priority
factor. Chatterjee's [weak-parity objective](https://arxiv.org/abs/0805.1391)
uses the minimum priority ever visited, so its theorem cannot be substituted
directly for our eventual-priority objective.

1. Implement the work queue and counter updates. Maintain an occurrence-based
   remaining-successor invariant consistent with the proved multiplicities.
   Establish which vertices are queued/processed once before pricing the loop.
2. Implement the actual weak-game decision procedure, including priority
   grouping or other required data, and prove the returned result against
   `ConstructedWeakGame.game`. Priorities are already nondecreasing. A linear
   round repeated up to V times does not give linear total work.
3. Compose compiler/input preparation, dense conversion, game construction,
   predecessor/degree preparation, initial lookup and solving into one actual
   `O(L+NT)` execution; justify backend primitive prices.

The predecessor/degree preparation is checked. Queue propagation, winning
decisions, complete solver cost, whole-execution cost and full written M1 remain
open. The legacy efficient-origin-construction flag stays false pending its
original full/reduced-presentation obligations. PATH1 and both main branches
remain fixed. No release or manuscript revision is included.
