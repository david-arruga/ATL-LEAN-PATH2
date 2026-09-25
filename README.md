# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Private development branch: `development/m1-verification`. PATH1 and both
original `main` branches remain fixed.

PATH2 retains the ATL-to-ACG compilation of PATH1 and connects it to an
explicit constructed weak game and a persistent solver. The target is a
correct complete execution with an accounted `O(L+NT)` cost under the finite,
explicit, fixed-agent contract. Logical correctness of the initial Boolean
is now checked; the full execution-cost contract remains open.

## Current checked result

**One executable construction-and-decision call returns the correct ATL Boolean
and has a combined unit source counter bounded by `801+52047*N*T`.**

`Path2.OriginPipeline.compiled_unit_correct_cost` certifies correctness and
cost of the same returned result. The execution constructs the game and its
predecessor data once, then solves that actual returned bundle. It requires an
explicit complete no-duplicate CGS listing and a Boolean letter function
matching the CGS labeling. It does not require a supplied arena, rank table,
winning strategy or winner certificate.

The checked semantic chain includes the ATL compiler and operational ACG
acceptance, the semantic origin game, Büchi/weak objective equivalence,
transport to the actual indexed graph, correct descending weak-game solving
and the direct initial-label query. The objective is **eventual even priority**;
the constructed priorities are nondecreasing along edges.

The final table has exact interpretations for both players:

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

The final decision adds exactly `directory.key+directory.read+labels.read+14`
to labelled solving: 17 at unit prices. It includes initial-index lookup,
the label read and its wrapper/default operations. These are checked counters
under explicit primitive prices, not native runtime measurements.

`OriginPipeline.runTimed` now charges both actual calls and one wrapper unit:
`(405+35241*N*T) + (395+16806*N*T) + 1 = 801+52047*N*T`.
Its symbolic theorem keeps every primitive price explicit. The new bound is
linear in `N*T` for fixed prices. The supplied `Program` compilation and CGS
input preparation are outside this counter; the theorem does not yet charge
all work from raw input to the final answer.

## Verification and limits

The selected layer is Lean-checked on commit `2b5cfd485b9abbd6931ce00ac07b6fb55907299e`.
[CI run 36176146555](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36176146555) built `Path2` with Lean 4.33.1 and inspected
**767 selected declarations**, including **16 new theorems**. All reports
stay within `propext`, `Classical.choice` and `Quot.sound`. All 72 preceding
proof modules remain unchanged; there are now 73 proof modules.

Winning labels, the initial ATL decision and the combined construction/decision
counter are proved. Still open are front-end/compiler preparation,
the full input and dense-representation cost contract, backend primitive
prices, executable strategy extraction and complete `O(L+NT)` execution.
Full written M1 also awaits reconciliation with the reduced manuscript
presentation. Manuscript v0.02 and its numerical claims are unchanged.

See the [statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_25_PIPELINE.md),
[module map](docs/MODULE_MAP.md),
[retained audit](docs/evidence/pipeline-ci/audit.json), and
[repository setup](docs/REPOSITORY_SETUP.md).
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

`Lean/Path2/` contains 73 proof modules; `Lean/Verification/M1.lean` is the
inspection entry. `scripts/` contains the evidence helper, `docs/` records
statements and evidence, and `provenance/` records fixed source identities.
The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.27. The academic LaTeX/PDF remains manuscript v0.02;
this Lean checkpoint is not a manuscript revision.
