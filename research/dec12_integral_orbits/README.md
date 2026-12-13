# Ordinary Collatz orbits and the information carried by their digits

**OPEN.** The goal is to prove that every positive integer hits 1 under
\(T(2u)=u,\ T(2u+1)=3u+2\), or to verify a counterexample.
Both escape and a second cycle remain possible in the current arguments.

## How often can a polynomial launch behave atypically?

* [Analytic sampling](curves/SAMPLING.md) proposes a sharp threshold
  for comparing the exact odd count and endpoint on a sparse curve
  with continuous sampling, in total variation. For example, one
  may test the one-bit criterion of PR 237 on the integers
  \(\lfloor v^{3/2}\rfloor\) up to a given height. This does not
  supply the required upper bound. [Lean](curves/Sampling.lean)
  checks exact alignment with signed carries.
  [Mixed sampling](curves/MIXED.md) includes the ordinary parameter
  as another observed path and allows polynomials at suitable scales.
* [Conditional transition](curves/CUTOFF.md) gives a Gaussian
  profile for the number of fair initial bits on a curved input,
  given the **exact** endpoint and odd count on the first input.
  It includes low bits of the scaled logarithmic correction with
  arbitrary continuation. [Lean](curves/Cutoff.lean) checks the
  finite range and candidate bounds.
* [A typical clock](curves/FAIR_CLOCK.md) gives a proposed power
  saving for exceptions to descent by a factor \(M^{\rho-\epsilon}\).
  Launch a positive integer near \(P(v)\) for \(1\le v\le M\).
  A single coefficient of order r has size \(M^{\rho-r+o(1)}\),
  \(0<\rho\le r\). The other real coefficients can be arbitrarily
  large, with fixed degree. The estimate controls every allowed
  rounding and every fixed parity word across the descent.
* [Contact times](curves/CONTACT_TIMES.md) allows larger coefficients
  and bounds the time spent near the original height, including a
  consequence for cycles. [Lean](curves/Contacts.lean) checks
  arithmetic parts of the argument.

## Multiplicities and fourfold cycles

* [Flat clocks](independent/FLAT.md) asks for the largest number of
  length n paths reaching the same target when all partial odd counts
  differ from their linear interpolation by o(n).
  [Binary sums](independent/BINARY.md) gives the proposed exact natural
  logarithmic rate \(h(r)-r\log 3\) when \(\max(r,1-r)\le 3^{-r}\),
  including \(0.174\le r\le0.5478\). Here h is binary entropy in nats.
  At \(r=0.6\) the upper bound is 0.027662 per step, with a gap to
  the averaging lower bound 0.013844. [Lean](independent/Binary.lean)
  checks concatenation, trit transfer and binary recovery.
  [Finite checks](independent/check_binary.py) test the entropy argument.
  [Record heights](independent/RECORDS.md) transports the estimate to
  bridges with nonlinear odd counts. [Three windows](independent/TRIANGLE.md)
  studies the critical case at arbitrary translations.
  [Sums of contributions](independent/TRANSFERS.md) gives an upper
  exponent 0.93413140 in that case and 0.9349763 for the barrier
  through 1.8 times the binary length. [Smoothing](independent/SMOOTHING.md)
  improves those figures to 0.93331323 and 0.934948.
  [Ternary recovery](independent/RUNS.md) gives a restriction on
  equality in the second binary bound. [Lean](independent/RunCapacity.lean)
  checks prefix trimming and separation.
  [Joint recovery](curves/JOINT.md)
  and [Lean](curves/Joint.lean) describe how several independent
  contributions survive in one binary residue.
* For a hypothetical cycle whose odd states all lie in \([s,4s)\),
  [signed pairs](curves/PAIRS.md) gives a proposed power bound for
  how often the errors of the ordered labels can fit a polynomial
  after normalization. [Accumulated corrections](curves/VARIATION.md)
  gives the corresponding estimate over observation lengths, including
  differences for neighbors in rank.
  [Lean](curves/Calendar.lean) and [the enumeration](curves/check_calendar.py)
  handle finite parts of the alphabet estimate.
  [Integer thresholds](curves/THRESHOLDS.md) imposes an exact
  determinant condition on a rounded map at the scale of a single
  gap. [Lean](curves/Wind.lean) checks the crossing count.

