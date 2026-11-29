# Explorer B handoff, 29 November 2026

Ordinary convergence is open. The final result concerns actual
positive integers on both sides, and includes both possible types of
counterexample. The last scientific commit is
`be6b9e5946c258abfbfc8c378f676dbfcb42f6ce`.
All results below are written proofs except where a finite machine
check or an outside result is specified.

## The ordinary inverse tree

Let \(D_x(N)\) be the minimum insertion/deletion/substitution distance
from the first \(N\) shortcut parity bits of \(x\) to the native
parity word of **any positive integer path ending at 1**, over all
starting heights and path lengths.

| Native behavior | Consequence for the complete inverse tree |
| --- | --- |
| \(x\) reaches 1 | \(D_x(N)\le1\) at every sufficiently large date. |
| \(x\) escapes | Along the unbounded sequence of height-record dates, \(\liminf D_x(N)/\sqrt{N}\ge(2+\log_23)^{-1/2}\). The same bound holds for \(\max_{t\le N}D_x(t)/\sqrt N\) over all large \(N\). Every prefix is at least logarithmically distant. |
| \(x\) eventually enters a nonstandard cycle of minimum \(h\) | \(\liminf D_x(N)/\log N\ge [\log(P\log2/(k\log 3))]^{-1}\ge3h\log 3\), where \(P,k\) are the raw period and odd count. |

Thus \(\limsup D_x(N)/\log N<3\log3\) for every \(x\) is equivalent to
ordinary convergence. No argument in this pass establishes that
covering inequality. In particular, a residue lift with a large
terminal height or a rational periodic shadow of large denominator
cannot be substituted for a positive integer path ending at 1.
The full proof also gives a quantitative actual meeting criterion
against arbitrary signed rational paths and low endpoint heights.
[Ordinary edit-distance proof](../../../research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md)

The absolute reciprocal bound for every finite simple native path is
derived there from the effective translated-interval compression
theorem of Weaver, P28 v3, Theorem 1, eq. (2), by discarding the final
\(j^2\) dates on octave \(j\). A purely elementary harmonic fallback
loses an additive \(O(\log N)\) in the cap and still yields the
asymptotic square-root conclusion. The only locally formalized
part of this last paper is its two denominator-cleared backward
one-step inequalities, checked in Lean 4.36.0 with Std. The full
alignment, reciprocal argument, cycle recurrence and consequences
are written arguments.
[Primary compression theorem](https://rstation.ai/problems/collatz/papers/28/v3)
and [local Lean source](../../../research/astra-open-horizon-20261129/explorer_b/OrdinaryEditCap.lean).

## Additional load-bearing results of this lane

* Exact-grade Collatz numerators are relatively pointwise uniform
  simultaneously at every growing conductor satisfying
  \(n\gg_\delta\log d\log\log d\), \((d,6)=1\). At every full
  relation modulus \(|2^n-3^k|\) of exponential size the **whole gcd
  distribution** is within stretched-exponentially small total
  variation of the uniform residue model. Generic exponential prime
  conductors reach the entropy threshold in mean total variation.
  The absolute gcd error can exceed the exceptional \(1/|\Delta|\)
  count needed to settle integer cycles, and generic primes can omit
  the deterministic divisors of an individual relation.
  [Growing mixing](../../../research/astra-open-horizon-20261129/explorer_b/GROWING_DIVISOR_MIXING.md),
  [complete gcd law](../../../research/astra-open-horizon-20261129/explorer_b/COMPLETE_RELATION_GCD_LAW.md)
  and [entropy threshold](../../../research/astra-open-horizon-20261129/explorer_b/ENTROPY_SCALE_PRIME_CONDUCTORS.md).
* Actual ordinary prime recurrence was proved on almost every
  appropriate **single fixed-root inverse ray**, with prescribed
  reduced prime congruences, using the outside RH/GRH input
  specified in that packet. A's companion upgrades this to nested
  exact prime-quotient chains. These fixed-root laws do not give
  prime recurrence on an arbitrarily designated forward escaping
  trunk. Prime finite-horizon parity transfer, a near-square-root
  predecessor sieve and all-prime upper spacing were separately
  established without the RH lower-bound input.
  [Prime-ray proof, commit 2a78ef5e](../../../research/astra-open-horizon-20261129/explorer_b/PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md).
* Actual color labels have fixed-order nilsequence and Gowers
  uniformity, two-weight multiplicative rectangle decorrelation, and
  further balanced ordinary product symmetries. These can hold
  for a genuine nonconstant finite-defect label such as visiting 5.
  Source-preserving clock descent and recurrent affine sections give
  exact product information, but eventually selected ordinary
  endpoints need not carry a fresh interval distribution.
  The two relevant cutoffs are `44dea398` and `67ac1a93`.
* Arbitrary signed periodic words with polynomial denominators are
  mutually Hamming-separated even across different cycles and grades.
  Proper prefixes of an ordinary positive cycle have exponentially
  large periodic denominator from the minimum phase, before the
  exact return to denominator one. One-bit and fixed-grade two-bit
  changes of an exact returning word have quantitative separation.
  Local finite checks and the proofs are pinned at `f4329f20` and
  `4be5e437`. No second low-denominator neighbor is forced.
  [Return boundary](../../../research/astra-open-horizon-20261129/explorer_b/RETURN_WORD_DENOMINATOR_ISOLATION.md)
  and [signed words](../../../research/astra-open-horizon-20261129/explorer_b/SIGNED_PERIODIC_WORD_SEPARATION.md).

For the prime results that use it, the shorter RH and Dirichlet-GRH
Lean project was reported compiled and checked externally, at
`72fead102f663d5c7a407964a13dc0cf9d977207`. This lane did not
rebuild that project. Its theorem is separate from the locally
compiled finite kernels and is not an input to the final inverse-tree
criterion, complete gcd law, or generic arithmetic conductor estimates.
[MIT statement and verification record](https://math.mit.edu/~drew/shortgrh/).
