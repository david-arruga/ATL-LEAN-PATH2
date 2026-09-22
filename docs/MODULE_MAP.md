# Module map

```
Mathlib.Tactic -> Path2.Sequences -> Path2.Colouring
PATH1: ATLCompilation -> Path2.CompilerRank
Path2.Colouring + Path2.CompilerRank -> Path2.CompilerColouring
all four modules -> Path2
Path2 -> Lean/Verification/M1.lean (signatures and selected axiom queries)
```

Physical source root is `Lean/`. The logical library target is `Path2`.
The inspection file is a checking entry, not an additional proof module.

The actual upstream `ATLCompilation` is imported as a dependency at the fixed
commit. The package does not supply a local stub or second copy of that module.
Current code uses the upstream `Form`, `deltaSpec`, `buchiSpec`, candidate
indices, `finiteAutomaton` and `finite_delta_labels`.

The origin-colouring projection intentionally has fewer fields than the future
game. The next concrete module must keep configurations, supports, atom
challenges and coalition moves separate, with the real ownership and edges.
Do not infer this complete graph from the three-constructor `OriginTag` type.
