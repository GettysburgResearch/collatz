# Nine-hour Collatz pass — final assessment

## Outcome

This research pass began at **12:31:15 UTC on 28 November 2026** and was
continued through **21:31:15 UTC**, nine hours later. The
coordinator worked with three GPT-6.2 Astra agents at ultra reasoning
effort, repeatedly redirecting and restarting research turns across the
interval. Mathematical work, exact controls, source checks, corrections,
and independent reviews were preserved in successive checkpoints on the
dedicated research branch and draft PR 222.

The first closing clock check was 21:31:45 UTC. Final consolidation
and publication followed the completed research interval.

**No complete resolution of the Collatz conjecture was obtained.**
The pass does not establish that every positive integer reaches one,
nor does it construct a counterexample. It develops source-qualified
written results, some finite formally checked components, and explicit
tests of the uniform estimates a complete proof would need.

The chronological evidence is in CHECKPOINT_01_REVIEW.md through
CHECKPOINT_19_REVIEW.md and their receipts. The research index links the
full source notes. This assessment emphasizes the load-bearing changes
and their exact limitations.

## 1. A fixed barrier now detects every hypothetical escaping component

The strongest global reduction in the pass is the exact ordinary
first-upward row formula at any one prescribed homogeneous barrier H>1.
After the stated normalization, its global limsup equals

    (1-p_H) sqrt(log(4/3)/pi) sup_C H_C,

where C ranges over escaping ordinary components and H_C is its positive
component charge. In particular, proving vanishing at H=2 alone would
exclude all unbounded positive trajectories. It is not necessary to
establish the vanishing separately at every barrier.

The proof retains the actual integer source, the precise clock,
the last record-interval gate, and the initial survival factor.
The entire union of periodic basins contributes only a lower order
quantity at this scale, even if there were infinitely many cycles.
It also proves that critically heavy rows occur only on records of
finitely many actual escaping seeds at any fixed positive threshold.
Thus the remaining upper is already a statement about finitely many
specific ordinary rays, rather than arbitrary moving targets.

What remains: this pass does not prove the critical upper is zero.
Typical-source, finite-root, and Haar bounds do not imply it at these
selected ordinary records. Excluding escape through this formula would
also leave the separate nonstandard-cycle question.

Sources: wild/CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md,
wild/SHARP_ESCAPING_RECORD_ROWS.md,
wild/EXACT_FIRST_UP_RECORD_ROWS.md, checkpoint 16 and 17 reviews.

## 2. Escape has a positive analytic representation with forced roughness

A hypothetical escape is equivalent, at the stated ordinary scope, to
a nonzero nonnegative summable adjoint weight satisfying the explicit
Wiener parity identity. The pass derives an exact positive cubic forcing,
with the real initial-source term retained, and a centered Mellin
identity. These retain actual integer dynamics; they are not conclusions
from a random parity model.

On an escaping forward ray the centered intervals give a positive
wrapped measure of exactly the stated mass. Its tail is integrable and
has every fixed finite moment, yet is essentially unbounded on every
open angular interval. Translated ordinary path packing makes the
native ternary cells a Carleson family and localizes a definite amount
of Fourier energy in a moving band.

The final new step uses actual synchronous fusion on integer exponent
towers to isolate infinitely many pulse-endpoint jumps. It proves
that the running mean square of the resonant Mellin numerators is
unbounded at every starting date of an escape.

The explicit backward even ray 1,2,4,... calibrates this conclusion:
its corresponding positive pulse density has the same roughness,
although all its sites reach one. A contradicting upper must use
the genuine forward boundary and transport.

What remains: no independently justified bound contradicts this
necessary roughness. A fractional physical moment permits frequency
growth. The identities do not by themselves continue the original
Mellin transforms beyond their convergence domains. In particular,
formal resonance denominators cannot be treated as poles of a
separately continued transform without supplying that continuation.

Sources: arithmetic/POSITIVE_WIENER_PARITY_FLUX.md,
arithmetic/POSITIVE_CUBIC_AND_MELLIN_FLUX.md,
arithmetic/TERNARY_PULSE_ENERGY_BAND.md,
arithmetic/UNBOUNDED_MELLIN_RESONANCE_VALUES.md.

## 3. Exact ordinary inverse laws have strong limits and sharp scope limits

The pass develops functional clock laws for a fixed positive root,
exact central-clock Brownian bridges, and a uniform marked comparison
retaining a macroscopic history. A hypothetical moving escape spine
can also be retained explicitly as a deterministic trunk.

The final two-ended theorem combines a macroscopic canonical inverse
history with a sufficiently small macroscopic iid source word, coupled
by the missing-middle geometric kernel. It includes arbitrary joint
tests of both complete words. A counting argument also proves the
comparison must fail in total variation once the two words demand
more information than the actual integer row can contain.

The inverse harmonic profile has logarithmic error in its cylinder
information formula. Its cumulative occupation lies between
N log N and N^(3/2+epsilon) along typical fixed-root inverse rays.
It nevertheless exhibits nearly linear spikes: for all large N,
uniformly to thresholds cN/log log N, at least c'N/t of the first N
states have harmonic weight exceeding t. This holds even in the
terminating inverse tree of five.

