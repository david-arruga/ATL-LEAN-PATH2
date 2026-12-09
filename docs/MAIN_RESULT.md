# PATH2 main result and exact proof contract

This is the consolidated mathematical contract used by the current
[reading guide](READING_GUIDE.md). Its formal results remain in force.
References below to manuscript/Python versions and publication tasks record
their status on the consolidation date; current repository reproduction is
documented in [VERIFY.md](VERIFY.md).

Consolidated on 30 September 2026, documentation checkpoint **0.0.46**.
The Lean result remains checkpoint **0.0.45**, source
`5ef6a401c92819ed90774bbdc88d3a544fa123cb`, verified by
[CI 36702728618](https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/36702728618).
This consolidation adds no Lean theorem and requires no new compilation.
All 120 proof modules and 1,356 selected axiom reports remain unchanged.

## Main statement for the paper

For a finite concurrent game structure represented by explicit joint-transition
rows and a dense Boolean labeling table, and an ATL formula represented by typed
syntax with concrete coalition masks, PATH2 returns a Boolean equivalent to ATL
satisfaction at the designated initial state. Its execution compiles the formula,
prepares the model and label tables, constructs an indexed game, and solves that
game. The returned source-operation counter includes all these stages and is
bounded by **O(L + NT)** for fixed agent count and fixed source-operation prices.
Here N is formula node count, T is the number of explicit joint-transition cells,
and L is the number of dense Boolean label cells. Correctness and the explicit
counter inequality for the same returned result are checked in Lean.

This is the finite decision theorem. The separate compiler theorem preserves ATL
meaning on arbitrary state types, including infinite state spaces, with finitely
many agents and finite nonempty local action sets as in the inherited CGS type.
It does not supply a terminating decision procedure for infinite models.

## Quantified input contract

| Parameter or premise | Meaning | Where it is expressed |
| --- | --- | --- |
| `C : CGS (Fin k) (Fin a) (Fin n)` | Finite indexed propositions, agents and states; designated initial state, positive finite local action counts and deterministic total transition function | Pinned PATH1 `CGS`; concrete entry signature |
| `f : Input (Fin k) (Mask a)` | Typed ATL syntax; coalition masks have exactly a coordinates | Pinned `ATLExecutable.Input`; concrete entry signature |
| `raw : TransitionDirectory.Raw (Fin n) a n` | State-ordered rows of local action counts and joint-profile successors, with valid lengths | `TransitionDirectory.Raw` and `Row` |
| `h : TransitionDirectoryCGS.Represents C raw` | Row shapes and every encoded transition agree with C | `shape_eq` and `transition_eq` |
| `cells : DenseInputTable.Raw Bool n k` | Row-major Boolean cell list of length n times k | `cells.length_ok` |
| `hlabels` | Each Boolean cell is true exactly when C labels that state with that proposition | Premise of final correctness theorems |
| `c : ConcreteInputPrices.Prices` | Declared source-operation prices; model preparation keeps its existing unit convention | Counter definitions and bounds |

The mathematical CGS parameter and its initial state remain in the Lean API.
The representation premises certify the meaning of the supplied data; they do
not assume that the formula holds or supply a winning answer. Proof construction
and validation of arbitrary external input files are not charged runtime stages.
The API consumes typed data, rather than bytes or textual formulas.

The syntax includes truth, falsity, propositions, unrestricted negation,
disjunction, and the strategic next, globally and until constructors. This is
the implemented ATL syntax, not an ATL* model-checking claim.

## Two distinct semantic results

### Formula compilation

For `f : Input P (Mask a)`, let p be the Program returned by
`InputCompiler.compileTimed f`. Its value equals `compileInput f`. With concrete
mask decoding and complement, the ACG denoted by p accepts from state s exactly
when the original input meaning holds at s. This semantic claim has no finite
state-space premise. `MaskProgram.prepareTimed_accepts_iff` states it for the
same compiled Program inside the separately prepared indexed bundle.

