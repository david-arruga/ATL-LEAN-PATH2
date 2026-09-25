# PATH2 cumulative region safety — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `ba29f2f5bae7ec90216724549b6641670913bb4d`.
- Lean-checked source: `5cb3d467eadfb5fe361e61d2794cc86a7138c90f`.
- Source tree: `3a4e07b371e06802d221e9e0bb3f683452dc2443`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36132024613](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36132024613), job `108061238542`.
- Artifact `path2-m1-l0-36132024613-1`, ID `10862831457`.
- GitHub-reported archive SHA-256: `27c0f9f72d04c439447599e17ccbb1a51213085bebbec4ba71468b7080896287`.
- Package checkpoint 0.0.25; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 is
open, draft and unmerged. All 63 preceding proof modules are unchanged. Three
new proof-only modules and aggregate/inspection inventories are the source
changes. There is no new executable solver operation or cost in this block.

## Safety of cumulative phase regions

Three proof-only modules add 26 selected theorems: `PhaseRegionSafety` (10),
`LabelledRegionSafety` (9), and `OriginRegionSafety` (7). All earlier 686
declarations remain selected. The 63 preceding proof modules, their executable
definitions and every source counter are unchanged. There are now 66 proof
modules and 712 selected declarations.

For active vertices U and stored player regions W(q), the guard invariant is

```
i in U and edge(i,j) imply j is not in W(owner(i)).
```

Thus an active vertex owned by q cannot move directly into an earlier region
labelled q. This is initially vacuous and is preserved after each relative
attractor phase: otherwise an existential predecessor into the newly removed
q-attractor would itself have been removed. The proof handles old and new
assignments separately through an exact update equation for the actual table:

```
W_next(q) = W_old(q) union (if q = phasePlayer then relativeAttractor else empty).
U_next = U_old minus relativeAttractor.
```

The old inactive vertices are covered by the table, and the two player regions
are disjoint. Combining coverage and the guard proves a useful exit theorem:
at a vertex owned by the opponent of player p, an edge from the active graph
to an earlier labelled region can only enter W(p). This rules out the adverse
exit that a relative-subarena proof alone would leave uncontrolled.

The new proof uses nondecreasing priorities on actual stored edges. When all
active priorities are at most k, every active successor of a level-k seed also
has priority k. Together with active-subarena totality and the relative
attractor equation, this yields closure of the enlarged cumulative region:

- At a vertex owned by its labelled player, at least one legal successor
  has that same label.
- At a vertex owned by the other player, every legal successor has that
  same label, including successors outside the current active subarena.

`LabelledRegionSafety.phases_safe` carries boundary validity, assignment,
the exit guard and both closure properties through the actual descending
phase-list execution. `OriginRegionSafety.runTimed_safe` instantiates this
induction using the actual constructed rows, metadata, generated schedule and
empty initial table. It needs no supplied guard or region certificate.
`runTimed_unique_region` says every vertex belongs to exactly one final stored
region. `runTimed_staying_strategy` gives each player one uniform legal
positional strategy that keeps every consistent play in that player's stored
region, from every vertex in that region.

The strategies are proof-only choice witnesses. A separate checked extension
lemma says that an extended strategy which agrees with an old staying strategy
throughout its closed region produces the same consistent plays there. Any
objective already enforced there is consequently preserved. This is a
conditional composition lemma; it does not assume or prove that an arbitrary
phase-player label already denotes an eventual-priority winner.

No runtime scans, stored strategy tables or new counters are introduced.
The labelled generated entry remains bounded by `14+53*V+27*M+25*B`, hence
`378+16806*N*T` under the existing unit-price contract. The separate complete
construction/predecessor counter remains `405+35241*N*T`.

## Remaining obligations

Prove that the stored phase player wins the eventual-priority objective.
Region closure and positional permanence are now checked, but neither alone
forces a play to reach or remain at a priority of the right parity. Use finite
relative-attractor ranks to build strategies that reach the current top seeds
or enter an earlier region of the same player, while agreeing with the earlier
winning strategy there. Then combine top-priority stability, the current
level's player parity and the checked strategy-extension lemma to complete
the induction on priorities. Establish both player directions before exposing
the initial winning Boolean.

The final model-checking answer must then be related to ATL satisfaction using
the existing constructed-game equivalence. Compose the actual construction,
labelled solver and query counters. Executable strategy extraction,
compiler/input preparation, dense conversion, backend prices, complete
`O(L+NT)` execution, full written M1 and manuscript reconciliation remain open.
Manuscript v0.02 is unchanged.


## Verification and corrections

- `f93dff6f0fd083f593103d1e2ea099ddc344b99d` / CI `36131261326`: All ten abstract safety theorems compiled; actual-table proofs omitted two section hypotheses and used casts through a reducible region predicate. Include the stated outgoing-bound and edge-multiplicity hypotheses explicitly in the phase theorems; compose label read equalities directly. No executable definition, counter or previous theorem changed.
- `5cb3d467eadfb5fe361e61d2794cc86a7138c90f` / CI `36132024613`: success. All 66 proof modules build; all 712 selected declarations pass the axiom audit, including all 26 new theorems.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **712 selected declarations**, including all **26 new theorems**, pass the
inspection within `propext`, `Classical.choice` and `Quot.sound`.
The [retained audit](evidence/safety-ci/audit.json) reparses the successful
inspection against the exact inventory. No proof holes, new axioms, removed
previous selections or weakened previous statements are introduced. CI checks
the actual dependency revisions and unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not an independently recomputed hash;
archive retention is 14 days. Static helper checks do not constitute Lean
verification. The strategies are existence witnesses in proofs; they are not
runtime strategy extraction, and their choice operator is not executed by the
labelled entry. Structural closure does not assert a winning objective.

## Continuation interfaces

- `LabelledRegionSafety.phase_region_iff` and `phase_active_iff` give the exact
  update equations on a valid assigned phase boundary.
- `PhaseRegionSafety.opponent_exit` rules out adverse exits to earlier regions.
- `PhaseRegionSafety.top_seed_stable` uses edge monotonicity and the current
  priority bound to close the seed set inside the active arena.
- `LabelledRegionSafety.phases_safe` preserves boundary, assignment, guard
  and closure over the actual generated schedule; `OriginRegionSafety.runTimed_safe`
  supplies the concrete instance without additional safety certificates.
- `PhaseRegionSafety.extension_follows` and `extension_preserves_objective`
  preserve old behavior when extending a staying strategy outside its closed
  region. These are conditional lemmas, not a winner classification.

Next construct a relative rank-decreasing strategy which also agrees with the
earlier player strategy on its labelled region. The ordinary attractor rank
and relative/induced bridge are already available. A play either reaches the
current top seeds while remaining active, or exits to an earlier region of
the same player. Use the guard and the old region's closure for the exit case.
For plays that stay at the current level, use the phase-player parity from
`PrioritySchedule.Ordered`. Compose the eventual-priority objective across
finite prefixes, then iterate the strengthened winning invariant. Only then
name the stored label a winner and compose the initial query with ATL truth.
