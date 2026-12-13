# Transferring bounds between two descriptions of a parity word

**PROPOSED written results.** Use the shortcut $T(2u)=u$,
$T(2u+1)=3u+2$. None of these arguments proves convergence
or rules out a primitive positive cycle of unknown length.

* [JETS](JETS.md) transfers a scalar estimate to all Taylor
  coefficients through any fixed degree of the cycle numerator
  at $(2,3)$. It gives a high Fourier moment bound at the full
  one-word determinant and single-word relative equidistribution
  at every modulus prime to six up to $\exp(cN)$. The polynomial
  upper cap in (1) cannot be removed. The proof uses the scalar
  [bridge estimate](SCALAR.md) with its stated PR 230 inputs.
  The signed Fourier sum for a single word at the full determinant
  is open.
* [check_jets.py](check_jets.py) tests the swap formula on
  534 pairs, the comparison (6) with an exact rational
  positive-definite weight on 16,128 frequency cells, and the
  one-sided-word argument on 32,766 words. It does not test the
  asymptotics. Run with Python 3 and no external dependencies.
* [TRACE](TRACE.md) combines all positive odd ternary addresses
  with summable control over the repeated laps. Its finite
  kernel sum has a limiting deficit bounded below by a constant
  times the density missing one. A change of weights detects
  only escape.
* [LATTICES](LATTICES.md) compares the ternary formula and the
  ordinary cycle formula for the same transform. The nonzero
  pole heights determine the set of cycle slopes exactly.
  The residue at zero measures the periodic density. A finite
  annulus sum at negative log correction near $\sqrt k$ has a
  limit exactly when there are no nonstandard cycles and tends
  to $\tfrac12\log(4/3)$ exactly under convergence.
* [check_trace.py](check_trace.py) tests 3,668 reversed histories,
  1,373 first-visit cells, 1,937 repeated visits and 3,360
  correction products. Pole detection and limiting profiles
  remain written arguments.
* [INVERSION](INVERSION.md) recovers each slope's basin density
  from residues at nonzero multiples of one explicitly given
  frequency. The smallest eigenvalue gives a monotone bound and,
  under the closed support estimate in PR 234, exponential accuracy
  in the matrix size for exact residues. The sharp window has a
  limiting distribution with independent phases across slopes.
* [CEILING](CEILING.md) and [check_ceiling.py](check_ceiling.py)
  bound total log correction on every simple segment above
  $4374\cdot2^{53}$ by 0.058, also on the union of high cycles.
  With the stated external finite delay record the correction
  before arrival at one is below 0.284, giving an explicit open
  interval modulo $\log(4/3)$ which an orbit visits in its
  accumulated corrections exactly when it reaches a nonstandard
  cycle. The script verifies the high certificate and the small
  floor, leaving the intermediate delay input external.
* [RESOLVENT](RESOLVENT.md) obtains a rational sum over the
  same real and ternary grid whose main term is automatic.
  Its discrepancy at the next order has an absolute lower
  gap per escape component, independent of that component's
  density. A second term gives an absolute gap per odd cycle site.
  A single escape would force a real singularity in the Mellin
  integral of the discrepancy. This uses no delay record.
  [check_trace.py](check_trace.py) also tests the resolvent
  subtraction at four rational parameters on each reversed history.
* [VISITS](VISITS.md) replaces the log correction by a sparse
  binary sum so that each actual cycle has an identifiable
  fundamental pole, without first grouping by slope. Residues
  at powers of two times $2\pi i$ alone recover every positive
  input's membership in the standard basin. This is an
  inverse result requiring exact asymptotic information.
  [check_visits.py](check_visits.py) tests 680 finite digit
  combinations and 72 signed first-arrival identities.
* [BOUNDARY](BOUNDARY.md) is elementary and uses no delay
  record. One escaping trajectory forces dense singularities
  on the unit circle of a series built only from trit marginals.
  Its radial limits recover the complete multiset of finite
  escaping heights. A weighted fixed-point trace detects extra
  cycles at disjoint rational angles. [check_boundary.py](check_boundary.py)
  tests 4,272 grid histories and 66,196 cycle candidates, with
  exact rational weights and floating-point phase comparisons.
* [LOCAL](LOCAL.md) gives exact normalized local $L^1$ limits
  for partial sums and for radial approach. A sublogarithmic
  bound on **one** subsequence on **one** open arc for the
  trit-only sum would already rule out escape. It also gives
  a continuous family of tests using a single biased gap law.
* [RADIUS](RADIUS.md) characterizes extension through 1 of
  a positive marginal trit series by a uniform logarithmic
  delay to finitely many cycles. Under the two-sided inputs
  of PRESSURE it gives the exact radii near bias one half
  in that branch, and a separate expression for the rate
  contributed by segments with high odd counts.
* [CRITICAL](CRITICAL.md) uses the same positive trit
  coefficients at exponents $\lfloor k\log_2 3\rfloor$.
  One bounded subsequence of the first radial derivative
  at any of a dense set of angles at bias $3/4$ forces
  finite cycles, no escapes and a square moment of delay.
  A natural boundary is equivalent to the failure of
  uniform logarithmic delay to finitely many cycles.
  The argument is elementary and also treats Gevrey bounds.
* [ARRIVAL](ARRIVAL.md) compares the poles in size and
  arrival time for one Dirichlet series over successful
  starts. The mass $\sum_{t(x)=n}1/x$ has summable
  positive deviations from its exact limit. Summability
  on the other side is equivalent to a moment on a
  sparse set of starts. This uses Tao's Proposition 7.3
  through the indicated strict-cone results.
  [check_arrival.py](check_arrival.py) checks 26,762
  arrivals through shortcut time 32, 439 strict cells
  and 480 signed coefficients in a finite field.
* [RESONANCES](RESONANCES.md) extends the size and time
  series to both clock phases. For every B it gives a
  sum over frequencies near possible poles with error
  $O_B((\log X)^{-B})$, uniformly in both phases for
  $1\le x\le X$. The amplitudes are signed sums over
  starts through $\exp((\log X)^\epsilon)$, with no
  delay limit imposed unless using the damped version.
  The finite checks in check_arrival.py include five
  different odd-count weights.
* [BOTH](BOTH.md) projects the pole kernels to nonnegative
  time powers to get the same arbitrary inverse-log
  accuracy in sum norm for the **whole joint law**.
  Its approximation through any deadline uses small
  starts observed only through that deadline.
* [PRECISION](PRECISION.md) gives a rational recursion
  and a higher-order version of the pole expansion.
  Both reach error $\exp(-c(\log\log X)^2)$ in the full
  sum norm under PROGRESSIONS (1) at modulus three.
  [check_precision.py](check_precision.py) tests the
  finite recursion with exact fractions on 21,996 width
  cells through shortcut date 11, including the tail.
