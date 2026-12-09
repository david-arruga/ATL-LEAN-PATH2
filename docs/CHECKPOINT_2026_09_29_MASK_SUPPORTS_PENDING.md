# Concrete mask supports — historical pending record

This historical pending record is superseded by checked [checkpoint 0.0.38](CHECKPOINT_2026_09_29_MASK_SUPPORTS.md).
The pending states and failures below describe earlier attempts.

## Reproducible baseline

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Base documentation commit: `dcbc700d22ccaf9571406f514033b9c0a7665aa0`.
- Base tree: `fc7243abfafed7596103fd1518e9ab7b3cb19ece`.
- Last checked checkpoint: 0.0.37, source `23dc91cc10dce5679e46d4c5b37f388bb241f473`.
- Last successful CI: [36548873077](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36548873077).
- Last checked inventory: 103 proof modules, 1124 selected declarations.
- Candidate inventory: 106 proof modules, 1154 selected declarations, including
  30 new selections (5 MaskAtom, 16 ListSupports, 9 MaskSupports).
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main baseline: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Toolchain, mathlib and transitive dependency pins, verifier and workflow unchanged.

The first candidate source was `137db7ee584f5b219846168c0f35fd13496a439e`,
tree `0529e3ee8665df1895564278ee675035a8d97e6f`.
[CI 36553354430](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36553354430)
completed with **Lean compilation failure** (job `109356559687`). Access,
dependency setup, static checks and evidence-helper tests succeeded.

A proof-only correction is prepared on documentation head
`dc7de4c16d65b3859ce709cfb7bb00ecbeb53f40`. It explicitly applies the mask atom
injectivity theorem, normalizes the subset bound with a ring equality, separates
finite-set membership from Boolean decision reflection, and supplies the explicit
map/filter functions. No algorithm, counter, public statement, selected inventory,
previous proof module or verification gate changes. `MaskSupports` was blocked by
its failed dependencies and still awaits its first compilation.

The first correction, source `3364dc832bc007942727168460dac3a6c88454f6`,
[CI 36555433849](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36555433849),
compiled `MaskAtom` and left one `ListSupports` error: `decide_eq_true_eq` is
an equality of propositions and must be used by rewriting the equivalence goal.
The present correction changes only that proof step. `MaskSupports` remains
blocked until `ListSupports` builds. Its algorithm and all proposed claims remain
unchanged and unverified.

On 29 September at 12:42 Europe/Madrid the user explicitly restored continuous
supervision: monitor compilation during the active session, inspect failures,
correct them and rerun without requiring another user message. This supersedes
the earlier one-run-and-stop cadence. No concurrent redundant runs are launched.
Package version and checked fields still describe 0.0.37. The preceding audit
and checkpoint remain unchanged. No new result is marked Lean checked.

## Candidate implementation

`MaskAtom` compares actual state indices and polarity and actual direct mask
keys. It states correctness of concrete atom equality, injectivity of proof
erasure and a source counter bound. No functional coalition equality is called
by the executable comparison.

`ListSupports` stores raw supports as lists. Actual equality callbacks feed
exhaustive membership scans, subset scans, minimality tests and the ordered
filter. Each callback's actual returned charge is included. Proof-only finite
set erasure gives the existing subset and pruning semantics. Filtering preserves
outer candidate order and multiplicity, including equivalent candidates.

`MaskSupports` reads the actual indexed concrete schema through `MaskEmission`,
then generates candidates recursively. It resolves actual references and runs
the supplied counted label reader. Conjunction computes both children once,
shares their lists, and crosses them with counted list appends. Disjunction
uses a counted outer append. It then prunes the actual returned candidates with
`MaskAtom.equalTimed`. The stated erasure equals the exact inherited
`programSupportList` of the erased Program and actual reader's Boolean values.

Internal atom duplicates are permitted and disappear only in proof erasure;
the runtime does not build Finsets. Candidate shape theorems bound the actual
outer list and every actual raw support by two. They do not assert a no-duplicate
atom-list order. Later canonical atom/choice construction must implement and
charge its own required deduplication/order bridge.

