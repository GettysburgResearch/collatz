# Uniform absolute inverse-carry measures and projections of two ordinary rows

**Written theorem with an exact finite certificate.** For a positive odd ternary unit \(m\), let \(K_m\) be the closed set of absolute real offsets of its finite first-hit odd inverse words. A word with \(g\) odd steps, total halving exponent \(s\) and true positive source \(u\) has offset \(E=m-3^g2^{-s}u\). There exist a single constant \(C\) and a probability measure \(\mu_m\) on \(K_m\cap[0,1]\) for every such \(m\), satisfying at all interval lengths
\[
                      \mu_m(I)\le C|I|^{51/100}.                         \tag{1}
\]
The final section gives a second construction using the published fixed-total atom floor. Its single family satisfies a uniform length-times-logarithm bound, and its universal exceptional slope set has Hausdorff dimension zero. The measures in both constructions are deliberately chosen on genuine inverse subtrees. The theorem makes no lower bound for their probability under the usual source-sampling law.

For every pair \(m,n\), the independent sum \(U+\lambda V\), \(U\sim\mu_m\), \(V\sim\mu_n\), has an \(L^2\) density simultaneously for every positive slope \(\lambda\) outside one common exceptional set of Hausdorff dimension at most \(49/50\). For a probability measure on any fixed compact positive slope interval with a \(\theta\)-Frostman bound, \(\theta>49/50\), the integrated squared density norm is bounded uniformly over fixed \((m,n)\), in terms of the interval, the Frostman data and \(\theta\). An independently chosen dimension-one slope law that annihilates every subdimension-one Borel set avoids the common exceptional set. The roots can then be selected from that slope before drawing their two carries independently. The integrated norm bound is for a fixed pair and does not bound the supremum over all adaptive choices.