## A deterministic reduction

[Three-fifths graph](ladder/GRAPH.md) and [Lean proof](ladder/Ladder.lean)
give a partial map on \(x=4u-1\ge320\) by selecting the longest of at
most three edges. Existence of an infinite walk is equivalent to failure
of Collatz. The only increases are \(u\mapsto 3u/2\) and
\(u\mapsto(9u+1)/8\). They form a partial bijection. An infinite path
could mix increases with decreases.

[Summing downhill runs](ladder/PASSAGE.md) gives two tests by summable
fixed points, one detecting all failures and one detecting escape alone.
It proves a uniform bound for omitting runs of long total duration.
[A second clock](ladder/WINDOW.md) lowers the exponent required for both
tests using a proposed p-adic projection estimate from PRs 230–231.

[Mixtures](independent/MIXTURES.md) claims a strictly smaller exponent
than \(0.96735219\ldots\) for translated intervals of survivors at
odd fraction \(3/5\), using [real sumsets](independent/SUMSETS.md)
to exclude equality at the [two extremal biases](independent/CONTACTS.md).
This improvement depends on PR 231 and is nonquantitative.

[The exact radii](ladder/PRESSURE.md) gives a formula for the growth
of word operators and computes the rate 243/256 per completed drop,
using the stationary trit theorem of PR 231. [The leading
mode](ladder/PEAK.md) gives an independent elementary proof for the
operators with uphill moves. After normalization by 3/2, their
limiting trit rows charge negative integers only. On the positive
side the fixed-point question is at the smaller normalized value 2/3.

[Moving targets](ladder/TAILS.md) gives one count over all possible
arrival dates for any target sequence. The [Lean proof](ladder/Tails.lean)
covers this count. The written part gives a spectral distinction between
cycles and escape via the limiting correlations.

[The uphill search](coordinates/GROWTH.md) proves the exact connection
to a first 00 or 010 in the parity tape. The finite search through
86 bits of u, including checks for ties, gives exact maxima of 177
and 199 for the first such date on positive inputs below \(2^{82}\)
and \(2^{88}\), respectively. These are dates in the shortcut parity
tape, counting the first departure as date zero.

## Same odd time, different binary costs

[Inverse minimum](coordinates/INVERSE_MINIMUM.md) proves in Lean that
an uphill path has the unique smallest start and cost among all paths
to its endpoint at equal odd depth. A suffix bound allows a larger
family. A checked example breaks both conclusions on relaxing 7 to 7.001.
[A short additive basis](coordinates/SUFFIX_BASIS.md) gives a separate
test using signed sums of the last odd states modulo the endpoint.

[All first meetings](ladder/COMPETITORS.md) gives a proposed sharp
uniform exponent \(0.86013445\ldots\) for the number of rivals at
excess cost d, independent of how late they first meet. It uses
[a bounded cut](ladder/MeetingCut.lean) verified in Lean and
[a changing clock](ladder/MOVING_PRESSURE.md) using the entropy theorem
of PR 231. A separate elementary argument gives exponent 0.97.

[Rival intervals](coordinates/RIVAL_WINDOWS.md) counts same-grade
competitors by the real correction to their limiting height on a
hypothetical escape. [Full windows](coordinates/FULL_WINDOWS.md) and
[Lean](coordinates/FullWindows.lean) relate saturation of the
smaller windows to the occurrence of exponentially fast states.
[Growth of minima](coordinates/GRADE_ENVELOPE.md) gives the relation
with fluctuations in the counts. [Statistics in a shell](coordinates/SHELL_RIGIDITY.md)
studies the distributions needed for nearly maximal growth.

## Constraints on a counterexample

* [Correction concentration](curves/CONCENTRATION.md) gives a
  uniform power bound for the fraction of launches falling near
  selected real corrections. It allows separated lists chosen
  per component and gives a mean square Fourier bound along
  arithmetic progressions. The exponent 0.08873 uses PR 237's
  ten-part estimate. The binomial alternative needs only the
  strict record bound as analytic input.
  [Lean](curves/Concentration.lean) verifies the logarithmic
  telescoping and the count for one interval at fixed grade.

