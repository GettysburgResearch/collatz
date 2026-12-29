# December 29 · Research guide

**Explore · PROPOSED.** The ordinary Collatz conjecture remains
open. This guide identifies the strongest statements, their proof
dependencies and what would still be needed for a proof. Unless
a note says otherwise, one unit of time is one shortcut step
$T(2u)=u,\ T(2u+1)=3u+2$. An odd step on the **odd clock**
includes all divisions through the next odd value. All interval
lengths below count integers. Logs are binary.

## Where to start

| Question | Main manuscript | Scope |
|---|---|---|
| Can a statistic on one ordinary sample distinguish cycles from escape? | [Overlaps](../excursions/Overlaps.md) | Elementary limiting reduction with a full-support measure. The values of the limits are unknown. |
| How high is a typical rare excursion above the launch? | [Peak](../excursions/Peak.md) and [Worst](../excursions/Worst.md) | Leading constant, fluctuation laws, and the sharp range for arbitrary odd strides. |
| How much of a long interval can one orbit occupy? | [Sixteen](../tilted-compression/Sixteen.md) | Proposed exponent .90890 with a finite certificate and the classical finite-place Subspace Theorem. |
| How much must a large cycle oscillate? | [Width](../escape-dec29/Width.md), [Runs](../escape-dec29/Runs.md), [Levels](../escape-dec29/Levels.md) | Counting estimates on ordinary integers. Applications to cycle minima use an external irrationality theorem. |
| How long can an explicit candidate for divergence persist? | [Search](../two-block/Search.md) | Finite enumeration in a 180-bit box with ordinary witness replay. |
| What is gained by one relaxation? | [One](../one-even/One.md) and [Threshold](../one-even/Threshold.md) | A single application of $3x+1$ at an even integer. Density-one conclusion with prior research inputs. |

The interval bound, the finite search and the elementary
overlap reduction have separate proofs. A reader interested in
one of them need not accept the other parts of this branch.

## 1. Two scalar tests on a single ordinary path

For a start $X$ write $J_j$ for the number of odd departures
by time $j$. Mark a date when $3^{J_j}X/2^j$ lies in the unit
interval just above a multiple of $2^{2r}$, including the left
endpoint. Count pairs of marks $r$ steps apart. For a second
count tighten the **second** interval to length $2^{-\lceil r/8\rceil}$.
Divide each count by the number of eligible dates and multiply
by $2^{3r}$. Call the results $P,Q$ respectively.

For $X$ uniform on **any** $2^N$ consecutive positive integers,
use only the first $N$ departures and let $r\to\infty$ with
$N/2^{3r}\to\infty$. The triple
$$
                  (Q,\ P-Q,\ 1-P)
$$
converges in probability to the masses of **convergence to 1,
other cycles, and escape to infinity**, respectively. The
weights are the law of the rounded fair affine series in
[Shadow](../tilted-compression/Shadow.md). Each integer has
positive mass. The two overlapping conditions prescribe one
word of length $3r$, with an extra constraint on its real
multiplier. That constraint distinguishes the three behaviors.
See [Overlaps §§2–4](../excursions/Overlaps.md) for the argument
and [Marks](../tilted-compression/Marks.md) for the earlier
single-mark test. The elementary finite certificate in
[Local](../tilted-compression/Local.md) gives a lower bound
of order $n^{-2.02}$ for the mass of any particular $n$.

**Open step.** Prove that $Q$ attains its limiting upper bound
one. A fair unconditioned parity word does not imply this.
The first mark constrains the continuations being tested.
Bounding $1-P$ alone by a vanishing error would settle escape
and leave cycles open. [Overlaps §5](../excursions/Overlaps.md)
also isolates the basin mass at any specified rational cycle
frequency and recovers the supremal upper exponential growth
rate by varying the second threshold.

There is a different test on a single progression, with no
selection of dates. [Scan](../excursions/Scan.md) gives a
two-sided transition for alternating suffixes at exponentially
large heights. One side recovers the ordinary density of
convergence. The other samples the explicit integer mass
$G(n)=2(F(n)-F(2n))$ from the real density $F$ in the linked
prior manuscript. Rational starts with denominator $3^h$ can
become integers after $h$ odd updates. [Grid](../excursions/Grid.md)
derives the exact transport and [ClockBias](../excursions/ClockBias.md)
gives a square-sum error estimate across each dyadic range of
denominators' exponents. These results use the stated real
density theorem. [Alternation](../excursions/Alternation.md)
uses extra periods and the pair and renewal estimates of PR 248.
The elementary two-overlap argument avoids both sets of inputs.

## 2. Counting exceptional starts, visits and peaks

For $m=2^k$ starts in any translated interval,
[Sixteen](../tilted-compression/Sixteen.md) bounds the number
with $(\log 3)J_j-j\ge-10^{-7}k$ at every date through $180k$
by $O(m^{.90890})$. The same exponent bounds the number of
**distinct** states of one orbit in any interval of length $m$.
The [proof guide](../tilted-compression/README.md) traces the
channel estimate and the omission argument back to the
[earlier compression route](../compression/Hybrid.md).
For starts confined close to the critical line, [Boxes](../escape-dec29/Boxes.md)
gives .908. For at least $4.52k$ scattered visits to $[x,2x]$
before first descent through date $100k$, [Returns](../excursions/Returns.md)
gives .9079. The hypotheses are different. None bounds the
largest exceptional integer.

