# Integer fibres and ordinary trajectories

**OPEN.** The question is whether every positive integer reaches 1 under
$T(2n)=n$ and $T(2n+1)=3n+2$. There are two ways to fail. One would
be an additional cycle, the other a path tending to infinity. All
claims in this packet are exploratory.

## Two finite sums that test the two failures separately

[Balanced](spectrum/BALANCED.md) uses all n-element subsets of
$\{0,\ldots,2n-1\}$ and a single modular inversion. The proposed
criterion detects additional cycles and escaping orbits separately
by two bounded nonnegative rational sums. Each type of exception
would force a strictly positive lower limit for its own sum.
Finding a subsequence tending to zero for each remains open.
[Lean](spectrum/Balanced.lean) covers the finite decoding and
injections. The proof uses the written whole-grade estimate of PR 233
and earlier outside inputs. [Exact tests](spectrum/check_balanced.py)
cover 956,382 words.

## Starting evidence

[Recovery and replay](RECOVERY.md) identifies results saved from earlier
runs by content, with two independent Lean replays. The main distinction
in both arguments is between a restriction on each individual orbit
and a counting bound that still permits exceptional starts.

## Prescribed collisions

[Equal offsets on a line](translates/TRANSLATE.md) shows that, for one
fixed $0<x\le 2^k$, equality between the outputs from two designated
translates detects the date the orbit of $x$ reaches the standard pair.
The [Lean proof](translates/Translate.lean) uses no hypothesis on a
limiting distribution. Equality of component colors alone is weaker.

## Binary windows and cycles

* [Counting parity and high parts](bands/BAND_CODE.md) proposes a uniform
  positive frequency for every fixed binary word near the low end of
  distinct paths bounded by $N^B$ with $B<3.2705$. The [decoding
  lemmas](bands/BandCode.lean) are checked separately in Lean.
* [Curvature averages](cycles/CurvatureAverages.md) bounds the discrepancy
  of means on neighboring ranks in a cycle of spread less than four.
  This written argument assumes the rank curvature condition from PR 229.

## A positive frequency for arbitrary polynomial height

[One signed remainder](intersection/ONE_SEED.md) gives a proposed lower
bound $cN/(1+A)$ on visits by odd states to any designated word in
positions $[A,2A+C]$ for $A\le(1-\epsilon)\log_2 N$. It applies to
distinct inputs along a trajectory bounded by $N^B$ for any fixed
$B$. [Residual.lean](intersection/Residual.lean) checks the exact
finite counting step. A positive frequency for every word in a band
does not specify the parity bias.

## Prediction inside a moving band

[Delayed parity](bands/DELAY.md) uses a bit determined by rounding
at an earlier date. It increases the range for a positive fraction
of visits to a **fixed-width** moving band to $B\le 3.3954$
for $0\le A\le (B/5)\log_2 N$, or $B\le 3.9028$ for a
smaller positive fraction of $\log_2 N$. The exact
[prediction](bands/DelayedParity.lean) is checked in Lean.
[CurvatureAverages.lean](cycles/CurvatureAverages.lean) checks
the finite array bound used in the cycle calculation above.

## Distance to periodic words

[Changing the periodic reference](phases/EDITS.md) proposes an
elementary lower bound of order $(\log N)^2$ on the edit distance
of a simple length-$N$ parity tape from any periodic target of
period at most $N^\theta$, with $\theta<1$ fixed and initial bit
length at most $N^\theta$. The argument also treats different
periodic pieces under a cumulative odd-count hypothesis.
[Variable.lean](phases/Variable.lean) checks the finite moving
exponents and obstruction using a pinned lemma from PR 233.

## A gap for the simultaneous fourfold and valuation restrictions

[Fourfold](cycles/Fourfold.md) gives a proposed period bound
$p\le s^{133/400+o(1)}$ along any sequence of primitive cycles with
minimum $s$ in which all but $o(p)$ odd departures have both
$x_i<4s$ and $a_i\le 2$. The exponent is strictly below $1/3$.
Combining this with the external two-logarithm estimate in that note
excludes such a sequence. This is a restriction on two observables
together. The [Lean certificate](cycles/FourfoldRates.lean) covers
finite rate calculations and concatenation. The arithmetic injection,
recursive counting and limiting arguments are written.

## Reading the same remainder backwards

[Reverse decoding](bands/REVERSE.md) now gives a positive fraction
of visits in a fixed-width band at all
$0\le A\le (B/4)\log_2N$ when $B<4$, and through a smaller
positive multiple of $\log_2 N$ for $B\le6.8073$. The further
extension to $B\le7.3414$ assumes an inverse theorem in PR 231.
[ReverseRemainder.lean](bands/ReverseRemainder.lean) verifies
the remainders' interval bounds and the relation between the two
coding costs.

## A Fourier condition near the minimum

[Short frequencies](cycles/WIENER.md) gives a necessary concentration
of an explicit product on the initial frequency interval if a long
odd segment spends at least a fraction $1-10^{-6}$ below four times
its lower bound. [Wiener.lean](cycles/Wiener.lean) checks the
small-degree moment bounds. The missing estimate is an upper bound
on that particular interval.

