# Checkpoint 6: independent terminal laws and the full product clock spectrum

**Coordinator review, 29 November 2026. The research pass remains active; no complete Collatz proof is claimed.** Two complementary arguments now settle the most immediate proposed use of terminal-law smoothing. Independent terminal corrections do acquire absolute continuity. The actual product of two ordinary factors, however, has clock differences that escape every bounded list, even when all three sources have minimum one. Thus a bounded-clock bridge from smoothing to convergence is unavailable in this source family.

These are source-qualified written analytic theorems. There is no new Lean formalization at this checkpoint. The cumulative count of finite or algebraic roots compiled locally remains **41**, and that count does not certify the analytic results.

## Independent corrections: what the energy argument proves

[The convolution theorem](../../research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md) concerns the actual natural first-hit and minimum-cell correction laws, the complete survival corrections on a hypothetical escaping component, and the specified-root canonical inverse log residuals. Two independently sampled laws, with arbitrary nonzero real coefficients, have an absolutely continuous sum. This includes differences, hence products and ratios after exponentiation.

The input estimates are on the same real coordinate. PR222 gives absolute continuity with respect to Hausdorff measure for
\[
g(r)=r\sqrt{\log(1/r)}(\log\log(1/r))^3.
\]
PR215 gives Fourier decay
\[
|\widehat\nu(\tau)|\ll_{\nu,\epsilon}
 (1+\log(2+|\tau|))^{-1/2+\epsilon}.
\]
They are earlier written ordinary-source results with their cited external dependencies. Neither a generic dimension-one assertion nor Fourier decay without a rate would suffice for the argument used here.

I independently checked the localization step. For any \(h\in(1/2,1)\), the set of infinite upper \(r(\log(e/r))^h\)-density has zero Hausdorff measure for that gauge, by disjoint-ball covering and an arbitrarily large density threshold. It is therefore null for the original measure. Splitting the remaining points by density bound and onset scale, and disjointifying, writes the measure as a countable sum of restrictions \(\sigma_j\) with
\[
\sigma_j(B(x,r))\le C_j r(\log(e/r))^h.
\]
A ball centered outside a piece can be enlarged about a point of intersection, so the bound holds at all centers.

The Gaussian energy calculation gives
\[
F_j(T):=\int_{-T}^T|\widehat{\sigma_j}(\tau)|^2\,d\tau
 \ll_j(\log(e+T))^h.
\]
This follows by splitting the physical double integral into the \(1/T\) ball and Gaussian annuli. On the frequency shell \(e^{2^k}\le|\tau|<e^{2^{k+1}}\), the squared product transform has integral
\[
O_j\!\left(2^{-k(1-2\epsilon-h)}\right).
\]
Choose \(2\epsilon+h<1\), sum, and apply Plancherel for finite measures. Each \(\sigma_j*\nu\) has an \(L^2\) density, and their countable sum is absolutely continuous.

**The full convolution is not assigned a global \(L^2\) bound.** The localized \(L^2\) constants have not been shown summable. This distinction was identified during the independent audit and is explicit in the theorem.

### The natural-law transfers

I checked the transfers needed to cover the stated marginals.

At a nonperiodic root, the first-hit log correction is the natural inverse law under the bi-Lipschitz change \(R\mapsto-\log(1-R/a)\); simple-path reciprocal packing keeps the normalized residual away from zero. A positive-density minimum cell is dominated, after partitioning at its first nonperiodic inverse vertex, by a countable family of translated unrestricted first-hit laws. The finite-source domination passes through the natural limits. If the root is periodic, a first-hit inverse ray leaves the cyclic parents before a complete lap; a finite set of actual cycle vertices has zero natural source mass.

For an arbitrary periodic first-hit target, partition by the global minimum and by whether that minimum occurs before or after the target. The two correction marks differ by the fixed correction on the directed segment between these vertices. There are only finitely many possible minima at or below the target.

The escaping-component law is a total-variation increasing exhaustion of the ordinary precursor-cone laws. The canonical nonperiodic law is a smooth positive weighting of the natural law in the log coordinate, which preserves the logarithmic Fourier bound by Schwartz convolution. A periodic canonical law is a countable mixture of translated nonperiodic exit laws; this uses the strictly subunit cycle-lap factor. Its pieces are handled separately rather than asserting a uniform Fourier constant for the whole mixture.

These arguments also establish the assertion for a joint input law dominated by the independent product: the inverse image of a Lebesgue-null set under the sum map is null for the product and hence for the dominated joint law.

## A physical consequence for independent incoming rays