The compiler counter is at most **1 + 4N**. The signed Program has at most **4N**
states (`2 * p.store.next <= 4N`). These are separate cost and size claims.
`programACG` is a semantic interpretation of the executable Program; these
results do not claim that a textual or fully expanded automaton transition
table is separately materialized in linear time.

### Finite decision and total source counter

Under the input contract above, write

```lean
result := Path2.ConcreteInputDecision.runTimed C c raw h cells f
```

Then `result.1 = true` iff C satisfies `inputMeaning` of f at `C.s0`, and
`result.1 = false` iff it does not. The same `result.2` satisfies the explicit
bound below. These are the existing declarations
`Path2.ConcreteInputDecision.correct_cost`,
`Path2.ConcreteInputDecision.unit_correct_cost` and
`Path2.ConcreteInputDecision.runTimed_false_iff_not_models`.

No compiled Program, prepared model, graph, cap, rank table, predecessor graph,
strategy or winner is supplied to this entry. Formula/model/label preparation
is performed inside it. The dense reader and concrete move/transition operations
are installed internally; the old supplied-interface entry remains a separate
API with its original assumptions.

## Parameters and explicit bound

Use the following meanings consistently throughout the paper:

| Symbol | Exact quantity |
| --- | --- |
| a | Number of agents |
| n | Number of states |
| k | Number of indexed propositions |
| N | `inputNodeCount f` |
| L | `cells.cells.length = n * k` |
| T | `TransitionDirectory.mass raw.rows = sum_s product_i C.num_moves i s` |
| V | Number of indexed game vertices |
| M | Number of stored edge occurrences, including multiplicities |
| B | Number of generated priority buckets |

For the established unit convention, the **same-result** bound is

\[
\begin{aligned}
\mathrm{cost} \le{}& 851+64a+14a^2+5L\\
 &+\bigl(64539+13973a+1540a^2+(51+32a)2^a\bigr)NT.
\end{aligned}
\]

The checked separated inequality is more informative when a varies:

\[
\begin{aligned}
\mathrm{cost} \le{}&851+64a+14a^2+5L+4N\\
 &+\bigl(43+21a+(51+32a)2^a\bigr)T\\
 &+\bigl(64492+13952a+1540a^2\bigr)NT.
\end{aligned}
\]

Thus the coalition-cache exponential occurs in model preparation, before the
looser aggregation into NT. The general theorem uses C0(a,c), Cl(c), C1(a,c).
`runTimed_uniform` explicitly proves `cost <= K(a,c)*(1+L+N*T)`, where K depends
only on agents and prices. N and T are positive for these inputs, so this is the
claimed O(L+NT) source bound. The checked statement is a uniform inequality;
no additional `Asymptotics.IsBigO` declaration is being claimed.

The graph bounds are `V <= 92*N*T+2`, `M <= 440*N*T+4` and `B <= 2*N+6`.
The inherited unit solver/answer bound is `31+53*V+27*M+25*B`; the concrete
solver has exact value/counter refinement to that solver. Multiple priority
phases share the queue and counters, so their aggregate bound does not multiply
the graph size by the number of priority levels.

The historical `52111` coefficient belongs to an earlier supplied-model entry.
It is not the coefficient of the complete concrete input entry. All constants
here are conservative counter bounds, not benchmarks or optimal constants.

## Proof chain and traceability

