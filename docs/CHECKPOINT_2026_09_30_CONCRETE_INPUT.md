# PATH2 concrete coded-input decision — 30 September 2026

## Reproducible state

- Repository `david-arruga/ATL-LEAN-PATH2`, branch `development/m1-verification`.
- Previous checkpoint 0.0.44; starting head `ce80b96ef13bd4360030e8d4e290aba1e54a1c0b`.
- Checked source `5ef6a401c92819ed90774bbdc88d3a544fa123cb`, tree `beae7f0838a526f8dd7b1c9d9fa49fc1095b434d`.
- [Successful CI 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618), attempt 1, job `109845701233`.
- Artifact `path2-m1-l0-36702728618-1`, ID `11090588264`.
- GitHub-reported digest `sha256:50a7d70335c52da0fc36d5879c212cba358eef38689e7b840a2c0f19711c4fab` (not independently recomputed).
- PATH1 pin/main `38522f90a0b2c1115db61d56809e2e57ec133aeb`.
- PATH2 main `d1410a13cf0c526f17ba6ae473b1139273747010`.
- Lean/mathlib 4.33.1; pins, verifier and workflow unchanged.

All 120 proof modules compile and both Lean commands exit zero. The unchanged
verifier accepts all 1356 selected reports, including 18 new declarations in
ConcreteInputPrices and ConcreteInputDecision. All 1338 preceding reports,
118 preceding proof modules and all runtime definitions are unchanged. Seventeen
initial new theorem signatures are unchanged; the input-mass helper now explicitly
retains its required representation hypothesis with include h. Axiom dependencies remain within `propext`, `Classical.choice`
and `Quot.sound`. This is a selected audit, not a census of dependency closure.
Lean ran in GitHub Actions; no local Lean verification is claimed.

See [retained audit](evidence/concrete-input-ci/audit.json).

## Complete concrete execution

`ConcreteInputDecision.runTimed` compiles the supplied native-mask formula,
prepares the supplied transition rows and coalition caches, prepares the supplied
dense Boolean label cells, then calls concrete graph construction and decision.
Each stage executes once, passes its actual returned value forward and contributes
its counter. The final wrapper adds four units. There is no supplied runtime
Listing, label callback, compiled Program, prepared model, arena, rank, cap,
predecessor graph, strategy or winner. The prepared label reader is charged
`inputLabels.read+3`, rather than an assumed unit callback price.

True is equivalent to satisfaction of the original concrete-mask ATL input;
false is equivalent to its negation. `correct_cost` certifies semantics and cost
of the same returned Boolean/counter pair. The semantic CGS, representation
agreement and label agreement are part of the theorem's typed input contract.

## Explicit source bounds

Let a be agent count, N coded formula node count, L the actual supplied Boolean
cell-list length and T the actual supplied transition cell mass. The theorem
`volume_eq_input_mass` identifies T with the CGS joint-profile volume. The source
bound is C0(a,c)+Cl(c)*L+C1(a,c)*N*T. The coefficient definitions are in
ConcreteInputPrices; model primitives retain ConcreteModel's unit convention,
while all remaining source primitive prices are explicit.

At the established unit convention (including metadata wrapper costs):

```
C0(a) = 851 + 64*a + 14*a*a
Cl = 5
C1(a) = 64539 + 13973*a + 1540*a*a + (51+32*a)*2^a
cost <= C0(a) + 5*L + C1(a)*N*T
```

The more precise separated bound keeps formula work 4*N and model preparation
(43+21*a+(51+32*a)*2^a)*T outside the construction/decision term
(64492+13952*a+1540*a*a)*N*T, with the same constant and label contributions.
Thus preprocessing is linear in T before absorption into N*T.

`runTimed_uniform` proves cost <= K(a,c)*(1+L+N*T), where
K(a,c)=C0(a,c)+Cl(c)+C1(a,c) is independent of input dimensions, formula and model.
This closes the concrete typed-input O(L+NT) source-counter composition for fixed
a and prices. It is an explicit uniform inequality, not a separate asymptotic
filter theorem. L here means dense label cells, not input bytes or bit length.
The exponential agent dependence is explicit; agents are not a free variable
hidden in the O constant. T is explicit joint-transition mass, not state count.

## Scope and remaining work

This result starts from typed concrete-mask syntax, finite dense identifiers,
state-ordered radix/successor lists and dense Boolean cells, with valid shape and
semantic agreement certificates. User-facing parsing, external-name conversion,
validation of untrusted bytes, backend allocation/copy-on-write and bit-cost
realization are outside this source model. Runtime strategy extraction, Python
reconciliation and manuscript revision are separate. No native wall-time or
byte-space certificate follows from these source counters.

The old supplied-interface pipeline and its 52111 coefficient are unchanged;
that coefficient must not replace the new concrete coefficient C1(a). Legacy
unqualified full-execution/M1 flags remain false; new explicitly scoped concrete
coded-input source flags record this closed composition. Both transition and
coalition preparation now feed the actual final concrete decision.

## Continuation

The preparation/composition step requested after 0.0.44 is complete. Next, audit
and consolidate the theorem inventory and manuscript-facing statement around
this exact finite explicit fixed-agent input contract, including parameter
comparisons and representation assumptions. A backend cost refinement or runtime
strategy extraction would be a distinct extension; do not repeat the now-closed
model/formula/label integration task. Keep PR draft and preserve PATH1/main,
pins, workflow, verifier, Python and manuscript unless separately authorized.

## Compilation history

- Source `6dfe230b833d208a17e5432ac474a41f233c635a`, CI `36701576037`: ConcreteInputPrices compiles; input-mass bridge misses its section representation hypothesis, causing downstream rewrite failure. Add include h to volume_eq_input_mass. This explicitly retains the required representation hypothesis for that helper. All runtime definitions, all 17 other statement signatures and all prior verified modules unchanged.
- Source `5ef6a401c92819ed90774bbdc88d3a544fa123cb`, CI `36702728618`: Success: all 120 proof modules compile and 1356 selected axiom reports accepted. Only include h before input-mass helper differs from the first candidate. Runtime definitions, numeric bounds, 17 other new signatures and all 118 prior modules unchanged.