The same note supplies a quantitative projective separation for two independently sampled actual ordinary inverse paths. At comparable physical heights \(X_k,Y_l\in[H,AH]\), every fixed multiplier \(p>0\) satisfies, almost surely eventually,
\[
\inf_{d\in\mathbb Z}\left|\frac{2^dX_k}{pY_l}-1\right|
 \gg_{\omega,p,A,\epsilon}
  (\log H)^{-1/2}(\log\log H)^{-1-\epsilon}.
\]

I checked that the probabilistic input is used correctly. Absolute continuity of the residual ratio transfers a Lebesgue almost-everywhere Borel--Cantelli statement for arcs around \(m\log_2 3\). No bounded density and no summability of the arc probabilities under the residual measure are assumed. The resulting lower bound holds for all integers \(m\), after absorbing finitely many exceptions into a positive sample-dependent constant.

The earlier stationary-ray identity has polynomial additive error and logarithmic-height fluctuations of upper iterated-logarithm order. Comparable physical heights therefore give
\[
|k-l|=O_\omega\!\left(\sqrt{\log H\,\log\log\log H}\right).
\]
Substitution into the rotation lower bound, with a slightly smaller logarithmic exponent, gives the displayed separation. The polynomial physical error divided by \(H\) is negligible. This compares all pairs of clocks in an octave, not only equal inverse depths.

## Ordinary factors and their product have independent terminal pairs

[The product clock theorem](../../research/astra-open-horizon-20261129/explorer_a/PRODUCT_TERMINAL_CLOCK_SPECTRUM.md) uses independent ordinary integers \(p,q\) in \((P,2P]\), \((Q,2Q]\), where
\[
\exp((\log Q)^a)\le P\le\exp((\log Q)^b),
\qquad 2/3<a<b<1.
\]
No prime marginal theorem is needed.

Write \(m(n)\) for the global minimum, \(t(n)\) for its first shortcut date, \(k(n)\) for the odd departures before that date, and
\[
S(n)=\log_2 n+\alpha k(n)-t(n),\qquad \alpha=\log_2 3.
\]
The pair \(Z(n)=(m(n),S(n))\) has the ordinary natural terminal law \(\mu\). The new result gives
\[
(Z(p),Z(q),Z(pq))\ \Longrightarrow\ \mu^{\otimes3}.
\]
In particular, the product mark becomes independent of arbitrary separate bounded tests of both factors.

### Audit of the ordinary-factor rectangle estimate

The earlier rectangle proof used a short prime polynomial. Here the short factor is first restricted to odd ordinary integers. In the Hilbert space with weight \(1/p\), the Gram inner product of frequency vectors is an unweighted odd-integer exponential sum. For bounded-away-from-zero frequencies through \(P/2\), the monotone first derivative estimate gives \(O(1/|s|)\) after weighting. Above that threshold, the shifted Vinogradov--Korobov estimate gives
\[
O\!\left(\exp\{-c(\log P)^3/(\log |s|)^2\}+P^{-1}\right)
\]
uniformly through \(2(PQ)^2\). The exponent diverges because \(3a-2>0\).

