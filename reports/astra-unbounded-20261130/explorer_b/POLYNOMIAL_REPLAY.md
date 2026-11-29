# Polynomial and consecutive-prime checkpoint

The infinite estimates in the [polynomial theorem](../../../research/astra-unbounded-20261130/explorer_b/POLYNOMIAL_FUSION.md)
and the [prime-table theorem](../../../research/astra-unbounded-20261130/explorer_b/CONSECUTIVE_PRIME_PRODUCT_TABLES.md)
are written arguments. The only Collatz estimate they import is the
oriented absorption theorem in PR146, frozen at
0410811710af2f7da71522ec67233528048adb9a.

Locally invoked Lean 4.36.0 with Std on `PolynomialFusion.lean`. Exit
code 0. The six roots in namespace `Collatz.Unbounded.PolynomialFusion`
are `polynomialSecant`, `oddSecant`, `taylor`, `criticalExpansion`,
`midpointSquare`, and `equalSum`. Each printed its dependencies as
`[propext, Classical.choice, Quot.sound]`. They prove the indicated
integer polynomial identities; the concentration, sieve and limiting
arguments are outside this Lean file.

Locally invoked Python on `check_polynomial_fusion.py`. Across six
explicit polynomials, including repeated roots and moving-sized
coefficients, it checked 48 critical-tail congruences, 44 derivative
strata, 2,816 high-digit images, and 9,216 pairs of lifts at seven
steps. In 1,373 of the last trials the first lift had a counted merger;
the second lift then had the same merger every time.

The 1,500 successive prime pairs beginning at 100,003 and ending at
117,563 supplied 27 counted midpoint-square mergers at clock 10,
139 at clock 30, and 293 at clock 70. These are finite observations.
They illustrate that the large-height theorem need not yield a
large observed proportion at these small clocks and heights.
The exact commands from the repository root are

```sh
lean research/astra-unbounded-20261130/explorer_b/PolynomialFusion.lean
python -B research/astra-unbounded-20261130/explorer_b/check_polynomial_fusion.py
```

An ordinary closing step is still absent. PR224's guarantee for
bad components counts products with much larger admissible factor
gaps. No hitting estimate here places an arbitrary component on the
midpoint-square sample.
