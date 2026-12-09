# PATH2 concrete-mask support preparation — 29 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`; branch `development/m1-verification`.
- Starting checked documentation head: `dcbc700d22ccaf9571406f514033b9c0a7665aa0`.
- Previous checked checkpoint: 0.0.37, source `23dc91cc10dce5679e46d4c5b37f388bb241f473`.
- Lean-checked source: `46229daac43234021bb17b7aa2a84e682f155ede`; tree `88a2fa944a00d6a60171367c0a83548688b11753`.
- [Successful CI 36558566739](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36558566739), attempt 1, job `109373594421`.
- Artifact `path2-m1-l0-36558566739-1`, ID `11028617631`.
- GitHub-reported SHA-256: `8040c60b25869d141c4f33f29724eb87413e225d55d934f8e66c71a566f8ea6f` (not independently recomputed).
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; dependency pins, verifier and workflow unchanged.

All 106 proof modules compile; both `lake build Path2` and
`lake env lean Lean/Verification/M1.lean` exit zero. The unchanged verifier
accepts all 1154 selected reports, including 30 new declarations (5 MaskAtom,
16 ListSupports, 9 MaskSupports). All 1124 preceding reports and 103 preceding
proof modules are preserved unchanged. The allowed dependencies remain
`propext`, `Classical.choice` and `Quot.sound`. This is a selected inspection,
not a census of all dependency-closure declarations. Lean ran in GitHub Actions;
no local Lean verification is claimed.

The committed [audit](evidence/mask-supports-ci/audit.json) retains every selected
report and the exact successful source/run metadata beyond artifact retention.
The following documentation-only commit records checkpoint 0.0.38; manuscript
v0.02 is unchanged. The earlier pending document is historical.

## Checked component scope

`MaskAtom` compares state indices, Boolean polarity, constructor tags and actual
concrete mask keys. The erasure to functional coalition atoms is injective and
the timed comparison returns true exactly when those erased atoms agree.
Functional coalition equality is not executed by this comparison.

`ListSupports` represents each support as a raw atom list. Actual timed equality
callbacks feed membership, subset and minimality scans. The ordered pruning
filter includes every callback's returned charge. Proof-only finite-set erasure
agrees with the inherited pruning semantics and preserves outer list order and
multiplicity, including equivalent candidate supports.

`MaskSupports.supportsTimed` reads the indexed concrete Program through the
existing counted schema emitter, generates its actual raw candidates and prunes
that actual list with `MaskAtom.equalTimed`. Reference resolution, the supplied
counted label reader and all support/candidate list appends are included.
Conjunction computes each child list once and shares it during the cross-product.
The erased result equals the exact inherited `programSupportList` for the erased
Program and the label reader's actual Boolean outputs.

At most two candidates and two atoms per raw support are produced by each
emitted node. Pruning preserves these bounds. Internal atom duplicates are
intentional and disappear only in proof erasure. No executable Finset union,
subset test or function equality is substituted for the counted concrete scans.

Let `a` be the number of agents, `c.read` the indexed array read price, `k` a
uniform bound on the actual label callback, and `m` the mixed-radix price record.
Set `E = 12 + 2*(m.multiply+m.add+4)*a + equal`.

| Actual computation | Source counter bound |
| --- | --- |
| Concrete atom equality | `E` |
| Membership in raw support `ys` | `1+(E+3)*length(ys)` |
| Subset of `xs` in `ys` | `1+(4+(E+3)*length(ys))*length(xs)` |
| Subset when both raw lengths are at most two | `21+4*E` |
| Prune at most two candidates of raw length at most two | `199+32*E` |
| Generate candidates of one emitted node | `60+k` |
| Indexed schema, candidate generation and pruning together | `c.read+280+5*a+k+32*E` |

`supportsTimed_correct_cost` proves exact ordered erasure, both raw-list shape
bounds and the counter bound for the same returned computation. Under unit
array/key primitive prices the last bound simplifies to `697+389*a+k`.
Agent-dependent factors are constant only under the fixed-agent contract.
This is the inherited unit Nat/record source model with explicit array/key
prices, not a native, bit-complexity, heap or whole-input runtime certificate.

## Remaining integration

Bridge these raw supports into canonical atom and choice construction, including
the required actual local deduplication and ordering. Raw internal atom lists
must not be silently treated as the reference's unique atom enumeration. Retain
concrete tuple choices through vertex numbering, install the prepared concrete
response consumers in edge generation, and compose the counters for that full
execution. The existing supplied-callback `InputDecision` theorem is unchanged.

The next local bridge is precisely `OriginCanonical.supports` and
`OriginCanonical.atoms`, as used by `CanonicalConstruction.stateBlockTimed` and
`supportBlockTimed`. The reference first deduplicates the ordered support list.
For each support it filters the full ordered schema atom list by membership,
then applies `LocalUnique.unique`. Preserve that sequence and its first-occurrence
convention with actual timed concrete support equality, filtering and atom
equality. Do not use the raw support's internal atom order as the canonical
reference. The existing `MaskEmission.atomsTimed` supplies the necessary ordered
concrete schema atoms, with at most five entries; this checkpoint supplies the
at-most-two-support list. Then feed the retained concrete atoms directly to
`ConcreteChoices.choiceTimed`, preserving concrete masks/tuples in the output.

Full concrete constructor/decision installation, external input parsing and
validation, dense identifier preparation and backend primitive realization remain
open. The complete `O(L+N*T)` execution certificate and M1 completion are not
claimed. Runtime strategy extraction, Python reconciliation and manuscript v0.02
are separate work. PATH1, both main branches, dependency pins and the verification
workflow/gates remain unchanged.

## Compilation history

- Source `137db7ee584f5b219846168c0f35fd13496a439e`, CI `36553354430`, attempt 1: Lean compilation failed in ListSupports and MaskAtom. Normalize subset arithmetic, separate finite-set membership from Boolean reflection, supply explicit map/filter arguments and apply atom erasure injectivity to the actual hypothesis. Runtime definitions, counters and public statements preserved.
- Source `3364dc832bc007942727168460dac3a6c88454f6`, CI `36555433849`, attempt 1: MaskAtom compiled; one ListSupports decision-reflection proof failed. Use decide_eq_true_eq as a proposition equality by rewriting the equivalence goal. No runtime or statement change.
- Source `52add5e158deca4a3b6c2947e7a46c22b8d7b8ba`, CI `36557423500`, attempt 1: MaskAtom and ListSupports compiled; one MaskSupports shape proof failed. Transport the candidate shape hypothesis to the actual indexed schema, preserving both conjuncts of the output invariant. No runtime definition, bound or statement change.
- Source `46229daac43234021bb17b7aa2a84e682f155ede`, CI `36558566739`, attempt 1: Success: all 106 proof modules compile; both Lean commands exit zero; all 1154 selected reports accepted. All 103 preceding modules, 1124 preceding reports, 30 new public statements and runtime definitions preserved.

## Active-session workflow

The user restored continuous supervision on 29 September at 12:42 Europe/Madrid.
Monitor compilation at reasonable intervals, inspect failures and correct them
autonomously during the active session. This supersedes the earlier stop-after-
one-run instruction. Do not launch concurrent redundant workflows. PR #1 remains
draft, open and unmerged.
