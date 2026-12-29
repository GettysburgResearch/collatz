# December 29 · Individual trajectories and affine-map multiplicities

**Explore · PROPOSED. Ordinary Collatz remains open.** This branch
continues [the earlier pass](../dec29/Guide.md). Unless a different
map is specified, an odd step includes the first halving.
The articles are written arguments. Several use earlier proposed
results on other branches, pinned at the point of use.

## What to read first

[A. M. Silva, *Growth constants for Collatz iteration*, v1, §8](https://hexagonmath.org/pdf/2612.10637v1)
poses questions about the number and size of fibers when parity
words of length $k$ are grouped by the induced affine map on
the remaining input. Here is the proposed response.

| Question | Result | Where |
| --- | --- | --- |
| Several prime factors in the multiplier | Formula (13) for every odd $a>1$ and all limiting grades, including conditional Shannon entropy. Also Lemma A.1 at every radix. | [Composite](Composite.md) |
| How many words give the same map? | Every nonnegative moment rate, maximum growth factor $1+1/a$, exact exponential upper tail on its open range. | [Multiplicity](Multiplicity.md) |
| Ordinary lower-order terms | Shannon constant and joint fluctuations under a uniform word, moment prefactors on $q_0<q\le2$ using the earlier ternary density expansion. | [Constants](Constants.md) |
| Multipliers $a\ge5$ | Almost sure finite stabilization, limiting tail exponent, moments below the transition, logarithmic entropy loss tending to a constant. | [Stabilization](Stabilization.md) |
| Deterministic selector through length $n$ | At least order $(\log n)^2$ states at 3 using integer sampling, order $\log n$ at every odd $a\ge3$. | [Memory](Memory.md) |

The first two articles give the proofs locally. The key new
induction detects uniformity in a prime component **conditional**
on its complement. A translation nonzero in one base digit need
not generate the entire additive group. Counting only marginal
entropy there would lose dependencies between components.

We leave open the precise support prefactor at 3, a rate of
approach to $\kappa_a$ for $a\ge5$, and the critical limiting
moment for $a\ge9$. No priority or peer review claim is intended.
## Where the individual positive integer enters

[Individual](Individual.md) fixes $x>0$. For $2^k>x$ let $m_k(x)$
count remainders giving exactly its map. Choose
$10/9<\lambda<2/\sqrt3$. The first $k$ with $m_k(x)>x\lambda^k$
is between the first hitting time of 1 and a constant times one
plus that time. If $x$ escapes its count stabilizes. The input
for the positive lower estimate is [Calendar](Calendar.md).
The random-octave result also uses Order and gives the logarithmic
correction to the crossing delay. The unresolved step is forcing
a crossing for every fixed $x$ as the next input bits stay zero.

* [Fold](Fold.md) recovers the distribution of cycle frequencies
  from an open interval of conditional collision probabilities.
  Proving saturation of its displayed upper bound would suffice.
* [Resonance](Resonance.md) and [Rates](Rates.md) classify the
  covariance of outcomes on two arms at moving and fixed slopes.
  The allowed single-visit labels can have a finite exception to
  invariance. Mixing of these labels alone cannot exclude a basin.
* The [escape guide](../exclude-escape/README.md) covers the
  overlap law, local mass envelope, tangents and packing criterion.
  A statement at typical points under the incoming measure cannot
  be evaluated at the exceptional endpoint $U=1$ without more work.
* [Columns](Columns.md) sums the entropy deficits across separated
  positions. [Drift](Drift.md) isolates opposite local drifts
  as a necessary obstruction to uniform digit frequencies.
  [Corners](Corners.md) gives a common list of two-clock optimizers.
  [Flip](Flip.md) realizes an order reversal on two genuine paths.
  Their required connection on one trajectory remains unproved.

## At the full cycle denominator

[Two-word covering](../exclude-cycles/TritCover.md) is elementary.
Under its size and strip bounds every residue has many representations
as a difference of two trit sums. [Three-word mixing](../exclude-cycles/TritMix.md)
even tolerates restrictions on two words, with the inputs stated there.
[UniformTrit](UniformTrit.md) reaches every single class, including
zero. A low average over classes alone would permit concentrating
mass there. Even the individual upper bound still permits the one
all-ones word required for a positive cycle.


[SignedScales](SignedScales.md) gives a lower bound for the support
of small signed relations. [Charges](Charges.md),
[gap parity](../exclude-cycles/Parity.md) and
[adjacent pairs](../exclude-cycles/Adjacent.md) impose additional
necessary conditions on cycles. Check the strip restrictions and
the stated external irrationality-exponent input before using
their numerical thresholds.

## Checks

Run the Python files named check_*.py with Python 3 under this
directory, [exclude-cycles](../exclude-cycles/) and
[exclude-escape](../exclude-escape/). The parity script compiles
its C++ enumeration. [Adjacent](../exclude-cycles/Adjacent.md)
specifies the separate C++ replay. [Corners.lean](Corners.lean)
checks finite arithmetic steps in the optimizer argument using
Lean 4.24. The new [map checker](check_maps.py) covers odd
multipliers 3, 5, 7, 9, 15, 21 and 45 through length 12,
selected additive constants, CRT projections, the last-maximum
cut, and examples of the fixed-point lift. These checks cannot
certify the limiting theorems or validate every inherited input.
