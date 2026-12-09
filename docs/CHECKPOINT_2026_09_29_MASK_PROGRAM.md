# PATH2 concrete-mask program and atom emission — 29 September 2026

## Reproducible state

- Private repository: `david-arruga/ATL-LEAN-PATH2`.
- Branch: `development/m1-verification`.
- Starting pending-documentation head: `bd99567e5cbbc0b8d2cf915fb6b3f0f945b3e940`.
- Prior checked state: 0.0.36, source `65ab70a57632644c594563a1cf74bef8c9a4b5d5`.
- Lean-checked source: `23dc91cc10dce5679e46d4c5b37f388bb241f473`; source tree: `2e0e4285fd26e7289e4a6ca395ff06f7cc85d959`.
- [Successful CI 36548873077](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36548873077), attempt `1`, job `109341839110`.
- Artifact `path2-m1-l0-36548873077-1`, ID `11023903239`.
- GitHub-reported SHA-256: `5234c2c630a9f9aa17462a93295dfbcb5e0002c70bd78e472e4f8cc30c0a4aac` (not independently recomputed).
- PATH1 pin/main: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main: `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; verifier, workflow and dependency pins unchanged.
- Checkpoint 0.0.37; manuscript v0.02 and Python checker unchanged.

The following documentation-only commit records this checked source. The
103 proof modules compile and all 1124 selected declarations pass the unchanged
axiom gate. All 100 preceding proof modules remain byte-identical and all 1074
preceding selected axiom reports are retained unchanged. This is a selected
inspection, not a census of every theorem in the dependency closure.

Both `lake build Path2` and `lake env lean Lean/Verification/M1.lean` exit zero.
The selected reports are reparsed by the unchanged verifier, allowing only
`propext`, `Classical.choice` and `Quot.sound`. The committed
[audit](evidence/mask-program-ci/audit.json) retains each report and the exact
source/run metadata beyond the temporary GitHub artifact's retention period.
Lean was executed in GitHub Actions; no local Lean compilation is claimed.

## Resolved startup blocker

The 28 September attempts never reached Lean. The user's 29 September billing
screenshot showed 2000/2000 included Actions minutes consumed and an Actions
budget of zero. After the user configured payment and an Actions budget, run
36435239777 attempt 3 allocated a runner and reached Lean. The prior
[pending checkpoint](CHECKPOINT_2026_09_28_MASK_PROGRAM_PENDING.md) is historical.

## Component and runtime scope

`PayloadMap` proves that changing only coalition payloads commutes with the
occurrence compiler and normalization. Allocation identifiers, root, row order,
reference resolution, node lookup, acceptance bits and ordered atom emission
are preserved. These maps are specifications, not additional runtime traversals.

`MaskProgram.prepareTimed` calls the existing counted input compiler with actual
concrete masks as its coalition payload. It then prepares the indexed table of
the exact returned Program once and retains both results. Functional erasure
agrees with the earlier compiled functional input. The concrete-mask ACG has
the same ATL acceptance semantics. No reconstruction of a mask from a supplied
coalition function and no second executable compilation are used.

`MaskEmission` reads the actual indexed node and executes the concrete counted
complement on the negative strategic branches. Its reference resolver actually
compares the index with the retained store bound, including the fallback branch.
The collector recursively traverses the returned schema, performs those
resolutions and counted list appends, and returns the actual ordered atom list.
Its proof-only erasure is exactly the old atom list, including order and
multiplicity, with at most five entries. The output retains masks and can be
passed to the concrete choice interface from 0.0.36.

Let `N=inputNodeCount`, `a` be agent count and `c` the existing explicit array
price record. The counter bounds belong to the computations returning these
values, not to independent semantic specifications.

| Operation | Bound |
| --- | --- |
| Concrete-mask compilation and indexed-table preparation | `4+(4+2*(c.reserveCell+c.push+3))*N` |
| Local emission, including actual complement when required | `13+5*a` |
| Indexed schema emission | `c.read+19+5*a` |
| Actual reference resolution | `4` |
| Atom collection on an emitted node | `60` |
| Indexed ordered atom emission | `c.read+80+5*a` |
| Unit array prices: compilation plus table | `4+14*N` |
| Unit array prices: ordered atom emission | `81+5*a` |

The source model charges Nat comparisons and fixed-size records as inherited
unit operations; arrays retain explicit prices. This is not a bit-complexity,
native runtime, heap, Python or whole-input execution certificate. The new
local bounds introduce no additional multiplicative `N` or `T`; agent-dependent
factors are constant only under the fixed-agent contract. The prior `2^a`
model-cache factor remains unchanged.

## Next step

Implement counted concrete support generation and atom equality/membership,
including support pruning, on these actual concrete-mask schemas. Prove exact
erased support/list correspondence before feeding the results into the local
concrete choice consumers. Preserve tuple-bearing choices through canonical
vertex numbering and use the prepared concrete response consumers in edge
generation, then compose the costs of that actual complete execution.

The inherited `InputDecision` remains unchanged. Its supplied-callback theorem
does not imply that these new operations are installed in the complete pipeline.
Full concrete vertex/edge/decision integration, input parsing/validation and
dense identifier preparation, and primitive backend price realization remain
open. The complete `O(L+N*T)` execution certificate is not claimed. Runtime
strategy extraction and manuscript/Python reconciliation are separate work.

## Compilation history

- Source `0418cd6fd3f3a5766b4ba638071c039791f5f070`, CI `36435239777`, attempt 3: Lean compilation failed in PayloadMap. Make recursive map parameters explicit and replace a dependent empty-store rewrite with a definitionally equal typed equality; no public theorem or counter change.
- Source `98f5cc488e1124c171db25287a027bc9cbc66950`, CI `36540197987`, attempt 1: Lean compilation failed in PayloadMap.build_map. Prove equality of proof-carrying build results through next, rows and root fields before simplifying the structural induction; all public statements and counters are unchanged.
- Source `1eaa4e4253e67276136e3fd529778332bde3af3a`, CI `36541576956`, attempt 1: Lean compilation failed in the binary cases of PayloadMap.build_map. Preserve the explicit equality of the first child's returned store while rewriting the dependent second build; unary cases and data extensionality already compile. Public statements and counters unchanged.
- Source `c1bbed32a192cf1abf29bcb9f7326dde5608b2e7`, CI `36542678183`, attempt 1: Lean compilation failed in the same three binary induction cases. Stage simplification: expose build fields, apply the child/store equalities while payload-store expressions still match, and only then reduce definitions. This avoids prematurely expanding store arguments. Public statements and counters unchanged.
- Source `01f105c64ca58f14b6d539073b3fe2395c30232d`, CI `36543710496`, attempt 1: Lean compilation failed in binary build_map transport. Replace simplifier-dependent transport with explicit congrArg equalities for the second build's Store and Ref projections, composed with the induction hypothesis. Keep all public statements, algorithms and counters.
- Source `17d4213c0f26c959486b0aca0d6c3cad2dfc96a1`, CI `36544809575`, attempt 1: PayloadMap and MaskProgram compile; two MaskEmission proofs fail. Close the constant emission inequalities with omega. State atom erasure over the definitionally equal original ProgramState and compose explicit list/schema equalities with congrArg, avoiding implicit-transparency rewriting across erased Program indices. Runtime definitions, counters and selected statements unchanged.
- Source `36d9a0956a5d5a9a33d87651858e8dd998e7c496`, CI `36545831946`, attempt 1: PayloadMap and MaskProgram compile; MaskEmission.atomsTimed_erasure fails at change. Prove pointwise atom-erasure and reference-resolution function equalities explicitly; lift each through list mapping/schema collection with congrArg and compose the equality chain. No public statement, runtime operation or counter changes.
- Source `23dc91cc10dce5679e46d4c5b37f388bb241f473`, CI `36548873077`, attempt 1: success. All 103 proof modules compile. Both lake build Path2 and lake env lean Lean/Verification/M1.lean exit zero; the unchanged verifier accepts all 1124 selected reports. All 100 preceding proof modules and all 50 new selected public statements are retained.

## Verification cadence

Launch one verification run and report its source and link, then end the turn.
Inspect the result when the user asks, typically after about 10 minutes. Avoid
repeated polling and periodic waiting messages.

PR #1 remains draft, open and unmerged.
