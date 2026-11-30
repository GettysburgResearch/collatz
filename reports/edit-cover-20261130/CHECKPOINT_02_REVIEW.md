# Second independent review: finite closing targets and ordinary covers

## Snapshot and result

The scientific snapshot is **`c70a19582a1567421de317685587311eada77790`**, tree **`9ba75b54adc6750ed2267d8f1e642d00029a5f21`**, on the research branch of [draft PR227](https://github.com/GettysburgResearch/collatz/pull/227). The coordinator fetched this published commit, checked that the entire staged tree equalled the published tree, and ran the checks below in the resulting clean checkout.

**The universal upper cover remains OPEN. No complete Collatz proof is claimed.** The most useful new closing target is finite: at two explicitly selected dates no later than `O_C(log² x)`, covers of budget `C log x` would force a native descent or an actual hit of 1. The hard point is the affirmative supply of those covers for every positive source, not their decidability. The current search effort is concentrated on that positive supply.

The requested nine-hour pass remains in progress. Its clock began at 10:11:05 UTC on 2026-11-30, with target 19:11:05 UTC. This is a checkpoint, not a claim that the full window has elapsed.

## Independently reconstructed written mathematics

The coordinator read the statements, proofs and applicable implementations, and independently reconstructed the following arguments. This is a written mathematical review, distinct from a full formal proof.

### Two physical comparisons force a descent

For `x≥2(s+1)` and an integer `m≥log₂x`, set

`H = 2{s + (s+1)[2s + max(m,2s)]} + 1`.

Let `j_*` be a height maximum of the native path through `H`. Assume both `D_x(H)≤s` and `D_x(j_*)≤s`. If the path has not descended below `x`, its correction factor on every subsegment is at most `exp(H/(3x))`. The record comparison bounds the maximum native height. The final comparison then bounds all its aligned comparison heights as well. If native and comparison heights ever meet, determinism gives a true hit of 1 by `H+s`. Otherwise, each exact matching run starts with a nonzero integer difference divisible by `2` to the run's length. The two height bounds and at most `s+1` matching runs give

`H ≤ s + (s+1)[2s + max(m,2s) + 2H/(3x ln 2)]`.

Because `ln 2>2/3`, the coefficient of `H` on the right is strictly below one half. This contradicts the choice of `H`. Repeated states and cycles do not invalidate the argument. This proves a sufficient finite criterion; the affirmative hypotheses are not deduced from an existing theorem.

The companion fixed-source potential statement was also checked: a bound on `F(x)=sup_N D_x(N)` controls the actual stopping time of a terminating source by a quadratic expression in `F(x)` and `log x`. Consequently `F(x)=O(log x)` universally would provide considerably more quantitative control than convergence alone. The note does not identify that stronger potential conjecture with the original weaker asymptotic cover threshold.

### Exact all-date queries and constructive finite graphs

The forward-jump solver uses the actual inverse-affine numerator to bound every possible comparison source by `floor(b 3^s 2^N / 3^a)`, where `a` is the native grade. This is a proved complete bound, not an experimental cutoff. For each candidate source, a diagonal edit wavefront and the valuation `v₂(y_j-x_i)` skip an entire exact matching run. An exact affine update gives the endpoint of the skip. The short terminal cache stores the actual states required by the clipped wavefront boundary; it does not invent an inverse branch. The source cap becomes `O_x(3^s)` on every simple date by the independently reconstructed elementary correction-product bound. Arithmetic operation bounds and operand bit lengths are distinguished.

The capped-prefix program has a different, explicitly constructive role. Its graph contains precisely the positive states that reach 1 without leaving a fixed height cap. Edit distance into this finite physical graph gives an upper certificate for the unrestricted language. Initialization permits every graph vertex as a comparison start. Each native symbol performs the delete/match/substitute relaxation followed by insertion closure in first-hit order; the standard two-cycle is handled explicitly. Restricting the graph cannot prove unrestricted exclusion. The cap-2 formula was checked directly against the language of alternating words ending in 0. The larger numerical tables in the explorer report were executed by that explorer; the coordinator independently replayed the finite reference comparison listed below, not every larger sample.

### Exact suffix states and directed source replacement

The suffix recurrence retains every optimal boundary source, and in the charged odd case the next budget layer as well. The stated unrestricted families have arbitrarily many indispensable optimal sources. The construction applies across changing positive starting values that grow exponentially with the word length. It does not exclude a selector that exploits a single fixed small starting integer.

For a positive ternary unit terminal `b` and a finite nonempty target set `Y`, the proposed directed-language replacement cost equals `min(h,H)`: `h` is the forward first encounter of `Y`, and `H` is the worst first encounter along unit inverse rays. Appending a forward path or trimming a uniformly intercepted inverse path gives the upper bound. For the lower bound, an inverse path avoiding `Y` through a prescribed depth can continue along a bounded-gap unit ray. A bounded edit alignment either meets the native ray, paying at least the nearest two-sided encounter distance, or has bounded length by the reverse congruence argument. This also supplies the finite witness-length bound and the finite decision of every threshold. The specialization to target 1 equals the actual hitting time for unit terminals, including infinity, so it is an exact characterization without a finiteness proof.

### Ordinary distribution interfaces

The precritical clock theorem combines Inselmann's ordinary finite-height approximation with a Fibonacci bound for the number of inverse words and a finite edit-ball count. The coordinator checked the parameter slack used to control the affine shift, grade union and residues in the native suffix. The argument gives a changing-source density theorem, not an individual-source upper bound.

The critical-population proof uses a fixed-total ordinary precursor kernel with a first-entry barrier. Specifying first entry into a common target interval prevents double-counting across distinct terminal targets; the sum of a constant number of intermediate clock windows supplies the required signed central displacement. The new random-cut argument retains the actual cut endpoint and clock. The endpoint interval leaves at most two neighboring odd depths, while a target's sparse allowed clock list is chosen independently of the cut. A localized conditional `L²` density bound then transfers the reference anti-concentration estimate to ordinary sources. The coordinator verified the exact external estimate used, rather than substituting an unconditioned marginal law.

The Gaussian critical-radius proof was reconstructed from its deterministic matching-run recursion. On a cheap nonmeeting alignment, the deficit to the typical clock contracts only by the fixed factor `λ=(ln 3)/(2 ln 2)` at each charged column, with a controlled height error. The ordinary profile and first-hit central limit laws make that error `O_P(sqrt(log X))`; the stated condition on the edit radius excludes such a nonmeeting alignment with probability tending to one. Meeting forces an actual hit by `N+s`. The finite clock band has vanishing limiting probability. The separate fixed-radius version uses only the weaker `o_P(log X)` height approximation from Inselmann. None of these ensemble laws proves that the standard basin has density one or that a particular integer reaches 1.

### Bounded-cofactor extraction

The positive extraction implication depends on a previously established compact null real fibre of actual standard paths. A finite set of endpoint surpluses and bounded nonzero cofactors places the fractional parts of `k log_(4/3) 3` in a shrinking neighborhood of finitely many compact null sets. Irrational-rotation uniformity makes those precisions have upper Banach density zero. Thus a positive upper Banach density supply of the stated physical routes would force a zero-cofactor route and an actual hit. The routing supply is not established. In particular, uniform balanced routing by itself is not misidentified with bounded height or with an ordinary hit.

## External sources and verification boundaries

The individual notes give the exact imports and relevant source pins. The following distinctions are essential:

- Inselmann's 2024 paper is **“An approximation of the Collatz map and a lower bound for the average total stopping time,”** [arXiv:2402.03276v3](https://arxiv.org/abs/2402.03276v3). The ordinary finite-height approximation is an external mathematical input.
- The later ordinary minimum, upper-height and first-hit central limit statements are imported in their stated forms from Leen and the source-qualified project papers. They were not formally re-proved in this pass. The coordinator inspected the relevant ordinary-source restatement and parameter scope in [P215](https://rstation.ai/problems/collatz/papers/215).
- The random-cut transfer uses Appendix C, estimate (C2), of [P9 version 2](https://rstation.ai/problems/collatz/papers/9): a localized, raw-clock-conditioned ternary density bound. The coordinator opened and checked this exact statement. The full external analytic proof was not rebuilt in Lean.
- The balanced routing input remains [Weaver–Wren P48 version 2, Theorem 8](https://rstation.ai/problems/collatz/papers/48), with a supplied positive odd unit starting state, exact balanced length and grade, and a specified ternary residue. It supplies no unasserted height efficiency.
- The compact null real-fibre source is pinned at PR222 head `df768cc753e902553a54333e65e9188cb275a91a`, path `research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md`, blob `b2fe7d81d3e00f21d9d4a79291c10e699e25caa6`. The coordinator fetched this commit and read that file. Its external ordinary minimum-law dependencies retain their source-qualified status.
- The superlogarithmic cycle input remains PR225's explicitly sourced quantitative Subspace-Theorem argument. The new elementary finite two-date descent theorem does not depend on it.

The global-cheap-date note also corrects attribution: the original PR224 lower bounds already suffice for the specific `q=1/2` exponential-series equivalence. The new quadratic cheap-date count contributes the stronger escape summability for every `0<q<1`, polynomial weights of exponent greater than 2, and sparse-clock consequences. The original result is not relabeled as new.

## Independent finite execution

All four executions below ran with Python `-X utf8 -B -O` against the clean published scientific snapshot. Explicit checks continue to work with Python assertions disabled. Exact commands, outputs, return codes, elapsed times and source hashes are in [checkpoint02-finite.json](checkpoint02-finite.json).

| Program | Independently replayed scope | Result |
|---|---|---|
| `check_optimal_suffix.py` | 255 complete word optima; 75 free and 52 charged odd updates; 78 private roots against 4,056 other-source comparisons; 504 optimal sources in 12 width fixtures | Passed |
| `check_parity_jump_cover.py` | 21,440 fixed-source/duration/budget/target decisions; 1,126 unrestricted whole-tree decisions; five exact 1,500-step jumps; standard-cycle and disjoint-target controls | Passed |
| `check_critical_radius_one.py` | 3,840 cross-checks against the separate sparse syndrome; 18,432 sampled source/date queries across six bit lengths and three clock shifts | Passed; no excess radius-one cover in these samples |
| `check_capped_prefix_covers.py` | 1,530 independently enumerated capped word distances; 10,758 prefix entries; 255 exact standard-cycle formula values | Passed |

These finite executions test the algorithms and examples. They do not turn their unbounded asymptotic assertions into empirical proofs.

## Local Lean replay

Both new modules were copied into fresh temporary directories, compiled with Lean 4.36.0 and `-DwarningAsError=true`, and then imported from a separate fresh audit module. The selected theorem types and `#print axioms` outputs are preserved in [checkpoint02-lean.json](checkpoint02-lean.json).

| Module | Independently imported roots | Formalized scope |
|---|---|---|
| `InverseWordCount.lean` | `count_le_cap` | Finite recursion for ordinary inverse-word counts bounded by the specified Fibonacci sequence |
| `RandomCutDepth.lean` | `shell_of_segment`, `depths_at_most_one_apart`, `shell_of_affine`, `carry_of_segment` | Exact finite odd-jump identities, a cleared affine interval, and its at-most-two-adjacent-depth consequence |

All five selected roots imported successfully. Their axiom reports contain only the indicated standard Lean axioms (`propext`, `Quot.sound`, and, for some roots, `Classical.choice`); no `sorryAx` occurred. Together with checkpoint 1, this gives **six locally rebuilt modules and sixteen selected imported roots**, with their deliberately limited statements. The surrounding analytic and universal claims are not thereby formalized. Outside Lean checkmarks encountered during literature exploration are not counted among these local replays.

## Repository integrity

[checkpoint02-integrity.json](checkpoint02-integrity.json) records a successful clean-checkout `tools/validate.py` execution at the stated scientific commit. It verifies its declared preservation, link, portability and regression-fixture scope; it is not a verification of the infinite mathematics. The full `--regressions` gate was run at checkpoint 1 and will be repeated for the final publication if further changes warrant it.
