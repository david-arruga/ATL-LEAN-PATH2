# Research repository presentation — 4 December 2026

## Continuation and scope

This continues the reader-guide review on `docs/reader-guides`, from commit
`c0da9aaee282cbe5797d4998b094ba2001ba3d86`, in
[PR 2](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/2). Documentation
checkpoint 0.0.48 preserves Lean implementation 0.0.45 and its dependency pins.
Only PATH2 is being prepared in this stage. PATH1, manuscripts and the separate
Python implementation remain outside the change.

## References for presentation

The following primary sources were read on 4 December 2026 to select conventions
appropriate to a formal research artifact. They illustrate useful practices;
there is no single mandatory repository layout shared by all research groups.
Their mathematical or experimental claims were not independently audited here.

| Reference | Observed practice | PATH2 application |
| --- | --- | --- |
| [OpenAI ten-proofs README](https://github.com/openai/ten-proofs/blob/main/README.md) | Results linked to their formalization files, explicit build targets and a separate proof-checking route | Result table, theorem route and verification guide |
| [Carleson formalization README](https://github.com/fpvandoorn/carleson/blob/master/README.md) | Links between informal results, Lean statements, proofs and dependency documentation; explicit proof-checking instructions | Architecture overview, source-linked module map and existing axiom inspection |
| [Anthropic attribution-graphs frontend](https://github.com/anthropics/attribution-graphs-frontend/blob/main/README.md) | Identifies the research artifact and provides direct reproduction commands | Clear repository purpose and short reproduction route |
| [Circuit-tracer README](https://github.com/decoderesearch/circuit-tracer/blob/main/README.md) | Distinguishes getting started, detailed usage, examples and citation | Separate reader entry, technical reference and software citation |
| [GitHub citation guidance](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-citation-files) | Machine-readable software citation in CITATION.cff | Author and software identity without fabricated publication identifiers |

The Anthropic frontend is explicitly archived. Circuit-tracer's current
repository is under Decode Research; its connection to the Anthropic Fellows
collaboration is documented in
[Anthropic's release article](https://www.anthropic.com/research/open-source-circuit-tracing).
These distinctions are retained rather than treating every referenced project
as a new Anthropic release. Presentation choices do not imply endorsement.

## Changes and evidence

- Module map: six reading areas, all 120 source links and actual direct imports;
  the existing per-module role descriptions are preserved.
- Architecture: data flow and the distinct roles of semantic, indexed and
  concrete layers. The diagram is an overview, not a complete import graph.
- Source-directory entry page, contribution guide and repository changelog.
- CITATION.cff: software attribution to David Arruga; no publication DOI,
  release date or license is invented. Citation metadata is validated against
  the upstream Citation File Format schema.
- Standard-library documentation checker: links/headings, exact module and
  aggregate-import coverage, theorem-route report membership and version
  consistency. It does not execute Lean or validate prose as mathematics.
- Separate lightweight GitHub Actions workflow for documentation/static checks.
  It uses the already pinned checkout action, read-only repository permission,
  no PATH1 secret and no Lean installation. The existing Lean workflow is unchanged.

Local checks passed: the documentation checker inspected 10 reader documents,
253 relative links, 120 module/import entries and eight selected theorem-route
declarations. The existing static source check and all 12 evidence-helper tests
passed. Citation metadata passed upstream schema validation. All 120 existing
module descriptions were preserved. Deliberately broken-link and duplicated
module-map cases were rejected. Git tree comparison checks preservation of the
Lean sources, pins and original verification machinery before saving. The
new workflow's actual run result is reported on the pull request; its green
status, if present, means documentation/static checks, not a new Lean run.

## Remaining repository work

The next substantive infrastructure task remains coverage of the full Lean
verification workflow for the intended review/integration branches, including
verification of private dependency access on the actual run. The new lightweight
workflow does not replace that task or establish integration readiness.

Public release, licensing selection, archival DOI, hosted documentation and
independent proof checking with an additional tool are separate decisions or
deliverables. No publication or such certification is claimed by this review.
The contribution/citation files describe the current private research software.

Continue on PATH2 until its repository presentation and reproduction routes
are coherent. Only then resume the corresponding PATH1 cleanup. Both `main`
branches and the development baseline remain unchanged by this review.
