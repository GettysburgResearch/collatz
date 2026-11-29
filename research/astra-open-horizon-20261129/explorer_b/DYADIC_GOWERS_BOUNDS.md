# Quantitative Gowers uniformity in both ordinary and logarithmic height

**Written theorem using PR219's native signed renewal estimate.** If \(f:\mathbb N_{>0}\to\{0,1\}\) is invariant under the ordinary shortcut map, write \(c_N=N^{-1}\sum_{n\le N}f(n)\), and on the circle \(\mathbb T=\mathbb R/\mathbb Z\) write \(F_X(t)=f(\lfloor X2^t\rfloor)\) for \(0\le t<1\), \(\mu_X=\int F_X\). For every fixed \(s\ge2\) and \(\epsilon>0\),
\[
 \|F_X-\mu_X\|_{U^s(\mathbb T)}
   \ll_{s,\epsilon}(\log\log X)^{-1/2^{s+2}+\epsilon},                 \tag{1}
\]
\[
 \|f-c_N\|_{U^s[N]}
   \ll_{s,\epsilon}(\log\log N)^{-1/2^{s+2}+\epsilon}.                 \tag{2}
\]
The constants are uniform over the mark, which may vary with the cutoff. Our normalization of \(U^s[N]\) is the usual cyclic zero extension divided by the norm of the interval. The compact-circle result governs rounded multiplicative progressions of ordinary inputs in one octave. The second estimate supplies a rate for the all-order additive conclusion from the companion nilsequence argument. This proof uses the stronger source-qualified spectral input in §2. Its analytic steps are elementary Fourier projections, the geometry of cube vertices and one change of coordinates.

## 1. A circle inequality for the whole Gowers cube

For bounded mean-zero \(F:\mathbb T\to\mathbb C\), \(\|F\|_\infty\le1\), and \(s\ge2\), we claim
\[
 \|F\|_{U^s(\mathbb T)}^{2^s}
 \ll_s \sup_{j\in\mathbb Z}\left(
       \sum_{2^{j-L_s-2}\le |m|\le 2^{j+2}}|\widehat F(m)|^2
        \right)^{1/2},\qquad L_s=s+5.                                \tag{3}
\]
Every annulus in (3) excludes \(m=0\). For a general 1-bounded function one can use \(|\widehat F(0)|^{2^s}\) in addition without subtracting its mean, by the same telescoping proof below. Fixed larger sup norms change only the constants.

Use Haar probability on all tori. Let \(P_j\) be a smooth low-pass with Fourier symbol \(\chi(m/2^j)\) for a fixed real even \(C^\infty\) function \(\chi\) supported in \([-2,2]\), equal to 1 on \([-1,1]\) and between 0 and 1. Its convolution kernel has uniformly bounded \(L^1\) norm, by periodizing the rescaled inverse Fourier transform of \(\chi\). Thus \(P_j F\) is uniformly bounded, and \(P_j F\to F\) in \(L^2\) as \(j\to+\infty\). For sufficiently negative \(j\), \(P_j F\) equals the constant \(\widehat F(0)\).

Write \(\Lambda_s\) for the Gowers cube integral, with its usual conjugation at odd vertices. Telescope the difference between inserting \(P_jF\) at all \(2^s\) positions and inserting \(P_{j-1}F\) at all positions. Each term has a distinguished factor \((P_j-P_{j-1})F\), whose Fourier frequencies have absolute value above \(2^{j-1}\). Every other factor is \(P_j F\) or \(P_{j-1}F\). In each split off \(P_{j-L_s}F\) as a low term and the difference as a band term. Every low frequency has magnitude at most \(2^{j-L_s+1}\). All band terms, including the distinguished one, have bounded sup norm and \(L^2\) norm at most a fixed multiple of the displayed annular energy norm \(E_j\).

A contribution with at most one other band term vanishes. Indeed for nonzero Fourier integral the signed frequencies satisfy
\[
 \sum_{\omega\in\{0,1\}^s}\xi_\omega (1,\omega)=0 .
\]
The conjugations only change signs. If a second band vertex exists, choose it, and otherwise choose an arbitrary other vertex \(\omega'\). Let \(i\) be a coordinate on which \(\omega'\) differs from the distinguished vertex. The linear functional \(z\mapsto z_i-\omega'_i z_0\), with the common base coordinate indexed by zero, vanishes on \((1,\omega')\), has absolute value 1 on the distinguished vector, and has absolute value at most 1 everywhere on the vertex list. It forces the distinguished frequency to have magnitude at most \(2^s2^{j-L_s+1}<2^{j-1}\). This is impossible.

