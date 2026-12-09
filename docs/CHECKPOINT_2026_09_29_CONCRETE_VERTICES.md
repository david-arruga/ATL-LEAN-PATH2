# PATH2 concrete global vertices and numbering — 29 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`; branch `development/m1-verification`.
- Starting checked documentation head: `be70637d5e2f9b63e1fc74e5f3ef8f7f7e463344`.
- Previous checkpoint: 0.0.39, source `cf32feacb61162e3235f2d1fbedddaf2215c35af`.
- Lean-checked source: `12d3a9805f8dbdae4f3a800e1f7c13eac6c044ca`; tree `09355f719524104c4dd3e7300cc92f62c0316065`.
- [Successful CI 36576118296](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36576118296), attempt 1, job `109432063216`.
- Artifact `path2-m1-l0-36576118296-1`, ID `11038137833`.
- GitHub-reported SHA-256: `57ad4c382b8913d220b28d26c701e95056331539e968535cfb67f43c64d41cda` (not independently recomputed).
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.

All 110 proof modules compile; both Lean commands exit zero. The unchanged
verifier accepts all 1221 selected reports, including 31 new ConcreteVertices
declarations. All 1190 preceding reports and 109 preceding modules remain
unchanged, as do the initial new statements and executable definitions.
Allowed dependencies remain `propext`, `Classical.choice`, `Quot.sound`.
This selected inspection is not a census of the dependency closure.
Lean ran in GitHub Actions; no local Lean verification is claimed.

The [retained audit](evidence/concrete-vertices-ci/audit.json) preserves every
selected report and the successful source/run metadata. A documentation-only
commit records checkpoint 0.0.40; the pending record is historical.

## Actual construction

ConcreteVertices prepares the indexed concrete Program, signed Program states and dense CGS states once. It visits CGS states in ascending dense order and Program states in allocation/polarity order, invokes the actual concrete local constructor and tags each returned vertex with its source state pair. Payloads retain raw supports, mask atoms and actual cached tuple choices. Two terminal vertices are appended once. All map/flatMap/append, preparation, actual callback and local construction work is counted.

Exact ordered erasure is OriginCanonical.vertices for ConcreteModel.referenceListing. That Listing is proof-only and is not passed to the runtime algorithm. The result is proved duplicate-free both before and after erasure, and its semantic membership is exactly valid origin-game membership. Source tags are retained and agree with semantic origin tags.

numberedTimed then executes numberFromTimed once. Every valid output position i contains the identifier i and its actual concrete vertex. Dropping identifiers and erasing payloads returns the exact canonical semantic list. List indexing here is a proof specification, not a runtime constant-time lookup implementation or an inverse search.

## Lean-checked source bounds

Let r=p.store.next, D_s=jointMoveCount C s, T=sum_s D_s over the actual dense state traversal, and k bound the actual counted label reader. Let E=12+2*(multiply+add+4)*a+equal, B=2*read+1156+10*a+k+134*E, and K=B+547+110*a.

| Component | Bound |
| --- | --- |
| Signed Program states | length 2*r; cost <=3+16*r |
| Tagged local block | length <=23*D_s; cost <=K*D_s |
| All concrete vertices | length <=46*r*T+2 |
| Complete vertex construction | 13+(reserveCell+push+19)*r+(10+(K+211)*(2*r))*T |
| Construction plus consecutive identifiers | 25+(reserveCell+push+19)*r+(10+(K+326)*(2*r))*T |
| Numbered compiled-Program specialization, N=inputNodeCount f | 25+(2*(reserveCell+push+19)+10+4*(K+326))*N*T |
| Compiled-Program vertex length | <=92*N*T+2 |

The compiled specialization is a bound for a supplied compiled Program; it does not charge or execute formula compilation. The prepared concrete model and counted label reader are supplied. Source-operation prices use the inherited unit Nat/record convention and explicit array/key prices. The coefficient depends on a and callback prices; this is not a backend/bit/heap claim.

State directories, concrete indexed edges, model/input preparation composition, complete concrete decision installation and the full O(L+NT) execution certificate remain open. Existing supplied-interface decision results, PATH1, main, Python and manuscript v0.02 remain unchanged.

The user requested continuous active-session CI monitoring and autonomous correction. Clearly distinguish writing proofs, waiting for dependency setup, compiling and auditing. PR #1 stays draft/open/unmerged.

## Compilation history

- Source `a12ece74075a92e61a6030e77eb547f31e32f7fd`, CI `36575062834`: Two global length/cost arithmetic proofs failed; other new declarations reported no errors. Normalize the actual finRangeTimed output in both goals to match the already normalized hypotheses. No algorithm, counter or public statement changes.
- Source `12d3a9805f8dbdae4f3a800e1f7c13eac6c044ca`, CI `36576118296`: Success: all 110 proof modules compile; both Lean commands exit zero; all 1221 selected reports accepted. All 109 previous proof modules, 1190 preceding reports and 31 initial new statements/runtime definitions preserved.

## Continuation

Build the state-position and parent-offset directories from these actual tagged concrete vertices, with erasure correspondence to the existing indexed construction. Install ConcreteResponses in indexed edge generation while retaining actual tuple choices. Compose model/formula/label preparation with global construction and the final decision entry; preserve the preceding semantic and supplied-interface theorems.
