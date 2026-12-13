# Which inputs can predict one another's Collatz destinations?

**Exploratory, written and source-qualified.** All conclusions here are
proposed for review. Use \(T(2n)=n,\ T(2n+1)=3n+2\) on positive
integers. There is no proof or disproof of Collatz here.

## What an exceptional component would require

Suppose just one positive integer fails to reach 1. Its component C
has a positive ordinary density d by the prior cone results listed
in [Applications](APPLICATIONS.md). These notes propose all of the
following necessary consequences.

* **Every sufficiently large integer N** is a sum of a prime in C
  and an integer in C, in \((d^2+o(1))N/\log N\) ways.
* **Every sufficiently large odd n** is a sum of three primes in C.
  One can also prescribe all three initial parity words, each of
  length \(h=o(\log n)\), provided they begin with an odd step and
  the corresponding residues add to n modulo \(2^h\).
  For \(n=2^k-3\), for example, every one of the three primes
  can have its first \(\lfloor k^{9/10}\rfloor\) departures odd.
* C has relative density d among primes in every fixed reduced
  progression, even among primes in \([N,2N)\) with **any**
  initial odd parity history of length \(o(\log N)\). Conditional
  on that history, the components of p and \(5p\) converge jointly
  to independent samples with the ordinary component law.

[Prime labels](PRIMES.md) proves the proposed additive Fourier bound
on the primes and signed affine templates. The [grid argument](PRIME_GRIDS.md)
uses bounded shifts in a range of size \(N^\eta\), removes one possible
resonance date and corrects a bounded sampling weight using a sequence
of spatial scales. [Arithmetic inputs](PRIME_INPUTS.md) records the
prime estimates. [Prime prefixes](PRIME_PREFIXES.md) treats specified
histories and growing moduli. [Three primes](PRIME_SUMS.md) proves
the proposed counting formula with all three histories prescribed,
and the two-partner version at a typical prime midpoint.

Thus it would suffice, for example, to rule out triples of failures
with the indicated all-odd starts along any unbounded sequence of k.
These results give no such exclusion, no individual-prime test and
no effective threshold for the asymptotics.

## The direct test

[Translated starts](TRANSLATED.md) compares the trajectories from
\(2^h z+x\) and \(2^h z+1\) for a single random high part z. Draw z
from \([2^m,2^{m+1})\) with weights proportional to \(1/z\). Take
\(h=\lfloor m^{2/3}\rfloor\) and run each trajectory through \(5m\)
shortcut steps. Compare the actual integers at their respective
first visits to \([1,m]\). A missing visit counts as no match.

For every fixed x the proposed limiting match probability is one
if x reaches 1 and zero otherwise. The theorem gives the full
complementary-error-function profile at the transition scale,
allows growing floors, and gives the corresponding probability of
disagreement on ever visiting 5. A separate [finite regime](FINITE.md)
uses a much higher floor. One shared high part there separates
exponentially many low inputs that are still delayed from offsets
that reached 1 quickly. A delayed offset can still terminate later.

The outstanding upper-level question is whether the first experiment
has **positive limsup of its match probability for every fixed x**.
The profile gives no such estimate. It does pinpoint why making the
high part arbitrarily long at the same fixed delay loses all power
to distinguish the two outcomes.

## The label laws

* [Two summands](APPLICATIONS.md) proves a proposed consequence
  of a second component. If even one integer fails, every sufficiently
  large integer N has \(d^2N+o(N)\) ordered decompositions into two
  members of that specified failing component of density d. Opposite
  slopes are essential. The same note gives the correlation transition
  for every moving rational dilation of subpower height, a family
  of binary probes and an extension to marks with small edge defects.
  Section 5 treats the entire ordered list of visits to a moving
  sparse target. The input and target scales may grow independently.