## Uniform separation under changes of alignment

[Two paths](phases/TWO_TRACK.md) proposes a bound of order
$\log N\log\log N$ for disagreements at **every** nonzero shift
of an integral cycle in shortcut time. More generally, n-column
alignments with fewer than k errors occur on only $2^{O(k)}$
dyadic scales under initial height and distinctness hypotheses.
[TwoTrack.lean](phases/TwoTrack.lean) checks the block and
divisibility identities, survival of the nonzero evaluation and
partial summation. The rank proof, application of Evertse–Ferretti
and descent are written.

## A fixed width throughout the interior at every polynomial height

[Interior positions](bands/INTERIOR.md) now allows every fixed
$B>0$. For $A\ge\eta\log_2 N$, if a positive fraction of the
distinct states reach $2^A N^\eta$, a positive fraction of N
odd states display the prescribed word somewhere in $[A,A+C]$.
[Interior.lean](bands/Interior.lean) checks the bound when the
terminal real remainder is carried backwards.
[Tests](bands/check_interior.py) include the greedy basis inequality.
The compactness and Subspace Theorem arguments are written.

## Checking parity much later on a common translate

[Distant parity bits](translates/LATE_HAMMING.md) proposes that a
random common high part detects all nonterminating offsets
$x\le 2^{m/\log^3(2m)}$ simultaneously with probability tending
to one. It uses m parity comparisons after a delay of $24m$.
The [Lean check](translates/LateHamming.lean) covers the
deterministic gap and two-branch restrictions. The probability
proof is written, and the further density consequence has
external inputs. A delayed finite path can give a false positive.

## Sums of leading parts on a very high segment

[Counting near an exponential relation](waves/FEW_SUMS.md)
uses Habegger's approximation theorem for definable families.
On a length-n segment above a sufficiently large power of n,
each target has at most $O(n^\epsilon)$ representations by a
fixed number of positive weighted leading parts, even after
rounding to a sufficiently fine grid of polynomial size.
This gives high moments for a range of frequencies.
[FewSums.lean](waves/FewSums.lean) checks separation on a piece,
the rounded count and a symmetric kernel inequality.

## Accuracy in the exponential relation

[Quantitative counting](waves/QUANTITATIVE.md) proposes a uniform
dependence on the residual precision for the preceding argument.
It bounds the number of integer exponent tuples by
$(W\log(2T))^A T^{A/W}$ when exponents have size at most T
and cancellation is accurate through $W^A\log T$ natural-log
units, subject to explicit lower bounds on proper subsums.
The proof uses algebraic curves and smooth parametrization of
restricted Pfaffian sets. It is written mathematics.

## Cancellation down to any logarithmic distance from the floor

[Simultaneous translation](waves/COEFFICIENT.md) proposes
$D(v)=o(1)$ for a prescribed growing frequency up to
$S/(\log S)^\kappa$, for every fixed $\kappa>0$ and every
odd segment of length at least $S^\eta$ above S. It uses
the quantitative theorem, and applies also to the ternary
leading parts in shortcut time. [Packets.lean](waves/Packets.lean)
checks multiplicities of ordered lists of exponents and the
final ratio inequality. This remains short of a result at
a bounded distance from the floor.

## Statistics in a growing band at fixed absolute positions

[Fair words](bands/ABSOLUTE.md) proposes fair frequencies under
two alternative hypotheses on distinct paths of comparable
logarithmic height, using sumset saturation in PR 230 and
Rudolph's theorem. In particular, in a bounded height ratio the
width can diverge arbitrarily slowly and the band may begin
at the units bit. This is a frequency **within** the band.
[Absolute.lean](bands/Absolute.lean) checks the carry and
interval estimates. [Finite tests](bands/check_absolute.py)
also exercise the passage to sums.

## A test at the transition from rational to integral inputs

[Crossing](translates/CROSSING.md) proposes the first trit
Fourier coefficient for the smoothed experiment with denominator
$3^k$ and numerator of order $4^k2^{s\sqrt{2k}}$.
Under the stated landing-law and strict-column inputs,
a nonempty invariant set of sufficiently large minimum would
force a strictly positive leading coefficient at scale $k^{-1/2}$.
An upper bound contradicting this is open.
[Crossing.lean](translates/Crossing.lean) checks the affine word
formula, the interval and congruence tests and uniqueness.

## All shifts with odd heights below eight times the minimum

[EightShifts](cycles/EightShifts.md) proposes a uniform positive
fraction of unequal native valuations at every nonzero shift
of a sufficiently large primitive cycle in this range, with
the same external two-logarithm input as in Fourfold.
The improvement over PR 233 concerns small-order shifts.
[EightRates.lean](cycles/EightRates.lean) checks the finite rates and
[test_eight.py](cycles/test_eight.py) enumerates the 20-date transfer
independently. This argument does not exclude high-distance cycles.

