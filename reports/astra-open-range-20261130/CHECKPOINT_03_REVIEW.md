# Checkpoint 3: actual sources, rare crossings, and operator boundary

**Broader priority correction:** PR222 already proves the extremal native-edge/switch transport and the unique calibrated bi-infinite past. The Green first-arrival component spectrum and summable component weights also have direct predecessors. These are reconstructions here; the ordinary moment estimate, explicit surplus controls and clock-specific identities must be assessed separately. [Pinned all-branch audit](PRIORITY_AUDIT.md).

**Priority correction after checkpoint 4:** the Hardy-current obstruction below was already proved, in stronger form, in [PR162, CAF-001--006](https://github.com/GettysburgResearch/collatz/blob/2279da37ac612dbe049777354cdedb3c0aa03282/research/creative-closure-20261120/analytic_flow.md). This pass independently reconstructed and replayed it. The earlier source includes the binary tree, signed currents, disjoint supports, exact leaf residual, positive fixed cone, an eigenvalue disk and non-Fredholm conclusion. The fresh replay remains valid, but the mathematical obstruction is not new to this pass. The coordinator note now states the correction prominently.

**Collatz remains open. The nine-hour pass is continuing.** This checkpoint contains independently reconstructed written arguments and finite arithmetic checks. None of its infinite theorems has been formalized in Lean. The exact files and replay output are in [CHECKPOINT_03_REPLAY.json](CHECKPOINT_03_REPLAY.json).

## Resonant first crossing

The coordinator reconstructed the proof for the pair `(q,3^r q)` with `sqrt(log X)<<r<<log X`. Its deterministic deadline includes a buffer much larger than the minimum-clock fluctuations and much smaller than `r`. The earlier whole-path first-minimum bounds are transported with equal-grade fusion, retaining the initial native prefix and the separate prime comparison constants.

For a bounded tail, the fixed cycle's odd fraction is strictly below `log 2/log 3`. Tightness of the actual minimum permits a finite-label truncation, so no uniform gap over all hypothetical cycles is assumed. On escape, the exact quotient of the two product formulas is stronger than a fluctuation estimate: bounded corrections on simple segments leave `D-r=log_3(x/a')+O(1)`, which tends to positive infinity even for a slowly escaping tail. The larger arm's first-minimum segment is simple regardless of its later fate. The lower threshold uses the positive floor at a nonstandard attained minimum.

The conditional parity of each arm is fair on the complete binary source model, making the grade difference a martingale there. The ordinary interval occupies only a sparse fraction of the period required for the full deadline. The proof explicitly leaves the transfer of that rare crossing unresolved. The integer offset sign at the first exact slope equality was independently derived by the coordinator and is checked in the new Lean file.

## Actual extremizers and an incoming optimum

For the date-wise survival minimum, the prior compact spectrum theorem gives attainment on the stated date rather than merely a point in a completion. Unit factor stripping gives uniqueness. Comparing with the native successor yields a positive numerator at most one; its sign and binary denominator give precisely the native edge or the integer switch. Minimal corrected heights have consecutive ratios `3*2^(-kappa)` with `1<=kappa<=4`, but the excess height of the survival minimizer can change. No compatibility conclusion is made without its stated bound. The positive finite inverse-cone control verifies that a switch can persist at arbitrarily high ordinary targets.

The incoming height infimum is taken over actual finite paths. For a nonperiodic endpoint, its large-exponent child cones eventually avoid every fixed finite floor, so their incoming loss tends to zero. That proves attainment of a positive maximum among children. Repeated maximizing choices give one genuine infinite past; fixed-target uniqueness of hitting depth proves that its remote cones also avoid every finite floor.

On an escaping component, every survival sublevel below one reaches a finite low window, and its finitely many component sites share a sufficiently late point of the prescribed forward ray. The whole sublevel is then in that point's ancestor cone. This proves the exact late equality with the global survival infimum and the uniqueness of the actual previous ray vertex as optimizer. It does not impose a small valuation on that optimizer. The ordinary power bound for incoming loss uses a union of at most `M` physical forward orbits and the supplied uniform simple-orbit packing; it is not an estimate conditioned on the unknown escaping ray.

## Ternary Green potential

The Haar integral and the nearby `L^p` contraction follow from the inverse odd branch's domain having measure one third. The canonical positive representative is retained at each singleton, including the divergent value at `-1`. At a positive integer, all legal inverse words are physical positive paths, and the first-visit normalization removes exactly the repeated positive-cycle laps.

Absolute source summability for `s>1` proves the complete cluster set by finite-source truncation. Any positive-threshold outlier belongs to a finite union of true forward trajectories. Along a genuine escape, dominated convergence identifies its cluster value with the corrected source mass of that whole component. The flux identity is an exact positive loss telescope over the original sources. Grouping by odd grade makes the low-grade truncation constant on a ternary cylinder, so the `L^p` estimate controls that part; the unresolved remainder lies deeper than the integer's physical ternary precision.

## Hardy fixed currents

Explorer C independently reconstructed the coordinator's proof, including the even-path overlaps and endpoint classification. The bounded-exponent tree uses only positive unit predecessors strictly larger than their parents and is explicitly rooted in 1. The raw coefficients are sums of currents on shared even trunks, not a false disjoint-edge count. The finite approximants have residual supported exactly on their final odd generation, with squared norm `2^(2-D)`. Their limit is in every `ell^p`, `p>1`, but has odd absolute mass two at every generation and therefore is not in `ell^1`.

Incomparable roots give disjoint supports. The Hardy kernel is consequently infinite-dimensional, while the adjoint fixed kernel is zero on positive indices (one-dimensional if index zero is included). This closes the attempted finite-index route at its actual function space. The `ell^1` characterization follows from equality in total-variation contraction and finite-measure recurrence of atoms; it leaves the positive cycle classification unresolved.

## Verification and priority

- Fresh coordinator compilations under official Lean 4.36.0, Std, `autoImplicit=false`, and warnings as errors checked five roots in `ResonantCrossing.lean` and four in `ExtremalDates.lean`. The axiom union is `propext`, `Classical.choice`, and `Quot.sound`. These are nine finite roots, bringing this pass to twenty-three; the two replayed PR224 arithmetic roots remain separately counted.
- The extremal-switch optimizer returned the same exact sources for four increasingly large targets in normal and optimized Python modes.
- The Hardy replay checked 3,334 unit branch cases and fourteen finite currents, including eight disjoint roots and a depth-twelve current. It verified exact rational conservation and residual norms. Both Python modes produced the same output and digest `0bae036cb03be6b91f73540d199e8cfb09d0eac7240a849427662b4ec1f03884`.
- The Nashida source note now credits the exact November 24 first-passage note for the already established minimum-value moments, entropy tails and finite-root exhaustion. No clock or physical-parent moment is inferred from them.

The preceding checkpoint's complete clean-tree regressions passed at local commit `de8b5b0225e3f9696602c4986d5c9421ddd6f64e`, tree `45b749f379bb107f5497558cc66e6065d4d2e308`. Its published API commit `c23f820a1c2a1b9a6ab109e8bd47c6d3d6f49a0d` has that exact tree. The retained [integrity receipt](CHECKPOINT_02_INTEGRITY.json) preserves the original checked local identifier.
