# Changelog

This log records repository presentation and verification-infrastructure changes. Detailed proof-development
history remains in the dated records indexed by [docs/README.md](docs/README.md).
Documentation checkpoints are distinct from the Lake package version and the
last checked Lean implementation.

## Unreleased — repository exposition

- State the inherited compiler boundary once in the overview and focus the
  mathematical exposition on the indexed game, solver and complete decision.
- Present the exact result as a scientific contract rather than manuscript
  editing instructions or a list of publication tasks.
- Direct readers to the current input contract; retain component development
  records unchanged as historical technical detail.
- Update contribution and verification instructions after main integration.
- Preserve Lean sources, dependency pins, workflows, scripts, selected reports
  and the mathematical inequalities of the existing result.

## Documentation 0.0.50 — 2026-12-09

- Make the reproduction commands select a fixed verified source tree without
  depending on a temporary review-branch name or the default branch.
- Retain the successful 9 December Lean run as a versioned verification record.
- Point software citation metadata to the repository identity, not a review branch.
- Prepare the integration handoff while leaving naming, licensing and publication
  decisions for a later stage. Preserve all Lean sources and verification gates.

## Documentation and CI 0.0.49 — 2026-12-04

- Extend the full Lean workflow to same-repository pull requests and future
  `main` integration, preserving the build and selected-axiom gates.
- Keep machine-readable contracts eligible for full checks; ignore only
  Markdown and citation-only changes at the workflow trigger.
- Record the checked merge candidate, PR head/base and CI context with evidence.
- Preserve all Lean sources, verification helper and dependency pins; actual
  run results are recorded on the review PR.

## Documentation 0.0.48 — 2026-12-04

- Organize the complete module map into six research areas with source links
  and direct imports obtained from the Lean files.
- Add an architecture overview and a source-directory entry page.
- Add software citation metadata and contribution instructions.
- Add a local documentation checker and a separate lightweight PR workflow.
- Preserve implementation 0.0.45, dependency pins and the existing Lean verifier.

## Documentation 0.0.47 — 2026-12-04

- Provide a concise README, conceptual reading guide and verification guide.
- Distinguish current claims from historical checkpoints and external deliverables.
- Preserve all 122 Lean files; record navigation and static-check evidence.

## Documentation 0.0.46 — 2026-09-30

- Consolidate the complete typed-input result and its existing declaration map.
- Preserve the Lean implementation checked at checkpoint 0.0.45.
