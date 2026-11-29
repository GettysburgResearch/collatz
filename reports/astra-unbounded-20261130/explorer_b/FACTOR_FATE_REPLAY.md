# Near-equal factor fate arithmetic

Locally compiled on 2026-11-29 with Lean 4.36.0 and its standard library.

```sh
lean research/astra-unbounded-20261130/explorer_b/FactorFateIdentity.lean
```

The output gave no axioms for
`NearEqualFactors.mismatchIndicator`, and only `propext, Quot.sound`
for `NearEqualFactors.mismatchMass`. These statements check the
three-bit identity and its integral-mass aggregation. The near-equal
prime estimates, increase from scalar discrepancies to total variation,
clock transfer, and equivalence with convergence have written proofs.
No analytic statement in this paper was locally formalized.
