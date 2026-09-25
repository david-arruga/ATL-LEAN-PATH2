# PATH2 positional attractor strategies — 25 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `9f6295ecb97d079ada63487c6ef6764ae0ee00f7`.
- Lean-checked source: `6c18cd1cbf8e6666ee6bac7c928e2fa5771fdc89`.
- Source tree: `ee5246ebd7074b2d8febaccd1b6f284615775c6f`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI 36116674670](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36116674670), job `108012288762`.
- Artifact `path2-m1-l0-36116674670-1`, ID `10855128638`.
- GitHub-reported archive SHA-256: `fb8d307119a110af40f3ff08a15a84730b74deea618b41d2e4a5590fc44e7aa4`.
- Package checkpoint 0.0.21; manuscript v0.02 unchanged.

The final documentation-only commit preserves this checked source. PR #1 is
open, draft and unmerged. All 47 preceding proof modules and all executable
queue/counter definitions are unchanged. Three new modules and the aggregate
and inspection inventories are the only source changes.

## Positional semantics of the computed attractor

The new proof modules are `AttractorRanks` (9 theorems),
`AttractorStrategies` (12) and `OriginAttractorStrategies` (8).
All 29 new theorems join the unchanged preceding 548 selected declarations.
There are 50 proof modules. Earlier executable definitions and proof modules
are unchanged.

`Layer 0` is the seed predicate, and `Layer (k+1)` is seeds union the chosen
player's controllable predecessor of `Layer k`. Layers are monotone and lie
inside the least fixed point. A finite complete vertex list gives a common
finite layer for every finite family of successors. This proves that the
independently defined least fixed point is exactly the union of finite layers.
No finite-branching inference is made for an infinite arena.

The least layer number supplies a natural rank. At a nonseed vertex in the
attractor, the selected player has an edge to a strictly smaller rank; at a
vertex of the other player, every edge goes to a strictly smaller rank.
One legal positional strategy works simultaneously for all vertices in the
attractor. Every valid play following it reaches a seed in at most the initial
rank, staying in the attractor until that visit. No claim that this rank is
bounded by V, and no runtime evaluation of ranks, is needed for this result.

Outside the attractor, every selected-player move stays outside, and the
opponent has a move staying outside. The complement is a total subarena.
One legal positional opponent strategy keeps every play that starts outside
outside forever, hence avoids all seeds. Pairing this strategy with any
proposed forcing strategy proves the converse. Thus `Region` holds exactly
when a legal positional strategy forces eventual visitation of a supplied
seed against every valid consistent play.

`OriginAttractorStrategies.mark_iff_forces` composes that characterization
with the existing actual queue result: its constant-price array mark query
is true exactly for positional reachability in the constructed arena.
`mark_accept_iff` and `mark_reject_iff` state this using PATH1's existing
`validMemorylessStrategy`, `playConsistentAcc` and `playConsistentRej`.
The constructed arena supplies totality, its finite index type supplies the
complete vertex list, and the actual metadata supplies the owner partition.
Uniform reachability, uniform opponent avoidance, and totality of the
unmarked induced subarena are also checked on that actual constructor bundle.

These are logical strategy witnesses; finite layers, minimum ranks, classical
choice and paired plays are proof-only. The Boolean solver does not receive
a strategy or a rank oracle and does not execute these witnesses. Runtime
strategy extraction and its cost are not claimed. All executable counters
remain unchanged: the complete single call is bounded by
`17+16*V+27*M+14*S`, or `157+13352*N*T+14*S` on the compiled game, under the
previous explicit unit-price convention. This is still reachability to
supplied seeds, not the eventual-priority weak winning decision.

## Remaining obligations

Implement relative attractors over the remaining active subarena, priority
grouping/seed selection, and weak-game phase scheduling. Prove strategy
composition for the eventual-priority objective, the returned winning
classification, and the initial-state Boolean. The rank argument here closes
finite attractor reachability; it does not by itself solve the weak game.

For global linearity, establish an invariant across changes of player/priority
and a total accounting for all vertex, predecessor, seed and bucket work.
The existing fresh-queue call cannot simply be repeated per priority and
called globally linear. A persistent queue with residual counters is the
candidate continuation; its relative semantics and telescoping cost remain
unproved. The currently checked complement-subarena fact is one prerequisite,
not an implementation of those phases.

Compiler/input preparation, dense conversion, backend primitive prices,
the complete `O(L+NT)` execution, full written M1 and reduced-manuscript
reconciliation remain open. Manuscript v0.02 is unchanged.


## Verification and corrections

- `deb9c6067b46ccdae70401e6f36f9e0196be2471` / CI `36115143878`: Lean compilation failed in finite-layer proof elaboration. Use the local recursive function signature before section-variable generalization; separate nested tactic blocks explicitly. Apply the same recursive-signature correction to the proof-only paired play. No theorem statements or existing runtime routines changed.
- `dc2e8987fbebbc09d187b5cc290276f67e3992a1` / CI `36115887261`: Finite-rank module compiled; one arithmetic proof failed in bounded play reachability. State the next-position rank inequality with rho 1 explicitly before invoking omega, aligning it with the tail-play bound. All remaining generic strategy proofs elaborate; theorem statements and runtime routines are unchanged.
- `6c18cd1cbf8e6666ee6bac7c928e2fa5771fdc89` / CI `36116674670`: success. All 50 proof modules build and all 577 selected declarations pass the axiom audit, including all 29 new theorems.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
All **577 selected declarations**, including all **29 new theorems**, pass the
axiom inspection with only `propext`, `Classical.choice` and `Quot.sound` allowed.
The [retained audit](evidence/strategies-ci/audit.json) reparses the successful
CI inspection against the exact expected names. There are no proof holes,
new axioms, removed earlier selections, or weakened previous conclusions.
CI also checks the actual dependency revisions and unchanged PATH1 manifest.

The artifact digest is GitHub metadata, not an independently recomputed hash;
archive retention is 14 days. Static helper results do not constitute Lean
verification. The rank is logical and finite, with no checked numerical V
bound or executable rank/strategy production claimed in this checkpoint.

## Continuation

Start from the checked total complement and build a relative-attractor
invariant for a persistent marked queue. At each phase boundary the queue
should be exhausted, prior marks should identify removed vertices, and
remaining counters should count outgoing occurrences to still-active targets.
Prove the newly marked suffix equals the current player's relative attractor.
Changing players requires a relative version of the processed-successor
invariant; the old absolute `Settled` condition cannot simply be reused.

Then establish a telescoping bound across phases, priority buckets and seed
selection, and compose strategies for the eventual-priority objective. Every
vertex/edge occurrence must be charged across the whole execution. The present
reachability result proves neither that scheduling nor its global cost.
