# Parity tests as tensors

**Research proposals. Convergence remains open.**

## Bounds for ordinary minima

[DEEP](DEEP.md) raises the exponent to **0.08911** at horizon 100.
[GAPS](GAPS.md) gives **0.08873** for the translated
barrier and hence for ordinary minima using
[FLOOR](../slopes/FLOOR.md). This uses a longer horizon.
Two copies of the integer intervals containing the
omitted intercepts allow entire pieces of zero rise
to drop out of the estimate.

[CEILING](CEILING.md) bounds the best saving possible
from these two collision norms alone by about .095319.
This is an obstruction for the proof method.

[BALANCE](BALANCE.md) gives **0.07570** for a single odd
departure count after about 1.64 times the binary log of
the interval length, with the same exponent for ordinary
minima under the transfer in [FLOOR](../slopes/FLOOR.md).
Two collision counts share the chronological pieces of the
path. Fractional choices of moments keep every prefix
within its arithmetic budget. [SORTED](SORTED.md) proves
the required binary difference bounds up to power 32.

[TEN](TEN.md) gives the translated barrier exponent
**0.07022** at a shorter horizon. It uses
four projections of a collision and two disjoint windows
chosen to limit the price of upward moves.
[SIXTH](SIXTH.md) obtains **0.06770** at a shorter horizon
and introduces the sixth moment of a pair difference law.

[FOURTH](FOURTH.md) uses three pieces of a parity word and
one more block testing the sum of their contributions. It
gives the translated barrier exponent **0.06618** for tests
at just two dates.
The proof uses the rational S-adic Subspace Theorem and a
[finite fourth moment estimate](MOMENTS.md) in bases two
and three.

## Binary input positions

[Critical-time inputs](../trace/INPUT_BITS.md) use the actual
address bits in a translated interval and an output register
for the state or the state and grade. A common Fourier list
bounds approximate complex tensor rank even with every input
bit separate. Local thinning and [ENTROPY](ENTROPY.md)
give a lower bound for simultaneous errors on a fixed
Euclidean placement.

## Large deviations near the mean

[PHASE](PHASE.md) proposes the exact exponent for the
worst translation at any fixed time ratio and odd fractions
through .5033. Near the critical time one intermediate state
can supply every remaining parity. This uses the different
research hypotheses of [PRESSURE](../renewal/PRESSURE.md).
[Scalar and stopping checks](check_phase.py) accompany it.

[INPUTS](INPUTS.md) separates the hypotheses. The worst
translation rates can use an ergodic entropy input from PR 231
and elementary averaging in place of uniform inverse supply.

[SEGMENTS](SEGMENTS.md) computes the rate for any fixed
number of consecutive blocks prescribed simultaneously
with odd fractions between .4996 and .5004.
The earliest forced terminal can supply all later blocks.

[TUBES](TUBES.md) gives the integral rate under prescribed
odd counts at every date with a diverging sublinear
tolerance. It works for measurable slope profiles between
zero and .506 before contraction, and yields an exact
first hitting count on an interval beginning at one.

[TIGHT](TIGHT.md) extends the fixed-terminal and first-hit
results to slope profiles in compact subintervals of
$(0,.6090897)$ in the iterated limit of increasing tube
width. At any fixed finite width C the rate loses at
least a constant times $(1+C)^{-2}$.

[CONFINEMENT](CONFINEMENT.md) gives the sharp coefficient
of this inverse-square loss for a favorable terminal and
for translated intervals of natural width. It gives the
exact rate at each fixed tube width and constant slope,
by a finite matrix at rational slopes and convergent phase
averages at irrational slopes.

[SHAPES](SHAPES.md) identifies the local frequencies of
paths achieving that rate. There can be two profiles
at a tie. The non-binomial profile includes an abrupt
change from below-average odd density to almost all odd
steps in the upper tail.

[NEAR](NEAR.md) compares the worst count over translations
to the binomial exponent for biases close to one half.
The comparison is through degree six at every fixed time
ratio below two. At twice the initial binary length it
gives the leading quadratic coefficient.

## The central parity test

