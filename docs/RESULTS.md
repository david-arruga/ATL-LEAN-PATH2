# PATH2 selected Lean layer — checked status

Checked source: `7fef10d2480b8e1564b0d056b0e52c98c26c90a5`.
[CI run 35876788602](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35876788602) succeeded with Lean 4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`.
Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exited 0.
The verifier accepted exactly **142 selected declarations**, all within
`propext`, `Classical.choice`, and `Quot.sound`. This is a selected audit, not
an inventory of every theorem in the dependency closure.

## Checked semantic and finite-graph chain

| Layer | Checked result |
| --- | --- |
| Compiler rank | Formula and occurrence-Program rank/descent on executable supports |
| Origin arena | Concrete validity/edges, totality and bounded-round recolouring witness |
| Origin/shared | Local successor lifting/erasure and global Accept Büchi winning equivalence |
| Büchi/weak | Same positional and historical winning strategies for both players; equal winning regions |
| Shared/indexed | Explicit two-way positional Accept winning transport through the closed vertex listing |
| Initial input | Origin weak victory iff compiled ACG acceptance iff coded ATL meaning |
| Initial ATL | Origin weak victory iff the original ATL formula holds at the initial CGS state |
| Origin enumeration | Listed vertices iff valid; listed successors iff legal edges; finite valid subtype |
| Origin output size | Vertex-list length at most `92*N*T+2`; edge-list length at most `220*N*T+2` |

The existing `Path2.WeakAcceptance.atl_weak_initial_iff_models` and its
coded-input/ACG-acceptance versions are unchanged. Their finite-CGS contract
requires an explicit complete listing and Boolean labels matching `C.labeling`.
The coded `Input` is the executable-facing front end; abstract ATL coalitions
use the inherited logical encoding. The ACG Program remains an intermediate
object, and PATH1 solver correctness is used propositionally as a semantic
bridge, without invoking that solver in a PATH2 execution.

## New enumeration and bounds

All **37 new theorem declarations** are selected: 15 in `OriginEnumeration`
and 22 in `OriginSize`. Principal statements are:

- `Path2.OriginEnumeration.mem_vertices_iff_valid`
- `Path2.OriginEnumeration.valid_vertices_finite`
- `Path2.OriginEnumeration.mem_successorList_iff_edge`
- `Path2.OriginEnumeration.successors_closed`
- `Path2.OriginEnumeration.successorList_total`
- `Path2.OriginEnumeration.mem_edges_iff`
- `Path2.OriginSize.compiled_vertices_length_le`
- `Path2.OriginSize.compiled_edges_length_le`

Enumeration traverses each program state at each listed CGS state. It creates
auxiliary vertices only from actual generated supports and their local schema
atoms. It then lists the relevant coalition/complement moves. It does not
enumerate the full Cartesian origin-vertex type or scan all possible supports.
Successor lists have exact edge membership; every successor of a listed vertex
is listed, and every valid vertex has a successor.

Let `Q = (programStateList p).length`, `N = inputNodeCount f`,
`d_s = jointMoveCount C s` and `T = moveVolume C E = sum_s d_s`.
The proved bounds count repeated entries, and thus also bound distinct graph
elements. No duplicate-free indexed representation is asserted.

| Quantity | Proved upper bound |
| --- | --- |
| Local generated supports | `2` |
| Local schema atoms filtered to one support | `5` |
| Vertex entries per `(q,s)` block | `23*d_s` |
| Outgoing edge entries per `(q,s)` block | `55*d_s` |
| All vertex entries | `23*Q*T+2` |
| All edge entries | `55*Q*T+2` |
| Compiled vertex entries, using `Q <= 4*N` | `92*N*T+2` |
| Compiled edge entries, using `Q <= 4*N` | `220*N*T+2` |

The response-row proof uses the checked product identity between coalition
and complementary coalition move counts and `d_s`. It sums those rows locally,
rather than multiplying all vertices by a global maximum degree. Constants
include silent-atom vertices, empty supports, surrender edges and both sinks
of the actual implemented presentation. They are deliberately loose and are
not imported from the reduced manuscript arena.

## Remaining obligations

Concrete origin finiteness and output-volume accounting are now closed. A
linear number of produced entries does not prove linear execution time.
Program/schema access, labels, move/transition access, construction of codes,
index assignment and any duplicate handling still need an explicit cost model
and a proved efficient implementation. In particular, global linear searches
per edge or quadratic deduplication would not follow from this result.

The next bounded implementation block should refine the support-local graph
into a directly indexed representation, proving its correspondence with this
arena and accounting for the actual operations. Then formalize efficient weak
solving and compose correctness and costs into the same-execution
`O(L + NT)` certificate under the agreed explicit, fixed-agent contract.

`whole_execution_cost_certificate=false` remains intentional. The full written
`m1_complete` flag is also left unchanged: this checkpoint proves the stated
finite weak-reduction ingredients for the implemented graph, but has not
reconciled every clause/numerical constant of the manuscript's reduced
presentation. That reconciliation is separate from the remaining algorithmic
cost obligations. No Python model-checker experiment or runtime benchmark was
performed. The manuscript remains v0.02.

See the [checkpoint](CHECKPOINT_2026_09_23_M1_ORIGIN_SIZE.md) and
[retained selected audit](evidence/m1-origin-size-ci/audit.json).
