# PATH2 exact seeded attractors — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `972bbca560f2f26e8eea7be7f405e11f7f22547a`.
- Lean-checked source: `8285e52865eef0edb790aa9f20f1ce5a2dcccabe`.
- Source tree: `e07b0b64e5ecf4384413d5d94428890953306f2a`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 36112842889](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36112842889), job `108000001750`.
- Artifact `path2-m1-l0-36112842889-1`, ID `10853883762`.
- GitHub-reported archive SHA-256: `affe70a8eb3029902498d9bcf709bacc0f16956cf1e776278d7d0c9ecb34719c`.
- Package checkpoint 0.0.20; manuscript v0.02 unchanged.

The documentation-only checkpoint preserves the checked source above.
PR #1 remains open, draft and unmerged. All 43 earlier proof modules are
unchanged; four new modules extend the aggregate and inspection inventory.

## Exact seeded attractors of the constructed game

All **49 new theorem declarations** are selected across `PropagationMembership`
(14), `AttractorClosure` (11), `SeededPropagation` (17) and `OriginAttractor`
(7). The preceding 499 declarations remain selected. There are 47 proof
modules; earlier proof modules and executable propagation definitions are unchanged.

`AttractorClosure.Pre` is the chosen player's controllable predecessor:
a vertex owned by that player has some successor in S; a vertex owned by the
other player has all successors in S. `Region` is the intersection of all
predecessor-closed predicates containing the supplied seeds. Its theorems prove
seed inclusion, closure, leastness and the fixed-point equation

```
Region = seeds union Pre(Region).
```

This is an independent proof-only specification over an edge relation and
owner map. The executable routines never evaluate it, test membership in it,
or receive a winning-region oracle.

`PropagationMembership.rowTimed_mem` identifies all marks introduced by a row:
the source occurs in that row and either has the selected owner or its initial
residual degree is at most the source's occurrence count in the row. Previous
marks persist. This handles repeated edges and requests exactly.

`AttractorClosure.Settled` records that every already processed successor has
triggered its owned predecessors and that every zero residual counter is
marked. The loop preserves this property. When the queue is exhausted, the
processed prefix is the entire marked list; the residual invariant and Settled
then make that list predecessor-closed. Separately, every step preserves
containment in any closed predicate containing the initial queue. Together,
these prove that the exhausted result is exactly the least attractor.

`SeededPropagation` actually allocates the empty marked queue, inserts every
supplied seed, reuses the previously prepared degrees and executes the existing
propagation loop with V fuel. Initial totality establishes positive degrees,
so the initial Settled invariant holds. The generic correctness theorem assumes
bounded outgoing/predecessor rows, exact transpose multiplicities, correctly
initialized degrees and totality; all of these are discharged by the actual
constructed-game bundle in `OriginAttractor`.

The concrete theorem applies for either Boolean player and any list of bounded
seed indices, including repeated seeds. Owner true/false is proved to match
the constructed game's Accept/Reject partition. The returned marked vertices
are exactly `Region` for that game's actual edge relation and owner metadata.
The constant-price `markedTimed` query reads a queue mark and returns a Boolean
that is true exactly for membership in that attractor. It does not scan the
returned list and is not yet the final weak-game winning decision.

The complete concrete attractor call counts queue allocation, every supplied
seed request, the full propagation run and outer assembly. For S supplied seed
occurrences and M stored predecessor occurrences, its counter has the following
upper bound, where `vertexUnit` and `arcUnit` refer to `CounterPropagation`:

```
popUnit(c.queue) + 10
  + (c.queue.initCell + c.queue.reserveCell + vertexUnit(c))*V
  + arcUnit(c)*M + (requestUnit(c.queue)+3)*S.
```

With unit array prices and the established owner/row-read conventions this is
**`17+16*V+27*M+14*S`**. On the compiled construction it is bounded by
**`157+13352*N*T+14*S`**, hence `O(N*T+S)` under fixed explicit prices.
The mark query costs `read+2` (3 at unit prices). S counts every supplied seed,
even a duplicate; no unproved S<=V assumption is used. Computing or selecting
the seeds is not included. Previous game/predecessor preparation remains a
separate `405+35241*N*T` bound and has not yet been composed with all weak phases.


## Verification and corrections

- `7335f96f7e19bcdc3de8eb4de23c7ea025e96b7e` / CI `36111213319`: Lean compilation failed in row membership characterization. Separate the natural-number threshold equivalence from the logical queue-membership disjunction; simplify reflexive equalities explicitly through the resulting equivalence. No executable definition or theorem statement changed.
- `167bc7aa641ab2280abe6f396ce23342bc77d066` / CI `36112003892`: Lean compilation failed in the constructed cost specialization. Bound the numerical vertex count in a separate inequality, avoiding a rewrite through the dependent type of supplied seeds. All generic attractor, initialization, Boolean query and cost modules already compile. No executable definition or theorem conclusion changed.
- `8285e52865eef0edb790aa9f20f1ce5a2dcccabe` / CI `36112842889`: success. All 47 proof modules build and all 548 selected axiom reports pass, including all 49 new theorems.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Exactly **548 selected declarations**, including all **49 new theorems**, pass
the axiom audit within `propext`, `Classical.choice` and `Quot.sound`.
The retained [audit](evidence/attractor-ci/audit.json) reparses the successful
inspection log against the exact expected names. CI checks actual dependency
revisions and the unchanged PATH1 manifest. No proof holes or new axioms are
introduced, and all earlier selected statements remain selected.

The artifact digest is GitHub metadata, not independently recomputed; archive
retention is 14 days. Static checks and evidence-helper tests are separate from
Lean theorem checking. No local Lean/lake or Python model-checker experiment
supplies the proof evidence for this block.

## Continuation

1. Extract attractor strategies/ranks and prove the required reachability or
   winning transport properties for play semantics. The checked equality here
   is with the independently defined least controllable-predecessor fixed point.
2. Implement priority grouping, seed selection and weak-game phase scheduling,
   proving the eventual-priority winning classification and the initial-state
   Boolean. The present call starts with a fresh queue; repeating full allocation
   per priority is not a proved linear global solver. A persistent variant or
   other aggregate argument must establish the active-graph/winner invariant
   and account for all vertex, edge, seed and priority work together.
   A candidate persistent design starts each phase with an exhausted global
   queue, takes active vertices to be the complement of earlier marks, and
   interprets residual counters as edges to still-active targets. Newly appended
   marks would represent the relative attractor for that phase. This requires
   a new relative-attractor proof and a telescoping work bound; the fresh-call
   theorem in this checkpoint does not already establish either claim.
3. Compose compiler/input preparation, dense conversion, constructed game,
   predecessor/degree preparation, lookup and solving into a complete `O(L+NT)`
   execution; discharge backend primitive prices and remaining representation
   obligations. Preserve the distinction between monotone weak games with an
   eventual-priority objective and games defined by a priority ever visited.

Fixed-point attractor equality and the complete single-attractor call counter
are checked. Strategy extraction, weak winning decisions, total solver cost,
whole-execution cost and full written M1 remain open. The legacy efficient
origin flag remains false pending its original full/reduced-presentation
obligations. No release or manuscript revision is included.
