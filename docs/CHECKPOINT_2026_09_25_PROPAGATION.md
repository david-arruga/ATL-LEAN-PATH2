# PATH2 queue and residual-counter propagation — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `2ddb76fa775172066d372a5998d0bb925df16bd3`.
- Lean-checked source: `b92ce2588ace97626ec23c8c2a00b4acfaa5f4e1`.
- Source tree: `b6a2c448628857bfbd42c70878e5386600afec19`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 36108981861](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36108981861), job `107987881073`.
- Artifact `path2-m1-l0-36108981861-1`, ID `10852696479`.
- GitHub-reported archive SHA-256: `c200c56976f4e7ec79077fab6bf29446be78f79ecb62c4dedc02f4732fcc5716`.
- Package checkpoint 0.0.19; manuscript v0.02 unchanged.

The documentation-only checkpoint preserves the checked source above.
PR #1 remains open, draft and unmerged. Earlier proof modules are unchanged;
five new modules extend the aggregate and selected inspection inventory.

## Counted queue and residual-counter propagation

All **51 new theorem declarations** are selected across `WorkQueue` (14),
`RemainingCounters` (7), `CounterPropagation` (20), `PredecessorMass` (3) and
`OriginPropagation` (7). The preceding 448 declarations remain selected.
There are 43 proof modules. Earlier proof modules are unchanged.

`WorkQueue` uses an append-only array of bounded vertex indices, a cached read
cursor and a directly indexed mark array. A request reads a mark and appends
only if the vertex has never been queued. The returned queue certifies no
duplicates and exact mark/list membership. Its array length and cursor are at
most the vertex count. A successful pop reads the cursor position and advances
the cursor once. The processed prefix grows by precisely that vertex, which
was not in the preceding processed prefix. Requests preserve that prefix.
Array/list views in these invariants are proof-only.

`CounterPropagation.visitTimed` reads a source counter once, writes its decrement
and requests the source if its owner matches the current player or its old
counter is at most one. It still visits repeated predecessor occurrences.
Queue marks suppress repeated requests. Point-decrement lemmas identify exact
subtraction and the zero transition when the old counter is positive.

The row invariant counts every occurrence:

```
newCounter[i] = oldCounter[i] - count(i, processedPredecessorRow).
```

The stronger state invariant relates counters to the actual outgoing graph:

```
counter[i] = number of occurrences in outgoing[i]
             whose destination is not in the processed queue prefix.
```

`stepTimed_invariant` proves preservation using the preceding block's exact
transpose multiplicities and the freshness of a popped vertex. Hence a zero
counter means exactly that all outgoing targets have been processed. This is
a statement about processed vertices, not a supplied winning-region oracle.
The residual-list specification is never run by the counter code.

`runTimed` performs these steps until the queue is empty or the explicit fuel
is exhausted. The proof shows that fuel at least `V-cursor` suffices to exhaust
the queue, including vertices discovered during the run. `OriginPropagation`
chooses exactly that bound, reads owners from the actual metadata array and
uses the actual prepared predecessor rows. Its initialization reuses prepared
degree counters and constructs an empty marked queue. `seedTimed` provides a
counted request operation for subsequent priority/seed selection.

The loop's cost proof uses a proof-only remaining-work sum: each successful
pop removes exactly its predecessor-row length from that sum. This accounts
for the complete run without multiplying a per-row upper bound by V.
`PredecessorMass` proves that the actual transposition preserves total edge
occurrence mass, so the loop's edge volume equals the already bounded outgoing
volume. No residual-work sum or semantic decoder is executed by the loop.

For propagation prices `c`, the generic complete run satisfies

```
cost <= popUnit(c.queue) + 2
        + vertexUnit(c)*V + arcUnit(c)*M,
vertexUnit(c) = popUnit(c.queue) + c.rowRead + 5,
arcUnit(c) = c.counters.read + c.counters.write + c.owner + 9
             + requestUnit(c.queue) + 3.
```

