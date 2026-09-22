# PATH2 selected Lean layer — checked status

The current development layer is **LEAN_CHECKED_SELECTED_LAYER** on commit
`2771a7af36c8bebb0a8f31786d62edd1e57fbe4c`, with Lean 4.33.1 and PATH1
fixed at `38522f90a0b2c1115db61d56809e2e57ec133aeb`.

GitHub Actions run `35749054717` completed successfully. The verifier checked
exact dependency revisions, built `Path2`, ran
`Lean/Verification/M1.lean`, and accepted exactly **50** axiom reports. No
selected report depends on anything outside `propext`,
`Classical.choice`, and `Quot.sound`.

| Layer | Selected declarations | Checked content |
|---|---:|---|
| `Path2.Sequences` | 4 | Monotone sequences, eventual constancy/evenness, bounded-past cofinal transfer |
| `Path2.Colouring` | 6 | Priority parity/range/monotonicity, cap shift, generic playwise recolouring |
| `Path2.CompilerRank` | 10 | Formula rank/descent and finite-automaton target transport |
| `Path2.CompilerColouring` | 6 | Büchi flags and priorities on actual finiteAutomaton targets |
| `Path2.ProgramRank` | 8 | Rank/descent on actual occurrence-based Program and executable minimal supports |
| `Path2.OriginArena` | 12 | Origin-tagged arena validity, totality, edge ranking, bounded past, compiled playwise recolouring |
| `Path2.OriginArena.Projection` | 4 | Owner/Büchi preservation and two-way local successor correspondence with PATH1 arena |

## Current mathematical/formal meaning

The rank/weak-colouring argument is no longer confined to formula candidate
indices: it has been transported to PATH1's real occurrence compiler and to a
concrete origin-tagged arena. The four projection theorems show that forgetting
the extra origin metadata preserves owners and Büchi marks and gives an exact
local successor correspondence on valid vertices with the existing PATH1 finite
arena.

## Remaining M1 obligation

The next block is global rather than local: transport complete plays and
winning strategies through `Projection.erase` and its successor lift, then
reuse PATH1's already verified finite-arena acceptance correspondence.

Until that is proved, this repository does **not** claim full M1 completion.
The executable weak-game solver and the same-execution `O(L + NT)` cost
certificate remain later stages.
