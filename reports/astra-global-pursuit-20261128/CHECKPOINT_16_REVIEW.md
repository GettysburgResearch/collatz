# Checkpoint 16 — all-clock localization, positive boundary flux, and mechanical separation

The nine-hour pass remains active through 21:31:15 UTC on 28 November
2026. This checkpoint does not claim a complete Collatz proof. The
coordinator reconstructed the arguments below, read the indicated primary
inputs, and independently replayed three finite controls. Dynamics also
independently checked the two new global-row notes before integration.

## 1. All clocks and all periodic components

The two notes [FIXED_TREE_ALL_CLOCK_UPPER](../../research/astra-global-pursuit-20261128/wild/FIXED_TREE_ALL_CLOCK_UPPER.md)
and [CRITICAL_ROWS_ON_FINITE_RECORD_RAYS](../../research/astra-global-pursuit-20261128/wild/CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md)
give the following statement. Let `M_H(y)` be the largest actual
first-upward homogeneous-gain row at `y`, with one raw date and one odd
count, and put `X=y/H`. For every positive `epsilon`, all sufficiently
large `X` satisfying

\[
 M_H(y)>\epsilon X/\sqrt{\log X}
\]

have `y` on the strict gain-record set of one of finitely many genuine
escaping ordinary seeds. The selected seeds depend on `epsilon`.
The assertion is simultaneous over `H>1` and over every stopping clock.
There may be arbitrarily many hypothetical positive cycles.

### Fixed-root mark concentration

At a fixed odd root `a`, the primary PR195 fixed-root local limit gives
an all-cell approximation by the positive-geometric clock kernel. Its
maximum is `O(1/sqrt(log p))` at nominal height `p`. Cells outside each
fixed central clock window contribute arbitrarily little at that scale.
Inside the window, conditioning on a fixed inverse prefix gives exactly
the canonical prefix probability: its slope times the trace at its
ordinary parent, divided by the trace at `a`. Fixed clock shifts have
asymptotic ratio one. The countable prefix probabilities sum to one,
so the finite-prefix distributions are tight.

For a fixed nonperiodic root, all inverse paths beyond a root-dependent
finite depth avoid any prescribed bounded set. Distinct-state reciprocal
packing therefore makes the remaining real correction uniformly small.
At a periodic root first remove the event of at least `L` initial backward
cycle laps, whose canonical mass is `lambda^L`; then use the same argument
on the remaining first-hit branches. The limiting real mark is nonatomic,
by the earlier ordinary real-fibre result. A periodic root gives a countable
mixture of affine images of the nonperiodic laws. Thus every shrinking
real interval carries `o(p/sqrt(log p))` members of a fixed-root clock row.

If a moving target `y` is upstream of `a`, but is not on its finite
cycle, the minimum on every path ending at `y` tends uniformly to
infinity. Otherwise `y` would lie on one of finitely many paths from
a bounded state to its first `a`. The simple-path product puts the
sources of one first-up row in a shrinking relative physical interval.
Append the passage from `y` to `a`, and split the initial power of two.
Each fixed dyadic split lies in one fixed-root clock cell and the
shrinking-mark estimate applies. The geometric dyadic tail is controlled
by the unrestricted local upper, and its final part contains only
`O(sqrt X)` inputs. This proves the all-clock little-o bound on each
fixed predecessor tree. It does not put a continuing escape record in
such a fixed tree.

### The union of all periodic basins

Take the least odd vertex of every possible positive cycle as an anchor.
At such a vertex every future raw state is at least the anchor. The
length-`floor(log_2 Y)` binary cylinder calculation therefore forces an
odd count near or above `log_3(2)` times that length. Binomial entropy
shows that the anchors in `[Y,2Y]` number `O(Y^sigma)` for some fixed
`sigma<1`. Their reciprocal sum converges with a power tail.

For the true first-hit layers at all these anchors, the marked physical
estimate PR195 MARKED_FIBRES (3) can be pushed to the subsequent first
anchor by a contracting deterministic map. The only discrepancy comes
from sources hitting their original anchor before the exposed short
block. The event of more than four times the usual exposed raw budget
has power-small reciprocal mass. On its complement, every early anchor
has bounded polynomial height, their number is power sparse, and a raw
word and its endpoint recover at most one source. A sufficiently small
fixed block coefficient makes the whole early-hit population power
small. This handles all anchors together, rather than summing a
root-dependent constant over infinitely many basins.

