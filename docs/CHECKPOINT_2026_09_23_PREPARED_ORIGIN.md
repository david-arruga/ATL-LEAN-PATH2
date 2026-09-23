# PATH2 prepared origin construction checkpoint — 23 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `3e308952bf30b9dd53f33bbd3d9a8292e8226a8c`.
- Lean-checked source: `61abd58b293735acd670beeee3818291a34a2955`.
- Source tree: `d8baaa054ffb8959805b0ee8236ed6866a8126a6`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1, unchanged dependency lock and CI gates.
- [Successful CI run 35884257336](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35884257336), job `107260234969`, attempt 1.
- Artifact: `path2-m1-l0-35884257336-1`, ID `10762352257`.
- GitHub-reported archive SHA-256: `fa05f52d19a926388659149de3711f5557a4aeb6eba33731725c43de0e89ae68`.
- Package checkpoint 0.0.10; manuscript unchanged at v0.02.

The following documentation-only commit changes README, VERSION and docs/;
the checked source identity above remains authoritative. Documentation-only
pushes are ignored by the existing workflow.

## Result and scope

`PreparedOrigin.verticesTimed` integrates the prepared Program table into the
actual full origin vertex enumeration. It prepares that table and the signed
state list once, and charges local support computation, schema atom extraction,
membership filtering, move access, list maps/concatenations and sink append.
Its output equals the reference list exactly, with ordering and duplicates
preserved. In contrast to the preceding batch-query entry, no preconstructed
query list is an input here.

The proof aggregates work using the joint-move count of each CGS state.
`OriginOccurrenceIndex.numberedVerticesTimed` then numbers all output positions
in one traversal. Five charged operations per position cover the list step,
identifier increment, payload pair, output cons and continuation. Its erasure
and position laws are proved, together with injective bounded addresses and
disjointness of successive intervals.

For fixed primitive prices, Lean checks a bound `24+K(c)*N*T` for this actual
construction-and-numbering counter. The budget and its components are given
in [RESULTS.md](RESULTS.md). Assigning unit prices to all listed primitives
gives `24+3623*N*T` by substitution. This is an abstract source-operation
counter. It does not establish backend array/allocator or bit-complexity
bounds, nor does it charge compilation or preparation of the supplied CGS
Listing/labels as part of this entry point.

The prepared successor definition also agrees exactly with the reference
successor lists, and its membership relation is the existing origin edge
relation. Its total row construction/indexing cost is NOT part of the new
counter theorem.

Identifiers denote list occurrences. Equal semantic vertices can occupy
different positions; no canonical inverse raw-vertex index map or indexed
edge destinations have yet been constructed. The list lookup in position
theorems is a proof specification, not an efficient runtime decoder.

## Verification and corrections

The first complete candidate, 8aa6e07ba94259c408c923010ca0b6eb8661485f, passed CI 35883291603 with all 204 reports. The follow-up source commit increased the explicit per-occurrence numbering charge from four to five, accounting separately for the list step, identifier increment, payload pair, output cons and continuation. Its derived bounds changed from a constant 22 and block increment 303 to 24 and 326. The final source was compiled and audited again. No theorem or hypothesis was removed and no dependency or CI gate changed.

`lake build Path2` and the selected inspection entry both exited 0. Exactly
**204 selected declarations**, including all **40 new theorems**, were
accepted with dependencies restricted to `propext`, `Classical.choice` and
`Quot.sound`. Actual dependency revisions and the unchanged PATH1 manifest
were checked in the same run. Decoded inspection logs were re-parsed with the
repository's exact-name verifier; [audit.json](evidence/prepared-origin-ci/audit.json)
retains those reports and provenance. The artifact hash is GitHub metadata,
not an independently recomputed archive hash; the full artifact has 14-day
retention. Local static checks and CI's 12 evidence-helper tests are separate
from Lean theorem checking. No local Lean/lake, benchmark or Python
model-checker experiment supplied proof evidence for this block.

## Exact continuation point

Proceed to directly addressed successor rows. The constructor must retain
enough local layout information to route state/support/atom/choice targets
without global list searches. Choose and prove local canonicalization, or
give an explicit game/strategy correspondence for duplicate occurrences.
Account for move/transition access and all row-generation work. Existing
semantic equivalence and output-size theorems remain the reference contracts.

Then complete weak-solver correctness and cost, justify the concrete primitive
representation contract, and compose the full `O(L+NT)` execution. Full graph
construction and whole-execution flags remain false; vertex construction and
occurrence numbering are now separately recorded as checked. Full written M1
is not reclassified here. PATH1 and both main branches remain fixed; PR #1
remains open, draft and unmerged. No manuscript revision or release is included.