| Link | Selected Lean evidence | Role |
| --- | --- | --- |
| Original formula to ACG meaning | `Path2.MaskProgram.prepareTimed_accepts_iff` | Correct compilation at every state; arbitrary state type |
| Concrete masks to the semantic Program | `Path2.MaskProgram.compiled_erasure`; `Path2.MaskInput.mapped_meaning` | Representation agreement used in proofs |
| Shared acceptance game to origin game | `Path2.OriginGame.origin_shared_win_iff` | Two-way winning-region transport |
| Büchi objective to weak objective | `Path2.OriginWeakGame.origin_objective_iff_weak` | Same legal plays; bounded nondecreasing priorities |
| Constructed indexed game to ACG acceptance | `Path2.ConstructedWeakGame.initial_win_iff_accepts` | Indexed graph has the required acceptance meaning |
| Actual graph and stored data | `Path2.ConcreteEdges.prepareTimed_correspondence`; `Path2.ConcreteSolverData.prepared_pred_mass` | Concrete edges and predecessor multiplicities |
| Native solver to both winning regions | `Path2.ConcreteDecision.label_true_iff_wins`; `Path2.ConcreteDecision.label_false_iff_wins`; `Path2.ConcreteDecision.labelledTimed_all_assigned` | Every vertex receives the correct winner |
| Native solver to checked solver | `Path2.ConcreteDecision.runTimed_refines` | Exact Boolean and counter agreement |
| Typed input to correct decision and total counter | `Path2.ConcreteInputDecision.correct_cost`; `Path2.ConcreteInputDecision.unit_correct_cost` | Complete stage composition for the same result |

The linear solver exploits the weak structure of the constructed game. This is
not a claim that arbitrary Büchi or parity games can be solved in linear time.
The ACG Büchi interpretation and the weak-game solving objective are connected
by proved equivalences; they should both be described in the paper.

The machine-readable [claim map](MAIN_RESULT_CLAIMS.json) records the supporting
declarations, source paths and their selected axiom reports. It is a traceability
audit of existing results, not a new proof or a full dependency-closure census.

## Cost-model boundary and manuscript wording

The Lean theorems bound the instrumented counter returned alongside the result.
They also prove that this result has the intended semantics. Source inspection
and the component equations document how operations are charged. A refinement
to a particular allocator, compiler backend, heap model or bit-operation machine
is a distinct result and is not supplied by the counter theorem alone.

Use **“verified source-operation bound under the stated primitive-price model”**.
Avoid “verified CPU running time”, “bit complexity”, or a bound on total peak
memory. Arrays, natural-number arithmetic and fixed-size record operations keep
the explicit model used by the component counters.

Use **“fixed number of agents; explicit joint-transition representation”**.
Do not silently identify T with the number of states, treat a as a varying input
hidden in a constant, or transfer this bound to a compact/factored transition
representation. With two actions per agent, one state already has 2^a joint
profiles. L is a dense label-cell count, rather than a sparse labeling size or
the bit length of an input file. A comparison with O(|formula|*|model|) in another
work must first align these representations and size measures; no optimality or
novelty claim is established by this audit.

## Closed result and remaining deliverables

| Item | Current status |
| --- | --- |
| ATL-to-ACG semantic correctness and linear Program size/compiler counter | Checked with the stated separate contracts |
| Finite concrete input to final ATL Boolean | Checked |
| Complete formula/model/label preparation plus construction/solving source counter | Checked at 0.0.45 |
| Paper-facing theorem statement and declaration map | Consolidated here at documentation checkpoint 0.0.46 |
| Runtime strategy extraction | Separate extension; proofs supply existence of winning strategies |
| Parser, identifier conversion and untrusted-input validation | Outside the typed input contract |
| Backend, allocation/COW and bit-cost refinement | Outside the source-counter contract |
| Matching Python implementation, benchmarks and revised manuscript | Not delivered by the Lean result; existing versions remain unchanged |

The legacy unqualified `m1_complete` and `whole_execution_cost_certificate`
flags remain false. They must not be used to describe input integration as still
pending: the scoped `concrete_coded_input_source_cost_checked` flag is true.
This audit does not redefine the historical manuscript milestone or certify
the old manuscript/Python implementation. The next publication task is to align
the mathematical presentation and implementation with this precise statement.

See the [checked implementation checkpoint](CHECKPOINT_2026_09_30_CONCRETE_INPUT.md),
[selected proof audit](evidence/concrete-input-ci/audit.json), and
[documentation audit checkpoint](CHECKPOINT_2026_09_30_MAIN_RESULT.md).
