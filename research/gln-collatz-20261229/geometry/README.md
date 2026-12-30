# Geometry pass

**Explore · PROPOSED, for independent review.** No completed
Collatz proof or disproof. All references into the two repositories
are pinned to the snapshots used in this pass. The source reading
does not certify the advertised results of the Lean repository.
None of those advertised results is assumed for Collatz.

## Most useful next entry points

Write $Sx=(3x+1)/2^{g(x)}$ on positive odd integers, with
$g(x)$ the exact valuation, $B_n(x)$ the sum of the first
$n$ gaps and $\chi(x)=(x\bmod3)-1$. Each clock test below
uses signs at the **initial** odd integer. A positive part
is taken after the indicated grouping. The proposed theorems
prove lower bounds under failure and vanishing under convergence.
A separate proof of vanishing would be needed to close the problem.

| File | What is retained | Main claim |
|---|---|---|
| [Raw.md](Raw.md) | Total $B_n$ and a one-place shift, no endpoint | Under failure the time-averaged positive discrepancy exceeds $.001/M$ for minimum failure $M$. This is a good first proof to check. |
| [Bands.md](Bands.md) | One raw clock and $\chi$, terminal value only in the lower-band weight | The lower band detects escapes and the upper band detects nonstandard cycles. A fixed odd launch of residue 2 witnesses either type at its own clock. |
| [Phases.md](Phases.md) | A single column of the unshifted clock at a specified slope | Each nonstandard cycle slope forces a positive limit on a progression of dates. The proof treats all cycles of that slope together. |
| [Average.md](Average.md) | A binned moving average of the clock and $\chi$, no endpoint | Failure forces a lower limit above $.003/M$ without averaging the final statistics in time. |
| [Scalar.md](Scalar.md) | Equal-date, equal-clock classes or a common scalar compression | The signed harmonic trit forces a positive discrepancy above $.07/M$ in each failing component. |
| [Green.md](Green.md) | Both unit columns on the same classes | Alternative argument via a homogeneous Green kernel. Supplies the label definitions and octave estimate (59). |

The connection to [OneTrit §5](../individual/OneTrit.md) is
closest in Scalar and Green. The lower bounds for Abel sums
in those notes, Average and Raw are elementary. Passing to
ordinary size order uses the uniform summability of the signed
trit columns on large octaves. See [TritMix.md](TritMix.md)
and [Columns.md](../individual/Columns.md) for the exact input.
Harmonic weights on small ordinary starts remain visible.

## Independent directions

| File | Purpose |
|---|---|
| [SourceRoutes.md](SourceRoutes.md) | Source map into code congruences, specialization, exact returns, ranks and positivity in constantterm/gln. |
| [PowerWindows.md](PowerWindows.md) | Conditional Fourier coefficients through full turns of powers, with an incomplete-turn extension. |
| [TwoSides.md](TwoSides.md) and [SamePoint.md](SamePoint.md) | Consequences for moving binary and ternary digits on long, distinct trajectories in a fixed strip. The second experiment tests both at a common integer. |
| [TritBoundary.md](TritBoundary.md) and [TritMix.md](TritMix.md) | Unit-modulus trit eigenfunctionals at the boundary with ordinary positive representatives. Their atoms are exactly weights on escapes. |
| [ClockMass.md](ClockMass.md) | Positive renewal law retaining both clock coordinates on escaping components, including the whole discrete histogram in a remote grade. |
| [Quarter.md](Quarter.md) | Shifted price envelopes, equal-grade rivals at a peak and forced grade reversal at a switch. |
| [ReverseGaps.md](ReverseGaps.md) and [Forecast.md](Forecast.md) | Count exponent $.4969$ for gap pairs of opposite parity chosen using upcoming gaps, and a lower bound on errors predicting the preceding gap. Requires the arithmetic input specified there. |
| [Attempts.md](Attempts.md) | Counterexamples to shortcuts, an explicit longer launch replacement and additional directions not completed. |

## Reproduction

Run these from this directory with Python 3, assertions enabled,
and a C++17 compiler. The default Python checks require only
the standard library. The optional floating-point linear program
described in TritBoundary is separate.

```sh
for f in check_*.py; do python3 -B "$f" || exit 1; done
g++ -std=c++17 -O3 -Wall -Wextra -pedantic check_records.cpp -o /tmp/collatz-raw-records
/tmp/collatz-raw-records
```

The checks cover the finite constants, first-drop computations
and selected exact identities and examples. In particular
[check_renewal.py](check_renewal.py) compares the clock
recursion against direct inverse enumeration on finite sets. They do not verify
the asymptotic proofs, the prior analytic inputs or any Lean
development.