## Proposed counters — pending compilation

Let `a` be agent count, `c.read` the indexed array read price, `k` a uniform
bound on the actual label callback, and `m` the mixed-radix price record.
Define `E = 12 + 2*(m.multiply+m.add+4)*a + equal`.

| Actual operation | Stated bound |
| --- | --- |
| Concrete atom comparison | `E` |
| Membership in a raw support `ys` | `1+(E+3)*length(ys)` |
| Subset of raw support `xs` in `ys` | `1+(4+(E+3)*length(ys))*length(xs)` |
| Subset when both lengths are at most two | `21+4*E` |
| Pruning at most two candidates, each length at most two | `199+32*E` |
| Candidate generation from an emitted node | `60+k` |
| Indexed schema, candidate generation and pruning together | `c.read+280+5*a+k+32*E` |

The final theorem states exact erasure, both raw-list shape bounds and the
counter bound for the same returned computation. This source model retains
unit Nat/record operations and explicit array/key prices. It does not certify
bit complexity, native runtime, heap allocation or complete input processing.

## Validation and continuation

All 103 preceding proof modules must remain byte-identical. Only three modules,
aggregate imports, the selected inspection inventory and pending documentation
are added/updated. The unchanged local static gate checks pins, forbidden tokens
and exact selected-report coverage; it does not compile or verify Lean.

The local static gate passed with 1154 selected declarations. All 103 preceding
proof modules were compared by Git blob SHA-1 against the base tree and are
unchanged. No other code, workflow, verifier or dependency file differs.

Monitor the current CI during the active session at reasonable intervals.
If Lean fails, read its concrete errors, prepare a correction batch and run it
again without waiting for another user message. Report meaningful progress.
If it succeeds, inspect both Lean commands and every selected axiom report,
compare the preceding 1124 reports and 103 modules, then retain the new audit
and promote the checkpoint. The only permitted selected dependencies remain
`propext`, `Classical.choice` and `Quot.sound`.

After successful verification, bridge concrete supports into canonical atom
and choice construction with the required local deduplication, preserve concrete
tuple choices through vertex numbering, and use prepared response consumers in
edge generation. Complete constructor/decision installation and its aggregate
counter remain open. Neither the full `O(L+N*T)` certificate nor M1 completion
is claimed. PATH1, both main branches, inherited decision proofs, manuscript
v0.02 and Python checker remain unchanged. PR #1 stays draft and unmerged.

## Compilation history

- Source `137db7ee584f5b219846168c0f35fd13496a439e`, CI `36553354430`,
  attempt 1: `ListSupports.subsetTimed_bound` needs arithmetic normalization;
  `ListSupports.pruneTimed_erasure` needs explicit decision reflection and
  map/filter instantiation; `MaskAtom.equalTimed_erasure` needs explicit application
  of injectivity. The 103 preceding modules compiled; the third new module was
  blocked. This attempt did not reach the selected-report inspection command.
- Corrected source `3364dc832bc007942727168460dac3a6c88454f6`, CI `36555433849`,
  attempt 1: Lean compilation failure. MaskAtom now builds. The remaining
  ListSupports error is decision reflection using a proposition equality where
  an equivalence is expected. The next proof-only correction uses rewriting.

- Source `52add5e158deca4a3b6c2947e7a46c22b8d7b8ba`, CI `36557423500`,
  attempt 1: MaskAtom and ListSupports compile. MaskSupports has one shape-proof
  mismatch: rewriting the conjunction goal exposed only one occurrence of the
  schema. Transport the candidate shape hypothesis to the indexed schema instead.
  The correction changes only that proof step; all algorithms, public statements
  and counters remain unchanged. Continue autonomous active-session supervision.

## Subsequent resolution

This historical candidate was corrected and superseded by checked
[checkpoint 0.0.38](CHECKPOINT_2026_09_29_MASK_SUPPORTS.md), source `46229daac43234021bb17b7aa2a84e682f155ede`, [CI 36558566739](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36558566739).
The earlier failures and pending states above are retained as history.
