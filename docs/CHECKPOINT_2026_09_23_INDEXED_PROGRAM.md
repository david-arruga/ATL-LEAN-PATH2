# PATH2 indexed program and support-query checkpoint — 23 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Development branch: `development/m1-verification`.
- Starting head: `9462f2229fceb36c6838ea77611484e62f35c4a3`.
- Lean-checked source: `ddb4621f5c9d74035a6506c1adeddef64612609c`.
- Source tree: `d4815b07306c8ea4ebd9db5428b781ffd3aaefa3`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1, unchanged dependency lock and workflow gates.
- [Successful CI run 35880660191](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35880660191), job `107247945814`, attempt 1.
- Artifact: `path2-m1-l0-35880660191-1`, ID `10761146596`.
- GitHub-reported archive SHA-256: `765048d8fee20e5e3668f650a51d2c951e3ace19499ee2877a48bded889f1131`.
- Package checkpoint 0.0.9; manuscript unchanged at v0.02.

The subsequent documentation-only commit changes README, VERSION and docs/,
not the checked Lean source. Documentation-only pushes are excluded by the
existing workflow. Earlier checkpoints remain historical.

## Concrete result

The original Program stores nodes newest first. Its reference `lookupRow`
traverses that list, and even PATH1's counted countdown lookup retained a
linear store-size term per query. PATH2 now prepares an array once, preserving
the compiler's allocation identifiers. The recursive builder visits each
source row once and pushes it after the older rows; it never executes a list
length, append, reversal or reference lookup. It reserves `Store.next` capacity
at its base case. Logical sizes are proved to fit that capacity; this does
not assert a theorem about the backend allocator's internal capacity.

`Table p` carries erased size and lookup proofs. Its constructor discharges
them from the actual source rows. Valid reads use the existing bounded index;
no default node or unproved index assumption is introduced. `base_eq`,
`node_eq`, `schema_eq` and `accepting_eq` establish exact correspondence with
PATH1's Program, including both signs.

`IndexedSupports.supportTimed` reuses the actual emission, evaluation,
candidate generation and pruning from PATH1. Only the node access changes.
The returned list equals `programSupportList`, preserving ordering and
duplicates, and its membership matches the original semantic supports.
Its checked budget is independent of `p.store.next` when the explicitly
supplied primitive prices are fixed.

`prepareAndQueryTimed` prepares once and passes that table to every supplied
query. Both its value and cost theorems concern this same instrumented
computation. For `R = p.store.next`, `M = qs.length`, array prices `a` and
support prices `c`, its counter is at most

```
4 + (a.reserveCell+a.push+3)*R + (K(a,c)+3)*M,
K(a,c) = 103+a.read+c.flip+5*c.letter+5*c.resolve+2*c.union+8*c.subset.
```

For compiled input, Lean proves the same bound with `R` replaced by `2*N`.
Setting all primitive prices to one gives `4+10*N+128*M` by arithmetic
substitution. This is a counter bound in the stated abstract operation model.
It does not prove constant machine cost for array reserve/push/read, coalition
complement, letter/resolve callbacks or Finset union/subset. Compilation of
the supplied Program and preparation of query lists/CGS data are outside this
entry point. The compiled-input specialization does not add compilation cost.

## Verification

Source `2af8f8d1fcc35a6d7a73330035e27e2b07cdd803` failed CI run `35879846904` on two proof-script issues in `IndexedProgram`: a multiline tactic was under-indented, and an `omega` step followed a simplification that had already closed its goal. The correction fixes tactic layout and removes the redundant step. No statement, algorithm, hypothesis, price, dependency or verification gate was changed.

`lake build Path2` and `lake env lean Lean/Verification/M1.lean` both exited 0.
The exact-name verifier accepted **164 selected declarations**, including all
**22 new theorems**, with dependencies restricted to `propext`,
`Classical.choice` and `Quot.sound`. The actual dependency revisions and the
unchanged PATH1 manifest were checked in that run. Decoded inspection logs
were read and re-parsed with `scripts/verify.py.parse_axioms`; the retained
[audit](evidence/indexed-program-ci/audit.json) records those reports and
provenance. The artifact digest is GitHub metadata, not an independently
recomputed ZIP hash; the uploaded artifact has 14-day retention.

Local static checks passed. CI's 12 evidence-helper tests are distinct from
theorem checking. No local Lean/lake, runtime benchmark or Python model-checker
experiment supplied proof evidence for this block.

## Exact continuation point

The existing `OriginEnumeration` remains the checked reference graph builder.
The new prepared-table/support path is available for refinement, but it has
not yet replaced that constructor or assigned direct graph vertex indices.
The next block should pass one prepared table through actual per-CGS-state
block generation, account for query generation, and implement direct vertex
addressing and successor rows with correspondence to `OriginArena.Edge`.
Avoid hiding whole-vertex-list scans or global deduplication in that step.

Preserve the earlier vertex/edge output bounds and semantic weak/ACG/ATL
equivalence. Then complete weak-solver correctness and cost, instantiate or
justify the primitive representation contract, and compose one complete
`O(L+NT)` execution. The full-construction and whole-execution cost flags
remain false. The full written M1 flag is unchanged pending its recorded
manuscript/code reconciliation; this does not reopen checked statements.

PATH1 and both main branches remain fixed; PR #1 remains open, draft and
unmerged. No manuscript revision or release is part of this checkpoint.
