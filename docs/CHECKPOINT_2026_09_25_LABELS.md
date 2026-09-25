# PATH2 persistent phase-player labels — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `06ea43d71cda74bc0ec96471e25d2082f078ebfb`.
- Lean-checked source: `713eebb730782f849b9bd252c903f765d9214935`.
- Source tree: `ea97f78e580ee154779f0eb793a305ec2fae4fcb`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36128015119](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36128015119), job `108048524284`.
- Artifact `path2-m1-l0-36128015119-1`, ID `10860781451`.
- GitHub-reported archive SHA-256: `f8df5627f57671e94fa1ab0791403e7bceb1f168e6227d813cde844dccc82dea`.
- Package checkpoint 0.0.24; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 is
open, draft and unmerged. All 59 preceding proof modules are unchanged. Four
new modules and the aggregate/inspection inventories are the source changes.

## Persistent phase-player labels and aggregate write accounting

Four modules add 39 selected theorems: `PhaseLabels` (7),
`LabelledPropagation` (7), `LabelledAttractor` (13), and
`OriginLabelledSchedule` (12). All preceding 647 declarations remain selected;
the 59 earlier proof modules are unchanged. The aggregate has 63 proof modules.

`PhaseLabels` is an actual indexed `Array (Option Bool)`. Initially every cell
is `none`. A successful queue pop writes `some player` at that vertex. The
checked read/set equations and direct query expose those stored assignments;
`none` distinguishes an unassigned vertex from a false-player assignment.
Initialization has counter `2+initCell*V`, and a query after execution has
counter `read+1` (2 at unit prices).

`LabelledPropagation.runTimed` calls the existing propagation step and records
its returned vertex when the pop succeeds. Erasing the label table gives
exactly the old propagation result, including all marks, queue entries, cursor
and residual counters. The assignment invariant says that a cell contains a
player exactly when its vertex belongs to the processed prefix. A previously
processed vertex retains its label; a newly processed vertex receives the
current phase player. The existing queue has no duplicate entries, so the
write happens on the vertex's unique successful pop.

For arbitrary fuel and input state, the exact extra counter of this labelled
loop is

```
writeUnit(labels) * (finalCursor - initialCursor),
where writeUnit(labels) = labels.write + 3.
```

`LabelledAttractor` inserts seeds into the retained state and executes that
labelled loop. It preserves the old phase and schedule results under erasure,
and retains the assignment invariant. At a valid boundary, all old marked
vertices keep their assignments, also across every later phase of a supplied
schedule. For an initially active vertex i, the precise phase theorem is

```
finalLabel(i) = some w
  iff w = phasePlayer and i belongs to the phase's relative attractor.
```

This is an assignment/relative-attractor statement, not a weak winning theorem.
The exact extra counter telescopes across the actual phase-list traversal:
it is still `writeUnit*(finalCursor-initialCursor)`. It does not multiply the
vertex count by the phase count, nor rescan the whole graph to fill the table.

`OriginLabelledSchedule.runTimed` generates the already checked descending
schedule, initializes one queue and one label table, and executes all labelled
phases on the actual predecessor and owner arrays. Its core result equals
`OriginPrioritySchedule.runTimed` exactly. The boundary invariant is preserved,
and every vertex has a stored player at the end. Direct queries therefore
return `some player` for every valid index.

Including label initialization and execution, the extra counter relative to
the preceding generated entry is exactly

```
3 + labels.initCell*V + writeUnit(labels)*finalCursor,
```

and hence at most `3+(labels.initCell+writeUnit(labels))*V`. At unit prices this
is **`3+5*V`**. The complete labelled generated execution has unit counter

```
14 + 53*V + 27*M + 25*B,
```

and checked compiled bound **`378+16806*N*T`**. Here B=2*cap+4<=2N+6, and the
generated schedule still has K=B and S=V. Thus phase-player storage preserves
the **O(NT)** source counter under fixed explicit primitive prices. Queries
and game/predecessor construction retain their separate counters; the latter
remains `405+35241*N*T`. Backend array/word costs remain an explicit contract.

## Remaining obligations

Prove that the stored phase player is the actual winner for the eventual-priority
objective. Maintain separate cumulative regions for both players and compose
relative attractor strategies while accounting for exits into earlier regions.
Use nondecreasing edge priorities and the descending active-priority bound to
justify the local top-level parity case. Coverage and correct phase attribution
alone are insufficient to prove winning classification.

Then expose a verified initial-state winning Boolean and compose its correctness
and cost with the constructed-game/ATL equivalence and the actual construction.
Executable strategy extraction, compiler/input preparation, dense conversion,
backend prices, complete `O(L+NT)` execution, full written M1 and manuscript
reconciliation remain open. Manuscript v0.02 is unchanged.


## Verification and corrections

- `7e3cda8cddf61b38335eb5ef31e12859510ba600` / CI `36126355902`: One generic loop cost proof failed to identify definitionally equal state expressions. Normalize the local next-state definition before omega, and apply the same explicit normalization in the schedule proof. Simplify core erasure at both queue projections. No executable definition, counter or theorem statement changed.
- `4f68f1b607db5efe9a9f803eee862baa2616199b` / CI `36127181832`: Label table and labelled loop compiled; relative-label proof substituted away the player variable. Retain the player equality explicitly and rewrite the target label instead of using rintro rfl. No executable definition, counter or theorem statement changed.
- `713eebb730782f849b9bd252c903f765d9214935` / CI `36128015119`: success. All 63 proof modules build and all 686 selected declarations pass the axiom audit, including all 39 new theorems.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **686 selected declarations**, including all **39 new theorems**, pass the
axiom inspection within `propext`, `Classical.choice` and `Quot.sound`.
The [retained audit](evidence/labels-ci/audit.json) reparses the successful
inspection against the exact inventory. No proof holes, new axioms, removed
previous selections or weakened previous theorems are introduced. CI checks
the actual dependency revisions and the unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not an independently recomputed hash;
archive retention is 14 days. Static helper checks do not constitute Lean
verification. The assigned/done predicate, relative region and erasure proofs
do not execute. The runtime performs actual array writes on successful pops.

## Continuation

The phase-player table is implemented; no separate scan of the new queue segment
is needed. Use `LabelledAttractor.phaseTimed_relative_label` for the exact fresh
assignment and `phasesTimed_old_read` for permanence across subsequent phases.
`OriginLabelledSchedule.runTimed_core` transfers all earlier core-state results,
and `runTimed_all_assigned` rules out missing values after the generated schedule.

Prove the weak-game classification before naming a stored value a winning
answer. At level k, active vertices have priority at most k and edges are
nondecreasing, so active successors of level-k vertices also have level k.
Use this local parity fact with relative reachability strategies. Maintain
separate cumulative player regions to handle exits into previously removed
regions and to compose positional strategies. Totality of the remaining arena
and assignment coverage alone do not prove this classification.
One candidate invariant to prove is: an active vertex owned by player q has
no edge into the previously q-labelled region. Relative existential closure
should preserve this condition after a q-phase. It would rule out an opponent's
exit from a new player region into a previously opponent-labelled region.
Together with the local priority fact and relative reachability ranks, prove
that each accumulated player region admits a positional winning strategy
which keeps plays inside that region. These are proposed next lemmas, not
results claimed by this checkpoint.

After that proof, expose the initial winning Boolean through the existing
initial index and relate it to ATL satisfaction using the constructed-game
equivalence. Join the actual construction, labelled solving and query counters,
then close the remaining front-end/backend contracts for the global pipeline.
