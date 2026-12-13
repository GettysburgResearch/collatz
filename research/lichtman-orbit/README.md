# Orbit spectra and scattered observations

**OPEN.** We consider the shortcut Collatz map $T(2m)=m$,
$T(2m+1)=3m+2$ on positive integers. The goal is to prove that
every orbit reaches 1, or verify a counterexample. Every result
here is proposed for review.

* [Radial singularities](RADIAL.md) studies power series with
  nonnegative integer trit counts. One escaping start forces a
  natural boundary for every sufficiently large integer moment.
  An exponential upper bound at the second moment would settle
  full convergence with the included check through $2^{20}$.
  The bound is open. Run `python -B check_radial.py` for the
  finite identities and descent check.
* [Leading ternary digits](LEADING.md) gives a positive first-crossing
  criterion for full convergence. The number of leading 1s in each
  successive pair of inputs minus one is either zero or one.
  One prescribed crossing date and level recovers the logarithmic
  density of all failures, including both extra cycles and escape.
  The finite crossing and open-interval identity, and monotonicity,
  are checked in [Leading.lean](Leading.lean). The limit is a
  written argument using the signed estimates of PR 237.
* [One grade per trit address](BAND.md) gives a finite nonnegative
  integer test for escape. At $X=n$ sum the absolute differences
  $|3N_{n+2}(k+1,y)-4N_n(k,y)|$ of modular counts, at the sole
  grade with $X\le 2^ny/3^k<3X$ at each y. The proposed asymptotic
  at scale $X/\log X$ has a coefficient positive exactly when
  a positive orbit escapes. More generally the note gives a
  transition formula for every fixed finite combination of shifts,
  with $X,n$ tending to infinity at arbitrary relative rates.
  Run `python -B check_band.py` here for the finite identities.
* [Two-coordinate spectrum](PRESSURE.md) gives a limit of finite
  rational square sums, using all positive endpoints and the ordinary
  reciprocal weight. It is zero exactly when every positive start
  converges. Joint time and grade translates give a measure whose
  singular part detects extra cycles and whose absolutely continuous
  part detects escaping components. [Two filters](FILTERS.md) recover
  separate sums of squared component densities. These written results
  use the signed-source estimates of PR 237 based on Tao's Proposition
  7.3. Run `python -B check_pressure.py` here to exercise the two
  finite identities by exact rational arithmetic. Decay of the squares
  remains open.
* [Rising intercepts](RISE.md) gives an upper bound
  $O(Y^{0.910709})$ for visits of any simple positive path to any
  interval of Y consecutive integers. It also allows some trits
  and parities to be fixed in the finite barrier count. The
  proof changes the selection and separation steps of PR 237.
* [Mixed observations](MIXED.md) bounds starts on which the number
  of odd steps remains within sublinear error of $t\log_3 2$.
  With L bits of freedom in separated ternary bands and R
  prescribed parities in separated time intervals, the proposed
  upper exponent is $0.910709(L-R)_+$ up to sublinear error
  in the horizon. The number of bands and intervals is bounded.
  The proof uses the classical S-adic Subspace Theorem via the
  source-pinned inequality in §1.
* [The binary difference moment](MOMENT.md) supplies the numerical
  bound. The computation compares exact autocorrelations over
  seven prime fields with an integer sum. Run
  `python -B check_moment.py` here to reproduce the certificate.
  It checks 8,388,608 pairs of sorted values and the scalar
  inequalities. Its output verifies a finite estimate.

The mixed reading still allows any single exceptional path.
A complete proof would have to exclude both escape and extra
positive cycles. No implication from an entropy bound alone to
that conclusion is used.
