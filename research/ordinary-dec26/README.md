# Ordinary Collatz, convergence and prediction

**Explore · PROPOSED · 26 December 2026.** The map on positive integers
is $T(2v)=v$, $T(2v+1)=3v+2$. The convergence question asks whether
every start reaches 1. At the actual bit length $n$ of a positive
input $x$, the decision problems here ask for the parity of $T^n x$
and whether $T^j x<x$ for some $1\le j\le n$. Both are in P by
iteration. Convergence and P-hardness under deterministic logspace
many-one reductions remain **OPEN** in this draft.

[Arbitrary second differences](Defect.md) constructs three
equally spaced ordinary starts of the same bit length. At their
actual deadlines all have the same odd count and the second
difference of the three endpoints can be any prescribed signed
integer. The same construction gives an exact identity with
three dependent typical codes. Run `python3 -B check_defect.py`
for 26,569 local cases and 269 triples.

[Two observation speeds](Clocks.md) gives an undecidable question
about ordinary integers. For one fixed finite automaton the input
is a positive gap D. We ask whether it can accept a prefix of the
parity sequences from y+D and y for some positive y, reading the
latter twice as fast. Even requiring simultaneous arrival at 1
leaves the question undecidable. The simulation compares different
dates on a common tail after a merger. Run `python3 -B check_clocks.py`
for 640 ordinary lifts and 20 simultaneous power landings.

[Displacement on one trajectory](Lags.md) asks for a parity bit
given the displacement modulo a power of two and a fixed relation
between the two halves of the parity word. Every residue selects
a unique launch. We propose a P-completeness proof even when the
delays in the relation grow more slowly than any **prescribed**
positive power of the length, by choosing the rule for that power.
This is an implicit specification of the launch. Run
`python3 -B check_lags.py` for 46 complete reductions and 400
round trips.

[Two starts](TwoStarts.md) gives a second P-completeness proof with
only two launch residues added together. A prefix and a permutation
of positions relate the two parity words. Run `python3 -B
check_two_starts.py` for the 15-step certificate and 52 reductions.

[A P-complete inverse bit](Adjacent.md) starts with the ordinary map
from a departure word to its launch residue. Add the difference of
two prefixed launch residues, exchanging just two adjacent positions
in each nine-bit block in the second copy. We propose a proof that
the last bit of the inverse of this permutation is P-complete. The
uncorrected formula gives a constant on these reduction instances.
Run `python3 -B check_adjacent.py` for the six-row table, terminal
test, 760 reductions and 72 round trips.

[Ordinary launches prime to three](UnitLaunch.md) reduces either
decision to one instance of itself with a launch prime to three.
The descent construction also tests running minima at supplied
multiplicative thresholds. Run `python3 -B check_unit_launch.py`
for 1,020 parity and 170 minimum tests.

[Unit corrections](Unit.md) gives a globally convergent variant
with changes of at most one on odd inputs, an injective odd branch
and a uniform threshold circuit for each step. Prediction and
first descent are P-complete on the same launches. The ordinary
map lacks the rounding choices that write this computation. Run
`python3 -B check_unit.py` for 48 paths or add `--long` for eight
more paths of 65,536 steps each.

[Permanent exit](Exit.md) gives an autonomous rule with both
P-complete decisions that always enters ordinary dynamics in linear
time. Its convergence is equivalent to Collatz. The hard simulation
uses corrections on odd multiples of three. On the untouched inputs
prime to three both decisions retain exactly the ordinary complexity.
Run `python3 -B check_exit.py` for 120 accidental entries and 48
reductions.

[Continuing after a change](Continue.md) gives one nonadaptive
batch of ordinary parity queries for a fixed number of the specified
affine changes to unknown states. This also handles arbitrary
unit-size corrections confined to odd multiples of three under the
step assumptions there. Run `python3 -B check_continue.py`.

[Affine overlaps](Boundary.md) classifies the coincidences of
typical real and ternary codes under the indicated affine maps.
Separately, positive diagonal integers admitting an exact code are
precisely the cycle states. Use `python3 -B check_boundary.py`
to replay 34,833 finite affine identities.

