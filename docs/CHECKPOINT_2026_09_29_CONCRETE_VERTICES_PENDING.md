# Concrete global vertices and numbering — historical pending record

Superseded by [checked checkpoint 0.0.40](CHECKPOINT_2026_09_29_CONCRETE_VERTICES.md), source `12d3a9805f8dbdae4f3a800e1f7c13eac6c044ca`, [CI 36576118296](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36576118296). Earlier pending statements below are historical.

Baseline documentation head: `be70637d5e2f9b63e1fc74e5f3ef8f7f7e463344`; checked source `cf32feacb61162e3235f2d1fbedddaf2215c35af`, successful CI 36572636363. Candidate inventory: 110 proof modules and 1221 selected declarations, with 31 new selections in ConcreteVertices. All prior 109 modules, verifier, workflow, pins and both main branches remain unchanged.

## Actual construction

ConcreteVertices prepares the indexed concrete Program, signed Program states and dense CGS states once. It visits CGS states in ascending dense order and Program states in allocation/polarity order, invokes the actual concrete local constructor and tags each returned vertex with its source state pair. Payloads retain raw supports, mask atoms and actual cached tuple choices. Two terminal vertices are appended once. All map/flatMap/append, preparation, actual callback and local construction work is counted.

Exact ordered erasure is OriginCanonical.vertices for ConcreteModel.referenceListing. That Listing is proof-only and is not passed to the runtime algorithm. The result is proved duplicate-free both before and after erasure, and its semantic membership is exactly valid origin-game membership. Source tags are retained and agree with semantic origin tags.

numberedTimed then executes numberFromTimed once. Every valid output position i contains the identifier i and its actual concrete vertex. Dropping identifiers and erasing payloads returns the exact canonical semantic list. List indexing here is a proof specification, not a runtime constant-time lookup implementation or an inverse search.

## Proposed source bounds — pending Lean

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
