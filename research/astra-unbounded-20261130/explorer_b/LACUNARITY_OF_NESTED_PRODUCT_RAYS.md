# Nested products on independent factor rays must make very large jumps

Take two independently sampled natural inverse rays from fixed nonperiodic odd units \(a,b\), or independent canonical inverse rays at fixed positive odd unit roots. The [pathwise product theorem](PRODUCTS_ON_TWO_INDEPENDENT_ORDINARY_INVERSE_RAYS.md) supplies an actual third inverse ray from any fixed odd unit \(c\), passing through a sequence \(z_j=x_j y_j\) of literal products of vertices on the two given rays. For all three paths consider total odd counts and shortcut clocks back to their own fixed roots. Write \(L_j=\log z_j\), and suppose the two factors are log-balanced, \(\log x_j,\log y_j=(1/2+o(1))L_j\). Suppose also that the raw clock of \(z_j\) to \(c\) is \(O(L_j)\). The clocks on the natural factor rays have this order automatically. The third-ray law can be arbitrary. We allow a finite initial periodic segment at a canonical root, and take a simple third ray or a fixed finite initial segment followed by a simple one.

For a vertex \(n\) on a ray rooted at \(r\), let
\[
 C_r(n)=\log r-\log n+t_r(n)\log2-k_r(n)\log3
\]
be the actual finite log correction. These are the sums of \(\log(1+1/(3u))\) over the \(k_r(n)\) odd departures. On a simple inverse ray they increase to a finite \(C_r^\infty\). Suppose the third ray at its selected nodes has, for some \(\theta>0\),
\[
 C_c^\infty-C_c(z_j)\ll z_j^{-\theta+o(1)}.                          \tag{1}
\]
For the two fixed factor rays, with probability one, **every** such nested product sequence obeys
\[
       \limsup_{j\to\infty}\frac{\log\log z_{j+1}}{\log z_j}
                     \ \ge\ \frac{\min(\theta,1/2)}{\kappa}>0,         \tag{2}
\]
where \(\kappa\) is any fixed exponent making the two-log lower bound below valid. In particular no such sequence can have all its next product heights bounded by a fixed power of the current product. Infinitely often it needs at least a stretched exponential of that current height. The construction in the pathwise theorem can be required to satisfy (1) with \(\theta=1\). Thus this scale separation coexists with the actual abundance of products on prescribed pairs of ordinary rays.

## The arithmetic of the residual limit

The stationary-ray formula on the natural or canonical factor rays is
\[
   x=B_a 2^{t_a(x)}3^{-k_a(x)}+O_\omega((k_a(x)+2)^{C_\omega}),
       \qquad \log x\sim k_a(x)\log(4/3)
\]
on each nonperiodic tail, with the finite initial transformations absorbed into the root normalization. The finite factor mark \(C_a(x)\) therefore differs from \(C_a^\infty=-\log(B_a/a)\) by \(O_\omega((\log x)^{C_\omega}/x)\). The same holds at the second factor. The sum \(C_a^\infty+C_b^\infty\) has an absolutely continuous real law. Every finite simple-segment log correction and every limit on a simple ordinary ray belongs to a common compact Lebesgue-null set \(K\). A fixed finite prefix merely translates the tail set by its correction. Countably many such possible translations preserve nullity. These two facts concern the **entire** prescribed factor rays and **all** possible simple third-ray limits, respectively. [Ordinary stationary-ray formula](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md) · [PR224 convolution theorem and universal carrier, equation (5)](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md)

Let \(\Gamma=\mathbb Z\log2+\mathbb Z\log3\). Off one null event for the two factors, no possible edge limit can make
\[
             \lambda=C_a^\infty+C_b^\infty-C_c^\infty-\log(ab/c)
                              \quad\text{belong to }\Gamma.             \tag{3}
\]
This is immediate by covering \(K+\Gamma+\log(ab/c)\) and the possible finite-prefix translates. It holds simultaneously at every integer \(c\) and in any recursively chosen edge ray. By the identity \(z_j=x_j y_j\) the finite approximants
\[
 \lambda_j=(t_a(x_j)+t_b(y_j)-t_c(z_j))\log2
              -(k_a(x_j)+k_b(y_j)-k_c(z_j))\log3
\]
satisfy, with \(\theta_0=\min(\theta,1/2)\),
\[
            |\lambda-\lambda_j|\ll_\omega \exp[-(\theta_0-o(1))L_j].
                                                                         \tag{4}
\]
Their two integer coefficients have size \(O_\omega(L_j)\). In particular the limit \(\lambda\), although it is outside the countable group, is in a set of Hausdorff dimension zero. For integer \(n\) there are \(O(n^2)\) candidate integer coefficient pairs of height at most \(n\), and near (4) the required interval radii are \(O(e^{-c_1 n})\) with \(n\) an integer multiple of \(\lceil L_j\rceil\). Take countable unions over clock constants and positive precision constants. Every positive Hausdorff power of the resulting limsup cover is summable.

