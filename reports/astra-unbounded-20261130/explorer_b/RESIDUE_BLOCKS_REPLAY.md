# Local residue-word arithmetic replay

Lean 4.36.0 compiled [ResidueBlocks.lean](../../../research/astra-unbounded-20261130/explorer_b/ResidueBlocks.lean) with warnings as errors into a fresh directory. A second invocation imported its object file in isolation and printed these four axioms reports.

| Root | Printed dependencies |
|---|---|
| `Collatz.Unbounded.ResidueBlocks.oddPowThree` | `propext`, `Quot.sound` |
| `Collatz.Unbounded.ResidueBlocks.gradeNumeratorInject` | `propext`, `Classical.choice`, `Quot.sound` |
| `Collatz.Unbounded.ResidueBlocks.numeratorRange` | `propext`, `Quot.sound` |
| `Collatz.Unbounded.ResidueBlocks.ternaryTranslation` | `propext`, `Quot.sound` |

Both normal and optimized Python returned identical output for [the finite checker](../../../research/astra-unbounded-20261130/explorer_b/check_residue_blocks.py).

```text
native words 16383, two-step modular comparisons 8007, short modular transition rows 159, full physical progressions 1016
```

The compiled roots cover numerator range, injection and the arithmetic ternary translation identity. The modular spectral gap, visit-time estimates, ordinary source comparison and fixed-ray conclusions in [the manuscript](../../../research/astra-unbounded-20261130/explorer_b/DIVISOR_SCALE_ON_TWO_INDEPENDENT_INVERSE_RAYS.md) remain written proofs.