## Shift comparisons at any fixed height ratio

[Many tracks](cycles/ManyTracks.md) extends the comparison of
PR 233 to an arbitrary fixed bound on the ratio of the largest to the
smallest state. The shift must have sufficiently large order depending
on that bound. A new step uses small integer linear forms to read the
least exponent of two among many simultaneous states.
[ManyTracks.lean](cycles/ManyTracks.lean) proves the finite bound on
the number of classes, detection of the minimum, and recovery from two
windows under a readout hypothesis.
[test_many_tracks.py](cycles/test_many_tracks.py) exercises the readout.
The same external two-logarithm input applies. Small-order shifts
at large spread and cycles lacking close repeats remain open.

## First entrance into a sparse set with two clocks

[Entrance laws](bands/HEAT.md) gives a quantitative total variation
estimate retaining the actual site and both time and odd count modulo
m. The target can be infinite. Examples include arbitrary subsets of up
to $X^c$ complete forward orbits for any fixed $c<1/40$, without a
ceiling on the states. These cases allow a prescribed arithmetic
progression of small power modulus. The result depends on the cited
trit and logarithmic form estimates.
[Heat.lean](bands/Heat.lean) and
[check_heat.py](bands/check_heat.py) cover finite parts of the
smoothing and counting proof. No lower bound for the mass of
a specified hit is obtained.

## Polynomial spread and winding of the shifted columns

[Winding](cycles/WINDING.md) uses one polynomial evaluated on several
shifts of the lifted columns. Under the same logarithmic form input,
each fixed-order shift with $p/\gcd(p,lA)\ge38$ has a positive
proportion of disagreements even for height ratios up to $p^{1/100000}$.
Here l is the shift, p is the odd period and A is the total exponent
of two. Raising the threshold to 800 allows $p^{1/20}$. There is
a separate estimate for varying orders.
[Winding.lean](cycles/Winding.lean) checks the finite valuation
argument and numerical margins. Resonances of small denominator
remain outside this argument.

## Entrance after an arbitrary long parity prefix

[Restart](bands/RESTART.md) compares exact first entrance records
on translated progressions using FLOW and PAIR in PR 230.
On an octave of size X, one may prescribe any initial parity word
through $(1-\theta)\log_2 X$ steps with fixed $\theta>0$ and retain
the preceding limiting law for sufficiently sparse targets.
[Restart.lean](bands/Restart.lean) proves the exact restart identities
including a possible miss.
[Finite checks](bands/check_restart.py) also exercise 211,486 examples.
The error concerns averages on each prescribed class.

## A Brownian zero set for the input bits

[The Walsh spectrum](spectrum/WALSH.md) proposes a limit for the
**whole set** of input bit positions sampled by squared Walsh
coefficients of an orbit label of positive variance. For each
zero of a standard Brownian motion at time $1-z$, include the
interval from z to $\min(1,z/(1-\log_2(3)/2))$. This random finite
union of intervals gives the joint probabilities of missing any
fixed list of macroscopic input blocks. The proof combines the
cited PR 230 and PR 212 results with transport between octaves,
repeated independent resampling and duality of two heat kernels.
The law also applies to labels with finite exceptions.

[Walsh.lean](spectrum/Walsh.lean) verifies resampling on an
arbitrary finite cube, finite dual composition and the interval test.

## Counting trajectories above a barrier

[A binary kernel](bands/KERNEL.md) proposes a uniform $O(H^{0.93675})$
bound for the number of distinct labels of a single orbit in an interval
of length H. Its stopping argument gives an exponent 0.06325 for the
finite barrier estimate, and 0.06324 for the relative number of starts
up to X whose entire trajectories stay above R via the cited transfer
theorem. The proof uses a moving split and a weighted binary matrix.
[Kernel.lean](bands/Kernel.lean) proves the finite induction and the
scalar inequality. [check_kernel.py](bands/check_kernel.py) provides
rational enclosures. The implicit constants are ineffective.

## An entropy test for a large Fourier coefficient

[Digit entropy](translates/DIGIT_ENTROPY.md) derives a conditional
entropy deficit on every long block of both binary and ternary digits
of a rescaled leading part under a lower bound on the corresponding
coefficient. [DigitEntropy.lean](translates/DigitEntropy.lean) checks
the conditional product calculation. A sparse trajectory could still
support that deficit.

## Counting individual Walsh bits

[Individual positions](spectrum/MICRO.md) strengthens the
random support law to a joint law including the empirical
counting measure. Within the random intervals the proposed
density is one half. This gives a mean degree asymptotic of
$\sqrt{1-\mu}\,n/(2+2\sqrt{1-\mu})$ with
$\mu=1-\log_2(3)/2$. The main inputs are a sparse signed
dyadic extension of the tower argument in PR 232 and an
extension of the two-path limit maps from PR 230 to individual
flips. [Walsh.lean](spectrum/Walsh.lean) now includes the
corresponding finite parity and inversion formulas.

