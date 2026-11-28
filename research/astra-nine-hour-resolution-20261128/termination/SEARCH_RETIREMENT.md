# Exact scope of the retired termination searches

**28 November 2026, seventh checkpoint.** No complete Collatz certificate
was found. Every architecture actually searched in this packet is now
covered by a pinned external theorem, either directly or through the new
written reductions. All associated solver processes were stopped or had
already finished. The wider nine-hour research pass continues.

## Outside input and verification status

Hiroyuki Nashida's repository is pinned at
[`harappa/collatz-arctic-interpretation-barriers@de961be6671b2084ae0189a3572b674c60788456`](https://github.com/harappa/collatz-arctic-interpretation-barriers/tree/de961be6671b2084ae0189a3572b674c60788456).
The coordinator read the actual theorem statements and their proof paths
in `Nat/RankAuto.lean`, `Nat/AutoCore.lean`, `Nat/H2MainExtra.lean`,
`DPStatement.lean` and `DPFilterBZ.lean`. The repository reports Lean 4.34.1,
Mathlib 4.34.1 and only Lean's three standard axioms. **That compilation is
outsider-reported; this pass did not rebuild it.** The user expressly
permits using such external formal work with that distinction recorded.

The central statement, `Collatz.Arctic.NatQ5.Rank.noRankAuto`, rules out
any finite natural-weight automaton on the canonical binary numeral whose
nonnegative value drops by at least one at every shortcut step from an
integer at least two. It quantifies over every finite state set. There is
no additional coordinate-growth hypothesis in this statement. Transposition
gives the same statement for least-significant-first reading.

## Coverage of the actual searches

| Search | Reason to retire |
|---|---|
| Standard natural matrix interpretations of the full eleven-rule system | Nashida's dimension-free natural-matrix theorem covers the encoder's distinguished-coordinate conditions directly. |
| Reversed arctic dependency-pair interpretation, after the accepted preliminary removals | The two remaining pairs are exactly `d#a -> d#` and `d#b -> d#g`. The theorem `bz_rev_bzpos` covers both under `FirstNonneg`, the upstream encoder's condition that the first matrix entry or first affine-vector entry is nonnegative. |
| Weak natural selector, strict on all even inputs or only even inputs equal to two modulo three | The explicit time-to-next-mark function is natural-rational. A Hadamard square of the selector value pays its refill at each mark and gives an everywhere-strict natural automaton. |
| Weak natural selector, strict on all odd inputs or only odd inputs equal to two modulo three | A small positive physical logarithm and a three-residue offset give a uniform step gap. Binary length plus a finite leading-prefix lookup realizes a sufficiently close natural-rational correction. |
| Logarithmic compensation using the tested nonnegative binary append differences | An extra accumulator realizes `K V(n) - A floor(log2 n)` nonnegatively. A finite leading-prefix correction gives an everywhere-strict natural automaton. |

The last three reductions are written in
[RATIONAL_SELECTOR_SCALARIZATION.md](../analysis/RATIONAL_SELECTOR_SCALARIZATION.md).
The analytic agent and coordinator independently reconstructed their key
steps. The even-residue argument legitimately obtains its logarithmic
lower bound from the hypothetical selector's own implication of termination;
it does not assume Collatz independently. Its finite next-mark formula was
also checked on 100,000 positive starts. These new reductions are not Lean
formalizations.

This scope does not exclude every lexicographic order, every semiring,
every nonfinite-state function, every general core interpretation, or every
pipeline using other processors. It closes the specific mechanisms and
sufficient inequalities actually implemented here.

## Numerical statuses are separate from these theorems

The [seventh-checkpoint search receipt](../../../reports/astra-nine-hour-resolution-20261128/TERMINATION_SEARCH_CHECKPOINT_07.json)
retains each run's exact parameters, CNF hashes, solver hashes, accepted
matrices and independent algebraic replay. Two fixed small selector searches
returned UNSAT; no UNSAT proof was independently replayed. Two larger selector
processes were killed with exit 137 and have no mathematical outcome. Other
runs were deliberately interrupted after their scope was settled.

The development CaDiCaL build emitted an incomplete alleged SAT witness at
one stage. Independent CNF checking rejected it. The source of that solver
behavior was not established. The stable replay accepted two more preliminary
arctic stages, then reached the two externally excluded pairs. Removing those
preliminary pairs is not a partial proof of Collatz.

The published proper-subsystem control and a three-rule natural control
completed successfully. After changing the encoder driver to release its
in-memory clauses and check the retained DIMACS stream, the natural control
was replayed with stable CaDiCaL and `PYTHONHASHSEED=0`. Its exact CNF hashes
matched the earlier control. The program rejects a model unless every stored
clause is satisfied and the independently recomposed inequalities hold.

The correct development solver pin is
`e4d9bd93af444c6575a908a24da2c4130cb2a1c7`; the stable 2.1.3 pin is
`f13d74439a5b5c963ac5b02d05ce93a8098018b8`. The development pin in the
sixth JSON snapshot's top-level `solver_sources` field was a transcription
error. Its recorded binary hash and the accompanying prose were correct.
The seventh receipt corrects that field after rereading both source HEADs.
