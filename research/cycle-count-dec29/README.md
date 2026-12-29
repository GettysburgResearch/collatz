# Positive cycles, affine sums and parity words

**PROPOSED research, 29 December 2026.** No conclusion that every
positive orbit reaches one. The map is the ordinary shortcut
$T(2x)=x,\ T(2x+1)=3x+2$, unless a note explicitly takes
signed rational states or a random Syracuse law. A simple
segment has no repeated state, endpoints included. A cycle
period is the least shortcut period. Logs are binary except
where specified.

## Strongest claims to check first

| Note | Claim | Boundary |
|---|---|---|
| [Closing](Closing.md) | Polynomial numerator concentration at every closing divisor for positive rational cycles, at the full denominator for either sign. The central inequality is also in [Lean](Closing.lean). | A zero residue can still contain the rotations of an entire integer cycle. [Resonance](Resonance.md) shows positivity alone fails, extending El Jaouhari's construction. |
| [General](General.md) | Outside $O_\delta(d^9)$ powers of two $M$, each nondegenerate length-$d$ relation between signed two-prime terms of magnitude $\le2^M$ has a bound on every pair in terms of the total coefficient height. | Counts scales. It does not bound the largest exceptional scale. |
| [Pieces](Pieces.md) | At least $\gg(\delta\log F)^{10/9}$ discrepancies at every shift up to $F^{1-\delta}$ on sufficiently long escape prefixes. Positive cycles with $m$ minima have period $\le\exp(O(m^{9/10}))$. | Requires distinct ordinary states in the finite estimates. |
| [Quantitative](Quantitative.md) | Every simple trajectory from $x\le2^{Cn}$ needs $>An$ different length-$n$ parity factors by time $D_CA^2n$, except at at most $2^{K_CA}$ dyadic lengths. Also true at all sufficiently large lengths for fixed parameters. | The whole-word divergence for escapes was already stated in [rStation 173 v1][LW]. Here the finite assertions allow small states, and give a rate at almost all dyadic lengths. |
| [Fourier](Fourier.md) and [Rates](Rates.md) | **SOURCE-QUALIFIED.** With the black-triangle results cited there, obtain $\exp(-c(\log n)^{2+1/9})$ for Tao's primitive Syracuse characters. | This is about a probability distribution. No estimate for an individual ordinary orbit follows here. |

All the displayed complexity and cycle lower bounds allow
high-complexity counterexamples. The missing step for cycles
is to exclude the full-denominator zero residue for primitive
positive words other than the known cycle. For escapes we have
no upper bound conflicting with the factor or shift estimates.

## Proof routes

1. [Gap](Gap.md) gives integral exterior columns and additive
   weights. [Balance](Balance.md) controls the loss of dimension
   in a space of polynomials with bounded diagonal weights.
   [Polynomial](Polynomial.md) and [Scales](Scales.md) give the
   initial $O(d^{14})$ count via the cited Evertse–Ferretti grid
   lemma. [Orbits](Orbits.md) spells out its consequences and
   the external two-logarithm estimate used for cycles.
2. [Positive](Positive.md) and [Signed](Signed.md) adapt the
   size and gap estimates. [Variance](Variance.md) is an
   optional sharpening of the polynomial argument, with
   exponents collected in [Rates](Rates.md).
   [Elimination](Elimination.md) allows signed relations in
   [General](General.md). Without the variance refinement the
   latter uses $O_\delta(d^{12})$ scales.
3. [Moving](Moving.md) adapts the baseline polynomial argument
   to varying rational forms. [Translate](Translate.md) uses
   common pivot columns at both primes to charge each distinct
   affine coefficient once under a real inequality.
   [Minimizers](Minimizers.md) controls the number and cost of
   blocks on low-complexity segments. These give
   [Quantitative](Quantitative.md). Its qualitative variant
   uses only the ordinary $p$-adic Subspace Theorem as external
   Diophantine input for the local assertion.
4. An alternative qualitative route is
   [Dictionary](Dictionary.md), [Factors](Factors.md),
   [Synchronization](Synchronization.md) and
   [Superlinear](Superlinear.md). This uses a separate
   unit-equation theorem and no quantitative machinery.
   Earlier exponents and weaker finite statements are
   retained to separate these dependencies.

## Local checks

Run from this directory with Lean 4.24 and standard-library
Python, with assertions enabled.

- `lean Closing.lean` checks the formal closing bound only.
- `python -X utf8 -B check.py` tests small words, the resonance
  arithmetic, exterior pivots and representation traces.
- `python -X utf8 -B check_factors.py` tests small signed
  orbits, reduced-size windows in the mark construction and
  common pivot minors.

The finite scripts do not verify asymptotic claims.

[LW]: https://rstation.ai/problems/collatz/papers/173
