# PATH2 M1 weak-objective checkpoint — 23 September 2026

## Reproducible state

- Repository: `david-arruga/ATL-LEAN-PATH2`, private.
- Development branch: `development/m1-verification`.
- Starting branch head: `c717b0af026d1fe32811ccaa9f466c16f72ab6ec`.
- New Lean-checked source: `fe33df0818489a4e96987da9c83885b53458cd07`.
- Source tree: `16df2c1a6266ee1d15d383c4937e863b8c820f54`.
- PATH1 dependency: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main baseline: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Toolchain: Lean 4.33.1, unchanged dependency lock.
- [Successful CI run](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35865420213):
  `35865420213`, attempt 1, job `107195658131`.
- Evidence artifact: `path2-m1-l0-35865420213-1`, ID `10751498236`.
- GitHub-reported archive SHA-256:
  `64feeab8fd17eb737fd69259d32648ad103e9edfece12138d5ebbe289c1e6e6b`.
- Package checkpoint: 0.0.6; manuscript unchanged at v0.02.

This checkpoint is committed after the checked source as documentation only.
Its own commit does not replace the source identity above. The workflow
intentionally ignores docs/README/VERSION-only pushes.

## Verification actually performed

The run completed successfully. Both `lake build Path2` and
`lake env lean Lean/Verification/M1.lean` returned exit code 0. The verifier
accepted exactly 86 selected axiom reports, 15 more than the preceding
checkpoint. All selected dependencies belong to `propext`,
`Classical.choice`, and `Quot.sound`; no project axiom, `sorryAx`, or native
decision axiom was accepted. Actual dependency revisions and the untouched
PATH1 manifest were checked by the same run.

The decoded CI inspection output was read and parsed again with the same
exact-name verifier. [audit.json](evidence/m1-weak-objective-ci/audit.json)
retains all 86 reports and their run/source provenance. The artifact digest
above is metadata returned by GitHub, not an independently recomputed ZIP
digest. The full CI artifact has a 14-day retention period.

Local static checks and all 12 evidence-helper tests passed, as did their CI
counterparts. Local Lean/lake were unavailable, so the Lean result comes from
the real remote run. No Python model-checker experiment or runtime benchmark
was performed. CI now exposes build/inspection output directly in the job log;
the verification gates, toolchain and dependency pins were preserved.

## New mathematical result

`Path2.OriginWeakGame.weakGame` uses exactly the existing valid origin arena.
Its objective is eventual constancy at an even priority. The priorities are
bounded and nondecreasing on legal plays, with stabilization proved explicitly.
For compiled input `f`, the rank cap is proved to be `inputNodeCount f + 1`;
the priority values are at most `2 * inputNodeCount f + 5`.

Büchi and weak objectives agree on every legal play. Consequently, each
positional strategy and each historical strategy is winning for one objective
iff that same strategy is winning for the other, for each player. The two
positional winning regions therefore agree as well. No new determinacy
assumption is introduced.

The new selected declarations, all in `Path2.OriginWeakGame`, are:

1. `origin_priority_bound`
2. `origin_priority_nondecreasing`
3. `legal_play_priority_stabilizes`
4. `origin_objective_iff_weak`
5. `winningStrategyAcc_iff`
6. `winningStrategyRej_iff`
7. `historyWinningStrategyAcc_iff`
8. `historyWinningStrategyRej_iff`
9. `origin_buchi_win_iff_weak_win`
10. `origin_buchi_rej_iff_weak_rej`
11. `compiled_origin_buchi_win_iff_weak_win`
12. `compiled_origin_buchi_rej_iff_weak_rej`
13. `compiled_priority_bound`
14. `compiled_priority_nondecreasing`
15. `compiled_shared_buchi_win_iff_weak_win`

The final theorem composes the preceding global origin/shared correspondence:
Accept wins the raw shared PATH1 Büchi game from `eraseValid v` iff Accept
wins the origin weak game from `v`, for every valid vertex of compiled input.
This endpoint is a raw-vertex game theorem, not yet an ATL satisfaction theorem.

## Exact continuation point

The next bounded block is a representation/acceptance bridge. PATH1's
indexed acceptance game uses `ACGFiniteAdjacency.VertexIndex`; the current
`OriginGame.sharedGame` uses raw `ACGFiniteArena.Vertex` vertices. Establish
explicit winning transport between them at the compiled initial vertex, then
compose with PATH1's semantic acceptance and compiler correctness. Reuse the
fixed upstream theorems and prove the remaining bridge in PATH2.

Full written M1 also includes finiteness and output-size bounds. The current
Lean presentation contains silent-atom vertices, permits empty supports and
uses surrender/totalization edges; it differs from the reduced manuscript
arena. Prove bounds for the actual presentation or justify a size-preserving
reduction before importing numerical constants. The priority bound proved
here is not a graph-size or execution-cost bound.

Accordingly `m1_complete=false`. No weak solver, efficient constructor,
complete YES/NO implementation through this weak game, or same-execution
`O(L + NT)` certificate is claimed. Those remain subsequent milestones.

The work stays on the development branch; no PATH1 write, main update,
PR merge, public release or manuscript revision is part of this checkpoint.
