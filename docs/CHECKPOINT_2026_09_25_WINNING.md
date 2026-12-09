# PATH2 winning labels and initial ATL Boolean — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `12c6c8424b9158eb300bf561a634b7551f2c2273`.
- Lean-checked source: `f70ea5f1d80b095fc14bd36e9cc5f4d586c0f6fd`.
- Source tree: `13cc07a1bb2dd2870f1c1a864a01ff341a781daf`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36135392788](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36135392788), job `108072120452`.
- Artifact `path2-m1-l0-36135392788-1`, ID `10864710878`.
- GitHub-reported archive SHA-256: `7fcaa8d9d66bfe8dea2ed513082e223e2d4430bd4e4fd52191753f99638a8a51`.
- Package checkpoint 0.0.26; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 stays
open, draft and unmerged. All 66 preceding proof modules are unchanged. Six
new modules plus aggregate/inspection inventories are the source changes.
Five modules are proof-only; `OriginDecision` adds the executable answer wrapper.

## Eventual-priority winning labels and the initial Boolean

Six modules add 39 selected theorems: `RelativeAttractorRanks` (9),
`RelativeProgress` (5), `PhaseWinning` (7), `LabelledWinning` (2),
`OriginWinning` (8), and `OriginDecision` (8). All earlier 712 declarations
remain selected and all 66 preceding proof modules are unchanged. The library
now has 72 proof modules and 751 selected declarations.

`RelativeAttractorRanks` proves that every vertex in a relative attractor has
a finite predecessor layer inside the active subarena. Layer zero requires
both seed membership and activity. The least layer is a proof-only natural
rank. At a nonseed vertex of the attractor, the chosen player has a successor
with smaller rank, while all active successors at an opponent vertex have
smaller rank. No layer enumeration or rank computation is executed by the
array solver.

`RelativeProgress.extension_strategy` constructs one legal positional strategy
that agrees with an old strategy on its inactive region and progresses inside
the new relative attractor. For every consistent play that remains active,
`reaches_within_rank` bounds the first seed visit by the initial relative rank.
Once a play reaches a top seed, seed stability keeps its remaining active
suffix at the same priority. The strategies remain proof-only witnesses.

`PhaseWinning.EventuallyFor colour player rho` means that the colour eventually
becomes constant, with evenness equal to the indicated Boolean player. Its
true-player case is exactly the constructed game's `EventuallyEven` objective;
the false-player case excludes that objective. The condition is preserved
when restoring a finite prefix. `Dominion` records a uniform legal positional
strategy, closure of its chosen moves and this eventual-parity guarantee from
every vertex in its region. Opponent closure comes from the separate safety
invariant.

The winning induction now handles both kinds of play explicitly. If a play
enters an earlier region of the same player, closure and strategy agreement
retain the old winning suffix; adding back the finite prefix preserves the
objective. If it never enters that old region, the exit guard and closure keep
it inside the relative attractor. Its rank forces a seed visit, after which
the actual current-level parity gives the eventual winning colour. The other
player's region is unchanged by that phase. Thus each descending phase
preserves uniform positional victory of both cumulative regions.

`LabelledWinning.phases_winning` carries this stronger invariant through the
actual labelled phase-list execution, using the parity field of the generated
schedule as well as its seed coverage. `OriginWinning.runTimed_winning`
starts it at the empty label table and actual constructed arena. Neither
winning regions, strategies nor ranks are supplied to the executable solver.

The final stored labels now have the exact interpretation

```
label(i) = some true  iff Accept has a positional winning strategy from i;
label(i) = some false iff Reject has a positional winning strategy from i.
```

Both implications are checked, using label coverage and the existing general
disjointness of the two winning regions. At the directory-computed initial
index, `some true` is consequently equivalent to satisfaction of the compiled
ATL input at the CGS initial state. The prepared-result theorem instantiates
the actual game/predecessor constructor, rather than an externally supplied
arena or winner certificate.

`OriginDecision.runTimed` is a new executable entry on an already constructed
bundle. It runs the existing labelled solver once, computes the initial index,
reads the stored label and returns a Boolean. Coverage proves that the optional
read has a value; its `getD false` case cannot turn a missing label into an
undetected negative answer. The checked semantic statement is

