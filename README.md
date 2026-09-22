# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Development branch: `development/m1-verification`. The original `main` commit is intentionally unchanged. This is a private research repository, not a public release.

PATH2 retains the ATL-to-ACG compilation of PATH1 and develops an acceptance-preserving connection to weak games. The ACG remains an operational input to the decision procedure. The target is a correct complete execution with an explicitly accounted O(L + NT) counter under the agreed finite, explicit, fixed-agent contract; that target is not a result of this bootstrap.

## Current evidence boundary

The manuscript `MAIN_MEJORADO` v0.02 has written M1 proofs. The four proof modules here are the **unchanged M1-L0 source candidates delivered with v0.02**, with 26 selected theorem declarations. They have not acquired checked status merely by being committed. See [source statement inventory](docs/RESULTS.md), [module map](docs/MODULE_MAP.md) and [repository/CI setup](docs/REPOSITORY_SETUP.md).

The complete origin-tagged arena, its round witnesses, transport to the executable occurrence program, solver, and same-execution cost certificate remain pending. `OriginTag` is a colouring projection, not the full arena. A successful future check of M1-L0 must not be described as completion of all M1 or PATH2.

## Fixed dependencies

- Lean: `leanprover/lean4:v4.33.1`.
- PATH1: `david-arruga/ATL-LEAN` at `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- mathlib and all transitive revisions: `lake-manifest.json`, retaining the upstream pins.

PATH1 is reused as a Git dependency, not copied or modified. Its exact manifest is retained in `provenance/PATH1-lake-manifest.json`. The prepared root lock still needs actual Lake validation. The default Actions token cannot read a separate private repository; the workflow requires a read-only `PATH1_READ_TOKEN` secret. Do not paste credentials into issues, files, logs or chat.

## Check the source layer

With authorized Git access to PATH1 and the exact toolchain installed:

```bash
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
python3 -B scripts/verify.py --static-only
lake exe cache get
python3 -B scripts/verify.py
```

The full helper requires a successful `lake build Path2`, the actual checked-out dependency revisions, an unchanged upstream manifest, and all 26 axiom reports. Only `propext`, `Classical.choice` and `Quot.sound` are allowed. Static checks and helper tests are not theorem verification. CI preserves its source revision and evidence even on failure; a missing private-dependency credential is a failing gate, not a successful Lean check.

## Layout

`Lean/Path2/` contains new candidate definitions/proofs; `Lean/Verification/M1.lean` is the inspection entry; `scripts/` contains the evidence helper; `docs/` records statements and limits; `provenance/` records the fixed source identities. The workflow is `.github/workflows/m1-verification.yml`.

The academic LaTeX/PDF remains the separately delivered v0.02 package. This repository bootstrap is not a new manuscript revision or a newly checked theorem. No PDF is claimed to be hosted here yet. Python model-checker experiments are outside this block.
