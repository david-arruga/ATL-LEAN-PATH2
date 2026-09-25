# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Development branch: `development/m1-verification`. This is a private research
repository. PATH1 and both original `main` branches remain fixed.

PATH2 retains the ATL-to-ACG compilation of PATH1 and develops an
acceptance-preserving connection to weak games. The ACG remains an operational
input to the decision procedure. The target is a correct complete execution
with an explicitly accounted `O(L + NT)` counter under the agreed finite,
explicit, fixed-agent contract; that cost target is not yet a checked result.

## Current checked result

**ATL satisfaction at the CGS initial state is equivalent to Accept winning
the actual constructed indexed weak game.** The theorem
`Path2.ConstructedWeakGame.prepared_initial_win_iff_models` applies directly
to the constructor result, including its computed sufficient cap. There are
also semantic-origin and operational ACG-acceptance versions.

The actual origin graph now has an exact finite enumeration. Its generated
lists satisfy `vertices.length <= 92*N*T + 2` and
`edges.length <= 220*N*T + 2`, where `N` is coded input node count and `T` is
the sum of joint-move counts over the explicitly listed CGS states. Repeated
entries are counted. These are output-size bounds, not running-time bounds.

A prepared node array now preserves all original program lookups, schemas and
acceptance marks. Its instrumented support-query batch prepares the array once
and computes the original ordered supports with a counter bounded linearly in
program size plus query count, under explicit abstract primitive prices.
This removes the inherited per-query scan of all program rows.

That prepared path is now integrated into the actual complete origin vertex
list. Construction and consecutive occurrence numbering have a checked
`O(N*T)` counter for fixed explicit primitive prices, with exact reference-list
equality. Occurrence identifiers distinguish list positions, including repeated
semantic vertices. The canonical indexed edge-list implementation is described below.

A new canonical constructor removes repeated supports and atoms only inside
their bounded local lists (at most two and five entries). It produces each
valid semantic vertex exactly once, preserves the origin edge relation, and
retains an `O(N*T)` construction-and-numbering counter under explicit prices.
Canonical positions biject with valid semantic vertices. Direct arithmetic
keys for program/sign and dense CGS-state blocks are proved bounded and
injective.

For CGSs with states explicitly represented as `Fin n`, the state-block offset
directory is now actually initialized and filled by one scan of the generated
canonical list. Queries compute a key and read an array cell, returning the
proved correct canonical state index without a list search or fallback. The
same preparation execution has an `O(N*T)` counter; query counter is fixed
by the explicit primitive prices.

A counted preorder scan now records every auxiliary vertex's address and its
structural parent's address, using three optional references. The proofs cover
all support, atom and move-choice vertices and relate each parent link to the
original arena edge. The same preparation retains the state directory and
these parent records with an `O(N*T)` counter.

The combined constructor now emits the complete list of numerical edge pairs.
Structural links use those parent records; silent and move-response destinations
use the retained state directory; counted terminal addresses cover surrender
edges and sink loops. Edge membership is equivalent to the original arena edge
relation, and every endpoint is in range. The same execution, including all
earlier preparation, has an `O(N*T)` counter under explicit prices. At unit
prices its conservative bound is `200+20823*N*T`.

Outgoing adjacency is now actually constructed as an array of lists. A counted
vertex pass determines its size; one scan of the emitted pairs fills the rows
by direct reads, prepends and writes. Every stored row has exactly the original
edge membership, all targets are in range and every vertex has a successor.
The combined preparation includes all earlier construction and remains
`O(N*T)` under explicit prices, with conservative unit-price bound
`255+25591*N*T`. Direct row queries have counter `read+1`.

Exact semantic ranks and both polarity acceptance bits are now computed once
from the actual program rows, using at most two prior array cells per row.
The combined metadata constructor runs adjacency preparation once and uses
those cached ranks to produce an indexed array of owner/priority records.
Each record equals the original owner and weak priority. Priorities remain
bounded and nondecreasing on stored edges under the established cap condition.
Direct metadata queries have counter `read+1`; the complete constructor's
conservative unit-price bound is `322+28399*N*T`. Array and list-to-array
primitive prices stay explicit.