[Rational affine rigidity](Rational.md) extends the overlap test to
all nonconstant rational affine maps. Every sum of two or more
independent copies with nonzero rational coefficients and rational
translation has law mutually singular to the original joint law.
The replay `python3 -B check_rational.py` covers the finite XOR
identities and covariance calculation.

[Translations and digit laws](Translations.md) lets the translation
be arbitrary. Off the fair bias, overlap still requires a prefix
replacement. At the fair bias there are uncountably many irrational
approximate periods in total variation. At separated positive and
negative powers of three the joint digit laws approach independent
Haar digits on sublinear windows. The fair results use the uniform
pair estimate specified in §2. Run `python3 -B check_translations.py`.

[Terminal corrections](Terminal.md) treats ordinary positive
integers under natural sampling. The accumulated logarithmic
correction before a hit has a limiting law with Fourier decay
and almost sure normality. The result uses the two analytic
inputs in §2 and allows invariant weights above a cutoff.

[The two analytic inputs](Inputs.md) supplies internal proofs
of the estimates stated in Terminal §2. The ternary estimate
keeps the exact clock when applying Phases to a stopped word.
The meeting estimate follows the pair argument of PR 258.

[Conditional digits](Digits.md) allows the observer to retain
every earlier digit of that correction and the first state at or
below a growing cutoff. Under the same inputs a sublinear window
of further digits becomes uniform on average. This also gives
an almost sure bound for the information in an occupied interval.

[Smoothing](Smoothing.md) proves that two independent fair
real/ternary codes have a sum with a density in every $L^p$ for
$1\le p<3$, using the fixed-shift pair estimate. The argument
counts signed crossings of two scale thresholds. [Pairs](Pairs.md)
gives absolute continuity for the sum of two independent ordinary
terminal observations under the analytic inputs in Terminal.
It uses an estimate for times of first arrival at a low cutoff.

[Joint Fourier decay](Phases.md) gives a self-contained alternative
to the pair estimate for the joint convolution-square conclusion of
Smoothing. A fair code plus an independent code of any subcritical
bias has a square-integrable density. Run `python3 -B check_phases.py`
and `python3 -B check_smoothing.py` for the finite calculations.

[Entropy at the bit length](Endpoint.md) treats paths of distinct
states and primitive cycles whose binary lengths are all $H+o(H)$.
It bounds the entropy added by the last part of an $H$-bit parity
word in terms of the frequency of fair coin patterns. At bounded
height ratio this marginal entropy must vanish in the limit.
The argument uses the rational Subspace Theorem. It leaves profiles
that flatten earlier and paths with large changes of height open.
Run `python3 -B check_endpoint.py` for the arithmetic in the proof.

[Unequal intervals](Unequal.md) gives a decay rate when the limiting
law misses a word. In particular the entropy per new bit on the final
fraction s vanishes faster than any inverse power of log(1/s). The
argument uses a one-sided inequality for adding binary residues.

[Centered fluctuations](MeanError.md) studies the odd clock at
bounded spread. Under the stated power saving for sums of centered
reciprocal corrections, a fixed number of signed copies of the
folded states covers an arithmetic progression proportional to
the height, with comparable representation counts. Both this case
and the alternative of large fluctuations remain open.

[Repeated circles](Rings.md) tests whether an ordinary orbit can encode
a computation by a complete sequence of cellular automaton rows.
Even with symbol-dependent times and odd counts, an efficient launch
encoder in the stated cyclic model would itself yield a logspace
decoder of Rule 110. A reduction asking only for a final bit is
outside the argument. Run `python3 -B check_rings.py` in this directory.

[Open streams](OpenStreams.md) recovers the exact inverse affine maps
of the rows even at mixed drift. When the two multipliers are on the
same side of one it also reads their symbols in logspace. The argument
uses just one and two padded copies of the active region.
Run `python3 -B check_open_streams.py`.

The notes are proposals for review. A finite replay checks the examples
specified in each note. No Lean verification is claimed.
