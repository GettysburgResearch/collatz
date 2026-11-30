# Checkpoint 1: independent coordinator reconstruction

**Subsequent attribution review:** the native independent Brownian law has a stronger finite-family predecessor; fixed-shift rational-coset bounds and signed-cycle occupation also have prior versions. The precise distinctions and pinned sources are recorded in [the priority audit](PRIORITY_AUDIT.md) and the amended research notes. This does not retract the finite replay or assert novelty for every reconstructed mechanism.

The three researchers are GPT-6.2 Astra at ultra reasoning. The coordinator reconstructed the arguments below from their displayed identities, rather than accepting the authors' conclusions. The exact staged source bytes and finite replay commands are identified by SHA-256 and Git blob in [the replay record](CHECKPOINT_01_REPLAY.json). These verdicts apply to those versions only.

**Collatz remains OPEN.** The written analytic theorems below are not Lean formalizations. A substantive positive result here can coexist with an unproved global closing implication.

## 1. Edit separation and the universal logarithmic covering target

Source: `explorer_a/SUPERLOG_CYCLE_TREE_SEPARATION.md` in the research packet.

**Verdict: SOURCE-QUALIFIED written argument reconstructed; classical Subspace-Theorem input remains external.** The new cycle conclusion is that the edit distance from a fixed disjoint positive cycle to the entire ordinary inverse tree of a fixed target grows faster than every constant times the logarithm of prefix length. The constant in the previous PR224 criterion can therefore be removed: universal convergence is equivalent to an orbit-dependent `O(log N)` covering bound.

The delicate arithmetic step charges the varying integer endpoint difference exactly once. In the reverse-column identity, collect bounded gaps between edits into clusters. The cluster next to the endpoint is a nonzero dyadic rational `g`: zero would mean an actual aligned meeting. Its denominator is bounded but its numerator may vary. With `X0=2^m g` and the remaining coordinates pure powers of two and three, the product of the chosen local linear forms at infinity, 2 and 3 is bounded by `|g||g|_2 3^{-a}`. The uncontrolled numerator contributes to the stated endpoint-height cost; it is not silently treated as a unit. The integer gcd normalization only decreases the product and the height.

The resulting rational subspaces cannot persist. After division by `2^m`, the last surviving cluster has a strictly smaller binary valuation than every earlier cluster, while `g` has binary valuation bounded below. No fixed nontrivial rational linear relation can have a unique summand of smallest valuation. This checks the degeneracy exclusion, including cancellation inside a cluster. The case with no surviving later cluster follows directly from ternary divisibility.

Grouping an arbitrary fixed number B of edits per reverse block gives a height-growth factor independent of B; only its additive constant depends on B. Sending prefix length to infinity before sending B to infinity is essential. This proves the superlogarithmic assertion without claiming an effective rate or uniform control of its onset.

The coordinator read Evertse's [May 2011 statement, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf), including its primitive-vector formulation and `r >= n >= 2` range. The screenshot confirms the non-strict inequalities that PDF text extraction can misread. No formal Subspace-Theorem import was executed.

### Independent elementary escape estimate

The escaping-orbit part needs no outside interval-compression theorem. For distinct positive native heights `u_1,...,u_j`, sorting gives `u_i >= i`, hence

`product (1+1/(3u_i)) <= product (1+1/u_i) <= j+1`.

If an N-step prefix is at a height record and has an s-edit alignment to an ordinary path ending at b, compare the pure multiplicative gains on every aligned suffix. Matched columns cancel; every edited column costs at most 3. Native additive corrections cost at most N+1 and comparison corrections are at least one. Thus every comparison height is at most `b 3^s (N+1)`, and every native height is at most `x b 3^s (N+1)`.

Each agreeing run of length l has a nonzero integer starting difference divisible by `2^l`. Positivity bounds that difference by the common height cap. Consequently

`N <= s + (s+1) [log_2(xb) + s log_2(3) + log_2(N+1)]`.

At unbounded record dates this yields

`liminf D_b(N)/sqrt(N) >= 1/sqrt(log_2(3))`.

The exact bound supplies the divergent-orbit side of the logarithmic-covering equivalence independently of Weaver P28. A universal covering upper bound has not been established.

## 2. Paired affine and polynomial trajectories

Sources: `explorer_b/AFFINE_JOINT_NORMALITY.md` and `POLYNOMIAL_DIAGONAL.md`.

**Verdict: SOURCE-QUALIFIED written arguments reconstructed.** For almost every binary input, fixed affine pairs with multiplier prime to six have independent empirical parity-word laws. Curved pairs such as x and x squared have the same property, and finite polynomial families have independent Brownian grade fluctuations under the stated derivative-ratio hypotheses. This is pair word normality and a multivariate Gaussian theorem, not full higher-order word independence.

