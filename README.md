# ATL to ACG — verified finite model checking

**David Arruga**

This Lean development compiles alternating-time temporal logic (ATL) formulas
into automata over concurrent game structures (ACGs), constructs a finite weak
game for a supplied finite system, and solves it to decide ATL satisfaction.
The proofs connect the returned Boolean to the original formula and bound the
source-operation counter of the same execution.

The development reuses the ATL-to-ACG compiler, its correctness theorems and
supporting definitions from
[ATL-LEAN](https://github.com/david-arruga/ATL-LEAN/tree/38522f90a0b2c1115db61d56809e2e57ec133aeb).
Building on that foundation, it constructs an indexed acceptance game and
solves it using its proved weak structure. The complete procedure has a verified
source-operation bound of **O(L + NT)** for a fixed number of agents and fixed
primitive prices, under the explicit input representation specified below.

[**Reading guide**](docs/READING_GUIDE.md) ·
[**Exact results and assumptions**](docs/MAIN_RESULT.md) ·
[**Verification instructions**](docs/VERIFY.md) ·
[**Documentation index**](docs/README.md)

## Results

| Result | Scope | Entry point |
| --- | --- | --- |
| ATL-to-ACG compilation preserves and reflects satisfaction | The inherited CGS semantics allows infinite state spaces, with finite agents and finite nonempty local move sets | [Compilation with concrete coalition masks](Lean/Path2/MaskProgram.lean) |
| Finite model checking returns the correct answer | Typed formulas, explicit joint-transition rows and dense Boolean labels, with their representation certificates | [`ConcreteInputDecision.correct_cost`](Lean/Path2/ConcreteInputDecision.lean) |
| The complete source counter is bounded by O(L + NT) | Fixed agent count and declared primitive prices; N is formula node count, T transition-cell count and L dense label-cell count | [`ConcreteInputDecision.runTimed_uniform`](Lean/Path2/ConcreteInputDecision.lean) |

The decision entry is `Path2.ConcreteInputDecision.runTimed`. It compiles the
formula, prepares the model and labels, constructs the game and solver data,
solves the game, and queries its initial vertex. No precomputed graph, winning
region or strategy is supplied. The representation certificates relate the
input tables to the mathematical CGS; they do not supply the answer.

The construction exploits a proved weak-game structure. Priorities are bounded
and nondecreasing along edges, and acceptance corresponds to eventual even
priority. The solver processes a descending priority schedule with a shared
queue and counters. The [reading guide](docs/READING_GUIDE.md) explains how these
steps connect to ACG Büchi acceptance and where each connection is proved.

These are source-counter bounds under an explicit cost model. Agent dependence,
including coalition-cache preparation with a factor 2^a, remains visible in the
[full inequalities](docs/MAIN_RESULT.md#parameters-and-explicit-bound). The
results do not certify a parser, backend running time, peak memory or
independent implementations. Winning strategies occur as proof witnesses;
the decision entry does not return them.

## Verify this development

The commands below select a fixed source revision whose tree passed the full
Lean check. They work independently of the current default branch. Both this
repository and its pinned compiler dependency are currently private and require
authorized Git access.

With Git, Lean's toolchain manager and Python 3.10 or later installed:

```bash
git clone --no-checkout https://github.com/david-arruga/ATL-LEAN-PATH2.git
cd ATL-LEAN-PATH2
git checkout --detach 4931d726cda264725e1191707b2ed4e692c76053
lake exe cache get
python3 -B scripts/verify.py
```

The project pins **Lean 4.33.1**, compiler revision `38522f90`, and the transitive
dependencies in `lake-manifest.json`. The helper builds `Path2`, checks the
actually used dependency revisions and inspects **1,356 selected axiom reports**.
It accepts only dependencies from `propext`, `Classical.choice` and `Quot.sound`.
See [VERIFY.md](docs/VERIFY.md) for exact revisions, expected output, static
checks, evidence files and troubleshooting.

The [successful Lean run](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/47357310454/attempts/2)
of 9 December 2026 checked a PR merge candidate with exactly the same tree as
revision `4931d726`. Its build and all selected axiom reports passed. The
[verification record](docs/verification/2026-12-09.md) identifies the checked
revisions, commands and scope. Subsequent documentation changes preserve that
Lean implementation. Documentation checks and full Lean checks report separate
results.

## Find your way through the sources

| Question | Start here |
| --- | --- |
| How does the mathematical argument reach the final Boolean? | [Reading guide](docs/READING_GUIDE.md) |
| What exactly is quantified and counted? | [Main result](docs/MAIN_RESULT.md) and [input contract](docs/MAIN_RESULT.md#quantified-input-contract) |
| Which declarations support each main claim? | [Claim map](docs/MAIN_RESULT_CLAIMS.json) |
| How is the development organized? | [Architecture](docs/ARCHITECTURE.md) |
| What does every module do? | [Complete module map](docs/MODULE_MAP.md) |
| How do I reproduce the checks? | [Verification guide](docs/VERIFY.md) |
| Which records describe earlier stages? | [Current and historical documentation](docs/README.md) |

`Lean/Path2/` contains **120 proof modules**. `Lean/Path2.lean` imports them;
`Lean/Verification/M1.lean` is the inspection entry. These make 122 Lean files
in total. `scripts/` contains verification helpers, and `provenance/` records
the fixed dependency identities.

The [dependency boundary](docs/ARCHITECTURE.md#dependency-and-verification-boundaries)
identifies the imported definitions and proofs. This repository's documentation
checkpoint **0.0.50** preserves Lean implementation checkpoint **0.0.45**; subsequent
editorial changes are recorded in [CHANGELOG.md](CHANGELOG.md).

## Citation and contributions

Use [CITATION.cff](CITATION.cff) for the software attribution and include the
exact Git commit used in your work. The manuscripts have separate bibliographic
identities. See [CONTRIBUTING.md](CONTRIBUTING.md) for review and verification
instructions, and [CHANGELOG.md](CHANGELOG.md) for repository changes.
