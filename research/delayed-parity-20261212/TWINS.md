# What transfers from the polynomial twin-prime proof?

**Exploratory proposals, 13 December 2026. Collatz remains open.**
All paths here concern the ordinary positive shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. A component consists of starts whose
trajectories eventually meet, allowing different dates.

[Jared Duker Lichtman's note](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
([announcement](https://x.com/jdlichtman/status/2131998035693674899))
gives a shorter proof of a Sawin–Shusterman theorem. The setting
is polynomials over a finite field of odd characteristic p and
size $q>(600ep)^2$. It treats nonzero differences uniformly
in the allowed degree range, with a Goldbach variant. It does
not settle either prime problem over the integers. None of the
proposed Collatz deductions uses a transfer of its finite-field
theorem to integer primes or invokes Deligne for a Collatz sum.

Lichtman splits the divisor identity into two ranges. For short
divisors he calculates the same difference of progression counts
by two trace formulas. One controls the size of the remaining
eigenvalues and one controls how many contribute. For long divisors
holding derivatives fixed leaves free coefficients in characteristic
p and permits the use of character sums. Here we try changing
representations of signed counts, separating factors by size
and isolating the dependence that survives fixing a parity prefix.

## Closest to a resolution

### Two small tests worth trying first

**[One odd state](fields/ODD.md).** Draw x uniformly
from 1 through X, put $z_0$ equal to its odd part,
then take $z_{j+1}$ to be the odd part of $3z_j+1$.
Put $m=\max\{j:4^j\le3^j X\}$. For $d_E$ the density
missing one, the proposed estimate is
$$
      d_E/16\le\liminf_{X\to\infty}
       \left(\Pr(z_m\equiv2\bmod3)-1/3\right)\le d_E/2 .
$$
Every failure gives positive density by [TAO](harmonic/TAO.md).
So the immediate target is an **upper** bound of one third
plus $o(1)$ along one unbounded sequence. The short-interval
comparison in ODD leaves this open. It separates
a contribution from fair binary digits and a contribution
requiring the actual paths of smaller integers.

An attractive signed version is [FOUR](fields/FOUR.md).
Score $\min(4,v_2(3z_m+1))$ by $(5,0,-7,-13)$ respectively.
The rule has mean zero on the odd residues modulo 16 and
value zero at one. The liminf of its mean on the sample is
at least $d_E/6$. A nonpositive liminf is open. [PAIR](fields/PAIR.md)
uses just the scores $(0,1,-2,1)$ on residues $1,3,5,7$
modulo eight at two sample sizes with a common m. See
also [the alternative finite certificate](fields/SIXTEEN.md)
and [a limitation](fields/EIGHT.md).

**[Leading digits](records/DIGITS.md).** For x uniform
from 1 through $3^m$, read $8m$ shortcut steps scoring
11 on even and $-9$ on odd. Count the number K of odd
steps up to the first maximum of the score, allowing the
initial zero. Does the probability that $3^K$ starts with
**11 in binary** have a limit? A proof of existence would
suffice. The proposed analysis gives a nonconstant continuous
oscillation under even one failure. Swapping the bases
loses this property. The probability that $2^K$ starts
with 2 in ternary always converges. The stronger input for
this test is the singularity of the first-visit correction,
adapted from Weaver, via [TARGET](trace/TARGET.md).

### The record calculation and quantitative change

* **[Rational sums](records/SERIES.md).** For each length-n
  binary word take the first maximum of the score
  $11j-20q_j$ and form the geometric series in (1).
  If the rational numbers
  $$
         3^{-m}F_{\lfloor m\log_2 3\rfloor+h_m}(1-3^{-m})
  $$
  converge for even one choice of integers $h_m\to\infty$,
  positive Collatz follows by [RADIAL](records/RADIAL.md).
  Any failure would force both rises and falls of fixed
  positive size at bounded gaps. This uses the uniform
  strict-cone law. Asking for a limit is the open step.
  One cannot just take the residue at one of each finite
  function. These residues are all the same.
* [Sharp windows](records/SHARP.md) replaces rational
  functions by a sum of reciprocals of starts in an
  interval test. Under failure the oscillation is at
  least a constant times the reciprocal of the first
  failure. [Changing the coefficient](records/DETUNE.md)
  identifies a Gaussian transition as an odd-step weight
  approaches a rational number. [One count](records/GRADE.md)
  uses ordinary fractions of integers instead, and computes
  the missing density from the variation between grades.
* **[A 26-bit calculation](tensor/LAYER.md).** Under the
  transfer assumptions of [FLOOR](slopes/FLOOR.md) the
  proposed bound for the fraction of starts through X that
  never go below m improves from $O(m^{-0.08873})$ to
  $O(m^{-0.08947})$. After the [depth-24 estimate](tensor/DEEP.md),
  the extra gain uses the fact that odd multipliers
  preserve the exponent of two dividing each residue.
  The new bound still permits isolated exceptions.
  The [integer certificate](tensor/check_layer.py) checks the
  new finite constants. [CEILING](tensor/CEILING.md) explains
  the limitation of this proof method.

### Further approaches to convergence

1. **Can a short signed sum have a persistent positive bias?**
   [SPLIT](kernel/SPLIT.md) separates Fourier frequencies of the
   last parity by the power of three dividing the centered index.
   [SHELLS](kernel/SHELLS.md) bounds each whole class.
   [THIN](kernel/THIN.md) and [PROFILE](kernel/PROFILE.md)
   give a finite test in which the number of terms may grow
   arbitrarily slowly and a one-sided criterion at zero for
   a continuous primitive of the Wren–Weaver Fourier profile.
   The missing estimate is cancellation in the specified signed
   combination. A bound for the energy on random translates
   does not supply it.
2. **How many neighbors give different answers?** Take x uniform
   on $[X,2X)$, $L=\log_2 X$, $\mu=1-\tfrac12\log_2 3$. Run x
   and $x+1$ for $\lceil5L\rceil$ steps. [BOUNDARY](neighbors/BOUNDARY.md)
   proposes that the fraction with just one arrival at 1 is
   $$
         (4\sqrt{\mu/\pi}\ H(1)p(1-p)+o(1))/\sqrt L
   $$
   where p is the ordinary density reaching 1 and $H(1)\ge1$ is
   a binary displacement constant. A subsequence with smaller
   order would suffice. The formula at 5 has a strictly positive
   coefficient even if Collatz holds. Thus estimates common to
   all fixed targets have a genuine limitation.
   [ROW](neighbors/ROW.md) explains how to pass from rare
   prefixes to actual terminal states. [PARTITIONS](neighbors/PARTITIONS.md)
   treats every fixed number of distinct first-arrival times.
3. **Can one eliminate an extra pole?** [Two trace formulas](poles/README.md)
   give a global comparison of ternary histories with positive
   cycles. [INVERSION](poles/INVERSION.md) proposes monotone
   recovery of a cycle slope's density from residues at nonzero
   frequencies. Estimating these residues directly and controlling
   possible escape are separate issues.

## A fixed sum, a fixed shift and prime factors

* For positive starts adding to N, [opposite/README](opposite/README.md)
  gives the proposed sharp lattice criterion for uniformity
  of clock sums and differences. For the ordinary arrival time,
  even a modulus much smaller than $\sqrt{\log N}$ can fail
  through a rational approximation. This statement conditions
  on both arrivals and does not prove either arrival.
* [AFFINE](meetings/AFFINE.md) and [FREE](meetings/FREE.md)
  give meeting tests for $(x,5x)$ or $(x,N+1-x)$, including
  a test separating periodic and escaping contributions.
  [GOWERS](meetings/GOWERS.md) studies multiplicative weights.
* The proposed [prime sieve](primes/SHARP.md) gives consecutive
  primes within 246 of each other in **every** component, even
  inside a longer interval whose starts have already merged.
  This uses Polymath's sieve framework and the estimates in
  [TRANSFER](primes/TRANSFER.md). The [integer certificate](primes/check_246.py)
  tests a finite inequality. There is no conclusion about a
  specified gap, including gap two. Even a hypothetical exceptional
  component would have the stated supply.
* [PRIVATE](divisors/PRIVATE.md) and [SATURATION](divisors/SATURATION.md)
  separate primes that occur in only one member of a list of
  affine values. [POWERS](divisors/POWERS.md) examines perfect
  powers on a single path. [RANK](fields/RANK.md) and
  [MEET](fields/MEET.md) study square classes and characters at
  a shared prime. Sampling a prime and averaging over starting
  inputs are distinct from controlling a fixed integer orbit.

## Sampling an orbit, a target or a prime

* [Integer targets](addresses/SAMPLE.md) and
  [prime targets](addresses/PRIMES.md) compare the density
  $\delta_y$ of ordinary starts reaching y with a density D
  in base three. For y uniform on $[Y,2Y)$ and
  $\nu=\frac12\log(4/3)$, the proposed tail of $\nu y\delta_y$
  for $1\ll t\le Y^{10^{-6}}$, $t\to\infty$, is
  $C_*/t^2$. Choosing a prime changes the constant by a
  factor $3/2$. [EXITS](addresses/EXITS.md) gives instead
  $2C_*/t$ for the last y before an ordinary start drops
  below $\sqrt Y$. [LAST](addresses/LAST.md) computes how
  escaping components would alter the distribution of the
  true last visits. No estimate on typical targets can by
  itself remove the exceptional high-mass ones.
* [First arrivals](divisors/CLUSTERS.md) adds the exact
  time and number of odd steps to the bounded-gap proposal.
  [EVERY](divisors/EVERY.md) takes any test of the ending
  state and odd count of at least inverse-polynomial
  probability in the binary length, at the late dates
  specified there. [Erasing one factor](divisors/ERASE.md)
  studies how much the remaining integer reveals about
  such a test. [Prime histories](primes/DYADIC_PRIMES.md)
  allows a fixed fifth of the binary digits to specify
  the initial history.
* [Powers of primes](primes/SIEVED_POWERS.md) and
  [a Chen pair](primes/CHEN.md) address additional labels
  in these sieves. The Chen result allows one summand to
  have two prime factors. [Consecutive squares](primes/NEAR_POWERS.md)
  gives a half-common, half-independent component law,
  including sampling the index among primes.
* [Derivative multiplicities](fields/WILD.md) is a direct
  use of the derivative idea. On a family of finite odd
  paths, a single random character value modulo $2^{2N}$
  or $3^N$ has uniform limiting distribution on the circle,
  while a product using successive values has mean tending
  to $1/2$. The example depends on a vanishing first
  derivative. See also [the guide to character laws](fields/README.md),
  [prime valuation rank](divisors/QUADRATIC.md) and
  [simple paths](fields/STEINHAUS.md).

## Spectral and meeting estimates

* [TRANSFER](kernel/TRANSFER.md) and [NARROW](kernel/NARROW.md)
  use almost equally spaced integer samples of a single
  parity. [PRIMITIVE](kernel/PRIMITIVE.md) removes all
  multiples of three in the limiting spectrum.
  [GLOBAL](kernel/GLOBAL.md) proposes a simultaneous
  approximation to the complex coefficients in squared
  norm. [NORMAL](kernel/NORMAL.md) gives the fluctuations.
  [Two quarter points](neighbors/QUARTERS.md) give an
  alternative using the quadratic character modulo eight.
* [Natural boundaries](poles/BOUNDARY.md) separates periods
  and escaping heights by the angles of their radial
  singularities. [RESOLVENT](poles/RESOLVENT.md) gives
  an absolute deficit for **each** escape in a different
  positive trace. [RADIUS](poles/RADIUS.md) explains when
  analytic continuation would also force logarithmic delay.
* [ROTATION](meetings/ROTATION.md) tests four positive
  summands of N at one critical date. With a specific
  scaling the lower limit for a common endpoint above two
  is zero under convergence, positive finite under escape
  alone and infinite if there is an extra cycle. This
  test still needs the upper estimate for a zero lower limit.

## Further estimates and their scope

* [BUDGET](meetings/BUDGET.md) bounds the natural log of
  the multiplicative correction by 0.498 on any path of
  distinct states, using an elementary integer calculation.
  Thus $T^t x=T^t(5x)\ge3$ would certify an extra cycle.
  [PRESSURE](meetings/PRESSURE.md) bounds what a family of
  ternary potentials can achieve. See [the meeting guide](meetings/README.md).
* [PRECISION](poles/PRECISION.md) compares a real recursion
  and a pole expansion for the joint first-arrival law.
  Both still require actual small inputs and allow mass
  at failure. [SHARP](kernel/SHARP.md) improves the complex
  Fourier approximation to $O_\epsilon(n^{-1/2+\epsilon})$
  in squared norm. [SINGLE](kernel/SINGLE.md) gives a
  discrete arcsine and hypergeometric law for the two
  frequency coordinates under its full fusion input.
* [Three primes](primes/THREE.md) prescribes the initial
  parity words of a representation of a large odd integer.
  [Clock patterns](primes/CLOCKS.md) prescribes common dates.
  For consecutive squares [MERGERS](primes/MERGERS.md)
  gives a proposed maximum agreement probability of
  $13/24$ at the critical date. Proving equality is open.
  See [the prime guide](primes/README.md) for dependencies.
* [Carries](divisors/CARRIES.md) studies prime quotients
  after fixing the low ternary digits of an affine word.
  [TRANSCRIPT](divisors/TRANSCRIPT.md) keeps the terminal
  state and odd count together with all but one prime
  factor of a sampled start. [The divisor guide](divisors/README.md)
  separates the results on a single path from the sieves.

All asymptotic statements are written arguments with the named
dependencies in the individual notes. Exact computations check
their specified finite claims. The earlier [guide](README.md)
covers the one-bit test, the harmonic current and the other
approaches on this branch.
