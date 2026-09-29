# Concrete local canonical blocks — historical pending record

This historical pending record is superseded by [checked checkpoint 0.0.39](CHECKPOINT_2026_09_29_CONCRETE_CANONICAL.md). The pending states below describe the initial candidate.

Baseline: documentation head `6350030a06e6ab492ff78eec999609975b901864`, checked source `46229daac43234021bb17b7aa2a84e682f155ede`, successful CI 36558566739. New candidate: 109 proof modules, 1190 selected declarations. All prior 106 modules, pins, verifier and workflow remain unchanged.

CountedUnique implements first-occurrence deduplication with actual timed equality. The erasure may identify different raw representations. Support equality is two actual subset scans. The generic quadratic bound is applied only to local bounded lists.

MaskCanonical deduplicates supports, filters the complete ordered emitted schema atom list for each support, then deduplicates the filtered list. It prepares rows containing raw supports and their canonical concrete atoms. Exact ordered erasure is the existing OriginCanonical supports and atoms. At most two rows; raw support length at most two; each atom list length at most five.

ConcreteCanonical constructs local state/support/atom/choice vertices carrying actual mask data and cached concrete tuple choices. Its proof erasure is exactly the existing ordered canonical state block. The same result has duplicate-free semantic erasure, length at most 23*D, and the stated source-operation bound. Here D=jointMoveCount C s >=1.

Proposed source-operation bounds, pending Lean:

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

Superseded by checked [checkpoint 0.0.39](CHECKPOINT_2026_09_29_CONCRETE_CANONICAL.md), source `cf32feacb61162e3235f2d1fbedddaf2215c35af`, [CI 36572636363](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36572636363). Earlier pending statements are historical.
