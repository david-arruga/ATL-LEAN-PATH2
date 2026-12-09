# Documentation index

[Repository home](../README.md)

Start with the current reading routes below. Dated checkpoints retain the
development history and the evidence available at each stage; they are not a
second list of current mathematical obligations.

## Current reading routes

| Document | Purpose |
| --- | --- |
| [Reading guide](READING_GUIDE.md) | Follow compilation, game construction, solving and final decision through the source |
| [Main result](MAIN_RESULT.md) | Quantified input contract, semantic guarantees, exact bounds and cost-model limits |
| [Claim map](MAIN_RESULT_CLAIMS.json) | Map the main claims to existing Lean declarations and selected reports |
| [Verification guide](VERIFY.md) | Obtain a fixed reproduction revision, run checks and interpret the evidence |
| [Verification record](verification/2026-12-09.md) | Exact checked revisions and observed results of the successful 9 December Lean run |
| [Architecture](ARCHITECTURE.md) | Data flow and the roles of semantic, indexed and concrete layers |
| [Module map](MODULE_MAP.md) | All 120 proof modules and their direct imports |
| [Input contract](MAIN_RESULT.md#quantified-input-contract) | Data consumed by the complete decision procedure and its representation premises |

The current complete entry is `Path2.ConcreteInputDecision.runTimed`. Its
typed-input semantic and source-counter contract is closed in the checked Lean
implementation 0.0.45. Subsequent documentation changes do not add Lean
theorems. Earlier `OriginPipeline`, `InputDecision` and `LabelInputDecision`
interfaces remain valid components with their own assumptions and bounds.

## Historical records and evidence

The [component result inventory](RESULTS.md) and
[input-representation development record](INPUT_REPRESENTATION.md) preserve
successive construction stages, their detailed intermediate bounds and the
obligations open at each stage. They are historical technical records, not the
main reading route. The [main result](MAIN_RESULT.md) consolidates the final
input contract and the bound of the complete procedure.

`CHECKPOINT_*.md` records development at the date in its filename. In particular,
a filename ending in `_PENDING.md` describes an attempt at that point in time.
Its outstanding work must be read alongside the subsequent completed checkpoint
and the consolidated main result. These files are retained unchanged.

The [repository bootstrap](REPOSITORY_SETUP.md) describes the initial six-file
stage. Its module counts and remaining-mathematics section are historical;
use [VERIFY.md](VERIFY.md) for current reproduction instructions.

The [concrete-input checkpoint](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md) records
the last implementation step, and the
[main-result checkpoint](CHECKPOINT_2026_09_30_MAIN_RESULT.md) consolidates its
scope. The [retained audit](evidence/concrete-input-ci/audit.json) records the
selected proof checks. Evidence in `docs/evidence/` applies to its identified
revision, not automatically to subsequent changes.

The legacy `m1_complete` and `whole_execution_cost_certificate` flags remain
false by their documented historical definitions. They do not mean that
concrete typed-input decision or its source counter is unfinished. Read
`VERSION.json`'s `current_contract` and `legacy_flag_definitions` together.

## Separate deliverables

Manuscript version references and manuscript/Python task lists in the September
records describe those deliverables at that time. They do not identify the
latest separately maintained PDFs or certify the Python program. The present
documentation review changes neither deliverable. This distinction also applies
to the retained `document_revision` metadata in `VERSION.json`.

The original 0.0.46 README, including its detailed table of intermediate
counters, remains available at its
[fixed revision](https://github.com/david-arruga/ATL-LEAN-PATH2/blob/3638b559725814bbc6624c271f36a705842f9ef5/README.md).
For the complete current counter, use the main result above.

The [reader-guide maintenance record](maintenance/READER_GUIDES_2026-12-04.md)
identifies this documentation review, its checks and the next repository task.

The [research-layout record](maintenance/RESEARCH_LAYOUT_2026-12-04.md) records
the presentation references and continuation point for documentation 0.0.48.

The [Lean workflow coverage record](maintenance/LEAN_CI_COVERAGE_2026-12-04.md)
describes the 0.0.49 review and links its actual CI outcome.

The [integration-preparation record](maintenance/INTEGRATION_PREPARATION_2026-12-09.md)
records the preparation of documentation 0.0.50. The completed
[integration](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/1) and successful
[main verification](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/48310918367)
are recorded separately; the earlier preparation note is not a pending decision.
