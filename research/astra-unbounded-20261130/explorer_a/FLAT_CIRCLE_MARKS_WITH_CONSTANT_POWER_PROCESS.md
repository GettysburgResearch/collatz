# A nonconstant circle mark with a constant limiting power process

The [stationary prime power theorem](../explorer_b/ALL_POWERS_OF_THE_SAME_PRIME.md) compares finite degree patterns on one actual prime with observations at integer dilations of a common circle coordinate. Could a nonconstant ordinary marginal force edges across every cut in the positive-weight limiting degree process? The following comparison construction answers the analytic part. It includes all fixed degrees, irrational rotations, uniform moving-frequency flatness and dense-subset product-graph mixing. Ordinary Collatz component invariance and exact finite cylinder identifications are additional information.

Fix \(0<\delta<1\) and any countable set of circle rotations \(\mathcal A\), for example all \(\log_2 r\bmod1\) for positive rational \(r\). There are Borel indicators \(f_j:\mathbb T\to\{0,1\}\) such that for normalized Lebesgue measure
\[
 \int f_j\to\delta,\quad \|f_j(d\cdot)-f_j\|_1\to0\quad(d\ge1),
 \qquad \|f_j(\cdot+\alpha)-f_j\|_1\to0\quad(\alpha\in\mathcal A).    \tag{1}
\]
Every finite vector \((f_j(d_1x),\ldots,f_j(d_mx))\) thus converges in law to one Bernoulli-\(\delta\) variable repeated in all coordinates. In contrast, for independent circle vertices \(x_1,\ldots,x_n\), the marks \(f_j(x_u+x_v)\) on any fixed simple graph are asymptotically independent Bernoulli-\(\delta\) variables. One can impose arbitrary varying bounded vertex weights and the error is uniform in these weights. The log-circle sum here represents multiplication of independent physical factors.

### A direct construction

Take increasing finite degree sets and rotation sets exhausting the specified lists. For current degrees, let \(S\) be the products of all their prime factors with exponents independently in \(0,\ldots,L-1\). Making \(L\) large gives \(|dS\mathbin\triangle S|/|S|\le\varepsilon^2\) for every current \(d\), since multiplication just translates the exponent box by a fixed vector. Write
\[
           P(t)=\sqrt{2/|S|}\sum_{s\in S}\cos(2\pi s t).
\]
It has mean zero and variance one. We use a normalized sum \(G(x)=m^{-1/2}\sum_{i\le m}P(a_i x)\). For fixed \(S\), first choose \(m\) so large that the corresponding sum on \(m\) independent uniform circle variables has distribution as close to the standard normal as desired at finitely many specified thresholds. This follows directly by expanding its one-factor characteristic function at zero to second order and raising to power \(m\).

Choose successive positive integers \(a_i\) with arbitrarily large gaps in ratio, also requiring \(a_i\alpha\) extremely close to zero modulo one simultaneously for all current \(\alpha\). Such integers are unbounded by simultaneous pigeonhole approximation, including when all coordinates are rational. The gaps ensure that the law of \(G\) has the same desired finite threshold estimates, to the required tolerance. To check this without a probabilistic independence assumption, bound the relevant threshold functions of the independent sum from above and below by continuous functions with arbitrarily small error in integral. The independent sum has no atoms, since a nonconstant trigonometric polynomial of a uniform variable has no atoms. Approximate those continuous functions on the \(m\)-torus uniformly by trigonometric polynomials of bounded degree \(M\). Choosing \(a_i>M\sum_{k<i}a_k\) precludes any nonzero relation \(\sum n_i a_i=0\) with \(|n_i|\le M\), so their integrals along \((a_1x,\ldots,a_mx)\) equal their product-Haar integrals exactly. The finite preselected approximation thresholds can therefore be attained by increasing the gaps, while still imposing the rotation conditions.

