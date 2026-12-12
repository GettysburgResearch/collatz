# Coordinates for an ordinary Collatz trajectory

**OPEN.** The question is whether every positive integer reaches 1 under
the shortcut map $T(2n)=n$, $T(2n+1)=3n+2$. This is an exploratory packet.
A proof about an orbit must keep the same positive integer at every depth.

## A fully checked lower bound on even steps

[EvenSquare.lean](horizon/EvenSquare.lean) proves that the first
$n$ shortcut steps from $x$ contain at least $m^2$ even departures if
$m\ge10$, $x+1\le 2^{2^{20m}}$ and $n\ge 2^{40m}$. In particular this
is $\Omega((\log n)^2)$ on every fixed positive trajectory.
[The proof and build order](horizon/SAMPLES.md) use elementary
integer sampling. This still allows zero asymptotic frequency of
even steps.

## A test at the real and ternary places

[One-sided strip](backward/STRIP.md) gives a proposed exact identity.
Take independent geometric gaps with weights $2^{-k}$, a positive
exponential seed, and the random affine composition with these gaps.
Test whether the real output is just above an odd integer matching
the ternary residue of the intercept. With a strip of width proportional to
$q^j$ at depth $j$, for $3/4<q<9/10$, the normalized probability tends to
the sum of $e^{-x}$ over odd starts missing 1. With fixed width it detects
only escapes. The calculation uses the exact integer inverse tree and no
hypothesis on a limiting density. Decay at the required relative scale
is open.

## Starting evidence and recovery

