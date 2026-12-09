# PATH2 computed cap and constructed weak game — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `b09afe225ee3f0abc3c4ce8c1d7b231dda5ee178`.
- Lean-checked source: `d615b8cd2ab6722c95abb32e86e604cf7d8740ad`.
- Source tree: `88b57a1beb42a8de40ebb11eef0c92c403d77845`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 36010161230](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36010161230), job `107668487919`.
- Artifact `path2-m1-l0-36010161230-1`, ID `10812816190`.
- GitHub-reported archive SHA-256: `ace5a5041ab4474155f2013052e8f7c654d8912009279b11191b272e999579e4`.
- Package checkpoint 0.0.17; manuscript v0.02 unchanged.

The documentation-only checkpoint preserves the checked source above.
PR #1 remains open, draft and unmerged.

## Computed cap and constructed indexed weak game

All **29 new theorem declarations** are selected: eight in `RankCap`, four in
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


## Verification and corrections

- `e42ecb55d9aca6510c3f1f4336a11d889c0b69ec` / CI `36008942499`: failure. GameTransport and refactored OriginMetadata build. Add the inherited finite/decidable agent instances to compiled_capTimed_bound. Also add an explicit specialization of the initial ATL characterization to the actual constructor result; no executable algorithm or existing conclusion is weakened.
- `d615b8cd2ab6722c95abb32e86e604cf7d8740ad` / CI `36010161230`: success. All 35 modules build and all 416 selected reports pass, including the 29 new theorems.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **416 selected declarations**, including all **29 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/capped-game-ci/audit.json) reparses the successful
inspection log against the exact expected-name list. CI checks actual
dependency revisions and the unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not independently recomputed. The
archive has 14-day retention. Static checks and the 12 evidence-helper tests
are separate from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies proof evidence for this block.

## Continuation

1. Implement the weak-game solver over the constructed arrays. Account for
   predecessor rows, queue/counter or component data as required. Prove the
   returned decision/winning regions against `ConstructedWeakGame.game` and
   the total work bound. Do not use the obsolete claim that a general Buchi
   solver with a linear-cost round and up to V rounds is globally linear.
2. Keep `ConstructedWeakGame.decode`, its inverse and semantic strategies
   proof-only; executable queries use arrays/directories.
3. Justify dense CGS conversion and backend primitives; compose compiler/input
   preparation, constructed game, initial lookup and weak solving into one
   actual `O(L+NT)` execution.

The computed cap and constructed indexed game with positional Accept-winning
transport are checked. Weak solving, whole-execution cost and full written M1
remain open. The legacy efficient-origin-construction flag remains false
pending its original full/reduced-presentation obligations. PATH1 and both
main branches remain fixed. No release or manuscript revision is included.
