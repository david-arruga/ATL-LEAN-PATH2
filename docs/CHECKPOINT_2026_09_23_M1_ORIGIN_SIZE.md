# PATH2 origin enumeration and output-size checkpoint — 23 September 2026

## Reproducible state

- Repository: `david-arruga/ATL-LEAN-PATH2`, private.
- Branch: `development/m1-verification`.
- Starting head: `7a818592c088fde52ee1f8386f8afa275a7664f1`.
- Lean-checked source: `7fef10d2480b8e1564b0d056b0e52c98c26c90a5`.
- Source tree: `f819c3f0671333ec5ce18ddf4678234090710b71`.
- PATH1: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock unchanged.
- [Successful CI run 35876788602](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35876788602), job `107234662942`, attempt 1.
- Artifact: `path2-m1-l0-35876788602-1`, ID `10757914029`.
- GitHub-reported archive SHA-256: `8ff7bcd20ab3153001851327982de0c39525c387450ff71f4fac02b373614298`.
- Package checkpoint: 0.0.8; academic manuscript remains v0.02.

The documentation commit following this source changes only README, VERSION
and files under docs/. It does not replace the checked source identity. The
workflow intentionally ignores documentation-only pushes.

## Result

The actual valid origin arena now has a concrete finite enumeration, exact
successor/edge membership and proved linear output-volume bounds. These
results complement the existing initial-state equivalence between ATL
satisfaction, ACG acceptance and Accept winning the compiled origin weak game.

`OriginEnumeration` creates supports only from the actual program transition,
filters the at-most-five schema atoms locally, and lists the appropriate
coalition moves. It includes all valid origin vertices and no invalid ones.
Successor rows match `OriginArena.Edge`, are closed inside the enumeration,
and are nonempty for every valid vertex. A finite-subtype proof uses the list
as a mathematical witness; its proof-only `toFinset` is not an operational
deduplication algorithm used by the constructor.

`OriginSize` proves vertex/edge list bounds of `92*N*T+2` and `220*N*T+2`
for coded input, with `N = inputNodeCount f` and `T = moveVolume C E`.
The edge accounting factors coalition and complement moves into the joint
move count. These lengths count duplicates, including equal successor states
reached by different joint moves. Both bounds include all auxiliary/sink and
surrender/totalization cases. No manuscript constants were copied without
proof. The statement inventory and local constants are in [RESULTS.md](RESULTS.md).

## Verification and correction history

Source `e863b599822de090c3f6390cfbd61520b120a43d` failed run `35875127415`
at one subtype-projection inference in the finiteness proof. The correction
explicitly specifies the projection's domain.

Source `6eea29450db14b3d4ec71b456f2e42a055e1b05b` passed the enumeration
module but failed run `35876021668` on two symmetric response-row sum goals.
The correction unfolds `Function.comp_def` before simplifying the mapped
successor lengths. No theorem statement, hypothesis, pin or verification gate
was weakened in either correction.

The successful source passed `lake build Path2` and the axiom inspection,
both with exit code 0. Exactly **142 selected declarations** were accepted,
including all **37 new theorems**, and every report stayed within
`propext`, `Classical.choice` and `Quot.sound`. Actual dependency revisions and
the unchanged PATH1 manifest were checked in the same run. The decoded
inspection log was re-parsed with the repository's exact-name verifier;
[audit.json](evidence/m1-origin-size-ci/audit.json) retains the reports and
source/run provenance. The artifact digest is GitHub metadata, not an
independently recomputed ZIP digest; the full artifact has 14-day retention.

Local static checks passed. CI also ran the 12 evidence-helper tests, distinct
from theorem checking and from model-checker experiments. Local Lean/lake
were unavailable, so proof-checking evidence is the actual remote run. No
Python model-checker experiment or runtime benchmark was performed.

## Exact continuation point

The finite presentation and its linear output volume are checked. The next
bounded block is an efficient indexed-constructor refinement with explicit
operation accounting and a correspondence theorem to this origin graph.
Avoid charging only emitted entries while hiding expensive schema lookups,
state/code conversions, all-vertex searches or global deduplication. Retain
the finite, explicit, fixed-agent representation contract and account for
preparing labels/listings rather than assuming that work is free.

One concrete inherited hotspot is `ATLExecutable.lookupRow`: it traverses
`Store.rows` and compares the requested index with `rows.length` at recursive
steps. `programSchema` reaches it through `programNode`/`baseNode`. A prepared
indexed node/schema table with a proved lookup correspondence is a useful
first refinement; this checkpoint does not treat those accesses as constant
time by definition.

The current lists may repeat vertices and successors. Choose and prove either
bounded local canonicalization/direct indices, or a representation that keeps
multiplicities with a justified solver interface. No cost-free deduplication
or indexing is supplied by list membership equivalence.

Then implement and verify efficient weak-game solving and compose its cost
with construction and compilation in one actual `O(L + NT)` execution.
`whole_execution_cost_certificate=false` and
`efficient_origin_construction_cost_checked=false` remain set. Full written
M1 is not reclassified in this checkpoint: the concrete finite weak-reduction
ingredients are proved, while a clause-by-clause manuscript/code reconciliation
for the different arena presentation and constants remains to be recorded.
This does not reopen the already checked semantic or output-size theorems.

PATH1 and both main branches remain fixed; PR #1 remains open and draft.
No merge, release or manuscript revision is part of this checkpoint.
