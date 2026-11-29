# Coordinator review: physical endpoints and separation from the whole inverse tree

This is the final scientific checkpoint of the requested nine-hour pass. It contains written proofs with explicitly identified prior inputs, independent reconstructions, finite exact checks, and thirteen newly replayed finite Lean roots. **Neither ordinary escape nor all nonstandard positive cycles have been excluded.** The full Collatz conjecture remains unresolved.

The coordinator reconstructed the arguments below. Explorer A independently reviewed the thermal endpoint and B's native, signed and cycle separation proofs. Explorer C independently reviewed A's Riesz profile and B's native inverse-tree comparison. Those reviews are retained in the lane report directories. Source fingerprints accompany this review; local and published commit ancestries differ, while their scientific file trees are checked for exact identity.

## 1. An actual integer comparison with the whole inverse tree

The strongest new direct integer statement is in [Ordinary edit distance to inverse trees](../../research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md). For a positive integer x, let D_b(N) be the smallest Levenshtein distance between its first N shortcut parity bits and the parity word of any positive ordinary path ending at a fixed target b. The comparison permits every depth and phase, substitutions, deletions and insertions. It does not restrict the tree to a chosen periodic or Sturmian schedule.

On a simple native segment, either an alignment with a signed rational comparison path has an actual aligned meeting, or

\[
 \max(N,m)\le H_s\{C+\log_2[d(1+x)(1+M)]+2s\},\qquad
 H_s=\sum_{j=0}^{s}(\log_2 3)^j.
\]

Here s is its edit cost, d the comparator's odd denominator, and M its minimum absolute height anywhere, including the terminal state. An elementary version allows an additional O(log(N+1)) term. The absolute-constant version uses the translated-interval compression in Weaver P28 v3, Theorem 1, equation (2). The coordinator opened the primary statement: at depth j² a length-2^j interval has at most 2^86·2^(θj) image/grade pairs, θ=H₂(log₃2)<1. Discarding the last j² dates in each octave of a finite simple native path leaves distinct later images. Its reciprocal-height mass is at most (j²+2^86·2^(θj))/2^j, summable over j. Thus this input gives a uniform finite-path reciprocal budget; no distributional assumption is made about the native orbit.

Transport a cap |y|≤Kx backwards from a smallest comparator state. Matched even steps preserve the cap. A matched odd step costs at most 1+2/(3x) at its native departure. An edited column costs at most four. Each native departure is charged once, so the initial cap is at most C(1+M)4^s x. Along a matching run of length ℓ, the nonzero initial difference multiplied by d is divisible by 2^ℓ. The resulting run budget grows by at most a factor of log₂3 after each edited column. Summing gives the displayed estimate. If a meeting occurs with a comparison ending at 1, the native integer reaches 1 by date N+s. This is an actual integer implication.

Positivity sharpens the conclusion. Put Z_N=max_{i≤N}x_i. For a simple native segment whose forward orbit avoids b,

