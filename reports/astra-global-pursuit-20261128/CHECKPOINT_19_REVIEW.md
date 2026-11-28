# Checkpoint 19 — final mathematical review of the nine-hour pass

## Scope and outcome

The requested research interval is 28 November 2026, 12:31:15–21:31:15 UTC.
This checkpoint preserves the last results of that interval. There is **no complete
proof of Collatz**. The notes below are written mathematical arguments reconstructed
by the coordinator from their stated earlier and external inputs. Independent
agent reviews are identified individually. Finite replay and formal compilation
are different verification levels and are not substituted for analytic proof.

## Translated packing, pulse energy, and resonance growth

Sources: arithmetic/TERNARY_PULSE_ENERGY_BAND.md and
arithmetic/UNBOUNDED_MELLIN_RESONANCE_VALUES.md.

The translated interval bound is on one genuinely simple ordinary forward
path. For an interval of length L, expose floor(log_2 L) raw steps. At each
fixed low odd count, distinct path images remain distinct and occupy a translated
interval of length bounded by the homogeneous image length plus the affine
intercept range. Summing these lengths and counting the high-odd-count binary
cylinders gives O(L^eta), eta=H_2(3/5)<1. Translation of the interval does not
change this argument. The corresponding density-weighted bound follows by
averaging finite physical paths.

After the fixed angular rotation, native positive pulses occupy ternary cells
[(4n+1)3^-j,(4n+2)3^-j). Their descendants inside any one ternary cell at relative
depth l number O(3^(eta l)). Summation gives a Carleson packing bound. Stopping
on the r-th occupied cell along a chain, for a sufficiently large fixed r,
halves the remaining measure; iteration controls every finite moment of
the occupation multiplicity and an exponential moment. Late pulse heights
lie between one and two. The tail mass delta_t therefore satisfies
integral P_t^p comparable to delta_t, for each fixed finite p.

The single-pulse translation bound is C min(u,1/n). Packing and interpolation
give a uniform Fourier tail bound O(K^-gamma) for any gamma<1-eta. Each
individual low Fourier coefficient has magnitude at most delta_t. Combining
these facts leaves a forced energy band
c/delta_t < |k| <= delta_t^-B for any B>1/(1-eta), with total energy bounded
below by a constant times delta_t. No upper bound eliminates this band.

The subsequent resonance argument uses an additional ordinary arithmetic
input. For any fixed tower (A 3^j+b)/4, its membership in one nonperiodic
forward ray has zero upper Banach density. Indeed, two members separated
by a fixed even exponent difference form the canonical pair
(u,3^h u+c). Primary Paper 124, scalar inputs (3)–(5), was read directly:
its counted fusion gives genuine equal-time equality for positive lifts.
Two distinct states on the same nonperiodic ray cannot have that equality.
The order of 3 modulo powers of 2 transports this almost-sure fusion to
uniformly long exponent intervals. Pairwise negligible overlaps of finitely
many even translates give the zero-density conclusion.

At an actual left pulse endpoint, no right pulse endpoint coincides, by
parity of the integer numerators. Its two adjacent fine ternary cells
therefore retain a positive ancestor mean jump. Any bounded-depth descendant
pollution belongs to finitely many of the excluded exponent towers. Deeper
descendants have geometrically small mean by the translated packing bound.
Arbitrarily many chosen endpoints consequently exhibit a uniform mean jump
at arbitrarily large common resolutions.

If the running mean square of the resonant numerators B_t(1+2 pi i k/log 3)
were bounded, dyadic Fourier summation would give
||P_t(.+u)-P_t||_2^2=O_t(|u|). Integrating over a separation window of length
O(r), and making the smooth change from angle to significand, gives an
O_t(r^2) double-integral bound. Each of the arbitrarily many disjoint
adjacent-cell pairs contributes at least a fixed multiple of r^2, a
contradiction. Thus the running mean square is unbounded at every starting
date of a hypothetical escape. This does not contradict the known
frequency-dependent Mellin bounds.

The coordinator reconstructed both proofs. Dynamics and wild independently
audited the resonance proof, including the formal count gap, physical
equal-time interpretation, coordinate change, and mean-square extension.
The final quantitative tower-avoidance addendum uses Paper 124's stated
pair rate and a finite-translate Bonferroni bound; it is auxiliary.

## Actual inverse-ray information and occupation

Sources: dynamics/ORDINARY_RAY_INFORMATION.md,
dynamics/ORDINARY_HARMONIC_OCCUPATION.md, and
dynamics/NEAR_LINEAR_ORDINARY_HARMONIC_SPIKES.md.

