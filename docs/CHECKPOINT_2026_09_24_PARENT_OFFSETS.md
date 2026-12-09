# PATH2 auxiliary parent-offset checkpoint — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `7db765b895b9d0bac11ba1ea1e4e6eb7eb5392bd`.
- Lean-checked source: `0238672c9cccc980c242c8ded3592ea4006983e2`.
- Source tree: `0dda36164ecb1ba8ecc6c012cb070836c1507425`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 35984477663](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35984477663), job `107583822562`.
- Artifact `path2-m1-l0-35984477663-1`, ID `10801701897`.
- GitHub-reported archive SHA-256: `4a7775a585268e23fd75591c9e89a35a306b3c59a78888a3788f498cca61619b`.
- Package checkpoint 0.0.13; manuscript v0.02 unchanged.

The documentation-only checkpoint commit preserves the checked source above.
PR #1 remains open, draft and unmerged.

## Constructed result

The actual canonical vertex list is now annotated in one counted pass with
its own numerical positions and auxiliary parent references. A context of
three optional references tracks the current state, support and atom.
Constructor tags select/update the context. Each support records its state,
each atom its support, and each move choice its modal atom. States and sinks
have no structural parent.

The generic scan proves reference soundness and strict parent-before-child
order. A compositional preorder proof for the actual canonical blocks proves
that these are the correct semantic parents. Every recorded parent link is
an original arena edge and every valid auxiliary vertex/parent link is covered.
Both numerical endpoints refer to the claimed vertices in the actual list.
Erasing record metadata recovers exactly the canonical list.

The combined `OriginParentOffsets.prepareTimed` calls the verified
state-directory constructor once, scans its returned list once and retains
both its bundle and the parent records. Existing direct state queries work
on that retained bundle. No offset map, equality oracle or completed graph is
supplied to the implementation. List indexing and the preorder specification
appear in proofs, not inside the executable scan.

The scan counter is exactly `1+w*xs.length`, where `w=tagPrice+20`; output has
one record per input vertex. With `u=directory.key+directory.write+6`,
`A=reserveCell+push+19` and `D=OriginStateDirectory.blockBudget(c)`, the actual
combined preparation has counter at most

```
20+2*u+2*w + A*R + (5+(D+23*w)*Q)*T
<= 20+2*u+2*w + (2*A+5+4*(D+23*w))*N*T.
```

Unit-price substitution gives `78+8667*N*T`. This preserves the linear order
while charging the added scan. The entry point inherits `CGS P Agt (Fin n)`;
the preorder and parent-edge proofs themselves retain general finite states.
Primitive prices, backend reference/allocator behavior, dense conversion and
bit complexity remain explicit obligations. Compiler execution and preparation
of supplied CGS data are outside this entry point's counter.

These are parent records aligned with canonical vertices, not an already
assembled adjacency representation or the complete game edge set.

## Verification and corrections

- `1a17755d6dde31afb0c4435025e8477ebf6950ee` / CI `35982740521`: failure. Make context-update soundness cases explicit, and parenthesize List.getElem inside Option.some in the location invariant. No executable definition or theorem conclusion changed.
- `c183512236d81a3d616b499fd01d44fff74d2d5c` / CI `35983616970`: failure. Context soundness now passes. Convert the bounded List.getElem location hypothesis to its equivalent optional-lookup relation before induction, avoiding unresolved dependent lookup simplification. The public theorem and executable definitions are unchanged.
- `0238672c9cccc980c242c8ded3592ea4006983e2` / CI `35984477663`: success. The complete layer builds and all 306 exact selected declarations, including 27 new theorems, pass the axiom audit.

`lake build Path2` and the inspection entry exit 0. Exactly **306 selected
declarations**, including all **27 new theorems**, are audited within
`propext`, `Classical.choice` and `Quot.sound`. The run checks actual dependency
revisions and the unchanged PATH1 manifest. The retained
[audit](evidence/parent-offsets-ci/audit.json) reparses the decoded inspection
log against the exact expected-name list.

The artifact digest is GitHub metadata, not independently recomputed; the
archive has 14-day retention. Static checks and 12 evidence-helper tests are
separate from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies proof evidence for this block.

## Continuation

1. Emit structural indexed edges from each auxiliary record's parent and own
   address. Emit silent and move-response targets through the retained state
   directory, and add surrender edges and sink loops. Charge move combination,
   transitions and every emitted edge.
2. Assemble outgoing adjacency rows with a counted linear pass and prove full
   edge correspondence for the actual indexed origin graph.
3. Complete indexed weak-game transport and solver correctness/cost, justify
   dense CGS conversion and primitive representations, and compose `O(L+NT)`.

Full indexed graph construction, whole-execution cost and full written M1
flags remain false. Auxiliary-parent offsets and their composed preparation
counter are now separately checked. PATH1 and both main branches remain fixed.
No release or manuscript revision is included.
