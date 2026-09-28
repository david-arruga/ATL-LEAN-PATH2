# PATH2 global transition directory — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `3ea10f21ce6c4f00e83cc521ac18dcdfeda3b3fb`.
- Lean-checked source: `d5c8192f6341a8978208c00a14c78ed73471aa59`.
- Source tree: `2b201f48e97bbda0093ab4c96e39fdf401eac7be`.
- [Successful CI 36399915575](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36399915575), job `108855068258`.
- Artifact `path2-m1-l0-36399915575-1`, ID `10959714363`.
- GitHub-reported archive SHA-256: `b6125455eeefd5c221d47dcc129b000eb63b83522452fcd7432250b5d43c45c5`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.31; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**80 preceding proof modules are byte-identical** to the starting head. The
source delta adds two modules, their imports and **30 selected reports**,
retaining all 832 preceding selections. There are now **82 proof modules and
862 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
The successful inspection logs were reparsed against the exact inventory,
accepting only `propext`, `Classical.choice`, and `Quot.sound`. The committed
[audit](evidence/transition-directory-ci/audit.json) retains all selected reports
and source/run identifiers. This is a selected audit, not every dependency theorem.
No local Lean executable was available; compilation ran in GitHub Actions.
The artifact digest is metadata, not independently recomputed. Artifacts have
14-day retention; the committed audit persists beyond it.

## Completed component

`TransitionDirectory.Raw X a n` is an explicit list of exactly `n` rows, in
state order `0,...,n-1`. Each row contains an `a`-coordinate radix tuple and a
successor list of exactly its product length. For the CGS specialization the
successors are already `Fin n`. The shape/count certificates are admissible
input contracts, not a parser or runtime validator. No external identifier
conversion is hidden in this input definition.

Preparation reserves the descriptor array once. It traverses the raw row list
once, uses the existing `TransitionRow.prepareTimed` for every row, and pushes
a descriptor containing that row's concrete radix tuple and actual successor
array. The aggregate counter includes the per-row radix products, both levels
of array reservation, successor pushes, descriptor pushes and source wrappers.
It does not sum or recompute semantic cardinalities at runtime.

A prepared table's invariant preserves the entire ordered list of row
snapshots. In particular it preserves every radix and every successor, including
repeated successor values and their positions. The snapshot is a proof-only
view used in the invariant. It is not called by the query implementation and
does not reconstruct raw lists during execution.

A query fetches one descriptor by the dense state index. It uses that actual
returned descriptor's radix tuple to encode the supplied concrete joint profile,
then reads that descriptor's actual successor array. The two array accesses
are counted. Dependent-type casts reconcile stored/input profile types in
proofs and erase at runtime. The raw list lookup `Raw.row` appears in types and
specifications only after preparation. There is no fallback row or successor.
`prepareQueryTimed` prepares once and queries that very returned table.

`TransitionDirectoryCGS.Represents` relates the explicit row shapes and cells
to an unchanged `CGS P (Fin a) (Fin n)`. The CGS-facing query returns exactly
`C.tau` of the decoded profile, also for coalition/complement combinations.
The latter is a semantic theorem: the separate cost of forming a tuple with
`JointProfile.combine` is not included in the query's counter.

The total raw cell mass equals `moveVolume C E` for every supplied complete,
duplicate-free `Listing C`, regardless of its state order. This proof uses
state-list permutation and the previously checked equality between a radix
product and `jointMoveCount`. Positive CGS move counts also imply `n<=T`.
No cost for constructing the supplied `Listing` is claimed by these equalities.

## Counters and scope

Let `a` be the agent count, `n` the dense state count and `T` the total number
of supplied successor cells. Under `Represents`, `T=moveVolume C E` exactly.
Write `A=(multiply+3)`, `B=(reserveCell+push+3)` and
`K=(multiply+add+4)` for the existing explicit primitive prices.

| Operation | Exact source counter or bound | Unit prices |
| --- | --- | --- |
| Complete directory preparation | `3+(reserveCell+push+8+A*a)*n+B*T` | `3+(10+4*a)*n+5*T` |
| Descriptor lookup | `read+2` | `3` |
| Directory profile query, including lookup | `6+K*a+2*read` | `8+6*a` |
| CGS-facing query, including its wrapper | `7+K*a+2*read` | `9+6*a` |
| Prepare and directory query, same result | Sum of preparation and directory query plus `1` | `12+(10+4*a)*n+5*T+6*a` |
| Prepare and CGS-facing query, same result | Sum of preparation and CGS query plus `1` | `13+(10+4*a)*n+5*T+6*a` |
| CGS preparation using `n<=T` | Unit bound | `3+(15+4*a)*T` |
| Prepare and CGS query using `n<=T` | Unit bound with same-result correctness | `13+(15+4*a)*T+6*a` |

The two preparation/query functions return actual computed results and counters;
their correctness and cost statements refer to the same returned pair. Agent
count is retained explicitly. Fixed `a` makes the preparation bound linear in
`T` and each query bounded independently of the state count and row lengths.
The arithmetic/array prices are still abstract source prices, not certified
native time, allocation behavior or bit complexity.

These are transition-input component results. `InputDecision` and
`LabelInputDecision` are unchanged; their existing transition callback has not
yet been replaced with the prepared directory. The previous dense-label
`807+5*n*k+52111*N*T` bound retains its original scope and supplied interfaces.
The complete encoded input size `L` and the final `O(L+NT)` execution theorem
remain open.

## Next step and remaining obligations

Implement explicit finite coalition masks and complete no-duplicate coalition
move lists from the concrete radix tuples. Charge their enumeration, storage
and access, retaining any `a` or `2^a` factors until the fixed-agent contract is
applied. The existing joint-profile enumeration is executable but has no
checked construction counter. Functional packing/unpacking/combination are
semantic adapters so far; their use at a runtime boundary must be counted.

Then connect the actual prepared directory, coalition data and labels to the
actual `InputDecision` consumer and install justified move/transition prices.
Reuse the checked directory and solver; avoid charging unrelated preparation
while retaining an arbitrary unpriced runtime callback. The directory has an
explicit dense state order, but generating the full inherited `Listing` contract
and translating external names remain separate obligations.

Parsing/validation, backend array/word realization, runtime strategy extraction
and manuscript reconciliation remain open. The written `2^a*T` coalition-size
calculation is still not a checked enumerator counter. No Python algorithm or
academic manuscript was modified in this block; the 12 tests exercise evidence
tooling only. `m1_complete`, `whole_execution_cost_certificate`,
`efficient_origin_construction_cost_checked` and
`transition_input_pipeline_integrated` remain false.

Continue on `development/m1-verification`. PATH1, both main branches and
manuscript v0.02 stay fixed; PR #1 stays draft/unmerged.

## Compilation history

- `a1e1fdfdee854b75292f941b6d5103f19d26b31c`, CI `36398035011`: failure. Expose the descriptor/input shape equality at its exact type before forming the erased profile cast, and use direct equality transitivity for the query value proof. This repairs dependent elaboration and cost rewriting without changing statements, algorithms, hypotheses or counters.
- `8d93ef3d8c15b46baa04d7eaea39a58f9cf03632`, CI `36398995922`: failure. TransitionDirectory compiled. Normalize the unit-price record in both the preparation-bound hypothesis and final goal before omega. Only the final numeric proof is adjusted; all statements, algorithms and counters are unchanged.
- `d5c8192f6341a8978208c00a14c78ed73471aa59`, CI `36399915575`: success. All 82 proof modules build and all 862 selected declarations pass the unchanged allowed-axiom gate. The 80 previous modules, 832 earlier selections and all 30 new theorem statements are retained.
