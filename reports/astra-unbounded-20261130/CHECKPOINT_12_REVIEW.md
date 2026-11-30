# Checkpoint 12: moving prime images, nonlinear boundary laws, and real signed control

**Status: active research; Collatz remains open.** This checkpoint contains source-qualified written theorems, one full universal signed-product equivalence freshly compiled in Lean, an independently recompiled universal square criterion from parallel PR225, and an exact finite opposite-grade certificate. No unproved convergence premise is promoted to a theorem.

## Sources and integration

The coordinator read and reconstructed the following explorer commits before integration:

| Explorer commit | Main content |
|---|---|
| 1991aec8a80ac649ad2b3f868a0f2fd0d3d103b5 | Three ordinary cones on each moving-target fibre; concentration on fixed factor rays |
| e5e41e72f20a39bcb9ba2ceaf604c40827f6b086 | Arbitrary fixed polynomial values at primes with moving first targets |
| 7a7370fbf7d8f8fa68956a28b6f341fc72e166f7 | Sparse common targets and an ordinary descent charge |
| d2274246fa004092bcbb3e3023bdf89fae1ee038 | Literal signed evaluators and universal signed-product criterion in Lean |
| affee979885ab854bc8e304bd8768dfd11115ee5 | Fourier decay after smooth changes of the ordinary residual |
| 28149e28a8e5b72610c18fbae24178037afb79e5 | Haar averages along every outgoing raw date |
| 86fe34784927d9a6de3fbd2edc1c145ccf9834c1 | Three independent polynomial prescriptions on primes above each product target |
| 204865b78f7600dc3e01503647dd623f71e8ccaf | Sharp real cost and compact exceptional binary sets |

The moving-target first-entry floor and all-arm terminal rectangle come from PR225; the marked trit estimate from PR215; sharp growing-block fusion and ordinary inverse laws from PR222; all-frequency multiplicative uniformity and logarithmic residual convolution from PR224. Their pinned sources are in the individual notes. These inputs retain their written or externally qualified status.

## 1. Three ordinary cones on every rare product fibre

The [ordinary triple theorem](../../research/astra-unbounded-20261130/explorer_b/THREE_FACTOR_UNIFORM_MOVING_TARGETS.md) fixes three odd unit roots with cone densities \(d_i>0\). For every sufficiently large \(P\) and every positive unit \(y\le P^\xi\), at least
\[
                         c\,d_1d_2d_3 P^3/y
\]
triples in \((P,2P)^3\) have their individual prescribed destinations and literal product first entering \([1,y]\) at \(y\). The raw and odd clocks are within \(C\sqrt{\log P}\) of their central values, and the final positive affine intercept is bounded absolutely. The constants are absolute; the onset may depend on the fixed roots. Filters removing \(o(P)\) starts are installed before the argument, rather than subtracted from a final rare event.

The coordinator checked three relative-normalization steps. On the real log line times the binary unit group, with \(b=\lfloor(\log P)/4\rfloor\), smoothing at width \(P^{-.80}\) gives an absolute \(L^2\) bound because \(P^{.20}/2^b\) grows polynomially. PR224 uniformity applies to every moving character and every Mellin frequency. Below \(P^{.81}\), the unmarked comparison error is \(2^b(1+|\tau|)/P=o(1)\); smoothing handles higher frequencies. Triple convolution uses one Fourier supremum and two \(L^2\) bounds, giving a pointwise lower density on every interior product fibre and residue, with the factor \(d_1d_2d_3\) intact.

Next, every prospective native grid is controlled before selecting the actual grade. Low product scales use full normal sections; high scales use weighted trilinear sums on cubes of side \(P^{.80}\). The argument permits arbitrary separate bounded factor weights. Its short-difference removal, bilinear rotation count, and exponent margins give a genuine power saving. Dividing by fixed cone masses affects the onset, not the leading domination constant.