For the canonical inverse law from a fixed positive unit a, the cylinder
identity is P_a[w_j]=3^j 2^-S_j h(X_j)/h(a). The new pathwise estimate
log h(X_j)=O(log j) turns this into an information identity with logarithmic
error. The information rate is D=log(4/3), and the earlier clock functional
limit transfers to the information process.

The upper estimate uses the actual real-mark measure, its critical
Hausdorff gauge, and a countable localization to pieces with controlled
interval mass. Conditional probability of the localized piece tends to
one along its rays. Polynomial real-suffix bounds put a positive fraction
of a cylinder inside an interval of length A_j times a polynomial in j;
the gauge then bounds h(X_j) polynomially. Conditional suffix tails,
with logarithmic lookahead and separated martingale classes, improve
this to h(X_j)<=K sqrt(j)(log j)^3 outside a set of arbitrarily small
upper density, with K depending on that density tolerance and the ray.

The occupation estimate is
N log N << sum_{j<=N} h(X_j) <<_{a,omega,epsilon} N^(3/2+epsilon).
For the lower bound, finite-level inverse weights have a linear mean
under the iid ternary law, using the collision-energy result of
Weaver 146/v1. The actual-shell comparison transfers bounded-difference
concentration for logarithmic windows; its errors are summable over
geometric shells. For the upper bound, two interlaced last-exit grids
cover all logarithmic suffix windows. Their iid expectations are
O(log j). Markov bounds, localization, and the critical real gauge give
the stated cumulative upper. The primary source's linear collision-energy
statement and its cited lower-input scope were checked directly.

A stronger moving-threshold lower count follows without assuming a
stationary tail approximation at a moving threshold. Under fair geometric
gaps, the gain walk has negative drift; its strict descending excursions
are iid with exponentially decaying lengths. Tilting a finite word by its
gain gives the probability law q(e)=3*4^-e, of positive log-gain drift.
Positive survival probability under this tilt and bounded upward overshoot
give an excursion-maximum tail bounded below by c/u.