The new constructor computes its own sufficient cap by scanning the rank
array once, then reuses that same table for metadata. Its combined counter
has conservative unit-price bound `325+28417*N*T`. The actual indexed weak
game now uses the constructed rows and metadata, with a proved semantic
bijection and both directions of positional Accept winning transport. Its
directory-computed initial index is winning exactly when the operational ACG
accepts, hence exactly when a compiled ATL input holds. Semantic decoding and
inverse choice are confined to proofs. Initial lookup has a separate fixed
counter `directory.key+directory.read+9`. Program/input preparation, dense
conversion, backend prices and verified weak solving remain open.

The next constructor now prepares predecessor rows and initial outdegree
counters by scanning each actual outgoing row once. It preserves exact edge
multiplicities, including repeated targets, and proves bounded predecessors,
reverse edge membership and positive correct initial degrees. It retains the
same capped game and initial ATL characterization. Its complete conservative
unit-price counter is `405+35241*N*T`, still `O(N*T)` under explicit prices.
The finite sum of row lengths is proof-only. Weak-game decisions and their
total cost remain open.

A marked array queue now propagates through those actual predecessor rows.
It processes each queued vertex once and maintains exact residual successor
counts, including repeated edges. The complete run exhausts the queue within
the automatically selected `V-cursor` fuel. A remaining-work argument bounds
one complete propagation phase linearly in vertices plus stored edge occurrences.
With unit array prices the concrete wrapper has counter at most
`10+14*V+27*M`, hence `146+13168*N*T` for the compiled construction.
Queue initialization and seed requests are separate in that phase-only
result. The new complete seeded entry point below counts them as well. The
supplied and generated schedule costs are addressed below; the final winning
decision remains open.

The complete seeded call now returns exactly the least controllable-predecessor
fixed point containing its supplied seeds, for either player of the actual
constructed game. Seed inclusion, closure, leastness and the fixed-point equation
are proved independently of the executable loop. A direct array-mark query
returns precisely its membership Boolean. The complete call includes queue
allocation, every supplied seed request and exhaustive propagation, with unit
counter `17+16*V+27*M+14*S`, hence `157+13352*N*T+14*S` on the compiled game.
Repeated seeds contribute to S. The generated schedule below supplies these
seeds from priority buckets and reuses one queue. Runtime strategy extraction
and the full winning-decision counter remain open.

The mark now also has an exact positional reachability interpretation for
either player: it is true exactly when a legal strategy forces eventual
visitation of a supplied seed against every consistent valid play. A uniform
strategy reaches within the initial finite layer rank; a uniform opponent
strategy avoids all seeds from every unmarked vertex. The unmarked vertices
form a total subarena. Ranks and strategies are proof-only witnesses, with no
new runtime computation or cost. The persistent relative phases below reuse
that queue machinery. Weak-phase strategy composition and the final
eventual-priority winning decision remain open.

Persistent phases now reuse the same queue, marks and residual counters.
Newly marked active vertices are exactly the relative attractor, old marks
persist, and the remaining active graph stays total even when the selected
player changes. A work potential telescopes across the actual supplied phase
sequence. Including one queue initialization, its unit counter is
`6+16*V+27*M+15*K+14*S`, or `146+13352*N*T+15*K+14*S` on the compiled game.
K counts supplied phases and S all supplied seed occurrences, including repeats
and previously removed seeds. V and M are paid once across the sequence.
The generated entry below now supplies the priority schedule and bounds K/S.
The phase-player table is addressed below. Strategy composition and the final
weak winning decision remain open; this is not yet a complete `O(L+NT)` model-checking execution.

Priority buckets are now built from the actual colour metadata in one vertex
pass. The schedule traverses all `B=2*cap+4` levels in descending order, with
the level parity selecting the player. Its exact counts are `K=B` and `S=V`;
for compiled games, `B<=2*N+6`. Generation has unit counter `4+10*B+18*V`.
The new combined entry includes generation, one queue initialization and all
persistent phases, with checked unit source counter `11+48*V+27*M+25*B`, hence
`365+16346*N*T`. The boundary invariant is retained and every vertex is removed.
These marks record removal. The labelled entry below now stores the phase
players; eventual-priority classification is still needed for a model-checking
answer. Primitive/backend prices remain explicit, and construction retains its
separate counter.

