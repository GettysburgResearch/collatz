# Ordinary integer descent

**Open.** For positive integers use the shortcut map that halves an even x and sends an odd x to (3x+1)/2. The global question is whether every orbit reaches 1. Any argument for convergence must cover both simple infinite paths and nontrivial cycles.

[Arithmetic dependence along one path](path/RANK.md) studies how many block constants can be eliminated in one calculation. The bound uses the full time between the outer cuts, even when selected intervals touch. [Path.lean](path/Path.lean) checks the finite coefficient argument. The Subspace Theorem and the determinant estimates are outside Lean.

This exploratory branch starts at main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. The written results are proposed for review. Each note specifies its dependencies and the scope of formal checks.

[Novelty in a parity prefix](path/NOVELTY.md) counts the union of all long factors that occurred before, allowing overlaps and copying from a small period. The proportion bound requires the stated growth conditions.

[Isolation of one affine branch](noether/ISOLATION.md) gives a deterministic merging argument, then uses an external separation theorem to deduce conditional rank statements for a hypothetical nonconstant coloring.

[An arithmetic derivative on one component](path/DIFF.md) treats a single integer-valued product rule compatible with every odd equation of that component. [Lean proves the rigidity theorem](path/Derivative.lean) with no bound on the prime values. The two extensions beyond the component are separate written arguments.

[Endpoint distributions](riemann/TERMINAL_SHIFTS.md) compare the joint odd count and landing point at two slightly different times. A proposed formula recovers the full exceptional density from the asymptotic total variation for a specific shift. The proof of vanishing total variation is missing.

[Minima before first arrival](kepler/Marked.lean) and [an explicit translated interval bound](kepler/Uniform.lean) concern the first visit to a forward set on which the map is injective.

[Joint parity without joint sampling](path/KAKEYA.md) classifies stationary laws on binary affine lines in all finite dimensions. The written argument uses a prime-power Kakeya theorem. Its ordinary-integer consequences use earlier pair and first-passage estimates.

[Distribution of first landings](kepler/LANDING.md) derives a proposed limiting density and entropy deficit. The moment estimates for the limit and for actual finite landing laws have different ranges. The argument uses an external joint mixing bound and a previous proposed finite-time estimate.

[Histories before first entry](kepler/LABELS.md) treats an arbitrary simultaneous choice of a forward ray in each escaping component and all cycles. [Killed.lean](kepler/Killed.lean) supplies finite bounds for the stopped density.

[An obstruction to descent ranks](pump/README.md) uses growing ordinary segments. It allows a fixed loss on each halving step.

[Avoiding 1 modulo 8](pump/ONE.md) proposes an unconditional obstruction for the arctic proof method under property (R1), including both orientations and rule removal. This addresses a restriction in Wren’s paper 40.

[Strict record times](riemann/RECORD_CONES.md) partition any failures into disjoint incoming sets. The last-record equivalence and uniqueness compile in Lean. The uniform local and relative cancellation estimates are written arguments.

[The inverse information law](kepler/INFORMATION.md) uses fast first passages to bound right exponential moments.

## Replay