* [Joint labels along curves](CURVES.md) is the common input. It
  allows signed rational slopes of height \(N^{o(1)}\), fixed real
  algebraic slopes and certain rounded nonlinear functions of one
  parameter. A separation condition excludes effective grade
  differences in the common smooth class on the diffusive scale.
  This extends [PR230's fixed positive rational slope argument](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
* [The pair estimate](PAIR_KERNEL.md) addresses an exceptional
  two-adic precision much larger than the square root of the time
  horizon. At a sufficiently late date a long hold lets us recover
  earlier random digits from an odd affine coefficient and a short
  list of carries. Section 5 uses the [empirical word estimate](../probe/JOINT.md).
  A separate proof uses the stationary classification in
  [PR214](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md).
* [Exceptional real slopes](EXCEPTIONAL.md) locates possible
  failures of dilation independence in a set of Hausdorff dimension
  zero. For any nonconstant binary mark of positive variance, that
  set contains a dense countable intersection of open sets where
  correlations do not converge. The mark of visiting 5 is an actual
  finite-defect example. Approximating 5 by smooth ratios therefore
  does not prove convergence by continuity.

## A count from one stationary row

[Ordinary minima](FLOOR.md) gives a power bound
\(\#\{x\le X:\min_j T^j x\ge m\}\ll Xm^{-0.08873}\)
using [a barrier through 170 times the initial binary length](../tensor/GAPS.md)
and [sorted difference moments](../tensor/SORTED.md).
For [a single delayed grade](../tensor/BALANCE.md)
the transfer gives exponent $0.07570$.
An alternative with $\eta=0.06538$ uses [two balanced cuts](FOLD.md),
[separated contributions](SEPARATED.md), the [signed estimate](BIAS.md)
and the one-trit transfer.
It retains the finite exponent through the
passage to infinite avoidance. Section 4 bounds the supremum of
the rows at nonperiodic outputs in terms of the smallest possible
precursor, and their summed maxima in any translated interval.

[Thresholds](FLUX.md) takes the pointwise limit h of the ternary
endpoint rows summed over the odd count. At each output y count one
if \(h(y)>t\) and subtract the number of its immediate predecessors
above the same threshold. For almost every \(t>0\) only finitely
many differences are nonzero. Their sum counts escaping components
of survival mass above t. There is no certified cutoff for this
finite sum. A related absolutely convergent identity gives the
constants in [ENERGY](../harmonic/ENERGY.md) and
[SQUARE](../harmonic/SQUARE.md).

## Evidence

The limits and probabilistic arguments are written proofs, with
specific prior inputs and pins in the notes. No Lean replay is
claimed. The accompanying [finite arithmetic controls](check_slopes.py)
can be run from the repository root with either command below.

~~~sh
python3 -B research/delayed-parity-20261212/slopes/check_slopes.py
python3 -O -B research/delayed-parity-20261212/slopes/check_slopes.py
~~~

Both commands ran with the same output.

~~~text
integer constants OK
pair rows, recovered, opposite signs, congruence hits (555390, 6966, 3229, 3503)
nonsmooth probe ratios 7875
first-entry transitions 129275
lift identities, early returns by 35 further steps (16384, 15039)
~~~

The pair loop tests signed slopes, integer offsets and final digit
windows up to eight bits. Of the 555,390 rows, 6,966 satisfy the
tested exact valuation requirement. The other loops check ratios
through index 128, record inequalities for starts through 8,192,
and small translated orbits on complete seven-bit intervals.
These last examples are outside the quantitative \(h\ge1000\) range
of FINITE. They check arithmetic identities only. The constants
check uses rational inequalities. None of the loops certifies a
limiting distribution.


The [prime arithmetic controls](check_primes.py) also ran from
the repository root with identical output in both modes.

~~~sh
python3 -B research/delayed-parity-20261212/slopes/check_primes.py
python3 -O -B research/delayed-parity-20261212/slopes/check_primes.py
~~~

~~~text
binary projections, signed lifts (3916, 129600)
Selberg quadratic forms 736
Vaughan log-prime coefficients 13704
character sums, principal, nonzero (7527, 920, 3764)
triple-prefix rows, cofactor zero (320720, 98550)
~~~

These check rational peeling at odd denominators below 40, the
Selberg weights through cutoff 24, the Vaughan identity coefficient
by coefficient through 2,048, and the local character bounds in
PRIME_SUMS §3. Character sums are computed exactly in cyclotomic
quotients, with denominators through 40 and moduli \(2,4,8,32\)
for the prime progressions. The last count tests the representation
index and the omitted zero-cofactor cases for odd prime triples of
sum 101 through 319 at prefix lengths one through five. No numerical
claim about the rate of prime-label convergence is made.

The [threshold controls](check_flux.py) also ran in both modes.

~~~sh
python3 -B research/delayed-parity-20261212/slopes/check_flux.py
python3 -O -B research/delayed-parity-20261212/slopes/check_flux.py
~~~

~~~text
transported entries, threshold balances (1152, 1560)
synthetic cycle variations 1089
~~~

The threshold checks use incoming data on a finite interval. The
synthetic laps test the variation and crossing identities on a
weighted cycle with external inflow. They make no assumption about
the existence of further Collatz cycles.

The [minimum controls](check_floor.py) also ran in both modes.

~~~sh
python3 -B research/delayed-parity-20261212/slopes/check_floor.py
python3 -O -B research/delayed-parity-20261212/slopes/check_floor.py
~~~

~~~text
padding rows, retained, residue classes (24480, 3927, 2175)
record cells, trajectory cuts (8820, 12190)
translated rows, crossings, groups (8160, 6641, 242)
~~~

These check the parity buffer, strict record cuts, prepending
inequalities and crossing widths on translated intervals including
one beginning at \(2^{1000}-1\).

The [carry certificate](check_bias.py) also ran in both modes.

~~~sh
python3 -B research/delayed-parity-20261212/slopes/check_bias.py
python3 -O -B research/delayed-parity-20261212/slopes/check_bias.py
~~~

~~~text
Bernstein pieces (1, 1, 1, 23, 12, 3)
upper bounds in billionths (934997459, -33, -22)
~~~

The certificate verifies six polynomial inequalities and the
logarithmic bounds in BIAS using rational arithmetic.
