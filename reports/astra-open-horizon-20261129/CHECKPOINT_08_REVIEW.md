# Checkpoint 8: balanced factors and individual irrational cuts

**Coordinator reconstruction, 29 November 2026. Source-qualified written results; the nine-hour pass remains active and Collatz remains unresolved.** The reviewed agent snapshots are B local commit 67ac1a93b9daed1aa732a19965e96fdd36d77679 and A local commit 2f089486947f6ebfefb4cc95c6289810bff2879b. This review does not extend to later continuations. These are local review identifiers; the corresponding published snapshot is [checkpoint 8](https://github.com/GettysburgResearch/collatz/tree/0fdfe90e5183338fea86d80f8f05497b3900846f). API publication preserves the tree but uses different commit ancestry.

## Arbitrary separate observers of balanced ordinary factors

[Balanced factor symmetry](../../research/astra-open-horizon-20261129/explorer_b/BALANCED_FACTOR_SYMMETRY.md) removes the earlier subpower restriction on one factor, with an explicit sampling qualification. If both logarithmic factor sizes are positive fixed fractions of \(L=\log(PQ)\), independently sample ordinary integers from
\[
 (P,Pe^{L^d}],\qquad (Q,Qe^{L^d}]
\]
with harmonic weights, where \(2/3<a<b<d<1\) are fixed. The product's centered invariant mark has vanishing covariance uniformly against every product of two bounded tests of the exact factors. This is a cut-norm assertion. It gives joint independence from any pair of finite-valued factor marks, including both basin bits, while the two complete factor identities still determine their product. On fixed ordinary octaves, the packet separately proves the corresponding one-factor independence and the two-test result when one test is multiplicative.

The product mark needs the prior continuous Mellin cancellation and preservation by an early actual same-clock, same-odd-count merger. Those are named ordinary-source inputs, not consequences of mean density alone. Finitely defective marks also qualify. The proof has two substantive new steps.

### A short prime with two unrestricted cofactors

For two ordinary cofactor blocks at scales \(A,B\), the coefficient at their product \(n\) is bounded by a restricted divisor count \(d_M(n)\), where \(M=\min(A,B)\). Its positive-shift correlation satisfies
\[
 \sum_{n\asymp AB}d_M(n)d_M(n+h)
 \ll AB\,\sigma_{-1}(h)+M^2
 \ll AB\,\sigma_{-1}(h).
\]
I checked the full Chinese-remainder count: two divisors \(e,f\asymp M\) contribute only if their gcd divides \(h\), and their joint progression contributes at most a constant times \(AB(e,f)/(ef)+1\). Grouping by the gcd gives the displayed reciprocal-divisor sum. The diagonal costs \(O(AB\log(2AB))\). A Gaussian Fourier majorant then gives the required cofactor polynomial second moment
\[
 \int_{-T}^{T}|C(\xi)|^2\,d\xi
 \ll 1+\frac{T\log(2AB)}{AB}.
\]
The shorter divisor block is essential: replacing it by the full divisor function loses the useful constant off the diagonal.

This bounded second moment after subpower smoothing can be paired with the earlier small-prime large-values argument. I checked the primary statement of [Jain, Lemma 2.6](https://arxiv.org/pdf/2502.10530): its prime-size threshold and its frequency range apply because \(a>2/3\), even when both cofactors have full polynomial size. The existing Gram argument turns the unweighted prime estimate into a bounded collection of exceptional frequency intervals for arbitrary prime weights. The centered continuous Mellin transform is small there; Cauchy–Schwarz controls the complement.

Removing the smoothing is an actual integer step. After truncating the dyadic valuations of both cofactors, the longer cofactor exceeds the binary test period \(Y^{1/4}\). Multiplication by its fixed odd companions permutes residues. Thus the complete counted-fusion bad classes retain their relative bound under the product sampling. Each specified additive displacement has smoothing mass \(O(1/(DH))\); summing over the \(O(DH)\) displacements leaves the claimed \(o(1)\), not an unaccounted factor \(DH\). All pre-merger states exceed any fixed defect floor. The additional marked-prime product \(D\) stays subpower at every fixed number of marks.

### Exchangeability is created on the actual source distribution

Mark \(k\) distinct medium prime divisors of the first factor and one of the second. Elementary factorial moments of the prime-divisor count show that this changes a bounded expectation by \(o_k(1)\). Because the source logarithmic width is \(L^d\), moving its endpoint by the product of \(k\) marked primes costs only \(O_k(L^{b-d})\). After this error, all \(k+1\) marks are independent with the same reciprocal-prime law, independent of both ordinary cores. The factor tests keep their original exact arguments. This exchangeability would not follow on a fixed octave with arbitrary tests, which explains the wider-box hypothesis.

I reconstructed the finite Hilbert-space argument with the core variables retained. If \(A\) is symmetric in its \(k\) marks and \(B\) has one mark, averaging their tensor over all insertions has squared norm
\[
 \frac{\|A\|_2^2\|B\|_2^2+k\,\operatorname{Tr}(\rho_A\rho_B)}{k+1},
\]
where the one-coordinate density matrices trace out their respective cores and remaining coordinates. Expanding a single exchanged inner product verifies the trace, including complex weights.

Project onto the eigenvalues of \(\rho_B\) larger than \(\epsilon\). This subspace has rank at most \(1/\epsilon\). The part of \(A\) with fewer than \(\theta k\) coordinates in that subspace has symmetrized norm at most
\[
 (1/(k+1)+\theta+\epsilon)^{1/2}.
\]
For the remaining part, invert the coordinate-occupation count and expand one projected coordinate. This produces finitely many separated one-prime tests against arbitrary data on all other coordinates. Their \(L^2\) norms are uniformly bounded at fixed \(\theta,\epsilon\), so truncation allows the earlier analytic estimate. The order of limits is fixed \(k,\theta,\epsilon\), then source size, then \(k\to\infty\) and \(\theta,\epsilon\to0\).

The fixed-octave multiplicative variant uses one marked prime, discards repeated divisibility, and partitions the prime block into fixed relative-width pieces. Its moving cofactor endpoint costs that relative width. No unrestricted interchange of marks on fixed octaves is asserted.

The terminal corollary follows by the already reviewed fixed low-visit approximations: the correction before that visit is uniformly small by simple-orbit reciprocal packing. The missed-visit indicator supplies the product tightness estimate. The two factors and product consequently have independent limiting terminal pairs on the new balanced source range. The exact identity between the two clock differences and the three terminal coordinates preserves the earlier fixed-character law, including its resonant exception. Finite product arrays follow by an entry-by-entry telescoping argument. These statements remain compatible with the one-edge visit-to-five control, so they do not alone force a single component.

## Repeated matches at each irrational boundary address

[Individual irrational cuts](../../research/astra-open-horizon-20261129/explorer_a/INDIVIDUAL_IRRATIONAL_CUTS.md) strengthens the earlier almost-every-center result. For every fixed irrational \(\alpha>0\), there are arbitrarily large fixed radii \(H\) at which infinitely many actual cuts \(\lfloor2^j\alpha\rfloor\) admit \(cH\) site-disjoint pairs across opposed shoulders. Each pair has the same first landing and the same two native clocks. The constants are absolute, although the radii and dates may depend on \(\alpha\).

I read [Furstenberg's primary Part IV](https://math.ucsd.edu/~asalehig/F_Disjointness.pdf), including Lemma IV.2 and Theorem IV.1. Applied to the two-bank success arc, these give a finite common survivor set \(R\) for doubling and tripling. The proof also handles an infinite compact set of rational survivors: multiplication by an accumulation point's denominator creates a nonisolated zero, the lemma fills the circle, and the finite covering plus Baire argument forces interior in \(R\). A finite set of multipliers therefore sends every phase outside a fixed neighborhood of \(R\) into the success arc.

The doubling omega-limit of an irrational address is infinite; a finite omega-limit would force an eventually periodic orbit by local expansion. Choose two arbitrarily close distinct limit points, with difference \(\delta>0\). Select \(d\) so that
\[
 2\le \delta\,3^d2^{\lceil(\log_2 3)K\rceil}\le24,\qquad
 K=\lfloor c_1\sqrt d\rfloor.
\]
For the \(K\) central dates their phase differences are \(t2^{r\log_2 3-\lceil r\log_2 3\rceil}\). Irrational-rotation discrepancy gives a fixed positive fraction outside a small neighborhood of \(R-R\), uniformly over \(t\in[2,24]\). One of the two phases is then away from \(R\). Pigeonhole one limit point and one multiplier from the fixed cover. Continuity preserves all its successful dates on a neighborhood, revisited by the original doubling orbit at arbitrarily late times.

The final substitution is exact before integer rounding:
\[
 j=2d+\ell_K+k+a,\quad H=(4/3)^d3^{-b},\quad
 D_r=d+b+r,\quad S_r=2d+\ell_r,\quad
 \ell_r=\lceil r\log_2 3\rceil.
\]
It yields \(2^{S_r}/3^{D_r}\in[H,2H)\) and precisely the favorable phase for the cut. The floor changes that phase by at most \(1/(MH)\), absorbed by the retained arc margin. The bounded cover exponents and sufficiently small \(c_1\) preserve both retained-word central windows. Distinct odd first-landing depths make the matched site sets disjoint. The earlier two-bank argument already identifies the first threshold crossing when even states are included.

### The rational exception is dynamical

The companion bound for \(\alpha=A/(2^\nu3^\mu)\) uses signed rational shadows at a center divisible by the full binary test period. Equal raw clocks and equal odd counts require the two shadows to meet. The positive shadow stays positive, so the negative one must cross zero.

Every odd step removes a ternary denominator factor while one remains. Such a crossing must occur at one of finitely many rational precursors in \((-1/3,0)\), before the shadow becomes an integer. There are no such precursors for \(\mu\le1\). In general the crossing has at most \(\mu-1\) earlier odd steps; its nonzero denominator bound and the nonnegative affine intercept bound its date by \(O_\mu(1+\log H)\). Counting those words gives only \(O_\mu((1+\log H)^\mu)\) possible left sites, even allowing the final clocks to vary. This verifies the stated contrast with a linear supply on every irrational address.

For an actual irrational persistent boundary, the new pairs exclude eventual isolation from all other boundaries. At the recurring dates some nearby crossing must be supplied by roots outside every fixed finite old collection. This still permits continually created subsidiary crossings. The theorem counts many sites of the two colors, not many distinct boundary roots, and establishes no equality of the central endpoint colors.

## Verification and next issue

[Fresh coordinator replay](CHECKPOINT_08_COORDINATOR_REPLAY.json) compiled and separately imported three finite roots with Lean 4.36.0 and warnings as errors. Their printed axiom sets contain only standard axioms. Exact Python replay checked 36 Gaussian-integer insertion cases on 21,360 core-and-mark states and 205 restricted-divisor correlations. These are finite controls; the spectral projection, analytic asymptotics and individual-address arguments remain written proofs.

The cumulative selected finite/algebraic Lean count is **52**. It records local execution, independently of mathematical priority. The earlier cyclic-floor attribution correction remains in force. The full clean-checkout validation is recorded separately.

The two central open issues are now more precise: a physical terminal relation that can use balanced factor independence, and control of the recurring subsidiary crossings around an actual persistent boundary. Neither is supplied by these statistical and matching theorems. Work continues on both, with freedom to change direction.
