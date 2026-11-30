# Empirical divisor-law arithmetic checks

The standard-library checker was run under ordinary Python and `python -O`. Each run gave the following exact values on the ordinary octave \((60000,120000]\), using disjoint small toy prime bands. All retained factor and complementary clocks follow the actual positive shortcut map to 1.

| Quantity | Value |
| --- | ---: |
| Ordinary inputs | 60,000 |
| Actual raw first donor landings | 6,793 |
| Ordered incidences with disjoint marked primes | 428 |
| Ordered incidences sharing a prime | 10,459 |
| Weighted first total | 706 |
| Weighted mixed total with an unweighted dummy pair | 1,212 |
| Weighted second total | 26,308 |
| Unweighted second total | 10,887 |

Direct per-integer sums agree exactly with the separately enumerated least-common-multiple incidence sums. Every disjoint instance has the stated two complementary factors. The checked donor identities use integer cross multiplication.

The four arithmetic roots compiled locally in Lean 4.36.0 with `Std`. `DivisorCofactor.sharedCofactors` and `DivisorCofactor.terminalGain` reported `propext`. `DivisorCofactor.firstHalvingWindow` and `DivisorCofactor.alignedMinimum` reported `propext`, `Classical.choice`, and `Quot.sound`. The latter root is the integer exclusion after the residue estimate, not the external residue theorem itself. The analytic sampling, passage, and limiting statements are written proofs. The small bands do not simulate the asymptotic distribution.
