# Continuation toward a complete positive Collatz argument

**ACTIVE RESEARCH. Collatz remains open.** This continuation began on 30 November 2026 at 11:34:37 UTC, after the completed nine-hour pass in [PR226](https://github.com/GettysburgResearch/collatz/pull/226). The frozen starting head was 659b2cd58306ef98ba78571a73402f7da55d4107. Three new GPT-6.2 Astra agents with ultra reasoning are working autonomously, with the coordinator reconstructing arguments and connecting approaches. The current user objective is a complete proof; the sufficient premises below have not been established universally.

The [previous handoff](../astra-unbounded-20261130/FINAL_HANDOFF.md) retains its own timing, source pins and verification scope. This directory records the continuation separately. The parallel [edit-cover PR227](https://github.com/GettysburgResearch/collatz/pull/227) is being read and credited, not modified.

## A completed arithmetic module

[Universal terminal carry repair](explorer_c/UNIVERSAL_TERMINAL_CARRY_REPAIR.md) gives a uniform, source-qualified written theorem for every positive ordinary input \(w\). At date \(N\), let \(g=Q_N(w)\), \(E=T^N(w)-3^g2^{-N}w>0\), and \(d=g-N/2\). Let \(p_w(N)\) be the earlier finite binary-split return fraction. Within the stated small linear room in \(|d|+|\log E|\),
\[
 -\log p_w(N)\asymp
       \log(2+N)+d^2/N+|\log E|
\]
with absolute comparison constants and the additive constant specified in the manuscript. Thus subexponential pressure on any moving sequence of positive ordinary inputs is exactly characterized by \(d=o(N)\), \(|\log E|=o(N)\), and eventual \(E>0\). The terminal parity template and carry-sum existence problem have been removed. The actual grade and intercept of a nonconvergent positive trajectory remain uncontrolled.

The proof uses an [entropy-controlled two-arm grade construction](explorer_c/ENTROPY_COST_OF_A_TWO_ARM_GRADE_BRIDGE.md), an exact carry interval, five finite residue covers, and an expanding reverse block covering all 4,782,969 residues modulo \(3^{14}\). The finite tables were independently rebuilt in normal and optimized Python. This is not Lean verification of the analytic theorem.

The [critical ordinary pressure theorem](explorer_c/CRITICAL_ORDINARY_PRESSURE.md) and [polynomial pressure window](explorer_c/POLYNOMIAL_PRESSURE_ACROSS_THE_CRITICAL_WINDOW.md) state the source-qualified ordinary transfer. They reach the natural clock \(\mu\log X\), \(\mu=2/\log(4/3)\), with explicit different bounds on its two sides. A density-one polynomial floor with the required fixed exponent on the later side remains a full-convergence premise.

## Actual hereditary boundaries

An opposite-color adjacent interval has a unique nested boundary under binary refinement. Its entire address avoids every native equal-state, equal-grade merger factor. The [hereditary boundary theorem](explorer_a/HEREDITARY_COMPONENT_BOUNDARIES.md) supplies an exact finite cover of upper box dimension below \(1/2\). It also identifies the harmonic summability of true boundary births as a sufficient full-convergence condition.

The [ordinary rational-pilot theorem](coordinator/RATIONAL_HEREDITARY_CUTS_AND_ORDINARY_FUSION.md) goes beyond this native cover. A periodic tail with two bounded nonzero auxiliary rational orbits cannot be attached to an actual integer boundary: two independent depth calendars align their grade increments, and a genuine powers-of-three integer sequence meets an affine fusion cylinder. In particular \((0111)^\infty\) survives every native factor test but is excluded as an actual ordinary hereditary tail.

The [denominator and grade-row restrictions](explorer_b/RATIONAL_DENOMINATORS_AND_NORMAL_GRADE_ROWS.md) complete the rational zero-pilot distinction. Outside dyadic and ternary-dyadic corners, any rational hereditary cut would force an escaping positive orbit of a specific numerator map \(S_q(v)=(3v+q)/2\) on odd \(v\), \(v/2\) on even \(v\). This is a statement about an auxiliary map with additive constant \(q\), not an asserted counterexample or proof for positive integer Collatz. The exact census through primitive period twelve excludes all 106 nonalternating native-surviving words by the bounded-pilot theorem.

The [one-sided tripling theorem](explorer_a/ONE_SIDED_TRIPLING_OF_HEREDITARY_CUTS.md) and [corner-or-defect theorem](explorer_a/CORNER_OR_LOCALIZED_TRIPLING_DEFECT.md) retain the actual ordinary marks. A noncorner cut yields infinitely many localized tripling defects; a corner yields failure of return to the initial mark along almost all powers of three of one fixed positive odd base. Two-sided tripling invariance, normality of an individual cut, and recurrence on every positive multiplier base have not been proved.

The [signed obstruction](explorer_a/SIGNED_OBSTRUCTION_TO_NATIVE_BIRTH_SUMMABILITY.md) explains why a summable cover valid on every signed lift cannot establish the positive birth criterion. Known distinct negative components force divergence of that cover. A positive-specific input is essential.

## Finite ordinary and prime targets

| Result | Exact scope and missing implication |
|---|---|
| [Two fixed observed prime minima](explorer_b/DETERMINISTIC_PRIME_SQUARE_TEST.md) | Observe \(p\) for \(5b(p)\) shortcut ticks and \(p^2\) for \(10b(p)\). Pass if the first observed minimum is one or is smaller than the second. Density one of passes along some unbounded prime-octave sequence is equivalent to full convergence in the cited framework. No external four-thirds residue bound is needed for this integer-height test. The density-one premise is open. |
| [Distinct near-prime products](explorer_b/NEIGHBOR_PRIME_PRODUCT_TEST.md) | A counterexample forces a positive fraction of prime centers to fail the finite comparison on almost all their distinct prime neighbors in a power-length interval. A positive fraction of successful neighbors at almost every center would suffice. Neither that positive supply nor the needed short-window conditional mixing is proved. |
| [One unconditioned parity mean](explorer_c/MEAN_PARITY_IN_A_FIXED_DIFFUSIVE_WINDOW.md) | The ordinary mean odd fraction on the single window \([\mu\log X-2\sqrt{\log X},\,\mu\log X-\sqrt{\log X}]\) has a quantitative positive excess if nonconvergence has positive mass. An upper limit at most one half would settle Collatz. Only the lower implication is proved; the input is a stopped Brownian law with its external scope disclosed. |
| [All moving high-target visiting clocks](explorer_c/UNIFORM_HIGH_TARGET_VISITING_CLOCKS.md) | Uniform first-visit laws separate negligible preminimum hits from deterministic continuation out of bounded minima. A hypothetical escaping ray retains its component's mass in a Gaussian clock wave. The law supplies no upper bound eliminating that mass. |

## Why the stationary norm route still has an ordinary gap

[Ternary spikes from one positive spine](explorer_a/TERNARY_SPIKES_FROM_A_POSITIVE_SPINE.md) reconstructs the proposed route from integer trace bounds to escape exclusion, with prior equivalences credited. A height-sized trace can be confined to a ternary cylinder much deeper than the integer's logarithmic height. One ordinary prefix and all unrestricted continuations of it obey summable subcritical \(L^p\) bounds. Existing stationary integrability therefore does not rule out that contribution. A bound on the total trace at the specified positive integers remains missing.

## Verification and evidence levels

The first continuation checkpoint has **19 locally compiled supporting Lean statements in four Std-only modules**, using the restored official Lean 4.36.0 release and explicit axiom printouts. The finite example at 167 and the Boolean zero-pair statement are axiom-free; the other roots use only standard Lean axioms. These roots cover elementary arithmetic and word identities, not the infinite theorems.

The coordinator rebuilt the hereditary path certificate, all periodic rational hypotheses, all signed even-continuation examples, and the complete terminal carry tables in both normal and optimized Python. The independent C++ native-language census was run through depth 34. Proof reconstruction, finite execution, local Lean compilation and repository integrity are separate checks.

Outside formalizations—including the predecessor-density and canonical stationary-trace packages—retain their authors' verification claims. They were not rebuilt locally in this continuation. The Leen and Shaik analytic inputs, classical dynamical results, and stated source-qualified deductions have not been promoted to local kernel proofs.

[First continuation review and source inventory](../../reports/astra-closure-20261130/CHECKPOINT_01_REVIEW.md) records exact claims and evidence. Further work is directed at proving a universal ordinary premise or finding a different complete argument, with freedom to move the team to a stronger approach.
