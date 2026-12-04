# Lean workflow coverage — 4 December 2026

## Scope and baseline

This block continues PATH2 repository preparation from
`8efd6d8a4120c70be6cceb5f46e138b33d125a19` on `docs/reader-guides`, in
[PR 2](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/2).
Documentation/infrastructure checkpoint 0.0.49 retains Lean implementation
0.0.45. No Lean file, theorem statement, proof, dependency pin, selected-report
list, verification helper or manuscript changes in this block.

## Change

The existing workflow only covered qualifying `development/**` pushes.
`Lean verification` now also covers pull requests to `main`/`development/**`
and future pushes to `main`. It retains the private-repository requirement,
exact private PATH1 checkout, pinned actions/toolchain, source checks, 12 helper
tests, complete `Path2` build and inspection of 1,356 selected axiom reports.
Fork reviews are rejected before checkout; no `pull_request_target` execution
or alternative dependency revision is introduced.

Only Markdown and `CITATION.cff` changes are excluded from the trigger. In
particular, changes to `docs/EXPECTED_AXIOMS.json` must not be hidden by a broad
`docs/**` exclusion. The review branch is covered by its PR, avoiding a second
full Lean push run on that branch. Existing concurrency lets active checks finish.

PR verification checks GitHub's merge candidate. `context.json` records its
actual commit/tree alongside the head/base and run identity. Evidence upload
requires a successful checkout, while failures after checkout retain their
diagnostics. The proof-verification helper and acceptance conditions are unchanged.

The behavior follows the official
[GitHub workflow event reference](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows).
This configuration does not set branch protection, integrate either open PR,
change repository visibility or supply a license.

## Verification and continuation

Local checks passed: 254 relative links across 10 reader documents, all 120
module/import entries, eight theorem-route declarations, the existing static
check and all 12 evidence-helper tests. The parsed workflow preserves the seven
verification/setup steps, action pins and checkout options. Shell and embedded
Python syntax checks passed, as did four private-repository/PR-origin guard
cases. Only the four presentation metadata fields changed in VERSION.json.

The next validation is the actual PR event on GitHub: private dependency
checkout, pinned Lean setup, full build and the exact selected reports must all
succeed. Local configuration checks alone do not establish that result.

The actual commit, run, checked merge candidate, outcome and any failure are
recorded in the PR description and Actions logs after execution; they cannot
be known in this source commit in advance. The last earlier successful Lean
run remains [36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618)
at implementation `5ef6a401c92819ed90774bbdc88d3a544fa123cb`.

If the run fails, diagnose its first failing step and preserve the original
proof gates. If it passes, the next decision is orderly integration of the
review into the complete development, then of that development into `main`.
Neither integration is performed by this block. PATH1 repository cleanup
follows PATH2; manuscripts and the independent Python implementation stay parked.
