# Concrete state and parent directories — historical pending record

Superseded by [checked checkpoint 0.0.41](CHECKPOINT_2026_09_29_CONCRETE_DIRECTORIES.md), source `a70e7d06fb454e80df3aeb1025240fe8e315126e`, [CI 36587457628](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36587457628). Earlier pending statements below are historical.

Source candidate only. Last checked checkpoint is 0.0.40, source
`12d3a9805f8dbdae4f3a800e1f7c13eac6c044ca`, CI `36576118296`.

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

## Proposed source bounds — pending Lean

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