A deterministic chunk of length L contains cL complete iid excursions
except with exponentially small probability. Their maxima exceed u on
at least cL/u starts except with probability exp(-c'L/u). No independence
between each excursion's maximum and duration is assumed. Union over
dyadic u up to cL/log log L is summable on geometric shells. The true
ordinary shell transfer therefore gives, almost surely, simultaneously
for all large N and 1<=t<=cN/log log N,
#{j<N:h(X_j)>t} >= c' N/t.
All constants can be absolute, with a root- and ray-dependent onset.
The result holds even upstream of the terminating root 5.

Arithmetic independently reconstructed the excursion argument and the
actual-shell transfer. The coordinator reconstructed the information,
occupation, and spike proofs. The final short-contraction observation
uses the same excursion-duration exponential bound and the exact positive
affine identity. The optional fixed-threshold coefficient is explicitly
an external stationary-tail/lower-semicontinuous-representative deduction;
it is not a uniform moving-threshold asymptotic.

Continuing forward along a hypothetical escape has instead a quadratic
lower cumulative harmonic profile. These are different orientations and
probability laws. No contradiction between them is asserted.

## Two-ended exact ordinary rows

Source: dynamics/TWO_ENDED_EXACT_ROW_COUPLING.md.

At a fixed nonperiodic positive unit, retain a macroscopic canonical inverse
prefix of length alpha N and a sufficiently small macroscopic forward
source prefix of length delta N in one exact central clock row. The joint
law is, in total variation, their independent canonical/iid product
weighted by the missing-middle geometric kernel
g_{N-k-d}(s-S_k-T_d)/g_N(s).

The real multi-trit cancellation retains the entire rootward history as
a future label, since N-d-t0>=k. Joint sum norm contracts under this
pushforward, so there is no multiplication by the number of history
labels. Source-word spacing pays the remaining polynomial multiplicities.
The macroscopic marked local law then applies uniformly to the history
test selected by each retained source word.

The larger-range counterstatement is equally necessary: the actual row
has at most exp(DN+o(N)) distinct pairs, whereas typical atoms under the
bounded proposed tilt cost exp(-D alpha N-delta N log 4+o(N)).
Consequently total variation tends to one whenever
delta>(1-alpha)D/log 4, assuming alpha+delta<1.
The intermediate range is not resolved. The coordinator and wild both
reconstructed this argument.

## Critical repetition and actual record spacing

Source: wild/CRITICAL_RECORD_REPETITION.md.

Successive starts of a repeated length-L word with k repetitions share
(k-1)L parity bits. Ordinary integrality makes their nonzero difference
divisible by 2^((k-1)L). For bounded positive prototype log gain delta,
the corrected height p therefore bounds k by
1+(log p+delta)/(L log 2). Telescoping log log p proves that any escape
must have divergent sum delta(1/L+1/log p) over its positive prototype
blocks. This excludes the stated summably sparse use of convergent
near-critical prototypes, but permits many different single-use words.

The affine intercept is positive and quantitatively useful between
homogeneous gain records: every odd step contributes at least 1/2 after
the remaining suffix, yielding y-x >= (A-1)x+q/2.
For physical record segments the same argument has the uniform positive
simple-path comparison factor. Negative homogeneous-gain physical
record intervals have only finite total logarithmic width.

The cited two-logarithm estimate gives absolute record spacing
>>x^(10/143). At the continued-fraction-denominator height octaves
x comparable to b^2, best approximation gives >>sqrt(x).
Combining total simple-path clock O(Y^sigma), sigma<1, and the bounded
positive log-gain budget bounds the number of positive record segments
in [Y,2Y] by O(Y^((133/143)sigma)); adapted scales give O(Y^(sigma/2)).
All these bounds still permit escape with shrinking relative records.
The coordinator reconstructed the argument and its quantifiers.

The short companion MEAN_MINIMUM_GAP.md uses the cited ordinary minimum
law and actual first-landing floor. An escaping component supplies
successive suffix minima in every multiplicative interval [M,3M/2],
each with atom at least c/M, forcing infinite excess mean. Each extra
cycle contributes at least an absolute positive constant to that mean.
A strict constant upper on the excess mean would therefore prove the
full conjecture. No such upper is obtained here.

## Verification and limits

The two updated finite controls were replayed independently in normal
and optimized Python. They checked 980 translated image-window bounds,
1,341 native cells, 433 proper-overlap terms in ten exact second moments,
22,518 distinct-state repetition interfaces, 2,041 repeated words, and
23,774 distinct-date homogeneous record pairs. These finite checks
verify the indicated identities and finite cases, not the analytic
limits or the conjecture.

This checkpoint adds no local Lean compilation. Sixteen displayed roots
were compiled locally earlier in this pass, with their receipts in the
earlier checkpoints. External formalization claims remain outside-reported
and were not rebuilt. The complete forward characteristic irrationality
exponent equality remains credited to De Jesus, as corrected at checkpoint 18.

The full-conjecture target still requires both exclusion of unbounded
positive trajectories and exclusion of nonstandard positive cycles.
None of the new necessary conditions supplies either missing universal
upper bound. The final assessment records the most consequential
consumers and the failed uniformity assumptions.

## Closing addenda and completion

The final physical-drawdown additions were reconstructed by the
coordinator. The supremum over all future outward dates, maximized
over the first N starts, lies between cN/log log N and
O_{a,omega,epsilon}(N(log N)^(1+epsilon)). At each time octave [N,2N),
the count of drawdowns exceeding u is comparable to N/u uniformly
through cN/(log N log log N). The earlier absolute logarithmic
suffix cutoff reduces the upper to finite windows. Two interlaced
actual-shell grids contain those windows. A martingale maximum
bound gives the iid 1/u upper, with a separated-window Chernoff
bound for the count. Simple-path reciprocal packing bounds the
conversion from word gain to actual height ratio. These are actual
fixed-root path-law results, with no estimate on the best of all
branches from a moving endpoint.

The backward-even-ray calibration is valid: powers of two have the
required translated packing and tower avoidance, and their positive
pulse density exhibits the same roughness. A closing upper must
therefore use the genuine forward boundary, not just the undirected
set of orbit sites and positive pulse weights.

The minimum-law floor is uniform at a common physical source scale X.
Distinct suffix-minimum cells can therefore be summed before taking
any natural-density limit. Escape forces the empirical excess mean
on (X/4,X] to grow at least logarithmically for every large X; every
extra cycle has an absolute positive empirical cost. This does not
exchange an unbounded observable with a limit. The coordinator read
the primary first-landing statement (40), its physical source and
periodic-target conditions, and the source's minimum-law scope.

The first coordinator clock read after the research deadline was
2026-11-28 21:31:45 UTC. The nine-hour research interval was completed;
subsequent work consolidated the final reviews and published this checkpoint.
