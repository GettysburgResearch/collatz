# Prime recurrence on almost every ordinary inverse ray without RH

**Source-qualified written theorem.** The prime lower supply proved in this pass removes both the ordinary-RH and fixed-class Dirichlet-GRH hypotheses from the recurrence conclusion of [PR224's inverse-ray theorem](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md). The earlier exact prime marginal is replaced by a uniform lower bound. The recurrence constant is consequently weaker and is not identified with the earlier explicit reciprocal-floor constant divided by Euler's totient.

Write \(T\) for the positive shortcut and \(U\) for its odd-to-odd map. For a positive odd integer \(v\) prime to three, let \(d(v)\) be the ordinary natural density of its predecessor cone. At a fixed nonperiodic positive odd unit \(a\), let \(Q_a\) be the ordinary inverse-ray probability measure, whose cylinder \(C_v\) ending at an ancestor \(v\) of \(a\) has mass \(d(v)/d(a)\). Write \(P_{h,a}\) for the canonical inverse-ray law. These measures live on actual positive integer paths \(X_0=a,X_1,\ldots\) with \(U(X_{j+1})=X_j\). The density and path-measure inputs are those of [Weaver 12, §§8–10.1](https://rstation.ai/problems/collatz/papers/12) and the pinned [ordinary inverse-shell law](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md).

For every fixed modulus \(l\ge1\) there is \(c_l>0\), independent of the root, such that almost surely under \(Q_a\) and \(P_{h,a}\), simultaneously for all reduced \(b\bmod l\),
\[
 \limsup_{N\to\infty}
 \frac{\#\{j\le N:X_j\text{ is prime},\ X_j\equiv b\pmod l\}}{\log N}
 \ge c_l.                                                     \tag{1}
\]
The assertion holds simultaneously for all fixed moduli, and also under the canonical law from a periodic positive odd unit. In particular almost every such ray visits infinitely many primes in every fixed reduced class.

For each fixed \(K,l,b\), a natural-density-one set of positive integer starts visits at least \(K\) distinct primes in that class. More precisely, among starts eventually entering any fixed interval \([1,M]\), those seeing fewer than \(K\) such primes before their first entry have natural density zero. Each \(K\) is fixed before taking density. No assertion of infinitely many prime visits by each individual forward orbit is made.

## 1. The new marginal input and its uniformity

The [linear prime predecessor theorem](../explorer_c/LINEAR_PRIME_PREDECESSORS.md) proves the following. For every fixed \(l\), there is an absolute-with-respect-to-the-mark constant \(\kappa_l>0\) such that each fixed binary mark \(f\), invariant on shortcut edges above a fixed barrier and with lower octave density \(d_f>0\), satisfies
\[
 \liminf_{Y\to\infty}
 \frac{\#\{Y<p\le2Y:p\text{ prime},\ p\equiv b\ (l),\ f(p)=1\}}
      {Y/\log Y}
 \ge \kappa_l d_f                                             \tag{2}
\]
uniformly over reduced \(b\bmod l\). The onset may depend on the fixed mark; the constant does not. For a fixed target \(u\), the visit indicator is such a mark, and its octave density tends to \(d(u)\).

Its proof uses the full physical future comparison in individual small-power odd progressions, near-pure physical cells, the Selberg upper sieve of the complementary mark, and a short-interval prime theorem. Fixed classes use [Perelli, Pintz and Salerno, *Bombieri's theorem in short intervals*, (2) and p. 530](https://www.numdam.org/article/ASNSP_1984_4_11_4_529_0.pdf), at length exponent \(4/5\). The coordinator inspected the original displayed statements: the estimate is maximal over interval location and all lengths up to \(x^\theta\), and the theorem permits modulus-level exponent \(\psi\le\theta-1/2\) when \(\theta>3/5\). Thus it includes each fixed class in all the required cells. These are unconditional analytic inputs. No claim of a local Lean formalization of them is made.

Fix \(\delta=1/50000\), \(\gamma=1+\delta\), and the height band \(I_H=[H,H^\gamma)\). Remove the exceptional targets from [FS-016, pinned quantitative-pressure proof](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/QUANTITATIVE_PRESSURE.md). In each target octave \([V,2V)\) there are \(O(V^{1-1/20000})\) of them. Every retained target \(q\) is first reached from any positive source at most \(V^{1+1/10000}\) by shortcut date at most \(\lfloor(\log_2V)/2\rfloor\), whenever the source reaches it at all. The removal costs \(o(1)\) in reciprocal sum over \(I_H\). Let \(\mathcal G_H\) be the remaining primes in the fixed class.

Sum (2) over the complete dyadic octaves lying inside \(I_H\). For all sufficiently large octaves, each supplies at least \(\kappa_l d(u)Y/(2\log Y)\) such primes reaching \(u\), and hence at least \(\kappa_l d(u)/(4\log Y)\) in reciprocal weight. The sum of \(1/\log Y\) over those octaves tends to \(\log\gamma/\log2\). The two possible boundary octaves have vanishing contribution to this comparison. After the sparse removal, for example with \(\eta_l=\kappa_l/8\),
\[
 \liminf_{H\to\infty}
 \sum_{\substack{p\in\mathcal G_H\\p\text{ reaches }u}}\frac1p
 \ge \eta_l d(u)\log\gamma .                                 \tag{3}
\]
The uniform factor \(d(u)\) is essential. A separate unspecified positive constant for each target would not give the event-level lower domination used below.

## 2. The previous unconditional second moment still applies

Choose an absolute \(c_0>0\) in the [uniform predecessor floor](https://rstation.ai/problems/collatz/papers/10/v3), \(d(v)\ge c_0/v\), and set
\[
 Z_H=\sum_{p\in\mathcal G_H}
          \frac{1_{\{p\text{ occurs on the ray}\}}}{p\,d(p)}.
\]
Every nonzero summand is at most \(1/c_0\). For a fixed cylinder \(C_u\), once \(H\) exceeds all states between \(u\) and \(a\), the exact cylinder calculation gives
\[
 \mathbb E_{Q_a}[Z_H1_{C_u}]
 =\frac1{d(a)}
   \sum_{\substack{p\in\mathcal G_H\\p\text{ reaches }u}}\frac1p .            \tag{4}
\]
Thus its liminf is at least \(\eta_l\log\gamma\,Q_a(C_u)\).

We recall the second moment rather than introduce a new independence assumption. PR224 proves, uniformly for \(1\le t\le0.51\log_2Y\),
\[
 \#\{Y\le p<2Y:p\text{ and }T^tp\text{ prime},\ T^tp>Y^{1/2}\}
 \ll Y/(\log Y)^2 .                                            \tag{5}
\]
This part is unconditional. On a fixed binary parity word the two primality conditions are primitive integer linear forms, with determinant the positive word intercept. Every counted source prime is eventually greater than two, so its first bit is odd and the zero-intercept all-even word contributes nothing. A dimension-two upper sieve bounds their count by the usual local product. The mean local product is bounded by pairing adjacent bits: a mixed pair's two orientations change the intercept by a unit \(2^i3^s\) modulo every integer prime to six. Conditional Fourier inversion and Hölder give divisor concentration \(O(1/d+1/\sqrt{t+1})\). Expanding the local product yields an absolute mean bound. The exact affine swap identities and finite local counts were separately checked in PR224; the sieve and probability estimates remain written mathematics.

For two distinct prime vertices on a simple ray, orient them so that \(p\) reaches \(q\). Their joint weighted contribution is at most
\[
 \frac1{d(a)pq\,d(q)}\le\frac1{c_0d(a)p}.                       \tag{6}
\]
For \(p\in[Y,2Y)\) and \(q\in[V,2V)\) in \(I_H\), the choice of \(\gamma\) makes \(p\le V^{1+1/10000}\) eventually. FS-016 then bounds the first-hit date by \(0.51\log_2Y\); also \(q>Y^{1/2}\). Use (5), summing over all allowed dates, and charge each pair through its source octave. Its total reciprocal-\(p\) contribution per source octave is \(O(1/\log Y)\). There are \(O(\log H)\) such octaves. One does not sum a second independent bound over target octaves. The diagonal follows from the reciprocal floor and the ordinary prime reciprocal estimate. Consequently
\[
             \sup_{H\ge H_0}\mathbb E_{Q_a}Z_H^2\le M_a<\infty .           \tag{7}
\]
The constant may depend on the fixed root. Restricting either prime to a fixed reduced class only decreases this upper bound.

## 3. Lower domination on every event of the infinite path

Let \(A=\eta_l\log\gamma>0\). Equations (3)–(4) first give
\[
       \liminf_H\mathbb E[Z_H1_F]\ge A Q_a(F)                  \tag{8}
\]
for every finite disjoint union \(F\) of cylinders. For an arbitrary measurable path event \(E\), approximate \(1_E\) in \(L^2(Q_a)\) by indicators of such finite unions. Countable branching causes no obstruction: finite unions approximate a finite-depth cylinder partition in probability, and the cylinder sigma-algebra is the path sigma-algebra. The uniform bound (7) gives
\[
 |\mathbb E[Z_H(1_E-1_F)]|\le\sqrt{M_a}\,\|1_E-1_F\|_2 .
\]
Pass to the liminf and then improve the approximation. We obtain (8) for **every** measurable \(E\).

This is a one-sided lower statement. We have not recovered weak convergence to a constant, which in PR224 used the sharper prime marginal asymptotic. The lower statement is sufficient for recurrence.

Take \(H_i=\exp(\gamma^i)\) and \(A_k=k^{-1}\sum_{i=1}^kZ_{H_i}\). Minkowski preserves the uniform \(L^2\) bound, and (8) preserves the same eventwise lower liminf under Cesàro averaging. Hence
\[
                      \limsup_k A_k\ge A\quad Q_a\text{-almost surely}.    \tag{9}
\]
For completeness, if \(E=\{\limsup_kA_k\le A-\epsilon\}\) had positive probability, cap \(A_k\) at a fixed \(B>A\). Reverse Fatou on the bounded variables gives an upper integral limsup on \(E\) of at most \((A-\epsilon)Q_a(E)\). The \(L^1\) capping error is at most \(M_a/B\), uniformly in \(k\). This contradicts the lower bound \(AQ_a(E)\) as \(B\to\infty\). The union over rational positive deficits proves (9).

The bands \(I_{H_i}\) are disjoint and adjacent. Each selected prime contributes at most \(1/c_0\) to their weighted sum. Since \(\log\log H_{k+1}\sim k\log\gamma\), (9) yields a lower limsup at least \(c_0\eta_l\) for the number of selected ray vertices of height below a cutoff, normalized by the logarithm of its logarithm. The inverse-shell law gives
\[
 \frac{\log X_j}{j}\longrightarrow\log(4/3),\qquad
 \max\{j:X_j\le H\}\sim\frac{\log H}{\log(4/3)}
\]
almost surely. Converting the physical cutoff to this last-exit depth proves (1), with \(c_l=c_0\eta_l\).

Bounded measure equivalence between \(Q_a\) and \(P_{h,a}\) transfers the almost-sure result. At a periodic canonical root the probability of repeating an entire cycle lap is strictly below one, so almost surely a finite prefix is followed by a nonperiodic unit exit. Condition on the countably many exits. A finite prefix changes no lower limsup. Finally intersect the probability-one events over all fixed \(l,b\).

## 4. The ordinary forward population and what remains unresolved

The forward argument of PR224 now applies with (1). At a nonperiodic target, take finite unions of pairwise disjoint ancestor cylinders whose displayed segments already contain \(K\) of the requested primes. Their \(Q_a\)-mass tends to one. Their actual ordinary cone densities therefore exhaust \(d(a)\), and every source in them sees those primes before its first hit of the target. This gives a density-zero exceptional subset in each fixed nonperiodic cone.

For a periodic target, use its countable disjoint nonperiodic unit entrance cones. The cycle's own even towers and direct ternary-nonunit entrance towers have zero density. To pass from finite to countable entrance families, [Weaver 12, Theorem 17](https://rstation.ai/problems/collatz/papers/12) bounds the finite-octave mass of any finite union of unit cones by an absolute constant times their density, without a target-height restriction. Tail cone densities tend to zero. On a finite source octave a finite subfamily already covers the sampled tail members, so this estimate controls the countable remainder. The same finite-cylinder exhaustion applies to each entrance cone.

From any first entry into \([1,M]\), an odd unit at most \(2M+1\) is reached within \(O_M(1)\) additional steps. A source seeing fewer than \(K\) selected primes before that entry therefore sees fewer than \(K+O_M(1)\) before its first visit to one of finitely many such unit targets. This proves the fixed-floor assertion. Finally the ordinary upper density of trajectories never entering \([1,M]\) tends to zero as \(M\to\infty\), by the [uniform fixed-barrier theorem](https://rstation.ai/problems/collatz/papers/55). This proves the density-one assertion for each fixed \(K\).

The first strictly outward prime in a fixed class also gives an exact antichain cut at any nonperiodic unit root: its predecessor densities sum to the root density. Iterating gives a genuine prime-to-prime passage chain on almost every inverse ray. This is countable additivity for the ordinary inverse measure, not a new arithmetic equidistribution claim.

An individual continuing forward orbit need not have any of these inverse probability laws. Neither (1), the natural-density-one forward conclusion, nor the antichain identity forces a prime visit on every possible escaping orbit or proves descent to 1. Collatz remains open.

## Verification and priority

The new contribution is the replacement of PR224's RH-dependent marginal equality by the unconditional, mark-linear prime lower bound, together with the eventwise lower-domination argument. The pair sieve, exceptional-target thinning, inverse-ray laws, growth theorem, and finite-to-countable forward passage are explicitly reused. The stronger earlier explicit coefficient \(c_0/\varphi(l)\) is not asserted here.

This entire infinite-path theorem is a written proof. No new Lean theorem is claimed by this file. Mazur's predecessor-positivity formalization supporting the prime supply is externally reported and was not rebuilt locally; the broader analytic source results remain source-qualified. Local finite and algebraic replays elsewhere in this pass certify only their listed statements. No ordinary RH, Dirichlet GRH, or purported external formalization of either is needed in the present argument.
