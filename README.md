# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Private development branch: `development/m1-verification`. PATH1 and both
original `main` branches remain fixed.

**Pending candidate:** the branch now also contains three unverified modules
for retaining concrete masks through compilation and counted atom emission.
GitHub Actions failed before allocating a runner or executing any step, on two
source commits and one retry. The last Lean-checked state remains **0.0.36**;
the 50 new selected declarations have not been checked. See the
[pending handoff](docs/CHECKPOINT_2026_09_28_MASK_PROGRAM_PENDING.md).
All checked results below refer to their explicitly identified checked source.

PATH2 retains the ATL-to-ACG compilation of PATH1 and connects it to an
explicit constructed weak game and a persistent solver. The target is a
correct complete execution with an accounted `O(L+NT)` cost under the finite,
explicit, fixed-agent contract. Logical correctness of the initial Boolean
is now checked; the full execution-cost contract remains open.

## Current checked result

**The finite dense-label entry prepares its label array, compiles the coded
formula, constructs and solves the game, and returns the correct ATL Boolean
with unit source counter at most `807+5*n*k+52111*N*T`.**

`Path2.LabelInputDecision.unit_correct_cost` certifies correctness and cost of
the same result. Its explicit row-major Boolean input has `n*k` cells; both
states and propositions already use dense indices. It prepares the array once
and passes its actual reader to `InputDecision`, charging each query's four
unit operations. An explicit complete no-duplicate CGS listing, transition
interface and agreement of the input cells with CGS labeling are still supplied.

The earlier generic `InputDecision.unit_correct_cost` and its bound
`803+52051*N*T` remain unchanged for their supplied-callback price convention.
Neither entry needs a supplied arena, rank table, winning strategy or winner
certificate. Full inherited listing construction and integration of the actual prepared
input directories into these decision entries remain open.

The latest component adds **concrete local choice and response consumers**.
They retain actual masks and move tuples, query the existing retained caches,
execute counted concrete combination/transition, and feed returned states into
the actual prepared state-index lookup. Their erased ordered outputs match the
existing origin-game choice/response rows under an explicit list-order contract,
with a complete specification witness. Costs belong to these new executions.

`ConcreteModel` prepares and retains both the view/backing caches and transition
directory with bound `7+(43+21*a+(51+32*a)*2^a)*T`. A local choice row costs at most
`(20+11*a)*jointMoveCount`; a response row costs at most
`(41+32*a+7*a*a+I(c))*row.length`, where `I(c)=key+read+8`.
Their state-index bundle and terminals are already prepared inputs.

These local consumers are not yet installed in the full constructor/decision.
Concrete mask/tuple provenance through compilation, schema/support emission and
canonical numbering, counted equality/membership and aggregate integration
remain open. `MaskInput`'s earlier formula entry and its supplied-interface
bound `804+52054*N*T` remain unchanged.

The checked semantic chain includes the ATL compiler and operational ACG
acceptance, the semantic origin game, Büchi/weak objective equivalence,
transport to the actual indexed graph, correct descending weak-game solving
and the direct initial-label query. The objective is **eventual even priority**;
the constructed priorities are nondecreasing along edges.

The solver's final player table has exact interpretations for both players:

- `some true` exactly characterizes the positional Accept winning region.
- `some false` exactly characterizes the positional Reject winning region.

All vertices receive a label. The winning induction uses finite relative
attractor ranks, the preserved exit guard, top-seed stability and positional
strategy extension. A play either enters an earlier region of the same player
or reaches the current top priority. These strategies and ranks are proof-only
witnesses; the executable decision does not compute them.

## Construction and counters

The actual construction builds canonical vertices, direct state directories,
auxiliary parent offsets, complete indexed edges, outgoing adjacency, cached
owner/priority metadata, a computed sufficient cap, predecessor rows and
initial outdegrees. Every endpoint is bounded, the graph is total and edge
multiplicities are preserved. Direct queries use indexed arrays.

The solver builds priority buckets from actual metadata, traverses them in
descending order, and reuses one queue and its residual counters. Each vertex
is processed once across all phases. Exact relative-attractor semantics,
label preservation and a telescoping work potential justify the aggregate
source counter; a generic Büchi round-count argument is not used for linearity.

Let `N` be coded input node count and `T` the sum of joint-move profile counts
over the explicitly listed CGS states. Let `V` be actual indexed vertices,
`M` stored edge occurrences, and `B=2*cap+4` generated priority levels.

