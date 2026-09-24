# ATL to ACG — PATH2

**David Arruga · Efficient ATL model checking through automata over concurrent game structures**

Development branch: `development/m1-verification`. This is a private research
repository. PATH1 and both original `main` branches remain fixed.

PATH2 retains the ATL-to-ACG compilation of PATH1 and develops an
acceptance-preserving connection to weak games. The ACG remains an operational
input to the decision procedure. The target is a correct complete execution
with an explicitly accounted `O(L + NT)` counter under the agreed finite,
explicit, fixed-agent contract; that cost target is not yet a checked result.

## Current checked result

**ATL satisfaction at the CGS initial state is equivalent to Accept winning
the compiled origin weak game.** The theorem is
`Path2.WeakAcceptance.atl_weak_initial_iff_models`.
There are also coded-input and ACG-acceptance versions.

The actual origin graph now has an exact finite enumeration. Its generated
lists satisfy `vertices.length <= 92*N*T + 2` and
`edges.length <= 220*N*T + 2`, where `N` is coded input node count and `T` is
the sum of joint-move counts over the explicitly listed CGS states. Repeated
entries are counted. These are output-size bounds, not running-time bounds.

A prepared node array now preserves all original program lookups, schemas and
acceptance marks. Its instrumented support-query batch prepares the array once
and computes the original ordered supports with a counter bounded linearly in
program size plus query count, under explicit abstract primitive prices.
This removes the inherited per-query scan of all program rows.

That prepared path is now integrated into the actual complete origin vertex
list. Construction and consecutive occurrence numbering have a checked
`O(N*T)` counter for fixed explicit primitive prices, with exact reference-list
equality. Occurrence identifiers distinguish list positions, including repeated
semantic vertices. The canonical indexed edge-list implementation is described below.

A new canonical constructor removes repeated supports and atoms only inside
their bounded local lists (at most two and five entries). It produces each
valid semantic vertex exactly once, preserves the origin edge relation, and
retains an `O(N*T)` construction-and-numbering counter under explicit prices.
Canonical positions biject with valid semantic vertices. Direct arithmetic
keys for program/sign and dense CGS-state blocks are proved bounded and
injective.

For CGSs with states explicitly represented as `Fin n`, the state-block offset
directory is now actually initialized and filled by one scan of the generated
canonical list. Queries compute a key and read an array cell, returning the
proved correct canonical state index without a list search or fallback. The
same preparation execution has an `O(N*T)` counter; query counter is fixed
by the explicit primitive prices.

A counted preorder scan now records every auxiliary vertex's address and its
structural parent's address, using three optional references. The proofs cover
all support, atom and move-choice vertices and relate each parent link to the
original arena edge. The same preparation retains the state directory and
these parent records with an `O(N*T)` counter.

The combined constructor now emits the complete list of numerical edge pairs.
Structural links use those parent records; silent and move-response destinations
use the retained state directory; counted terminal addresses cover surrender
edges and sink loops. Edge membership is equivalent to the original arena edge
relation, and every endpoint is in range. The same execution, including all
earlier preparation, has an `O(N*T)` counter under explicit prices. At unit
prices its conservative bound is `200+20823*N*T`.

Outgoing adjacency is now actually constructed as an array of lists. A counted
vertex pass determines its size; one scan of the emitted pairs fills the rows
by direct reads, prepends and writes. Every stored row has exactly the original
edge membership, all targets are in range and every vertex has a successor.
The combined preparation includes all earlier construction and remains
`O(N*T)` under explicit prices, with conservative unit-price bound
`255+25591*N*T`. Direct row queries have counter `read+1`.

Exact semantic ranks and both polarity acceptance bits are now computed once
from the actual program rows, using at most two prior array cells per row.
The combined metadata constructor runs adjacency preparation once and uses
those cached ranks to produce an indexed array of owner/priority records.
Each record equals the original owner and weak priority. Priorities remain
bounded and nondecreasing on stored edges under the established cap condition.
Direct metadata queries have counter `read+1`; the complete constructor's
conservative unit-price bound is `322+28399*N*T`. Array and list-to-array
primitive prices stay explicit. Program and cap are supplied inputs. Counted
cap preparation, indexed weak-game transport/solving, dense-state conversion
and backend prices remain open.

The selected layer is Lean-checked on commit `955840bbf6a7a57a0c103c4e0707446ec90fdd1a`.
[CI run 36003835331](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36003835331) built `Path2` with Lean 4.33.1 and inspected
**387 selected declarations**. Every selected report stayed within
`propext`, `Classical.choice`, and `Quot.sound`.

The chain combines compiler rank/descent, the concrete origin arena, global
origin/shared Büchi transport, same-arena Büchi/weak equivalence, explicit
shared/indexed winning transport, and inherited ACG acceptance/compiler
correctness. The statement requires the finite-CGS representation contract:
an explicit complete listing and Boolean labels matching the CGS labeling.
Abstract ATL coalition encoding is a logical specialization; coded `Input`
remains the executable-facing front end.

The semantic proof reuses PATH1's verified solver characterization as a
logical lemma. It does not execute that solver or claim its cost as the PATH2
target. Exact coverage, successor correspondence, finiteness and linear
output bounds are checked for the implemented origin presentation, including
silent atoms and surrender/totalization edges. Concrete indexed weak-game transport,
weak solving and the whole-execution cost certificate remain open. The full
written M1 flag remains unset pending explicit reconciliation with the reduced
manuscript presentation; its numerical constants are not claimed here.

See the [statement inventory](docs/RESULTS.md),
[current checkpoint](docs/CHECKPOINT_2026_09_24_METADATA.md),
[module map](docs/MODULE_MAP.md), and
[original repository/CI setup](docs/REPOSITORY_SETUP.md).
Earlier dated checkpoints describe historical states.

## Fixed dependencies

- Lean: `leanprover/lean4:v4.33.1`.
- PATH1: `david-arruga/ATL-LEAN` at
  `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- mathlib and transitive revisions: the committed `lake-manifest.json`.

PATH1 is reused as a Git dependency. Its upstream manifest is retained in
`provenance/PATH1-lake-manifest.json`. CI checks the actual dependency
revisions and that manifest. Private dependency access uses the existing
`PATH1_READ_TOKEN` repository secret.

## Reproduce the selected layer

With authorized Git access to PATH1 and the exact toolchain installed:

```bash
python3 -B -m unittest discover -s scripts -p 'test_verify.py' -v
python3 -B scripts/verify.py --static-only
lake exe cache get
python3 -B scripts/verify.py
```

The full helper requires `lake build Path2`, exact dependency revisions,
an unchanged upstream manifest and every report in `docs/EXPECTED_AXIOMS.json`.
Static checks and the 12 evidence-helper tests are distinct from Lean theorem
checking and model-checker experiments.

## Layout

`Lean/Path2/` contains thirty-one proof modules; `Lean/Verification/M1.lean` is the
inspection entry; `scripts/` contains the evidence helper; `docs/` records
statements and retained evidence; `provenance/` records fixed source identities.
The workflow is `.github/workflows/m1-verification.yml`.

Package checkpoint: 0.0.16. The academic LaTeX/PDF remains manuscript v0.02;
this Lean checkpoint is not a manuscript revision.
