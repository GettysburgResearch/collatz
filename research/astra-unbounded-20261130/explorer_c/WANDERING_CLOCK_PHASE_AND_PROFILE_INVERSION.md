# A first-minimum phase decodes an unknown integer clock shift

Earlier work on physical escape endpoint profiles already identified a convolution with a periodic exponential kernel and its distributional derivative, and derived strictly positive variation under irrational shifts. Weaver 175 gives the first-minimum profile derivative itself. The integer-shift recovery below uses the mutually singular phase measures in the calibrated decoder. [Earlier escape-profile variation](https://github.com/GettysburgResearch/collatz/blob/6758aa3e72a27882c1ee41e75bf84b0b57b7c025/research/astra-nine-hour-20261128/escape/phase3/ESCAPE_DILATION_VARIATION.md) · [Weaver 175, equation (19)](https://rstation.ai/problems/collatz/papers/175/v1).

**Source-qualified consequence of the calibrated ordinary-ray theorem.** Let \(p_m>0\) be the natural mass of positive integers whose entire forward Collatz orbit has minimum \(m\). Use the associated natural first-hit inverse-ray law at \(m\). Its real residual is \(L_m>0\), and its terminal phase is \(\theta=-\log_2 L_m\bmod P\) for either \(P=\log_2 3\) or \(P=\log_2 6\). Denote the conditional phase law by \(\eta_m\); the dependence on \(P\) is understood. Write \(R\theta=\theta+1\bmod P\). Then the countable family
\[
                       \{R^k_*\eta_m:p_m>0,\ k\in\mathbb Z\}           \tag{1}
\]
consists of pairwise mutually singular probabilities. More precisely there is a single full-measure Borel subset of the rooted ray space such that
\[
       (\text{first-minimum ray},k)\longmapsto R^k\theta
\]
is injective on its product with all of \(\mathbb Z\), and has a measurable inverse there. The observed phase recovers the minimum, the complete ordinary precursor ray, and an arbitrary unreported integer clock shift. The shift may be unbounded and depend on the ray; only the ray marginal must be absolutely continuous with respect to the natural mixture of positive-mass minimum cells.

The substantive dynamical input is Explorer A's calibrated joining theorem at `002243cac6caaa180d5941e82db31d1ec822b34a`, including its stable-clock and landing estimates. Its proof states the unshifted uniqueness and separation of exact terminal phases; the argument below extracts the wandering property under every clock shift. The written inputs and their external status are those of that theorem. [Calibrated joining theorem](../explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md) · [Stable clock and external inputs](../explorer_a/STABLE_CLOCK_ON_AN_ORDINARY_INVERSE_RAY.md) · [Weaver 175, natural minimum-cell laws](https://rstation.ai/problems/collatz/papers/175).

## Why an entire countable clock can be recovered

Complete a sampled first-hit inverse ray at its root by the true deterministic future. Every earlier state is at least \(m\), and the first-hit rule prevents any earlier copy of \(m\). Every future state is at least \(m\), by the definition of the minimum cell. On this two-sided path \(m\) is the global minimum and the root is its first occurrence. This statement includes the standard cycle: the future may revisit \(m\), but its earliest occurrence in the full path is unique.

Suppose two rays under an absolutely continuous joining have residual ratio \(L_{m'}/L_m=2^u3^v\), with integers \(u,v\). Fix their nonperiodic outward entrances at raw dates \(s,s'\), with odd counts \(h,h'\). These countably many cylinders cover almost surely, and their unnormalized measures are dominated by the ordinary precursor laws there. The new residual ratio at these entrances is \(2^{u+s'-s}3^{v+h-h'}\). Explorer A's theorem identifies the outer raw paths at this offset with aligned odd counts, and deterministic forward continuation identifies the two full paths after restoring the fixed suffixes. Consequently their global minima are equal. Their first occurrences of that same minimum must coincide, forcing \(u=0\). The odd counts agree at the common root, so \(v=0\); the full rays coincide. This reasoning applies after restricting to any positive-probability event on which the two exponents are fixed.

If the two shifted phases \(R^k\theta,R^{k'}\theta'\) agree, the residual ratio belongs to \(2^{k'-k}(2^P)^{\mathbb Z}\). For \(2^P=3\) the power of two is \(k'-k\). For \(2^P=6\) the difference between the powers of two and three is \(k'-k\). Thus \(u=v=0\) forces \(k=k'\) in either case. In particular two distinct cells or shifts cannot have a shared phase submeasure: normalize any such nonzero submeasure and disintegrate the two ray laws over it to obtain the forbidden joining. This proves (1). To get a single Borel inverse, give every integer shift positive probability, independently of the natural rooted ray, and disintegrate this product law over the shifted phase. Two conditionally independent samples must agree by the argument just given, so the conditional measure is a point mass almost everywhere. Remove a null set simultaneously for every shift; countability preserves full measure for each original cell. The resulting inverse therefore serves every joint sampling rule described above.

Let \(\eta=\sum_m p_m\eta_m\). One may choose a Borel carrier \(W\) for \(\eta\) whose distinct rotation translates are genuinely disjoint. For example, take mutually disjoint full-measure Borel carriers \(B_k\) for \(R^k_*\eta\) using countable pairwise singularity, and put \(W=\bigcap_kR^{-k}B_k\). This set has rotation-invariant saturation of Haar measure zero: all its disjoint translates have the same Haar measure on a finite circle. The saturation nonetheless carries the invariant, sigma-finite measure \(\sum_kR^k_*\eta\). That measure gives infinite mass to every nonempty open arc, because every irrational rotation orbit visits each such arc infinitely often. Irrationality here follows from the multiplicative independence of two and three. For an independently sampled discrete clock \(K\), exact shifted phase determines \(K\) almost surely, so the information about \(K\) equals its full discrete entropy, including infinite entropy when applicable.

## Exact separation in the variation of the observable clock profiles

Weaver's clock profiles are continuous functions \(\Omega_\gamma=Pq_P*\gamma\), with \(q_P(z)=(\log 2)2^{[z]_P}/(2^P-1)\). The following distributional derivative, and the resulting variation of a single profile, are already equation (19) in Weaver 175. For a finite signed phase measure \(\gamma\), linearity gives
\[
              D\Omega_\gamma=(\log2)\Omega_\gamma\,dz
                                -P(\log2)\gamma.                       \tag{2}
\]
Let \((c_{m,k})\in\ell^1\) be arbitrary real coefficients and \(f=\sum_{m,k}c_{m,k}\Omega_{R^k_*\eta_m}\). The series converges uniformly since the probability profiles are uniformly bounded. Then
\[
        |Df|(\mathbb T_P)=(\log2)\|f\|_{L^1(dz)}
                              +P(\log2)\sum_{m,k}|c_{m,k}|.            \tag{3}
\]
Indeed every phase law in (1) is singular to Haar, already known from Weaver's dimension-one singular-continuity theorem and also implied by the wandering carrier. They are pairwise mutually singular by (1), so their signed linear combination has total variation exactly the sum of the absolute coefficients. The two terms of (2) are mutually singular. This proves (3). In particular the entire distribution of the countable hidden clock and minimum is stably recoverable in this variation norm, even when the conditional shift has no bounded range and every chosen pair law uses the indicated natural cell measure. For a shift chosen on the basis of its ray, the same observable inversion recovers the masses of the resulting submeasures on their disjoint carriers, although each conditional profile can then differ from the unconditioned \(\Omega_{\eta_m}\).

A raw-clock return approaching a period illustrates the difference between this norm and comparing the usual histogram densities once. If \(k_i\ne0\) and \(\delta_i=\operatorname{dist}(k_i,P\mathbb Z)\to0\), total variation distance between the **exact phase probabilities** \(\eta\) and \(R^{k_i}_*\eta\) is one for every \(i\). For the two normalized **clock profile probabilities** with densities \(\Omega/P\), their total variation distance instead equals
\[
                         (\log2)\delta_i+o(\delta_i).                  \tag{4}
\]
For a function of bounded variation on a circle the \(L^1\)-norm of its translation difference divided by a small translation length tends to its total derivative variation. The upper bound follows by integrating variation over each short arc. For the lower bound the divided signed difference converges weakly as a measure to the distributional derivative, and total variation is lower semicontinuous. Apply this to \(\Omega_\eta\), which has variation \(2P\log2\) by (2), and divide by \(2P\). Formula (3) also shows that the derivative variation of the **difference** of these two unnormalized profiles tends to \(2P\log2\), even as their ordinary \(L^1\) distance tends to zero.

These are consequences for the genuine hitting-law experiment and its limiting distributions. The rotating carrier exists even if all positive Collatz sources converge to one. Exact dimensionality one and irrational rotation therefore do not by themselves force a second basin or exclude one.
