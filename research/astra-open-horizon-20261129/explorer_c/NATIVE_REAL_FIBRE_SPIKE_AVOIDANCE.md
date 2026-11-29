# Positive trace spikes avoid projective powers sampled from every ordinary real fibre

**Source-qualified written results.** Let \(\rho_k(q)\) be the full-Haar geometric Syracuse density at depth \(k\), evaluated at the positive ordinary integer \(q\), and let \(h(q)\) be its canonical Cesàro trace. Write
\[
 \eta_*=H_2(\log_3 2)=0.9499555271\ldots,
 \quad
 \mathcal D(J)=\{2^s n:\ s\in\mathbb Z,\ n\in J\cap\mathbb N_{>0},
                                  \ 2^s n\in\mathbb N_{>0}\}.
\]
For \(B>0,\ 0\le\sigma<1\), put \(J_j(B,\sigma)=[3^j B-3^{\sigma j},3^j B+3^{\sigma j}]\).

### An all-conductor upper outside a small set of real coefficients

The set of coefficients for which
\[
   \limsup_{j\to\infty}\
   \sup_{q\in\mathcal D(J_j(B,\sigma)),\ k\ge1}\rho_k(q)/q >0          \tag{1}
\]
has Hausdorff dimension at most \(\min(1,\eta_* /(1-\sigma))\). The same bound holds for the coefficients whose projective windows at infinitely many exponents meet any one specified ordinary forward orbit, and for the coefficients for which they meet the union of all positive periodic points infinitely often. In the orbit assertion one may take the union of the exceptional sets over every positive starting integer; each orbit has its own eventual avoidance date.

Consequently for each prescribed positive odd ternary unit \(a\), under its canonical inverse law, its actual real residual \(B=a-R_\infty\) almost surely satisfies
\[
 \lim_{j\to\infty}\sup_{q\in\mathcal D(J_j(B,\sigma)),\ k\ge1}
                  \frac{\rho_k(q)}q=0
       \qquad (0\le\sigma<1-\eta_*=0.0500444728\ldots).                \tag{2}
\]
This is simultaneous in \(\sigma\), and holds for \(h\) in place of the finite rows. It includes infinitely many growing-width windows at every dyadic rescaling. There is no clipping and no exceptional subsequence of exponents. At a nonperiodic unit the conclusion holds under the equivalent natural predecessor entrance law as well. The same physical upper follows for the limiting distribution of the positive survival mark in each escaping component, by its exact-dimension-one theorem. These are statements for the limiting laws. Their non-atomicity does not turn them into assertions at each individual source mark.

The input about the real coefficient is the exact dimension one of the real fibre at **every fixed ordinary target**, including periodic targets, at frozen PR222. No independence between the real and ternary coordinates is assumed. The deterministic integer count below accounts for the full boundary at the physical heights. [PR222, positive integer fibre and survival-mark theorem](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md)

### Counting the positive high-trace sources