Use Lean 4.36.0 with compiled [Mathlib v4.36.0](https://github.com/leanprover-community/mathlib4/tree/v4.36.0). Run these commands from this directory. The first script uses a fresh output directory for each group, makes warnings fatal and inspects the printed axiom lists. Only the displayed formal theorems are covered. The remaining scripts exercise finite examples.

```sh
python -B replay.py --mathlib /absolute/path/to/mathlib4
python -B noether/check_isolation.py
python -B noether/check_runs.py
python -B riemann/check_terminal_shifts.py
python -B riemann/check_record_cones.py
python -B riemann/check_bridge_trace.py
```

[Translations of isolated branches](noether/ISOLATION.md#4-independence-over-the-rational-function-field) extend the conditional rank calculation to rational-function coefficients, via signed intercepts.

[Ternary harmonic functions](kepler/HARMONIC.md) proposes a sharp threshold for signed fixed functions. The proof includes a supercritical moment bound, with the endpoint uniqueness and positive-measure conclusions relying on the separate inputs listed there.

[Ordered heights and finite cuts](noether/GRADED.md) studies an arbitrary union of hypothetical escaping components. [A grammar lower bound](noether/GRADE_GRAMMAR.md) gives exponential growth in the inverse depth, including at ordinary fixed targets.

[Adding log height to the transfer](kepler/FRONT.md) gives an invariant measure with unequal left and right limits. This example is off the positive integer diagonal.

[The two-branch map](dimer/SEARCH.md) treats avoidance of 5 and 7 modulo 8. Lean checks the relation to shortcut trajectories. An independent C and Python computation gives termination for this restricted map through all positive inputs below 2^180.

[Pointwise ternary limits](riemann/TERNARY_TRACE.md) and [their dimension spectrum](riemann/TRIT_SPECTRUM.md) concern every ternary point, including exceptional ones. The inputs on the strict kernel and the scope of the finite formal checks are stated separately.

[Cycle lengths for the two-branch map](dimer/LENGTHS.md) charges reciprocal weights to distinct endpoints and uses several low circuit starts. The proposed proof derives at least 2543 circuits and more than 6.16 × 10³⁵ odd steps from the search input.

[The ternary spectrum](kepler/SPECTRUM.md) studies eigenvectors in Haar spaces. [The collision limit](kepler/COLLISION.md) proposes an answer to the increment question in Weaver’s paper 146 using two residual addresses on each cylinder.

[Exponential cost of late merging](path/LATE.md) uses one biased parity driver in the positive-drift regime, with a second arm on the same affine chart. The exact terminal equality and the exclusion of early agreement are essential.

[Stationary parity with a biased driver](path/BIASED.md) replaces the uniform driving bits by a Bernoulli law. Under the stated entropy inequality, including bias 3/4, it proposes a classification for any finite number of arms. The two-coordinate statement allows every nondegenerate bias.

[Distinct terminal gaps](kepler/TRANSVERSE.md) uses the exponential late-merge estimate to obtain an integrability gain for collision terms. [The finite-depth tail](kepler/CUTOFF.md) derives a Gaussian transition under the stated analytic inputs.

[Local minima on unrestricted cycles](climbs/SCALES.md) proposes a lower bound of order log S times log log S for the number of local minima in a positive cycle of least shortcut period S. The same method treats all climbs, with variable short periods allowed in place of constant runs.

[Harmonic profiles at ordinary integers](riemann/HARMONIC_PROFILE.md) identifies which trit cylinders would carry extra mass from escaping paths. The explicit finite tests remain compatible with positive extra mass.

[Strict multiplier records](kepler/LADDER.md) gives an exact ordinary atomic criterion for escape and a spectral radius formula on ternary Haar spaces. The two types of support require separate arguments.

[Sampling a surviving multiplier word](path/BALLOT.md) and [its ordinary neighbors](path/CLUSTERS.md) give a proposed local law at the critical bias. Except on a quantified small fraction, all nearby survivors have coalesced at the same count by an early date. The limit also classifies all surviving rational affine relatives almost surely. Section 3 treats critical late merging.

[Whole smaller-orbit avoidance](avoidance/AVOIDANCE.md) proposes the matching lower bound asked for in Weaver's paper 176 §5.5. It gives both the reciprocal-square mass still outside every smaller orbit and the mass entering at a specified time. The argument combines [two intervals for conditional Fourier decay](avoidance/EXCHANGE.md) with [localization of full-depth inverse tests](avoidance/VETO.md). It uses external analytic results, including the complete-clock estimate of paper 91, and is outside Lean.

[The trit likelihood ratio](riemann/BRIDGE_TRACE.md) characterizes escape along an ordinary odd orbit and has a bounded fractional moment for the finite multiplier-survivor law. [Positive-height lifts](riemann/POSITIVE_LIFT.md) realize the bounded-ratio words in two coordinates, without requiring a common ordinary integer.

[Binary changes on high odd trajectories](noether/RUNS.md) extends a digit estimate of Liu to arbitrary odd multipliers in low windows and transfers it to every segment of H odd states with at least H bits each.

[An almost quadratic digit bound](noether/DENSE.md) proposes a stronger exponent for the binary changes of powers of three and for high segments of odd Collatz paths. It uses a qualitative Subspace Theorem on the earlier rows of a run, with no effective constant claimed.

[The phase of whole-orbit avoidance](avoidance/PHASE.md) proposes the leading term, including a nonconstant periodic factor and an exact first-entry analogue. It uses a [two-ended limit](avoidance/BOUNDARY.md) and a [local description of competing orbits](avoidance/LOCAL.md).

[Adversarial orbit budgets](riemann/BUDGET.md) gives a proposed sharp exponential cost of adding extra forward orbits above the natural survivor count. The proof uses an [initial segment with a lower odd frequency](riemann/PRELUDE.md) and a trit entropy estimate.

[Relative counts at proportional delay](proportional/SOURCE.md) treats the fixed-ratio question in Weaver and Wren’s paper 91. Given any desired polynomial relative error, it proposes a positive fraction c such that first-passage counts and the exchange record agree with the complete-period law through (1+c)k steps in any translated interval of length 2^k. It allows simultaneous progression conditions at both ends. The proof [charges overlapping runs](proportional/RUN_COST.md) and [sums over exponentially many frequencies](proportional/FREQUENCIES.md). It uses an ineffective Subspace Theorem.

[Proportional whole-orbit comparison](proportional/WHOLE.md) extends both AVOIDANCE and PHASE to s ≤ c k, including the upper bound needed to treat arbitrarily late returns. [Derivative jumps](kepler/CORNERS.md) shows that the phase function for survival has different one-sided derivatives on a countable dense set.

[A pointwise ternary eigenfunction](kepler/INTEGER_EIGEN.md) is positive on every positive integer. Its sharp lower envelope is determined by the supremum of the ordinary survival product divided by the starting integer.

[Binomial counts at proportional delay](proportional/COUNTS.md) uses the [forward](proportional/DRIFT.md) and [reverse](riemann/REVERSE.md) versions of the source argument to count each prescribed odd total of density bounded away from 0 and 1. [Transport.lean](proportional/Transport.lean) checks the arithmetic of the short descriptions and the exclusion of finite families of lines at sufficient scale.

[Deciding arrivals from a stationary value](kepler/REACH.md) proposes uniform reductions in both directions between reaching a fixed positive integer and computing either its arrival density or its stationary ternary trace. It gives analogous information for the survival mean.

[First meeting with a smaller orbit](meeting/MEETING.md) gives a proposed leading factor and positive lower order on every sufficiently late one-step atom for Weaver’s paper 178, including proportional excess time in finite samples. It uses [an affine tail estimate at the terminal trit](meeting/TERMINAL.md) and [exact offset comparisons for ties](meeting/TIES.md).

[Proportional orbit budgets](riemann/PROPORTIONAL_BUDGET.md) extends the adversarial estimate to the longer time window. It proposes a nonlinear rate for the logarithm of the minimal surviving mass, also for the first-entrance mass. A [Lean check](riemann/ProportionalBudget.lean) covers the competitor translation, residue condition, reverse seed congruence and branching inequality.

[Tracing the forward eigenfunction](kepler/EIGEN_TRACE.md) proposes convergence of trit cylinder averages at every positive integer, and gives a direct construction of unique maximizing words on a positive mass set.

[Block synchronization](synchronization/BLOCKS.md) proposes matching bounds for a growing family of D consecutive starts at every horizon. The median is of order (log D)². [Packing.lean](synchronization/Packing.lean) checks the finite packing and joint drift estimates. The [pair estimate](synchronization/PAIR.md) is included with attribution.

[Envelope.lean](kepler/Envelope.lean) checks the normalized predecessor maximum and the equivalence between its convergence to zero and absence of any injective positive trajectory.

[Binary patterns on ordinary trajectories](noether/PATTERNS.md) proposes a lower bound of (2^(-|w|) − o(1)) q log₂ q occurrences of each fixed word w over every simple odd trajectory of length q. The proof uses [inverse entropy on a punctured circle](noether/PUNCTURE.md), permitting infinite invariant measures.

[A hitting law for simultaneous fusion](synchronization/RANGE.md) gives a proposed relative asymptotic uniformly over all times, in terms of the range of odd counts at a single observation date. It includes [a uniform pair clock argument](synchronization/CLOCK.md) and [bounds on the range](synchronization/EXTREMES.md) using the Haar inverse-path threshold.

[Escape weights from the trit trace](riemann/FLUX.md) proposes a formula for all positive weights of escaping components, via successive differences of convex functionals. Vanishing of the limiting difference for one strictly convex test would rule out escape.

[The inverse entropy ceiling](trit/INVERSE.md) proposes the exact value Θ∞ = θ* ≈ 0.609089768 for the best inverse odd frequency at almost every ternary unit. Its main lemma is [stationary rigidity for adaptive carry processes](trit/STATIONARY.md). It uses a coupling with sparse interventions. [A complementary Fourier gap](kepler/FOURIER_GAP.md) uses the Subspace Theorem and is independent of that proof.

[Every prescribed inverse root](kepler/UNIVERSAL.md) proposes attainment of the exact entropy endpoint, with continuum many paths of each limiting frequency in [0, θ*]. It gives a stationary theorem for arbitrary compatible sparse lists of inverse blocks.

[Ergodic gap laws](trit/ERGODIC.md) proposes that the ternary entropy rate is the minimum of the gap entropy rate and log 3 for every stationary ergodic gap process of finite mean.

[Patterns in individual odd states](noether/INDIVIDUAL.md) proposes the full lower bound for each fixed word on all but o(q) states of every simple q-state odd path. [An entropy identity for variable numbers of triplings](noether/RETURN_ENTROPY.md) allows irregular sampling.

[Uncorrected traces](riemann/UNCORRECTED.md) recovers the positive densities of both kinds of components. [The logarithmic correction and trit phase](riemann/TRACE_PHASE.md) gives single criteria that test both failures. It does not establish their vanishing.
