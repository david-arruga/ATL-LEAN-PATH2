# Concrete construction and decision — historical pending record

Superseded by [checked checkpoint 0.0.44](CHECKPOINT_2026_09_30_CONCRETE_DECISION.md), source `637d5a472452790cef54428144535aeba287debb`, [CI 36698164027](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36698164027). Earlier pending statements below are historical.

Source candidate only. Last checked checkpoint is 0.0.43, source
`22d5f1fb4794237d1c5d22528a97c773fb312fa6`, CI `36693075885`.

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

## Proposed source bounds — pending Lean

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