The exact first-hit recurrence has one reset: the anchor itself
completing its first lap, at weight `lambda_a/a`. The initial weight
is `1/a`. A complete lap counted once has nominal height comparable
to `a` by simple-path packing. Hence both reset and initial tails are
summable over anchors. The residue errors have a rapid logarithmic
height tail from the marked transfer. All resulting signed forcing is
absolutely summable, with that same high-height tail.

Convolution with the ordinary geometric clock kernel gives an absolute
row upper, and deleting finitely many anchors makes the remaining upper
constant arbitrarily small. A raw first-up row belongs to one anchor
row off its cycle, or at most two directed phase labels on the cycle.
The same dyadic split applies. Inside the remaining finitely many basins,
the fixed-tree result applies; their cycle vertices themselves stay
bounded. Consequently the union of every periodic basin has the desired
uniform little-o bound.

### The finite escape-ray reduction

PR195 LOCAL_HEIGHT_LAW already supplies an absolutely summable forcing
over all escaping components and a rapid height tail. This leaves only
finitely many components capable of a prescribed critical row size.
In any one such component, choose a late fixed forward point `r`.
Subtract the fixed-root local law for the sources that reach `r` from
the full corrected-height-cell law. Both have the same shifted geometric
kernel, and their leading constants differ by
`H_C-h(r)/P(r)`, which tends to zero as `r` advances. The subtraction
therefore bounds the population missing `r` uniformly at the critical
scale. Sources meeting `r` after the target are handled by its fixed
predecessor tree. If they meet `r` before the target, first upward
crossing makes that target a strict future gain record of `r`.

Together with the previously reviewed lower at every escape record,
this proves that, for any bounded nonempty open interval of barriers,
absence of escape is equivalent to little-o decay of the maximal common
row at scale `y/sqrt(log y)`. This equivalence permits additional cycles.
It does not supply the little-o bound on an escaping record ray itself.

## 2. A positive ordinary analytic law and its forced parity flux

[POSITIVE_WIENER_PARITY_FLUX](../../research/astra-global-pursuit-20261128/arithmetic/POSITIVE_WIENER_PARITY_FLUX.md)
proves that escape exists exactly when a nonzero nonnegative summable
sequence on the positive integers satisfies

\[
 w_y=2w_{2y}+\frac23{\bf1}_{y\equiv2\ (3)}w_{(2y-1)/3}.
\]

Such a law can have a finite positive fractional moment. A positive
atom propagates forward; a positive cycle would amplify it by the
inverse of its gain, which is greater than one, contradicting its own
finite weight. Conversely, extend an escaping trajectory backward by
even lifts and place reciprocal corrected-height weights on that
simple two-sided path. Reciprocal packing gives summability and a
small positive moment. No periodicity or random parity assumption
enters this equivalence.

The whole-component construction carefully distinguishes odd precursor
density from raw precursor mass. At `x=2^a u`, sum only odd-parent
precursor densities with gap at least `a+1`, then divide by corrected
height. The incoming raw mass splits into its even tail and possible
odd head, giving the displayed recurrence. For a finite collection of
sites, one common later odd root identifies these masses as actual
natural-inverse visit probabilities. Packing bounds their fractional
moment uniformly, allowing passage to the whole component.

After normalization, the ordinary generating function is a positive
Wiener series on the disk and satisfies

\[
 W(z^2)=W(z)+W(-z)+\frac z3\bigl(W(z^3)-W(-z^3)\bigr).
\]

Its odd coefficient mass is `3/4`. With
`U(s)=1-W(exp(-s))` and `V(s)=W(-exp(-s))+1/2`, exact substitution
and Mellin integration give

\[
\int_\eta^{3\eta}\frac{V(s)}{s^2}\,ds
\ge \frac12\log(1/\eta)
 +\log(4/3)\frac{U(2\eta)}{2\eta}-O_w(1).
\]

The proof keeps every lower-endpoint term. The fractional moment makes
the remaining integral finite, and monotonicity of `U(s)/s` supplies
the positive lower boundary. Thus a universal radial estimate
`V(s)=o(s log(1/s))` for these positive ordinary laws would exclude
escape. No such estimate has been proved.

