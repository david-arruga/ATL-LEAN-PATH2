# PATH2 constructed rank and vertex metadata checkpoint — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `cdd9013b1b53fcb54848e43548eae748ba23b651`.
- Lean-checked source: `955840bbf6a7a57a0c103c4e0707446ec90fdd1a`.
- Source tree: `969b1e12d4986bd10849f4a41a25da8a673b3ede`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 36003835331](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36003835331), job `107646807778`.
- Artifact `path2-m1-l0-36003835331-1`, ID `10810530061`.
- GitHub-reported archive SHA-256: `2c0c848b8d7a093a200439373b37c2f33fcf5e3163d1f26ebe47eba8f6add4a8`.
- Package checkpoint 0.0.16; manuscript v0.02 unchanged.

The documentation-only checkpoint commit preserves the checked source above.
PR #1 remains open, draft and unmerged.

## Constructed rank and vertex metadata arrays

All **22 new theorem declarations** are selected across `IndexedRank` and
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


## Verification and corrections

- `d506e3e1cf7283abae5fa44e4033edd745ce542d` / CI `35999537458`: failure. Use a propositional case split on q.2 = true in query_spec, avoiding generalization of a dependent projection. Executable definitions and theorem statements are unchanged.
- `74e7e0ce90cb01f5ae5da2836658365b52ad9727` / CI `36000395081`: failure. Explicitly simplify Boolean equality in the negative branch of query_spec after the propositional case split. Executable definitions and statements are unchanged.
- `50eaf52d8e701454d7948a6d47482ce8fcf1c99a` / CI `36001202331`: failure. Replace a nonexistent Bool.true_eq_true simplifier name with standard simp in the two polarity branches. Executable definitions and theorem statements are unchanged.
- `a8bc44c8c70f55e4df1cc59690b0f70fe4ef9e80` / CI `36002086886`: failure. IndexedRank builds successfully. Annotate the metadata lookup invariant index as Nat to resolve overloaded GetElem? elaboration; subsequent metadata errors were cascading from the missing structure declaration. No executable algorithm or intended specification changes.
- `33aabb868a4552343456a617a7cc274fc19a5981` / CI `36002985206`: failure. Explicitly unfold the local timed-map result r in the metadata constructor size and lookup proof fields. All other metadata proof bodies elaborate; executable data/counters and theorem statements are unchanged.
- `955840bbf6a7a57a0c103c4e0707446ec90fdd1a` / CI `36003835331`: success. Complete layer builds and all 387 exact selected declarations, including all 22 new theorems, pass the axiom audit.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **387 selected declarations**, including all **22 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/metadata-ci/audit.json) reparses the successful
inspection log against the exact expected-name list. CI checks actual
dependency revisions and the unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not independently recomputed. The
archive has 14-day retention. Static checks and the 12 evidence-helper tests
are separate from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies proof evidence for this block.

## Continuation

1. Compute a sufficient cap with an explicit counter (for example, track the
   maximum cached rank). Construct the concrete indexed weak-game interface
   and prove winning/strategy transport through the verified arrays. Retain
   semantic vertex-list decoding only in proofs.
2. Implement and verify weak solving, including predecessor, queue/counter or
   component data and the total work bound.
3. Justify dense CGS conversion and backend primitive representations; compose
   compiler/input/cap preparation, graph construction and solving into one
   actual `O(L+NT)` execution.

Rank and indexed owner/priority preparation/access are checked. Complete
indexed weak-game transport/solving, whole-execution cost and full written M1
flags remain false. PATH1 and both main branches remain fixed. No release or
manuscript revision is included.
