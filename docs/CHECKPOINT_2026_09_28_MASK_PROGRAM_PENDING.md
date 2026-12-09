# Concrete-mask program candidate — CI start blocked

## Exact continuity state

This is a **pending handoff, not a Lean-checked checkpoint 0.0.37**.

| State | Reference |
| --- | --- |
| Repository / branch | Private `david-arruga/ATL-LEAN-PATH2`, `development/m1-verification` |
| Last checked checkpoint | 0.0.36, `CHECKPOINT_2026_09_28_CONCRETE_CONSUMERS.md` |
| Last checked source | `65ab70a57632644c594563a1cf74bef8c9a4b5d5` |
| Last successful CI | [36431706738](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36431706738) |
| Starting documentation head | `b97b0e5a1c93209d41e6eef5011be080fe536a4d` |
| Current unverified source | `0418cd6fd3f3a5766b4ba638071c039791f5f070` |
| Current source tree | `02660bb6b53a0dc1c8f5bb6fcbfe86c52026333b` |
| Latest failed CI | [36435239777, attempt 2](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36435239777/attempts/2) |
| Checked inventory | 100 proof modules, 1074 selected declarations |
| Candidate inventory | 103 proof modules, 1124 selected declarations; 50 new selections unverified |

The documentation-only commit following the candidate records this handoff.
`VERSION.json` retains package version 0.0.36 and the last checked source/run;
separate pending fields identify the unverified candidate. No new result is
promoted to checked status.

## Candidate implementation

- `Path2.PayloadMap`: generic coalition-payload maps for nodes, schemas,
  syntax, input, stores and compiled programs. Candidate proofs state that
  compilation commutes with mapping, preserving root, allocation identifiers,
  row order, initial state, reference resolution and acceptance bits. Schema
  and ordered atom-list mapping commute with emission when complement agrees.
  These maps are specifications, not additional runtime traversals.
- `Path2.MaskProgram`: compile the actual concrete-mask input once using
  `InputCompiler.compileTimed`, then prepare the returned program's indexed
  table once. The bundle retains concrete masks. Proof fields identify its
  functional erasure with the old compiler's result on `MaskInput.mapped` and
  connect the actual concrete program to ATL run semantics.
- `Path2.MaskEmission`: actual indexed node read, actual `flipTimed` on the
  negative strategic branches, actual counted reference comparison/resolution,
  then actual recursive atom collection and append. The returned atoms retain
  masks and have target types compatible with `ConcreteChoices` under the
  specification erasure. Candidate theorems give exact ordered atom erasure,
  length at most five and costs of the same returned computation.

The aggregate import, selected `#check`/`#print axioms` inventory and
`docs/EXPECTED_AXIOMS.json` add exactly 50 declarations. All preceding 100
proof modules are byte-identical to the starting head. No existing proof,
statement, verifier, workflow or dependency pin is changed.

## Proposed bounds — not yet Lean checked

Here `N` is input node count, `a` agent count and `c` explicit array prices.
Nat comparison and fixed-size record operations use the inherited unit source
model. The actual complement counter is `1+5*a`, inherited from 0.0.36.

| Candidate operation | Stated counter bound |
| --- | --- |
| Compilation and indexed-table preparation | `4+(4+2*(c.reserveCell+c.push+3))*N` |
| One schema emission | `c.read+19+5*a` |
| One ordered atom-list emission | `c.read+80+5*a` |
| Unit array prices | Preparation `4+14*N`; atom emission `81+5*a` |

These proposed bounds introduce no superlinear dependence on `N` or `T`.
They are consistent with the fixed-agent target, but they are not new evidence
that the final `O(L+NT)` contract is closed. Full support construction,
concrete equality/membership and pruning, canonical vertex/edge integration,
input preparation and backend primitive realization remain open. The earlier
complete Boolean decision and its supplied-interface counters are unchanged.
The earlier `2^a` cache factor is still real when agent count varies.

## Verification and blocker

The unchanged static verifier succeeds as `STATIC_ONLY_NOT_LEAN_CHECKED`.
It checks the dependency lock, forbidden constructs, aggregate imports and
exact selected inventory. It does not elaborate Lean terms or prove theorems.

