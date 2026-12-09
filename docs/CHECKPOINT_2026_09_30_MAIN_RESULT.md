# PATH2 main-result contract audit — 30 September 2026

Documentation checkpoint **0.0.46**. Verified implementation remains **0.0.45**.
Starting development head: `47a95ec60a829e06ada51baa19cc21d5fc43b2e9`.
Lean-checked source: `5ef6a401c92819ed90774bbdc88d3a544fa123cb`.
[Successful CI 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618).
No Lean source, axiom inventory, dependency pin, verifier or workflow changed.
No new CI execution was needed or requested for this documentation-only audit.
All 120 proof modules and 1356 selected reports are unchanged.

## Deliverables

- [Main statement and complete input/cost contract](MAIN_RESULT.md).
- [Claim-to-declaration map](MAIN_RESULT_CLAIMS.json): 8 claims backed by
  37 distinct declarations in the successful selected axiom audit.
- Current README, result inventory, input-boundary note and VERSION metadata now
  point to this contract. Obsolete open-integration wording is corrected in
  current metadata; dated checkpoints retain their historical meaning.

## Audit findings

1. Compiler semantic correctness admits arbitrary state types; the concrete
   decision/cost theorem uses finite dense explicit model input. Finite local
   action counts are part of CGS in both settings.
2. The solved objective is eventual even priority on the constructed weak game.
   Its equivalence to the ACG Buchi objective is proved. No linear solver claim
   for arbitrary Buchi or parity games follows.
3. The original-mask ATL decision and total source counter concern the same
   execution. No representation or labeling premise assumes the desired answer.
4. N counts formula nodes; T counts explicit joint-transition cells; L counts
   dense Boolean cells. The real agent dependence includes model preprocessing
   proportional to `(51+32*a)*2^a*T` and construction coefficients quadratic in a.
5. The certificate bounds an instrumented source counter. Physical backend,
   allocation/COW, bit and peak-memory guarantees are not proved by it.
6. The source call-chain review found concrete arrays/caches in response queries.
   `C.num_moves` is passed as a radix type index through coordinate adapters;
   their returned coordinate values/counters do not query that function.
   This is source inspection, not a new compiler-erasure or backend theorem.
7. Current metadata contained obsolete integration-open sentences from earlier
   components. These are corrected. Legacy unqualified M1 flags remain explicit;
   they do not reopen the completed concrete typed-input contract.

## Validation and evidence

All referenced declaration names occur in their stated source files, the
unchanged EXPECTED_AXIOMS inventory and the retained successful axiom reports.
The documentation references existing proofs; its claim map is not a new proof
or dependency-closure census. Protected code, verifier, workflow, lock/pin files
and the selected inventory match the pre-audit tree byte for byte.

PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
PR1 remains draft/open/unmerged. Python and manuscript v0.02 remain unchanged.
The [0.0.45 implementation checkpoint](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md)
retains the actual compilation history and explicit coefficients.

## Continuation

Concrete input integration and its fixed-agent source bound are complete; do not
repeat them. Use MAIN_RESULT.md as the authoritative paper-facing statement and
MAIN_RESULT_CLAIMS.json for traceability. The next publication task is a scoped
reconciliation plan for the mathematical manuscript and Python implementation.
Reading/comparing their current versions is useful; modifying them is distinct
from this protected Lean-development checkpoint. Backend refinement, parser
validation and runtime strategy extraction are separate extensions, not hidden
missing steps in the completed typed-input source theorem.