## A stronger bound from two successive carries

[Adjacent carries](bands/CARRY_MARGIN.md) exploits an exact sign
constraint at the next two input bits. With the arithmetic inputs
of [KERNEL](bands/KERNEL.md) it improves the proposed translated
orbit count to $O(H^{0.93588})$ and the infinite barrier exponent
to 0.06411. [CarryMargin.lean](bands/CarryMargin.lean) gives the
polynomial estimate after the signed matrix calculation, and
[check_margin.py](bands/check_margin.py) checks the numerical
margins by rational arithmetic.

## Dependent input tapes and joint output parities

[Two conditional futures](directions/TWINS.md) extends the proposed
multiple-output theorem of PR 233. For ordinary binary digits sampled
by any stationary ergodic positive-entropy law, polynomial images
have limiting empirical shortcut tapes given by mixtures of independent
fair tapes and copies, independent of the input. For instance the
images $x,5x$ are jointly normal. A shortcut parity source allows
a further alternative at equal mean drift, realized by $5x+45$
on explicit supercritical blocks. [Twins.lean](directions/Twins.lean)
verifies the algebra and the block cylinders. This random-source
result does not apply to the eventually zero binary digits of a
fixed positive integer.

## Complexity across nearby ranks

[PolynomialPackets.md](cycles/PolynomialPackets.md) rules out long
polynomial progressions in differences of trajectories on one
winding calendar. For primitive odd cycles of height ratio below
four it uses this to propose a joint entropy lower bound of
$\log_2(3)/192$ bits per site on every fixed rectangle of the
valuation field sampled along suitable near returns. The near-return
argument uses the cited external input. The finite progression theorem
is in [PolynomialPackets.lean](cycles/PolynomialPackets.lean), with
[small checks](cycles/test_polynomial_packets.py).

## Rational functions of the centered chart

[The classification](charts/LIFTS.md) finds all rational functions
with an ordinary integer value taking each step of a fixed iterate
of the full centered chart to finitely many shortcut steps. Even
with arbitrary grouping and variable elapsed times, up to reflection
there are only 104. An ordinary survivor would generate two to
eleven distinct escaping components among these maps, depending
on its residue modulo 17. The all-depth proof uses [two finite
checks](charts/check_lifts.py). Realization remains open.

[Separating polynomial observations](directions/MEETINGS.md)
rules out copies for every pair with nonproportional derivatives.
Thus the shortcut tapes from $x,x^2,\ldots,x^d$ are jointly normal
almost surely under every stationary ergodic positive-entropy binary
digit law. Even with proportional derivatives, distinct observations
that never meet have positive lower disagreement density. See
[Meeting.lean](directions/Meeting.lean) and
[the finite tests](directions/check_meetings.py).

## The real scale of a large angular coefficient

[Local packets](translates/LOCAL_PACKETS.md) gives conditional
concentration on real intervals for sums of independent samples
if an angular coefficient persists. The positivity step removing
the common phase is in [LocalPackets.lean](translates/LocalPackets.lean).
The result does not require a polynomial relation between height
and length.

## A biased shortcut input and nonlinear observations

[Curvature](directions/CURVATURE.md) treats a positive-entropy
stationary ergodic **shortcut** tape, including supercritical bias.
The proposed result gives empirical independence and fairness
for $x^2,x^3,\ldots,x^d$ even jointly with an arbitrary finite
family of affine observations as auxiliary information. More
generally the nonlinear observations can be any integer polynomials
with pairwise nonproportional derivatives. The proof uses the
variation of the starting slopes before taking a stationary limit.
The case of a fixed ordinary start is open.

[All returns](translates/ALL_RETURNS.md) proposes concentration
in a **constant** width interval per cell of any growing length
$R\le\min(V,\exp((S/V)^A))$ for $N\ge R^\eta$, for each fixed
signed sum, under persistent noncancellation at $V=o(S)$.
[AllReturns.lean](translates/AllReturns.lean) checks the restart
and summation inequalities. The proof uses COEFFICIENT above.

[Matching real heights](directions/CLOCK_MATCH.md) treats the
remaining proportional-derivative pairs for ordinary digit
sources. It rules out any positive weight of equality of the
limiting tapes without an actual aligned meeting. Together with
TWINS and MEETINGS this gives a single limiting partition for
every finite family, almost surely. See [ClockMatch.lean](directions/ClockMatch.lean)
and [the checks](directions/check_clock_match.py).

## Exact integer power sums

[Power sums](moments/POWER_SUMS.md) proposes that for distinct
consecutive shortcut states of sizes $2^{L+o(L)}$ on a segment of
length $2^{aL+o(L)}$, $0<a<1$, a fixed number of independent
samples makes the entropy of their first d simultaneous power
sums at least $(d(d+1)/2-\epsilon)L$. The proof uses the scalar
growth argument of PR 230 and exact returns under affine branches.
For bounded height ratios it works on any fixed positive
fraction of the states.

