# Checkpoint 5: native product sections and a global nonstandard loss budget

**Coordinator review, 29 November 2026. Active research, not a complete Collatz proof.** This checkpoint combines three different advances: a complete model obstruction with linear height density, actual product-preserving descent and binary section recurrence, and a shared quantitative constraint on all hypothetical nonstandard ordinary components. All probability and asymptotic arguments are written mathematics with named external inputs. Seventeen additional finite/algebraic Lean roots have a fresh local compilation and import audit.

## A complete mixed graph with linear real-height density

The previous checkpoint's full mixed graph had finite power mass and an expected \(R\log R\) count. [Haar inverse counting](../../research/astra-open-horizon-20261129/explorer_a/HAAR_INVERSE_COUNTING.md) now supplies a linear asymptotic for its all-ones-spine version, including the exact inhomogeneous real heights. This closes a genuine distinction between the earlier model and ordinary integer height packing.

### The unrestricted inverse count

For a Haar ternary root \(z\), let \(H_z(t)\) count all legal finite inverse words of scale \(2^D/3^k\le t\), including the empty word. The result is
\[
\frac{H_z(t)}t\longrightarrow\frac{\rho(z)}{\log(4/3)}
\quad\text{almost surely},\qquad
\int\sup_{t>0}\frac{H_z(t)}t\,dz<\infty.
\]
Here \(\rho\) is the Haar martingale limit of the geometric Syracuse densities, not the canonical trace at an arbitrary specified integer.

I reconstructed the all-depth comparison. With \(L=\log_2t\), \(Y_k=D_k-k\log_2 3\), and \(h(v)=2^{-v}1_{v\ge0}\), the count divided by \(t\) is an exact renewal sum of the joint division-total/ternary densities. Put \(m=\lfloor L^{1/3}\rfloor\). Conditional averaging over the first \(m\) trits changes its \(L^1\) norm by an arbitrarily large negative power of \(L\). For \(m\le k\le CL\), this follows from the joint mixing estimate summed over the exact division total. The terms \(k>CL\) have an exponential lower-tail bound; the terms \(k<m\) are exponentially small after splitting at \(Y_k=L/2\).

The coarse comparison is exactly
\[
3^m\mathbb E\!\left[1_{X_m=z\ (3^m)}K(L-Y_m)\right],
\]
where \(K\) is the whole-line renewal sum. Its boundedness follows from uniform unit-interval occupation; its limit is \(1/\log(4/3)\). The event \(Y_m>L/2\) is negligible even after the factor \(3^m\). The joint input at adjacent trit depths also makes the successive \(L^1\) martingale differences summable, giving an integrable supremum of \(\rho_m\). Summable errors on each rational log grid, then monotonicity between grid points, establish the almost-sure limit. The negative log-height half-line is controlled by the second geometric tilt, whose expected count is \(O(t^2)\).

