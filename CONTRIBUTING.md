# Contributing

Start with the [architecture](docs/ARCHITECTURE.md),
[module map](docs/MODULE_MAP.md) and [verification guide](docs/VERIFY.md).
The repository is currently private; contribution instructions apply to
collaborators with access. Use a focused branch and a pull request against
`main`. The verified development is integrated there.

Reader documentation should explain this repository's input contract, game
construction, solver and formal guarantees. Acknowledge the inherited compiler
at the dependency boundary; keep the rest of the exposition focused on the
results developed here. Preserve the exact dependency and verification
information needed to reproduce those results.

## Describe the mathematical effect

State the problem addressed, the affected definitions or declarations, and any
change in hypotheses, representation or cost model. Keep theorem statements
and their interpretation aligned. An implementation refinement, a stronger
bound and an editorial correction are different kinds of change.

Preserve the proof standard: advertised results must not acquire `sorry`, new
project axioms or unjustified hypotheses. The selected inspection entry and
expected-report list must continue to agree. Dependency or toolchain updates
should be explicit changes with their own verification evidence.

## Check the relevant work

For navigation, module-index or documentation changes:

```bash
python3 -B scripts/check_research_docs.py
```

For source, dependency or proof-verification changes, follow the full route in
[VERIFY.md](docs/VERIFY.md), including `scripts/verify.py`. Include the exact
commit, command results and scope of the checks in the pull request. A successful
documentation check is not a Lean proof check; tests of the evidence helper are
not model-checker experiments.

Keep the [result contract](docs/MAIN_RESULT.md),
[claim map](docs/MAIN_RESULT_CLAIMS.json) and module map synchronized when their
referenced interfaces change. Historical checkpoints describe their own
revisions and should remain identifiable as such.

## Review information

A useful pull request explains why the change is needed, how the resulting
behaviour or reading route changes, what was actually checked, and any remaining
limits. Source moves should identify preserved declarations and import changes.
Keep manuscript and Python deliverables separate from a repository-only change.