Earlier work proves dimension one and closed nullity for each fixed true unit row, and the interval-sum theorem for thirty-three possibly different positive roots. The present result supplies a single all-scale quantitative bound for individual probability laws at moving roots, above the threshold for two independent projections. The argument for those projections is included below. [Fixed-root real fibre and prior sources](https://github.com/GettysburgResearch/collatz/blob/ae8ea44e570f9c3d3e0d52273884401bea8523e3/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md) · [Thirty-three ordinary correction sums, PR215](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/machinery/phase6/POSITIVE_CORRECTION_SUMS.md)

## The legal contracting subtrees

The odd inverse step with exponent \(e\ge1\) sends \(x\) to \((2^ex-1)/3\) when integral. The real offset of the resulting word is \(\phi_e(z)=2^{-e}(1+3z)\), where \(z\) is the offset at the child. At every odd unit consider the following macroblocks, keeping only those with an integral final child prime to three:
\[
  e,\quad 2\le e\le18;
  \qquad (1,e),\quad 4\le e\le18.
\]
A block acts on the root by \(m\mapsto (a m-b)/d\) and on the absolute offset by \(z\mapsto (b+dz)/a\), with triples
\[
           (d,a,b)=(3,2^e,1),\quad (9,2^{e+1},2^e+3)
\]
respectively. In the second case the displayed divisibility by nine implies the first inverse step is integral and the second legal. All intermediate states are positive odd integers at the roots used below.

The image intervals of \([0,1]\) are contained in \([0,1]\) and have disjoint interiors at a fixed root. For single exponents they are \([2^{-e},4\cdot2^{-e}]\), and eligible exponents have one parity. In the two-step case they are \(\phi_1(\phi_e([0,1]))\); the second exponents likewise have one parity at the specified first child. The latter intervals belong to \([1/2,7/8]\). If this family exists then \(m=2\bmod3\), so all single exponents are odd and at least three, with right endpoints at most \(1/2\). Every contraction \(r_b=d/a\) therefore belongs to a fixed compact subinterval of \((0,1)\).

## Eighteen integer weights

Use weights indexed by the increasing unit residues modulo 27:
\[
 (2604,1421,1692,1609,1284,1330,2291,1814,1628,
   1330,1130,1435,2028,1886,1746,1424,1000,1564).
\]
Write the associated positive value at \(m\) as \(W_m\), and set it to zero on nonunits. The finite certificate verifies
\[
                \sum_{b\,\mathrm{legal}} r_b^{51/100} W_{m_b}
                                      \ge W_m                           \tag{2}
\]
at every positive odd unit. Indeed legality and the final residue modulo 27 depend only on \(m\bmod243\), since \(d\mid9\). For each of the 32 candidate blocks replace \(r_b^{51/100}\) by the rational lower bound \(10^{-6}\lfloor10^6 r_b^{51/100}\rfloor\). Its two defining hundredth-power inequalities use integers only. Across the 162 unit rows, the smallest ratio of the rational lower sum to \(W_m\) is \(197389949/195500000>1\), at residue 161. A floating-point linear program suggested the weights; neither the certificate nor the argument uses its output as an inequality proof. The coordinator independently replayed all rows and lower coefficients. Lean 4.36.0 rebuilt all three finite roots with warnings as errors. The coefficient root used no axioms, the row root used only propext, and the individual-row consequence used only propext, Classical.choice and Quot.sound. The asymptotic and measure constructions are written proofs. [Exact Python verifier](check_absolute_carry_weights.py) · [Finite Lean statements](AbsoluteCarryWeights.lean)

Give a legal block conditional probability proportional to \(r_b^{51/100}W_{m_b}\). Equation (2) bounds the product of probabilities on any word by
\[
                  (\max W/\min W)\, \lvert I_{\mathrm{word}}\rvert^{51/100},
\]
where the interval is its affine image of \([0,1]\). This follows by telescoping the weight ratios. Infinite branches converge to offsets because the largest contraction is below one; finite-word offsets are the left endpoints of the nested intervals. For an interval of length \(0<\eta<1\), stop each branch at the first cylinder of length at most \(\eta\). Such cylinders have disjoint interiors and lengths between \(r_{\min}\eta\) and \(\eta\). An interval of length \(\eta\) can meet only \(O(1+r_{\min}^{-1})\) of them. The preceding cylinder mass bound proves (1) for the resulting law of offsets.

To enforce true first visits even at a periodic root, prepend one legal exponent \(5\le e_0\le10\) leading to a unit. In the three exponents of the requisite parity in any six consecutive integers exactly one leads to a multiple of three, by the order of four modulo nine. The first child is at least \((32m-1)/3\). Every later complete macroblock strictly increases the integer at these heights, since even the smallest single exponent is two and the two-step gains are at least \(32/9\) in the inverse direction. The intermediate child inside a two-step block, \((2x-1)/3\), also exceeds the initial \(m\). No nonempty prefix of the resulting reverse path returns to \(m\). Hence its offsets are in the true first-hit closure. The prepended map has contraction bounded below by \(3/1024\) and preserves \([0,1]\), so it costs only an absolute factor in (1).

## The simultaneous projection statement

Put \(s=51/100\), \(\rho=\mu_m\times\mu_n\). By (1) its mass in any disk of radius \(r\le1\) is \(O(r^{2s})\) uniformly in both roots. Fourier transforms use \(e^{-2\pi i x\cdot\xi}\). The Gaussian transform gives
\[
               \int_{|\eta|\le R}|\widehat\rho(\eta)|^2\,d\eta
                      \ll R^{2-2s}\qquad(R\ge1).                       \tag{3}
\]
Indeed the Gaussian majorant gives a constant times \(R^2\iint e^{-cR^2|x-y|^2}\,d\rho(x)d\rho(y)\); summing its distance annuli uses the disk bound. Also, since \(\rho\) is supported in a fixed square, for every large \(K\)
\[
 |\widehat\rho(\xi)|^2\ll_K
       \int|\widehat\rho(\eta)|^2(1+|\xi-\eta|)^{-K}\,d\eta .           \tag{4}
\]
Multiply \(\rho\) by a smooth compactly supported function equal to one on the square, then apply Cauchy–Schwarz to the Fourier convolution.

Let \(\sigma\) be a \(\theta\)-Frostman law on a fixed compact interval of positive slopes. On \(R\le t\le2R\), \(|(t,t\lambda)-\eta|\le u\) forces \(t\) into an interval of length \(2u\) and, at each such \(t\), \(\lambda\) into an interval of length \(2u/R\). Thus the \(dt\,d\sigma\) mass in this ball is \(O(R^{-\theta}u^{1+\theta})\) for \(u\ge1\). Summing dyadic shells of the kernel in (4) gives \(O(R^{-\theta})\) for each \(\eta\). For \(|\eta|\) larger than a fixed multiple of \(R\), only shells \(u\gg|\eta|\) enter, giving an arbitrarily high additional power of decay there by taking \(K\) large. With (3) this proves
\[
  \int_R^{2R}\int |\widehat\rho(t,t\lambda)|^2\,d\sigma(\lambda)dt
                     \ll R^{2-2s-\theta}.                               \tag{5}
\]
Negative \(t\) obey the same estimate. Sum (5) over dyadic \(R\) when \(\theta>2-2s=49/50\). Plancherel identifies the projected finite measure with an \(L^2\) density for \(\sigma\)-almost every slope. The bound on its integrated squared norm has the stated uniformity.

For each fixed pair, the set of slopes where its Fourier integral diverges is Borel, by continuous truncated integrals and a countable exhaustion. Frostman's lemma on compact subsets shows its dimension on any compact slope interval is at most \(49/50\); otherwise it supports a positive finite measure at an intermediate exponent exceeding \(49/50\). Countably many intervals exhaust positive slopes and there are only countably many ordinary root pairs. Their exceptional union has the same dimension upper bound. The conclusion also holds after adding independent constants or applying a fixed nonzero scaling to the output, with the density norm scaling accordingly.

The actual square–inverse problem couples its integer clocks, dilation and selected endpoints. This proof establishes absolute continuity for independent draws from the certified rows. It does not show that those draws and an eligible slope occur in the physical matched-scale construction, or provide a lower bound for hitting a designated component of ordinary integers.

## Uniform near-length bounds from the fixed-total ordinary atom floor

There is a stronger, source-qualified construction with increasing block lengths. One may choose a *single* family of first-hit absolute-carry laws \(\widetilde\mu_m\) such that for every \(\varepsilon>0\)
\[
   \widetilde\mu_m(I)\le C_\varepsilon\,|I|
            (1+\log^+(1/|I|))^{2+\varepsilon}                           \tag{6}
\]
for every ordinary unit root \(m\) and every interval \(I\). The common exceptional slope set for all pairs of these new laws has Hausdorff dimension zero. This construction uses the written analytic atom floor below. The bounded-exponent, finite-certificate construction above is independent of that analytic input.

Specifically, [PR215, (4)–(5), in the sections *A uniform atom floor for actual roots* and *Positive ordinary rows, counts, and the original grade*](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) supplies absolute \(c,F>0\). For every sufficiently large \(q\), every positive odd unit \(m\) has at least \(c r^{-1}/\sqrt q\) distinct positive odd unit ancestors at exactly \(q\) odd steps, total \(2q\), with offset in \([0,F]\), where \(r=(3/4)^q\). In (4) take one extra ternary digit, trivial coprime-to-six modulus, and the unit source residue \(u=1\bmod3\) in the physical substitution following (4); adjust the absolute \(c\). Each selected word has weight \(2^{-2q}\), and distinct words have distinct sources. The pure ternary atom floor used in this specialization is credited there to [Weaver–Wren, Paper 48 v2, Theorem 8 with its bounded-real selected assembly](https://rstation.ai/problems/collatz/papers/48/v2). We have not rebuilt its analytic proof in Lean.

Increase \(F\) to at least one and put \(L_0=2F\). On such a row the real maps are \(z\mapsto E+r z\), taking \([0,L_0]\) into itself for \(r\le1/2\). Their translations \(E=m-r u\) differ by at least \(2r\) since distinct sources are odd. Sorting and retaining every \(\lceil L_0\rceil+1\)-st offset gives disjoint image intervals with at least \(c' r^{-1}/\sqrt q\) retained maps, uniformly in the root. Increase the initial \(q\) if necessary. On each row select uniformly among these retained children.

Put \(q_i=Q_0^{2^{i-1}}\), \(i\ge1\), with a fixed sufficiently large integer \(Q_0\), and use the \(q_i\) block at the \(i\)th level. Let \(r_i=(3/4)^{q_i}\), \(R_n=\prod_{i\le n}r_i\), \(R_0=1\). All level-\(n\) intervals have length \(L_0 R_n\), are interior disjoint, and have mass at most
\[
                R_n D^n\prod_{i\le n}\sqrt{q_i}
                   \le R_n D^n q_n
\]
for an absolute \(D\ge1\). Different parents may have different numbers of retained children. For \(L_0 R_n\le\eta<L_0 R_{n-1}\), an interval of length \(\eta\) meets at most \(2+\eta/(L_0 R_n)\) interiors, with endpoint-only intersections absorbed by a fixed constant. Its mass is \(O(\eta D^n q_n)\). For \(n\ge2\), \(1+\log^+(1/\eta)\gg q_{n-1}\) after absorbing the fixed \(L_0\). Therefore \(q_n=q_{n-1}^2\ll(1+\log^+(1/\eta))^2\), and \(D^n\ll_\varepsilon(1+\log^+(1/\eta))^\varepsilon\) for every \(\varepsilon>0\). The first level and larger intervals enter the constant. This proves (6).

For the genuine first-hit version prepend a legal unit predecessor \(m'=(2^{e_0}m-1)/3\) off every cycle. Choose the bounded range of six consecutive \(e_0\) so large that \(2^{-e_0}(1+3L_0)\le1\) and \(m'>m\). Among the three exponents of the required parity, two give distinct unit predecessors. At most one can be periodic, since a periodic predecessor would lie on the cycle of \(m\) and be its unique previous cycle vertex. Fix a nonperiodic choice. No ancestor of \(m'\) can visit \(m\) before reaching \(m'\), because that would put \(m'\) on a cycle. Nor can the terminal \(m'\) repeat. This graft gives true first visits without imposing monotonicity on intermediate points of a long block. Its fixed finite range preserves the uniform gauge up to a constant. All successive complete blocks have total exactly twice their odd depth; the graft contributes a common bounded initial correction to this clock identity.

Finally (6) implies (1) for every \(s<1\), for the very same measures, with constants depending on \(s\). Applying the preceding Fourier argument for \(s\uparrow1\) proves the dimension-zero assertion. More explicitly, the Gaussian calculation now gives \(\int_{|\eta|\le R}|\widehat\rho(\eta)|^2d\eta\ll_\varepsilon(1+\log R)^{4+\varepsilon}\). If the slope law on a fixed compact positive interval obeys \(\sigma(J)\ll(1+\log^+(1/|J|))^{-5-\delta}\) for some \(\delta>0\), split the smoothed ball calculation at shell radius \(R^{1/2}\). Smaller shells have slope mass \(O((1+\log R)^{-5-\delta})\) and summable kernel tails in their shell radii; larger shells cost an arbitrarily large negative power of \(R\) by increasing \(K\). The resulting annular bound is \(O_\delta((1+\log R)^{-1-\delta/2})\). This too is summable on dyadic radii and gives a uniform integrated squared density norm for each fixed pair. It leaves open realization with a specified physical lattice slope and prescribed square grade.
