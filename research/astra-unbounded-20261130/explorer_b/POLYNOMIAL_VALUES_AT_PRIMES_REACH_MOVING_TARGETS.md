# Every fixed positive-leading polynomial on prime parameters reaches every ternary-unit target

Let \(F\in\mathbb Z[X]\) have degree \(d\ge1\) and positive leading coefficient \(a\). Fix a nonempty open interval \(I\subset(1,2)\). There exist \(c,\xi,C,P_0>0\), depending only on \(F,I\), such that for \(P\ge P_0\) and every positive \(y\le P^\xi\) coprime to three,
\[
 \#\left\{p\in PI:\ p\ {\rm prime},\
              F(p)\text{ first enters }[1,y]\text{ at }y\right\}
                          \ge c\,\frac{P}{y\log P}.                     \tag{1}
\]
The first-entry time \(s\) of every counted \(n=F(p)\) and its native odd count \(q\) may also satisfy
\[
       |s-\log(n/y)/\nu|+|q-s/2|\le C\sqrt{\log P},\qquad
       0\le y-3^q2^{-s}n\le C,\quad \nu=\log2-\tfrac12\log3.          \tag{2}
\]
In particular the least prime parameter \(p\) with \(F(p)\) visiting \(y\) is \(O_{F,I}((1+y)^{1/\xi})\). Eventual positivity suffices, regardless of the values at the finitely many small parameters. No coprimality condition on the polynomial's coefficients or its nonzero values is used.

One may require **a fixed finite family** \(F_1,\ldots,F_m\) of positive-leading integer polynomials with the **same degree and the same leading coefficient** all to make this first entry on the very same prime \(p\). They have a literal common state and equal total odd counts at the same raw clock before the final passage to \(y\). Thus the same \(s,q\) work throughout (2). Bounds now may depend on the family. Examples include all fixed shifts \((p+h_i)^d\), or \(p^2,\ p(p+2),\ (p+2)^2\). Only \(p\) here is required prime. The earlier [consecutive-prime table](CONSECUTIVE_PRIME_PRODUCT_TABLES.md) imposed stronger prime constraints for the degree-two clusters there.

