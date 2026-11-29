# Nine-hour Collatz pass: results, verification and the remaining barriers

**Collatz remains unresolved.** This pass produced source-qualified written arguments, exact controls, independently reviewed reductions and finite Lean companions. It did not establish a complete proof or a counterexample.

Requested working interval: 29 November 2026, 08:54:25–17:54:25 UTC, corresponding to 10:54:25–19:54:25 Jerusalem. The coordinator worked with three GPT-6.2 Astra agents at ultra reasoning effort, repeatedly restarting completed research rounds, sharing the wider repository context, and redirecting the team toward promising common questions. Scientific additions were frozen in the final review period. The [completion receipt](../../reports/astra-open-horizon-20261129/FINAL_COMPLETION.json) records the actual final time and publication identity.

The full work is in [PR224](https://github.com/GettysburgResearch/collatz/pull/224). The [checkpoint index](README.md) records the whole pass, including unsuccessful closing attempts and priority corrections. For the latest proofs and their limits, start with the [checkpoint-22 independent coordinator review](../../reports/astra-open-horizon-20261129/CHECKPOINT_22_REVIEW.md), then the individual reports linked below.

## The strongest direct integer result

Let D₁(N) be the fewest insertions, deletions and substitutions required to turn the first N parity bits of the trajectory of x into the parity word of **any actual positive integer path ending at 1**, of any depth. The final theorem compares the native trajectory with the entire inverse tree, rather than a preselected schedule.

If x escapes, then at its record-height dates,

\[
 \liminf \frac{D_1(N)}{\sqrt N}\ge\frac1{\sqrt{2+\log_2 3}}.
\]

The same bound holds for the maximum prefix distance through date N over all large N. If the orbit instead eventually enters a nonstandard positive cycle with raw period P, odd count k and minimum h, its distance is at least

\[
 \frac{\log N}{\log(P\log2/(k\log3))}-O(1),
 \qquad \frac1{\log(P\log2/(k\log3))}\ge3h\log3.
\]

The argument uses real ordinary heights, integer divisibility of differences on matching runs, a backwards comparison cap, and the cited translated-interval compression theorem. It allows arbitrary edit alignments and repetition on the comparison arm. The threshold below uses no assumed finite verification range:

\[
 \text{Collatz convergence for every positive integer}
 \iff
 \forall x>0,\quad\limsup_{N\to\infty}\frac{D_1(N)}{\log N}<3\log3.
\]

The finite quantity D₁(N) is computable: the empty comparison word gives D₁(N)≤N, so a minimizing comparison has depth at most 2N, and the ordinary inverse tree through that depth is finite. The substantive missing half is a **covering upper bound** by actual paths to 1. The pass established lower bounds forced by a counterexample and a precise sufficient upper bound, but did not establish that upper bound. This is the most concrete new direction for a full-resolution attempt. [Full proof](explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) · [B's closing assessment](../../reports/astra-open-horizon-20261129/explorer_b/FINAL_RESEARCH_HANDOFF.md).

## The physical endpoint and a way to distinguish ordinary positive sources

Assuming an escaping positive component and using its previously established corrected height, this pass constructed critical temperature laws and derived their exact native transport equations. The final round controls the limit as the source exponent p decreases to one. In any such critical law, the mass of bounded defect d≤B is O_B(p−1); the full profinite source approaches Haar while the defect goes to infinity. A disjoint inverse-shell lower bound supplies the physical extinction estimate. The first-power Haar uniqueness mechanism was already in PR193 and PR215 and is explicitly credited. [Thermal endpoint](explorer_c/FIRST_POWER_THERMAL_HAAR_ENDPOINT.md) · [Pressure and actual spine speed](explorer_c/THERMAL_PRESSURE_AND_SPINE_SPEED.md).

This endpoint does not contradict the singular binary support at each fixed p>1. The observation horizon is of order 1/(p−1). For 1<p≤3/2, every branch-dominated law separates from fair bits above that horizon. An explicit continuous Riesz family attains the order: with ε=p−1 and εh→t, its common mass with fair bits tends to

\[
 \exp[-t\log(2/\sqrt3)].
\]

The result also retains all odd-adic source coordinates. The real negative-integer basin of −1 supplies a separate finite-defect control, attaining the linear O(ε) rate. These examples satisfy the stated native equations and demonstrate why those equations and endpoint continuity alone do not exclude escape. [Full controls and universal converse](explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md).

There is a positive-integer discriminator. The ordinary atomic height law π_p(n) proportional to H(n)^(−p) is a different sampling law from the critical-temperature ensemble. At h~t/ε bits, a set of small positive representatives separates π_p from the explicit Riesz family by at least

\[
 (\sqrt3/2)^t-2^{-t}>0.
\]

At larger windows, its overlap with fair bits decays at logarithmic rate −log2 per εh, while the Riesz rate is −log(2/√3). This retains genuine positive integer information at precisely the scale where fixed-conductor Haar limits lose it. It separates the specified pair of families; it does not rule out every nonordinary comparison or every possible critical law. [Positive atomic horizon](explorer_c/POSITIVE_ATOMIC_RECIPROCAL_HORIZON.md) · [C's final index](../../reports/astra-open-horizon-20261129/explorer_c/FINAL_HANDOFF.md).

## Other substantial directions pursued to their present boundary

| Direction | Result of the pass | What remains necessary for resolution |
|---|---|---|
| Full cycle-relation divisibility | For uniform interior exact grades and D≤exp(Cn), (D,6)=1, the complete gcd of the numerator with D follows the uniform-integer gcd law with stretched-exponential absolute error. Growing conductors have relative pointwise mixing. At k=⌊n log₃2⌋, most prime conductors mix at each fixed exponential rate strictly below the entropy threshold in total variation, and below half that threshold pointwise. | The denominator-one event is much smaller than the available absolute error. Exceptional relation factors need deterministic treatment. |
| Rational periodic shadows | Small-denominator words are separated under Hamming distance; native prefixes have growing denominator lower bounds. The final edit theorem extends the comparison to arbitrary signed periods and actual inverse trees. | No construction forces a forbidden close second low-denominator word, or supplies the required ordinary covering upper bound. |
| Actual inverse rays and primes | Using the external RH input (Dirichlet-GRH for prime progressions), primes recur almost surely on a genuine inverse ray at a fixed odd unit. A separate RH-free sieve bounds all visit probabilities and forces increasing gaps. Nested returns remove fresh primes on the same ray. | An inverse-ray sampling theorem does not control the distinguished forward trunk of an arbitrary source. |
| Restricted arithmetic families | Rough sources with at most three prime factors, and exact semiprime sources, occur in every hypothetical positive-density component. With the pinned external RH result, an increasingly near-equal prime-product family is sufficient for convergence. | Convergence on that restricted family was not established. The restricted-family reduction depends on the stated external RH input. |
| Product factors and clocks | Actual component marks satisfy strong separate-factor independence, all fixed-order additive uniformity, and product clock laws. A counterexample forces positive mismatch incidence between factors and their product. | No contrary upper bound makes that mismatch vanish. Independent factor information does not determine the product's component. |
| Counted boundaries and source geometry | The full dyadic fusion cone, exact limit ranks, permanent shifted-ladder failures and repeated first landings at irrational cuts were identified. | Counted synchronization is stronger than eventual membership in the same ordinary component. Recurring subsidiary boundaries remain uncontrolled. |

Relevant starting points: [complete relation-gcd law](explorer_b/COMPLETE_RELATION_GCD_LAW.md), [entropy-scale prime conductors](explorer_b/ENTROPY_SCALE_PRIME_CONDUCTORS.md), [signed periodic separation](explorer_b/SIGNED_PERIODIC_WORD_SEPARATION.md), [prime recurrence](explorer_b/PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md), [prime quotient chains](explorer_a/PRIME_QUOTIENT_CHAINS_ON_ONE_RAY.md), [near-equal prime predecessors](explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md), [multiplicative uniformity](explorer_b/MULTIPLICATIVE_UNIFORMITY.md), [dyadic fusion cone](explorer_a/EXTREMAL_DYADIC_FUSION_CONE.md), and [Mersenne breaks](explorer_a/MERSENNE_BREAKS_AND_CENTERED_MASS.md). The checkpoint reviews give the exact assumptions and chronology of corrections.

## What was checked locally, and what was not

**133 unique selected finite/algebraic Lean roots** were freshly compiled and separately imported by the coordinator with Lean 4.36.0. Their printed axiom dependencies contain only Lean's standard logical principles, or none. The [complete inventory](../../reports/astra-open-horizon-20261129/LOCAL_FORMAL_VERIFICATION_INDEX.json) links every name to its replay receipt. Dependency recompilation does not increase this unique count. The finite algebraic companions verify the statements actually printed in those receipts; they do not formalize the full analytic conclusions.

Finite Python and exact rational controls were independently replayed. This includes the earlier joint loss-budget certificate, reproducing 0.0238346007746703, and the final native-prefix and return-word identities. Clean detached checkouts passed the repository's five integrity checks at each published scientific checkpoint. These checks establish repository consistency and receipt portability, not a proof of Collatz.

The externally reported Lean RH/Dirichlet-GRH theorem was inspected at pinned commit `72fead102f663d5c7a407964a13dc0cf9d977207`; its statements, toolchain and outside attestations were read, but the package was **not built locally**. The full external loss-budget Lean development and underlying finite convergence computation were also **not rebuilt locally**. Other source-qualified Collatz analytic inputs are used as theorems of their cited written sources, with their verification status retained. [Outside RH/GRH provenance](../../reports/astra-open-horizon-20261129/OUTSIDE_RH_AND_GRH_INPUT.md) · [outside fixed-barrier intake](../../reports/astra-open-horizon-20261129/OUTSIDE_FIXED_BARRIER_AND_LEAKAGE.md).

Several apparent advances were reduced or withdrawn after source comparison. PR222 already supplied the stronger cyclic trace floor. Paper 46 already supplied a stronger staircase determinant route than the local independent 1989 application. PR223 already supplied the stronger Mellin lower bound and exact defect telescope. PR193 and PR215 already supplied the relevant Haar uniqueness. Those corrections are in the reports and the pull request; overlap with previous work is not counted as a fresh resolution step.

## Continuing the ambitious search

The clearest next target is the whole ordinary inverse-tree covering problem, using the actual integer condition rather than averaging over arbitrary parity words. A second target is to turn the positive-support overlap distinction into a universal exclusion of all admissible critical laws. A third is to find a deterministic denominator argument that survives at the exceptionally small denominator-one event. The current controls are useful tests: any proposed closure should explain why it excludes the signed and mixed models while retaining the required positive ordinary trajectory.

All three directions concern an unresolved logical implication. None can presently be replaced by more numerical agreement, generic equidistribution, a fixed finite conductor, or a formal check of an auxiliary algebraic identity. The files preserve both the strongest statements obtained and the precise points where the attempted resolution stops.
