# PATH2 concrete coalition generation — 28 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting documentation head: `6f0826e0497445f3e7a65955f8bf601206f050b8`.
- Lean-checked source: `56cb425d25ac3fbaae07bfa305488e2a2f9db24e`.
- Source tree: `2ce7f3f4e5c4717dd985b3b8fcc6d2475089f817`.
- [Successful CI 36404452698](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36404452698), job `108869710366`.
- Artifact `path2-m1-l0-36404452698-1`, ID `10962076586`.
- GitHub-reported archive SHA-256: `3c59cd474ee0b45c253ae08f9d75695973567ec1421a7a5b1ce719dea915a0b5`.
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.
- Checkpoint 0.0.32; manuscript v0.02 unchanged.

The following documentation-only commit records this checked source. All
**82 preceding proof modules are byte-identical** to the starting head. The
source delta adds three modules, their imports and **50 selected reports**,
retaining all 862 preceding selections. There are now **85 proof modules and
912 selected declarations**.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit 0.
Successful inspection logs were reparsed against the exact selected inventory,
accepting only `propext`, `Classical.choice`, and `Quot.sound`. The committed
[audit](evidence/coalition-generation-ci/audit.json) preserves every selected
report and source/run identifiers. This is a selected audit, not every theorem
in the dependency closure. Compilation ran in GitHub Actions because no local
Lean executable was available. The artifact digest is metadata, not independently
recomputed; artifacts have 14-day retention, while the committed audit persists.

## Completed component

`MixedRadixEnumeration` adds a descending bounded-index loop. It computes each
profile with the actual `decodeTimed` result, then retains that profile in the
returned list. Its length, exact membership characterization, completeness and
absence of duplicates are checked. `enumerateTimed` computes the radix product
once and uses the actual returned product as the loop limit. There is no
supplied joint-profile listing and no post-generation deduplication. Enumeration
is descending in mixed-radix index, including the mask list; later indexed
storage must preserve this order or prove its chosen reindexing explicitly.

`CoalitionProfile.Mask a` is a concrete nested tuple of binary digits.
`binaryTimed` constructs and charges the radix-two tuple used to enumerate
these masks. The mask/function equivalence covers every inherited
`CoalitionCode (Fin a)` exactly once. A selected coordinate retains its move
radix; an unselected coordinate receives radix one. The latter has one possible
digit and therefore introduces no duplicate coalition representations.
`shapeTimed` builds this masked shape by traversing the actual radix/mask tuples.

`moveEquiv` and `cgsMoveEquiv` give an exact correspondence between each masked
profile and the unchanged `CoalitionMoveCode`. The semantic view of the
returned list is complete and duplicate-free, and its length equals
`coalitionMoveCount`. Empty coalitions, zero agents and arbitrary positive CGS
radices are included. Generic mixed-radix enumeration also permits zero radices;
the size/cost domination by the full joint volume explicitly requires positive
radices, proved from the CGS contract.

`CoalitionEnumeration.movesTimed` generates from the actual shape returned by
`shapeTimed`. `allTimed` constructs binary radices, generates the actual mask
list, and traverses that list once, storing each mask together with its actual
computed move list. The returned mask projection is exactly the generated mask
list. It has exactly `2^a` distinct entries, covers all masks, and every stored
move list is complete and duplicate-free. No list is recomputed by these
correctness statements. Type casts reconcile dependent shapes and erase at
runtime; the uninstrumented shape definitions are specification views.

## Counters and scope

Write `a` for agent count, `D` for the full joint radix product in one state,
`D_A` for a coalition's masked product, and `q=4+(divide+modulo+4)*a`.
The source counter charges arithmetic at the existing explicit prices, every
constructed list/tuple cell, and fixed source control/wrapper units.