The primary [Weaver paper 5, current v3, equation (1)](https://rstation.ai/problems/collatz/papers/5) has been opened and checked. It retains the division total and has the full range \(1\le m\le n\) required here; a statement only on typical conditional slices would not justify the sum as written.

### Summing a complete component

For the all-ones binary spine the layer-zero partners have reciprocal scales summable. Their first joining words, evaluated at the signed integer \(-1\), are precisely first-arrival words to that fixed point. The partner reciprocal scale is \((2/3)^j\) times its inverse word weight. The primary [Freelan paper 200, current v2, Proposition 4.3](https://rstation.ai/problems/collatz/papers/200) bounds the first-arrival weight at every depth. Its exceptional \(q=1\) clause is exactly the clause used here. Thus
\[
\sum_i a_i^{-1}<\infty.
\]
The positive layers have another summable geometric scale factor and contribute \(o(R)\). The integrable maximal bound above dominates the disjoint inverse trees on all nonpositive layers, so their normalized counts converge to the sum of the root limits. This sum is strictly positive by the unit floor.

For the exact real heights, a uniform negative-layer scale bound makes the remaining affine intercept after a fixed inverse prefix uniformly small, relative to the partner scale. Collapse the remaining intercept to that prefix, apply the Haar count to each resulting inverse subtree, and use the same summable majorant. Letting prefix depth increase squeezes the exact count to a finite positive limit. Fixed shallow depths contribute \(o(R)\), and dyadic towers are summable. The argument works simultaneously for every real parameter \(M>B_z\).

Consequently these full graphs have positive real heights satisfying the exact \(+1\) equation, an arbitrarily large attained minimum, distinct heights if a suitable irrational parameter is chosen, linear height density, finite power masses, every legal inverse edge, and positive integer lifts of every finite set of tests. Their critical trit charge also obeys the ordinary finite-cutoff identity, with positive leading term \(b\log(4/3)/3\) and correction \(O_z(M^{-2})\).

This is a countermodel to closure from those properties alone. Its coordinates still do not agree at one ordinary integer. The all-ones binary coordinate is \(-1\); the positive real coordinate is a different value. The nonperiodic block-language models retain the earlier \(R\log R\) mean bound and are not assigned the new linear asymptotic without an additional partner summability argument.

## Product preservation at actual ordinary stopping dates

[Balanced product descent](../../research/astra-open-horizon-20261129/explorer_b/PRODUCT_ORBIT_DESCENT.md) compares \(pq\) with \(q\) on the original input interval. It finds a smaller \(q'=T^s(q)\), preserving both actual components through a supplied physical equality
\[
T^{s+j}(pq)=T^j(pq').
\]
The smaller factor remains \(p\), and the larger factor follows its own genuine orbit. This is more information than an unmarked fall of the product.

I checked the embedded count-difference argument. Conditional on the low bits of \(q\), both arms have odd affine slopes in the unread input. Their next parity bits are fair individually, and whether they differ is decided before the new bit. At actual jump dates their count difference is an ordinary fair nearest-neighbor walk. At level \(d\), the expected wait to the next jump is at most \(V_p(d)+2\), with \(V_p(d)=v_2(p3^d-1)\) after clearing an odd denominator. This follows from equality of the next parity words being equivalent to equality modulo a power of two.

For the growing-prime theorem, removing a negligible set of primes caps the relevant valuations. The order of three modulo powers of two and the binomial residue estimate then give an expected \(J\)-jump time \(O(J+\sqrt J\log B)\). A first balanced date after \(\epsilon B\) exists by \(B/2\) outside \(O(\epsilon^{1/3})+o(1)\) of inputs. The two slopes now agree exactly. A uniform fractional moment controls the remaining additive offset, and the stopped counted-fusion theorem supplies the ordinary equality using fresh digits. A binomial bound gives the genuine power decrease of \(q\). Brun–Titchmarsh transfers the upper failure count to prime \(q\) without a false equidistribution claim for individual residue classes.

### A prescribed one-arm first passage

[The companion passage theorem](../../research/astra-open-horizon-20261129/explorer_a/PRESCRIBED_PRODUCT_PASSAGE.md) permits any odd multiplier and a chosen one-arm passage time, with a different error budget. A genuine height first passage is not a stopping time of the low parity bits alone. The proof correctly retains this distinction: within each fixed parity prefix, the high-digit inputs selected at a given passage date form one interval.

On each such interval the two compared endpoints have the form \(u,3^d u+D\). The base is odd-affine in its free integer parameter. Count complete binary periods for the later fusion, paying one incomplete period per selected history. The total rounding loss is \(O(2^{t_0+h}/Q)\). A maximal martingale bound for the initial grade difference controls even selectors using leading digits. The result preserves the ordered component pair at a prespecified macroscopic height with error \(O(\sqrt\epsilon)+o(1)\).

This addresses one selection-law obstruction but does not erase all scales. A sequence of fractional log-height reductions whose total effect is unbounded requires divergent \(\sum\epsilon_j\), while the current per-stage absolute errors are of order \(\sqrt{\epsilon_j}\). Restarting the original interval law or simply adding these errors does not close the argument.

## Null-recurrent binary sections for a fixed multiplier

[Recurrent product sections](../../research/astra-open-horizon-20261129/explorer_b/RECURRENT_PRODUCT_SECTIONS.md) proves a different, exact regeneration mechanism. For each fixed \(p>1\) coprime to six, the affine section process of the pair \(x,px+d\) has one recurrent communicating class. It contains a balanced section
\[
y=px+d_p,\qquad 1-p\le d_p\le0.
\]
From every initial integer-offset line, a binary-Haar input returns to this same section infinitely often, with equal grades and a fresh binary tail. These return blocks have infinite mean length.

The existence argument needs conditional occupation control, not merely a tight offset at one deterministic date. I reconstructed the following steps:

1. The level divisibility bound \(\sum_{|r|\le R}(1+V_p(r))\ll R+\log(2p)\) follows from the order of three and the ordinary size of its nonzero integer numerator. Averaging against the centered binomial level gives expected time \(O(J+\sqrt J\log(2p))\) for \(J\) jumps.
2. The embedded walk's zero local time has first moment comparable to \(\sqrt J\) and second moment \(O(J)\). Taking \(J\) a small fixed fraction of physical horizon \(N\), Markov plus Cauchy–Schwarz bounds the visits lost to an unusually long physical clock. This gives a lower bound \(c\sqrt N\) for balanced-date occupation. A holding-time sum gives \(O((u+1+\log(2p))\sqrt N)\) occupation of \([-u,u]\).
3. Expand each affine correction into contributions from its past odd departures. For a term with \(u\) remaining steps, balance at the final date requires the earlier level to lie in \([-u,u]\). Conditional on that earlier full history, either arm separately has a fresh fair future word. Its square-root multiplier contracts geometrically. Summing in \(u\) proves an \(O_p(\sqrt N)\) weighted offset occupation bound.
4. A sufficiently large finite set of balanced offsets therefore has unbounded expected total occupation. If all its states were transient, this expectation would be finite. At least one is recurrent. The \(O_p(\sqrt N)\) grade occupation upper bound rules out positive recurrence.
5. Couple two integer-offset starts by the same base. Counted additive fusion of their second arms eventually makes their full affine sections agree. This makes the recurrent class unique and accessible almost surely from every such line.

An elementary finite steering procedure puts a recurrent offset in the displayed strip. For odd \(d\), one block through grade \(-1\) sends it to \((\operatorname{odd}(3d-p)+1)/2\); even offsets halve. Positive offsets decrease until nonpositive, and sufficiently negative offsets increase into the strip.

A finite certification then sharpens \(d_p\) to zero for 85 multipliers through 257. It supplies a route from every strip offset to the origin, which is stronger than supplying one return word from the origin. The independent checker reconstructs actual source congruences and replays every route on two positive integer lifts. The cumulative count is 11,093 offsets and 22,186 two-arm lifts, with maximum route length 28.

The distinction from the ordinary conjecture is essential. Every finite certified prefix is valid on positive lifts, but recurrence for a binary-Haar input is not perpetual recurrence for a fixed ordinary integer. The actual pair \(x=1,p=5\) has no positive-time origin return even though both trajectories converge. After both arms reach the standard cycle, an odd ratio \(p>1\) cannot persist. A useful ordinary closure would instead need a bounded or sublinear postminimum count difference, with the appropriate terminal section allowed.

## Physical trace avoidance and moving ordinary fibres

[The native real-fibre upper](../../research/astra-open-horizon-20261129/explorer_c/NATIVE_REAL_FIBRE_SPIKE_AVOIDANCE.md) starts from a deterministic count. High normalized trace at nonperiodic roots lies on finitely many actual forward paths; periodic roots are handled together. Each one path and the entire periodic union have at most \(O_\eta(X^\eta)\) states through \(X\), for every
\[
\eta>\eta_*=H_2(\log_3 2)=0.9499555271\ldots.
\]
The proof uses the parity-word count and a common-time image compression; it does not assume a typical orbit.

On a fixed compact coefficient interval, contact of a projectively rescaled window about \(3^jB\) with a high-trace core is covered by \(O(3^{\eta j})\) intervals of radius \(3^{-(1-\sigma)j}\). Each odd core permits only boundedly many dyadic scalings in that compact interval. Thus the exceptional coefficient set has dimension at most \(\eta_* /(1-\sigma)\). The cited exact-dimension-one law at every fixed ordinary root excludes it when \(\sigma<1-\eta_*\). This controls every conductor and every sufficiently late exponent, without clipping.

The proof also controls the coefficient law belonging to the same moving target on a hypothetical escape. Along \(y_i\), condition its canonical inverse path to follow the true trunk to a fixed \(y_s\). On this event
\[
B_i=G_{s,i}B_s,\qquad
P(\text{trunk})=G_{s,i}h(y_s)/h(y_i).
\]
The first identity includes the affine intercept exactly. The second follows from telescoping the canonical edge weights. Rank concentration makes the limiting trunk probability approach one as \(s\) increases.

For any fixed exact-dimension-one measure and any diverging scales \(G_i\), the high-spike contact probabilities at width \(O(G_i^\sigma)\) tend to zero. Otherwise select a geometrically growing subsequence of positive probabilities; its limsup has positive measure, while the same cover gives dimension below one. This avoids assuming a uniform Frostman constant. It proves that the expected clipped normalized trace in the native moving residual window tends to zero even though \(h(y_i)/y_i\) tends to a positive number under the escape hypothesis.

[Moving fibre limits](../../research/astra-open-horizon-20261129/explorer_c/MOVING_REAL_FIBRE_LIMITS.md) identifies the possible laws. For distinct large-minimum cyclic components, the normalized residual is within \(O_\eta(m^{\eta-1})\) in \(W_\infty\) of the uniform law on \([0,1]\). One entire lap has multiplier \(\lambda\) close to one, and the first-exit residual \(V\) is also uniformly close to one. Couple the geometric lap count by \(\lambda^{G+1}<U\le\lambda^G\). This proves the estimate uniformly in the cycle phase, using the minimum of the whole component.

On an escaping component, at corrected scaling \(B_y/H(y)\), the moving canonical law converges in total variation to the size-biased natural survival-mark law \(z\,d\nu_C/\int z\,d\nu_C\). I checked the primary [Weaver paper 19, formulas F11 and F13](https://rstation.ai/problems/collatz/papers/19), and the pinned component-exhaustion argument. At scaling \(B_y/y\), the conclusion is only weak convergence; a small dilation of a singular law does not automatically preserve total-variation convergence.

No lower estimate currently forces the large trace at the root to transfer to its random native residual window. The upper and limit classifications are compatible with a hypothetical escaping component.

## One exact loss budget for every nonstandard component

[The shared escape/cycle budget](../../research/astra-open-horizon-20261129/explorer_c/JOINT_ESCAPE_AND_CYCLE_LOSS_BUDGET.md) is the main new global constraint in this checkpoint. Subject to the externally published verification below \(2^{71}\), let
\[
L_C=\sup_{v\in C}\sum_{i\ge0}\log\left(1+\frac1{3U^iv}\right)
\]
for each escaping component, and let \(g_P\) be the lap loss of each additional cycle. Then the written extension of Faulconer's certificate gives
\[
\sum_C L_C+\sum_Pg_P
\le \frac{10580237664102933069824}{443902449389746650087423}
=0.0238346007746703\ldots.
\]
Thus every hypothetical escaping ordinary source has survival mark at least \(0.9764472000128170\ldots\), and all components share the one budget. The exact rational bound is the certified statement; the displayed decimals summarize it.

I checked the changes needed to extend the existing cycle proof. Select one full forward ray from each of finitely many escaping components, together with finitely many additional cycles. Their union is forward closed and the shortcut map is injective on it. Its reciprocal sum is finite. For its \(K\) smallest states, the images under a common number of ticks are \(K\) distinct members of the same union, so their product is no smaller. The original parity-word product bound and the same numerical tail allowance remain valid without surjectivity.

For an infinite ray use the infimum of the future partial charge sums. Its positive increments satisfy every finite prefix upper bound used by the certificate. Their total is at least the odd reciprocal charge plus the nonnegative initial potential. The missing reciprocal telescoping endpoint also has favorable sign: it is \(1/x_0\) on a ray, rather than zero on a cycle. An initial odd ternary nonunit has successor \(5\bmod9\); setting its own potential to zero makes its charge nonpositive. It cannot add an unaccounted positive start.

The adaptive endpoint debit is injective on the selected union. Its endpoint determines the odd count from disjoint leading-coefficient bands; injectivity then recovers the unique preceding odd source whenever it exists. A ray need not have unlimited prehistory for this argument.

Most importantly, I read the literal [FiniteCertificate definition at the pinned external commit](https://github.com/mathMatthew/collatz-total-gap/blob/6318ca06059862e13d8ca0ce14e4aa5b77bef101/lean/GapSum.lean). It quantifies over arbitrary finite sets of eligible starts with the shell, residue and ancestor-floor conditions. Cyclicity is absent. The new charged starts satisfy those exact conditions, so the original finite allowance applies. Taking independent approximate maximizers in finitely many components and then supremizing yields the displayed sum over all components, with no multiplicative factor for their number.

The coordinator independently reran the pinned inverse-gain checks, ten-step local control and full exact rational recurrence, with Python assertions enabled. The three returned rational quantities exactly match the source and the agent receipt. This is local replay of the source's finite certificate computation. Its full Lean 4.35 development and the \(2^{71}\) orbit verification remain externally reported and were not rebuilt here. The infinite-ray extension is a written proof, with its finite future-infimum algebra separately compiled locally.

A component-uniform tail also follows directly from the parity compression recurrence for any forward-closed injective selected union:
\[
N_A(X)\le O(X^{H_2(r)})+N_A(4X^{r\log_2 3}),\qquad
\tfrac12<r<\log_3 2.
\]
Induction and octave summation bound the aggregate loss from states above \(M\) by \(O_\eta(M^{\eta-1})\), independently of the number of selected components. The numerical budget permits arbitrarily small positive component losses; it does not bound the number of components or eliminate even one.

## Local verification and the continuing research target

[The coordinator replay](CHECKPOINT_05_COORDINATOR_REPLAY.json) freshly compiled and separately imported four product-affine roots, four partner-cone roots, and nine finite charge roots with Lean 4.36.0. Printed axiom audits show only the usual standard axioms, with one product component-preservation root axiom-free. The cumulative finite/algebraic count is **41**. These modules do not formalize the recurrence, renewal, dimension, or infinite-component theorems.

Both new Python programs reproduced their exact committed receipts in normal and optimized execution. The ordinary product controls include 635 two-lift prefixes, 19,050 holding-congruence lifts and 1,920 preselected large inputs, with 410 certified mergers and 382 strict factor decreases. The section routes are exact finite certificates, not estimates of asymptotic frequency.

The current closure questions are genuinely arithmetic: controlling a product section after an ordinary source reaches its minimum; forcing a lower trace contribution where the native-residual upper applies; or proving a quantitative distortion/amplification requirement incompatible with the shared budget. The mixed model demonstrates why positive real heights, linear counting and exact edge balances alone leave the diagonal condition unresolved. The nine-hour pass continues.