On a single forward trajectory the initial source term is essential.
With unnormalized reciprocal-height weights the source changes the
logarithmic coefficient to exactly `2`, independently of the starting
point. Its simplification follows from the true correction telescope.
Signed coefficient laws and a positive law on negative integers give
explicit calibrations; neither establishes the needed positive-integer
upper. In particular analyticity alone cannot finish this argument.

## 3. Mechanical ternary addresses and fixed denominators

[MECHANICAL_TERNARY_HEIGHT](../../research/astra-global-pursuit-20261128/dynamics/MECHANICAL_TERNARY_HEIGHT.md)
treats the specified address with clocks `2+ceil(i log_2 3)`.
For consecutive continued-fraction convergents `p/q,p'/q'`, upper
ceilings with shift two and lower floors with shift three agree with
the true clocks through `q+q'-1`. The different endpoint conventions
at multiples of `q` are necessary. The periodic affine sum is `a/b`,
where `a` is odd, `b=2^d(2^p-3^q)`, and `d` is two or three. Its
ternary denominator is a unit and its dyadic valuation is negative.

Choosing the last `q<=m/2` gives a nonzero integer `vb-Da` divisible
by `3^L`, with `L>=q+m/2-1`, whenever `v/D` matches the address to
depth `m` and `D` is fixed, odd and prime to three. The main numerator
is `O(q3^q)`, while `|b|=O(3^q/q')`. This gives
`|v| >> q' 3^(m/2)` for both signs at all sufficiently large depths.
The onset may depend on `D`.

The same approximants have infinitely many ternary approximation
exponents strictly greater than two, because the limsup of successive
continued-fraction denominator ratios is at least the golden ratio.
Their real magnitudes grow, so infinitely many are distinct. The
ordinary rational lower bound first excludes rationality. The standard
one-place p-adic Roth theorem then gives transcendence. The latter is
an external theorem: Ridout's bibliographic primary record was checked,
but its full proof and any associated Lean development were not rebuilt.
Related forward 2-adic Sturmian work is credited separately.

[FIXED_DENOMINATOR_MECHANICAL_BLOCKS](../../research/astra-global-pursuit-20261128/dynamics/FIXED_DENOMINATOR_MECHANICAL_BLOCKS.md)
extends a signed finite-block bound to every mechanical intercept. For
fixed odd denominator `D`, a signed numerator matching `N` critical
raw parities either has `N <= C(1+log D)^(143/10)` or satisfies
`|p|+DN >= c 2^(N/2)`. Distinct repeated-block states have the needed
binary separation. Equal states give an actual cycle with an observed
full square; balance makes its reduced denominator exactly
`|2^d-3^k|`, for either sign. That denominator divides `D`, so the
imported two-logarithm estimate forces `d=O(1+log D)`. Frequency
discrepancy bounds the observed periodic suffix. Reversing the gaps
transfers this to exponential ternary-cylinder separation at arbitrary
intercepts and a fixed initial clock shift.

The coordinator read Weaver84's primary Sections 8–9, including the
rotation gcd argument and its explicitly imported logarithmic bound.
Its positive-integer source exponent is prior work and is credited.
The new signed denominator-only alternative is not an unrestricted
irrationality measure, and no mechanical-word frequency on a general
escaping orbit is asserted.

## Evidence and remaining target

The exact controls passed under normal and optimized Python:

| Control | Independently replayed finite scope |
| --- | --- |
| Positive Wiener parity flux | 320 ordinary weighted paths and 48 truncated comparison laws |
| Critical record rows | 312 first-hit recurrences and 4,656 raw first-up anchor splits |
| Mechanical ternary height | 17,762 exact clock identities, 8 periodic congruences and 3,414 signed balanced-cycle phases |

These checks test finite algebra, endpoints, signs and clock labels.
They do not verify the all-scale analytic inputs. Source hashes and
the exact replay scope are in [CHECKPOINT_16_EVIDENCE.json](CHECKPOINT_16_EVIDENCE.json).
The earlier sixteen displayed locally compiled Lean roots retain their
recorded scopes; no new analytic Lean compilation is claimed here.

The pass continues on the actual finite escape rays, the positive
analytic boundary equation, and possible ordinary constraints beyond
the mechanical family. Escape and nonstandard positive cycles are
still unresolved.
