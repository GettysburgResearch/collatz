# Ordinary descent, inverse entropy and first-passage laws

**The forward conjecture is open in this packet.** For a positive
integer x let T halve x if it is even and send it to \((3x+1)/2\)
otherwise. A complete proof would rule out both nonstandard
positive cycles and simple infinite trajectories. The inverse
results below construct many different predecessors of a target.
They do not show that a prescribed forward orbit ever visits it.

All mathematical claims in these research notes are **proposed for
review**. The packet starts from
`ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. The probability and
number-theory arguments are written proofs. The Lean files verify
specific statements, and the search transcripts give separate
computational evidence. Each proof records its own outside inputs.

## Main results and where to start

| Question | Proposed answer | Proof |
|---|---|---|
| How often can a backward path be odd? | At almost every ternary unit the optimum is the entropy root \(\theta_*=0.6090897679\ldots\). Every unit has paths attaining it, including 1. | [Inverse construction](trit/INVERSE.md) and [every unit](kepler/UNIVERSAL.md) |
| When do independent geometric gaps give a density on the ternary integers? | Exactly below \(\theta_*\). There is an \(L^{1+\epsilon}\) density, with approximation error smaller than every fixed inverse power of the trit depth. | [Tilted Syracuse laws](rational/AC.md) and [primitive lift sums](rational/PRESSURE.md) |
| How fast do the earliest terminating integers reach 1? | An exact large-deviation exponent up to the usual time constant \(2/\log(4/3)\), even in shrinking relative intervals and subpower progressions. | [Rates](trit/RATES.md) and [excursions](kepler/EXCURSIONS.md) |
| How far backward to reach every residue modulo d? | \(O(\log(2d))\) shortcut steps suffice from any positive target prime to three. The same two clocks work for every class. | [Logarithmic bound](trit/LOGARITHMIC.md) |
| When do D consecutive starts fuse with the same odd count? | A relative Brownian hitting law on the scale \((\log_2 D)^2\) for a Haar binary anchor, with an explicit constant. | [Consequences §1](trit/CONSEQUENCES.md) |
| Can complete-period counts work beyond the input bit length? | Relative first-passage counts and exact odd totals through a small fixed proportional delay in every translated interval. | [Source law](proportional/SOURCE.md) and [exact totals](proportional/COUNTS.md) |
| Can the first meeting with a smaller orbit still happen at any late date? | The individual atom has matching bounds at every sufficiently late date, with an explicit description of the phase dependence. | [Meeting](meeting/MEETING.md) |
| What would a counterexample have to look like? | At least order \(\log S\log\log S\) local minima on a least period S. Nearly full exponents of every fixed binary pattern on a density-one set of odd dates of an escape. | [Scales](climbs/SCALES.md) and [binary patterns](noether/FULL_ROWS.md) |

### The tilted Syracuse laws

[Absolute continuity](rational/AC.md) addresses the full
independent geometric family with mean gap \(1/\theta\).
It has a separate proof from the optimal inverse frequency
below. The argument conditions on counts of ones in binary
blocks and one more count reserving a fair interchange.

* [Primitive Fourier sums](rational/PRESSURE.md) uses a small
  positive moment over the clock sequences. The
  [finite-measure argument](rational/FINITE.md) bounds the
  largest conditional inverse counts.
* [Gap estimates](rational/GAPS.md) and
  [prediction before long gaps](rational/CUTS.md) allow rare
  exceptional stretches, including jumps from arbitrarily
  close to zero.
* [Sparse recovery](rational/NOISE.md) and its
  [clocked extension](rational/CLOCKED.md) address the
  infinite-measure limit by comparing local distributions
  under Gaussian observations.

For a fixed multiplier \(3^r/2^l<1\), a separate
[collision criterion](kepler/HOMOGENEOUS.md) gives
\(L^2\) convergence for ternary laws without a reserved swap.
The [infinite-measure proof](kepler/DITHER.md) uses
[uniform noise](kepler/DITHER_SCALE.md) and
[two observations](kepler/DITHER_JOINT.md).

A companion [real-place proof](real/REAL.md) treats the same
fixed Collatz clocks on the real line. More generally it proposes
an \(L^2\) density for every unbiased Bernoulli convolution at
a rational ratio strictly between \(1/2\) and 1. At \(3/4\),
the two-bit clock with exactly one odd date, it gives a continuous
density. The ingredients are a [rounding estimate](real/SPARSE.md),
[periodic omission and sampling](real/FINITE.md), and
[recovery from the integer part](kepler/ADIC.md).
These marginal density estimates leave open the simultaneous
test at a prescribed positive integer.

### The main inverse argument

A backward odd step of gap g takes y to \((2^g y-1)/3\)
in g shortcut steps. On the ternary integers, a unit means an
element not divisible by three. A word with n gaps fixes the
starting residue modulo \(3^n\). Counting all words within a
clock budget gives the upper bound in the first row. The
problem is that many words can cover the same residue.

1. [Stationary carries](trit/STATIONARY.md) uses the conditional
   distribution of the unobserved carry. If a stationary law
   loses entropy in the trits, there is a positive density of
   scales with an entropy defect. At those scales, ambiguity
   in the hidden digits would force a strictly positive entropy
   gain. The proof allows the next action to depend on the
   observed history.
2. [Inverse paths](trit/INVERSE.md) uses two edits per block
   and a slow option used at zero limiting frequency. This
   makes the corrected ternary source Haar up to a finite
   translation and identifies the almost-everywhere optimum
   by \(H_2(\theta_*)=\theta_*\log_2 3\).
   [Words](trit/Words.lean), [Carry](trit/Carry.lean) and
   [Flow](trit/Flow.lean) check the finite arithmetic and
   the correction of probability weights.
3. [Starting at any unit](kepler/UNIVERSAL.md) proves convergence
   for a second chain with a prescribed source. Its sparse lists
   allow arbitrary branching, and concatenation attains the
   endpoint. [Multiplicity](trit/MULTIPLICITY.md) counts exact
   clocks above the critical mean gap.
   With all gaps at most five, [decision times](kepler/FIVE.md)
   gives pathwise bounds on every finite moment of waits and proves
   Haar occupation for the fair chain from every starting unit on
   paths that avoid absorption.
4. [Stationary ergodic gaps](trit/ERGODIC.md) retain the
   smaller of the gap entropy and \(\log3\) per ternary digit.
   [Prescribed empirical laws](trit/GENERIC.md) constructs paths at
   every root with any stationary pattern frequencies of sufficient
   entropy, and gives an exact Hausdorff dimension in the ergodic case.
   [Prediction](kepler/PREDICTION.md) gives almost sure recovery
   at low entropy and decoders on high-ascent segments.
   [Largest trees](trit/MAXIMUM.md) characterizes the extremizing
   laws. The [Rényi spectrum](kepler/FLATTENING.md) also gives the
   intermediate count norms. [Positive roots](kepler/EXCURSIONS.md)
   require their own estimate because the real states are integers.
   [Strict inverse words](riemann/STRICT_PRESSURE.md) have the
   same upper and lower count exponents at every unit up to
   odd frequencies of 0.502, under the three-fifths prefix ceiling.
   [Saturation on the slow side](kepler/DELAY.md) characterizes
   the remaining obstacle to a strict power saving.
5. [Ordinary examples](trit/ORDINARY.md) uses an
   [elementary congruence construction](trit/STEERING.md).
   For growing moduli use [Fourier lifts](trit/LIFTS.md),
   [two complete residue lists](trit/MASKS.md), and the
   [logarithmic bound](trit/LOGARITHMIC.md) in that order.
   [Early and late arrivals](trit/RATES.md) distinguishes sharp
   upper bounds from lower bounds on slow terminating examples.
   A separate [deterministic Fourier estimate](kepler/FOURIER_GAP.md)
   applies to expanding rational slopes.

### The forward obstruction

A single fixed integer matters here. Almost-everywhere behavior,
a family of different witnesses for longer finite times, and
convergence under one choice of initial law each leave a gap.
The following notes give ways of testing that gap.

* [Strict record cones](riemann/RECORD_CONES.md) partition failures
  into disjoint incoming sets. [Strict multiplier records](kepler/LADDER.md)
  give an atomic criterion for escape. [Envelope](kepler/Envelope.lean)
  checks an equivalent condition involving normalized predecessor
  maxima. [Minima](kepler/Marked.lean) and [translated intervals](kepler/Uniform.lean)
  concern first visits to forward sets on which T is injective.
* [Arrival predicates and stationary values](kepler/REACH.md)
  gives reductions in both directions. The [ordinary eigenfunction](kepler/INTEGER_EIGEN.md)
  and [its trace](kepler/EIGEN_TRACE.md) identify a lower envelope
  controlled by the survival product. [Harmonic profiles](riemann/HARMONIC_PROFILE.md)
  describe the additional mass needed for an escape.
* [Pointwise traces](riemann/TERNARY_TRACE.md) and
  [their dimension spectrum](riemann/TRIT_SPECTRUM.md) include
  individual integer targets. [Flux](riemann/FLUX.md) extracts
  escape weights. [Uncorrected limits](riemann/UNCORRECTED.md)
  and [phase tests](riemann/TRACE_PHASE.md) also see cycles.
  No vanishing of these failure terms is assumed.
* [A signed divisor sum](riemann/RETURN_TRACE.md) separates
  escape and nonstandard cycles at a central binomial clock.
  [Simultaneous returns](riemann/MULTIPLIERS.md) gives a necessary
  divergence of every higher moment of a fixed-point count under escape.
  [Varying the number of odd steps](riemann/SHIFTED_MULTIPLIERS.md)
  would force at least order \(\sqrt{\log n}\) distinct exact
  returns for a common multiplier at every sufficiently large clock
  \(2n\) if any trajectory escapes.
  A uniform bound for even one such moment would rule out escape.
* [Endpoint distributions](riemann/TERMINAL_SHIFTS.md) identify a
  missing total variation estimate. [The trit likelihood ratio](riemann/BRIDGE_TRACE.md)
  detects escape. [Positive-height lifts](riemann/POSITIVE_LIFT.md)
  and [height transport](kepler/FRONT.md) explain why controlling
  the ordinary diagonal is essential.
* [Affine rigidity](riemann/BINARY_RIGIDITY.md) proves a common
  real lift for rational affine pairs under stationary binary laws
  with positive drift. With independent nonnegative additive noise
  of finite support containing both parities, growth from every fixed
  ordinary start is almost surely subexponential. This does not
  yet give a bound when the noise is removed.
* [An isolated branch](noether/ISOLATION.md) gives conditional rank
  restrictions for invariant colorings. [Graded cuts](noether/GRADED.md)
  and [grammar complexity](noether/GRADE_GRAMMAR.md) treat arbitrary
  unions of escaping components. [Arithmetic dependence](path/RANK.md),
  [repeated factors](path/NOVELTY.md) and [a derivative on one component](path/DIFF.md)
  study different kinds of rigidity along a single path.

### Counting and first passage

* [Exponential cost of late merging](path/LATE.md),
  [critical survivor words](path/BALLOT.md) and
  [nearby survivors](path/CLUSTERS.md) handle relative affine paths.
  [Joint parity](path/KAKEYA.md) and [a biased driver](path/BIASED.md)
  give stationary classifications.
* For the longer source interval, read [overlapping runs](proportional/RUN_COST.md),
  [frequency summation](proportional/FREQUENCIES.md),
  [finite transport](proportional/Transport.lean) and
  [relative comparison](proportional/SOURCE.md).
  [Forward bias](proportional/DRIFT.md) and [reverse bias](riemann/REVERSE.md)
  lead to [prescribed odd totals](proportional/COUNTS.md).
  The use of the Subspace Theorem leaves the onset ineffective.
* [Avoidance of smaller orbits](avoidance/AVOIDANCE.md)
  uses two [exchange intervals](avoidance/EXCHANGE.md) and
  [full-depth inverse tests](avoidance/VETO.md).
  [The periodic factor](avoidance/PHASE.md) uses
  [two ends](avoidance/BOUNDARY.md) and [local competitors](avoidance/LOCAL.md).
  [The proportional range](proportional/WHOLE.md) extends both
  results. [Corners](kepler/CORNERS.md) detects jumps in the derivative.
* [First meeting](meeting/MEETING.md) uses [terminal trits](meeting/TERMINAL.md)
  and [exact ties](meeting/TIES.md). [Additional orbits](riemann/BUDGET.md)
  uses [a lower-frequency prefix](riemann/PRELUDE.md).
  [Larger budgets](riemann/PROPORTIONAL_BUDGET.md) gives a nonlinear
  rate at proportional delay.
* [Pair fusion](synchronization/PAIR.md) and [blocks](synchronization/BLOCKS.md)
  give the order of the simultaneous clock. [The pair clock](synchronization/CLOCK.md),
  [the range law](synchronization/RANGE.md), and [the extremes](synchronization/EXTREMES.md)
  give the relative asymptotic used in [the explicit limit](trit/CONSEQUENCES.md).
  [Two starts at large separation](synchronization/DISPLACEMENT.md)
  gives a sharp arcsine law on the smaller scale log D, both
  for the worst tail and for almost every shift in an octave.
* [First landings](kepler/LANDING.md), [histories before entry](kepler/LABELS.md)
  and [the information law](kepler/INFORMATION.md) study stopped
  distributions. [Harmonic functions](kepler/HARMONIC.md) and
  [spectrum](kepler/SPECTRUM.md) address the operator.
  [Collision energy](kepler/COLLISION.md), [distinct branches](kepler/TRANSVERSE.md)
  and [the finite-depth tail](kepler/CUTOFF.md) treat its moments.

### Binary digits, cycles and restricted maps

* [Runs](noether/RUNS.md) and [the almost quadratic bound](noether/DENSE.md)
  study changes in binary digits. A [fully Lean-checked proof](noether/powers/README.md)
  gives the uniform lower bound \(c_\eta m\min(m,K)^{1-\eta}\)
  for the number of changes in the low K bits of \(d3^t\),
  \(0\le t<m\), for every odd d and every positive \(\eta\).
  A [second Lean theorem](noether/powers/ORBIT.md) bounds digit
  changes directly on every finite segment of odd Collatz
  states and every period.
  A [packing argument](noether/MACRO.md)
  and [branching across scales](noether/BRANCHING.md) give
  [density-one bounds](noether/FULL_ROWS.md) for each fixed pattern.
  Other routes use [the punctured circle](noether/PUNCTURE.md),
  [aggregate patterns](noether/PATTERNS.md), [return entropy](noether/RETURN_ENTROPY.md)
  and [individual rows](noether/INDIVIDUAL.md).
* [Unrestricted periods](climbs/SCALES.md) uses the number and
  width of exceptional intervals in a quantitative Subspace
  Theorem. Its lower bounds leave periods of unbounded length possible.
* [The restricted two-branch search](dimer/SEARCH.md) tests
  avoidance of 5 and 7 modulo 8 below \(2^{190}\).
  [The cycle inequalities](dimer/LENGTHS.md) give at least
  2645 circuits and more than \(2.24\cdot10^{37}\) odd steps
  from that search. The finite search is outside Lean.
* [Max-plus ranks](pump/README.md), [context-free scores](pump/GRAMMAR.md),
  [avoiding 1](pump/ONE.md) and [avoiding 5](pump/FIVE.md)
  concern limitations of specific descent methods.

## Replay

The [power-window proof](noether/powers/README.md) has a separate
replay with Lean 4.35.0-rc3 and a pinned external formalization
of the Subspace Theorem. The main replay below does not cover
that nested directory.

For the other groups use Lean 4.36.0 with compiled [Mathlib v4.36.0](https://github.com/leanprover-community/mathlib4/tree/v4.36.0).
Run from this directory. The first command uses a fresh output directory
for each group, makes warnings fatal and checks the printed axiom lists
against the whitelist. The finite example scripts are separate.
The large searches have their own [instructions](dimer/SEARCH.md).

~~~sh
python -B replay.py --mathlib /absolute/path/to/mathlib4
for script in noether/check_*.py riemann/check_*.py; do
  python -B "$script" || exit 1
done
~~~
