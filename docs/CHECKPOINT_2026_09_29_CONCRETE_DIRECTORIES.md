# PATH2 concrete state and parent directories — 29 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`; branch `development/m1-verification`.
- Starting checked documentation head: `73da492941c5fcb79e4c583f89e9c3ee830bba10`.
- Previous checkpoint: 0.0.40, source `12d3a9805f8dbdae4f3a800e1f7c13eac6c044ca`.
- Lean-checked source: `a70e7d06fb454e80df3aeb1025240fe8e315126e`; tree `cd9e8233439db2f639a930cfd6ad01cf32462f4c`.
- [Successful CI 36587457628](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36587457628), attempt 1, job `109471474213`.
- Artifact `path2-m1-l0-36587457628-1`, ID `11042617736`.
- GitHub-reported SHA-256: `4e324ac36d2e1d58d8259cef1ad2ea447148d0e043b5262e5b4128d1a6bbfa35` (not independently recomputed).
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.

All 111 proof modules compile; both Lean commands exit zero. The unchanged
verifier accepts all 1246 selected reports, including 25 new ConcreteDirectories
declarations. All 1221 preceding reports and 110 preceding modules remain
unchanged, as do the initial new statements and executable definitions.
Allowed dependencies remain `propext`, `Classical.choice`, `Quot.sound`.
This selected inspection is not a census of the dependency closure.
Lean ran in GitHub Actions; no local Lean verification is claimed.

The [retained audit](evidence/concrete-directories-ci/audit.json) preserves every
selected report and the successful source/run metadata. A documentation-only
commit records checkpoint 0.0.41; the pending record is historical.

## Actual construction

`ConcreteDirectories.stateTimed` calls the actual concrete vertex constructor
once and fills a state-position array with a single scan of its returned list.
Arithmetic slots use the concrete Program allocation count and dense model state.
Only state vertices receive a state key. Query performs one arithmetic key and
one array read; its returned position indexes the actual concrete state vertex.

`prepareTimed` retains that bundle and scans the same list for structural parent
references. Its three optional context references retain actual concrete payloads
and their earlier addresses. No semantic erasure, reference scan, payload search,
or list-length computation is performed by either scan or by the state query.
The semantic reference Listing, erasure and list-index expressions are proof-only.

Exact transport proofs equate the state directory with the reference directory
and the entire ordered parent-entry list with the reference parent scan. Every
record's address indexes its actual payload; every parent address is earlier and
indexes its actual parent payload. Erased parent references equal the canonical
structural-parent function and give valid semantic parent edges. Every valid
semantic vertex is represented by an actual returned entry.

## Lean-checked source bounds

Let `r=p.store.next`, `T=ConcreteVertices.volume C`, `N=inputNodeCount f`,
`K=ConcreteVertices.blockBudget c keyPrices equal a k`,
`U=PositionDirectory.scanUnit d`, `V=ParentOffsets.scanUnit tagPrice`, and
`B=K+211+d.initCell+23*(U+V)`. The label reader must cost at most `k` per call.

- State directory cells: `n*(2*r)`.
- State query: exactly `d.key+d.read+8` abstract source operations.
- Parent entries: at most `46*r*T+2`.
- Combined vertices, state directory and parent records:
  `21+2*(U+V)+(c.reserveCell+c.push+19)*r+(10+B*(2*r))*T`.
- Supplied compiled Program specialization:
  `21+2*(U+V)+(2*(c.reserveCell+c.push+19)+10+4*B)*N*T`.

The combined constructor does not run the earlier separate numbering pass:
parent records assign addresses during their own traversal. It charges actual
vertex construction, array initialization, both scans and result assembly once.
These abstract source bounds are not backend, bit or heap bounds.

## Remaining scope

Prepared concrete model tables and a counted label reader remain supplied.
The compiled-Program specialization does not run or charge formula compilation.
Concrete response installation in indexed edge generation, complete prepared-input
decision integration and the full `O(L+NT)` execution certificate remain open.
The preceding 110 modules, PATH1, both main branches, dependency pins,
verifier/workflow, Python model checker and manuscript remain unchanged.

## Compilation history

- Source `3fe691252d5bb78a7f0537fcc9a03afbf54db41d`, CI `36586220019`: Two proof elaboration failures in new module; no other new declaration errors reported. Close generic parent-map equality by reflexivity and use explicit erasure-aware rewriting for the state-directory correspondence. No algorithm or statement changes.
- Source `a70e7d06fb454e80df3aeb1025240fe8e315126e`, CI `36587457628`: Success: all111 modules compile, both Lean commands exit zero and all1246 selected reports accepted. Initial new statements and algorithms retained; two proof elaboration steps corrected.

## Continuation

Install ConcreteResponses in indexed edge generation using the actual ConcreteDirectories bundle and tuple-choice parent records. Retain exact edge multiplicities and source bounds. Then compose model/formula/label preparation with the full concrete construction and decision entry. Preserve the preceding semantic and supplied-interface theorems.
