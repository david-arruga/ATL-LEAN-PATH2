# PATH2 mixed-radix profiles and transition rows — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `2c6680ec555c0edc762cf9093a13c21f6edadb66`.
- Lean-checked source: `ed6d79439c86b8382b309b5d6916723fc4b4c6f9`.
- Source tree: `ece0bf877de14efc4e510752d0766ee9d7df52b4`.
- [Successful CI 36396054014](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36396054014), job `108842595600`.
- Artifact `path2-m1-l0-36396054014-1`, ID `10958645734`.
- GitHub-reported archive SHA-256: `6b4cbb6fca6ae5d084f46c4cba66f0540b273412c22374de7d30ec24250f8bb3`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.30; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**77 preceding proof modules are byte-identical** to the starting head. The
source delta adds three modules, their aggregate imports and **28 selected
reports**, retaining all 804 preceding selections. There are now **80 proof
modules and 832 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
The successful inspection logs were reparsed against the exact inventory,
accepting only `propext`, `Classical.choice`, and `Quot.sound`. The committed
[audit](evidence/move-profile-ci/audit.json) retains all selected reports and
source/run identifiers. This is a selected audit, not every dependency theorem.
No local Lean executable was available; compilation ran in GitHub Actions.
The artifact digest is metadata, not independently recomputed. Artifacts have
14-day retention; the committed audit persists beyond it.

## Completed component

`MixedRadix.Radices a` stores `a` explicit natural-number radices as nested
pairs, and `Profile r` stores one bounded digit per radix. The first agent's
digit is least significant: `encode(head,tail)=head+radix*encode(tail)`.
The recursion reads one pair at each step; it does not recompute suffix
products or evaluate a supplied profile function. Division and remainder
recover the digits. Zero agents have one empty profile. The generic layer
also permits a zero radix, in which case there are no profiles to query.
CGS positivity supplies the usual nonempty local move spaces.

`encodeTimed` and `decodeTimed` return the actual encoded index/materialized
tuple together with a source counter. The two inverse laws give a bijection
with `Fin(volume r)`. Mapping the decoder over `List.finRange` gives a
complete no-duplicate joint-profile list of exactly that length. Enumeration
is executable, but its generation cost is not certified in this block.

`JointProfile` connects this representation to agents ordered as `Fin a`.
Packing and unpacking the inherited zero-based functional codes are inverse.
Decoding a packed coalition/complement merge gives exactly the unchanged
`ACGFiniteMoves.combineCodes`. The radix product equals PATH1's
`jointMoveCount C s`, so the row has exactly one entry per full joint profile,
including profiles that happen to share a successor. These semantic adapters
are not assigned constant cost: materializing them from arbitrary callbacks
and loading concrete radix tuples remain obligations of the input layer.

`TransitionRow.Raw` contains an explicit successor list of this exact length.
Preparation computes the reservation size once using `volumeTimed`, retains
that returned size, and then reserves/fills the actual array. Its counter
includes computing the product, reserving cells and traversing/pushing the
list. A query calls `encodeTimed` on the concrete tuple and performs one
proved-valid array access. It has no fallback cell and does not read the raw
list. `Raw.read` is only the list-based semantic specification.

The `Represents` input contract relates every raw cell to `C.tau` under the
proved decoding. The prepared query agrees with `C.tau`, including on a
coalition/complement merge. `prepareQueryTimed_correct_cost` proves value
and exact cost for the same prepare-and-query execution, with a unit-price
specialization. The semantic contract and shape proofs erase; there is no
malformed-input validator here.

## Counters and scope

Let `a` be the agent count and `D=volume r=jointMoveCount C s` for the one
state row. Arithmetic prices are explicit (`multiply`, `add`, `divide`,
`modulo`); array prices retain `reserveCell`, `push`, `read`. Fixed summands
are source record/control units, not a verified compiler instruction count.

| Operation | Exact source counter | Unit prices |
| --- | --- | --- |
| Radix product | `1+(multiply+3)*a` | `1+4*a` |
| Tuple encoding | `1+(multiply+add+4)*a` | `1+6*a` |
| Tuple decoding | `1+(divide+modulo+4)*a` | `1+6*a` |
| Row preparation, including product | `4+(multiply+3)*a+(reserveCell+push+3)*D` | `4+4*a+5*D` |
| Query on prepared row | `3+(multiply+add+4)*a+read` | `4+6*a` |
| Prepare and query, same returned array | Sum of previous two counters plus `1` | `9+10*a+5*D` |

These bounds concern already concrete radix/digit tuples and an explicit
row. They do not hide the agent factor in a constant. They are source
counter theorems under abstract primitive prices, not native runtime or
bit-complexity certificates. The old dense-label decision and its
`807+5*n*k+52111*N*T` bound are unchanged: that entry still consumes its
supplied transition callback, and this row layer has not replaced it yet.

## Next step and remaining obligations

Build an explicit, prepared directory of all state rows and local move counts,
with direct state access and an aggregate preparation bound. Then supply
concrete coalition masks and coalition/complement move listings, prove their
complete no-duplicate enumeration and count their actual construction and
access. Packing/merging must consume concrete data with accounted access,
not arbitrary unpriced semantic functions. Reuse the new profile bijection
and row queries; do not redo the solver or alter the generic old statements.

Only after those layers are connected to the actual `InputDecision` consumer
can the full input-size term and primitive transition/move prices be closed.
Parsing, external-name/dense-agent conversion, validation and backend
array/word realization remain separate. Runtime strategy extraction and
manuscript reconciliation remain open. The written `2^a*T` coalition-size
calculation in INPUT_REPRESENTATION.md is still not a checked enumerator cost.

`m1_complete`, `whole_execution_cost_certificate` and
`efficient_origin_construction_cost_checked` remain false. Continue in
`development/m1-verification`; PATH1, both main branches and manuscript v0.02
stay fixed, and PR #1 stays draft/unmerged. No Python algorithm was changed
or certified; the 12 helper tests only check evidence tooling.

## Compilation history

- `765c890e098957c99f99fdf7ae16cf52140d9a69`, CI `36394227127`: failure. Remove automatically generalized dependent parameters; explicitly reduce zero-arity base types; close pair reconstruction by extensionality and correct multiline tactic indentation. Proof-only repairs, with no statement or counter changes.
- `bcd7b7b57250fcf08fd29d147ea7e19cc650fe6d`, CI `36395186520`: failure. MixedRadix compiled. Replace rewriting under a semireducible dependent tuple type by direct product extensionality in pack_unpack. No statement, algorithm, hypothesis or counter changes.
- `ed6d79439c86b8382b309b5d6916723fc4b4c6f9`, CI `36396054014`: success. All 80 proof modules compile and all 832 selected reports pass the unchanged allowed-axiom gate. All 77 earlier modules and 804 earlier selections are retained.
