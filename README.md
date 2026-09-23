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
the compiled origin weak game.** The theorem is
`Path2.WeakAcceptance.atl_weak_initial_iff_models`.
There are also coded-input and ACG-acceptance versions.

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
semantic vertices. Indexed edge destinations and edge-construction/solver
costs are still open.

The selected layer is Lean-checked on commit `61abd58b293735acd670beeee3818291a34a2955`.
[CI run 35884257336](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35884257336) built `Path2` with Lean 4.33.1 and inspected
**204 selected declarations**. Every selected report stayed within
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
silent atoms and surrender/totalization edges. Efficient indexed construction,
weak solving and a same-execution cost certificate remain open. The full
written M1 flag remains unset pending explicit reconciliation with the reduced
manuscript presentation; its numerical constants are not claimed here.

See the [statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_23_PREPARED_ORIGIN.md),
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

`Lean/Path2/` contains sixteen proof modules; `Lean/Verification/M1.lean` is the
inspection entry; `scripts/` contains the evidence helper; `docs/` records
statements and retained evidence; `provenance/` records fixed source identities.
The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.10. The academic LaTeX/PDF remains manuscript v0.02;
this Lean checkpoint is not a manuscript revision.