| Source | CI / attempt | Job | Observed outcome |
| --- | --- | --- | --- |
| `685eec3c8b6834f1781dd8e0862d258627120502` | 36435030853 / 1 | 108970610083 | failure, zero steps, runner ID 0 |
| `0418cd6fd3f3a5766b4ba638071c039791f5f070` | 36435239777 / 1 | 108971339355 | failure, zero steps, runner ID 0 |
| same source | 36435239777 / 2 | 108971652511 | failure, zero steps, runner ID 0 |

No Lean build or selected-axiom inspection ran. No artifact was produced.
The first job-log request returned BlobNotFound. The connector does not expose
the check annotation endpoint, so the precise GitHub-side reason has not been
observed. Billing, quota and source failures must not be inferred from this.
The source change between the two commits was a manual rename of the generic
syntax map to `syntaxMap`, avoiding a reserved identifier; it was not a repair
based on Lean diagnostics. There is no local Lean/lake executable available.

Machine-readable observations are retained in
[attempts.json](evidence/mask-program-pending/attempts.json). They are not an
axiom audit and do not replace the last successful audit.

## Exact next action

1. Inspect the GitHub Actions failure annotation and resolve the runner-start
   blocker. Do not change pins, workflow gates, privacy or repository scope.
   Browser fallback requires the user's authorization under the browser tool's
   connector-fallback rule; it has not been used in this turn.
2. Re-run the latest source and resolve all actual Lean diagnostics. Start with
   `PayloadMap.build_map`/compiler mapping and then the dependent state types in
   `MaskProgram` and `MaskEmission`; these have not yet been elaborated.
3. Require both `lake build Path2` and the M1 inspection to exit zero. Reparse
   all 1124 selected reports with the unchanged verifier; compare the previous
   1074 reports with `concrete-consumers-ci/audit.json`. Allow only the existing
   `propext`, `Classical.choice`, `Quot.sound` set.
4. Only after success, record source/run/artifact identifiers and promote the
   candidate to checked checkpoint 0.0.37. Then continue with actual concrete
   minimal supports and counted equality/membership, before global consumers.

## Invariants retained

PATH1 main/pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
Lean/mathlib 4.33.1, workflow, verifier and pins unchanged. Repository private;
PR #1 open, draft and unmerged. Manuscript v0.02 and Python checker unchanged.
No new full-execution, native, bit, heap or manuscript certificate is claimed.


## Continuation — 29 September 2026, explicit atom-erasure bridges

Actions billing is operational again. This revision contains a further proof
correction and is **pending Lean verification**. Static checks pass; the last
fully checked checkpoint remains 0.0.36 (100 proof modules, 1074 selections),
source `65ab70a57632644c594563a1cf74bef8c9a4b5d5`.

The preceding source `36d9a0956a5d5a9a33d87651858e8dd998e7c496`,
[run 36545831946](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36545831946),
compiled PayloadMap and MaskProgram. Its only reported remaining error was in
`MaskEmission.atomsTimed_erasure`: `change` could not identify the concrete
atom-erasure/resolve functions with the payload-map specification by definitional
equality. The arithmetic emission bounds passed in that revision.

The correction in this revision proves both function equalities explicitly,
lifts them through `List.map` and `schemaAtomList` with `congrArg`, and composes
them with the existing value and schema-mapping theorems. All 50 selected public
statements and all runtime operations/counters are retained. The preceding
compilation history is saved in
[evidence](evidence/mask-program-pending/correction-history.json).

Resume by checking this revision's Actions run. If it succeeds, reparse all
1124 selected axiom reports, compare the preceding 1074 reports and preserve
the source/run/artifact metadata before promoting checkpoint 0.0.37. If it
fails, inspect its exact diagnostic before changing another proof. The full
concrete support/constructor/decision installation and O(L+NT) certificate
remain open. Branch: `development/m1-verification`; both main branches, PATH1,
pins, workflow and verifier remain unchanged.

Working cadence: launch one verification run, report its source and link, and
end the turn while GitHub executes. Inspect the result when the user returns;
do not keep polling and sending periodic waiting messages.

## Subsequent resolution — 29 September 2026

This historical candidate was corrected and superseded by checked
[checkpoint 0.0.37](CHECKPOINT_2026_09_29_MASK_PROGRAM.md), source `23dc91cc10dce5679e46d4c5b37f388bb241f473`, [CI 36548873077](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36548873077).
The preceding observations describe historical pending states on 28 and 29 September.
