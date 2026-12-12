# Guide to the proofs and tests

Return to the [packet overview](README.md) for the main results, starting evidence and replay instructions. All written claims here are proposed, with their dependencies and limitations specified in the linked notes.

* [Individual trajectories and sparse departures](#individual-trajectories-and-sparse-departures)
* [Cycles and two trajectories](#cycles-and-two-trajectories)
* [Finite and stationary real and ternary coordinates](#finite-and-stationary-real-and-ternary-coordinates)
* [First visits and exact times](#first-visits-and-exact-times)
* [Neighboring starts and leading digits](#neighboring-starts-and-leading-digits)
* [Denominators and rational approximation](#denominators-and-rational-approximation)
* [The prime trace and survival](#the-prime-trace-and-survival)
* [Fourier moments for many inputs](#fourier-moments-for-many-inputs)

## Individual trajectories and sparse departures

[Distinct dyadic outputs](backward/REACH.md) proposes that
the two unrestricted affine maps from an escaping seed give
at least $2^k k^{-1/2+\delta}$ distinct outcomes of reduced
denominator $2^k$ in $[1,4)$, for some absolute $\delta>0$.
The bounded case has upper bound $O_x(2^k/\sqrt k)$ by PR232.
The proof uses [moving digits](backward/ACTIVITY.md) and
[paired walks conditioned at the end](backward/BRIDGES.md).

[Three parity words](returns/CUBIC.md) gives a lower bound of
order $n^{1/0.9346}$ for every fixed positive power mean of n
consecutive distinct shortcut states. It also proves a bound on
the number of starts in a translated interval whose trajectories
neither halve nor rise by the stated factor at the sample dates.
[Cubic.lean](returns/Cubic.lean) verifies the moment inequality
and exponent comparison. The [finite checks](returns/test_cubic.py)
cover the carry identity and numerical moments.

[Even departures](horizon/SAMPLES.md) gives an elementary
proposed lower bound of order $(\log N)^2$ on every ordinary
trajectory, counting even steps with multiplicity. This
strengthens the near-origin window in TRIT_WINDOWS. The
earlier RUNS result still treats the number of distinct
interrupted odd transitions and varying powers.

[Samples.lean](horizon/Samples.lean) verifies propagation of
the short integer relation and the finite upper bound for a
late sample. [Scale.lean](horizon/Scale.lean) checks its use
at a specific integral choice of sampling parameters.

[Large valuations](horizon/WEIGHT.md) distinguishes the number
of interrupted odd transitions from the sum of their logarithmic
costs. [Real Fourier decay](horizon/LOG_DECAY.md) applies the
same sampling method to the ratio 2/3 with any fixed bit bias.

[Weight.lean](horizon/Weight.lean) verifies the stronger
product lower bound on the odd clock. The real Fourier note
also treats a range of rational contractions.

[Even dates on a late interval](horizon/NET.md) exclude
concentration near a single phase over a range of real
periods.

[Rectangle.lean](horizon/Rectangle.lean) verifies the
algebraic obstruction for an array of samples.

[Interruptions on each path](section/RUNS.md) and
[signed sparse sums](section/SPANS.md) propose an effective
$\gg\log N\log\log N$ lower bound on the number of odd
departures with at least one extra halving. The same order
applies to the number of pieces of a simple parity prefix when
the pieces may have arbitrary periods up to $N^\theta$, for
each fixed $\theta<1$. The input is the quantitative Subspace
Theorem of Evertse and Ferretti. The result still permits zero
limiting frequency of extra halvings.

[Changing centers](section/BLOCKS.md) extends the squared
logarithm to arbitrary powers with periods up to a fixed
sublinear power of the horizon, on distinct paths with
a power-saving clock discrepancy. [Blocks.lean](section/Blocks.lean)
checks the exact sampled recurrence.

[A local integer recurrence](horizon/LOCAL.md) proposes a stronger
obstruction for an exponentially growing odd path. If its corrected
height is algebraic of degree $d$, the number of extra halvings
through odd date $n$, divided by $n^{1/(d+2)}$, must tend to infinity.
Algebraicity is an extra hypothesis.

[Endpoint Fourier test](horizon/ENDPOINT.md) bounds a fixed Fourier
transform from below at the endpoints of every actual path. Its
[Lean proof](horizon/Endpoint.lean) covers the finite error and charge
bounds under the stated test hypothesis. A bound on the individual
Fourier values sufficient to force many even steps remains open.

[Digit ranks](backward/DIGIT_RANKS.md) tests potential descent
functions. The proposed obstruction covers sums of costs on digit
blocks in any finite set of bases, with a bounded perturbation.

[Effective cutoff](section/EFFECTIVE.md) is **conditional on the
announced effective Subspace Theorem**. A coordinate basis chosen
after each rank drop allows the announced conclusion to be reused
on signed samples. The resulting cutoff is separate from the
unconditional scale-count theorem.

## Cycles and two trajectories

[Clock discrepancy on signed rational cycles](returns/SPAN.md)
gives an order test at the actual reduced denominator.
[Examples attaining the bound](returns/SHARP.md) exhibit
exponentially many primitive positive rational cycles with
height ratios tending to nine along the indicated sequence.
[Span.lean](returns/Span.lean) and [Sharp.lean](returns/Sharp.lean)
check the crossing inequalities, finite tables and certificates.
[Finite tests](returns/test_span.py) check 477 examples.

[Positive density of disagreements](returns/DENSITY.md)
requires a positive fraction of unequal valuations at every
nonzero shift of a primitive cycle with max/min ratio at
most 6.5, using the stated irrationality measure. The ratio
12 result includes an order hypothesis. [Density.lean](returns/Density.lean)
and [numerical checks](returns/test_density.py) treat its
finite inequalities.

[Corrected cyclic tags](returns/TRANSLATE.md) excludes all
sufficiently long cycles in the exponential family of SHARP
from having integer states, using the indicated external
irrationality exponent bound. The elementary bound on the
product of denominator and maximum state is independent of
that input. [Translate.lean](returns/Translate.lean) and
[finite checks](returns/test_translate.py) cover the
corrections, digit comparisons and numerical costs.

[Nine aligned visits](returns/ALIGN.md) gives a choice between
visits above a specified multiple of the minimum and many copies
of a nine-state configuration near the fourfold threshold.
[Align.lean](returns/Align.lean) and its
[finite test](returns/test_align.py) verify the table, local
constraints and numerical comparisons.

[Multiple cycle clocks](returns/SHEETS.md) proposes a strict reciprocal
sum inequality at every cut of the sorted dyadic labels in a noncoprime
cycle. It does not exclude the coprime case.

[High visits](returns/HIGH.md) bounds the gcd of the two cycle clocks
by one plus the number of visits to odd states at least nine times
the minimum plus two.

[Disjoint differences](returns/AXES.md) proposes an upper bound
below 0.393 on the limiting exponent of a cycle's odd period
relative to its minimum, when all but a vanishing proportion of
visits are within a factor $4+o(1)$ of this minimum. The numerical
margins are checked by [AxisRates.lean](returns/AxisRates.lean).
The same threshold and disjoint pairings also occur in
[PR 229, Independent12Axes](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/independent/Independent12Axes.md),
with different choices of the weights.

[A weighted Hamming graph](returns/SPECTRAL.md) sharpens the
collision threshold in the earlier fourfold spread argument.
Under the stated inputs every interval of $Q$ odd dates in a
large primitive cycle contains at least $Q^{0.0649-o(1)}$ visits
above $R$ times its minimum, for each fixed $R<4$, with $Q$ the
reduced denominator of the gap average. Lean checks the finite
spectral bound and numerical constants.

[The complete cycle denominator](returns/RATIONAL.md) treats
positive rational cycles confined to less than four times their
minimum. It separates an unconditional inequality from explicit
consequences conditional on an irrationality exponent.
[Chord.lean](returns/Chord.lean) checks the finite chord
calculation, multiplicity and margins. [The tests](returns/test_rational.py)
include repeated differences.

[Two projections of a repeated difference](returns/PROJECTION.md)
strengthens the denominator estimates for positive rational cycles
of height ratio strictly below four. Its first case uses the
specified irrationality-measure input. The projection inequality,
moment bounds and rate arithmetic have a separate
[Lean proof](returns/Projection.lean).

[Shifted valuation sequences](returns/SPACING.md) constrains
the number of mismatches of two shifted segments and the
modular spacing of sparse mismatches on cycles. The
[Lean file](returns/Spacing.lean) verifies the finite transfer.

[Order of the shift](returns/ORDER.md) gives a lower bound
on discrepancies for every shift of growing order, including
cycles with large individual valuations. [Order.lean](returns/Order.lean)
and [finite tests](returns/test_order.py) cover the combinatorial
steps.

[Changing periods](returns/PIECES.md) gives a quantitative
bound on mismatches of odd valuation words even when
individual valuations are unbounded.

[Two tracks](returns/LIFT.md) proposes an explicit
bound on the number of scales with few unequal valuations
between two trajectories with distinct states.

[Carry digits at several offsets](returns/NORMAL.md) uses
the [real frequency estimate](section/DIGITS.md) to bound
how much of the outside word must be retained to read
specified binary and ternary blocks. [Normal.lean](returns/Normal.lean)
checks the two carry translations.

[Variable shortcut lengths](returns/SHORT_CARRY.md)
removes all upper height conditions on the cycle and uses
two nested future words to cancel an unknown height.

## Finite and stationary real and ternary coordinates

[The bounded-seed criterion](backward/Strip.lean) checks in Lean
that convergence on odd starts is equivalent to arbitrarily late empty
strip levels at every fixed cap. The probability integrals are separate
written arguments.

[One dyadic grid](backward/CLOCK_ATOM.md) proposes a
test equivalent to the full conjecture. It also identifies
the possible atom at zero on a rescaled real ray with the
weighted set of failed odd starts. [ClockAtom.lean](backward/ClockAtom.lean)
checks the atom estimate and decreasing weight inequality.

[One binary expansion](section/PREFIX.md) proposes the
distribution of counts near the negative real ray. A set of
vanishing relative size carries the limiting mean. The local
limit on a square-root scale involves marked coalescing
Brownian motions. [Prefix.lean](backward/Prefix.lean)
checks the stabilization for each input.

[Real trace](backward/REAL_TRACE.md) proposes
a pointwise density on the odd ternary grids and a law of rational
landings conditional on a Fourier estimate in the recovered notes.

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
uses two independent counts.

[A real window that isolates the cycle of one](section/WINDOW.md)
proposes a fixed-width logarithmic test for the entire
conjecture, plus a formula separating basins by their
cycle rates. [Window.lean](section/Window.lean) checks
the exclusion and exact two-step rescaling on the ray.

[Changes in slope](section/JUMPS.md) bounds each jump below by
a constant times the total period at its rate and gives a second
proof of the positivity needed for the window criterion.
[Siblings.lean](section/Siblings.lean) verifies disjoint entrances.

[Tilted finite words](horizon/OVERSHOOT.md) proposes total
variation mixing at a power of the word length beyond the
natural trit depth, subject to the PR 231 pressure argument.

[Marked ternary mixing](section/MARKED.md) adapts Tao's white-point
estimate to keep the exact odd endpoint and the two clocks. It gives
a binomial smoothing estimate for the erasure count against arbitrary
predictions using the endpoint and the division count.

[Short trit intervals](section/TRIT_WINDOWS.md) proposes the
sharp threshold for uniform interval averages of the finite
Syracuse density. At the threshold the excess has at most one
atom per limiting profile. Near the origin we go below this
threshold by more than any power of the precision after removing
the point −1. [Strict columns](section/STRICT.md) derives the
needed convergence from the extra-trit argument in MARKED.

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

[One dyadic representative](backward/ONE_POINT.md) gives a proposed
test for both types of failure at a single ratio of trit and binary
precisions. It assumes the strict-column estimate of PR 231 and
leaves the required upper bound for a singular weight open.

## First visits and exact times

[The erasing rule](section/RULES.md) works on the nonnegative
representative of an odd integer. The Wensink partial map has a unique
inverse where defined. Adding one erasing rule restores an exact
equivalent of full convergence. [Lean](section/Section.lean) checks
both directions.

[Inverse rows at prescribed erasures](section/ROWS.md) gives a proposed
power bound uniform over every target, preserving the full unbounded
time between erasures. At any fixed erasure number the complete row
weights converge in empirical law and first moment to their Haar versions.
The cutoff argument allows the erasure number to grow in one tail bound
but gives no uniform estimate on the contribution of a prescribed small
start.

[All-time residue cover](section/COVER.md) and
[Budget.lean](section/Budget.lean) bound every translated interval
of inputs hitting a prescribed target with few erasures, together
with all inputs remaining below that erasure budget through the
specified horizon. Only the erasures are budgeted on a successful path.

[Erasure clock](section/CLOCK.md) proposes an upper bound for visits
to a union of moving target trajectories on every translated interval.
The erasure budget for a power saving rises from just below $m/6$ in
the elementary argument to just below $m/(3(2-\log_2 3))$ in an
interval of length $2^m$. This step uses a published second-moment
bound for the ternary Syracuse law. Matching sharpness at the level of
exponents uses the separate proposed lower bound of PR 231.

[Harmonic sums at first visits](section/FLOW.md) and
[local limit with all minima retained](section/RENEWAL.md)
propose a joint limit for the first global minimum of the section
and the number of erasures before that visit. The probability
at minimum zero is a limit of complete inverse rows of fixed
erasure count, divided by $\log(4/3)$. Its equality to one is
open. The implication from density one to universal convergence
uses the separate fixed-target positivity theorem.

[Exact predecessor counts](horizon/GRADES.md) identifies
the central binomial profile at a fixed first target,
retaining both shortcut steps and odd departures. There
is also a version for signed differences in these two
counts in a hypothetical escaping component.

[Two independent lists](horizon/TWO_LISTS.md) gives a uniform
lower bound at every ternary unit for grades near $pn$ when
$h(p)>2p\log 3$, conditional on the pressure theorem of PR 231.
It implies at least $H^{0.354}$ starts synchronizing with an
escaping orbit at each large corrected height $H=\xi(x)3^k$.

[Minimum corrected heights](horizon/MINIMA.md) identifies
the exact upper exponential rate of these counts in terms of
the lower growth rate of the minimum of each synchronized row,
conditional on the two inverse estimates of PR 231.
[Minimum.lean](horizon/Minimum.lean) checks the height updates
and finite inequalities for the corrected minima.

[Reflection at an odd run](section/REFLECTION.md) identifies an
entire layer of predecessors for $3x+a$ with one for $3x-a$.
[Reflection.lean](section/Reflection.lean) proves the bijection
and a deadline for the $3x-1$ arrivals. [Finite checks](section/test_reflection.py)
compare the two inverse trees. The written application gives a
convolution for synchronous counts if the minimum rises at
asymptotic frequency one. [Size of the reflected layers](section/EVEN_SHELLS.md)
predicts $(3/2)^{k+o(k)}$ starts for k even departures and
locates them on the exponential scale, using the inverse entropy
arguments in PR 231.

[Alternating.lean](horizon/Alternating.lean) and
[finite tests](horizon/check_alternating.py) verify the
residue arithmetic for redrawn blocks. [ThinWidth.lean](horizon/ThinWidth.lean)
checks iteration of the displacement bound.

[Revealing future bits](horizon/PREDICTION.md) gives a
threshold for conditional decay as a function of frequency
under the hypotheses of the real correction theorem.
[Displacements at growing widths](horizon/THIN_WIDTH.md)
treats sufficiently large entropy dimension.

[Fourier decay for real displacements](horizon/RAJCHMAN.md)
uses [recurrence in scale](horizon/RECURRENT_SCALE.md) to
propose decay at all real frequencies under positive entropy
and excess odd steps, for arbitrary ergodic parity laws.

[Multiplied corrected heights](horizon/SHIFTS.md) proposes
equidistribution in moving averages over the grades, and for
each late grade under a conditional uncertainty hypothesis
on the parity block erased.

[Real correction entropy](horizon/CORRECTION.md) computes the
entropy dimension of the limiting displacement of a stationary
ergodic trajectory with excess odd steps. [Late grades](horizon/TRIT_TAILS.md)
bounds the frequency of other integer states with the specified
corrected heights and bounded displacement.

[Auxiliary moduli](horizon/AUXILIARY.md) gives entropy dimension one
away from two and three for any ergodic stationary process of
positive parity entropy. It obtains a conditional Haar measure on
cosets if the exterior bits do not determine every missing block.

[Alternating digit blocks](horizon/ALTERNATING.md) uses
both directions of a stationary law of ternary digits to prove
full entropy dimension of the dyadic carry when the digit process
is ergodic with positive entropy. This restricts the grades capable
of bounded displacement.

[Corrected displacements](horizon/WIDTH.md) gives counts
in exponential distance bands below each corrected height,
for a row whose minimum has strictly positive lower growth
rate on the log scale.

[Transfer through falls](horizon/TRANSFER.md) shows that only
finitely many translates of a fixed starting point can lie in a
single synchronized row. In the stated ranges it carries the
membership tests between two groups of grades by a signed
rational trajectory. [Transfer.lean](horizon/Transfer.lean)
checks the signed arithmetic, the comparison of the costs and
the pairing rule. [Finite tests](horizon/check_transfer.py) use
exact rational numbers.

[High-frequency cancellation](section/PHASE.md) proposes bounds
smaller than every inverse power of the log of the frequency for
the actual log corrections. This works even in the sum of absolute
values over all target and clock labels of a sparse stopping set.
It includes all minima at once. The power saving in the starting
window uses an elementary second moment over high digits. The
extension to arbitrary heights uses the signed trit estimate.
[Phase.lean](section/Phase.lean) checks the integer grouping.

[Curved phases](section/CURVE.md) extends the high-digit argument to
functions of the correction product with nonvanishing second derivative.
An elementary descent estimate on a single octave makes it possible
to count the parameters left after the early paths meet.

[The product itself](section/LINEAR.md) has a different proposed
Fourier estimate, of order $1/\sqrt{\log |t|}$, retaining both
shortcut clocks and each target. An exact shift lets trit
cancellation and counted merger contribute multiplicatively.
[Linear.lean](section/Linear.lean) checks that freezing the trit
still leaves a complete binary period.

## Neighboring starts and leading digits

[Intersection dimension and normality](section/INTERSECTION.md)
proposes an answer to the question in rStation 301 §9(c).
For any stationary ergodic law of positive entropy on the low
binary digits, almost every input has a normal Collatz parity
tape, jointly independent in empirical frequencies of its
binary digits. This applies also to polynomial images and in
the opposite direction from a parity source to ordinary digits.
[Intersection.lean](section/Intersection.lean) checks how two
conditional futures determine the common slope up to a bounded
number of high bits when their inputs differ early.
It does not establish normality for any ordinary integer.

[Explicit deviation exponents](section/DEVIATIONS.md)
bounds high odd counts under binary digit restrictions.
For example, among the n-bit inputs with no adjacent binary
ones, at most $2^{(0.644198+o(1))n}$ are at or above their
original value after n steps.

[A Haar input inside a biased family](section/DIRECTIONS.md)
extends the stationary independence assertion to every finite
number of outputs at arbitrary input bias. It uses a conditional
translation from the first two input bits. [Directions.lean](section/Directions.lean)
checks the finite law comparison and the translation arithmetic.
The polynomial
application needs a separate estimate on near coincidences.

[Common leading terms](section/BRANCHES.md) proposes a joint
law for terminal colors of any fixed list of positive-degree
polynomial inputs. It extends PR230 to the cases where the
leading coefficients agree up to powers of two and three.
For the indicator of reaching one, with natural density p,
consecutive squares disagree with limiting density $p(1-p)$.

[Binary words on powers](section/WORDS.md) deduces that
even one missing finite word of successes and failures on
consecutive squares would suffice to prove Collatz. This uses
the proposed joint law and known positivity inputs. No such
word is proved absent.

[Polynomial images](section/POLYNOMIAL.md) proposes joint
normality of the parity tapes of $x,x^2,\ldots,x^d$ on the first
n dates for x uniform modulo $2^n$, and independent Brownian
limits for their odd counts. [Stationary slopes](section/SLOPES.md)
derives full independence using a finite torus maximum principle.
[Contact.lean](section/Contact.lean) proves the finite contact
count. [Checks](section/test_polynomial.py) cover the shifted
Taylor formulas, including a signed cubic, and waiting classes.
The two-coordinate version also allows an exact atypical
odd count on x, including the range of net growth.

[Uniform Fourier convergence](section/BOUNDARY.md) proposes
uniform convergence on the whole circle for the harmonic series
of a centered mark with power-decaying errors along edges. It uses a
[dyadic approximation test](section/DYADIC_ARCS.md) for
a large correlation with any joint endpoint and count test.
The two-lift comparison there is based on the Subspace Theorem
and the S-unit equation theorem.

[Quadratic harmonic series](section/QUADRATIC.md) gives a power
bound outside rational arcs for any bounded endpoint and grade
test, and proposes uniform harmonic convergence on the full
two-parameter torus for centered marks with decaying errors.
[Quadratic.lean](section/Quadratic.lean) proves an exact energy
identity with the full remaining binary suffix visible. This
also controls blocks of high binary digits of a quadratic.

[Disk algebra tests](section/DISK.md) express the full question
as a kernel problem and the escape question as range membership
for a compact perturbation. [Disk.lean](section/Disk.lean)
checks a finite coefficient criterion.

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

[Survival of several arms](backward/SURVIVE.md) gives upper
bounds up to arbitrarily small losses in the exponent
$d(d-1)/4$ for d affine copies. For three starts the octave
frequencies of complete separation are summable.

[Quantitative comparison with Brownian motion](backward/RATES.md)
uses the Fourier one-norm estimate. [Leading coefficient](backward/VANDERMONDE.md)
proposes the exact first-merger exponent $d(d-1)/4$ with a power
remainder and a harmonic coefficient from the expected Vandermonde
product of the grades. A zero coefficient forces decay faster
than every inverse power. The upper bound also supplies the
endpoint exponent in the next estimate.

[Survivors in a growing family](section/POPULATION.md)
extends the separated-arm exponents to the event that any
d of exponentially many arms survive, using bounds on every
fixed moment of the number of classes.

[Intermediate counts](section/LANDSCAPE.md) gives the
exponential number of starts at each rescaled odd count in
a block. [All colors present](section/PALETTE.md) then predicts
the multiplicity exponents and the joint law of the nearest
changes to the left and right. Two blocks of matching log
width have exactly the same sets of early counted classes
with probability tending to one in the specified regime.
[Landscape.lean](section/Landscape.lean) proves the first
contraction window and grade-contact lemmas. [Exact tests](section/test_landscape.py)
check the slides and the contraction estimates.

[Moving configurations](section/MOVING.md) extends the fixed
cuts of [PR 230, INTERFACE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
to moving tuples. At polynomial separations the binary experiment
retains an arbitrary fixed fraction below one of the low source
bits. At subpolynomial separations the leading cut constants apply
with any sublinear prefix.

[Digits at comparable heights](section/DIGITS.md) proposes
ordinary word frequencies in every sufficiently long digit
interval, except at a power-saving fraction of the dates on
a sufficiently long stretch. It uses a real phase estimate far
beyond the frequency range from rotation discrepancy alone.
It does not cover short passages through a height band.

## Denominators and rational approximation

[Denominator sums](backward/DENOMINATORS.md) and
[prime averages](backward/PRIME_AVERAGES.md) use the proposed
strict-column hypothesis of PR 231. A single escaping positive orbit
would force a common positive absolute discrepancy at every allowed
denominator. A weighted average vanishes after normalization at
almost every translation. The identity translation remains open.

[A ternary Poisson equation](backward/TRIT_POISSON.md) classifies
signed solutions in terms of escaping components. It proposes a
one-sided test using only upper bounds and positive drift.
[TritPoisson.lean](backward/TritPoisson.lean) verifies that
arbitrarily deep feasible arrays with a single fixed cap imply an
escaping positive integer trajectory.

[Binary stopping rules](backward/STOPPING.md) proposes a
uniform cost law on finite cuts of the binary tree, including
a test near the origin. [Corrected heights on rays](backward/RAYS.md)
describes the transition from escape mass to full mass at the
moving Gaussian scale.

[The smooth source](backward/BARRIER.md) converts the strict-column
estimate (S) into a conditional positive current identity on each
rational lattice. Its sign gives inward flux. On a simple ray the
tail of the source equals the incoming weight plus all subsequent
sibling weights. A uniform bound on the limiting potential along
all large nonperiodic states is still missing.

[Rational flux](backward/RATIONAL_FLUX.md) proposes an exact formula
for the deficit at each denominator in terms of escaping record
starts, and an entropy bound uniform in the denominator, assuming
the strict column estimate (S).

[A binary grid test](backward/BINARY_GRID.md) writes the escape
deficit as the linear excess of a rational sum with one binary
residue per gap word. [The finite check](backward/check_grid.py)
uses direct forward iteration. The upper bound at the leading
constant remains open.

[Stripping powers of three](backward/THREE_FACTORS.md) extends
the centered rational sum to all odd denominators. An escape
would give a squared logarithm in the proposed lower bound
for its aggregate excess.

[All denominators](backward/ALL_DENOMINATORS.md) proposes a
cubic logarithmic excess from even one escaping odd rational.
The reverse estimate for the finite sum is open.

[Left Farey arcs](backward/FAREY.md) localizes a hypothetical
aggregate escape excess to at most one close approximation
per word.

[Farey checks](backward/check_farey.py)
cover the arithmetic with both denominator factors.

[Primitive fractions](backward/PRIMITIVE.md) tests one
denominator in windows approaching inverse trit precision.
[Local limits at rational angles](backward/MICROSCOPE.md)
identifies the signed shell difference with the inward flux.
Both arguments use (S).

## The prime trace and survival

[Frequency cancellation](section/FREQUENCIES.md) gives an
exact identity for every fixed numerator after removing powers
of two and three. Summation at fixed trit precision instead
recovers the escape deficit. There is no justification here
for exchanging those limits.

[The logarithmic multiplier](backward/LOG_MULTIPLIER.md)
treats the real and ternary terms in a prime-power decomposition.

[Dyadic valuation weights](backward/DYADIC_TOWER.md) expresses
a Fourier sum over the powers of two using the original orbit
followed by a fair binary walk.

[Prime powers](backward/PRIME_TRACE.md) proposes an asymptotic
at the identity for the von Mangoldt weighted discrepancy. A
finite version smooths the largest primes in a real variable.
The coefficient compares the odd count on each escaping
trajectory with a fair continuation.

The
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

[Real translations](section/PLATEAU.md) proposes that each
new trit layer on rational grids tends locally uniformly to
the constant given by the escape deficit. The result is
uniform over all denominators prime to six.

The
[noninteger test](backward/OFF_INTEGER.md) removes every
integer sample. An integer escape would force at least
order $d\log d$ in this cumulative prime trace.

[Height profile](section/PROFILE.md) approximates the
cumulative real fold on its full period by the decreasing
tail of a positive distribution of orbit heights. Integrated
absolute error with logarithmic measure is $O(D)$ at depth
D, uniformly in the denominator.

The [dyadic profile](backward/DYADIC_PROFILE.md)
and [fair continuation](backward/FAIR_CONTINUATION.md)
identify a second contribution to the prime trace, still
detecting escapes after the integer term is subtracted.

## Fourier moments for many inputs

[Extra digits with a gap histogram](backward/OVERHANG.md)
and [translated progressions](backward/SLIDING.md) apply
the primitive estimate to joint distributions with the exact
clock retained. For odd moduli through $\exp(m^{1-\delta})$
they propose error $O_{A,\delta}(\exp(-A(\log m)^2))$, where
m is the smaller of the observation time and the bit length
of the interval.

[Hot.lean](backward/Hot.lean) verifies finite arithmetic
for the mixed phase estimate. [Finite checks](backward/check_hot.py)
compare the mixed phases and progression endpoints.

[Primitive trit phases](backward/HOT.md) proposes decay faster
than $\exp(-A(\log h)^2)$ for each A at trit depth h, allowing
a real Fourier test and arbitrary symmetric marks on gaps, with
the stated Subspace Theorem inputs.

[Wiener norm](backward/WIENER.md) proposes an exponential saving
over the square-root scale for the Fourier one-norm of terminal
parity, even summing the norms at separate grades.
[Wiener.lean](backward/Wiener.lean) checks the finite energy
identities by Parseval with the character conditions stated.
[Finite checks](backward/check_wiener.py) verify the matrix
identities, including carries.

[Exact carry sums](horizon/CARRY.md) gives a strict exponential gain
over a congruence estimate when a rational sum of four carries is
fixed and a finite positive-drift test holds. Run
`python -B horizon/check_carry.py` for the two finite certificates.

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

[Sparse prediction](horizon/SPARSE.md) and
[summability](horizon/SUM.md) take a separate route to
uniform congruence estimates for sufficiently many independent
samples. The summed Fourier tail at some finite even moment
is proposed to beat every inverse power of trit or binary
depth. The moment is not numerically specified.

The summability calculation uses a clock-dependent phase
normalization. Its original unscaled frequency identification
was incorrect. The correction and finite lift test are in
[SUM §6](horizon/SUM.md#6-removing-the-clock-conditioning)
and [check_sum.py](horizon/check_sum.py).

[All biases](horizon/ALL.md) and [the mixed-digit test](horizon/MASK.md)
propose a summable Fourier power estimate for both affine series at
every fixed bias in $(0,1)$, including critical drift. For high
enough powers the summed decay improves with the power. This result
concerns independent copies. [Forced.lean](horizon/Forced.lean)
checks the arithmetic for detecting and testing a forced jump.

[Separated totals](horizon/SEPARATION.md) uses a signed Subspace
Theorem estimate to limit how many clock totals can yield sparse
Fourier lifts of a single frequency.

[Conditioning on the clock total](horizon/BRIDGE.md) proposes
a primitive Fourier bound of order at most the inverse square
root of the precision, up to a subpower. This includes critical
drift. [Resonances](horizon/RESONANCE.md), using [real frequencies](horizon/REAL.md),
give a matching exponent on the specified side of the transition.

[Clock entropy](horizon/CLOCK.md) removes subpower factors
from the primitive Fourier upper bounds by a quantitative
two-list version of the signed scale argument.

[Critical decay](horizon/CRITICAL.md) and [reverse lifts](horizon/REVERSE.md)
propose an additional inverse square root in the Fourier bound
at zero real drift, up to subpowers.

[Reverse.lean](horizon/Reverse.lean) and
[the congruence checks](horizon/check_reverse.py) treat the finite
arithmetic of the reverse frequency lifts.

[Large Fourier coefficients](horizon/PEAKS.md) identifies their
locations and proposes limiting constants for high moments
in the specified noncritical regimes.
