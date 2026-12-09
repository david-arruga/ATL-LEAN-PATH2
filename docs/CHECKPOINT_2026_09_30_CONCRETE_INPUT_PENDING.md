# Concrete coded-input decision — historical pending record

Superseded by [checked checkpoint 0.0.45](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md), source `5ef6a401c92819ed90774bbdc88d3a544fa123cb`, [CI 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618).

# Concrete coded-input decision — candidate 0.0.45

Not yet Lean-checked. Baseline checked checkpoint 0.0.44, source
637d5a472452790cef54428144535aeba287debb; development head
ce80b96ef13bd4360030e8d4e290aba1e54a1c0b.

## Execution

ConcreteInputDecision.runTimed executes InputCompiler.compileTimed f,
ConcreteModel.prepareTimed raw and DenseInputTable.prepareTimed cells exactly
once each, then feeds their actual returned Program, model and label table to
ConcreteDecision.prepareAndRunTimed. It charges all four counters plus four
wrapper units. Neither the semantic Listing nor raw list reads serve as runtime
callbacks. The actual dense query's full price is inputLabels.read+3.

The candidate proves true iff original-mask ATL satisfaction, false iff its
negation, exact stage counter composition and same-result correctness/cost.
T equals the number of supplied transition cells; L is supplied label-list
length; N is coded formula node count. The proposed general bound is
C0(a,c)+Cl(c)*L+C1(a,c)*N*T, and the proposed uniform bound is
(C0+Cl+C1)*(1+L+N*T). Constants depend only on fixed agent count and source prices.

## Proposed unit bound

851+64*a+14*a*a+5*L+
(64539+13973*a+1540*a*a+(51+32*a)*2^a)*N*T.

The separated counter retains linear model preprocessing instead of absorbing
it into N*T: model coefficient 43+21*a+(51+32*a)*2^a; formula contribution 4*N;
prepared construction/decision coefficient 64492+13952*a+1540*a*a.
Model primitives retain their previously checked unit convention. Other prices
are explicit; the unit specialization retains the existing metadata wrappers.

## Scope

Finite dense states/agents/propositions, typed concrete-mask formula, explicit
state-ordered transition rows and dense Boolean cells are supplied with semantic
representation certificates. Prepared tables, Program, graph, cap, rank, solver
data, strategies and winner are produced internally. No user-facing parsing,
name-to-index conversion or backend allocation/COW/bit-cost theorem is asserted.
All 118 prior proof modules, 1338 declarations, pins, verifier and workflow remain
unchanged. Main branches, PATH1, Python and manuscript remain unchanged.