An actual optional-player array now records each vertex's phase player on its
unique successful queue pop. Erasing this table yields exactly the old core
propagation result. Assigned cells are precisely processed vertices, old labels
persist across phases and new labels characterize the current relative attractor
with its selected player. Every vertex has an assignment after the generated
schedule. The exact extra loop/schedule counter telescopes with cursor increase.
Including table initialization, the additional unit counter is at most `3+5*V`;
the full labelled generated entry has bound `14+53*V+27*M+25*B`, hence
`378+16806*N*T`. Direct table queries cost `read+1` separately. The stored
player is not yet proved to win the eventual-priority objective: classification,
the initial winning Boolean and full model-checking execution remain open.

The actual cumulative label regions now satisfy a checked safety invariant.
An active vertex cannot have an edge into an earlier region labelled for its
owner. Exact phase updates preserve this guard. Nondecreasing edge priorities
make the current top seeds stable within the active arena; consequently each
cumulative player region is closed under an appropriate positional strategy.
This holds throughout the generated schedule from empty initial labels. At
the end, each vertex belongs to exactly one stored region, and each player has
a uniform legal strategy that keeps every consistent play inside its region.
A checked conditional extension lemma preserves objectives already enforced
by a strategy on an old closed region. These new results are proof-only and
leave every executable definition and counter unchanged. Eventual-priority
winning still requires a progress/parity argument in addition to permanence.

The selected layer is Lean-checked on commit `5cb3d467eadfb5fe361e61d2794cc86a7138c90f`.
[CI run 36132024613](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36132024613) built `Path2` with Lean 4.33.1 and inspected
**712 selected declarations**. Every selected report stayed within
`propext`, `Classical.choice`, and `Quot.sound`.

The chain combines compiler rank/descent, the concrete origin arena, global
origin/shared Büchi transport, same-arena Büchi/weak equivalence, explicit
shared/indexed winning transport, and inherited ACG acceptance/compiler
correctness. The statement requires the finite-CGS representation contract:
an explicit complete listing and Boolean labels matching the CGS labeling.
Abstract ATL coalition encoding is a logical specialization; coded `Input`
remains the executable-facing front end.

The semantic proof reuses PATH1's verified solver characterization as a
logical lemma. It does not execute that solver or claim its cost as the PATH2
target. Exact coverage, successor correspondence, finiteness and linear
output bounds are checked for the implemented origin presentation, including
silent atoms and surrender/totalization edges. Weak solving and the
whole-execution cost certificate remain open. The full
written M1 flag remains unset pending explicit reconciliation with the reduced
manuscript presentation; its numerical constants are not claimed here.

See the [statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_25_REGION_SAFETY.md),
[module map](docs/MODULE_MAP.md), and
[original repository/CI setup](docs/REPOSITORY_SETUP.md).
Earlier dated checkpoints describe historical states.

## Fixed dependencies

- Lean: `leanprover/lean4:v4.33.1`.
- PATH1: `david-arruga/ATL-LEAN` at
  `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- mathlib and transitive revisions: the committed `lake-manifest.json`.

PATH1 is reused as a Git dependency. Its upstream manifest is retained in
`provenance/PATH1-lake-manifest.json`. CI checks the actual dependency
revisions and that manifest. Private dependency access uses the existing
`PATH1_READ_TOKEN` repository secret.

## Reproduce the selected layer

With authorized Git access to PATH1 and the exact toolchain installed:

```bash
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
python3 -B scripts/verify.py --static-only
lake exe cache get
python3 -B scripts/verify.py
```

The full helper requires `lake build Path2`, exact dependency revisions,
an unchanged upstream manifest and every report in `docs/EXPECTED_AXIOMS.json`.
Static checks and the 12 evidence-helper tests are distinct from Lean theorem
checking and model-checker experiments.

## Layout

`Lean/Path2/` contains sixty-six proof modules; `Lean/Verification/M1.lean` is the
inspection entry; `scripts/` contains the evidence helper; `docs/` records
statements and retained evidence; `provenance/` records fixed source identities.
The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.25. The academic LaTeX/PDF remains manuscript v0.02;
this Lean checkpoint is not a manuscript revision.
