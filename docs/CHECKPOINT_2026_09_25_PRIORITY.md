# PATH2 generated priority schedule — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `839ba6175e1df73bcd7f0f4cdd7273c9085ddcd5`.
- Lean-checked source: `c038f0212a3769bb6983641a42dc515ff593051c`.
- Source tree: `0cea2c312455fe55b21ebeba5b2c8c81b0dd70e2`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36123778264](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36123778264), job `108035107354`.
- Artifact `path2-m1-l0-36123778264-1`, ID `10859381755`.
- GitHub-reported archive SHA-256: `4b2e98dd1fbca764b912c5af480ac1948c6ee124aae601908b7255736219ee7b`.
- Package checkpoint 0.0.23; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 is
open, draft and unmerged. All 55 preceding proof modules are unchanged. Four
new modules and the aggregate/inspection inventories are the only source changes.

## Generated descending priority schedule and complete propagation counter

Four modules add 31 selected theorems: `PriorityBuckets` (5),
`PrioritySchedule` (11), `ScheduledPropagation` (4), and
`OriginPrioritySchedule` (11). All preceding 616 declarations remain selected;
the 55 earlier proof modules are unchanged. There are now 59 proof modules.

`PriorityBuckets.fillTimed` initializes B buckets and visits each vertex index
once. Its actual colour lookup selects the bucket, and a prepend stores the
vertex identifier. Stored targets are bounded by V, independently of B.
Bucket membership is exactly colour equality after the complete scan, and
the total bucket occurrence mass is exactly V. The construction does not
receive a precomputed bucket partition or execute proof-only finite sums.

`PrioritySchedule.collectTimed` traverses all B levels in descending order,
including empty levels. It converts the stored bounded identifiers into seed
indices and sets the phase player to true exactly at even levels. `Ordered`
specifies every level, its player and its exact seed membership. The generated
schedule has **K=B** phases and **S=V** total seed occurrences. Each bucket
entry is copied once; there is no repeated scan of the whole vertex set and
no sort. Already removed entries are passed to the existing marked queue,
whose repeated-request branch and cost were already checked.

On the actual constructed game, colour comes directly from the metadata array,
and **B=2*cap+4** is computed from its retained cap. Metadata bounds supply the
erased proofs for each bucket address. For compiled inputs, **B<=2*N+6**.
With unit array prices and the existing metadata accessor convention,
schedule generation has exact source counter **`4+10*B+18*V`**.

`OriginPrioritySchedule.runTimed` executes this generation, initializes one
persistent queue and executes the actual generated phases. The complete
operation has unit counter

```
11 + 48*V + 27*M + 25*B.
```

The symbolic theorem retains all primitive prices explicitly. Substituting
V<=92NT+2, M<=440NT+4 and B<=2N+6, and using T>=1, gives the checked unit-price
corollary **`365+16346*N*T`**. Thus this generated schedule plus its complete
propagation execution has an **O(NT)** source counter for fixed prices.
K and S are no longer external parameters of this entry point. Game and
predecessor construction retain their separate `405+35241*N*T` bound; they
are not executed again by this routine.

The active-colour bound decreases at every phase: all currently active vertices
of that level are seeds, earlier marks persist, and seeds become marked. At
the end all vertices are marked. The returned state also preserves the checked
phase-boundary invariant, including exact residual counters and totality of
the remaining subarena (vacuously when empty). Each phase still runs the exact
relative attractor through the previously verified persistent routine.

This exhaustion theorem is a control/removal theorem. A final true queue mark
means that a vertex has been removed; it does **not** indicate its winning
player. The present proof of exhaustion does not require priority monotonicity
on edges. That game-specific property must enter the eventual-priority winner
classification proof, which remains a separate obligation.

## Remaining obligations

Store the phase winner for each newly removed vertex, charging all writes once.
Prove the descending weak-game classification for the eventual-priority
objective, with relative attractor strategies and strategy composition across
earlier removed regions. Then expose the initial-state winning query and join
its correctness and cost with the construction and ATL characterization.

The generated schedule, exact phase/seed counts, exhaustion and aggregate
propagation counter are checked. The winning labels, constructed weak solver,
complete winning-decision counter, compiler/input preparation, dense conversion,
backend array/word prices, complete `O(L+NT)` execution, full written M1 and
reduced-manuscript reconciliation remain open. Manuscript v0.02 is unchanged.


## Verification and corrections

- `245218ffe996b1452347becdbd9aae4e98d4b11c` / CI `36121473952`: Bucket membership proof failed at dependent index substitution. Use congrArg to transport colour equality instead of subst; make schedule membership binder types explicit. No algorithm, counter or mathematical statement changed.
- `8140b71957e08b50e12fb46c54157469ef2a677d` / CI `36122214249`: Priority buckets and descending schedule compiled; propagation seed proof had an unqualified reference. Qualify the existing PropagationMembership.runTimed_mono theorem. No executable definition, counter or theorem statement changed.
- `d9148487c74b0ccaf49bd0345b0e900a4375fdbf` / CI `36123008068`: All generic modules compiled; concrete ordered-schedule proof needed an explicit colour function. Pass g and colour C p b explicitly to prepareTimed_ordered. No algorithm, counter or theorem statement changed.
- `c038f0212a3769bb6983641a42dc515ff593051c` / CI `36123778264`: success. All 59 proof modules build and all 647 selected declarations pass the axiom audit, including all 31 new theorems.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **647 selected declarations**, including all **31 new theorems**, pass the
axiom inspection within `propext`, `Classical.choice` and `Quot.sound`.
The [retained audit](evidence/priority-ci/audit.json) reparses the successful
inspection against the exact inventory. No proof holes, new axioms, removed
previous selections or weakened previous theorems are introduced. CI checks
the actual dependency revisions and the unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not an independently recomputed hash;
archive retention is 14 days. Static helper checks do not constitute Lean
verification. Bucket membership/mass, ordered specification, active bounds and
all invariant proofs erase; the runtime schedule is generated by indexed loops.

## Continuation

Extend the persistent execution with a winner-label array. At each phase, the
new queue segment between its starting cursor and its exhausted final cursor
contains exactly the newly removed vertices. Assign that phase's player to
those positions and telescope the write count; do not rescan all V vertices
after every phase. Every vertex is eventually removed, so the final table can
be queried at the already checked initial index.

Before calling that query a solver, prove classification for the actual weak
objective. Priorities are nondecreasing along edges, and the objective depends
on the eventual priority. Use this property with relative attractor strategies,
the total active complement and composition across previously removed regions.
At a level k, the checked active bound and nondecreasing edges imply that an
active successor of a level-k vertex still has level k. This supplies the local
parity argument, but exits into previously removed regions must also be handled.
Maintain separate cumulative regions for the two players and prove their
strategy/closure invariants; totality of the unmarked complement alone does
not classify those exits.
The current all-marked theorem alone is not such a proof. Then compose the
winning query with `ConstructedWeakGame.prepared_initial_win_iff_models` and
join the actual executions/counters, including remaining front-end contracts.
