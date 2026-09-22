# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Development branch: `development/m1-verification`. The original `main`
commit is intentionally unchanged. This is a private research repository, not
a public release.

PATH2 retains the ATL-to-ACG compilation of PATH1 and develops an
acceptance-preserving connection to weak games. The ACG remains an operational
input to the decision procedure. The target is a correct complete execution
with an explicitly accounted `O(L + NT)` counter under the agreed finite,
explicit, fixed-agent contract; that target is not yet a checked result.

## Current evidence boundary

The manuscript `MAIN_MEJORADO` v0.02 contains the written M1 construction.
The first Lean layer, M1-L0, is now **Lean-checked** on commit
`9d4879146c9cdf6506158602879209d2f6ab7c16`.

GitHub Actions run `35732806795` successfully built `Path2` with Lean
4.33.1 and PATH1 fixed at
`38522f90a0b2c1115db61d56809e2e57ec133aeb`. All 26 selected axiom reports
were present and stayed inside `propext`, `Classical.choice`, and
`Quot.sound`.

This checks the generic sequence/colouring lemmas, the rank/descent bridge to
the actual PATH1 compiler and the selected finite-automaton priority
statements. It does **not** yet check the complete origin-tagged arena or the
full M1 theorem of the manuscript.

See [checked statement inventory](docs/RESULTS.md),
[M1-L0 checkpoint](docs/CHECKPOINT_2026_09_22_M1_L0.md),
[module map](docs/MODULE_MAP.md), and
[repository/CI setup](docs/REPOSITORY_SETUP.md).

## Remaining M1 work

The next formal block must define the full origin-tagged acceptance arena:
configuration/support/atom/move/sink vertices, ownership and legal edges. It
must prove totality, the edge-rank property, the bounded auxiliary-round
witness and then instantiate the already checked `playwise_recolouring`
theorem.

The executable occurrence-indexed transport, weak-game solver, constructor
accounting and same-execution cost certificate remain subsequent blocks.
`OriginTag` is a colouring projection, not the full arena.

## Fixed dependencies

- Lean: `leanprover/lean4:v4.33.1`.
- PATH1: `david-arruga/ATL-LEAN` at
  `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- mathlib and transitive revisions: the committed `lake-manifest.json`.

PATH1 is reused as a Git dependency, not copied or modified. Its exact
upstream manifest is retained in `provenance/PATH1-lake-manifest.json`.
The successful CI run consumed the committed root lock and verified the actual
checked-out dependency revisions. The private PATH1 checkout uses the
repository secret `PATH1_READ_TOKEN`; never paste credentials into issues,
files, logs or chat.

## Reproduce the selected layer

With authorized Git access to PATH1 and the exact toolchain installed:

```bash
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
python3 -B scripts/verify.py --static-only
lake exe cache get
python3 -B scripts/verify.py
```

The full helper requires a successful `lake build Path2`, exact dependency
revisions, an unchanged upstream manifest and all 26 selected axiom reports.
Static checks and helper tests remain distinct from Lean theorem checking.

## Layout

`Lean/Path2/` contains the new checked M1-L0 definitions/proofs;
`Lean/Verification/M1.lean` is the inspection entry; `scripts/` contains the
evidence helper; `docs/` records statements and limits; `provenance/`
records fixed source identities. The workflow is
`.github/workflows/m1-verification.yml`.

The academic LaTeX/PDF remains the separately delivered v0.02 package. This
Lean checkpoint is not a new manuscript revision. Python model-checker
experiments are outside this block.
