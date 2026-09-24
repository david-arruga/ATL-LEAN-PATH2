# PATH2 constructed outgoing adjacency checkpoint — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `76ca4181a006398248bed5ac133633bcdee34013`.
- Lean-checked source: `e41a8639deb1e0a686710967e4a020c18ab52389`.
- Source tree: `3adba1e96253afc19af390940d682b1dc4a8ceae`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 35997119598](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35997119598), job `107624577490`.
- Artifact `path2-m1-l0-35997119598-1`, ID `10807061587`.
- GitHub-reported archive SHA-256: `c31b7b1e1fd9339639f187a7247534300b748733f6c8add9aca9c61ae2242034`.
- Package checkpoint 0.0.15; manuscript v0.02 unchanged.

The documentation-only checkpoint commit preserves the checked source above.
PR #1 remains open, draft and unmerged.

## Constructed outgoing adjacency arrays

All **24 new theorem declarations** are selected across `IndexedAdjacency`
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


## Verification and corrections

- `05e41f46d237411b436bbae5334bf239335b33b6` / CI `35996318640`: failure. Instantiate the scan-cost induction hypothesis with the updated row array and the derived tail source-bound proof. The generic membership proof passed; executable definitions and theorem statements are unchanged.
- `e41a8639deb1e0a686710967e4a020c18ab52389` / CI `35997119598`: success. Complete layer builds; all 365 exact selected declarations, including all 24 new theorems, pass the axiom audit.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **365 selected declarations**, including all **24 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/adjacency-ci/audit.json) reparses the successful
inspection log against the exact expected-name list. CI checks actual
dependency revisions and the unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not independently recomputed. The
archive has 14-day retention. Static checks and the 12 evidence-helper tests
are separate from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies proof evidence for this block.

## Continuation

1. Construct directly indexed vertex-owner/priority metadata and transport the
   origin weak objective to this concrete graph. Charge metadata preparation
   and access. Prepare cached program-rank/acceptance data as needed: the
   existing semantic `programRank` reconstructs `programLabel`, so a direct
   call per vertex is not yet a constant-priced implementation. The semantic
   vertex-list decoder remains proof-only.
2. Implement and verify weak solving, including the required predecessor,
   queue/counter or component data, and its total cost.
3. Justify dense CGS conversion and backend primitive representations; compose
   compiler/input preparation, graph construction and solving into `O(L+NT)`.

Complete adjacency construction is checked. Full executable weak-game
construction, whole-execution cost and full written M1 flags remain false.
PATH1 and both main branches remain fixed. No release or manuscript revision
is included.