For a remaining term, pick three of its band vertices. Their positions \(x+\omega\cdot h\) are jointly Haar-uniform on \(\mathbb T^3\), because the three vectors \((1,\omega)\) are linearly independent. Indeed the affine line between two distinct Boolean vertices has no other Boolean vertex: a differing coordinate forces the interpolation parameter to be 0 or 1. A full-row-rank integer matrix acts surjectively on the real tori, hence preserves Haar as a probability pushforward. One may even choose a three-column minor of determinant \(\pm1\), as verified by the general finite algebra lemma in `CubeRank.lean`. Bound all other factors in supremum norm. The absolute integral for the three selected factors is the product of their \(L^1\) norms and is \(O_s(E_j^3)\). There are boundedly many terms at each fixed \(s\). Sum the telescoping differences over all \(j\):
\[
 \sum_j E_j^3\le(\sup_j E_j)\sum_j E_j^2\ll_s\sup_j E_j .
\]
The last inequality is Plancherel with finite annular overlap. Passing to the limit in \(\Lambda_s\) is justified by telescoping into \(L^1\) differences and the uniform sup bounds, since each single vertex is Haar-uniform. This proves (3) including its low- and high-frequency boundaries.

## 2. Input in the logarithmic octave

For every sufficiently large integer \(K\) and \(\sqrt K\le k\le K\), PR219 proves, uniformly in \(X\) and the invariant mark,
\[
 \sum_{k\le|\ell|\le K}|\widehat F_X(\ell)|^2
 \ll_\epsilon \sqrt{\frac{\log(K/k)}{\log K}}+
                   (\log K)^{-1/2+\epsilon}.                          \tag{4}
\]
It uses a signed ordinary ternary estimate for the joint parity count and actual terminal state, followed by a size renewal. PR200 supplies, for an absolute \(\alpha>0\), a primitive bound \(\sup_I|\int_I (F_X-\mu_X)|\ll(\log X)^{-\alpha}\) and an analogous counting discrepancy on ordinary subintervals of the octave. It also gives average adjacent variation \(O(1/\sqrt{\log X})\). All intervals in the primitive bound are circle intervals. These are source-qualified prior results. [PR219, moving-band energy](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md) · [PR200, macroscopic rigidity §1](https://github.com/GettysburgResearch/collatz/blob/39918be724038ac550d77c7fc95d17e05251dfc6/research/regularity-rigidity-20261124/continuation/MACROSCOPIC_RIGIDITY.md)

For (3) split at \(K_0=(\log X)^{\alpha/10}\). Below a fixed multiple of \(K_0\), integration by parts gives \(|\widehat F_X(\ell)|\ll (1+|\ell|)(\log X)^{-\alpha}\) for \(\ell\ne0\); the total squared energy there is \(O(K_0^3(\log X)^{-2\alpha})\). Every higher annulus in (3) has a fixed ratio of endpoints depending on \(s\). After integer rounding it satisfies (4) for large \(X\), and its \(L^2\) energy norm is \(O_{s,\epsilon}((\log\log X)^{-1/4+\epsilon})\). Applying (3) proves (1).

For example, choose \((u,v)\) uniformly in the triangle \(u,v\ge0,\ u+(k-1)v\le1\) for fixed \(k\ge3\). At the actual integers
\[
              n_j=\lfloor X2^{u+jv}\rfloor,\quad 0\le j<k ,
\]
the probability of any specified pattern of invariant colors is the product of their respective ordinary octave frequencies, up to \(o(1)\). Different invariant marks may be chosen at each position. To see this, expand the product into constants and centered terms and use the generalized von Neumann inequality for \(k\)-term progressions on \(\mathbb T\). Multiplication by any nonzero integer preserves circle Haar, as needed in the repeated Cauchy–Schwarz proof. The triangle indicator can be approximated in \(L^1(\mathbb T^2)\) by a fixed trigonometric polynomial to any prescribed accuracy. Each character \(e(mu+nv)=e((m-n)u)e(n(u+v))\) is absorbed at the first two positions. Multiplication by a character preserves \(U^{k-1}\) for \(k-1\ge2\), even if the centered factor is at one of these positions. Finally the uniform log-octave mean and ordinary octave mean of a given mark differ by \(o(1)\) according to the same primitive and partial summation. This proves the assertion, including non-palindromic color patterns and any fixed bounded Riemann-integrable sampling weight on the triangle with positive total mass.

## 3. Transport through the change to ordinary height

We supply details to retain a quantitative rate for the discrete conclusion. Fix \(C=2^{s+2}\), an integer. For a large integer \(R\) and \(R\le B\le2R\) consider the physical circle coordinate \(u=n/(CR)\). Put \(I=[1/C,B/(CR)]\), \(\phi(u)=\log_2(Cu)\) on a neighborhood of \([1/C,2/C]\). Thus \(\phi\) is smooth with \(0<c_s<\phi'(u)<C_s\). On \(I\),
\[
 f(\lfloor CRu\rfloor)-\mu_R=(F_R-\mu_R)(\phi(u)),
\]
apart from endpoints of measure zero. Outside \(I\) extend by zero. We estimate the Gowers norm of this function.

Take \(\delta=(\log\log R)^{-2}\). Choose \(0\le w\le1\) smooth supported inside \(I\), equal to 1 except in end strips of total length \(O(\delta)\), with \(\|w\|_{\rm BV}\ll1\) and derivatives through order 2 bounded by \(O_s(\delta^{-2})\). If \(I\) is shorter than the two strips, take \(w=0\). The cube integral changes by \(O_s(\delta)\) after imposing \(w\) in place of \(1_I\), by telescoping the products and using each vertex's uniform marginal.

Write \(F=F_R-\mu_R\), and consider the Fourier coefficients of \(w(u)F(\phi(u))\). At \(|n|\le K_0=(\log R)^{\alpha/10}\), integration by parts using the ordinary-octave primitive and \(\|w\|_{\rm BV}\ll1\) gives a bound \(O_s((1+|n|)(\log R)^{-\alpha})\), also for \(n=0\). Indeed the primitive of \(f(\lfloor CRu\rfloor)-\mu_R\) inside the shell is bounded by the normalized counting discrepancy plus \(O(1/R)\), and counting discrepancy relative to \(\mu_R\) follows by the bounded-variation change of physical and logarithmic measure in PR200. Thus the low spectrum obeys the same energy bound as in §2.

For output frequencies in a fixed-ratio annulus \(|n|\asymp_s K\), retain input frequencies \(|m|\asymp_s K\) in a fixed larger annulus chosen according to the bounds for \(\phi'\). For the retained part, the physical composition operator followed by \(w\) has \(L^2\) norm \(O_s(1)\) by change of variables. Its contribution to the output energy norm is therefore bounded by the input energy norm on that larger annulus. The other modes have kernel
\[
 I_{n,m}=\int_I w(u)e^{2\pi i(m\phi(u)-nu)}\,du,\qquad
 |I_{n,m}|\ll_s \delta^{-2}(1+|m|+|n|)^{-2}.
\]
For these modes the derivative of the phase in the exponent is bounded below in absolute value by a fixed multiple of \(|m|+|n|\); its higher fixed derivatives are \(O_s(|m|)\). Integrating twice by parts proves the displayed bound, with no boundary contribution. Over all \(n\) in the output annulus and all such \(m\), the squared kernel sum is \(O_s(\delta^{-4}K^{-2})\). Cauchy–Schwarz in operator Hilbert–Schmidt norm bounds the output \(L^2\) contribution by \(O_s(\delta^{-2}/K)\). These estimates are first valid for Fourier polynomials and extend to bounded \(F\) by \(L^2\) approximation and the composition bound.

For \(K\ge c_sK_0\) this last error is negligible. The retained energy is \(O_{s,\epsilon}((\log\log R)^{-1/4+\epsilon})\) by (4). Apply (3), including its possible constant mode. Removing \(w\) by the earlier \(O_s(\delta)\) cost gives the bound
\[
  \left\|1_I(u)[f(\lfloor CRu\rfloor)-\mu_R]\right\|_{U^s(\mathbb T)}^{2^s}
       \ll_{s,\epsilon}(\log\log R)^{-1/4+\epsilon} .                  \tag{5}
\]

## 4. Return to the ordinary integer norm

Set \(M=CR\) and on \(\mathbb Z/M\mathbb Z\) let \(a(n)=1_{[R,B)}(n)(f(n)-\mu_R)\), for integer endpoints (round \(B\) if necessary). Lift it to a circle step function \(a(\lfloor Mu\rfloor)\). In a random continuous cube decompose each parameter into its integer cell modulo \(M\) and its remaining fraction. The integer cells are independent uniform on \(\mathbb Z/M\mathbb Z\), independently of the fractions. At vertex \(\omega\) the continuous floor differs from the ordinary cube vertex by an integer shift between 0 and \(s\), fixed given the fractions. Each ordinary vertex by itself is uniform. The sum of adjacent variations on the support is \(O_s(R/\sqrt{\log R}+1)\), including the two possible jump endpoints. Telescoping the product and bounding the change due to a shift of length at most \(s\) by adjacent variation gives
\[
 \left|\|a\|_{U^s(\mathbb Z/M\mathbb Z)}^{2^s}
      -\|a(\lfloor M\cdot\rfloor)\|_{U^s(\mathbb T)}^{2^s}\right|
      \ll_s(\log R)^{-1/2}.
\]
Equation (5) therefore gives the rate of (1) for this zero-extended integer shell.

To sum shells through \(N\), zero-extend in a circle of size \(M_N=CN\). The unnormalized sum over all cubes supported in a single interval of width \(R\) is independent of the modulus once it exceeds \(2^s R\). Indeed the lift of the base vertex in the interval is unique and each increment has a unique representative in \((-R,R)\) when the single-increment vertex belongs to that same interval. All higher vertices agree with the ordinary affine sums, since their displacement from the base is at most \(sR\), and the modulus is greater than \((s+1)R\). Thus changing the modulus in a single shell from \(CR\) to \(CN\) gives a factor exactly \((R/N)^{(s+1)/2^s}\) in the Gowers norm. The same counting bounds the norm of a constant mark supported on that shell by \(O_s((R/N)^{(s+1)/2^s})\).

Use dyadic integer shells \(R=2^j\), with the top one truncated at \(N+1\); the case of a single top endpoint can be charged separately. The prefix up to \(\sqrt N\) is negligible by the interval cube-count bound, even for an arbitrary bounded mark. The source octave centers obey
\[
 |\mu_R-c_N|\ll (\log N)^{-\alpha}
   +(1+\log(N/R))(\log N)^{-1/2}\qquad(\sqrt N\le R\le N).
\]
This follows by moving between neighboring octaves using PR200's \(O(1/\sqrt{\log R})\) bound for the change in log mean, applying PR200's primitive discrepancy on the remaining comparable-size interval to handle the final non-dyadic ratio, or directly from its all-subinterval estimate for comparable octaves plus dyadic telescoping. More explicitly compare \(c_N\) to \(\mu_{2^{\lfloor\log_2 N\rfloor}}\) using the uniform count discrepancies on all smaller dyadic shells relative to their own means and the geometrically weighted sum of their dyadic changes, just as in PR200 §1. The finitely or geometrically small initial shells are absorbed in the displayed bound (decrease \(\alpha\) if needed). The geometric weights \((R/N)^{(s+1)/2^s}\) make their sum and their sum times \(1+\log(N/R)\) bounded. The triangle inequality for \(U^s\), the shell estimate, and this centering comparison give (2), since \(\|1_{[N]}\|_{U^s(\mathbb Z/CN\mathbb Z)}\) is bounded above and below by positive \(s\)-dependent constants.

## 5. Relation to full ordinary convergence

If there is another ordinary component, (1) requires every fixed pattern of colors on randomly sampled rounded geometric progressions to have its product frequency, with positive lower bounds for all standard-basin bit patterns under the separately sourced fixed-target density theorem. The comparison concerns varying ratios and varying initial points in the octave. The exact identities of one trajectory still compare one-variable forms along prescribed ratios. Also, after the single exceptional edge \(5\mapsto8\) is allowed, the genuine visit-to-5 indicator satisfies all the imported estimates and both colors have positive lower density. Full ordinary convergence remains open.

**Verification scope.** Local Lean 4.36.0 compiled the general unimodular-minor theorem for three distinct cube vertices. Its statement holds for coordinate types of arbitrary size, so the rank argument is available in each finite cube dimension. The Fourier inequality, coordinate change, number-theoretic inputs and asymptotic conclusions are written mathematics.