The coordinator opened the primary [Ford abstract and exact shifted sum](https://www.cambridge.org/core/journals/proceedings-of-the-london-mathematical-society/article/abs/vinogradovs-integral-and-bounds-for-the-riemann-zeta-function/2B5EA4C66968E48B3B6CF5A6E4B15EA2) and [Bellotti's explicit statement](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/vinogradov-integral-and-its-applications/68B5ACFB506D193277258B04504C1E8C). Bellotti states \(2\le N\le t\) and maximizes over the shift and terminal subinterval, precisely the range used at \(N=\lfloor P/2\rfloor\), shift \(1/2\). The first derivative argument covers the lower-frequency range. The numerical improvement over Ford is not needed.

The separated-frequency Gram bound and the bounded Hilbert norm cover every fixed large-value set of the short polynomial by a bounded number of bounded-length intervals. For the long ordinary factor, the mean-square estimate is \(O(1+U/Q)\). With smoothing length \(H=\exp((\log(PQ))^c)\), \(b<c<1\), the smoothed long polynomial has bounded \(L^2\) norm because \(P/H\to0\). The product test's uniformly small Mellin transform handles the bounded-length large-value region. Cauchy--Schwarz handles its complement, and the smoothing kernel beyond frequency \((PQ)^2\) costs \(O(H^{-1})\).

I also reconstructed the unsmoothing rather than treating it as a formal convolution identity. For each product \(s=pq\), a physical source cell has kernel \(O(1/(PQH))\), and at most \(O(H)\) shifts occur. An odd \(p\) permutes the binary classes of \(q\). Every class therefore contains \(O(PQ/2^{h_0})\) ordered factor pairs at \(h_0=\lfloor\frac14\log_2(PQ)\rfloor\). Charging the counted-fusion failures with these multiplicities gives \(O(\sqrt{\log H/h_0})=o(1)\). Arbitrary separate factor weights do not affect this absolute bound.

### Finite defects and branch characters

The high-frequency statement required here is explicitly available in PR219's final section on branch twists, not just for invariant component indicators. Equal-grade counted fusion preserves the two accumulated branch phases. The signed-trit estimate retains the actual odd count and endpoint, and the stopped renewal has unit-modulus coefficients. Its moving-band bound implies uniformly vanishing individual high frequencies.

For a fixed odd-branch twist \(z=e(\gamma)\) off \(\mathbb Z+\alpha\mathbb Z\), the low modes vanish as well. Exact doubling and mean small adjacent variation yield the approximate circle relation \(F_R(\cdot+\alpha)=\bar zF_R+o_{L^1}(1)\). Every weak limit would be a rotation eigenfunction, and there is no integer Fourier mode at that phase. The floor and circle-wrap errors are bounded additive shifts and are controlled by the same variation estimate.

A terminal mark is approximated by its first visit to a fixed \([1,M]\), retaining the exact odd count. The prelanding correction is uniformly \(O(M^{-\delta})\), because the preceding path is simple and stays above \(M\). The missed-visit indicator is itself an untwisted finitely defective mark. Its ordinary mean tends to zero by the proper minimum law, and the rectangle estimate transfers that same small error to the product source. Take the source limit first and then \(M\to\infty\).

Finally split the short factor by its initial power of two. Each fixed odd part has the same terminal pair and odd count; the omitted tail has geometric density. This completes the all-ordinary-factor statement.

## The exact joint clock law

Put \(\Delta A=A(pq)-A(p)-A(q)\). The literal multiplication identity gives
\[
\Delta S=\alpha\Delta k-\Delta t
\]
with no approximation. For real \(u,v\), set \(\Gamma=u+\alpha v\). Against any bounded continuous test of all three terminal pairs:

* If \(\Gamma\notin\mathbb Z+\alpha\mathbb Z\), the character \(e(u\Delta k+v\Delta t)\) has limiting weighted mean zero.
* If \(\Gamma-j\alpha\in\mathbb Z\) for the unique integer \(j\), its limiting weighted mean is the corresponding \(\mu^{\otimes3}\) integral with factor \(e((j-v)(s_3-s_1-s_2))\).

The off-resonance conclusion uses the twisted product mark with arbitrary conjugate factor weights. At resonance, the equality of characters is exact on each finite source.

Taking \(u=r/B,v=s/B\), irrationality of \(\alpha\) leaves only the trivial character modulo \(B\). Hence the two clock defects jointly become uniform modulo every fixed integer, independently of the terminal pairs. A moving point mass of either integer clock is at most the largest probability of one residue modulo \(B\); taking the source limit and then \(B\to\infty\) makes it vanish. The same argument works conditional on any fixed positive-mass triple of minima.

The distinguished irrational projection is different: \(\alpha\Delta k\bmod1\) has the genuine law of \(S_3-S_1-S_2\bmod1\). By the convolution theorem this law is absolutely continuous, including after fixing any positive-mass minimum triple.

## What this does and does not close

The earlier compact null correction carrier is stronger than singularity of one natural law. I checked its stated dependency chain: PR193's one-sided cylinder lower estimate plus singularity gives only finitely many correction-edge crossings at almost every real level, which proves fixed-root *closed* support nullity. PR212 combines that fact with uniform high-vertex reciprocal tails to obtain one compact null set for all simple corrections. These remain named written inputs; they were not silently inferred from singularity alone.

A sum of two independent terminal corrections cannot lie in a countable union of translates of that null carrier. However, a finite-source identity involving arbitrary integer clock differences need not retain a countable-valued shift in a weak limit. The product theorem now proves this failure of tightness for a concrete ordinary source family, even in the minimum-one basin.

Thus the smoothing result is real, and the immediately proposed bounded-clock closure fails. A future use must obtain additional arithmetic structure that survives the unbounded clock drift, or use a different source family with a proved constraint. The agents are continuing on those central issues and are free to change direction.

## Verification scope

The coordinator independently reconstructed both analytic arguments and checked the primary shifted exponential-sum statement and the pinned repository inputs. This checkpoint adds no finite experiment whose success could be mistaken for an asymptotic proof. A fresh complete-checkout repository validation is recorded separately. No analytic theorem here is described as locally Lean-verified, and the external formal and computational inputs retain the distinctions recorded in earlier checkpoints.
