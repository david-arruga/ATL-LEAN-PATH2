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

**The executable initial-state Boolean is true exactly when the CGS satisfies
the compiled ATL input at its initial state.**

`Path2.OriginDecision.prepared_runTimed_iff_models` applies the decision
procedure to the actual game/predecessor constructor result. It requires an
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

The final decision adds exactly `directory.key+directory.read+labels.read+14`
to labelled solving: 17 at unit prices. It includes initial-index lookup,
the label read and its wrapper/default operations. These are checked counters
under explicit primitive prices, not native runtime measurements.

Construction remains separate from the displayed decision counter. In the
prepared-result theorem, the semantic expression constructs the bundle, but
the decision's `.2` component does not charge that construction expression.
A single constructor/decision execution counter is the next step.

## Verification and limits

The selected layer is Lean-checked on commit `f70ea5f1d80b095fc14bd36e9cc5f4d586c0f6fd`.
[CI run 36135392788](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36135392788) built `Path2` with Lean 4.33.1 and inspected
**751 selected declarations**, including **39 new theorems**. All reports
stay within `propext`, `Classical.choice` and `Quot.sound`. All 66 preceding
proof modules remain unchanged; there are now 72 proof modules.

Winning labels and the initial ATL decision are proved. Still open are the
single combined construction/decision counter, front-end/compiler preparation,
the full input and dense-representation cost contract, backend primitive
prices, executable strategy extraction and complete `O(L+NT)` execution.
Full written M1 also awaits reconciliation with the reduced manuscript
presentation. Manuscript v0.02 and its numerical claims are unchanged.

See the [statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_25_WINNING.md),
[module map](docs/MODULE_MAP.md),
[retained audit](docs/evidence/winning-ci/audit.json), and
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

`Lean/Path2/` contains 72 proof modules; `Lean/Verification/M1.lean` is the
inspection entry. `scripts/` contains the evidence helper, `docs/` records
statements and evidence, and `provenance/` records fixed source identities.
The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.26. The academic LaTeX/PDF remains manuscript v0.02;
this Lean checkpoint is not a manuscript revision.