Finally, the PR225 first-entry floor supplies \(\gg Y/y\) favorable base cells at \(Y=P^{.12+o(1)}\). The full terminal arm rectangle fuses before a small-power deadline. Pre-fusion error divided by physical height is at most \(Y^{-1/2}\); the bounded-intercept core and fixed adapter leave \(O(1+yY^{-1/2})=O(1)\) error after decreasing \(\xi\). The endpoint estimate is absolute, rather than merely \(o(y)\).

## 2. Rare moving landings concentrate on exceptional factor-ray samples

The [fixed-ray note](../../research/astra-unbounded-20261130/explorer_b/MOVING_PRODUCT_TARGETS_ON_FIXED_FACTOR_RAYS.md) separates a positive cylinder-conditioned first moment from a likely event. Density-canceling weights on three independent natural rays give a lower bound for \(\mathbb E[1_C yZ]\) on each fixed initial cylinder \(C\). Yet if
\[
                       y\gg\sqrt{\log P\,\log\log\log P},
\]
the probability of any stipulated bounded-intercept, central-clock product tends to zero. Thus \(yZ\) is not uniformly integrable, including after a positive-probability cylinder restriction.

The three residual logs have an absolutely continuous sum by the prior two-factor convolution theorem. Central grade differences allow only \(O_\omega(\sqrt{L\log\log L})\) possible phase arcs of length \(O(1/y)\), where \(L=\log P\). Truncating random path constants before applying absolute continuity avoids presuming a bounded density. Simple-path packing and Borel--Cantelli then exclude all sufficiently high eligible products landing on any fixed ordinary forward orbit in
\[
             (\log P)^\kappa\le y\le P^\xi,\qquad \kappa>1/(2\eta),
\]
for an allowed packing exponent \(\eta>0\). Countability permits the conclusion simultaneously for all ordinary forward orbits. It concerns these specific clocks and moving targets; checkpoint 11 still proves unrestricted fixed-target product recurrence.

## 3. Arbitrary fixed polynomial values at primes

For every nonconstant \(F\in\mathbb Z[X]\) with positive leading coefficient and fixed nonempty \(I\subset(1,2)\), the [prime-polynomial theorem](../../research/astra-unbounded-20261130/explorer_b/POLYNOMIAL_VALUES_AT_PRIMES_REACH_MOVING_TARGETS.md) gives
\[
 \#\{p\in PI:F(p)\text{ first enters }[1,y]\text{ at }y\}
                           \ge c_{F,I}P/(y\log P)
\]
for every permitted unit \(y\le P^{\xi(F)}\), with actual central clocks and bounded terminal intercept. No RH is assumed. Any fixed finite family with the same degree and leading coefficient can reach the same target at identical raw and odd clocks. Examples include \(p^2,p(p+2),(p+2)^2\); only \(p\) must be prime.

The coordinator checked the polynomial-specific gaps:

