# Reader documentation review — 4 December 2026

## Baseline and scope

- Repository: `david-arruga/ATL-LEAN-PATH2`.
- Baseline branch: `development/m1-verification` at
  `3638b559725814bbc6624c271f36a705842f9ef5`.
- Review branch: `docs/reader-guides`, proposed against that development branch.
- Documentation checkpoint: 0.0.47; checked Lean implementation: 0.0.45 at
  `5ef6a401c92819ed90774bbdc88d3a544fa123cb`.
- Existing Lean evidence: [CI 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618).
- PATH1 dependency remains `38522f90a0b2c1115db61d56809e2e57ec133aeb`.

The baseline is two documentation commits ahead of the checked implementation.
Their comparison changes only README, VERSION and documentation/evidence files.
This review adds no Lean theorem, assumption, executable behaviour or cost claim.

## Changes

- Replaced the accumulated development README with a result summary, exact
  entry points, a short reproduction route and navigation for new readers.
- Added `docs/READING_GUIDE.md`: compilation, acceptance/weak-game equivalence,
  indexed and concrete construction, solver progress, final decision and costs.
- Added `docs/VERIFY.md`: exact pins, correct branch, commands, expected statuses,
  evidence scope and failure diagnosis.
- Added `docs/README.md` to distinguish current reading routes from historical
  checkpoints, prior interfaces and separately maintained deliverables.
- Added a contextual note to `docs/MAIN_RESULT.md`; its mathematical statement,
  coefficients, hypotheses, declaration map and existing text are preserved.
- Coordinated README and VERSION at documentation checkpoint 0.0.47. The Lake
  package version and all dependency configuration remain unchanged. The retained
  `document_revision` field describes its historical manuscript checkpoint;
  this review does not identify or update the latest manuscript files.
- Preserved the former README, including its intermediate-counter table, through
  a fixed-revision link. Historical checkpoints and their evidence are unchanged.

## Checks and their limits

The source snapshot was fetched at the baseline commit and checked against its
Git blob identities. All 122 Lean files (120 proof modules, aggregate import and
inspection entry) are byte-identical to the baseline. The helper, workflow,
selected report list, claim map and dependency pins are also unchanged.

Executed locally in the source snapshot:

```bash
python3 -B scripts/verify.py --static-only --out <temporary-evidence-directory>
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
```

The static check returned `STATIC_ONLY_NOT_LEAN_CHECKED` with 122 source files
and 1,356 selected reports. All 12 existing helper tests passed. These checks
exercise the documented static route and evidence parser, not the mathematics.
All 88 relative documentation links and two heading anchors resolve. The eight
declarations in the short theorem route exist in their named source modules
and belong to the selected report list. The aggregate imports exactly the 120
proof modules. The restricted changed-file set was checked before saving.

No new `lake build`, Lean inspection run, cache download, timing experiment or
Python model-checker execution was performed. The Lean evidence remains the
recorded implementation run above. The documentation-only diff does not trigger
the existing workflow. No claim is made that the old Actions credential has
been freshly tested or that expired run artifacts can still be downloaded.

## Continuity and next block

The review is prepared on its own branch and does not integrate into either
`main`. PATH1, manuscript sources/PDFs and the Python implementation are unchanged.
The repository versions and this maintenance record are the continuation point;
the local source snapshot is temporary and is not an independent release.

Next: review PATH2's repository presentation together with the existing module
map and verification automation. Before an eventual promotion, update branch
instructions and arrange verification coverage for the intended target branch.
The current workflow has neither a `pull_request` trigger nor `main` push
coverage. Any such change needs its own concrete validation; this documentation
review does not claim that integration readiness has been completed.

Then bring PATH1's reader documentation into alignment with the same presentation
principles, preserving its already integrated guides and its own formal scope.
Physical module moves, theorem refactoring, dependency upgrades, visibility
changes, publication and merges into `main` are outside this review.