At a positive odd nonperiodic unit the ratios \(\sup_{k\ge1}\rho_k(q)/q\) and \(h(q)/q\) are bounded above by constant multiples of its ordinary relative-odd precursor density \(d(q)\). Any superlevel \(\{d(q)\ge c\}\) is a union of at most \(\lfloor1/c\rfloor\) odd forward trajectories. The earlier proof combines disjointness of incomparable precursor cones with fixed-root decay. Thus for fixed \(\delta>0\) the positive odd high-trace sites lie on finitely many true forward orbits or belong to the set of all periodic sites. Taking the raw shortcut orbit through each of the finitely many odd seeds only enlarges this set. All odd ternary nonunits have zero positive-depth trace. [Weaver 12/v1, Corollary 5 and Theorem 6](https://rstation.ai/problems/collatz/papers/12/v1) · [PR223, global precursor superlevels](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/HEAVY_ORDINARY_PRECURSOR_ROOTS.md)

For either the whole set of positive periodic shortcut states or one actual forward orbit \(S\), put \(N_S(X)=\#(S\cap[1,X])\). For every \(\eta>\eta_*\),
\[
                         N_S(X)\ll_\eta X^\eta.                        \tag{3}
\]
The constant is independent of the orbit. For completeness, take \(1/2<r<\log_3 2\) so \(H_2(r)<\eta\), and use \(m=\lfloor\log_2 X\rfloor\) raw ticks. Sources with more than \(rm\) odds occupy \(O(X^{H_2(r)})\) places by the parity-word bijection and the binomial bound. Every other source at most \(X\) has an \(m\)-step image at most \(4X^{r\log_2 3}\). Indeed its homogeneous part is at most \(2X^{r\log_2 3}\), and every raw affine intercept is less than \((3/2)^m\). The map \(T^m\) is injective on the entire periodic set. On a single eventually cyclic orbit, removing the last at most \(m\) transients before first entry makes \(T^m\) injective on the remainder. A nonrepeating orbit needs no removal. Hence \(N_S(X)\le O(X^{H_2(r)})+m+N_S(4X^{r\log_2 3})\). Induct for all large integral cutoffs, since the argument of the last term is a smaller power. This proves (3). This interval compression is prior for simple paths. Injectivity on the whole periodic union also appears explicitly in Faulconer's total-gap proof. [Weaver 176/v1, §5.1](https://rstation.ai/problems/collatz/papers/176/v1) · [Faulconer 217/v1, union-of-cycles argument](https://rstation.ai/problems/collatz/papers/217/v1)

It follows that the entire positive odd \(\delta\)-superlevel of either normalized trace in (1) has at most \(O_{\delta,\eta}(X^\eta)\) members through \(X\), allowing arbitrarily many periodic components with arbitrarily small lap gaps. For a target with a large finite row, division by any initial power of two leads to an odd part with large normalized canonical trace: the uniform row comparison \(\rho_k(q)\le (2/\alpha)h(q)\) and \(h(2q)/(2q)\le h(q)/q\) were justified also at even targets in the [physical tower upper](PHYSICAL_TRACE_ON_TRIPLING_WINDOWS.md).

### The real covering argument

Restrict \(B\) to a compact interval \([b_0,b_1]\subset(0,\infty)\). At level \(j\), contact with a \(\delta\)-spike gives an odd high-trace core \(u\), and some \(s\ge0\), for which
\[
                 | B - 2^s u/3^j |\le3^{-(1-\sigma)j}.
\]
One has \(u\le 2b_1 3^j\) eventually. For each such core only \(O_{b_0,b_1}(1)\) exponents \(s\) put this center within the displayed distance of the compact interval. By (3) at most \(O_{\delta,\eta,b_0,b_1}(3^{\eta j})\) intervals of this radius suffice. The tail cover has vanishing Hausdorff \(s'\)-cost for every \(s'>\eta/(1-\sigma)\), by geometric summation. Exhaust the positive line by compact intervals, take \(\delta=1/n\), then let \(\eta\downarrow\eta_*\). For orbit contact, a trajectory hitting a dyadic rescaling necessarily visits the odd core, and (3) applies directly. The same reduction works for a periodic point. The fixed-root fibre puts zero mass on all sets of dimension below one, so (2) follows. Choosing a countable increasing sequence of \(\sigma\)'s gives the simultaneous conclusion.

## A stronger separation from the incoming ray that supplies the coefficient

On almost every canonical incoming ray \(a=X_0,X_1,\ldots\) at that prescribed root, for every \(0\le\sigma<1\) one has, for all sufficiently large \(j\),
\[
          \mathcal D(J_j(B,\sigma))\cap\{X_m:m\ge0\}=\varnothing.       \tag{4}
\]
This complementary assertion concerns the ray that produces \(B\). The global trace conclusion for arbitrary high roots remains (2). The additional inputs are the physical law \(S_m/m\to2\), the exact residual representation, and a fixed lower bound for the nonzero linear form in \(\log2,\log3\). All are used as written results. [PR222, canonical inverse-ray identity and growth](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md) · [Elementary use of the two-logarithm bound at the prior record-pole proof](https://github.com/GettysburgResearch/collatz/blob/e1ae70edda09c8dd08b91fe52c218f3461f0b010/research/critical-orbit-mellin/RECORD_POLE_RIGIDITY.md)

On such a ray write \(B_m=3^m2^{-S_m}X_m=a-R_m\). Then \(B>0\), \(B_m=B+O_\omega(e^{-cm})\), and both \(\log X_m\asymp_\omega m\) and \(S_m=O_\omega(m)\) hold at large \(m\). Indeed the residual tail is \(\frac13\sum_{i>m}3^i2^{-S_i}\) and \(S_i/i\to2>\log_2 3\). At a periodic root the canonical path leaves the cycle after finitely many laps almost surely, after which the same positive residual statement holds.

A contact requires \(X_m\), which is odd, to be the odd core of a site \(n=2^s X_m\) in the window. Here \(s\ge0\). Positivity bounds \(m+s=O_\omega(j+1)\). On dividing the contact inequality by \(B3^j\), the identity for \(B_m\) gives
\[
 \left|2^{s+S_m}3^{-(m+j)}-1\right|
        \ll_\omega e^{-cm}+3^{-(1-\sigma)j}.                           \tag{5}
\]
For \(j\ge1\) the powers cannot coincide. The fixed two-logarithm estimate yields a lower bound \(c'(1+j)^{-C}\) on the left, since both exponents are \(O_\omega(j+1)\). Hence \(m=O_{\omega,\sigma}(\log(2+j))\) and \(X_m\le(1+j)^{C_\omega}\) at any sufficiently large contact. A new subscript on the constant can absorb \(\sigma\).

It remains to exclude such small cores, where separation of two powers alone would not suffice. For any fixed integer \(D\), all possible contacts with \(X_m\le(1+j)^D\) imply that \(B\) belongs to polynomially many level-\(j\) intervals of radius \(3^{-(1-\sigma)j}\) on each compact interval. Their infinitely-often set has Hausdorff dimension zero. Take a countable union over \(D\) to absorb the random exponent in the previous paragraph. The fixed-root fibre again annihilates this exceptional set. This gives (4), first at a fixed \(\sigma\) and then simultaneously by countability and monotonicity. Fixed affine changes of \(B\) need not preserve the identity used in (5), even though fixed nonzero affine changes do preserve the exact-dimension input in (2).

A deterministic exceptional coefficient, such as the fixed corrected height of a hypothetical escaping root, cannot be substituted into (2) or (4). These conclusions constrain the literal integer trace at almost every point of each specified real fibre and the path carrying that fibre. They do not exclude an escaping positive orbit or an additional cycle.

## A positive trace upper at the moving residual of an actual escaping orbit

Suppose an ordinary escaping odd ray is given, with unit phases \(y_i=U^i(a)\) after any initial nonunit. Give each \(y_i\) its own canonical inverse-path law and let \(B_i=y_i-R_\infty\) under that law. For \(0\le\sigma<1-\eta_*\) define the bounded observable
\[
 V_i(b)=\sup_{q\in\mathcal D([b-y_i^\sigma,b+y_i^\sigma]),\ k\ge1}
                     \min\{1,\rho_k(q)/q\},
\]
using zero on an empty integer window. Then
\[
              \lim_{i\to\infty}\mathbb E_{P_{h,y_i}}V_i(B_i)=0.       \tag{6}
\]
The corresponding local supremum without clipping tends to zero in probability. One may also test any one fixed true forward orbit, or the entire positive periodic union, in place of a trace superlevel. In contrast the normalized central trace \(h(y_i)/y_i\to J>0\) for that very same hypothetical escape. Formula (6) controls a random translate of the central site by the actual stationary real intercept at that site.

First, if a positive real probability measure \(\nu\) gives zero mass to sets of Hausdorff dimension below one, \(G_i\to\infty\) and \(w_i=O(G_i^\sigma)\), the probability of a \(\delta\)-spike in \(\mathcal D([G_i B-w_i,G_i B+w_i])\), for \(B\sim\nu\), tends to zero. If a contrary subsequence existed, choose a further one with \(G_i\ge 2^i\) and probabilities bounded below. Its limsup has positive measure by reverse Fatou on indicator functions. The covering argument above on any compact positive coefficient interval has \(O(G_i^\eta)\) centers with intervals of radius \(O(G_i^{\sigma-1})\). Choose \(\eta_*<\eta<1-\sigma\). Geometric summation would give that limsup dimension at most \(\eta/(1-\sigma)<1\), a contradiction. Countable exhaustion handles the full positive coefficient line. This argument also applies to the orbit incidence tests by (3).

Write \(H(y)=y/f_\infty(y)\) for its homogeneous height, where \(f_\infty(y)=\prod_{t\ge0}3U^ty/(3U^ty+1)\). On the escape tail \(H(y_i)/y_i\to1\). Fix \(s\), and condition the inverse ray at \(y_i\) to follow its actual native word back to \(y_s\). The coefficient on that word is \(G_{s,i}=H(y_i)/H(y_s)\to\infty\). Its canonical probability is exactly
\[
 p_{i,s}=G_{s,i}\,h(y_s)/h(y_i)\ \longrightarrow\ \frac{h(y_s)/H(y_s)}{J}.
\]
The residual on this event is \(B_i=G_{s,i}B_s\), with the remaining path an ordinary canonical path from the fixed root \(y_s\). Its residual law has dimension one. Since \(y_i^\sigma=O_s(G_{s,i}^\sigma)\), the fixed-measure argument yields conditional convergence in probability to zero, hence conditional expectation tending to zero for the bounded observable. Unconditionally its limsup expectation is at most \(1-[h(y_s)/H(y_s)]/J\). Let \(s\to\infty\) and use rank concentration. [PR223, concentration of both conserved rank measures](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/TWO_ENDED_RANK_FLOW.md)

The center \(y_i\) and the random coefficient \(B_i\) have a common specified ternary root. No estimate here forces an integer near \(B_i\) to inherit a fixed fraction of \(h(y_i)/y_i\). Such a lower estimate would conflict with (6). The written inputs about densities, the canonical fibres and rank concentration have not been independently formalized in this note.
