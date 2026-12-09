# Reproducing the formal checks

[Home](../README.md) · [Reading guide](READING_GUIDE.md) ·
[Exact contract](MAIN_RESULT.md) · [Documentation index](README.md)

The main verification helper builds the Lean library, checks the actual
dependency revisions, and inspects every declaration in the selected report
list. Static source checks and tests of that helper have narrower meanings.

## Requirements and fixed versions

Install Git, Python 3.10 or later, and Lean using the
[official installation instructions](https://lean-lang.org/install/).
The Python helpers use only the standard library. Run all commands below from
the repository root. If your Python command is `python` rather than `python3`,
substitute it after confirming the version.

| Component | Fixed version or source |
| --- | --- |
| Lean | `leanprover/lean4:v4.33.1`, in `lean-toolchain` |
| Compiler dependency (`ATL_LEAN`) | `38522f90a0b2c1115db61d56809e2e57ec133aeb` |
| Transitive dependencies | Committed `lake-manifest.json` |
| Upstream manifest used for comparison | `provenance/PATH1-lake-manifest.json` |
| Reproduction revision (same tree as checked merge candidate) | `4931d726cda264725e1191707b2ed4e692c76053` |
| Actual checked PR merge candidate | `dbaad79bbcb995fb3114079ab4a53ef12c7502eb` |

Both repositories are private. Your Git credentials must allow reading
`david-arruga/ATL-LEAN-PATH2` and its `david-arruga/ATL-LEAN` dependency. The
repository's Actions credential is separate from authentication in your local
checkout. Keep the toolchain and dependency files unchanged when reproducing
this result; do not resolve an access problem by switching to another revision.

## Obtain the complete development

Select the fixed reproduction revision explicitly. This avoids dependence on
the default branch or on a temporary review-branch name.

```bash
git clone --no-checkout https://github.com/david-arruga/ATL-LEAN-PATH2.git
cd ATL-LEAN-PATH2
git checkout --detach 4931d726cda264725e1191707b2ed4e692c76053
git rev-parse HEAD
git status --short
lean --version
```

The Lean version should be 4.33.1. Record the commit and any local changes with
your verification output. This checkout selects the documented reproduction
revision, not necessarily the latest prose. For development, create a working
branch according to [CONTRIBUTING.md](../CONTRIBUTING.md) and record its actual
revision separately.

## Build and inspect the selected results

```bash
lake exe cache get
python3 -B scripts/verify.py
```

`lake exe cache get` obtains available dependency caches. A cache download is
not itself verification of this project's theorems. The helper subsequently
runs `lake build Path2`, checks the checked-out dependency commits and the
upstream manifest, and runs:

```bash
lake env lean Lean/Verification/M1.lean
```

That inspection file imports `Path2` and prints signatures and axiom dependencies.
`Path2` imports the 120 proof modules. The helper requires exactly one report
for each of the **1,356 declarations** in `docs/EXPECTED_AXIOMS.json` and rejects
dependencies outside `propext`, `Classical.choice` and `Quot.sound`. Missing or
duplicate selected reports also fail the check.

On success the output includes:

```text
Selected axiom reports accepted: 1356
LEAN_CHECKED_SELECTED_LAYER
```

Results and command logs are written under `evidence/runs/<UTC timestamp>/` by
default. `RESULT.json` records statuses, executed commands, source hashes and
the checked dependency revisions. Choose a distinct output directory if needed:

```bash
python3 -B scripts/verify.py --out evidence/runs/my-verification
```

Record `git rev-parse HEAD` and `git status --short` alongside that directory;
the local helper does not record the checkout commit itself. The workflow adds
those records when it runs on GitHub Actions. A build may reuse valid local
artifacts, so this procedure is not a claim of a cache-free rebuild.

## Inspect individual statements

For the complete input result, open
[`ConcreteInputDecision.lean`](../Lean/Path2/ConcreteInputDecision.lean).
The declarations `correct_cost`, `unit_correct_cost`,
`runTimed_true_iff_models`, `runTimed_false_iff_not_models` and `runTimed_uniform`
are included in the existing inspection entry. The
[claim map](MAIN_RESULT_CLAIMS.json) identifies supporting declarations.

Successful Lean checking establishes the formal statements under their actual
definitions and hypotheses. Reading those hypotheses is still necessary when
relating a statement to an informal mathematical claim. The selected axiom
reports concern the named declarations and their dependencies; they are not a
claim that every possible declaration has been individually reported.

## Documentation checks

```bash
python3 -B scripts/check_research_docs.py
```

This standard-library helper checks the current reader documents, local links
and headings, all module-map source links and direct imports, aggregate module
coverage, the short theorem route and documentation-version consistency. Its
success status is `DOCUMENTATION_CHECKED_NOT_LEAN_CHECKED`. It does not check
external URLs, prove the mathematical descriptions, validate all historical
records or execute Lean. Citation metadata is separately schema-validated when
introduced; the helper only requires that its file exists.

The `Research documentation` workflow runs this helper, the existing static
checks and the evidence-helper tests. It uses no private PATH1 credential or
Lean installation. Its status must be read separately from the Lean workflow.

## Static checks and helper tests

These checks do not require a Lean build:

```bash
python3 -B scripts/verify.py --static-only
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
```

The static result is `STATIC_ONLY_NOT_LEAN_CHECKED`. It checks declared pins,
the lexical source restrictions and exact agreement between the selected
report list and the inspection file. The 12 unit tests exercise the evidence
parser and comment/string handling. They do not run the ATL model checker or
prove mathematical correctness.

## Existing evidence and failure diagnosis

[CI 47357310454, attempt 2](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/47357310454/attempts/2)
successfully checked the merge candidate listed above on 9 December 2026.
Its complete tree equals the reproduction revision's tree. Both Lean commands
returned zero and all 1,356 selected reports passed. The
[verification record](verification/2026-12-09.md) preserves the exact identities,
observed output, duration, artifact metadata and scope. Its three upstream
doc-string formatting warnings did not prevent successful elaboration.

[CI 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618)
successfully checked implementation `5ef6a401` with the pinned dependencies.
The [retained audit](evidence/concrete-input-ci/audit.json) and
[checkpoint](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md) describe that run. GitHub
artifacts have a retention period; a recorded run link does not promise that its
downloadable artifact remains available indefinitely.

The `Lean verification` workflow runs on qualifying pushes to `main` and
`development/**`, and on pull requests targeting those branches. A change
containing only Markdown or `CITATION.cff` is ignored by this workflow; the
separate documentation workflow covers reader-document changes. JSON evidence
contracts, pins, scripts and the Lean workflow itself remain eligible for a
full check. GitHub evaluates pull-request path filters against the PR diff,
so a later prose-only commit can still rerun Lean when that PR also changes
code or verification configuration.

This workflow requires a private repository and, for a pull request, a head
branch in the same repository. It uses `pull_request`, not
`pull_request_target`. A fork run fails before checkout or credential use.
The existing `PATH1_READ_TOKEN` must permit read-only access to the exact PATH1
dependency. A present credential is not proof of working access: checkout,
revision comparison and manifest comparison must also succeed. Credentials
withheld by GitHub, including ordinary Dependabot contexts, are reported by
the existing preflight check rather than bypassing the dependency.

A PR run checks GitHub's synthetic merge candidate. The workflow retains its
actual commit and tree, the PR head/base, event, run and attempt in
`ci-diagnostics/context.json`, alongside the source archive, working-tree state
and verification logs. For push runs the checked commit is the pushed revision.
Only a completed full check establishes new Lean evidence; a documentation
check, skipped run or access failure does not. See
[PR 2](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/2) for the actual results
of this workflow-coverage review.

The workflow is integrated on `main`, and manual dispatch is declared.
[PR 1](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/1) records that integration;
[run 48310918367](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/48310918367)
checks the integrated revision `52b691841dd04390642cfa394936a39ca709f9ba`.
The [preparation record](maintenance/INTEGRATION_PREPARATION_2026-12-09.md)
retains the earlier stage. No branch protection configuration is implied. Existing runs
are allowed to finish; queued changes share the existing per-ref concurrency
group without cancelling an active proof check.

| Observation | Interpretation and next check |
| --- | --- |
| The default checkout has no Lake project | Select the fixed reproduction revision above |
| Private dependency cannot be fetched | Check Git read access to PATH1; this precedes proof checking |
| `ENVIRONMENT_BLOCKED` | Read `missing_executables` in `RESULT.json` and install the required tools |
| Wrong Lean version or dependency revision | Restore the committed pins and inspect the actual checkout; avoid silent upgrades |
| `FAILED` after a command | Read the command log and `error` in `RESULT.json`; exit zero from another step is insufficient |
| Missing or forbidden axiom report | Treat verification as failed and inspect the reported declaration |
| `lean_checked: true` with legacy completion flags false | Consult `current_contract` and `legacy_flag_definitions` in `VERSION.json`; those flags retain a different historical scope |

The full check verifies the scoped typed-input decision and its source-counter
theorems. It does not certify external parsing, backend costs, manuscript prose
or the independent Python implementation.
