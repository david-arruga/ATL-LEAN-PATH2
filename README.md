# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Development branch: `development/m1-verification`. This is a private research
repository. PATH1 and the original PATH2 `main` remain fixed.

PATH2 retains the ATL-to-ACG compilation of PATH1 and develops an
acceptance-preserving connection to weak games. The ACG remains an operational
input to the decision procedure. The target is a correct complete execution
with an explicitly accounted `O(L + NT)` counter under the agreed finite,
explicit, fixed-agent contract; that target is not yet a checked result.

## Current evidence boundary

The selected M1 layer is **Lean-checked** on commit
`fe33df0818489a4e96987da9c83885b53458cd07`.
[GitHub Actions run 35865420213](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35865420213)
built `Path2` with Lean 4.33.1 and inspected all **86 selected declarations**.
Every selected report stayed within `propext`, `Classical.choice`, and
`Quot.sound`.

The checked layer includes compiler rank/descent, the concrete valid origin
arena, local and global transport to PATH1's raw shared Büchi game, and
same-arena Büchi↔weak equivalence. The new objective preserves the same
positional and historical winning strategies for both players. For compiled
input, the checked Accept winning-region equivalence composes all the way
from the raw shared Büchi game to the origin weak game.

The next step is explicit transport from that raw game to PATH1's
indexed/semantic acceptance game at the initial vertex, followed by the
inherited ATL correctness composition. Finiteness/output-size bounds for the
chosen concrete presentation also remain necessary for full written M1.
Thus **M1 is not yet complete**. An efficient executable constructor, weak
solver and whole-execution cost certificate are subsequent blocks.

See the [checked statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_23_M1_WEAK_OBJECTIVE.md),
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
revisions and that manifest. Private dependency access is configured through
the existing `PATH1_READ_TOKEN` repository secret.

## Reproduce the selected layer

With authorized Git access to PATH1 and the exact toolchain installed:

```bash
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
python3 -B scripts/verify.py --static-only
lake exe cache get
python3 -B scripts/verify.py
```

The full helper requires a successful `lake build Path2`, exact dependency
revisions, an unchanged upstream manifest and every report in
`docs/EXPECTED_AXIOMS.json`. Static checks and the 12 evidence-helper tests
are distinct from Lean theorem checking and model-checker experiments.

## Layout

`Lean/Path2/` contains eight proof modules; `Lean/Verification/M1.lean` is the
inspection entry; `scripts/` contains the evidence helper; `docs/` records
statements, retained evidence and limits; `provenance/` records fixed source
identities. The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.6. The academic LaTeX/PDF remains the separately
delivered manuscript v0.02. This Lean checkpoint is not a manuscript revision.
