# PATH2 state-offset directory checkpoint — 24 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting head: `0611bf9a482d98f158360922c1cccab7078ead0f`.
- Lean-checked source: `4c902d8f2e4f05ccf5ca59367ce46cf52ecb00a4`.
- Source tree: `65f8a2b2d3a7e7939aa45547e64911920f14c523`.
- PATH1 pin: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean 4.33.1; dependency lock and CI gates unchanged.
- [Successful CI run 35980611467](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35980611467), job `107571324731`.
- Artifact `path2-m1-l0-35980611467-1`, ID `10800730488`.
- GitHub-reported archive SHA-256: `66ccc87398cbd11cde31e151f9b0d97c885d3ff640517a184b75b6dede263963`.
- Package checkpoint 0.0.12; manuscript v0.02 unchanged.

The documentation-only checkpoint commit preserves the checked source above.
PR #1 remains open, draft and unmerged.

## Result and representation contract

The state-offset directory is now constructed, rather than supplied as an
oracle. The entry point takes a CGS with states `Fin n` and an explicit complete
no-duplicate Listing. The Listing can use any order. An array of `n*(2*R)`
cells is initialized, and one pass over the actual generated canonical vertex
list stores each state vertex's position under its arithmetic block key.

The scan's nonempty keys determine their source vertices, and the canonical
list is duplicate-free, so no later item overwrites a recorded state position.
Every requested `(q,s)` is present. `Bundle` stores the actual vertices and
array with erased proofs of these invariants. `stateIndex` computes the key,
reads one cell and uses a proof-justified Option.get with no fallback. Lean
proves that its canonical index decodes exactly to `.state q s`.

The same execution constructs the canonical vertices, initializes the array
and scans the list. Its counter is at most `17+2*u+K(c)*N*T`, with
`u=key+write+6` and the explicit formula in [RESULTS.md](RESULTS.md). Unit
substitution gives `33+6735*N*T`. The allocated cell count is at most `4*N*T`.
Each state query has counter `key+read+8`, independent of graph size for fixed
prices. The scan conservatively charges a write even on non-state entries.

The original semantic theorems are unchanged and do not acquire a dense-state
hypothesis. This new executable entry point makes that representation contract
explicit. Conversion from arbitrary CGS states to `Fin n`, backend array and
copy-on-write costs, and bit complexity are not supplied by these results.
List indexing in the decoding proof is a specification, not a query-time
operation. Compilation of the supplied Program and preparation of CGS data
also remain outside this entry point's counter.

## Verification and corrections

- `3bb994381506e718bb73115240942b9e769bb0ae` / CI `35979857902`: failure. Supply both array index bounds explicitly to Array.getElem_set_ne in read_write. No statement, algorithm or assumption changed.
- `4c902d8f2e4f05ccf5ca59367ce46cf52ecb00a4` / CI `35980611467`: success. All 279 selected declarations, including the 23 new theorems, pass Lean and exact axiom inspection.

`lake build Path2` and the inspection entry exit 0. Exactly **279 selected
declarations**, including all **23 new theorems**, are audited within
`propext`, `Classical.choice` and `Quot.sound`. The run checks actual dependency
revisions and the unchanged PATH1 manifest. The retained
[audit](evidence/state-directory-ci/audit.json) reparses the decoded inspection
log against the exact expected-name list.

The artifact digest is GitHub metadata, not independently recomputed; the
archive has 14-day retention. Static checks and 12 evidence-helper tests are
separate from Lean proof checking. No local Lean/lake, benchmark or Python
model-checker experiment supplies proof evidence for this block.

## Continuation

1. Retain or compute auxiliary support/atom/choice offsets in a counted linear
   pass. Preserve correspondence with the exact canonical vertex list.
2. Emit indexed successor rows. Silent and move-response state destinations
   can now use the state directory; auxiliary destinations need child offsets.
   Charge transition queries, move combination and all row-generation work.
3. Complete indexed weak-game/solver correctness and cost, justify dense CGS
   conversion and primitive representations, and compose `O(L+NT)` globally.

Full indexed graph construction, whole-execution cost and full written M1
flags remain false. State-directory construction and direct state queries are
now separately checked. PATH1 and both main branches remain fixed. No release
or manuscript revision is included.