```
OriginDecision.runTimed(...).value = true
  iff the CGS satisfies the compiled ATL formula at its initial state.
```

The exact counter is the existing labelled counter plus

```
directory.key + directory.read + labels.read + 14.
```

This is an additional **17 units** at the established unit prices, including
the initial lookup, label query and four wrapper/default operations. The new
solve-and-answer entry has unit bound **`31+53*V+27*M+25*B`**, hence
**`395+16806*N*T`** on the compiled constructed game. The earlier labelled
entry remains bounded by `378+16806*N*T`. These are source-operation counters
under explicit primitive prices, not measurements of native running time.

The semantic prepared-result theorem constructs the actual bundle, but the
displayed `.2` counter belongs to `OriginDecision.runTimed` on that result:
it does **not** charge the construction expression. The separate complete
construction/predecessor counter remains `405+35241*N*T`; a single composed
constructor/decision counter is still a next obligation.

## Remaining obligations

Winning-label classification and the initial ATL Boolean are now checked.
Combine the actual construction and decision calls in one execution with a
single counter, preserving sharing of the constructed bundle. Account for
the front-end input/compiler preparation, the explicit CGS listing/label
representation and any dense conversion. Close the primitive/backend price
contract before claiming a complete machine-level `O(L+NT)` pipeline.

Executable strategy extraction remains separate: the decision returns a
Boolean, while winning strategies and finite ranks are logical witnesses.
Full written M1, reconciliation with the reduced manuscript presentation and
the complete whole-execution cost certificate remain open. Manuscript v0.02
is unchanged. The earlier generic Büchi round bound is not used to claim a
linear global cost; the present bound is inherited from the checked persistent
work-potential accounting of the actual descending weak-game execution.


## Verification and corrections

- `9f400e68281bde86a6db54de689ad433a6d2b611` / CI `36134573437`: All five semantic proof modules compiled. Two decision-counter bounds treated unit-price record projections as unconstrained variables. Reduce the explicit unit-price record projections before arithmetic automation. No executable definition, counter or theorem statement changed.
- `f70ea5f1d80b095fc14bd36e9cc5f4d586c0f6fd` / CI `36135392788`: success. All 72 proof modules build; all 751 selected declarations pass the axiom audit, including all 39 new theorems.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **751 selected declarations**, including all **39 new theorems**, pass the
inspection within `propext`, `Classical.choice` and `Quot.sound`.
The [retained audit](evidence/winning-ci/audit.json) reparses the successful
inspection against the exact inventory. No proof holes, new axioms, removed
previous selections or weakened previous statements are introduced. CI checks
the actual dependency revisions and unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not an independently recomputed hash;
archive retention is 14 days. Static checks do not constitute Lean verification.
The proof-only strategy/rank choices do not run in the decision procedure.

## Continuation

Use `OriginDecision.prepared_runTimed_iff_models` for the semantic chain from
the actual constructed game to the returned Boolean and ATL satisfaction.
Use `OriginDecision.runTimed_cost` for the exact extra lookup/query accounting,
and `compiled_runTimed_unit_linear` for the solve-and-answer unit bound.

The next concrete entry should let-bind `OriginSolverData.prepareTimed` once,
pass that bundle to `OriginDecision.runTimed` once, and add both counters plus
its own wrapper charge. Prove its Boolean correctness by the existing prepared
theorem, and its symbolic/compiled counter by the two existing bounds. Do not
count only the decision's `.2` while silently treating its construction
argument as free. Keep input/compiler preparation and the explicit finite-CGS
representation/backend assumptions visible until their contracts are closed.

The flags `winning_labels_checked`, `constructed_weak_solver_checked` and
`constructed_initial_decision_boolean_checked` are now true. The flags
`whole_execution_cost_certificate`, `efficient_origin_construction_cost_checked`
and `m1_complete` remain false. Logical correctness of the current decision is
closed; the remaining full-execution cost and manuscript obligations are not.