| Checked quantity | Bound |
| --- | --- |
| Canonical vertex count | `V <= 92*N*T+2` |
| Reference origin edge-list length | `220*N*T+2` |
| Actual stored edge occurrences | `M <= 440*N*T+4` |
| Generated priority levels | `B <= 2*N+6` |
| Complete game/predecessor construction, unit source counter | `405+35241*N*T` |
| Generated labelled solving, unit source counter | `14+53*V+27*M+25*B <= 378+16806*N*T` |
| Solving plus initial Boolean answer, unit source counter | `31+53*V+27*M+25*B <= 395+16806*N*T` |
| Combined construction and Boolean decision, unit source counter | `801+52047*N*T` |
| Normalization and Program compilation, unit source counter | `1+4*N` |
| Coded formula through final Boolean, unit source counter | `803+4*N+52047*N*T <= 803+52051*N*T` |
| Dense label preparation and full coded decision, with concrete label reader | `807+5*n*k+52111*N*T` |
| Global transition directory preparation, unit source counter | `3+(10+4*a)*n+5*T <= 3+(15+4*a)*T` |
| CGS-facing query on that prepared directory | `9+6*a` |
| Generate all masks and move lists for one state, unit source bound | `7+7*a+(16+20*a)*2^a*D` |
| Total stored coalition moves for that state | `<= 2^a*D` |
| Global coalition cache preparation, unit bound | `3+(17+10*a+(21+20*a)*2^a)*T` |
| CGS-facing query returning the actual stored concrete move list | `12+6*a` |
| Concrete coalition/complement combination | `<=2+15*a+7*a*a` |
| Actual combined tuple through prepared transition query | `<=12+21*a+7*a*a` |
| Concrete caches plus retained ordinary view lists, unit preparation | `<=3+(28+17*a+(51+32*a)*2^a)*T` |
| Actual stored ordinary CGS move-list query | `12+6*a` |
| Concrete-mask formula through supplied-interface decision, unit convention | `<=804+52054*N*T` |
| Joint retained-cache and transition preparation, unit model prices | `<=7+(43+21*a+(51+32*a)*2^a)*T` |
| Concrete local choice row | `<= (20+11*a)*jointMoveCount C s` |
| Concrete local response row, unit key/read prices | `<= (51+32*a+7*a*a)*row.length` |

The final decision adds exactly `directory.key+directory.read+labels.read+14`
to labelled solving: 17 at unit prices. It includes initial-index lookup,
the label read and its wrapper/default operations. These are checked counters
under explicit primitive prices, not native runtime measurements.

`InputCompiler.compileTimed` returns the actual Program from counted
normalization and building; its value is exactly `compileInput f`.
`InputDecision.runTimed` passes that returned Program to `OriginPipeline` and
charges both counters plus one wrapper unit. At unit prices this gives
`(1+4*N) + (801+52047*N*T) + 1 = 803+4*N+52047*N*T`.
Since `T>=1`, the checked bound is `803+52051*N*T`. The arbitrary-price theorem
retains the existing pipeline constant and coefficient. Parsing/encoding,
supplied CGS data preparation and backend primitive-price realization remain
outside this source counter.

## Verification and limits

The selected layer is Lean-checked on commit `65ab70a57632644c594563a1cf74bef8c9a4b5d5`.
[CI run 36431706738](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36431706738) built `Path2` with Lean 4.33.1 and inspected
**1074 selected declarations**, including **29 new theorems**. All reports stay
within `propext`, `Classical.choice` and `Quot.sound`. All 97 previous proof
modules are unchanged; there are now 100 proof modules.

Dense label preparation, its actual indexed queries and their composition with
the correct ATL Boolean are checked. Joint-profile indexing and global
transition-directory preparation/query are also checked, as are concrete
coalition generation and global cache queries. Counted coordinate adapters,
concrete complement/equality and actual combination/transition composition are
checked. Parsing/encoding, sparse-to-dense and external-name conversion, full
inherited Listing consumer wiring, concrete mask/backing identity, equality/membership, prepared-model integration,
backend primitive realization and the complete `O(L+NT)` contract remain open.
Runtime strategy extraction and manuscript reconciliation are separate.
Manuscript v0.02 and its numerical claims are unchanged.

See the [statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_28_CONCRETE_CONSUMERS.md),
[input representation audit](docs/INPUT_REPRESENTATION.md),
[module map](docs/MODULE_MAP.md), and
[retained audit](docs/evidence/concrete-consumers-ci/audit.json).
Earlier dated checkpoints describe historical states.

## Fixed dependencies

- Lean: `leanprover/lean4:v4.33.1`.
- PATH1: `david-arruga/ATL-LEAN` at
  `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- mathlib and transitive revisions: the committed `lake-manifest.json`.

PATH1 is reused as a Git dependency. Its upstream manifest is retained in
`provenance/PATH1-lake-manifest.json`. CI checks the actual dependency revisions
and that manifest. Private dependency access uses the existing read-only
repository credential; neither pins nor CI gates are changed.

## Reproduce the selected layer

With authorized Git access and the exact toolchain installed:

```bash
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
python3 -B scripts/verify.py --static-only
lake exe cache get
python3 -B scripts/verify.py
```

The full helper requires `lake build Path2`, exact dependency revisions,
an unchanged upstream manifest and every report in `docs/EXPECTED_AXIOMS.json`.
Static checks and evidence-helper tests are distinct from Lean theorem checking.

## Layout

`Lean/Path2/` contains 100 proof modules; `Lean/Verification/M1.lean` is the
inspection entry. `scripts/` contains the evidence helper, `docs/` records
statements and evidence, and `provenance/` records fixed source identities.
The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.36. The academic LaTeX/PDF remains manuscript v0.02;
this Lean checkpoint is not a manuscript revision.
