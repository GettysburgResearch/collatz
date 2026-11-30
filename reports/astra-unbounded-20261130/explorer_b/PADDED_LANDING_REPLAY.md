# Exact first-landing arithmetic replay

[The written first-landing construction](../../../research/astra-unbounded-20261130/explorer_b/FIRST_LANDING_WITH_THE_TRUE_COFACTOR_AT_TWO.md) uses imported source-qualified signed-trit, component, path, sieve and stopped-passage estimates. The true record and the large final-even-run obstruction have separate written derivations there. The ordinary all-divisor small-correction bound uses the external stopped-passage error.

Lean 4.36.0 with Std compiled [PaddedLanding.lean](../../../research/astra-unbounded-20261130/explorer_b/PaddedLanding.lean), whose raw trajectory includes genuine shortcut odd departures. The four printed dependency reports were:

| Root | What it checks | Dependencies |
| --- | --- | --- |
| PaddedLanding.evenHead | Deleting one initial even halving preserves the subsequent endpoint and odd count | propext, Quot.sound |
| PaddedLanding.dyadicPadding | Deleting an arbitrary initial dyadic factor from the genuine raw clock | propext, Quot.sound |
| PaddedLanding.distributedPadding | The two assigned factors multiply to the single padded product | propext |
| PaddedLanding.evenRunCap | A doubled centered-count bound limits the length of a final even run | propext, Quot.sound |

[The integer replay](../../../research/astra-unbounded-20261130/explorer_b/check_padded_landings.py) searches cofactors below 1,800 visiting 85 on their way to their first one, odd factors from 5 to 95 coprime to three, and ternary reserves 1, 2, 3. It checks all earlier padded-product states for each retained crossing and verifies the cofactor visits two, then one, with the exact same number of odd departures as the product at the crossing. Normal and optimized Python produced identical outputs.

| Finite quantity | Value |
| --- | ---: |
| Genuine first landings checked | 96 |
| Positive ternary allocations on both sides | 2 |
| Largest raw landing date | 47 |
| Largest ratio of product landing to its factor | 239/120 |

These counts include different representations or reserve choices. The positive asymptotic incidence and large-clock estimates are written proofs and were not compiled in Lean.
