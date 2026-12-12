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

[Weight.lean](horizon/Weight.lean) gives a second bound
with the same thresholds on the odd trajectory
$2^{1+u_i}x_{i+1}=3x_i+1$. It proves
$\prod_{i<n}(1+u_i)\ge2^{m^2}$. In particular, a few exceptional
steps with very large valuations have a smaller effect on this
statistic than on the number of even departures. The unconditional
bound for the number of distinct interruptions using the quantitative
Subspace Theorem is a [written argument](section/SPANS.md).

## Where to start

The [detailed index](INDEX.md) groups the notes by question.
The table distinguishes the statements checked in Lean from
the proposed mathematical arguments that use them.

| Question | Main result in this packet | What remains |
|---|---|---|
| Can one test convergence using a single fixed-width window? | [Real window](section/WINDOW.md) identifies its limiting mass with the density of starts reaching 1. [Lean](section/Window.lean) verifies the finite exclusion and rescaling. | Show that the mass is one. |
| Does a projected affine code remember the word? | [Decoding](section/CODING.md) separates words and arithmetic copies on a set of probability one. [Lean](section/Wandering.lean) verifies the separation lemma. [Correlations](section/CROSS.md) gives finite mean bounds. | The integer target is outside that set. |
| How do escapes affect the prime sum? | [Height profile](section/PROFILE.md) and [fair continuation](backward/FAIR_CONTINUATION.md) predict at least $D\log D$ after subtracting the integer term, under the stated mixing inputs. | Prove an independent upper estimate on the signed sum. |
| Can rotation comparisons rule out cycles? | [Two tracks](returns/LIFT.md) gives a quantitative restriction on mismatches. [Denominators](returns/PROJECTION.md) treats height ratios below four, with a specified approximation hypothesis for its first case. | Control the unrestricted valuations and excursions. |
| Can the locations of rare even dates be arbitrary? | [Late intervals](horizon/NET.md) excludes concentration near one phase for a range of periods. [Lean](horizon/Rectangle.lean) checks the array obstruction. | Force enough even steps for descent on every trajectory. |

## Positive entropy and normal parity blocks

[Intersection dimension and normality](section/INTERSECTION.md)
proposes an affirmative answer to the positive-entropy question
in [rStation 301 v1, §9(c)](https://rstation.ai/problems/collatz/papers/301/v1).
Take the ordinary binary digits, low ones first, from any
stationary ergodic process of positive entropy. Almost surely
each finite block of shortcut parities occurs with its fair
frequency, jointly with the prescribed frequencies of the digit
blocks. This also applies to fixed nonconstant integer polynomials
of the input. The proof conditions on two futures from a common
past and recovers an affine slope from their differences.
[Finite exponents](section/DEVIATIONS.md) apply to digit
languages. The limiting argument is written mathematics.
Ordinary positive integers have eventually zero binary digits
and fall outside the almost-sure result.

## Many powers of one input

[Polynomial images](section/POLYNOMIAL.md) and
[stationary slopes](section/SLOPES.md) propose that the shortcut
parities of $x,x^2,\ldots,x^d$ have the joint empirical block
frequencies of independent fair bits on the first n dates,
apart from an $O(\exp(-c n^{1/3}))$ fraction of x modulo $2^n$
at fixed tolerance and block length. For a single higher power
this still gives its fair frequencies on conditioning x to have
an atypical odd fraction in a fixed compact subinterval of
$(0,1)$. This is a written argument. It leaves the behavior of
an individual input open.

## Replay

Run the following from this directory with Python 3.10 or later,
Lean 4.36.0, matching Mathlib on LEAN_PATH and g++ supporting C++17.

~~~sh
python -B replay.py
~~~

[replay.py](replay.py) copies just the sources to temporary
directories, rebuilds the Lean files with warnings as errors
in dependency order, and checks the theorem declarations for
axioms outside propext, Classical.choice and Quot.sound.
It then runs the independent Python checks, including the C++
count. Use --only lean or --only python for a partial run,
--area horizon to select one directory, or --verbose to see
the individual outputs. These checks cover their stated
formulas and do not certify the surrounding written arguments.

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