Let $P_x$ denote the peak divided by the start before first
strict descent. For $H\to\infty$ up to $O(m^{.09109})$,
[Peak](../excursions/Peak.md) gives
$$
             \Pr(P_x\ge H)\sim 0.31614044741027858\ldots/H.
$$
The two clocks, climb and return, have independent Gaussian
fluctuations about $5.30\log H$ and $4.82\log H$ respectively.
The inputs include [Beyond](../excursions/Beyond.md) for late
crossings. For arbitrary odd strides the sharp uniform range
is $H=o(m^\kappa k^{3/2})$, where
$\kappa=1-H_2(1/\log 3)=.050044\ldots$ and $H_2$ is binary
entropy. [Worst](../excursions/Worst.md) proves matching bounds
via a ballot estimate and [Stride](../tilted-compression/Stride.md).

* [Landing](../excursions/Landing.md) transfers the interval
  saving to arbitrary thin landing sets using rStation 102.
* [Progressions](../excursions/Progressions.md) treats the worst
  residue for fixed prime support and most other moduli.
  [Conditional](../excursions/Conditional.md) separates an
  eventual label from the **entire** stopped word under a rare
  peak condition. Both use specified earlier label estimates.
* [Ordinary](../nearby/Ordinary.md) and [Radius](../nearby/Radius.md)
  concern distinct outcomes at nearby starts under the cited
  merger and angular estimates.

## 3. Cycles, escape and finite words

With $M$ an odd lower edge, [Width](../escape-dec29/Width.md)
bounds by $M^{.49945}$ the number of starts remaining almost
always in $[M,5.5M]$ over a sufficiently long logarithmic
window. The exact finite upper coefficient is below .499418.
The exponent being **below one half** matters. With
$\mu(\log_2 3)=2$ from the sources of [Cubes §5](../escape-dec29/Cubes.md),
a primitive cycle of $k$ odd states has minimum $M\le k^{2+o(1)}$.
The confined starts would then account for $o(k)$ states.

Thus almost all suitable logarithmic windows of large primitive
cycles must spend a fixed positive fraction above $5.5M$.
[Runs](../escape-dec29/Runs.md) controls bounded-length
oscillations. [Levels](../escape-dec29/Levels.md) gives positive
entropy of the increments of $\lfloor\log_4(x_i/R)\rfloor$
in every limiting process for cycles of maximum $M^{1+o(1)}$.
These results allow rapid oscillations in wider strips.
[Periods](Periods.md) sums over all cycles at once and bounds the
number of different odd periods up to $K$ by $K^{.477}$ for
large $K$ under the same irrationality input.
[TwoSided](../cycle-pressure/TwoSided.md) and
[Occupancy](../cycle-pressure/Occupancy.md) give separate
occupation bounds.

* [Cycle and word guide](../cycle-count-dec29/README.md)
  covers closing divisors, nonclosing counterexamples, finite
  factor complexity and quantitative two-prime relations.
  [Packing](../scattered/Packing.md) treats periodic stretches
  separated by arbitrary gaps. [Rank](../weighted-rank/Rank.md)
  gives a Hankel rank obstruction for exponential growth with
  a limiting odd fraction.
* [Digits](../bulk-digits/Digits.md), [Patterns](../bulk-digits/Patterns.md),
  [Oscillation](../edge-digits/Oscillation.md) and
  [Gaussian](../orbit-sums/Gaussian.md) study single-path
  digital statistics and additive distributions.
* [Balanced](../escape-dec29/Balanced.md) and
  [Sides](../escape-dec29/Sides.md) detect escape mass by
  scalar discrepancies under earlier transfer and regularity
  hypotheses. [Decoder](../escape-dec29/Decoder.md) studies
  recovery of signed source weights. [Denominators](../escape-dec29/Denominators.md)
  treats rational cycles on other grids.

## 4. Two recent leads and their boundaries

[El Jaouhari's two-block problem](https://rstation.ai/problems/collatz/papers/368)
restricts successive odd gaps to aligned pairs $(1,2)$ or $(2,1)$.
An infinite such path would diverge. The [finite search](../two-block/Search.md)
matches the cited Plasma AI minima at 85 and 86 pairs and
finds the minima through 90. In $2\le M<2^{180}$ there is one
90-pair survivor and none through 91, using $x=2M-7$ for
positive odd launches. The full computation is a C++ enumeration.
It cannot exclude entrances above the box.

The [December relaxed construction](https://github.com/Leeham06972452/relaxed-collatz-conjecture/tree/a6790f95a53b4ff213d022bc57b35788e68a719a)
allows unrestricted extra multiplications at even states.
[Length](../one-even/Length.md) uses its criterion for a
subpolynomial path length bound. With **one** extra multiplication,
[Threshold](../one-even/Threshold.md) gives a density-one
result for each fixed target prime to three under PR 248's
specified inputs. Neither relaxation proves ordinary convergence.

## Evidence and replay

[Checks](Checks.md) lists the finite tests, Lean 4 scope and
commands. These checks cover parts of the arguments. The
asymptotic manuscripts and their prior research inputs need
independent mathematical review.