[Families and ordinary starts](directions/FAMILIES.md) combines
the second derivative argument with the matched-height result.
It classifies arbitrary nonlinear polynomial families under
positive-entropy shortcut input. With the ordinary input from
PR 230 this gives simultaneous descent by any fixed factor for
polynomial images of almost all states on long bounded-ratio
segments. The degree-one case is excluded.

## Triple sums on the folded interval

[Triple carry](cycles/TRIPLE_CARRY.md) gives an entropy upper
bound of $0.998\log_2 S$ on the sum of three independently
sampled folded values in the same small phase interval from
an odd segment in $[S,4S)$. On segments of length at least
$S^{1/3-o(1)}$, a positive fraction of triples must have
at least $S^{0.001}$ representations with equal sums at a
common list of dates through any fixed multiple of $\log S$,
up to a bounded endpoint error. See the [integer check](cycles/check_triple_carry.py).

[Projected tags](cycles/ProjectedTags.md) gives a uniform
positive entropy rate on primitive fourfold cycles after applying
two fixed polynomials in arbitrary, possibly varying rank shifts
to the unwrapped tags, except for identically zero factors. See
[the finite recurrence proof](cycles/ProjectedTags.lean) and
[the tests](cycles/test_projected_tags.py).

[Rank and mask](cycles/RANK_MASK.md) compares two weighted tests
for the folded cycle with complete-period means. An unconditional
lattice count controls the number of near ratios in the logarithmic
grid. A cycle in the stated range would force one of two power
excesses. [RankMask.lean](cycles/RankMask.lean) checks the numerical
inputs with no axioms.

[Short blocks](cycles/SHORT_BLOCKS.md) gives an exact comparison
between short and complete frequency averages for products
supported on a bounded number of intervals of total relative
length below $\log_Q K$, away from a short terminal strip.
The same proof bounds scattered agreements between two actual
folded launches. [ShortBlocks.lean](cycles/ShortBlocks.lean)
checks the rank inequality from the cut bounds and integrality
of backward steps.

[Four arbitrary shifts](cycles/FourForms.md) proves positive
temporal entropy for the difference of two shifted pair sums
of the unwrapped tags whenever the two multisets of shifts
differ. It uses binary disagreement and a fifth-power
identity. [FourForms.lean](cycles/FourForms.lean) and
[the tests](cycles/test_four_forms.py) check finite steps.

[Repeated differences](cycles/PAIR_FIBRES.md) gives a positive
fraction of starts with at least $S^{0.012}$ partners, each
difference identically repeated on at least $S^{0.01}$ disjoint
pairs of windows of radius $\lfloor S^{0.001}\rfloor$. This uses
a fourfold segment of length at least $S^{1/3-o(1)}$. See the
[Lean checks](cycles/PairFibres.lean).

[High differences](cycles/PROJECTORS.md) obtains nearly maximal
entropy for the carry of a suitably chosen temporal difference
on fourfold cycles. With growing order it gives a min-entropy
estimate on scattered blocks, even inside small angular intervals.
A separate signed filter works on longer segments than a power
of the logarithm as specified there. See
[Projectors.lean](cycles/Projectors.lean) and the
[finite checks](cycles/check_projectors.py).

[Mismatch at every cyclic lag](cycles/AllMismatch.md) proposes
a positive entropy rate for the binary tape of unequal tags and
for native valuation differences reduced modulo any $m\ge2$,
uniformly over nonzero lags in the fourfold cycle setting.
[AllMismatch.lean](cycles/AllMismatch.lean) and the
[finite tests](cycles/test_all_mismatch.py) check the readout,
the transition bound and constants.

## Finite imitation of growing schedules

[Full minors and a shifted minimum](theta/MINORS.md) gives a proposed
$O(1+\log x)$ limit on the number of blocks a positive integer x can
follow in certain quadratic schedules of parity changes. It gives
a dyadic irrationality estimate and raises a sufficient stack period
range from 237 to 381. Arbitrary periodic coefficient changes are
allowed through 242 at ratio $64/81$. See the
[exact parameter and assignment checks](theta/check_minors.py).

[Separate divisibility constraints](theta/SEPARATE.md) supersedes the
period and coefficient restrictions in the preceding schedule bound.
It covers period 483 at ratio $64/81$, including zero coefficients,
and $1.93/\delta^2$ for sufficiently small positive drift parameter
$\delta=1-\log_{3^H}2^L$. Growing runs may have different words
of the same density, arbitrary fixed decorations and different
multiples of the basic length. See the [profile and affine
checks](theta/check_separate.py) and [Minors.lean](theta/Minors.lean).

[A determinant with several multipliers](theta/TWISTS.md) handles
unequal densities with a bound on the number of distinct suffix
products modulo the stage slope. The example uses 25 runs. See
[exact finite checks](theta/check_twists.py).

## Learning another shifted word

[Conditional entropy](cycles/ConditionalMoves.md) uses a
polynomial-height segment with bounded or sufficiently slowly
growing spread. Almost every shift supplies positive conditional
entropy even after observing arbitrary side information up to
a specified budget. For every pair of distinct starts, long
matching words are sparse. See the
[Lean implications](cycles/ConditionalMoves.lean) and
[finite checks](cycles/test_conditional_moves.py).

