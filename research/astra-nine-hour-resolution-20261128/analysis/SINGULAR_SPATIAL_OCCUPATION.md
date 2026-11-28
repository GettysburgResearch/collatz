# An escaping component forces singular ternary mass in ordinary spatial occupation

Let H be normalized additive Haar measure on the 3-adic integers. Use the positive stationary envelope E and its ordinary trace g(n) from SPATIAL_ENVELOPE_EXCESS.md. For real R>1 form the positive, generally unnormalized measure

    σ_R = (1/log R) ∑_{1≤n≤R, n odd} (g(n)/n) δ_n

on the compact space of 3-adic integers. A single finite, absolutely continuous weak subsequential limit of σ_R would exclude all escaping positive orbits. This conclusion allows any finite total mass for that limit. It does not test additional positive finite cycles.

In detail, take odd ternary units u_j on any finite collection of distinct escaping components. Let d_j=D_{u_j}/P_∞(u_j)>0 and δ=½log(4/3), with the first-hit and correction factors as in SPATIAL_ENVELOPE_EXCESS.md. There is one Haar-null set Z, independent of the chosen components, such that every finite weak limit σ along R→∞ satisfies

    σ(Z) ≥ δ ρ / log(3/2) · ∑_j d_j,
    σ ≥ ½ E H,

where ρ=(a_*−log₂3)/(a_*−1)>0.0885 uses the inverse-cost constant a_* in [Paper 150, Corollary 4 and §6.3](https://rstation.ai/problems/collatz/papers/150). The factor ½ in the absolutely continuous baseline comes from summing only odd integers with unnormalized weights 1/n. Existence or boundedness of the finite limits in this assertion is not presumed.

## Ordinary spike counting at rare conductors

Paper 150 constructs clopen sets B_m of unit residues modulo 3^(m+1). One can take its B_m(√m) for sufficiently large m. Their Haar masses are summable, while any actual escaping odd orbit y_i has

    liminf_{N→∞} (1/N) # {1≤i≤N : y_i ∈ B_m} ≥ ρ_m,
    ρ_m = ((a_*−log₂3)m−√m)/((a_*−1)m−√m) → ρ.

The exponential tail in √m with polynomial prefactor gives summability, so Z=limsup_m B_m has Haar measure zero. This cited clock-frequency theorem uses the actual legal inverse past at each orbit location. The negative drift of a model inverse chain alone would not give the displayed result.

Along y_i=U^i(u_j), the actual first-hit factorization from SPATIAL_ENVELOPE_EXCESS.md gives g(y_i)/y_i≥δ d_j. Also U(y)+1≤(3/2)(y+1). Consequently all states with

    0≤i≤ floor(log((R+1)/(u_j+1))/log(3/2))

lie below or at R. These are distinct positive odd integers. For fixed m, count the indicated rare states in this prefix for each of the finitely many disjoint rays. It follows for **every** increasing size cutoff that

    liminf_{R→∞} σ_R(B_m) ≥ (δ ρ_m/log(3/2)) ∑_j d_j.

A finite weak limit preserves the integral of each clopen indicator. Its mass on limsup_m B_m is at least the limsup of its masses on B_m, by continuity from above of the unions over tails. This proves the singular lower. The measure baseline follows by replacing g by its infimum on fixed ternary cylinders, taking the ordinary odd harmonic mean against a nonnegative locally constant test, and increasing the conductor as in SPATIAL_ENVELOPE_EXCESS.md. In particular the singular lower is excess over the full stationary baseline.

The same spike counting works for the raw ordinary precursor-density measure with weight d(n) in place of g(n)/n, using d(y_i)≥d(u_j). It only requires the cited time-frequency estimate, monotonicity of ordinary precursor inclusion, and positivity at the chosen unit roots. This version needs no envelope or transfer regularity assumption.

## Boundary of the criterion

The 3-adic Lᵖ regularity of E under Haar controls fixed-conductor truncations followed by the spatial limit. The unrestricted ordinary trace takes the full envelope at each integer before the spatial limit. A deterministic transfer of these latter measures retains the valuation v₂(3n+1) at its actual ordinary input. It does not give an independent geometric valuation law conditioned on the ternary site. No arithmetic upper bound on the exceptional clopen sets B_m has been established here. Results on the global raw occupation coefficient, its congruence lower bounds, and the earlier shell excess are cited in SPATIAL_ENVELOPE_EXCESS.md. The specific additional conclusion here is a forced singular part at explicitly shrinking arithmetic tests.

A positive ordinary boundary control makes the factorization issue explicit. For k≥2 start at 2^k−1. The successive sites y_i=3^i 2^(k−i)−1 for 0≤i≤k−1 have gap exactly 1 for i<k−1 and lie below R=3^k. The measures (log R)^(−1)∑_{i<k−1} δ_(y_i,1) converge weakly on ternary site times discrete gap to (log 3)^(−1)δ_(−1,1). For every fixed conductor, only the first bounded number of sites differ from −1 in that quotient. The normalized boundary discrepancy under deterministic one-step transport vanishes by telescoping the segment endpoints. Also −1 admits arbitrarily long legal inverse words of all ones and belongs to B_m for all sufficiently large m. Thus ordinary positive finite segments with logarithmic spatial normalization can give a stationary, singular, maximally non-geometric marked limit in the very same rare set. The pulse comes from moving ordinary starts, with unit weight along each segment. It does not use the canonical g(n)/n weights. Any proof for the canonical trace has to retain what distinguishes those weights.
