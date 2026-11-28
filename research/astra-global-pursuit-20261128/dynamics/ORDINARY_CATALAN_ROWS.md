# A two-ended upper bound on the positive Catalan coefficient

Use the ordinary inverse first-arrival words \(1w\) from [the last-exit construction](../wild/CATALAN_LAST_EXITS.md), with \(w\) a Dyck word of length \(2h\). Their common multiplier is \(A_h=(3/2)(3/4)^h\). Write
\[
       K_h1(y)=A_h\,\#\{x>0:1w\text{ is the native raw word from }x
                          \text{ to the specified odd }y\}.
\]
Only words of this exact length are counted. At every positive odd target,
\[
              K_h1(y)\ll(1+h)^{-1/2}.                                 \tag{1}
\]
At each fixed nonperiodic positive odd unit there is the stricter conclusion
\[
                        h\,K_h1(y)\longrightarrow 0.                   \tag{2}
\]

Indeed the exact ceiling \(y=\lceil A_h x\rceil\) places every source in one translated interval of length \(1/A_h\). The first \(t=\lfloor c h\rfloor\) raw bits must describe a strictly positive meander, for an absolute small \(c>0\). Under the fair bit law its probability is \(O((1+t)^{-1/2})\), by reflection or the central binomial bound for a simple symmetric walk. The native parity-cylinder bijection modulo \(2^t\) costs at most \(O(2^t)\) extra sources in any such interval. Take \(2^t A_h\) exponentially small and absorb the bounded early cases. This proves (1). In particular for \(1<s\le2\), the one-level power-weighted kernel satisfies \(\sum_h A_h^{s-1}K_h1(y)\ll(s-1)^{-1/2}\) uniformly on the positive odd targets.

For (2) first fix a reverse raw time \(t\). Let \(D_t\) be the cylinder event that the outward imbalance has not descended one level through that date. It has a finite signed decomposition into completed odd-gap cylinders. Indeed a raw prefix records finitely many complete inverse odd gaps and a final unfinished stretch of \(u\) inverse even steps. Given those completed gaps, the latter condition says the next gap is strictly greater than \(u\). Subtract the finitely many complete alternatives \(1,\ldots,u\) from that cylinder. This works also when no gap has been completed. The event \(D_t\) is a union of finitely many such raw prefixes. If \(t<2h+1\), every word counted by \(K_h1(y)\) satisfies \(D_t\) at its root end.

For a fixed complete outward prefix \(p\) at \(y\), write \(z\) for its ordinary endpoint, \(j\) for its odd length, \(b\) for its raw total and \(A_p\) for its gain. Its unnormalized gain in the full odd layer \((d,S)\) equals \(A_p\) times the full layer at \(z\) with coordinates \((d-j,S-b)\). PR 195's ROOT_CLOCKS local limit therefore approximates it by \(A_ph_{\rm tr}(z)g_{d-j}(S-b)\) with error \(o_{p,y}(d^{-1/2})\), uniformly whenever the compared physical height is exponentially large in \(d\). Here \(g_d\) is the negative-binomial mass of \(d\) independent geometric gaps. For any fixed \(j,b\), \(\sup_s|g_{d-j}(s-b)-g_d(s)|=O_{j,b}(d^{-1})\) by the elementary smoothing estimate in LOCAL_HEIGHT_LAW. The finite signed decomposition of \(D_t\) hence gives the tagged full-layer mass
\[
       H_t g_d(S)+o_{y,t}(d^{-1/2}),\qquad
       H_t=h_{\rm tr}(y)\mathbb P_{h,y}(D_t).                          \tag{3}
\]
All fixed suffix targets remain nonperiodic at this nonperiodic root. The trit-floor and scalar-limit inputs use the same canonical normalization as in the [fixed-root functional clock law](INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md).

Apply the full [ordinary prefix comparison](CONDITIONED_ORDINARY_PREFIX_BRIDGES.md) with the first-hit cells at \(y\), retaining the extra terminal tag \(D_t\). This fixed-root specialization is justified as in the [transient-root calibration](REAL_SELECTED_PREFIX_TESTS.md): all physical sources and mixed intermediate states stay above the fixed root and any fixed sequence of its last \(t\) reverse steps; the true label and the Boolean tag can be read from the later ordinary path. Alternatively each of the finitely many completed fixed gaps in (3) may be kept as a separate mark before making the comparison. Take the original odd layer \(d=h+1,S=2h+1\) and expose \(k=\lfloor c' h\rfloor\) initial forward odd gaps, where \(c'\) is a sufficiently small absolute constant for a fixed large error power. Its height is \(y/A_h\), exponentially large. As in (4) of the comparison, the resulting positive word measure equals iid mass \(2^{-s}\) times the tagged future row, up to \(O_{y,t}(h^{-3})\) in the summed absolute word errors. We use unnormalized gain here, multiplying the reciprocal-height formulas by the fixed root \(y\). The future has \(d-k\asymp h\) odd steps and exponentially large height at every retained total. By (3) its gain is at most
\((C H_t+o_{y,t}(1))/\sqrt h\). The probability that the first \(k\) raw bits form the required positive meander is \(O(h^{-1/2})\); those bits lie inside the exposed gap word, with a forced first odd bit costing only a constant. Thus
\[
              \limsup_{h\to\infty}h\,K_h1(y)
                 \le C h_{\rm tr}(y)\mathbb P_{h,y}(D_t).
\]
The constant in the leading term is independent of \(t\): the errors for a fixed tag vanish before increasing \(t\). The true fixed-root inverse imbalance visits every integer level almost surely, so the right side decreases to zero. This proves (2). [Two-sided inverse-clock oscillation](../wild/INVERSE_CLOCK_OSCILLATION.md) · [PR 195, fixed ordinary clocks](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md).

The onset in (2) can depend on the positive target. Neither bound supplies the additional mass needed from alternate first-descending words at a high, moving, ordinary spike.