A consequence for every such single \(F\) is that universal positive Collatz convergence is equivalent to upper relative density one of convergence for the sequence \(F(p)\), counted by prime parameters. A nonconvergent orbit contains an odd ternary unit \(y\), and (1) on each octave excludes upper density one. In particular it would suffice to settle convergence for upper density one of prime **cubes**, or prime \(d\)-th powers for any fixed \(d\). No such density-one input is supplied here. PR225 already proves the linear and square moving-target cases; its [prime-square recurrence dimension calculation](https://github.com/GettysburgResearch/collatz/blob/6d37e50d8745e268e08ea7b6914dfa11c91db590/research/astra-open-range-20261130/explorer_b/INVERSE_RAYS_THROUGH_PRIME_SQUARES.md) concerns a further inverse-ray question. Its [universal square-agreement criterion](https://github.com/GettysburgResearch/collatz/blob/2b5b4ef5f0e868bd48cead905c792fa9b3715ccf/research/astra-open-range-20261130/explorer_b/FULL_SQUARE_CRITERION.md) requires a *joint* fate assertion about a source and its square. The fixed-common-degree result here does not imply that assertion.

## Binary tests on a genuine long prime-parameter fibre

Take \(\gamma=\min(.02,1/(20d))\), \(L=\log P,\ t=\lfloor(d-\gamma)L/\nu\rfloor,\ k_*=\lfloor t/2-R\sqrt L\rfloor,\ \alpha_*=3^{k_*}2^{-t}\) and \(U=\alpha_*aP^d=P^{\gamma+o(1)}\). Base the family on its common leading monomial \(a x^d\), with cell \(v\le\alpha_*a x^d<v+1\) inside \(PI\). Its parameter length is \(\asymp P/U\). The prime comparison below holds also on **every subinterval** \(J_0\) of \(PI\) of length \(M\asymp_{\epsilon}P/U\) between \(\epsilon P/U\) and \(C_0P/U\), for any fixed \(\epsilon,C_0>0\). In particular it holds before the actual polynomial values or prime fates are selected. Uniform short-interval PNT gives \((1+o(1))M/L\) primes on every such interval. The displayed exponent of its length exceeds \(17/30\) with a fixed margin. If it exceeds the upper exponent \(0.99\) in the quoted short-PNT formulation, partition into equal intervals of lengths between \(P^{.97}\) and \(P^{.98}\); this covers the entire interval with bounded-ratio equal lengths and retains uniformity. [Guth and Maynard, Corollary 1.3 and §13.2](https://doi.org/10.4007/annals.2026.203.2.6)

First consider the distribution of \(F(p)\bmod 2^{b}\), \(b=\lfloor L/4\rfloor\). The actual primes on \(J_0\), normalized by \(M/L\), satisfy a uniform upper bound per input residue \(p\bmod2^b\) by \(C2^{-b}\). This is Brun–Titchmarsh and \(2^b\le P^{.174}\) while \(M\ge P^{.97}\) for large \(P\). For the polynomial output an everywhere bounded density relative to uniform binary residues is unnecessary and can fail. Fix any small tolerance \(\delta>0\). Under fair input digits, \(\Pr(v_2(F'(p))>V)\) tends to zero as fixed \(V\to\infty\), uniformly using \(d,v_2(da)\). This follows by Lagrange interpolation on any \(d\) separated occupied residues in the proof of [polynomial fusion, (3)](POLYNOMIAL_FUSION.md). For \(d=1\) the derivative has constant finite valuation. Choose a single \(V\) so the exceptional prime fraction is at most \(\delta\), using the input Brun–Titchmarsh bound. On all other input strata, Taylor expansion at fixed \(r\bmod2^{v+1}\) reads
\[
 F(r+2^{v+1}z)=F(r)+2^{2v+1}\big(cz+2Q(z)\big),\qquad
      v=v_2(F'(r))\le V,\quad c\ {\rm odd}.
\]
The bracket permutes every binary ring. So the total good-strata output measure of any test is at most \(C2^{2V+1}\) times its fair output probability, uniformly in \(P\). The exceptional \(\delta\) is paid just once for the initial block, unioning its grade and intercept failures; it is never paid at subsequent clocks. The same construction can be performed for a fixed finite family with the individual \(\delta\)'s summable below the prescribed total error.

At a later deterministic clock \(L/5\le s'\le t\), let \(|k-s'/2|\le3R\sqrt L/4,\ \alpha=3^k2^{-s'},\ Z=\alpha a P^d\). For \(h\le c_0\min(L,t-s')\), \(B'=2^h\), every residue subset \(E\) of density \(\rho\) satisfies on \(J_0\)
\[
 \frac{\#\{p\ {\rm prime}:\lfloor\alpha F(p)\rfloor\bmod B'\in E\}}
                {M/L}\le C_F \rho+O_{F,\epsilon,R,A}(L^{-A})           \tag{3}
\]
for every fixed \(A\). The main constant is independent of \(\epsilon\) and \(R\). First count all integer parameters in \(J_0\) divisible by arbitrary \(l\le P^{c_1}\); \(c_1,c_0>0\) are sufficiently small fixed constants depending on \(d\).

For \(Z<P^{3/4}\), the real range under \(\alpha F\) has length \(\asymp_{\epsilon,C_0,F} Z/U\), by \(F'(x)\asymp_{F,I}P^{d-1}\). It is monotone here and the inverse Jacobian varies by relative \(O_{F,C_0}(1/U)\) (constant derivative when \(d=1\)). Uniform real density differs from \(\rho\) by \(O_{F,\epsilon}(1/U+B'U/Z)\). The grade margin gives \(\log(Z/U)\ge\nu(t-s')+(R/4)\log3\sqrt L-O(1)\), hence \(B'U/Z\ll e^{-c_R\sqrt L}\) for \(c_0\log2<\nu/2\). Counting the \(l\)-multiples on each preimage interval of a successful grid cell adds relative error \(O_{F,\epsilon}(l/M+l Z/P)\), a negative power of \(P\).

For \(Z\ge P^{3/4}\), apply Erdős–Turán to \(\{\alpha F(lm)/B'\}\) on consecutive \(m\) of count \(N=M/l+O(1)\). At Fourier harmonic \(1\le j\le P^{c_3}\), its positive leading coefficient is \(\theta=j\alpha a l^d/B'\). Since \(s'\ge L/5\), for small fixed \(c_1,c_3\) and all large \(P\),
\[
 \theta\le P^{-.01},\qquad
 \theta N^d\gg_{F,\epsilon}\frac {Z}{B'U^d}\gg P^{.65}.
\]
Here \(\gamma d\le.05\); first choose \(d c_1+c_3<.01\), then take \(c_0\) sufficiently small. Constant factors, the last \(o(1)\) in \(\log_PU\), and shifts of the \(m\)-interval do not change these strict power margins. For \(d=1\), the geometric sum is \(O((N\theta)^{-1})\) after normalization. For \(d\ge2\) apply Dirichlet approximation at denominator ceiling \(N^d/P^{.005}\). It gives a reduced \(a'/q'\) with \(|q'\theta-a'|\ll P^{.005}/N^d\) and \(q'\le N^d/P^{.005}\). The numerator cannot vanish by the lower bound on \(\theta N^d\). The small upper bound on \(\theta\) forces \(q'\gg P^{.01}\). The approximation is within \(1/(q')^2\) by the usual integer choice of Dirichlet ceiling (take its floor before the construction). Translating the parameter interval leaves the leading coefficient unchanged. Weyl's inequality gives a normalized bound
\[
 O_{\epsilon',d}\big(N^{\epsilon'}
       ((q')^{-1}+N^{-1}+q'/N^d)^{2^{1-d}}\big)=O_d(P^{-\delta_d})
\]
for fixed sufficiently small \(\epsilon',\delta_d>0\). No estimate of the lower coefficients modulo one is involved. Choose \(c_0\log2\) smaller than a fixed fraction of both \(\delta_d,c_3\); summing the interval discrepancy over \(\le B'\) grid cells still saves a power uniformly. [Wooley, *Translation invariance, exponential sums, and Waring's problem*, Theorem 7.1](https://www.math.purdue.edu/~twooley/publ/2014icm.pdf)

In both regimes the exact multiples count is \((M/l)(\rho+O_{F,\epsilon,R}(e^{-c\sqrt L}))+O(1)\). Expand a one-dimensional Selberg upper square at level \(P^{c_1/4}\), so its two divisor indices have lcm within the allowed range. The signed harmonic main factor is \(O(1/L)\); the sum of absolute divisor weights divided by the lcm is \(O(L^C)\), and rounding costs \(O(P^{c_1/2}L^C)\). These give (3) after division by \(M/L\). The proof uses the same explicit nonnegative majorant as the PR225 square case. [PR225 binary-grid Selberg calculation, §2](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

## A common ordinary landing

The initial domination after the one discarded critical fraction and (3) for all prospective later grids give precisely the hypotheses of the PR225 shrinking-block grade and offset scan. Choose its initial tolerance per polynomial and discard \(\delta\) first, with total over the finite family below \(1/20\). The finite constant \(2^{2V+1}\) is absorbed in the initial raw-word tail tolerance and in the intercept union error \(O(L^{2-D_0})\). The later model constants and shrinking clocks are independent of \(R\). Choose the late failure tolerance so every polynomial together loses at most \(1/4\) of the actual prime population on any \(J_0\). The argument in [the ordinary three-factor proof, last section](THREE_FACTOR_UNIFORM_MOVING_TARGETS.md), now with \(n=F(p)\) and the common clock \(t\), gives a fixed \(R,C'\) and
\[
 \max_{j\le t}|Q_j(F(p))-j/2|\le(R/2)\sqrt L,\qquad
 E_t(F(p))\le e^{C'\sqrt L}
\]
simultaneously for all polynomials on at least half the primes of every displayed interval. No outputs of one polynomial are sampled as fresh bits of another.

On a full common leading-monomial cell \(v\le\alpha_* a p^d<v+1\), each discrepancy \(\alpha_*(F_i(p)-ap^d)=O_F(U/P)=o(1)\), possibly negative. Anchor the genuine rectangle at \(v-1\) to absorb that sign. For each candidate, \(0\le e_i=Q_t(F_i(p))-k_*\le2R\sqrt L+2\), and its true endpoint is
\[
                     3^{e_i}(v-1)+d_i,\quad
                   0\le d_i\le 3\cdot3^{e_i}+\exp(C'\sqrt L).
\]
Thus all fit a fixed-width PR225 rectangle. Its positive unmarked binary-cylinder supply fuses them by a common raw time with equal **effective** grades, so their total actual grade from the initial inputs is the same \(k_*+g\) there, where \(g\) is the reference grade of its base. All pre-cut paths stay above \(P^{\gamma-o(1)}\). Select the \(\gg U/y\) base sites for which the common arm has the uniform first-entry continuation from PR225, on an interior fixed subinterval of \(v/U\in I^d=\{x^d:x\in I\}\). Its short-window localization is detailed in the ordinary three-factor note. Shifting the base by one leaves this interior count valid and all full fibres disjoint. Every selected fibre has \(\gg P/(U L)\) primes satisfying all the controls. They give (1). Propagating the pre-cut intercept through the short binary fusion, the bounded-offset inverse core, and the finite adapter gives the absolute bound in (2) exactly as there; take \(\xi\) sufficiently small in terms of \(\gamma\) and the inverse-floor exponent. The near-central clock follows from the same central-depth arithmetic. [PR225 target-uniform first-entry and clock supply](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md)

The argument is written mathematical work that depends on the pinned ordinary-source and prime inputs. The arbitrary-degree sieve and simultaneous common-degree first-entry conclusion have not been locally kernel formalized.

## Lower coefficients may move, and many ordinary neighbors have one exact clock

The proof also gives a uniform finite-family version. Keep \(d,a>0\), a bound on the number of arms, the fixed macroscopic \(I\) and a fixed \(K_0\). For each \(P\) choose any lower coefficients in each \(F_i(X)=aX^d+\sum_{h<d}c_{ih}X^h\) with \(\sum_{h<d}|c_{ih}|P^h\le K_0P^{d-\gamma}\). All constants and onsets can be chosen without knowledge of these lower coefficients. On the relevant octave the lower terms and their first two derivatives are \(O_{d,K_0}(P^{d-\gamma-j})\) for derivative order \(j=0,1,2\). Monotonicity and Jacobian variation are uniform. At the terminal base the discrepancies are \(O_{d,K_0}(1)\), since \(\alpha_*\ll P^{\gamma-d}\); shift \(v\) by a fixed negative integer if necessary to keep the final offsets positive. The critical-derivative tail used only \(v_2(da),d\). Weyl used solely the leading coefficient. Every sieve, clock and intercept comparison therefore retains its parameters. Uniformity is over the polynomials chosen before the parameter \(p\) is sampled.

In particular fix \(0<\epsilon<1\), \(0\le h<d\), \(K=\lfloor P^{d-h-\gamma}\rfloor\). There are \(\gg_{\epsilon,d,a,I}P/(yL)\) primes \(p\in PI\) for which \(ap^d\) makes the certified first entry and at least \(1-\epsilon\) of **all** integers
\[
                          ap^d+jp^h,\qquad -K\le j\le K,
\]
make that same first entry at exactly the same raw time and odd count. Take the scan tolerance \(\ll\epsilon^2\) before the common \(R\) is fixed. On every favorable \(v\)-fibre the reference arm fails on at most this fraction, and each fixed \(j\) fails on at most this fraction uniformly by the same estimates. Sum failure indicators over \(j\), then use Markov within the actual prime fibre. The surviving prime proportion stays positive independently of \(v,y\). All successful arms use the same preselected fused rectangle there, including the reference. The case \(h=0\) concerns consecutive ordinary integers across radius \(P^{d-\gamma}\); \(h=1\) concerns literal multiples of the very same chosen prime. Their shared grade and physical endpoint at the common date are part of the conclusion. The proof does not assert that every point in such a long interval is good. PR225's [power-length pure intervals](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_c/POWER_LENGTH_INTERVALS_AND_COMPONENTS.md) previously treated multiscale purity at ordinary centers; here the centers have prescribed prime-polynomial form and all the surviving points carry one counted first landing.