The realized largest physical decrease on one such inverse ray has
exact power one in the number N of starting dates: it lies between
cN/log log N and O(N(log N)^(1+epsilon)). The final note also gives
a two-sided N/u count of those decreases through the smaller
uniform threshold cN/(log N log log N).

This last calibration matters. Large isolated harmonic values,
long unusually biased inverse blocks, and nearly linear maxima
are not evidence of an escaping forward orbit. Continuing forward
along a fixed escape and sampling a typical inverse ray from a fixed
root are different operations. The pass preserves that distinction.

Sources: dynamics/ORDINARY_EXACT_CLOCK_BRIDGES.md,
dynamics/MOVING_EXACT_CLOCK_BRIDGES.md,
dynamics/TWO_ENDED_EXACT_ROW_COUPLING.md,
dynamics/ORDINARY_RAY_INFORMATION.md,
dynamics/ORDINARY_HARMONIC_OCCUPATION.md,
dynamics/NEAR_LINEAR_ORDINARY_HARMONIC_SPIKES.md.

## 4. Critical deterministic schedules face arithmetic constraints

Critical mechanical addresses have exact rational approximation
descriptions, exponential signed ordinary completion height, and
fixed-denominator restrictions with the stated Diophantine inputs.
The backward ternary characteristic has the displayed irrationality
exponent and a classification of exceptionally close rationals.

For arbitrary escaping schedules, repeated near-critical words obey
an actual integer divisibility budget. Positive record segments also
accumulate an affine contribution proportional to their odd count.
This gives power lower spacing for high record states, stronger
spacing at continued-fraction scales, and a power bound for the
number of positive record segments in a height octave.

What remains: an arbitrary escape can use infinitely many different
critical words. Neither bounded-denominator mechanical exclusion nor
the repeated-word budget excludes that case. The record spacings are
absolute; they are compatible with relative record ratios tending
to one.

Priority correction: checking the primary De Jesus PDF showed that
its stated upper simplifies to the same bound as its lower.
The entire forward characteristic irrationality-exponent equality
was therefore already implied by that work. Checkpoint 18 corrects
the attribution explicitly. The new notes do not claim that forward
equality as original.

Sources: dynamics/MECHANICAL_TERNARY_HEIGHT.md,
dynamics/FIXED_DENOMINATOR_MECHANICAL_BLOCKS.md,
dynamics/EXACT_MECHANICAL_APPROXIMATION_EXPONENTS.md,
wild/CRITICAL_RECORD_REPETITION.md.

## 5. Consumers that would settle both escape and extra cycles

The common clipped-ladder estimate recorded earlier in the pass has
an explicit sufficient lower threshold of 1.41 for the full
conjecture. Its Haar average exceeds that threshold, but the required
estimate is at the actual selected ordinary source. Substituting the
Haar average at that source is precisely the unproved step.

The minimum-law observation in the final checkpoint gives a separate
fixed-margin criterion. Every escaping component forces an infinite
excess first moment of the natural orbit-minimum law, and every
extra cycle contributes at least an absolute positive amount.
A sufficiently small constant upper on that excess moment would
therefore imply full Collatz. The known tail estimates do not give
that first-moment upper.

The same first-landing floor gives a finite-source version: escape
forces logarithmic growth of the excess-minimum mean in every
sufficiently large source octave. This avoids an interchange of an
unbounded moment with a limiting source distribution.

These are useful consumers because they specify exactly what an
independent argument must establish. They are not treated as progress
on their own hypotheses.

## Verification record

Sixteen displayed Lean roots were compiled locally earlier in the
pass using Lean 4.34.1, with the exact source and command receipts
recorded in the corresponding checkpoints. These concern finite
integer identities, actual native centered-return calculations, and
explicit refutations of an imported false bounded-clock axiom.
They do not formalize the full analytic research or Collatz.

Outside Lean claims, including the cited Sturmian formalization,
were reported by their authors and **were not rebuilt here**.
Separate audits of external proof proposals identified the exact
assumptions that fail or remain uninterpreted. The pass neither
accepts a theorem because of a repository label nor rejects an
outside formal claim merely because its build was not repeated.

Exact Python controls were run normally and with optimization where
recorded, so their checks do not silently disappear with assertions.
The final controls cover translated intervals, native pulse tilings,
proper overlap moments, repeated parity words, and record-affine
accumulation. Analytic results were reviewed as written proofs from
explicit inputs; they are not labelled as machine-verified.

Repository integrity validation checks the archive and links. It
does not certify the mathematical arguments. Each checkpoint keeps
that distinction visible.

## Where a further serious attack should concentrate

The fixed-H critical row upper is the most direct remaining escape
consumer established here. Any proposed proof should retain one
actual forward source through all deadlines and confront its
record-selected target, rather than replace it by an average.

The analytic alternative is to derive a genuine frequency or
regularity upper from the positive ordinary adjoint that contradicts
the forced resonance growth. Such an upper must pay for nested
ancestor cells; descendant Carleson control alone does not do so.

A full proof also needs a cycle consumer. The common ladder margin
or minimum-law first-moment gap would handle both possibilities if
their missing ordinary estimates could be established.

These directions are priorities rather than restrictions on future
research. New mechanisms should be tested against the positive
terminating-root calibrations and the explicit information limits
before being promoted to global uniform statements.
