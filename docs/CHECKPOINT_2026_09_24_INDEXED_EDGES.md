# PATH2 complete indexed edge-list checkpoint — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `963cd73bdf932fe4f2360ebc8f09e535312e82ad`.
- Lean-checked source: `7588660a86d80b3f30555c7933bddbeb9fb15ff6`.
- Source tree: `5baea386c5c2fcdb3da8578e530d3ee0ef0a34d8`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 35988579147](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35988579147), job `107596969445`.
- Artifact `path2-m1-l0-35988579147-1`, ID `10802988054`.
- GitHub-reported archive SHA-256: `ed3b960a867bb4650c9909a7da53d5f792acc5bc37f0916ce36c03eb3f76f5d9`.
- Package checkpoint 0.0.14; manuscript v0.02 unchanged.

The documentation-only checkpoint commit preserves the checked source above.
PR #1 remains open, draft and unmerged.

## Complete indexed edge-list construction

All **35 new theorem declarations** are selected across `OriginEdgeMass`,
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
list is not yet grouped into outgoing rows, and no edge-list Nodup claim is
needed for this extensional correspondence.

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


## Verification and corrections

- `741a2d20bcc1c8cc3f247412df298d9be1429d76` / CI `35987165915`: failure. OriginEdgeMass passes. Remove a redundant tactic after rewriting mapSinkTimed_cost already closes the response counter equality. Executable definitions and theorem statements unchanged.
- `3725c71c0cb9c05d3bdad7ac82481ecd5b3b42f5` / CI `35987879280`: failure. The edge-target module passes. Replace implicit equality elimination in record soundness with explicit endpoint substitution so the parent index name remains available. Make endpoint-bound extraction explicit and remove unused simp arguments. Executable definitions and all theorem statements unchanged.
- `7588660a86d80b3f30555c7933bddbeb9fb15ff6` / CI `35988579147`: success. Complete layer builds; all 341 exact selected declarations, including all 35 new theorems, pass the axiom audit.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **341 selected declarations**, including all **35 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/indexed-edges-ci/audit.json) reparses the successful
inspection log against the exact expected-name list. CI checks actual
dependency revisions and the unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not independently recomputed. The
archive has 14-day retention. Static checks and the 12 evidence-helper tests
are separate from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies proof evidence for this block.

## Continuation

1. Construct outgoing adjacency arrays from this actual pair list with one
   counted linear pass and exact edge-membership correspondence.
2. Transport the origin weak-game objective to that concrete indexed graph;
   implement and prove the weak solver and its cost.
3. Justify dense CGS conversion and backend primitive representations; compose
   compiler/input preparation, graph construction and solving into `O(L+NT)`.

Full indexed graph construction, whole-execution cost and full written M1
flags remain false. Complete indexed edge-list correspondence and its composed
preparation counter are now separately checked. PATH1 and both main branches
remain fixed. No release or manuscript revision is included.