These notes
split each *ordinary* n-bit parity word into consecutive blocks.
There is one local register per block. A word gets entry one
when its unique start in the prescribed interval has exactly
$n/2$ odd departures and its endpoint passes a chosen test.
We work from the shortcut map and the proposed
[short suffix criterion](../harmonic/SHORT_SUFFIX.md)
at [PR 237, d9b487bf](https://github.com/GettysburgResearch/collatz/blob/d9b487bf25dd975afe0392a36cfac3581cc0cad1/research/delayed-parity-20261212/harmonic/SHORT_SUFFIX.md).

The question is how much information must be shared by the
registers to represent the test up to an error tending to zero
relative to the central reference. The support of a dense test
forces particular labels to be shared. Any fixed saving in the
exponents below for the short suffix event would imply full
convergence, even along a subsequence. The missing step is
finding such a saving for this specific event.

* [PLACEMENT](PLACEMENT.md) gives the proposed sharp
  **spectral** cost for any fixed partition and any Euclidean
  placement, combining three results below. It is the
  Gaussian integral of the ordinary rank exponents. A fixed
  deficit forces exponentially small cosine against the
  target, including arbitrary endpoint phases. This uses
  the indicated results of Arithmetic tensor geometry.
* [LATTICE](LATTICE.md) proposes the Gaussian cut formula
  with bounded additive error for lattice points inside
  symmetric boxes of arbitrary side lengths. The proof
  copies a small fundamental domain by computing differences
  in a finite group, with a separate estimate for the
  boundary cells. It also gives an exact lower bound for
  all spectral systems by gathering support words.
* [PROFILE](PROFILE.md) computes the rank exponent at **every**
  individual chronological cut for any endpoint predicate with
  full exponential support. At a fraction r of the time the
  exponent is $\min(ar,c(1-r))$, where
  $a=(\log_2 3)/2,\ c=1-a$. Its maximum is $ac$.
  This computation including the lower bound with a large
  divisible error and a small norm error uses elementary
  counting and the determinant argument there.
* [ARBITRARY](ARBITRARY.md) computes the entropy of any fixed
  union of delayed parity windows for exponentially large
  families in arbitrarily translated starting intervals. It
  gives the sharp matrix rank exponent for every grouping of
  the blocks into two sides. The classical S-adic Subspace
  Theorem supplies frequency separation.
* [WIRES](WIRES.md) puts three block registers at arbitrary
  points in the plane. Two independent shared indices are
  recoverable together, with only a subexponential number of
  restrictions. The resulting sharp cost lower bound permitting
  both errors uses the recent planar theorem of
  [OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L281),
  treated as an unverified external input. A separate rank bound
  at each cut can miss this obstruction.
* [CODES](CODES.md) proposes an extension of the simultaneous
  error theorem to every finite abelian subgroup code. The
  dual group check uses reversed digit positions on each
  prime-power axis. The proof uses the modular flat and flux
  results of the pinned OpenAI preprint. [MASKS](MASKS.md)
  transfers this lower bound through local restrictions of
  subexponential density by an integer polynomial and random
  character tests.
* [BLOCKS](BLOCKS.md) computes the sharp cost for arbitrarily
  many consecutive registers whose lengths satisfy the scale
  conditions there. The two halves have different encodings.
  A nested sum of ternary groups records the prefix. A list of
  preimage ranks records the tail. A fixed cost deficit also
  forces exponentially small Frobenius cosine with the parity
  tensor, including for phases depending on the final state.
* [ENTROPY](ENTROPY.md) and [FLUX](FLUX.md) propose a lower
  bound with both errors for an **arbitrary** signed support.
  It integrates the Shannon mutual information of linear cuts.
  The proof uses the modular flats and high precision result
  of Arithmetic tensor geometry. It applies directly to the
  ordinary parity test with any placement of its registers.
* [WEIGHTS](WEIGHTS.md) gives variants with arbitrary local
  weights and a stronger cosine estimate using orthogonal
  projection.
* [High-output coincidences](../grid/TENSOR_GRID.md) use a
  different array. Each register there gets a whole arbitrary
  affine history and the test compares answer labels.

The statements about the short suffix event also use the
dependencies of SHORT_SUFFIX, particularly the transfer from
Tao's Proposition 7.3. The structural statements for tests of
prescribed support size do not require this input.

## Finite checks

Run `python3 -B check_sorted.py` in addition to the next
command for BALANCE. For GAPS the sorted check alone suffices. It builds [this source](./check_sorted.cpp)
and checks the [moment and price comparisons](check_sorted.py).

Run `python3 -B check_fourier.py` for the [finite certificate](check_fourier.py)
used in FOURTH, SIXTH and TEN. It builds [the C++ source](./check_fourier.cpp)
in a temporary directory, requiring a C++17 compiler with
128-bit integers and about 0.9 GB of memory.

Run `python3 -B check_wires.py` here with Python 3.11+.
This [control](check_wires.py) reconstructs the marked triples
from local registers and compares them with ordinary iteration
in four small windows. It also tests the disjoint middle
projections on all 63 nonempty graphs on a two-by-three grid.
All asymptotic reasoning is written mathematics.

Run `python3 -B check_codes.py` for [finite checks](check_codes.py)
of the paired digit choices on nonfield examples and the integer
mask identities.

Run `python3 -B check_windows.py` for [capacity and cut checks](check_windows.py)
using integral capacity examples and all central words of length 12.

Run `python3 -B check_entropy.py` for [controls](check_entropy.py)
of the entropy decomposition on all 255 nonempty three-bit
supports and of the signed contraction identity on a small
lattice.

Run `python3 -B check_lattice.py` for [controls](check_lattice.py)
on a skew lattice with 841 points in a box and on the
signed intercept congruence for three parity blocks.
