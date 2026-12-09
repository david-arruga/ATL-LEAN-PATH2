# PATH2 concrete local canonical blocks — 29 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`; branch `development/m1-verification`.
- Starting checked documentation head: `6350030a06e6ab492ff78eec999609975b901864`.
- Previous checkpoint: 0.0.38, source `46229daac43234021bb17b7aa2a84e682f155ede`.
- Lean-checked source: `cf32feacb61162e3235f2d1fbedddaf2215c35af`; tree `90ba8cbd998dda5e72f3dfe69dd69800df9aa38f`.
- [Successful CI 36572636363](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36572636363), attempt 1, job `109420135024`.
- Artifact `path2-m1-l0-36572636363-1`, ID `11036337108`.
- GitHub-reported SHA-256: `f233b44642a5fb46ca6ad27368e5542433a4de51672b606b46f2577cafed9c9b` (not independently recomputed).
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.

All 109 proof modules compile. Both `lake build Path2` and
`lake env lean Lean/Verification/M1.lean` exit zero. The unchanged verifier
accepts all 1190 selected reports, including 36 new declarations: 11 CountedUnique,
14 MaskCanonical and 11 ConcreteCanonical. All 1154 preceding reports and
106 preceding proof modules remain unchanged. Allowed dependencies are
`propext`, `Classical.choice` and `Quot.sound`. This selected inspection is not
a census of the dependency closure. Lean ran in GitHub Actions; no local
Lean verification is claimed.

The committed [audit](evidence/concrete-canonical-ci/audit.json) preserves every
selected report and source/run metadata. The subsequent documentation-only
commit records checkpoint 0.0.39. The pending record remains historical.

CountedUnique implements first-occurrence deduplication with actual timed equality. The erasure may identify different raw representations. Support equality is two actual subset scans. The generic quadratic bound is applied only to local bounded lists.

MaskCanonical deduplicates supports, filters the complete ordered emitted schema atom list for each support, then deduplicates the filtered list. It prepares rows containing raw supports and their canonical concrete atoms. Exact ordered erasure is the existing OriginCanonical supports and atoms. At most two rows; raw support length at most two; each atom list length at most five.

ConcreteCanonical constructs local state/support/atom/choice vertices carrying actual mask data and cached concrete tuple choices. Its proof erasure is exactly the existing ordered canonical state block. The same result has duplicate-free semantic erasure, length at most 23*D, and the stated source-operation bound. Here D=jointMoveCount C s >=1.

Lean-checked source-operation bounds:

| Component | Bound |
| --- | --- |
| Atom equality E | 12+2*(multiply+add+4)*a+equal |
| Canonical supports | read+498+5*a+k+64*E |
| Canonical atoms from <=5 schema atoms and raw support <=2 | 283+35*E |
| Complete canonical rows B | 2*read+1156+10*a+k+134*E |
| Concrete atom block | (27+11*a)*D |
| Concrete support block | (188+55*a)*D |
| Complete local state block | (B+453+110*a)*D |

Actual counted label reader, prepared indexed program and prepared concrete model are supplied. Unit Nat/record source model with explicit primitive prices; not backend/bit/heap cost. Semantic finite sets/functions are proof erasures only. Global vertex numbering, concrete edge wiring, complete decision integration and the full O(L+NT) execution certificate remain open. No preceding claim or verifier gate is changed.

Continuous active-session CI monitoring and autonomous correction were explicitly requested by the user on 29 September at 12:42 Europe/Madrid. PR #1 remains draft/open/unmerged; main, PATH1, Python and manuscript v0.02 remain unchanged.

## Compilation history

- Source `de600a27e7d2a9e7de53997c97eb3b92d2686446`, CI `36567936272`: CountedUnique compiled; two MaskCanonical proof erasure goals failed; ConcreteCanonical blocked. Close the definitional erasure equality explicitly and transport canonical rows via typed congruence/induction instead of low-transparency rewrites. No algorithm, statement or bound changes.
- Source `c37952ee867893b3268448bb4f5f2a3b9bedd883`, CI `36569107017`: Canonical row transport fixed; one atom erasure proof failed because of Classical.propDecidable versus concrete Finset membership decision. Remove the local classical override so the filter proof uses the concrete membership decision already present in the theorem. Runtime and all 36 selected statements unchanged.
- Source `2e3d2a414055ea49aebf2692a7e3e698e3a8a82c`, CI `36570244368`: Atom erasure still failed: removing classical fallback exposed three membership-instance synthesis failures. Restore the proof-only classical fallback and prove pointwise Boolean decision equality explicitly. Use typed congruence for the downstream local-block erasure and erasure-aware rewriting. Algorithms, counters and all 36 public statements are unchanged.
- Source `f9f4271764dd609f15bfe0c9749030ea16c0a24a`, CI `36571551779`: Explicit Boolean reflection reduced atom erasure to a reflexive membership equivalence, but simplifier transparency did not close it. Use direct congruence on decide and subsingleton equality of its decision arguments, avoiding the low-transparency simplifier closure. No statement, algorithm or counter changes.
- Source `cf32feacb61162e3235f2d1fbedddaf2215c35af`, CI `36572636363`: Success: all 109 proof modules compiled, both Lean commands exited zero and all 1190 selected reports passed. All 106 previous proof modules, 1154 previous selected reports and 36 initial new statements/runtime definitions retained.

## Continuation

Lift these local concrete blocks over the actual state/Program-state traversal, retain source tags and tuple-bearing choices, and prove exact global vertex erasure. Then install concrete response consumers into indexed edge construction, compose prepared input costs and connect the complete concrete decision entry. Existing semantic and supplied-callback decision theorems remain unchanged.
