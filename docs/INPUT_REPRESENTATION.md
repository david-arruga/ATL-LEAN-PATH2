# Input representation boundary

This note records the directed interface audit following checkpoint 0.0.28.
It does not replace the academic manuscript or claim complete input-cost closure.
The historical generic `InputDecision` entry and its theorems are unchanged.

## Interfaces actually consumed

| Interface | Current executable use | Remaining representation obligation |
| --- | --- | --- |
| `Input P (CoalitionCode Agt)` | Normalize and compile the supplied syntax once | Parse/encode atoms and coalition payloads; justify their representation prices |
| `Listing.states` | Complete no-duplicate list, with states already `Fin n` | Construct/load the list; account for any conversion from external identifiers |
| `Listing.coalitions` | Complete list of Boolean masks in the inherited listing contract | Supply an executable finite-mask enumeration without silently treating an arbitrary function as constant-cost |
| `Listing.moves A s` | Fetch a coalition move list during vertex construction and response generation | Generate/cache complete no-duplicate lists and justify lookup and code-access prices |
| `letter s p` | Evaluate atoms during support construction | The new dense-label entry prepares a cell array and charges its actual arithmetic/read wrapper |
| `C.tau s (combineCodes ... )` | Compute response destinations during indexed-edge generation | Represent joint profiles and successors explicitly; account for indexing and transition lookup |
| Array and natural-number primitives | Prices passed through construction and solving | Realize the stated abstract prices in a specified backend/word model |

`CoalitionCode Agt` is a Boolean-valued function. `CoalitionMoveCode C A s`
is a dependent function returning a legal local move for each selected agent.
The existing semantic finiteness proofs do not by themselves specify the cost
of obtaining these functions or evaluating them. Likewise `Listing.moves` and
`C.tau` are not implementation-cost certificates merely because Lean accepts
their types.

For a fixed number of agents, a finite-mask representation and mixed-radix
joint-profile indexing are candidate next steps. Their enumeration, decoding,
lookup and preparation bounds still require implementation and proof. This
note does not mark that candidate design as verified, and does not assume
unit-time access for a growing number of agents.

### Candidate sizing for the next move component (not Lean-checked here)

For `a` agents and positive local move counts `d_i(s)`, let
`D_s = product_i d_i(s)`. A complete enumeration for one coalition has
`product_{i in A} d_i(s)` entries. Summing over all coalitions gives

```
sum_A product_{i in A} d_i(s) = product_i (1+d_i(s)) <= 2^a * D_s.
```

The equality follows by expanding the product and choosing either `1` or
`d_i(s)` at each factor; positivity gives `1+d_i(s) <= 2*d_i(s)` for the
inequality. Thus explicit lists for all coalitions have at most `2^a*T`
entries across states. Materializing an `a`-coordinate code per entry also
has an agent-count factor. This is a written cardinality calculation only,
not yet a bound for an implemented enumerator. Fixed `a` would make these
factors constants; a growing `a` would not.

A candidate transition input stores one successor per full joint profile,
with state offsets and mixed-radix profile addresses. The corresponding next
proof obligations are inverse encoding/decoding, valid addresses, exact
complete no-duplicate enumeration, semantic agreement with `combineCodes`
and `C.tau`, and counters for preparing/reading the actual returned tables.
Output size alone does not establish any of those execution-cost claims.

## First concrete component: dense Boolean labels

`DenseInputTable.Raw X n k` is a row-major list of exactly `n*k` cells.
Its shape proof is an admissible-input certificate, not a new runtime validator.
The generic table supports any cell type; `LabelInputDecision` instantiates it
with Boolean cells and propositions represented by `Fin k`.

`fillTimed` traverses the input list once and pushes cells in order into an
array reserved once. `prepareTimed` returns the actual array together with its
counter. Its proof fields preserve cell order and shape and erase at runtime.
The array reader computes `s*k+p` and makes one proved-valid access. It has no
fallback cell and does not search the original list. Empty column counts are
allowed; the query type then has no inhabitants.

`Raw.read` specifies the meaning of an input cell using a list access. It appears
on the semantic side of the theorems only; the composed runtime callback uses
the prepared array. Equality in a proof is not an instruction to replace that
array with the specification's list reader.

`LabelInputDecision.runTimed` prepares labels once and passes the returned
table's actual reader to `InputDecision.runTimed`. It charges both executions
plus one wrapper operation. `prices` replaces the nested label-query charge
with `array.read+3`, which is the exact counter of `queryTimed`; all other
primitive prices are retained. At unit array prices a query therefore costs
four source units. The change in the composed coefficient comes from paying
that wrapper, not from changing the solver or its semantic theorem.

For a raw label matrix representing `C.labeling`, the new entry proves both
Boolean outcomes and a bound for the same result. Its dense alphabet is an
additional executable entry; the earlier arbitrary-`P` theorems remain intact.
A representation/renaming theorem from arbitrary external proposition names
is not supplied by this component.

## What the input-size term means

Write `L_labels = n*k`, the number of explicitly supplied Boolean cells.
Preparation costs `3+(reserveCell+push+3)*L_labels`; a query costs `read+3`.
With unit array prices, the composed bound is

```
807 + 5*L_labels + 52111*N*T.
```

The previous bound `803+52051*N*T` remains valid for its earlier entry and
earlier callback-price convention. The two bounds describe different charged
executions; the new bound includes label preparation and the concrete reader.

`L_labels` is not yet the full encoded input size `L`. This is a dense-input
contract: converting sparse labels to the full matrix is not claimed linear
in the sparse file size. Reading/parsing external bytes, checking malformed
inputs, dense-state/proposition conversion, movement tables and transition
preparation remain open. A subsequent complete representation must define
its own size and prove how all supplied components contribute to it.

## Continuation

Keep the same actual-data discipline for move and transition preparation:
construct the data, prove correspondence, charge preparation/access, and pass
that returned representation to the decision that consumes it. Do not add a
cost for an unrelated preparation expression while retaining an arbitrary
unpriced callback. Runtime strategy extraction and manuscript reconciliation
are separate obligations. No whole-execution or native-runtime certificate
is asserted by this component.
