# Module map

Physical source root: `Lean/`. Logical library target: `Path2`.
The aggregate `Lean/Path2.lean` imports all eight proof modules below.
`Lean/Verification/M1.lean` imports `Path2` and issues signatures and the
86 selected axiom queries; it is an inspection entry, not a proof module.

| Module | Direct proof imports | Role |
| --- | --- | --- |
| `Path2.Sequences` | `Lean.Elab.Tactic.Omega` | Bounded monotone stabilization and bounded-past recurrence |
| `Path2.Colouring` | `Path2.Sequences` | Origin tags, priorities, generic playwise recolouring |
| `Path2.CompilerRank` | PATH1 `ATLCompilation` | Actual formula compiler rank/descent |
| `Path2.CompilerColouring` | `Path2.CompilerRank`, `Path2.Colouring` | Formula/candidate-index priority specialization |
| `Path2.ProgramRank` | `Path2.CompilerColouring`, PATH1 `ACGExecutableTransition`, Omega | Occurrence-Program supports, rank and proved compiled cap |
| `Path2.OriginArena` | `Path2.ProgramRank`, PATH1 `ACGFiniteMoves`, `ACGFiniteArena`, Omega | Concrete vertices/validity/edges, totality, bounded rounds and local erasure/lifting |
| `Path2.OriginGame` | `Path2.OriginArena` | Origin/shared Büchi games and global Accept winning-region equivalence |
| `Path2.OriginWeakGame` | `Path2.OriginGame` | Same-arena weak objective, priority stabilization, both-player strategy and region equivalences, compiled shared-game composition |

PATH1 is imported at the fixed commit in `VERSION.json`; no local stub or
second source copy is supplied. Source modules import the actual upstream
compiler and game definitions.

`OriginTag` remains a colouring projection. The concrete graph is defined
separately in `OriginArena`; `OriginGame.OVertex` restricts it to valid
vertices. `OriginWeakGame.weakGame` uses that same valid arena and changes
only the objective.

The endpoint currently proved in `OriginWeakGame` is the raw shared PATH1
Büchi game. Transport to the indexed/semantic acceptance game and initial
ATL satisfaction theorem is the next proof block. No weak-game solver or
concrete output-size/cost bound is supplied by these modules.