* [Block corrections](curves/BLOCKS.md) shows that 22 consecutive
  blocks drawn from two words of equal weight and length \(L\ge64\)
  force repetition when the initial state is at most \(2^L\).
  It treats larger alphabets whose affine corrections lie in a short
  arithmetic progression. [Lean](curves/Blocks.lean) checks
  recurrence propagation and the rational-root test.
  [Elimination](curves/ELIMINATION.md) obtains explicit suffix
  recovery for changing lengths and counts close to a common
  clock, even for some growing dictionaries. [Lean](curves/Elimination.lean)
  checks the bounds and the row update.
  [Recovery from future blocks](independent/FUTURE.md) allows
  \(L^c\) words with a common near-critical count for any fixed
  \(c<1/5\) using Matveev's theorem, and gives a linear bound
  in an elementary expanding range. [Lean](independent/Future.lean)
  checks the finite budget, first crossing and counting steps.
  [Tape generating functions](curves/REGULAR.md) proves regularity
  of a field of quotients, with a version for rational clock weights
  of convergent average growth. [Lean](curves/Regular.lean)
  checks the denominator and squared-sum arguments.
  [Bounded memory](independent/FIELD.md) removes the drift
  restriction for a fixed number of labels, with a separate
  argument avoiding the Subspace Theorem for the listed cases.
  In this result the threshold on block length is ineffective.
  [Certificate search](curves/CERTIFICATES.md) gives a terminating
  algorithm for both thresholds for exact clocks and any fixed
  dictionary size. It uses the tensor argument in a prime quotient.
  There is no practical runtime guarantee.
* [Heights in rational recurrences](curves/HEIGHT.md) gives a
  proposed \(\gg(\log n)^2\) bound on nonzero digits in a
  nonterminating greedy expansion of a rational number in any
  nonintegral rational base above one. Applied to signed periodic
  patterns it improves the second term of PR 234's fixed-width
  word bound to \(\log^2(2+A)/\log N\).
  [Lean](curves/Height.lean) checks finite parts of the proof.
  [Readings](coordinates/READINGS.md) charges missing intervals
  only for final growth in the gaps. [Negative-cycle exits](coordinates/READ_EXITS.md)
  uses this to allow any fixed multiplier on the second term,
  with the threshold depending on that multiplier.
  [Lean](coordinates/Readings.lean) checks the finite-place
  divisibility, gap estimates and information accounting.
  [Dual estimates](coordinates/DUAL_READINGS.md) also charge
  the size of the iterated sumset via the volume of a lattice
  and count short relations when the rank drops.
* [Short algebraic relations](curves/FLATS.md) bound the dates with
  a sparse binary description on an odd path, or a sparse ternary
  description on a shortcut path. [Lean](curves/DateSet.lean) checks
  finite steps. [Linear spread](coordinates/RANK_SPREAD.md) treats
  residues and boxes at exponential resolution.
  [Block entropy](coordinates/HALF_ENTROPY.md) gives a strict
  surplus over linear interpolation on every polynomial-height
  simple path. [Lean](coordinates/HalfEntropy.lean) checks parts of
  the proof.
* [Translated ranks](tensor/SHIFTS.md) and a
  [polynomial product](tensor/PADE.md) constrain sparse even dates.
  [A formal parameter](tensor/DEFORMATION.md) forces a double
  specialization root at the top of a family of relations.
  [Grouped powers](independent/POWERS.md) gives full rational
  function rank for short Hermite–Padé rows at most orders,
  with an extra determinant factor at the sample point.
  These arguments leave a positive density of even dates open.
* [Simultaneous positions](excursions/DIFFERENCES.md) gives a proposed
  difference-set result for N distinct states of polynomial height.
  At height at most \(N^{20}\), any given binary word appears in
  a positive fraction of odd states within fixed width of **one**
  of \(q,2q,\ldots,6q\), for each sufficiently small logarithmic
  shift q. [Lean](excursions/Disjoint.lean) checks the packing step.
  A miss at one growing sublogarithmic shift would require
  [recurrent large falls](excursions/DRAWDOWN.md) starting in long
  even stretches. [Reflection](excursions/Reflection.lean) checks
  the finite optimization behind the cost.
  [Pricing both directions](excursions/SHIFT_PRICE.md) and
  [summing over several bands](excursions/MERGED_MASK.md) sharpen the
  bounds. A single prescribed small shift is covered through height
  \(N^{7.4886}\), or \(N^{7.5298}\) using the interval bound from PR 237.
  [ShiftPrice.lean](excursions/ShiftPrice.lean) and
  [MergedMask.lean](excursions/MergedMask.lean) cover finite steps.