Require also that the frequency sets \(a_i(S\cup dS)\) are disjoint for distinct \(i\) and every current \(d\), which only asks for larger gaps. Orthogonality now gives
\[
                 \|G(d\cdot)-G\|_2^2=|dS\mathbin\triangle S|/|S|.
\]
Uniform continuity of the fixed \(P\) and the finite \(m\) allow the simultaneous rotation approximations to be chosen so that \(\|G(\cdot+\alpha)-G\|_\infty\le\varepsilon\). Choose the Gaussian threshold \(z\) having upper mass \(\delta\). In the finite law approximation use the thresholds \(z,z\pm\sqrt\varepsilon\), with errors tending to zero. Set \(f=1_{G>z}\). For each transformation the probability of crossing the threshold is bounded by the mass within \(\sqrt\varepsilon\) of \(z\) plus the probability that \(G\) moves by more than \(\sqrt\varepsilon\); both tend to zero. Exhausting the tests and taking \(\varepsilon\to0\) proves (1).

### Annulus decay and product graphs

Let \(h_j=f_j-\int f_j\). Then
\[
  \sup_{R\ge1}\;\sum_{R\le |k|<2R}|\widehat h_j(k)|^2\longrightarrow 0. \tag{2}
\]
Indeed if an annulus carried a fixed positive amount along a subsequence, its doublings by \(2^i\) would each carry at least this mass up to \(o_i(1)\): compare \(h_j\) there with \(h_j(2^i\cdot)\), whose even-frequency embedding puts the old mass exactly in the doubled annulus. Indicator \(L^1\) convergence in (1) implies \(L^2\) convergence for every fixed \(i\). As many fixed doublings as desired give disjoint annuli, contradicting Parseval. In particular all nonconstant Fourier coefficients vanish uniformly, even on moving frequency indices. Every fixed smooth, strictly monotone chart with derivative bounded away from zero on a compact interval also has
\[
                \sup_{\xi\in\mathbb R}\left|\int h_j(t)g(t)
                           e^{2\pi i\xi\phi(t)}\,dt\right|\to0         \tag{3}
\]
for smooth compactly supported \(g\) there. For bounded \(\xi\) use the preceding Fourier decay and uniform smooth approximation. For \(|\xi|\to\infty\), the Fourier coefficients of the smooth oscillatory test outside \(c|\xi|\le |k|\le C|\xi|\) are \(O((|k|+|\xi|)^{-2})\) by twice integrating by parts with the derivative gap. The finitely many dyadic annuli on the band give \(o(1)\) by (2), Cauchy–Schwarz and the uniform \(L^2\) bound for the test. This is the same moving-band argument used for the true polynomial charts. [Selected physical charts](PRIME_SUMMANDS_WITH_PRESCRIBED_TRAJECTORIES_AT_EVERY_TOTAL.md).

For bounded functions \(|u|,|v|\le1\),
\[
         \left|\iint u(x)v(y)h_j(x+y)\,dxdy\right|
                  \le\sup_k|\widehat h_j(k)|
\]
by expansion and Cauchy–Schwarz. For a simple graph replace each prescribed edge indicator \(f_j\) or \(1-f_j\) in turn by its mean. Conditional on all other vertices, every remaining factor involving either endpoint is a function of just one of these two endpoints. The displayed uniform bound controls the replacement, including arbitrary bounded vertex weights. This proves the asserted graph conclusion.

Thus even all positive-weight degree patterns can stay inside single-color blocks while every simple factor-product graph has its full independent pattern law. In particular a stationary degree flow with positive marginals has no formal obligation from these estimates to have connected **positive-weight** support. The construction acts on a circle and supplies no integer trajectories. PR225 gives a separate integer-label calibration preserving exact doubling and squaring, density-one forward-edge agreement and large sublists in every square gap; global agreement on all the intervening actual orbit edges remains a stronger property. [PR225, endpoint-list calibration](https://github.com/GettysburgResearch/collatz/blob/95836ea73ef61280f52a2978dfa407dec1fd9426/research/astra-open-range-20261130/explorer_c/OWN_GAP_ENDPOINT_LIST_CALIBRATION.md) · [actual finite dictionary obstruction](FINITE_POWER_DICTIONARIES_AND_BOUNDED_RETURNS.md).
