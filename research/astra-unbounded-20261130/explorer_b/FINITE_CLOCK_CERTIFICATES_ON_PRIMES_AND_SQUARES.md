# A finite, one-sided clock certificate on each prime and its own square

For a positive integer \(x\) and finite raw horizon \(h\), observe the first \(h+1\) positive shortcut states, including \(x\). Let \(t_h(x)\) be the earliest date of the smallest observed state, and let \(k_h(x)\) count odd departures strictly before that date. Set \(b(p)=\lfloor\log_2 p\rfloor+1\). For a prime \(p\), independently choose two finite horizons
\[
                          h_1\ge 5b(p),\qquad h_2\ge 10b(p).
\]
With \((t_1,k_1)=(t_{h_1}(p),k_{h_1}(p))\) and \((t_2,k_2)=(t_{h_2}(p^2),k_{h_2}(p^2))\), form the rational
\[
                   D(p;h_1,h_2)=2^{t_2-2t_1}3^{2k_1-k_2}.              \tag{1}
\]
Call \(p\) successful if **some** such finite pair gives \(D\le 3/2\). This is a computably enumerable set: each proposed pair is checked entirely by finite iteration and integer comparison. The two trajectories need not meet or visit 1. For example \(p=167\), \((h_1,h_2)=(40,80)\) gives observed minima 5 and 91, their clock pairs \((40,22),(59,32)\), and \(D=531441/2097152\).

The following are equivalent, using the written source-qualified inputs below:

1. Every ordinary positive integer reaches 1.
2. The upper limit over prime octaves \((P,2P]\) of the proportion of successful primes is 1.

If a counterexample exists, in **every** sufficiently large prime octave a fixed positive fraction has \(D>27/16\) at **every** pair of admissible finite horizons. Conversely, under complete convergence every prime has some finite certificate with \(D<4/3\). In particular it would suffice to bound the proportion with \(D>3/2\) at the two minimal admissible horizons by \(o(1)\) along any subsequence. Necessity for such preassigned finite horizons does not follow. The density-one supply of certificates is open.