[Separate.lean](theta/Separate.lean) checks the real coefficient
profiles, shift and tail bounds, the stage translation, and numerical
inequalities for the unequal-density example.

## A moving boundary for whole rows

[Reciprocal mass at a later grade](grades/FRONT.md) compares the mass
of an entire later row with a log-height tail of the earlier row. The
comparison holds simultaneously over every grade of every hypothetical
escaping component. It identifies all finite polynomial moments of
the later masses with logarithmic moments in one row, including a
Shannon entropy criterion at order one. No lower growth rate along a
chosen escaping path is assumed.

## Repeated words on one calendar

[Simultaneous neighbor codes](cycles/WINDOW_CODES.md) bounds the
total number of distinct configurations next to arbitrarily many
shared words. A single integer recovers an entire tuple of lists
by mixed radix decoding. See [WindowCodes.lean](cycles/WindowCodes.lean)
for the counting theorem.

[A count of ordinary integers](grades/PHYSICAL.md) uses the proposed
marked mixing result from PR 233. For every lower grade cutoff, the
fraction of ordinary integers below X in the selected half of the
component is determined, up to explicit relative and absolute errors,
by the reciprocal tail above X of the boundary row alone. This counts
even and odd inputs at their actual sizes.

## One family of binary filters at many scales

[Filtered carries](cycles/FILTERS.md) gives a bound on occupancy at
all disjoint logarithmic windows of a fixed number of binary or
ternary tests on sufficiently high bounded-ratio trajectories. For a
single window there is a collision bound assuming just distinctness
in that same bounded ratio. The first estimate uses a version of the
few-sums argument with variable rational coefficients. See
[Filters.lean](cycles/Filters.lean) and
[the finite checks](cycles/check_filters.py).

## Every low band in the same window

[Fixed-width words without a spread bound](bands/BOTTOM.md) obtains
at least $N^{1-\epsilon}$ launches for each fixed $\epsilon>0$
along a simple path of polynomial height, for **any** fixed height
exponent. Each such launch has a positive proportion of odd hits
in its next logarithmic window for **every** starting position
$0\le A\le(1-\eta)\log_2 N$ simultaneously. The width is constant.
The key step extends the earlier iterated-sum argument to paths
that can leave their starting octave by arbitrary factors.

## Predictable shifts in fourfold cycles

[Rank packing](cycles/RankPacking.md) bounds the number of shifts
with small conditional entropy. All shifts with vanishing conditional
entropy per date in a common family would have rank multipliers
close to elements of a single real field of degree at most two.
This excludes every fixed shift order at least three from such
a family. The [Lean checks](cycles/RankPacking.lean) and
[finite computations](cycles/test_rank_packing.py) cover the
arithmetic steps specified there.

## A large Fourier sum on the rank grid

[Compression of matchings](cycles/COMPRESS.md) bins the two
summands of each admissible word, preserving a convolution bound
at every selected target. This controls the first moment on the
short interval itself. For strict fourfold cycles it forces
many large values of a complete exponential sum on the real
rank grid. See [Compress.lean](cycles/Compress.lean) for the
general finite lemma and the numerical exponents.

## Removing the diagonal in the rank test

[An expanded split of each letter](cycles/PairCoupling.md) gives a
mask whose short first moment is at most $p^{0.491}$ and short
second moment at most $p^{1.992}$. Now the equal-rank terms cannot
account for the required mean square. The remaining question compares
distinct ranks with a near ratio of frequencies. The finite checks
are in [PairCoupling.lean](cycles/PairCoupling.lean) and
[test_pair_coupling.py](cycles/test_pair_coupling.py).

## The error in the rank approximation

[Deviation from smooth curves](cycles/DEVIATION.md) combines a
different convolution table with a fourth derivative estimate.
Any smooth comparison with fourth derivative comparable to the
minimum on the normalized rank interval can match only
$O(p^{1-z})$ lifts within $p^\theta$ for
$0\le\theta\le0.213$, $z=0.0508-0.238\theta$. This forces large
partial sums of the centered weighted tags in chronological order.
[Lean](cycles/Deviation.lean) checks exponents and finite identities.
The [arithmetic check](cycles/check_deviation.py) verifies the table.

## Short filters with side information

[Conditional information](cycles/SHORT_FILTER.md) shows that a
random filter with one coefficient per trit of conditional spread
retains the information in a signed sum of launches up to the
readout capacity and an arbitrarily small logarithmic loss. The
calculation works simultaneously on separated binary and ternary
intervals. [ShortFilter.lean](cycles/ShortFilter.lean) and
[finite checks](cycles/check_short_filter.py) verify the arithmetic
and the two probability ratios.

## Polynomial prediction with the actual odd counts