Here M is predecessor occurrence mass, and every primitive price is explicit.
With unit array prices and the existing `read+1` owner/row-query convention,
the wrapped phase counter is at most `10+14*V+27*M`; the compiled-game
specialization is at most `146+13168*N*T`. Queue initialization separately
costs `4+2*V`, and each seed request costs at most 12 at those unit prices.
The preceding construction/predecessor preparation bound `405+35241*N*T`
is unchanged. These separate costs have not yet been composed with priority
selection and all phases into the complete weak solver.


## Verification and corrections

- `6b4c2600a8a866bdb6e6c968216b492c04005da5` / CI `36106121112`: Lean compilation failed in queue prefix preservation. Apply the stored array cursor bound directly after simplifying array length. Statements and executable definitions are unchanged.
- `55b96c55f8d597600ae735afa52ed50698a57bf6` / CI `36106742509`: Lean compilation failed in propagation proof elaboration. Explicitly reduce local bindings in branch proofs and recursive invariants. Prove remaining-work domination by a complementary finite-sum equality using existing imports. No executable definitions or theorem conclusions changed.
- `d25f29e2444c13014aace9604111e7ab5dc26ceb` / CI `36107461647`: Lean compilation failed in the visit queue-membership proof. Apply the list-membership queue theorem before general simplification rewrites membership to the array view. No executable definition, bound or conclusion changed.
- `d8d3392353897c4fb1db580e0ca22663af5c5902` / CI `36108237850`: Lean compilation failed in the concrete predecessor-mass bridge. Compose the two mass equalities directly at the constructed row index type, avoiding an implicit-transparency rewrite across definitionally equal dependent vertex counts. Generic propagation including its cost now compiles; no executable definition or statement changed.
- `b92ce2588ace97626ec23c8c2a00b4acfaa5f4e1` / CI `36108981861`: success. All 43 proof modules build and all 499 selected axiom reports pass, including all 51 new theorems.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **499 selected declarations**, including all **51 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/propagation-ci/audit.json) reparses the successful
inspection log against the exact expected-name list. CI checks actual dependency
revisions and the unchanged PATH1 manifest. No proof holes or new axioms are
introduced, and all earlier selected statements remain selected.

The artifact digest is GitHub metadata, not independently recomputed. The
archive has 14-day retention. Static checks and evidence-helper tests are
separate from Lean proof checking. No local Lean/lake or Python model-checker
experiment supplies proof evidence for this block.

## Continuation

1. Prove that initialization, supplied seeds and the exhausted propagation
   result yield exactly the chosen-player attractor. Establish semantic
   soundness/strategies and closure or leastness, beyond residual bookkeeping.
2. Implement priority grouping, seed selection and weak-game phase scheduling.
   Prove the result against `ConstructedWeakGame.game` and extract the actual
   initial-state Boolean decision. Account for all phases together: a linear
   phase repeated V times is not a globally linear solver.
   The current residual invariant refers to the original graph. Restricted
   subgames require a corresponding active-graph invariant; full-array resets
   per priority also require total-cost accounting.
   A candidate continuation is to retain the marked queue and counters across
   phases, interpret its processed prefix as removed vertices, and prove both
   the required winner/active-graph invariant and a telescoping bound on actual
   work. This is a plan, not a checked multi-phase result.
3. Compose compiler/input preparation, dense conversion, game construction,
   predecessor/degree preparation, initial lookup and solving into an actual
   `O(L+NT)` execution; justify backend primitive prices.

The preceding checkpoint's literature distinction remains relevant: monotone
weak games with eventual-priority objectives require their matching algorithm.
Do not substitute a theorem about the minimum priority ever visited, or infer
global linearity from a repeated linear phase.

Queue/counter bookkeeping, exhaustion and one-phase cost are checked.
Semantic attractor equality, winning decisions, complete solver cost,
whole-execution cost and full written M1 remain open. The legacy efficient
origin flag remains false pending its original full/reduced-presentation
obligations. PATH1 and both main branches remain fixed. No release or manuscript
revision is included.
