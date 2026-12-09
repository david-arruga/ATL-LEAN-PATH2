# PATH2 concrete construction and decision — 30 September 2026

## Reproducible state

- Private repository `david-arruga/ATL-LEAN-PATH2`, branch `development/m1-verification`.
- Starting documentation head `72ba56d72ded658b542ab145cd4c73d85e4331a3`.
- Previous checkpoint 0.0.43, checked source `22d5f1fb4794237d1c5d22528a97c773fb312fa6`.
- Checked source `637d5a472452790cef54428144535aeba287debb`, tree `8861d94f8df610c6e00815fa222f41d08b9fb549`.
- [Successful CI 36698164027](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36698164027), attempt 1, job `109831016976`.
- Artifact `path2-m1-l0-36698164027-1`, ID `11089342328`.
- GitHub-reported SHA-256 `93e2473b0714327434956917a3d90e0c4b2664a5a5b51cd3e67afb49caea9f01` (not independently recomputed).
- PATH1 pin/main `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.

All 118 proof modules compile and both Lean commands exit zero. The unchanged
verifier accepts all 1338 selected reports, including 30 new declarations in
ConcreteCapped, ConcreteSolverData and ConcreteDecision. All 1308 preceding
reports, 115 preceding modules and all initial statements/runtime definitions
are unchanged. Allowed dependencies remain `propext`, `Classical.choice`,
`Quot.sound`. This selected audit is not a census of the dependency closure.
Lean ran in GitHub Actions; no local Lean verification is claimed.

The [retained audit](evidence/concrete-decision-ci/audit.json) preserves every
selected report and exact successful source/run metadata. A documentation
commit records checkpoint 0.0.44; the pending record is historical.

## Actual construction and decision

ConcreteCapped constructs the actual concrete adjacency once, prepares the native
rank table once, scans those cells to compute a sufficient maximum, and reuses
the same table for metadata assembly. It retains the cap and concrete metadata
with exact edge correspondence and totality. A supplied compiled mask Program
has computed cap at most N+1 and at most 92*N*T+2 vertices. Neither a cap nor a
rank table nor a completed graph is supplied to this constructor.

ConcreteSolverData transposes the actual outgoing rows and stores their lengths
in degree arrays. Every occurrence is preserved, including duplicate edges.
Predecessor membership is equivalent to the actual semantic edge relation;
multiplicities agree exactly, all predecessor indices are bounded and every
initial outdegree is positive. The predecessor mass equals the exact original
concrete edge occurrence count. No supplied inverse graph is used.

ConcreteDecision directly uses those native fields with the existing generic
counted schedule, queue, residual-counter and labelled-attractor primitives.
Owners and colours are direct metadata-array reads. The initial position comes
from the actual concrete state directory. No executable definition calls a
semantic bundle view, erases the concrete vertex list, or executes the reference
constructor. Proof-only views share actual directory, metadata and solver arrays.

The generated schedule, labelled solver and final Boolean/counter pair refine
the checked reference solver exactly. Every vertex is labelled; true/false labels
characterize the corresponding winning regions. With the compiled Program and
the actual label-reader agreement, the Boolean is true exactly when the CGS
satisfies the original concrete-mask ATL formula, and false exactly when it does
not. prepareAndRunTimed performs one full graph/solver-data construction followed
by one solve-and-answer call and charges both returned counters plus its wrapper.

## Lean-checked source bounds

Let r=p.store.next, N=inputNodeCount f, T=ConcreteVertices.volume C,
U=PositionDirectory.scanUnit d, V=ParentOffsets.scanUnit tagPrice,
E=ConcreteEdges.edgeBudget a d, J=IndexedAdjacency.edgeUnit adj,
A=c.reserveCell+c.push+19, G=ConcreteAdjacency.blockBudget c kp equal a k d tag adj,
MC=OriginMetadata.extraConstant m copyCell, MQ=OriginMetadata.extraCoefficient m copyCell,
R=RankCap.scanUnit m, SC=OriginSolverData.extraConstant pred deg,
SQ=OriginSolverData.extraCoefficient pred deg. Label queries cost at most k.

- Cap construction adds exactly 3+R*r to the metadata constructor at that cap.
- Capped construction costs at most
  51+2*(U+V)+2*E+2*adj.initCell+4*J+MC+(2*A+10+4*G+MQ+2*R)*N*T.
- Solver-data preparation adds at most SC+SQ*N*T.
- Let W=OriginLabelledSchedule.vertexUnit g propagation labels,
  F=CounterPropagation.arcUnit propagation and
  H=OriginPrioritySchedule.bucketUnit g propagation.
  For initial-position prices i and label-array prices l,
  DC=28+i.key+i.read+l.read+2*W+4*F+6*H and DQ=92*W+440*F+2*H.
- Solve-and-answer on the prepared concrete bundle costs at most DC+DQ*N*T.
- Full concrete preparation plus decision costs at most
  52+2*(U+V)+2*E+2*adj.initCell+4*J+MC+SC+DC+
  (2*A+10+4*G+MQ+2*R+SQ+DQ)*N*T.

All bounds concern the same returned executable result with explicit abstract
source-operation prices. Metadata access prices retain the existing wrapper
convention. Backend allocation, copy-on-write, bit and heap costs are separate.

## Remaining scope

The Program, prepared concrete model tables and counted label reader remain
supplied. The compiled-Program specialization does not run or charge formula
compilation. Complete model/formula/label input preparation through this concrete
decision and its full O(L+NT) execution certificate remain open. The old
supplied-interface entries and all 115 prior proof modules remain unchanged.
PATH1, both main branches, pins, verifier/workflow, Python and manuscript are fixed.

## Compilation history

- Source `8ce5e8f39e8f228478544b373b71e84b5c00f356`, CI `36695793965`: One proof failure in ConcreteCapped.prepareTimed_cost: omega treats erased/native Program sizes as distinct atoms; later modules not reached. Normalize erased Program allocation count with an explicit rfl equality before arithmetic. Algorithms, counters and all30 statements retained.
- Source `c321ae61b9e0e960c618b0f7e18bdbab19980603`, CI `36696868422`: ConcreteCapped and ConcreteSolverData compile. ConcreteDecision has one cost normalization failure and a timeout inferring the full constructed bundle for final correctness. Rewrite the solver-data game projection before arithmetic and supply the exact constructed bundle explicitly to the correctness theorem. Proof bodies only; all30 statements and runtime definitions retained.
- Source `637d5a472452790cef54428144535aeba287debb`, CI `36698164027`: Success: all 118 proof modules compile, both Lean commands exit zero and all 1338 selected reports accepted. Three proof bodies corrected across three source runs; all 30 initial statements and every runtime definition retained.

## Continuation

Compose actual mask formula compilation, concrete model/transition/cache preparation and dense label preparation with ConcreteDecision.prepareAndRunTimed. Prove original-input satisfaction and the aggregate same-result O(L+NT) source bound under the explicit finite fixed-agent contract. Preserve the old supplied-interface results and distinguish backend/encoding obligations.