There is substantial slack if the published computation through \(2^{71}\) is imported: one can replace \(3/2\) by \(2^{70}\) throughout (2). The entire condition on a successful pair then becomes
\[
          (t_2-2t_1)-(k_2-2k_1)\log_2 3\le70.
\]
No floating-point calculation is needed: compare the two integer monomials after clearing all negative exponents. This computational-floor enlargement is optional. [Bařina, published finite verification through \(2^{71}\), §6](https://doi.org/10.1007/s11227-025-07337-0)

## Supported edges already reach their actual minima by the horizon floors

Use the [exact prime-square stationary-flow proof](EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md) with one modification. For the physical prime edge \((i,j)\) count only primes for which both true first global minimum dates are at most \(5b(p)\) and \(10b(p)\), respectively. These restricted edge counts may be used in its support implication with the same ordinary minimum marginal. Here are the needed details on clock tightness and normalization.

At fixed degrees 1 and 2, take the [coherent calendars and curved-residue comparison](ONE_PRIME_AND_A_DIFFERENT_DEGREE_POWER.md) with any fixed sufficiently small \(\beta<.01\). At a positive reference-cylinder correlation threshold \(\epsilon\), the simultaneous masked good region on the circle has measure bounded below by a fixed positive number after the residue mass is fixed. On this region its integer bases are \(v_d=\lfloor X2^{\{du\}}\rfloor\), \(X=P^{\beta+o(1)}\). Remove points where the true first minimum date \(t(v_d)\) exceeds \(2\mu\log X\) for either arm, where \(\mu=(\log 2-(\log3)/2)^{-1}<7\). The ordinary first-global-minimum clock law gives \(t(n)/\log n\to\mu\) in ordinary probability; each one-dimensional circle marginal of the base is log-uniform on its octave and thus bounded by a constant times its ordinary counting marginal. The removed measure is \(o(1)\) and is paid **after** all fixed test, mask and tolerance constants, without conditioning an ordinary limit on a moving event. Its indicator is constant on the same integer base cells, so the number of prime intervals is still \(O(X)\). The short-interval sieve and the per-fibre retention are unchanged. [Ordinary first-minimum clock law and earlier verification scope](TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md) · [Leen, primary ordinary descent-clock result](https://doi.org/10.5281/zenodo.23269488)

On every retained physical prime arm of degree \(d\), the native date is \(t_d=(d-\beta)\mu\log P+O(1)\); folding costs a bounded number of ticks and counted fusion costs at most \(b=\lfloor\eta\log_2 X\rfloor\). All states before the merger, including those of the folded marked base, lie above the fixed exceptional height containing both tested minima. Hence the actual first minimum of the original arm is reached within \(t_d+O(1)+b+t(v_d)\) steps. For fixed \(\eta<.01\) this upper bound is at most \((d\mu+(\mu+.02)\beta+o(1))\log P\). Since \(5/\log2>7.20\), \(\mu<7\) and \(\beta<.01\), it is below \(5d b(p)\) at both degrees for large \(P\). Thus the positive-correlation implication applies to the restricted true edges. The same diagonal and ordinary tightness argument gives the stationary support, including its positive finite cycles at every positive-marginal node along every prime-octave subsequence. This upgrade uses a one-arm ordinary time limit only on the unselected folded-base marginal.

## A fixed gap in a function of the four clocks

For the true first minimum \(m(x)\), let \(t,k\) be its raw and odd clocks. Put \(H(x)=x3^k2^{-t}\). The path preceding the first minimum is simple with all input states greater than 1, including the empty-path convention. The physical multiplicative residue \(\rho\) satisfies \(m(x)=H(x)\rho\), with \(1\le\rho<4/3\) by the finite-path bound. Thus
\[
                         3m(x)/4<H(x)\le m(x).
\]
[Nikzad, Frinkle and Bagherzadeh, Theorem 2.22, primary manuscript](https://hexagonmath.org/pdf/2611.00033v1)

At true clocks the identity \(D=H(p)^2/H(p^2)\) is exact. In particular when both inputs reach 1, \(D<4/3\); choose both horizons sufficiently large to witness this using their finite prefix minima. More generally if the prime itself has reached 1, the companion prefix may stop at any allowed horizon: its own first observed minimum prefix is simple and gives \(H_{h_2}(p^2)>3/4\).

Under any counterexample, take a nonstandard ordinary minimum of positive mass as in the flow proof. Along any limiting subsequence of the restricted edges it lies on a positive cycle. Let \(i\) be the largest minimum on that cycle and let \(i\to j\) be an outgoing edge of the cycle, so \(j\le i\). Then \(i>1\), and in fact \(i\ge3\) since any even global minimum would immediately decrease. At every physical prime on this restricted edge,
\[
                         D>\frac{9i^2}{16j}\ge\frac{9i}{16}\ge\frac{27}{16}.
\]
The restricted edge has both true first minima already reached by the two respective lower horizons. Therefore every subsequent independently chosen pair of prefix horizons has exactly those same clock pairs. Along the extracted subsequence the limiting obstructed proportion is positive. A sequence with obstructed proportion tending to zero would contradict this argument, proving the uniform positive lower for all large octaves. With the additional verified floor, \(i\ge2^{71}\), giving \(D>(9/16)2^{71}>2^{70}\). This proves both equivalences, as well as the analogous necessary and sufficient vanishing upper-tail test at the unknown true minimum clocks themselves. The asymptotic and analytic results are written proofs, with no local formalization of this theorem. The displayed numerical example has a [finite exact replay](check_prime_square_clock_certificate.py).

## The optimal square horizon and the diffusive time boundary

The threshold test has a monotonicity simplification. At the earliest running minimum, put \(H_h(x)=x3^{k_h}2^{-t_h}\). As \(h\) grows, the minimum is nonincreasing and the residue product accumulated up to its first date is nondecreasing. Thus \(H_h(x)\) is nonincreasing. Equation (1) equals \(H_{h_1}(p)^2/H_{h_2}(p^2)\). The best admissible square horizon is **always its smallest allowed value**. One need only simulate the square once and then search along the prime. Any specified finite lower bound on the prime horizon can be used in this one-arm search, since a found inequality persists along the prime. The upper-density-one certificate is still open.

In fact the fast-edge support proof works, for any fixed \(A>0\), with even the earlier square floor \(\lfloor2\mu\log p-A\sqrt{\log p}\rfloor\) (take the maximum with zero for small inputs). Here are the changes needed to retain a genuinely positive fraction, rather than infer early attainment from a first-order time limit. On each selected base residue after the \(b\)-step transport, test the pair of labels \(m=i\) and \(t\in I\) where \(I\) is a common finite integer interval. In comparison (2) of the two-curve proof, this means testing \(m(v)=i,t(v)-b\in I\) at the initial base and \(m(w)=i,t(w)\in I\) at its compared unselected reference input. All constants in the proof remain uniform over \(I\): every translation or resonant comparison counted-fuses at equal raw dates above the fixed tested minimum, so the two first-minimum dates are **exactly equal** on a successful comparison when the minimum is \(i\). The single initial \(b\)-step transport accounts for the subtracted \(b\). Both labels are false at inputs with a different minimum. Smoothing after this replacement still acts on a bounded function and has the same Lipschitz bound. At correlation threshold \(\epsilon\) choose
\[
                I=\{t:|t-\mu\log Z|\le C_\epsilon\sqrt{\log Z}\}.
\]
The ordinary centered first-minimum clock tightness cited above gives less than \(\epsilon/8\) loss on each *unselected* reference marginal, for every large \(Z\). This is fixed before imposing a rare binary mask.

Use a positive all-arm mask by \(b_1=\lfloor b/2\rfloor\) instead of by \(b\), with the same rectangle and adjusted fixed horizon constant. Keep a positive fraction whose first \(b_1\)-step grade differs from \(b_1/2\) by at most \(C\sqrt L\), \(L=\log P\), by the binomial tail after fixing that mask. On each retained residue its remaining \(b-b_1\) native parity bits are fair on uniform lifts, since its affine slope in the unused digits is odd. Thus for *any* fixed \(W>0\) one may retain a positive density of final \(b\)-bit residues whose total grades are within \(\delta\sqrt{\log X}\) of \(J=\lfloor b/2-W\sqrt L\rfloor\). Indeed the required binomial interval has a fixed positive standardized width and centers in a fixed bounded standardized range, uniformly in the retained earlier grade. The lower constant may be arbitrarily small as a function of \(W\). The earlier counted mergers persist. Choose \(W\) before this final mask mass is used, and the per-residue tolerance before the mask as in the original proof.

For successful physical arms, \(t(p^d)=t_d+l_d+t(v_d)\), since the two folded paths merge at equal raw dates strictly before the tested minimum, with the same continuation. Thus
\[
 t(p^d)\le t_d+l_d+b+\mu\log Z+C_\epsilon\sqrt{\log Z}.
\]
The coherent calendar gives \(t_d+\mu\log X=d\mu L-\mu R\log3\sqrt L+O(1)\). Also \(\log Z=\log X-\nu b+(J-b/2)\log3\) and \(\mu\nu=1\). Since \(\log Z\ll L\) uniformly in large \(P\) for each fixed \(W\), with an absolute leading coefficient bound, a sufficiently large fixed \(W\) makes the last display at most \(d\mu L-(A+1)\sqrt L\) at both degrees. Translating from \(P\) to \(p\in(P,2P]\) costs \(O(1)\) in the leading time. This recovers the positive-edge implication for the accelerated floors, followed by exactly the same stationary cycle argument. Neither the prime frequencies nor the constants are uniform as \(A\to\infty\).

A sufficiently early moving floor gives a contrasting unconditional calculation. For any specified exponent \(a\), take a sufficiently large fixed \(C_a\) and truncate the square at \(h=\lfloor 2\mu\log p-C_a\sqrt{\log p\log\log p}\rfloor\). On all but \(O_a((\log P)^{-a})\) of primes, every square state through this horizon exceeds \(\exp(c\sqrt{L\log L})\). Indeed the PR225 physical first-passage estimate puts its first polylog crossing within \(C'_a\sqrt{L\log L}\) of \(2\mu L\); before it the true grade differs from half the raw date by at most \(C''_a\sqrt{L\log L}\). The positive leading term then bounds every preceding state below in size by \(\exp((\nu C_a-C''_a\log3-o(1))\sqrt{L\log L})\); take \(C_a\) large enough for both estimates. Meanwhile the root reaches \(L^{G_a}\) or below by its usual first-passage window, on the same high-probability event. Its running \(H\) thereafter is at most \(L^{G_a}\), while the square's running \(H_h\) exceeds three quarters of the just-established lower bound by the simple-path residue estimate. Thus this earlier test already succeeds with \(D=o(1)\) outside that small exceptional fraction, even without a convergence hypothesis. It cannot simply replace the fixed-diffusion-shift horizon in the equivalence. [PR225, physical log-power first-passage and entire grade bounds (2)](https://github.com/GettysburgResearch/collatz/blob/fae32cf16e6708c33267b43f3e8ac29fa8c28b01/research/astra-open-range-20261130/explorer_c/PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md)