For any distinct integer pairs \((p,q),(p',q')\), the two-log estimate gives
\[
 |(p-p')\log2-(q-q')\log3|
       \gg (2+|p-p'|+|q-q'|)^{-\kappa}.                              \tag{5}
\]
This is the fixed algebraic logarithms \(2,3\) specialization of Matveev's Corollary 2.3, where all heights and the number field are fixed and the remaining cost is linear in \(\log(eB)\). Unique factorization ensures the linear form is nonzero. We need only finiteness of \(\kappa\). [Matveev, *An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II*, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314)

The pairs giving successive approximants change infinitely often by (3)–(4). Physical height need not be monotone in the outward order. Partition the selected indices into maximal consecutive blocks of a constant \(\lambda_j\). Each block is finite. Write \(m_n,M_n\) for the minimum and maximum of \(L_j\) in the \(n\)th block. The unique integer coefficient pair of this block value has size \(O_\omega(m_n)\), by evaluating at a minimizing index, while (4) at a maximizing index approximates \(\lambda\) within \(\exp[-(\theta_0-o(1))M_n]\) up to the fixed path constant. The products occur at increasing depths on a simple tail, so their distinct ordinary heights tend to infinity and \(M_n\to\infty\). Infinitely many neighboring blocks satisfy \(M_{n+1}\ge M_n\). Compare their two distinct block values by (5) and the two approximations. At these boundaries
\[
       \kappa\log(2+\max(m_n,m_{n+1}))
             \ge(\theta_0-o(1))M_n-O_\omega(1).
\]
Since \(m_n\le M_n\), the *next* minimum must be at least \(\exp[(\theta_0/\kappa-o(1))M_n]\). At the transition date \(j\), one has \(L_j\le M_n\) and \(L_{j+1}\ge m_{n+1}\). This proves (2) without a monotone-height assumption. The argument requires a jump at infinitely many transitions, not at every selected vertex.

There is also an arithmetic conclusion on the ratio \(e^\lambda\). If it were algebraic and multiplicatively independent of \(2,3\), Matveev's same Corollary 2.3 applied to three fixed logarithms would give \(|\lambda_j-\lambda|\gg_\lambda(2+L_j)^{-C_\lambda}\), contradicting (4). If it were algebraic and multiplicatively dependent on \(2,3\), some nonzero integer \(d\) would have \(d\lambda\in\Gamma\). Then \(d(\lambda_j-\lambda)\) is a nonzero two-log form by (3), and (5) gives the same contradiction. Thus \(e^\lambda\) is transcendental. The statement concerns this ratio of three real ray boundary values, not the ordinary integer vertices.

## Achieving the endpoint accuracy and what it costs

There is an absolute \(\eta_0>0\) for which *any* simple positive odd orbit segment with all departing odd vertices greater than \(M\) has total log correction \(O(M^{-\eta_0})\) for \(M\) large. For example take any \(\eta_0<1-H_2(\log_3 2)\), with \(H_2\) the binary entropy function. In each octave \([2^s,2^{s+1})\), the number of distinct sites on a simple shortcut segment is at most \(s^2+2^{86}2^{s H_2(\log_3 2)}\): exclude its last \(s^2\) dates and use injectivity along the simple path after the remaining \(s^2\) steps and the translated-interval image bound. Summing this divided by \(3\cdot2^s\) gives the stated power tail. The same estimate holds on arbitrary finite subsegments of a nonperiodic inverse ray, and hence for their limits. [PR224 detailed derivation from Weaver 28](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md)

In particular if all subsequent outward vertices exceed \(z_j\), (1) already holds with \(\theta=\eta_0\). In the construction choose its permitted \(A>1/\eta_0\). All subsequent outward odd departures exceed \(z_j^A\), so that sequence satisfies (1) with \(\theta=1\). Its next scale is chosen after the current edge targets and can be extremely large. No effective uniform hitting time for this adaptive choice follows from the almost-sure recurrence.

A bounded native-grade difference on a log-balanced nested sequence would keep the integer time difference bounded as well by the finite correction identity, since the correction sums and initial roots are bounded. Equation (3) already rules this out. PR224 proved this qualitative carrier obstruction before the present sequence construction, and a separate concurrent argument studies a quantitative barrier even for nonnested instantaneous products. Equation (2) uses additional endpoint accuracy along a **single nested edge ray** to compare two successive small divisors. No transfer from the selected edge ray to an independent natural edge law is made. These conclusions apply equally when all roots are in the standard component, and they do not settle convergence.