* [Fourier cancellation](tensor/ENDPOINT.md) treats every growing
  distance from the units in a **normalized** prefix, subject to
  a harmonic-mean hypothesis and a polynomial lower bound on sample
  length. [Lean](tensor/Riesz.lean) verifies a finite part.
  This uses the proposed quantitative estimate in PR 234.
  [Rational frequencies](tensor/RAJCHMAN.md) gives a consequence
  for growing denominators. [Real corrections](tensor/CORRECTIONS.md)
  relates low information in the additive corrections to full entropy.
  [Every length](tensor/EVERY_LENGTH.md) obtains an
  anticoncentration statement in the limiting process.
  [Prescribed displacements](tensor/DISPLACEMENTS.md) rules out
  frequent partners near a given intermediate displacement.
  [Two tracks](tensor/TWO_TRACKS.md) controls agreement of the
  halving counts through unrestricted excursions between low visits.
  [Lean](tensor/RunRecord.lean) checks the finite coding estimates.
* [Geometric recovery](rectangles/RECOVERY.md) recovers starts from one
  rectangle of observations on distinct segments of comparable height.
  [Lean](rectangles/Geometric.lean) checks the decoding inequality.
  [Three-bit bands](rectangles/BANDS.md) extends the entropy method to
  normalized leading prefixes with no upper height bound.
  [Individual components](rectangles/COMPONENTS.md) obtains a
  small-entropy tail for the limiting field of observations.
* [Excess trit precision](independent/OVERHANG.md) controls the cost of
  inspecting extra trits of a random inverse address, averaged over
  targets and allowing schedules of heterogeneous blocks.
  [Higher moments](independent/BOOST.md) extends this to all fixed
  finite orders under a stronger one-block hypothesis.
* [Local digit tests](excursions/LOCAL.md) bounds the fraction of dates
  near a lower barrier from which any prescribed band sees too few hits
  of a fixed binary word in the next logarithmically many steps. The band
  may be at the very bottom. The proof compares sums of rounded quotients
  with a Fourier estimate for one orbit.
* [Finite tests for binary words](coordinates/LOW_BAND.md) classifies the
  words and starting positions admitting the stated uniform count
  inequality. In particular the lower frequency of odd states containing
  111 among their six low bits is at least \(33/512\) on an escape.
* [Integer projections](tensor/PROJECTIONS.md) compares additive energies
  and entropies of full blocks at a common calendar. [Boundary
  laws](tensor/BOUNDARY.md) treats recovery of a fractional part under
  nonuniform limiting laws. [Clustering](tensor/CLUSTERS.md) shows how a
  large Fourier coefficient would constrain sums at several real scales.
* [Balanced inverse paths](independent/CATALAN.md),
  [first passage](independent/FIRST_PASSAGE.md) and
  [negative levels](independent/LEVELS.md) study uniform counts at a fixed
  target and a limiting law along the negative levels of an escaping
  component. The forward positive levels pose a separate problem.
  [Weak descents](independent/WEAK_DESCENT.md) treats the other factor
  in the ballot decomposition and gives an endpoint-uniform mixing law.
  [Positive imbalance](independent/PERSISTENCE.md) counts ordinary
  starts with more odd than even departures at every positive time.
  This includes many points reaching 1.

## How to check

Run `bash replay.sh` here with Lean 4.36.0, Mathlib revision
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842` available on LEAN_PATH,
Python 3.11+ and a C++17 compiler. The default replay checks the
recorded uphill transcripts, including [both complete 86-bit runs](coordinates/GROWTH.md#second-complete-run-with-a-different-split).
Use `bash replay.sh --growth67` with
Clang 23 and GCC on Linux to also run direct small comparisons and
regenerate the 67-bit search. Each Lean file prints the axioms of
key declarations. The individual notes specify which parts are checked.
The asymptotic counting, analysis and outside mathematical inputs are
written arguments. The separate repository validation commands check
the main project and its existing regressions.

[Source notes](SOURCES.md) identifies earlier interrupted work, branch
versions and the new arithmetic manuscripts. This is an exploratory
packet. No new claim here has received independent project review.