\[
 \log_2 x_t\le \log_2(Cxb)+(\log_2 3)D_b(t),
\]
\[
 N\le(D_b(N)+1)\{C'+\log_2(1+b)+\log_2 Z_N+2D_b(N)\}.
\]

For the first inequality, cumulative nominal multipliers on two aligned paths differ by at most 3^s. The native multiplicative correction is uniformly bounded; the positive comparator correction is at least one. Hence x_t y_0≤C3^s xb and y_0≥1. For the second inequality, backwards transport from b bounds every comparator state by C(1+b)4^s times its aligned native state. Every matched run then has length bounded by the logarithm of this common height bound.

At record dates x_N=Z_N these inequalities yield

\[
 \liminf_{\text{record }N\to\infty}\frac{D_b(N)}{\sqrt N}
 \ge\frac1{\sqrt{2+\log_2 3}}.
\]

The same lower coefficient holds for max_{t≤N}D_b(t)/√N over all N on an infinite simple orbit avoiding b. Polynomial running height gives a square-root bound at every date. These are lower bounds against the entire actual ordinary inverse tree, not a sampled subset of it.

The final extension treats a nonstandard positive cycle of raw period P, grade k and minimum h, with a positive target b never visited by that cycle. Put r=P log2/(k log3)>1. Read the alignment backwards. On a matched run of length ℓ and grade a, 3^a divides the nonzero later endpoint difference, while a≥kℓ/P−k. Its backwards height multiplier is at most 2^ℓ/3^a. These facts yield log Y_next≤r log Y+C at each edit. Summing the resulting run lengths gives N≤Cr^s and therefore

\[
 D_b(N)\ge\frac{\log N}{\log r}-O(1),\qquad
 \frac1{\log r}\ge3h\log3.
\]

The last inequality follows from the full-lap positive correction: log(2^P/3^k)≤k/(3h). Fixed preperiods change edit distances by at most their length. Consequently full ordinary convergence is equivalent to the assertion that, for every fixed positive integer x,

\[
 \limsup_{N\to\infty}D_1(N)/\log N<3\log3.
\]

Convergent paths eventually have distance at most one; an escaping path violates the assertion at record dates; an eventual nonstandard cycle violates it by the preceding estimate. This criterion uses h≥1 only, and does not need an external finite convergence bound. **No upper tree-covering bound of this strength has been established.** The equivalent criterion is a precise remaining task, not a completed proof.

## 2. Periodic denominators and signed comparisons

[Return-word denominator isolation](../../research/astra-open-horizon-20261129/explorer_b/RETURN_WORD_DENOMINATOR_ISOLATION.md) and [signed periodic word separation](../../research/astra-open-horizon-20261129/explorer_b/SIGNED_PERIODIC_WORD_SEPARATION.md) distinguish native integer returns from generic rational words.

For a native prefix x→y of length n and grade k, its numerator B and relation Δ=2^n−3^k obey B=Δx+2^n(y−x), so gcd(B,Δ)=gcd(y−x,Δ). When y differs from x and the odd departures are distinct, the correction bound and a sourced two-logarithm estimate give a lower bound on the reduced rational denominator q of size max(2^n/x,3^k/y) up to a polynomial factor. On an escaping path q/2^n has positive lower limit depending on x. The periodic rational shadows converge to a negative real point and to x in the binary completion; these two limits are compatible.

For two distinct periodic binary words of common length n, arbitrary grades and signs, let s be their Hamming distance and d the least common multiple of their reduced denominators. The packet proves

\[
 \log_2d\ge n/H_s-O(\log(n+1)+s).
\]

The proof treats positive-positive, negative-positive, negative-negative and zero comparisons separately. A simultaneous small phase is obtained by forward caps in the first two cases and backwards caps in the negative-negative case. A nonzero negative periodic orbit has all states at most −1. At a small phase the ordinary run-divisibility argument applies; distinct periodic words cannot meet synchronously. Positive and negative cycle minimum bounds use the explicitly sourced two-logarithm theorem. The coordinator reconstructed those cases and the single-edit and two-arc identities. The independent finite control passed 4,378 native-prefix gcd checks, 260 actual-return one-bit identities and 73,656 two-arc transpositions.

Polynomial-denominator periodic words must therefore be logarithmically separated in Hamming distance. The native edit theorem gives analogous insertion/deletion separation between an escaping ordinary prefix and a whole polynomial-denominator periodic shadow. It does not assert pairwise Levenshtein separation of arbitrary low-denominator words; rotations of a repeated standard-cycle word already refute that assertion. The denominator-one case remains possible. No nearby second denominator-one word is forced by these lower bounds.

## 3. The physical first-power thermal endpoint

[First-power thermal Haar endpoint](../../research/astra-open-horizon-20261129/explorer_c/FIRST_POWER_THERMAL_HAAR_ENDPOINT.md) takes any of the previously constructed critical temperature laws from an assumed escaping ordinary component, at source exponent p>1. The order of limits matters: first take the critical temperature law at fixed p, then let p decrease to one. Different allowed critical subsequences and Patterson weights may be chosen at each p.

For every fixed B the result is ν_p(d≤B)=O_B(p−1), uniformly in those choices. The joint defect and full profinite source converge to (∞,Haar). The independent gamma coordinate has its corresponding limiting shape. At a fixed p, positive finite-defect mass also forces divergence of the moment of order p−1.

The new physical step is a disjoint-shell lower bound. Route a positive bounded-defect mass in finitely many native steps to a bounded odd unit target. The pinned fixed-total row floor from PR215 gives, for each central depth, many legal inverse words with a bounded real offset and inverse scale comparable to R. There are order √log R suitable depths. They cannot contribute with unbounded multiplicity: the reflected defect identity charges at least R/6 at each selected odd departure, whereas the source defect is at most a constant times R. Hence the combined inverse-shell mass is at least c R^(1−p) times the original bounded-defect mass. A geometric disjoint shell sum is comparable to 1/(p−1), proving the bound. The coordinator checked the last selected departure, where the following nonnegative defect supplies the terminal remainder.

At p=1, the infinite-defect branch equations pass to fixed clopen cylinders. Haar is the unique fixed probability of the odd-section inverse transfer. A uniform unit-target cylinder floor gives a fixed Haar minorant, which can be subtracted repeatedly. Even towers reconstruct all odd places; the factor 3^k from a binary word cancels its ternary image volume, giving full binary/odd product Haar.

**Priority correction:** the Haar uniqueness mechanism and binary/ternary entrance-family result were already in PR193 at **100ba857239a180840930765047d65ede92abeec**. The full-conductor extension was already in PR215 at **4f33ecc2de6f0ccf605a68c28da5abea0348e47b**, `PROFINITE_ANCESTORS.md`. The coordinator opened both prior files and the pinned row floor. The present contribution is the physical finite-defect extinction estimate, its moment consequence and the thermal endpoint application. Neither prior analytic source was rebuilt as a full Lean development.

## 4. Sharp controls and the reciprocal observation horizon

[Riesz controls](../../research/astra-open-horizon-20261129/explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md) lift C's signed Riesz odd-section eigenmeasures to full profinite raw laws satisfying the exact infinite-defect branch equations. The constructed family and the uniform converse below are stated for 1<p≤3/2. Write ε=p−1 and κ=log(2/√3). The normalized odd density contains a Haar part of mass 1−O(ε): every point has an ineligible branch among the first two exponents, while the integrated Riesz pole is uniformly bounded. Add the even tower and all auxiliary Haar factors. The consistent cylinder formula is

\[
 \mu_p([w]\times U)=\Lambda_w^p\eta_p(t_wU).
\]

This explicitly supplies full probabilities; it is not an assertion that they come from an escaping positive integer ensemble. Their binary marginal is singular at every fixed p in this range, yet their joint finite-bit/all-odd law approaches Haar when εh→0. Its common mass with Haar tends to e^(−κt) when εh→t<∞.

There is also a universal converse. For every branch-dominated law, let f_j be the finite Haar-density martingale of its ternary marginal, allowing a singular marginal. The fair-word likelihood is bounded by Λ_w^ε f_j(t_wz). Its maximum satisfies the elementary weak L¹ bound. Under a fair binary word and an independent Haar trit, the terminal trit law is dominated by 2^(−h) Haar plus a fixed multiple of the original stationary Syracuse law: after the first odd bit it lies on a unit coset; the unit floor supplies domination and geometric memorylessness preserves it. The sourced stationary density belongs to L^r for every r<2. Hölder, the martingale bound and a fair-binomial split give common mass at most C exp(−cεh), uniformly over all such laws. Thus binary total variation tends to one when εh→∞, including for genuine critical laws.

For the explicit Riesz family, the nonconstant excess has mass O(ε), proving the exact finite-t profile by uniform absolute continuity of fair terminal sampling. Its exact large-window logarithmic overlap rate is −κ. That last refinement uses the previously audited external global ternary maximum, giving stationary balls mass O(2^(−j)), and a resulting O(1/ε) pole integral. It is separately sourced; the universal converse and finite-t profile do not require the maximum certificate. The original-density input is Weaver P9 v2, and the unit floor is the fixed-total input recorded in Weaver P202 and the pinned repository proof. These are written outside inputs, not newly compiled local Lean theorems.

The negative ordinary basin of −1 provides another exact control: masses proportional to |a|^(−p), with true finite defect |a|, have normalization comparable to 1/ε and mass at defect one comparable to ε. Thus the physical finite-defect estimate is sharp for the native equations on actual signed integers. The growing-gap affine absorption theorem from PR146, pin 0410811710af2f7da71522ec67233528048adb9a, transfers symbolically to negative representatives. Weighted dyadic summation gives total variation O(√(ε log(2+M))) modulo M in the small-window regime; the elementary ordinary tail forces distance one above it. The coordinator opened and checked the exact symbolic source. This is repository PR146, not the unrelated rStation Paper 146.

## 5. A distinction that does retain positive ordinary support

Assuming an escaping positive ordinary component, [Positive atomic reciprocal horizon](../../research/astra-open-horizon-20261129/explorer_c/POSITIVE_ATOMIC_RECIPROCAL_HORIZON.md) examines its prior positive ordinary height eigenmeasure π_p(n) proportional to H(n)^(−p)=F(n)^p n^(−p). This is **not** the critical-temperature law of Section 3. It uses the established ordinary mean b=mean(F)>0, proper minimum distribution, and counted adjacent fusion.

As ε→0, the joint law of εlog n, εlog d, the profinite source and F converges to (E,E,U,A), where E is mean-one exponential, U is Haar, A is the size-biased survival law, and these three variables are independent. Ordinary summation by parts proves the scale law; counted fusion makes fixed residue means identical; the proper minimum input excludes survival one, and size bias excludes zero. Thus log(d/n) is tight.

At h~t/ε bits, positive integers up to 2^h exp(−√h) occupy a Haar-negligible set but carry limiting mass at least 1−2^(−t). The Riesz control has overlap e^(−κt), so the two genuine branch-equation solutions are separated in binary total variation by at least (√3/2)^t−2^(−t)>0. This distinguishes the ordinary positive family from this explicit control; it does not exclude every possible nonordinary solution.

The ordinary tail also gives an exact large-window overlap rate. Uniformly as M→∞ and ε→0, π_p(n≥M)~M^(−ε); each tail residue has mass at most (b^(−1)+o(1))M^(−1−ε). When εlog M→∞ that tail lies below uniform. Conversely cutting at M^(1/(1+ε)) bounds overlap above by (2+o(1))M^(−ε/(1+ε)). Therefore log(overlap)/(εlog M)→−1. At binary precision its rate is −log2, distinct from the explicit Riesz rate −κ. This comparison is a useful discriminator, with a clearly stated sampling law; it is not an inconsistency in the thermal equations.

## 6. Verification and remaining task

Thirteen new selected finite/algebraic roots were freshly compiled with Lean 4.36.0 and separately imported by the coordinator: four Mersenne ladder identities, five finite endpoint ledger/cylinder identities, two signed periodic cap inequalities and two ordinary edit cap inequalities. The cumulative inventory is **133 unique named roots**. All printed dependencies are among `propext`, `Classical.choice`, and `Quot.sound`, or no axioms. Dependency recompilation is not counted twice. [Replay](CHECKPOINT_22_COORDINATOR_REPLAY.json) and [complete unique inventory](LOCAL_FORMAL_VERIFICATION_INDEX.json) give the exact scope.

The infinite counting, prime, spectral, thermal, measure, and dynamical theorems remain source-qualified written mathematics. Outside Lean projects, including the pinned RH/Dirichlet-GRH claim and the external loss-budget verification, retain their explicitly external status. The repository integrity checker certifies checkout consistency, not mathematical truth.

The new lower bounds expose a concrete load-bearing direction: obtain a sufficiently strong upper covering estimate by actual paths reaching 1, or establish an equally strong ordinary positivity condition that excludes all critical laws. The present work supplies neither. It also does not supply the missing contrary upper bound on product-factor mismatch, or turn inverse-ray prime recurrence into a forward-trunk theorem. These boundaries are preserved in the final handoff.
