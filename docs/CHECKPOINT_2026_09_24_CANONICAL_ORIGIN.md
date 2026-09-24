# PATH2 canonical origin checkpoint — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `7d7b41c0004a54aaa603be1c710c64cc573b3a25`.
- Lean-checked source: `142246c24a1e261a149629320c935d0578e77f44`.
- Source tree: `e188c1558e23533ba13c0b9463975bbdcc17722c`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 35971221952](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35971221952), job `107541161185`.
- Artifact `path2-m1-l0-35971221952-1`, ID `10796004940`.
- GitHub-reported archive SHA-256: `db80d6dd76afacb3aed233348228dbb10ecd1c0b276c72a389ba7a217bf703d5`.
- Package checkpoint 0.0.11; manuscript v0.02 unchanged.

The documentation-only checkpoint commit preserves the checked source above.
The branch remains unmerged and PR #1 remains open and draft.

## Result

The duplicate problem is resolved by deduplicating only local supports (at
most two entries) and filtered atoms (at most five). Move and CGS-state lists
are already duplicate-free by the Listing contract. Block tags separate the
different sources, supports and atoms, giving a global no-duplicates theorem
without global vertex equality, search or deduplication.

The canonical list contains exactly all valid origin vertices. The semantic
successor relation is unchanged and closed in that list. Position decoding
is bijective, so every legal edge target has one unique position. This is an
existence/uniqueness specification, not an executable inverse. The reference
enumeration and its results remain available separately. Repeated edge entries
from moves leading to the same state are still allowed.

Actual canonical construction, including local deduplication and subsequent
numbering, has a checked `24+K(c)*N*T` counter under explicit primitive prices.
The formulas are in [RESULTS.md](RESULTS.md); unit substitution gives
`24+6455*N*T`. The generic deduplication counter is quadratic in local list
length, with those lengths proved at most two and five. No global quadratic
operation is executed by this constructor. Compilation, preparation of the
supplied CGS data, backend primitive costs and bit complexity are outside
this entry point's certificate.

The direct arithmetic keys `2*nodeId+sign` and `stateId*(2*R)+programSlot`
are bounded and injective. The second uses an explicit dense state index
`Fin n`. These address a directory of block starts; they do not yet provide
variable-sized block offsets or indexed successor rows. List lookup in the
decoder is a specification with no constant-time claim.

## Verification and corrections

- `7a161da1ae111dbbf0d40ef98932cdb4e9c66d15` / CI `35969933285`: failed. Complete two-element list membership simplification with not_mem_nil and or_false in program-state and sink no-duplicates proofs. Statements unchanged.
- `1523da555c64579e0d6d66014afa35e49960efb0` / CI `35970570455`: failed. Normalize the generated signed-state list in verticesTimed_length using the proved programStatesTimed_value equality. Other canonical-construction proofs compiled. Statements and budgets unchanged.
- `142246c24a1e261a149629320c935d0578e77f44` / CI `35971221952`: success. All four new modules and all 256 selected axiom reports passed. No statements, hypotheses, budgets, dependencies or CI gates were weakened.

`lake build Path2` and the inspection entry exit 0. Exactly **256 selected
declarations**, including all **52 new theorems**, are audited with dependencies
restricted to `propext`, `Classical.choice` and `Quot.sound`. Actual dependency
revisions and the unchanged PATH1 manifest are checked in the same run. The
retained [audit](evidence/canonical-origin-ci/audit.json) comes from reparsing
the decoded inspection log against the exact expected-name list.

The artifact digest is GitHub metadata, not independently recomputed; its
archive has 14-day retention. Static checks and CI's 12 evidence-helper tests
are distinct from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies theorem evidence for this block.

## Continuation

1. Retain local block sizes and child offsets while generating the canonical
   blocks. Populate an array directory using the proved arithmetic keys, with
   a justified dense CGS-state representation and explicit preparation cost.
2. Emit indexed successor rows: local support/atom/choice destinations use
   child offsets; silent/move-response state targets use the directory.
   Prove decoding/edge correspondence and charge all preparation, move
   combination, transition queries and row work.
3. Complete indexed weak-game/solver correctness and costs, justify primitive
   representations and compose the same-execution `O(L+NT)` certificate.

Full indexed graph construction and whole-execution flags remain false.
Canonical vertices, their counted construction and unique position meaning
are separately checked. Full written M1 is not reclassified. PATH1 and both
main branches remain fixed. No release or manuscript revision is included.
