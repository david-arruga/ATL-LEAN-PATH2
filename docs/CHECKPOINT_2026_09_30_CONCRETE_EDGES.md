# PATH2 concrete indexed edges — 30 September 2026

## Reproducible state

- Private repository `david-arruga/ATL-LEAN-PATH2`, branch `development/m1-verification`.
- Starting checked documentation head `1f54d073bad2be38a1c29f6d8f798c1683d550ff`.
- Previous checkpoint 0.0.41, checked source `a70e7d06fb454e80df3aeb1025240fe8e315126e`.
- Checked source `c32cce4dfc413bb93197c5687997448b81d9781d`, tree `3911c378cc1db31fd4a1ccf951a3ad67e4036787`.
- [Successful CI 36688689259](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36688689259), attempt 1, job `109800465174`.
- Artifact `path2-m1-l0-36688689259-1`, ID `11084952958`.
- GitHub-reported SHA-256 `d2afae38e5b9127b6d53f945ead5cb779f6e6aea393f7dc06b2f6ea862cebdf9` (not independently recomputed).
- PATH1 pin/main `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency pins, verifier and workflow unchanged.

All 113 proof modules compile and both Lean commands exit zero. The unchanged
verifier accepts all 1276 selected reports, including 30 new declarations in
ConcreteEdgeTargets and ConcreteEdges. All 1246 preceding reports, 111 preceding
modules and all initial new statements/runtime definitions are unchanged.
Allowed dependencies remain `propext`, `Classical.choice`, `Quot.sound`.
This selected audit is not a census of the dependency closure. Lean ran in
GitHub Actions; no local Lean verification is claimed.

The [retained audit](evidence/concrete-edges-ci/audit.json) preserves every
selected report and the exact successful source/run metadata. A documentation
commit records checkpoint 0.0.42; the pending record is historical.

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

## Compilation history

- Source `9230ba5482cea79ad5b37ec12b56d58a57d99b4f`, CI `36686487043`: Four proof failures in ConcreteEdgeTargets; ConcreteEdges not reached. Normalize mapped-list length after projecting terminal specification, and explicitly apply the already-proved choiceTimed refinement in decode and cost proofs. Only proof bodies and erased terminal proof fields changed.
- Source `5a8f773fe00cf9d5a30352a76ef4c61ee6ac961e`, CI `36687631798`: ConcreteEdgeTargets compiles; three transport-proof failures in ConcreteEdges, with no other new declaration errors reported. Type the projected terminal equality explicitly and map the actual lookup equalities by congruence, avoiding rewriting through a local bundle alias. Proof-only changes; algorithms, counters and statements retained.
- Source `c32cce4dfc413bb93197c5687997448b81d9781d`, CI `36688689259`: Success: all 113 modules compile, both Lean commands exit zero and all 1276 selected reports accepted. All 30 initial statements and runtime calculations retained; only theorem bodies and two erased terminal proof fields corrected.

## Continuation

Build concrete adjacency arrays from these exact indexed edge occurrences, retain concrete vertex metadata for owner/priority queries, and connect the existing solver through a proof-only semantic view. Then compose actual model/formula/label preparation and the final concrete decision entry, with the same-result full source counter. Preserve all preceding semantic and supplied-interface theorems.
