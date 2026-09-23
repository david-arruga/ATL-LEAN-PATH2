# PATH2 initial weak acceptance checkpoint — 23 September 2026

## Reproducible state

- Repository: `david-arruga/ATL-LEAN-PATH2`, private.
- Branch: `development/m1-verification`.
- Starting head: `34120c4861afc4b60810d923bc20f05380a2b9a1`.
- Lean-checked source: `01b55ba11f305bb558394a877e0b5451f5cad64d`.
- Source tree: `30f75888429b8e6ffadff82c4da75eba544d629d`.
- PATH1: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1, unchanged dependency lock.
- [Successful CI run 35869946822](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35869946822), job `107211100248`, attempt 1.
- Artifact: `path2-m1-l0-35869946822-1`, ID `10755226017`.
- GitHub-reported archive SHA-256:
  `137f8a7c412680dbe073c07f11ced3ff6a3309086f2b3e98c4314853764c3245`.
- Package checkpoint: 0.0.7; academic manuscript remains v0.02.

The documentation commit following this source changes only README, VERSION
and files under docs/. It does not replace the checked source identity. The
workflow intentionally ignores those documentation-only pushes.

## Verification and correction history

The first source, `2f8269ee58312436da887d45ca9c5c769e4ef391`, failed CI run
`35868682779`: one strategy-consistency rewrite needed explicit beta reduction
of the decoded play. The correction introduces a `change` before the rewrite.
No theorem statement, hypothesis, dependency or verification gate was weakened.

The second source, `9642a04f33681cf04adc729a433fcb9ffde3bd5a`, passed the
shared/indexed module but failed run `35869285020` on an unqualified `inputSize`
name in the abstract ATL specialization. The final correction names the
existing `ATLCompilation.inputSize` explicitly.

The successful source passed `lake build Path2` and the inspection entry,
both with exit code 0. Exactly **105 selected declarations** were accepted,
including all **19 new theorems**, and every selected dependency stayed inside
`propext`, `Classical.choice`, and `Quot.sound`. Actual dependency revisions and
the untouched PATH1 manifest were checked in the same run. The decoded
inspection output was read and parsed again using the exact-name verifier;
[audit.json](evidence/m1-acceptance-ci/audit.json) retains those reports and
source/run provenance. The artifact digest is GitHub metadata, not an
independently recomputed ZIP digest; the full artifact has 14-day retention.

Local static checks passed. CI also passed the 12 evidence-helper tests;
these are not model-checker experiments. Local Lean/lake were unavailable,
so the theorem-checking evidence comes from the remote run. No runtime
benchmark, Python model-checker experiment or new cost certificate was produced.

## Result and proof structure

The initial compiled origin weak game is now proved equivalent to ACG
acceptance and to ATL satisfaction. There are explicit statements for coded
`Input` and for mathematical `ATLForm`.

`SharedIndexedGame` inverts `vertexAt` on the duplicate-free closed listing.
Every raw successor belongs to that listing. A winning raw positional Accept
strategy restricts to the indexed arena; a winning indexed strategy extends
to the raw arena with legal default moves outside the listing. A play starting
inside stays inside, so those defaults do not change its winning condition.
This supplies actual two-way winning transport between distinct vertex types.

The indexed/semantic step reuses PATH1's proved solver-region characterization
as a logical lemma. Its Boolean result is eliminated from the conclusion; no
PATH2 execution invokes that solver and no complexity bound is obtained from
this proof step. The initial shared result then composes with the preceding
origin Büchi/weak result and the unchanged ATL→ACG compiler correctness.

The theorem parameters retain finite agents/states, an explicit complete CGS
listing, and Boolean labels compatible with `C.labeling`. Abstract coalition
encoding is noncomputable as in PATH1; executable-facing inputs supply codes.
The compiled ACG Program remains an intermediate object throughout.

The new audited declarations are:

- `Path2.SharedIndexedGame.vertexAt_indexOf`
- `Path2.SharedIndexedGame.indexOf_vertexAt`
- `Path2.SharedIndexedGame.indexed_owner_iff`
- `Path2.SharedIndexedGame.indexed_edge_iff`
- `Path2.SharedIndexedGame.indexed_buchi_iff`
- `Path2.SharedIndexedGame.indexed_play_buchi_iff`
- `Path2.SharedIndexedGame.restrictStrategy_spec`
- `Path2.SharedIndexedGame.restrictStrategy_valid`
- `Path2.SharedIndexedGame.shared_win_implies_indexed_win`
- `Path2.SharedIndexedGame.extendStrategy_valid`
- `Path2.SharedIndexedGame.shared_play_mem`
- `Path2.SharedIndexedGame.indexed_win_implies_shared_win`
- `Path2.SharedIndexedGame.indexed_shared_win_iff`
- `Path2.SharedIndexedGame.indexed_win_iff_semantic`
- `Path2.SharedIndexedGame.shared_initial_win_iff_accepts`
- `Path2.WeakAcceptance.erase_initialOrigin`
- `Path2.WeakAcceptance.compiled_weak_initial_iff_accepts`
- `Path2.WeakAcceptance.compiled_weak_initial_iff_models`
- `Path2.WeakAcceptance.atl_weak_initial_iff_models`

## Exact continuation point

The semantic acceptance composition is closed. Full written M1 remains open
because finiteness/output-size accounting for the actual origin presentation
has not yet been proved. The next bounded block should enumerate valid origin
vertices from the generated supports and atoms, prove coverage and edge
correspondence, and begin explicit vertex/edge bounds. Include silent-atom,
empty-support and surrender/totalization cases. The reduced manuscript arena
has different details, so do not inherit its constants without proof.

The shared indexed arena in this bridge is an established semantic reference;
reusing its exhaustive construction as the efficient PATH2 constructor would
require its own cost justification. A finite enumeration or a priority bound
alone does not establish construction complexity.

After those obligations come efficient constructor refinement, weak-game
solving, and the complete same-execution `O(L + NT)` accounting. Accordingly,
`m1_complete=false` and `whole_execution_cost_certificate=false` remain set.
No PATH1 change, main update, PR merge, public release or manuscript revision
is part of this checkpoint.