The base of this packet is main at
`ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. The following are frozen
starting points. Their research claims retain their original scope.

* [229](https://github.com/GettysburgResearch/collatz/tree/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211)
  gives bounded return times to a dyadic interval. The change in the
  exponent on repeated returns is still the issue.
* [230](https://github.com/GettysburgResearch/collatz/tree/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212)
  tests a reciprocal sum on predecessors of 4, with explicit analytic inputs.
* [231](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212)
  proposes inverse entropy and real and ternary regularity estimates.
* [232](https://github.com/GettysburgResearch/collatz/tree/f1732bb93e1f484f235c0ac648fceb9fd2826fd9/research/pointwise-20261212)
  already preserves the seven real-law drafts, two forecast notes and a
  marked interval proof. Comparing the earlier working copies also
  identifies the assembled PowerOrbit.lean file from the row calculations
  in [231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/powers/PowerOrbit.lean).
  The copies match byte for byte. This is a recovery check only.

The strip calculation is independent of those proposals. No announced
result on abc or absolute shtukas is required.

## Two views of individual trajectories

[The erasing rule](section/RULES.md) works on the nonnegative
representative of an odd integer. The Wensink partial map has a unique
inverse where defined. Adding one erasing rule restores an exact
equivalent of full convergence. [Lean](section/Section.lean) checks
both directions.

[Endpoint Fourier test](horizon/ENDPOINT.md) bounds a fixed Fourier
transform from below at the endpoints of every actual path. Its
[Lean proof](horizon/Endpoint.lean) covers the finite error and charge
bounds under the stated test hypothesis. A bound on the individual
Fourier values sufficient to force many even steps remains open.

Run the two Lean files with `lean -DwarningAsError=true` using Lean
4.36.0, with Mathlib 4.36.0 for Endpoint. For separate bounded tests,
run `python -B backward/check_strip.py` and
`python -B horizon/check_endpoint.py` here. The former compares exact
finite probabilities and the latter checks finite trajectories.

[Inverse rows at prescribed erasures](section/ROWS.md) gives a proposed
power bound uniform over every target, preserving the full unbounded
time between erasures. At any fixed erasure number the complete row
weights converge in empirical law and first moment to their Haar versions.
The cutoff argument allows the erasure number to grow in one tail bound
but gives no uniform estimate on the contribution of a prescribed small
start.

[Multiple cycle clocks](returns/SHEETS.md) proposes a strict reciprocal
sum inequality at every cut of the sorted dyadic labels in a noncoprime
cycle. It does not exclude the coprime case.

[The bounded-seed criterion](backward/Strip.lean) checks in Lean
that convergence on odd starts is equivalent to arbitrarily late empty
strip levels at every fixed cap. The probability integrals are separate
written arguments.

[All-time residue cover](section/COVER.md) and
[Budget.lean](section/Budget.lean) bound every translated interval
of inputs hitting a prescribed target with few erasures, together
with all inputs remaining below that erasure budget through the
specified horizon. Only the erasures are budgeted on a successful path.

[High visits](returns/HIGH.md) bounds the gcd of the two cycle clocks
by one plus the number of visits to odd states at least nine times
the minimum plus two. [Real trace](backward/REAL_TRACE.md) proposes
a pointwise density on the odd ternary grids and a law of rational
landings conditional on a Fourier estimate in the recovered notes.

[Erasure clock](section/CLOCK.md) proposes an upper bound for visits
to a union of moving target trajectories on every translated interval.
The erasure budget for a power saving rises from just below $m/6$ in
the elementary argument to just below $m/(3(2-\log_2 3))$ in an
interval of length $2^m$. This step uses a published second-moment
bound for the ternary Syracuse law. Matching sharpness at the level of
exponents uses the separate proposed lower bound of PR 231.

[Marked ternary mixing](section/MARKED.md) adapts Tao's white-point
estimate to keep the exact odd endpoint and the two clocks. It gives
a binomial smoothing estimate for the erasure count against arbitrary
predictions using the endpoint and the division count.

[Exact carry sums](horizon/CARRY.md) gives a strict exponential gain
over a congruence estimate when a rational sum of four carries is
fixed and a finite positive-drift test holds. Run
`python -B horizon/check_carry.py` for the two finite certificates.

[Denominator sums](backward/DENOMINATORS.md) and
[prime averages](backward/PRIME_AVERAGES.md) use the proposed
strict-column hypothesis of PR 231. A single escaping positive orbit
would force a common positive absolute discrepancy at every allowed
denominator. A weighted average vanishes after normalization at
almost every translation. The identity translation remains open.

[Harmonic sums at first visits](section/FLOW.md) and
[local limit with all minima retained](section/RENEWAL.md)
propose a joint limit for the first global minimum of the section
and the number of erasures before that visit. The probability
at minimum zero is a limit of complete inverse rows of fixed
erasure count, divided by $\log(4/3)$. Its equality to one is
open. The implication from density one to universal convergence
uses the separate fixed-target positivity theorem.

[Fourier pressure](horizon/PRESSURE.md) proposes an identity for
each even-moment exponential rate of the binary and ternary laws.
An excess above the uniform rate would admit a finite witness
using an exact rational sum with equal grades. The result
does not assert summability at the critical rate.

[High moments](horizon/HIGH.md) proposes a strict saving for exact
rational target sums of sufficiently many independent arms in
the real contraction regimes. Combined with the pressure identity,
some finite convolution power has full collision dimension, even
for dyadic biases strictly above $\log_3 2$.

[One dyadic representative](backward/ONE_POINT.md) gives a proposed
test for both types of failure at a single ratio of trit and binary
precisions. It assumes the strict-column estimate of PR 231 and
leaves the required upper bound for a singular weight open.

[Sparse prediction](horizon/SPARSE.md) and
[summability](horizon/SUM.md) take a separate route to
uniform congruence estimates for sufficiently many independent
samples. The summed Fourier tail at some finite even moment
is proposed to beat every inverse power of trit or binary
depth. The moment is not numerically specified.

[Interruptions on each path](section/RUNS.md) and
[signed sparse sums](section/SPANS.md) propose an effective
$\gg\log N\log\log N$ lower bound on the number of odd
departures with at least one extra halving. The same order
applies to the number of pieces of a simple parity prefix when
the pieces may have arbitrary periods up to $N^\theta$, for
each fixed $\theta<1$. The input is the quantitative Subspace
Theorem of Evertse and Ferretti. The result still permits zero
limiting frequency of extra halvings.

The summability calculation uses a clock-dependent phase
normalization. Its original unscaled frequency identification
was incorrect. The correction and finite lift test are in
[SUM §6](horizon/SUM.md#6-removing-the-clock-conditioning)
and [check_sum.py](horizon/check_sum.py).

[Disjoint differences](returns/AXES.md) proposes an upper bound
below 0.393 on the limiting exponent of a cycle's odd period
relative to its minimum, when all but a vanishing proportion of
visits are within a factor $4+o(1)$ of this minimum. The numerical
margins are checked by [AxisRates.lean](returns/AxisRates.lean).

[The smooth source](backward/BARRIER.md) converts the strict-column
estimate (S) into a conditional positive current identity on each
rational lattice. Its sign gives inward flux. On a simple ray the
tail of the source equals the incoming weight plus all subsequent
sibling weights. A uniform bound on the limiting potential along
all large nonperiodic states is still missing.

[A local integer recurrence](horizon/LOCAL.md) proposes a stronger
obstruction for an exponentially growing odd path. If its corrected
height is algebraic of degree $d$, the number of extra halvings
through odd date $n$, divided by $n^{1/(d+2)}$, must tend to infinity.
Algebraicity is an extra hypothesis.

[High-frequency cancellation](section/PHASE.md) proposes bounds
smaller than every inverse power of the log of the frequency for
the actual log corrections. This works even in the sum of absolute
values over all target and clock labels of a sparse stopping set.
It includes all minima at once. The power saving in the starting
window uses an elementary second moment over high digits. The
extension to arbitrary heights uses the signed trit estimate.
[Phase.lean](section/Phase.lean) checks the integer grouping.

[Digit ranks](backward/DIGIT_RANKS.md) tests potential descent
functions. The proposed obstruction covers sums of costs on digit
blocks in any finite set of bases, with a bounded perturbation.

[Curved phases](section/CURVE.md) extends the high-digit argument to
functions of the correction product with nonvanishing second derivative.
An elementary descent estimate on a single octave makes it possible
to count the parameters left after the early paths meet.

[A weighted Hamming graph](returns/SPECTRAL.md) sharpens the
collision threshold in the earlier fourfold spread argument.
Under the stated inputs every interval of $Q$ odd dates in a
large primitive cycle contains at least $Q^{0.0649-o(1)}$ visits
above $R$ times its minimum, for each fixed $R<4$, with $Q$ the
reduced denominator of the gap average. Lean checks the finite
spectral bound and numerical constants.

[The product itself](section/LINEAR.md) has a different proposed
Fourier estimate, of order $1/\sqrt{\log |t|}$, retaining both
shortcut clocks and each target. An exact shift lets trit
cancellation and counted merger contribute multiplicatively.
[Linear.lean](section/Linear.lean) checks that freezing the trit
still leaves a complete binary period.

[All biases](horizon/ALL.md) and [the mixed-digit test](horizon/MASK.md)
propose a summable Fourier power estimate for both affine series at
every fixed bias in $(0,1)$, including critical drift. For high
enough powers the summed decay improves with the power. This result
concerns independent copies. [Forced.lean](horizon/Forced.lean)
checks the arithmetic for detecting and testing a forced jump.

[Neighboring orbits](section/NEIGHBORS.md) proposes an asymptotic
formula for how often two starts reach **different components**.
Their separation may grow to a power of the starting height.
The formula compares the actual decision with failure to meet at
equal counts on a specified binary horizon. It uses a conditional
[progression argument](section/GRIDS.md). The unknown component
probabilities appear in the leading coefficient.

[Finite configurations](section/CUTS.md) rederives the leading
probability of each split of a fixed tuple between two distinct
colors. Three colors have smaller order. [Neighbors.lean](section/Neighbors.lean)
proves the finite first and second moment identities underlying
the binary constants. [The enumeration](section/check_neighbors.py)
also checks full oriented states through 13 bits.

[Rational flux](backward/RATIONAL_FLUX.md) proposes an exact formula
for the deficit at each denominator in terms of escaping record
starts, and an entropy bound uniform in the denominator, assuming
the strict column estimate (S).

[A binary grid test](backward/BINARY_GRID.md) writes the escape
deficit as the linear excess of a rational sum with one binary
residue per gap word. [The finite check](backward/check_grid.py)
uses direct forward iteration. The upper bound at the leading
constant remains open.

[Separated totals](horizon/SEPARATION.md) uses a signed Subspace
Theorem estimate to limit how many clock totals can yield sparse
Fourier lifts of a single frequency.

[Moving configurations](section/MOVING.md) extends the fixed
cuts of [PR 230, INTERFACE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
to moving tuples. At polynomial separations the binary experiment
retains an arbitrary fixed fraction below one of the low source
bits. At subpolynomial separations the leading cut constants apply
with any sublinear prefix.

[Conditioning on the clock total](horizon/BRIDGE.md) proposes
a primitive Fourier bound of order at most the inverse square
root of the precision, up to a subpower. This includes critical
drift. [Resonances](horizon/RESONANCE.md), using [real frequencies](horizon/REAL.md),
give a matching exponent on the specified side of the transition.

[The complete cycle denominator](returns/RATIONAL.md) treats
positive rational cycles confined to less than four times their
minimum. It separates an unconditional inequality from explicit
consequences conditional on an irrationality exponent.
[Chord.lean](returns/Chord.lean) checks the finite chord
calculation, multiplicity and margins. [The tests](returns/test_rational.py)
include repeated differences.

[Digits at comparable heights](section/DIGITS.md) proposes
ordinary word frequencies in every sufficiently long digit
interval, except at a power-saving fraction of the dates on
a sufficiently long stretch. It uses a real phase estimate far
beyond the frequency range from rotation discrepancy alone.
It does not cover short passages through a height band.

[Stripping powers of three](backward/THREE_FACTORS.md) extends
the centered rational sum to all odd denominators. An escape
would give a squared logarithm in the proposed lower bound
for its aggregate excess.

[Clock entropy](horizon/CLOCK.md) removes subpower factors
from the primitive Fourier upper bounds by a quantitative
two-list version of the signed scale argument.

[Effective cutoff](section/EFFECTIVE.md) is **conditional on the
announced effective Subspace Theorem**. A coordinate basis chosen
after each rank drop allows the announced conclusion to be reused
on signed samples. The resulting cutoff is separate from the
unconditional scale-count theorem.

[All denominators](backward/ALL_DENOMINATORS.md) proposes a
cubic logarithmic excess from even one escaping odd rational.
The reverse estimate for the finite sum is open.

[Frequency cancellation](section/FREQUENCIES.md) gives an
exact identity for every fixed numerator after removing powers
of two and three. Summation at fixed trit precision instead
recovers the escape deficit. There is no justification here
for exchanging those limits.

[Critical decay](horizon/CRITICAL.md) and [reverse lifts](horizon/REVERSE.md)
propose an additional inverse square root in the Fourier bound
at zero real drift, up to subpowers.

[Left Farey arcs](backward/FAREY.md) localizes a hypothetical
aggregate escape excess to at most one close approximation
per word. [Reverse.lean](horizon/Reverse.lean) and
[the congruence checks](horizon/check_reverse.py) treat the finite
arithmetic of the reverse frequency lifts.

[Short trit intervals](section/TRIT_WINDOWS.md) proposes the
sharp threshold for uniform interval averages of the finite
Syracuse density. At the threshold the excess has at most one
atom per limiting profile. Near the origin we go below this
threshold by more than any power of the precision after removing
the point −1. [Strict columns](section/STRICT.md) derives the
needed convergence from the extra-trit argument in MARKED.

[Large Fourier coefficients](horizon/PEAKS.md) identifies their
locations and proposes limiting constants for high moments
in the specified noncritical regimes. [Farey checks](backward/check_farey.py)
cover the arithmetic with both denominator factors.

[Primitive fractions](backward/PRIMITIVE.md) tests one
denominator in windows approaching inverse trit precision.
[Local limits at rational angles](backward/MICROSCOPE.md)
identifies the signed shell difference with the inward flux.
Both arguments use (S).

[The second maximum](section/RUNNER_UP.md) reduces all
second places of the Syracuse trit distribution to one
explicit family, with a bounded number of candidates at
each depth. Its strict comparison uses two finite integer
checks and no strict-column assumption.

[Translated peaks](section/CLUSTER.md) identifies the two
largest possible limiting excess masses in short intervals.
[Cluster.lean](section/Cluster.lean) checks the alignment
congruence and the three finite rows producing the second
value.

[Two projections of a repeated difference](returns/PROJECTION.md)
strengthens the denominator estimates for positive rational cycles
of height ratio strictly below four. Its first case uses the
specified irrationality-measure input. The projection inequality,
moment bounds and rate arithmetic have a separate
[Lean proof](returns/Projection.lean).

[Even departures](horizon/SAMPLES.md) gives an elementary
proposed lower bound of order $(\log N)^2$ on every ordinary
trajectory, counting even steps with multiplicity. This
strengthens the near-origin window in TRIT_WINDOWS. The
earlier RUNS result still treats the number of distinct
interrupted odd transitions and varying powers.
[The logarithmic multiplier](backward/LOG_MULTIPLIER.md)
treats the real and ternary terms in a prime-power decomposition
while leaving the dyadic and large-prime contributions open.

[Changing centers](section/BLOCKS.md) extends the squared
logarithm to arbitrary powers with periods up to a fixed
sublinear power of the horizon, on distinct paths with
a power-saving clock discrepancy. [Blocks.lean](section/Blocks.lean)
checks the exact sampled recurrence.

[Samples.lean](horizon/Samples.lean) verifies propagation of
the short integer relation and the finite upper bound for a
late sample. [Scale.lean](horizon/Scale.lean) checks its use
at a specific integral choice of sampling parameters.

[Dyadic valuation weights](backward/DYADIC_TOWER.md) expresses
a Fourier sum over the powers of two using the original orbit
followed by a fair binary walk.

[Prime powers](backward/PRIME_TRACE.md) proposes an asymptotic
at the identity for the von Mangoldt weighted discrepancy. A
finite version smooths the largest primes in a real variable.
The coefficient compares the odd count on each escaping
trajectory with a fair continuation.

[Large valuations](horizon/WEIGHT.md) distinguishes the number
of interrupted odd transitions from the sum of their logarithmic
costs. [Real Fourier decay](horizon/LOG_DECAY.md) applies the
same sampling method to the ratio 2/3 with any fixed bit bias.

[Weight.lean](horizon/Weight.lean) verifies the stronger
product lower bound on the odd clock. The real Fourier note
also treats a range of rational contractions. The
[absolute prime trace](backward/UNSMOOTHED.md) now removes
the last smoothing requirement in PRIME_TRACE.

[A positive source using few trits](section/SHALLOW.md) and
[uniform comparison at all depths](section/SURVIVAL.md)
propose a monotone approximation from below to the loss at
every odd rational point. After normalization by the
denominator, the errors are absolutely summable over time
and terminal states with a common bound. An unnormalized
bound of the needed strength remains open.

[Variation in depth](section/TRACE_VARIATION.md) controls
all successive losses in absolute value on whole rational
grids. It gives a uniform Dirichlet series limit with
harmonic weights. [Signed progression tails](backward/PROGRESSIONS.md)
addresses the range above trit precision without these
weights, over arithmetic progressions.

[Shifted valuation sequences](returns/SPACING.md) constrains
the number of mismatches of two shifted segments and the
modular spacing of sparse mismatches on cycles. The
[Lean file](returns/Spacing.lean) verifies the finite transfer.

[Real translations](section/PLATEAU.md) proposes that each
new trit layer on rational grids tends locally uniformly to
the constant given by the escape deficit. The result is
uniform over all denominators prime to six. The
[noninteger test](backward/OFF_INTEGER.md) removes every
integer sample. An integer escape would force at least
order $d\log d$ in this cumulative prime trace.

[Changing periods](returns/PIECES.md) gives a quantitative
bound on mismatches of odd valuation words even when
individual valuations are unbounded.

[Height profile](section/PROFILE.md) approximates the
cumulative real fold on its full period by the decreasing
tail of a positive distribution of orbit heights. Integrated
absolute error with logarithmic measure is $O(D)$ at depth
D, uniformly in the denominator.

[Even dates on a late interval](horizon/NET.md) exclude
concentration near a single phase over a range of real
periods. [Two tracks](returns/LIFT.md) proposes an explicit
bound on the number of scales with few unequal valuations
between two trajectories with distinct states.

[Decoding modulo the integers](section/CODING.md) gives
a different coordinate system for the stationary law.
A single projected point determines an infinite fair word
and an integer grade almost surely. Odd dilations prime
to three and odd torsion translations remain separated.
[Wandering.lean](section/Wandering.lean) checks the ring
lemma. The actual diagonal target lies in the exceptional set.

[Two translated densities](section/CROSS.md) bounds their
mean correlation through N steps and the Fourier energy
in indices divisible by q. Its [finite check](section/test_cross.py)
uses two independent counts. The [dyadic profile](backward/DYADIC_PROFILE.md)
and [fair continuation](backward/FAIR_CONTINUATION.md)
identify a second contribution to the prime trace, still
detecting escapes after the integer term is subtracted.
[Rectangle.lean](horizon/Rectangle.lean) verifies the
algebraic obstruction for an array of samples.

[A real window that isolates the cycle of one](section/WINDOW.md)
proposes a fixed-width logarithmic test for the entire
conjecture, plus a formula separating basins by their
cycle rates. [Window.lean](section/Window.lean) checks
the exclusion and exact two-step rescaling on the ray.

[Exact predecessor counts](horizon/GRADES.md) identifies
the central binomial profile at a fixed first target,
retaining both shortcut steps and odd departures. There
is also a version for signed differences in these two
counts in a hypothetical escaping component.