The same one-bit input drives both arms, so independence cannot be asserted at a fixed time from conditional freshness alone. The proof instead controls physical-time occupation of each slope-resonance class. The embedded grade walk is symmetric, while its holding times are charged to the binary valuation of the slope minus one. A simultaneous all-residue occupation bound permits the nonlinear derivative's resonance class to depend on the actual input. Delayed martingale differences justify using conditional Fourier cancellation in pathwise empirical means. Parseval then gives full entropy rate for every invariant empirical limit, forcing the unique maximal-entropy pair law.

For nonlinear inputs the derivative clock correction is necessary: an odd x and its square have equally valued initial states but derivatives with binary valuations differing by one. The proof advances each arm by its derivative-adjusted initial clock on a fixed input cylinder. The normalized polynomial has odd linear coefficient and even higher coefficients, hence preserves binary distance. On good waiting cells the entire difference polynomial, not just a truncated linearization, gives the geometric holding-time bound. Predictable truncation of the waiting-time martingale avoids conditioning on an unrevealed derivative. These checks address the main possible filtration errors.

Ordinary source transfer preserves the order of limits: the observation horizon is paid from the input parameter's binary digits, including for squares. Prime frequency transfer uses bounded residue domination; the stronger Gaussian transfer uses the separately stated Dirichlet-GRH input and shorter horizon. No statement here applies to the full orbit of a fixed positive integer. The example x=1, multiplier 5 already rules out that inference.

The classical affine valuation estimate is supported by the original logarithmic-form literature, including [Chim's published paper](https://doi.org/10.1016/j.jnt.2024.07.012). The curved argument replaces it with a proved polynomial sublevel bound and Borel-Cantelli. The martingale functional limit theorem remains a conventional external input. The external [Sutherland short-GRH report](https://math.mit.edu/~drew/shortgrh/) was read; its builds and independent kernel checks were performed elsewhere, not in this pass.

## 3. Translated multiplicative structure and one-source consequences

Sources: `explorer_c/TRANSLATED_COSETS_AND_SIGNED_CYCLES.md`, `REAL_DEFECT_ATOMS_ON_ONE_ESCAPE.md`, and `ALGEBRAIC_HEIGHT_AND_SMOOTH_PARTS.md`.

**Verdict: SOURCE-QUALIFIED written arguments reconstructed at their stated scope.** The first result identifies precisely which positive shifts allow a positive limiting fraction of a simple odd trajectory inside a postselected multiplicative coset of bounded rank: the negative of the shift must be a signed rational cycle point. The sharp fraction is the reciprocal of its least odd period. Long finite examples change the positive starting integer with the requested length.

The finite-gap proof handles the possible vanishing subsum before invoking the [Evertse-Schlickewei-Schmidt theorem](https://annals.math.princeton.edu/2002/155-3/p04). There is only one potentially negative summand. It cannot cancel the positive original endpoint term. If the distinguished shift term survives, one retained coordinate recovers the endpoint. If it is cancelled, the total division exponent is bounded by twice the fixed odd length, reducing to finitely many words. This verifies uniformity in the real shift and in the chosen coset. The resonance equation physically realizes every indicated signed valuation, rather than merely producing a formal affine fixed point.

The fixed-coset rank distinctions also check: rational ratios in a rank-one resonant coset are powers of one primitive rational multiplier, and binary integrality bounds their number. For a nonintegral rational anchor, a prime in its denominator forces all marked values into one valuation fiber, reducing a fixed rank-two subgroup to such a rank-one coset.

For the physical real defect of a hypothetical fixed escape, stationary empirical atoms must lie on signed rational cycles with equal phase masses. Recurrence to an exact atom forces the physical return word; approximate concentration remains possible even though exact repeated visits are finite. The speed lower bound follows from an exact telescope and does not assert that an atom exists.

The algebraic-height statement keeps its extra hypothesis explicit. Its three-place product pays both moving affine coefficients through the integer vector and uses binary valuation to exclude every fixed rational line. At constant positive speed it forces subexponential smooth parts in fixed-prime affine forms. Neither algebraicity of the corrected height nor positive speed is known for every potential escape, so this is not a global exclusion.

## 4. Executed finite checks and next work

Fresh coordinator compilation from staged snapshots passed for three new Std-only Lean modules: 3 sparse-edit roots, 6 paired-parity roots, and 5 translated-coset roots. All 14 printed axiom profiles contain only the standard logical axioms. Two Python checkers passed both normal and optimized execution with byte-identical outputs. Their finite formulas and sample counts are recorded in the replay JSON. PR224's two cap lemmas were separately compiled and are not counted as new roots.

The first checkpoint establishes narrower mathematical statements and a cleaner closing target. Research continues toward the actual tree-covering upper bound, forward ordinary control beyond the native sampling horizon, or an alternative decisive mechanism. No improvement of a necessary condition is being presented as fulfillment of those open implications.