[Trend](phases/TREND.md) gives a power saving on dates of a
distinct path at polynomial height that can be predicted to a
small power of N by a piecewise polynomial times the exact
multiplicative clock. The total number of polynomial coefficients
can be as large as $N^{1-\eta}$, with arbitrary coefficients
and adaptive cuts. Other states are unrestricted.
[Lean](phases/Trend.lean) checks minimum selection and error
transport. [Integer tests](phases/check_trend.py) replay the
parity words and inequalities.

## Counting separations between the ends of the fourfold range

[The rank cut](cycles/SEAM.md) bounds the multiplicity of every
nonzero lift difference by one plus three times the number of
separations between opposite tags across that cut. Combined with
the earlier tag count and the stated logarithm estimate, this
forces more than $p^{0.1088}$ distinct separations near the two
ends on a sufficiently large strict fourfold cycle.
[Seam.lean](cycles/Seam.lean) checks the finite obstruction,
counting step and numerical margins.

## Exact neighboring disagreement coefficients

[Affine pairs](spectrum/AFFINE.md) transfers joint label
correlations from full intervals to individual progressions.
[The grade potential](spectrum/POTENTIAL.md) uses this to obtain
the leading term of the mean squared difference of labels on
$x$ and $3^k x+c$, down to fixed displacements including one.
For a basin indicator it is an exact candidate limit for
$\sqrt n$ times the fraction of disagreements in octave n,
in terms of the density and one label-independent constant.
[Lean](spectrum/Potential.lean) verifies the binary updates and
moment identities. [Python](spectrum/check_potential.py) compares
the recursion with direct cylinders. The transfer and limit
use the qualitative inputs in AFFINE.

## All colors across an interval

[Cut measures](spectrum/CUTS.md) extends the two-arm formula
to the whole pattern of a finite-valued label on an interval of
$2^l$ consecutive starts for $l=o(\sqrt n)$ and to whole affine
families. The same oriented cuts give the leading law of the
exceptional partitions at binary time n. [Lean](spectrum/Cuts.lean)
verifies the two variation charges, with
[finite checks](spectrum/check_cuts.py) on lists and binary inputs.

## Whole towers at the critical width

[Complete tower blocks](spectrum/TOWERS.md) addresses the
interior misses of PR 214. For blocks of $c+M3^{\pm j}$ of
index width asymptotic to $\lambda\sqrt{t}$ at the full
binary deadline $t=\lfloor\log_2 N\rfloor$, the proposed
limiting probability of a **single** numerical endpoint is
$\operatorname{erfc}(\lambda)$. The expected number of distinct
endpoints tends to $1+2\lambda/\sqrt\pi$. This uses the stated
coalescing path input. [Finite tests](spectrum/check_towers.py)
include the exceptional block at date 16.

## Entropy at distant lags

[EntropyLags](cycles/EntropyLags.md) proposes a rigidity theorem
for the tag process of a sequence of primitive cycles with
$\max x < 4\min x$. If in a limit on fixed windows the tape
shifted by $l$ dates adds zero entropy per date, then $2l$
stays within bounded distance of zero modulo the period.
The conclusion holds for the native valuations too. This uses
[RankPacking](cycles/RankPacking.md), including its external
irrationality exponent input. [Lean](cycles/EntropyLags.lean)
checks a finite unit recurrence test and the numerical margins.
See the [enumeration](cycles/test_entropy_lags.py) for further
checks.

[HalfEntropy](cycles/HalfEntropy.md) treats the remaining halves
of bounded shifts. With the stated external inputs, zero entropy
gain in a limit on fixed windows is now equivalent to the lag
**itself** remaining bounded modulo the period. For escaping
lags with bounded doubles the written argument gives more than
0.006 bits of gain per date. [Lean](cycles/HalfEntropy.lean)
checks the finite algebra, the cross-entropy inequality and the
numerical margins. [Tests](cycles/test_half_entropy.py) include
the exponents in the application of the Subspace Theorem.

## Rank separation for triples

[Rank moments](cycles/RANK_MOMENTS.md) uses planar decoupling to
obtain the sharp collision entropy exponent of the sum of three
folded lifts at resolution p. Inside many of the classes with
identical lists of such sums at observation dates, there are
large families avoiding simultaneous short integer relations in
the ranks and in the dates. [Lean](cycles/RankMoments.lean) checks
finite parts of the selection. The remaining digits at finer
resolution are still a barrier to exclusion.

## What can be preserved through the cut

[Seam maps](cycles/SEAM_MAPS.md) classifies the real functions
on all ordinary paths in a prescribed window that preserve terminal
pair equalities. Only a common affine function and two specified
bits remain. An integer-valued correction at least two dates before
the cut would need displacement of order the scale. This statement
does not extend automatically to the paths on one hypothetical
cycle. [Lean](cycles/SeamMaps.lean) checks the quartet continuations,
vanishing weights and bit decoding.

## Negative periodic points and a missing word