- Initial bits need not be uniform at critical derivatives. Discard \(v_2(F'(p))>V\) once at a small fixed cost. On a remaining stratum,
  \[
     F(r+2^{v+1}z)=F(r)+2^{2v+1}(cz+2Q(z)),\qquad c\text{ odd}.
  \]
  The bracket permutes binary residues. Its fixed domination loss is not repeatedly paid at later grids.
- Low grids use monotonicity and a slowly varying Jacobian on intervals of length \(P/U\), \(U=P^{\gamma+o(1)}\). High grids use the polynomial's leading coefficient and a Dirichlet rational approximation whose numerator is nonzero and whose denominator lies between separated powers. Classical Weyl supplies a power saving uniformly in lower coefficients.
- The short-interval prime theorem is used above its \(17/30\) exponent. Very long intervals may be partitioned into still-admissible shorter ones. Selberg upper squares retain the \(1/\log P\) denominator for bad sets.
- Every prospective grade and grid is controlled before actual selection. Fixed lower coefficients produce terminal error \(o(1)\); a common anchor shifted by one accommodates either sign. All resulting arms fit the prior terminal rectangle.
- The moving-lower-coefficient extension retains its explicit size bounds. A growing neighborhood is controlled for a proportion \(1-\epsilon\) of neighbors by averaging inside each true prime fibre, not by an unjustified all-neighbors union bound.

The coordinator opened the primary Guth--Maynard Annals source and Wooley's primary classical Weyl statement (Theorem 7.1 of the cited ICM text). These source checks are not local formalizations. Relative prime-parameter density one of convergence for any one such polynomial family would imply Collatz, since every fixed target has positive relative predecessor density. That convergence premise remains open. The same-degree theorem does not compare \(p\) with \(p^2\).

## 4. Four independently prescribed destinations on prime triples

The [prime-triple result](../../research/astra-unbounded-20261130/explorer_b/PRIME_TRIPLES_WITH_FOUR_PRESCRIBED_DESTINATIONS.md) allows each \(F_i(p_i)\) its own fixed target while the raw product \(p_1p_2p_3\) first reaches any permitted moving \(y\), with lower count
\[
                              cP^3/(y(\log P)^3).
\]
The primes are distinct and lie in separately prescribed relative intervals. Here the lower constant depends on the fixed prescriptions; no root-linear inverse-ray disintegration follows from this statement alone.

Each factor gate has selected binary fraction \(\pi_i\) and normalized all-frequency error \(O(\sqrt{\eta_i})+o(1)\). Triple convolution is controlled by
\[
       \frac{\sqrt{\eta_1}}{\sqrt{\pi_2\pi_3}}
          +\frac{\sqrt{\eta_2}}{\sqrt{\pi_3}}+\sqrt{\eta_3}+o(1).
\]
Choosing \(\eta_3\), then \(\eta_2\), then \(\eta_1\) avoids circular smallness assumptions and leaves positive gated volume on every interior product fibre.

The fibre is tiled by tangential intervals of length \(H_0=\epsilon P/U\) and full normal sections of length \(K=P/Y\). Removing \(O((\epsilon+U/Y)P^3/Y)\) volume makes all three factor gates constant on retained tiles. The third projection has length comparable to \(H_0\); fixing its prime leaves \(O(H_0K/(\log P)^2)\) possible prime pairs. Thus all three trajectory scans are normalized to the true prime-triple count with leading constants independent of small fixed \(\epsilon\).

High product grids use arbitrary-weight trilinear cancellation with prime indicators. Partial-cube losses remain polynomially small after division by three prime logarithms. Low grids count multiples through full normal sections, then apply three signed Selberg harmonic mains, preserving all three logarithmic denominators. Only after these relative controls are the \(\gg Y/y\) favorable product cells selected.

## 5. Nonlinear Fourier decay of the ordinary residual

The [nonlinear phase theorem](../../research/astra-unbounded-20261130/explorer_a/NONLINEAR_FOURIER_DECAY_OF_ORDINARY_RESIDUALS.md) uses \(M=3^J2^{-t}n/a\in[m_0,1]\) with unnormalized natural law \(\lambda_a\), of mass \(d(a)\). For a \(C^2\) phase with derivative bounded away from zero and a bounded \(C^1\) amplitude,
\[
 \left|\int e^{i\tau\phi(M)}w(M)\,d\lambda_a(M)\right|
              \ll (1+\log(2+|\tau|))^{-1/2+\epsilon}.
\]
The constant is uniform over all first-target heights. Minimum laws retain the displayed subfrequency-height condition; complete escape laws permit separate phases on each component and the sum of absolute amplitudes.

The coordinator reopened PR215's full signed-trit statement. Its equation (2) is a total-variation bound on the actual terminal pair \((J_t,T^tn)\), so it permits the bounded test \(g(T^tn)\). Approximate invariance costs \(O(z2^t/V)\), \(z=2+|\tau|\). One arbitrary defective target removes fewer than \(2^t\) inputs globally, since each parity word has at most one preimage. The resulting source recursion is uniform above the frequency scale.

A stopped fair size walk has negative log drift and uniformly bounded expected occupation of each unit strip: after the first visit, returning at gap \(j\) requires an increment sum at least \(-1\), with exponentially small probability. Summing the recursion errors transports to \(Y\asymp z\exp((\log z)^\gamma)\). Sharp counted fusion there gives the exact block identity \(M(n+j)=\lambda(n+j)\). Its phase increments have fixed sign, size \(|\tau|/n<1/2\), and successive variation \(O(|\tau|/n^2)\). Summation by parts bounds every partial exponential sum by \(O(n/|\tau|)\); the amplitude variation is \(O(D/n)\). This is a direct nonlinear argument on ordinary source blocks, not an inference that Fourier decay survives every coordinate change.

The consequences include absolute continuity of sums of two independent residuals after separate fixed nondegenerate smooth changes, and moving-root uniform distribution of linear residuals modulo a fixed period under a positive cone-density floor. The convolution proof uses the earlier gauge-energy decomposition on one measure and the new decay on the other. Periodic roots use a countable finite-exit mixture; no uniform rate across that mixture is claimed.

## 6. Haar phases at every outgoing raw date

The [pathwise theorem](../../research/astra-unbounded-20261130/explorer_a/HAAR_PHASES_ON_THE_ENTIRE_FORWARD_ORBIT.md) samples one incoming residual at a hypothetical escaping root, then transports that same sample along the entire true outgoing trajectory. For every prescribed bounded deterministic \(w_t\) and nonzero real \(\xi\),
\[
       N^{-1}\sum_{t<N}w_t e^{2\pi i\xi\,3^{J_t}2^{-t}L_a}\to0
\]
almost surely. This gives solenoid Haar at all raw dates. The incoming raw-date empirical law remains its particular singular stationary law.

A two-logarithm lower bound gives a rotation exponent \(\kappa\). Frequencies above \(N^{\kappa+4}\) have spacing at least \(cN^4\) and \(L^2\) norm squared \(O(1/N)\). Their exponentially fine mesh costs \(O(\sqrt N(\log N)^3)\) in the ordinary Hausdorff gauge, still leaving a small cover. Below that threshold, the mesh is only polynomially fine. Distinct ordinary heights remove the \(O(\sqrt N)\) smallest multipliers. Rotation separation on short blocks of difference indices bounds remaining close pairs by \(N^{2-\delta}\). Any positive \(\delta\) suffices because this mesh incurs only a logarithmic gauge loss.

A sufficiently sparse polynomial subsequence makes both covers summable, and its consecutive ratios tending to one recovers all prefix averages. The coordinator checked that arbitrary bounded weights preserve the estimates and that the countable solenoid character set gives the stated conclusion. Different empirical laws in the two time directions are compatible with a nonstationary bilateral history and do not exclude escape.

## 7. Sparse common first targets and actual descent

The [three-trajectory arithmetic theorem](../../research/astra-unbounded-20261130/explorer_c/SPARSE_MOVING_TRIPLE_TARGETS_AND_ORDINARY_DESCENT.md) assumes \(p,q,pq\) all first enter \([1,y]\) at \(y\) within \(J\) raw ticks. Exact positive corrections imply
\[
                     |\log y-a\log2-b\log3|\le J/y.
\]
With combined central-grade error at most \(W\), only \(O((1+J)(1+W))\) integer targets in \([Y,2Y]\) can have any such witness. When \(J\asymp\log Y\) and grades are central, the count is \(O((\log Y)^{3/2})\).

For any selected witness exponent \(a_y\) at each eligible high odd target, consecutive eligible sites \(z=(3y+1)/2^e\) obey \(a_z\le a_y-e\). Large \(e\) is handled by \(a_y=(\log y)/\nu+O(\sqrt{\log y})\). For small \(e\), the adjacent \(S\)-unit ratio has numerator and denominator \(\exp(O(\sqrt{\log y}))\), whereas its distance from one is \(O(y^{-1}\exp(O(\sqrt{\log y})))\); integer separation forces equality. No external logarithmic-form estimate is needed.

A consecutive eligible stretch spends a finite ordinary descent budget. Above a future minimum its length, including the exit edge, is \(O(\sqrt{\log y})\) raw ticks. Every escaping ordinary path therefore fails this fast common-target certificate infinitely often. The theorem excludes persistent centrally timed simultaneous witnesses, not individual target cones.

## 8. Universal signed-product equivalence in Lean

[SignedLanding.lean](../../research/astra-unbounded-20261130/explorer_c/SignedLanding.lean) imports only Std and defines actual positive and negative shortcut evaluators on numerator/ternary-denominator states. The coordinator read the definitions and quantifiers, then freshly compiled and independently imported three selected roots:

- **SignedLanding.everyOddRaw:** every positive odd ordinary target is the first odd ordinary state of a positive rational whose negative triple reaches zero, with a stated deadline.
- **SignedLanding.clearPositive:** every positive numerator/ternary-denominator state eventually becomes an ordinary positive integer.
- **SignedLanding.collatzIffSignedProducts:** full positive ordinary Collatz is equivalent to convergence of every product in the stipulated signed-zero family.

The first and third use only propext, Classical.choice, and Quot.sound. Denominator clearing uses only propext and Quot.sound. There is no sorry, custom axiom, native_decide, or unsafe in the source. Warnings were treated as errors. The receipt preserves exact build and independent-import outputs.

The predicates are literal iterates. The first-odd predicate excludes earlier odd ordinary states even in potentially unreduced representations. The negative evaluator cannot certify a path that has crossed to positive values. The sharp optimal deadline, construction length, and arbitrary-prefix control are separate written results, not claims of this formalization. The convergence premise remains unproved.

## 9. Exact real cost of sharp signed completion

For the binary arms \(x,-3x\), let \(C_v,C_w\) be unsigned inverse affine sums through a prefix of length \(t\), with grades \(g,k\). Set
\[
 L=C_v+C_w/3,\quad \alpha=2^t/3^g,\quad \beta=2^t/3^{k+1}.
\]
The [real-control theorem](../../research/astra-unbounded-20261130/explorer_c/REAL_COST_OF_SHARP_SIGNED_LANDINGS.md) proves that the least real size \(R_t(n,x)\) of a signed-zero lift with first odd target \(n\) strictly after the prefix and prescribed sharp deadline satisfies
\[
                         R_t(n,x)\asymp_n L+\max(\alpha,\beta).
\]

The last signed odd term and exact positive endpoint bound both current inverse scales and both accumulated corrections. For \(n=2^h+1\), the sharper lower bound is \(v\ge2^hC_v(t)\). To attain the upper bound, orient the frontier as \(A+3^rB=M\) and always choose the larger-coefficient arm odd until the grades tie. Common odd steps cannot persist indefinitely because the positive integer \(M+3^r+1\) would be divided by two forever. The always-odd arm adds at most its initial inverse scale; the other has exactly \(r\) evens and a geometric correction of at most the same size. Thus the tied scaled integer is at most \(L+2\max(\alpha,\beta)\).

The carry reset needs a real-cost estimate in addition to its ordinary contraction. Its exact scaled-size update satisfies
\[
               E'/E=1+\frac{1+2^e}{3u}
                         \le1+\frac1{3u}+\frac4{3u'}.
\]
Above the terminal set \(u'\le.9u\), so reading the sequence backwards bounds the reciprocal sum and the full product of these factors absolutely. The fixed target insertions cost a factor depending only on \(n\). This proves both sides uniformly over all prefixes.

At an actual positive ordinary \(x\), the signed correction is bounded by \(3x\). The positive inverse correction is finite exactly when its orbit escapes: simple-path reciprocal packing proves finiteness for escape, while any positive cycle has multiplier less than one and exponential inverse-scale growth. Therefore bounded-real sharp completions at arbitrarily deep prefixes are equivalent to actual ordinary escape. On an eventual cycle of raw period \(p\) and grade \(b\),
\[
       \log R_t=t(\log2-(b/p)\log3)+O_{n,x}(1).
\]
This is a detector, not an escaping integer. A bounded real subsequence of the rational completions need not converge in the real metric to its binary source.

## 10. A nonempty binary projection in every cylinder

The [opposite-grade construction](../../research/astra-unbounded-20261130/explorer_c/OPPOSITE_SUPERCRITICAL_GRADES_IN_EVERY_BINARY_CYLINDER.md) disproves an overstrong impossibility of bounded real controls on all binary addresses. For every \(M\bmod2048\), at least ten ordered splits \(z,M-z\) have equal eleven-step odd grade at least seven.

The coordinator ran the exact verifier in normal and optimized Python. Literal shortcut grades feed two independent enumerations: pairs within grade classes, and every direct split for every sum. Both runs agreed: minimum 10, maximum 124, total 139,272; minimum at 1107, 1563, and 1791. Explicit guards remain active with optimization.

After a finite grade balance, \(V+W=M\), and every eligible split is a true extension of the common unread binary parameter. Equal grades preserve the affine sum at the next block. Retaining ten continuations at each node gives a compact set in every cylinder of dimension at least \(\log10/(11\log2)\). Both inverse scales contract by at least \(2048/2187<1\) per block, so their corrections and real completion costs are uniformly bounded on each compact set.

The certificate does not provide an ordinary integer in that set. Such membership would force actual exponential positive escape on one sign. Finite ordinary representatives of every cylinder do not supply an all-time ordinary representative.

## 11. Parallel square criterion independently rebuilt

At parallel PR225 commit **2b5b4ef5f0e868bd48cead905c792fa9b3715ccf**, the coordinator read the full square criterion, square compatibility rigidity, rational square charges, and literal Lean sources. The full universal equivalence is
\[
  \text{Collatz}\ \Longleftrightarrow\
             \forall n>0,\ [n\to1\ \Longleftrightarrow\ n^2\to1].
\]
This theorem belongs to the parallel work.

Square-compatible invariant labels become tripling-compatible by explicit counted mergers and square iterations. The root-67 construction gives guarded tripling; high powers remove residue restrictions; a separate ordinary induction using the credited PR146 three-ray mechanism makes every label constant.

Both pinned modules were freshly compiled here under Lean 4.36.0 with warnings as errors. A separate import audited square_implies_tripling, tripling_implies_constant, and positive_collatz_iff_square_compatibility; each uses only the standard three axioms. [Exact local receipt](PARALLEL_SQUARE_CRITERION_LOCAL_REPLAY.json).

The written rational-charge extension was read, but its auxiliary enumeration was not rerun here. Universal square compatibility is still open. Current same-leading-degree prime-family fusion does not imply it.

## Evidence totals and remaining work

The earlier **51 finite standard-axiom roots** remain separately counted, alongside the disclosed native-decision cover. This checkpoint adds **three selected universal roots from this packet** and independently rechecks **three universal roots authored in parallel PR225**. These categories do not imply that the infinite analysis has been formalized.

The external Paper 245 Lean claim and assembled external Lean files remain outside-only in the earlier records. The new analytic and metric conclusions are written arguments with named dependencies. Local finite and Lean receipts state exactly what ran.

Actual ordinary selection remains the unresolved issue: forcing square compatibility, constructing a joining of factor and product rays with the required marginals, or deriving an ordinary point or descent from real-and-binary signed completion. Positive projections, weak limits, and separate full-measure conclusions do not supply these steps. The nine-hour pass continues.
