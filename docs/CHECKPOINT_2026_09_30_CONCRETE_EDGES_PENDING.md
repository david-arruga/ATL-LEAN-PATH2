# Concrete indexed edge construction — historical pending record

Superseded by [checked checkpoint 0.0.42](CHECKPOINT_2026_09_30_CONCRETE_EDGES.md), source `c32cce4dfc413bb93197c5687997448b81d9781d`, [CI 36688689259](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36688689259). Earlier pending statements below are historical.

Source candidate only. Last checked checkpoint is 0.0.41, source
`a70e7d06fb454e80df3aeb1025240fe8e315126e`, CI `36587457628`.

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

## Proposed source bounds — pending Lean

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