| Operation | Exact counter or checked bound |
| --- | --- |
| Descending loop for `k` profiles | `1+q*k` |
| Complete mixed-radix enumeration | `3+(multiply+3)*a+q*D` |
| Construct binary radix tuple | `1+3*a` |
| Construct and enumerate all masks | `5+(multiply+6)*a+q*2^a` |
| Construct a masked radix tuple | `1+4*a` |
| Construct shape and generate one coalition's moves | `5+(multiply+7)*a+q*D_A` |
| Number of stored mask/list entries | exactly `2^a` |
| Sum of lengths of the stored move lists | at most `2^a*D` |
| Generate all masks and all stored move lists, unit prices | at most `7+7*a+(16+20*a)*2^a*D` |

The generator receives the concrete radix tuple already present in an explicit
transition row. Constructing this input tuple by querying an arbitrary semantic
`C.num_moves` function is not priced here. The CGS specialization is the
representation/cost correspondence and substitutes `D=jointMoveCount C s` into
the last bound. A later global wrapper must pass the actual input row tuple.
The counter and the invariants refer to the actual returned data. The previously
written per-state `2^a*D` storage inequality is now checked for the generated
lists, rather than only for a supplied semantic enumeration. Agent dependence
is explicit; fixed `a` makes this per-state generation linear in `D`.
The storage inequality counts move-list elements, not individual tuple digits,
bytes or peak heap usage. No wall-clock, native-allocation, bit-complexity or
Python certificate follows.

`coalitionCodes` and `cgsMoves` are semantic views obtained by mapping the
representation equivalences over generated data. Their maps, closure evaluation,
packing of arbitrary functional inputs, complement operations and combination
are not included in the concrete generator's counter. They are not installed
as unpriced runtime callbacks. The old `Listing` consumer, transition directory
and `InputDecision` are unchanged.

## Next step and remaining obligations

Prepare the generated coalition lists in a state/mask directory and prove the
cost and correctness of accessing the actual stored lists. Aggregate construction
over the input states against `T`, retaining `a` and `2^a`. Then provide counted
runtime conversions/combination and connect the actual prepared coalition,
transition and label data to `InputDecision`, replacing its supplied interfaces
with justified prices. Do not merely add these preparation costs while retaining
an unrelated arbitrary callback.

Full inherited `Listing` construction/reuse at the runtime boundary, external
identifier conversion, input parsing/validation, backend price realization,
runtime strategy extraction and manuscript reconciliation remain open. The
final complete `O(L+NT)` execution certificate is not claimed. Existing dense
label/decision bounds retain their original supplied-interface scope.

PATH1, both main branches, the pinned Lean/mathlib versions, verifier gates,
workflow and manuscript v0.02 remain unchanged. PR #1 remains draft/unmerged.
No Python model checker was changed; the 12 Python tests exercise evidence
helpers only. `m1_complete`, `whole_execution_cost_certificate`,
`efficient_origin_construction_cost_checked` and
`transition_input_pipeline_integrated` remain false.

## Compilation history

- `e472c6d086364d9093f90717d75f102e8864039e`, CI `36402337493`: failure. MixedRadixEnumeration compiled. Three CoalitionProfile proofs require explicit recursive applications/positivity projections because simplification does not unfold the dependent mask type. Subsequent revision also counts construction of the binary radix tuple itself and adds generated-list size/entry bounds; the corrected all-mask unit bound is 7+7*a+(16+20*a)*2^a*D.
- `0b0fdfbcbfb83866360e8ed72b2fa763c11a6b92`, CI `36403389425`: failure. MixedRadixEnumeration and CoalitionProfile compile. The final module needs explicit equality transport for dependent list casts and projection composition, plus polynomial normalization of numeric coefficients/products before omega. These are proof-only repairs; generation functions, counters and all 50 selected statements remain unchanged.
- `56cb425d25ac3fbaae07bfa305488e2a2f9db24e`, CI `36404452698`: success. All 85 proof modules build and all 912 selected declarations pass the unchanged axiom gate. The 82 preceding proof modules and all 862 earlier selected declarations are retained; the final fixes only adjust proof transport and arithmetic normalization.