[Resonance](bands/RESONANCE.md) gives a proposed alternative
at every position $A$ sufficiently close to the units bit on the
logarithmic scale. Either a fixed-width band has at least
$\sigma N/(1+A)$ odd hits, or a positive fraction of dates are
close to a finite family of negative rational periodic points
at *both* primes. A binary-only version forces about $2.7095A$
places of agreement. This uses an entropy price for exits and a
choice of multiplier detecting a deep odd crossing at the departure
itself. [Lean](bands/Resonance.lean) checks the finite inequalities
and [the tests](bands/check_resonance.py) include positive integer
paths close to 25 signed cycles.

[Exit word](bands/EXIT_WORD.md) uses repeated sightings forced
at each departure from the signed cycles. For any fixed B and
$\eta>0$, on N consecutive distinct states at most $N^B$, **each**
fixed-width band starting at any $0\le A\le(1-\eta)\log_2 N$ has
at least $\sigma N/\log_2 N$ odd states containing the prescribed
word. The width and $\sigma>0$ depend only on B, $\eta$ and the
word. This proposed theorem improves the power loss of BOTTOM.
[Lean](bands/ExitWord.lean) checks the gap argument in parts.
[Tests](bands/check_exit_word.py) include 14,080 releases.

[All six slots](cycles/ALL_SIX.md) strengthens the simultaneous
separation using a single class weighted by its squared size.
One can choose polynomially many disjoint triples there that
avoid **all** sparse relations of bounded order of the indicated
types. A separate argument classifies small linear relations on
the synchronized windows up to half the ternary length.
[Lean](cycles/AllSix.lean) checks the moment interpolation
arithmetic and selection.

## Predicting a shifted word

[Moving lags](cycles/MovingLags.md) extends the fourfold
classification to arbitrary varying lengths $1\le n\le\lceil
\log_3 p\rceil$. At such lengths a shifted word has conditional
entropy $o(n)$ given the original word exactly for shifts at
distance $o(n)$ from a multiple of the period. This uses the
external inputs specified in the note.
[Lean](cycles/MovingLags.lean) checks the finite grid, axis,
entropy and numerical certificates, with
[tests](cycles/test_moving_lags.py) for the comparisons.

## Length of neighborhoods of the full correction set

[Octave](spectrum/OCTAVE.md) gives inverse moments for the
number of partners in an octave, using initial times of both
signs. [Content](spectrum/CONTENT.md) applies this to the
**whole closed** log correction set of every fixed odd unit
target b. Its proposed r-neighborhood length is asymptotic
to $2(1-\frac12\log_2 3)^{3/2} d(b)/\sqrt{\pi\log_2(1/r)}$,
where $d(b)$ is the natural density of starts visiting b.
This uses both Maxwell arguments from PR 230. In particular
the constant for $b=1$ would detect any exception, but its
independent determination is open.

## An occupancy criterion at one date

[One date](spectrum/ONE_DATE.md) uses only the octave
$[2^m,2^{m+1})$ and $t=\lfloor m/(1-\frac12\log_2 3)\rfloor$.
Compute $2^t T^t x/(3^{Q_t(x)}x)$ and divide out powers of $4/3$
to lie in $[1,4/3)$. Away from the two ends count occupied
cells of width $2^{-m}$. The proposed equivalence gives
$O(2^m/\sqrt m)$ cells on each such compact subinterval under
universal convergence. Any exception would force an unbounded
factor tending to infinity on some such interval. The independent
upper bound remains open.

[Free letters](cycles/FREE_LETTERS.md) strengthens the constraints
on a family of repeated pair differences in the fourfold setting.
For the indicated range the signed differences leave fewer than
$s^{0.4985}$ choices for the letters in each full block.
[Lean](cycles/FreeLetters.lean) checks the count and the margins.

[Common map](cycles/COMMON_MAP.md) gives a simultaneous fixed-point
condition on at least $d+1$ labels for $2^d$ distinct rounding words
with $d=2A-3p$, where A is the halving count and p the odd period of
a fourfold cycle. [Lean](cycles/CommonMap.lean) checks the swaps,
inverses on the indicated residue sets and the order comparison.

[All columns](cycles/AllColumns.md) examines the joint temporal
entropy rate of arbitrarily many columns at one lag for the fourfold
problem. The proposed supremum is infinite for every lag tending to
infinity with size $p^{o(1)}$. See also the [finite algebra](cycles/AllColumns.lean)
and the [tests](cycles/test_all_columns.py).

[Pair grid](cycles/PAIR_GRID.md) uses $p^{0.998}$ arbitrary
launches in the specified fourfold regime. On the selected rows
and columns the only small sparse integer combinations of labels
come from forced common differences, with a different rule on
dates and ranks. [Lean](cycles/PairGrid.lean) checks the array
identities, spacing and arithmetic.

[Progressions](cycles/Progressions.md) gives a proposed full
entropy rate per site at generic arithmetic progressions of lags
among fourfold cycles, including across arbitrarily slowly growing
intervals. It also treats finite rectangles with growing sides.
See [Lean](cycles/Progressions.lean) and [tests](cycles/test_progressions.py).
