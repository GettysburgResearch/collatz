# Higher-order additive uniformity for ordinary invariant Collatz labels

**Written proof using the two source-qualified estimates in §1 and published nilmanifold theorems.** Let \(T(2n)=n,\ T(2n+1)=3n+2\). Given any ordinary invariant label \(f:\mathbb N_{>0}\to\{0,1\}\), put
\[
 c_N=N^{-1}\sum_{n=1}^N f(n),\qquad a_N(n)=f(n)-c_N .
\]

**Theorem.** For every fixed \(s\ge2\), \(\|a_N\|_{U^s[N]}=o(1)\), uniformly over all such \(f\). For every fixed connected simply connected rational filtered nilmanifold \(X=G/\Gamma\) of fixed degree, uniformly over adapted polynomial sequences \(g:\mathbb Z\to G\), Lipschitz functions \(F:X\to\mathbb C\) with \(\|F\|_{\rm Lip}\le1\), and finite arithmetic progressions \(P\subset [N]\),
\[
 \left|N^{-1}\sum_{n\in P}a_N(n)F(g(n)\Gamma)\right|=o(1).             \tag{1}
\]
Here and below \([N]=\{1,\ldots,N\}\). Each source label may vary with \(N\). The empirical means \(c_N\) may also vary.

In particular this answers the higher-step uniformity question left after the polynomial-phase result in PR200. The applicable external ingredient is an implication *inside* the Frantzikinakis–Host argument, after its multiplicative-input step. The label \(f\) is never assumed multiplicative. The missing implication for full convergence is described in §7.

## 1. Ordinary-source inputs

For \(R\ge2\) put \(u_R(t)=f(\lfloor R2^t\rfloor)\) on \(0\le t<1\), interpreted periodically, and let \(\theta=\log_2 3\bmod1\). The inputs are
\[
 \|u_R(\cdot+\theta)-u_R\|_1=o(1),\quad
 \sup_{I\subset[N]\text{ interval}}\left|\sum_{n\in I}a_N(n)\right|=o(N),\quad
 \sum_{n<N}|f(n+1)-f(n)|=o(N).                                      \tag{2}
\]
All errors here are uniform in \(f\). These are written conclusions of [PR200, macroscopic rigidity §1](https://github.com/GettysburgResearch/collatz/blob/39918be724038ac550d77c7fc95d17e05251dfc6/research/regularity-rigidity-20261124/continuation/MACROSCOPIC_RIGIDITY.md). Its inputs are the counted-fusion bound for actual tripling pairs and implication from adjacent changes to tripling defects in [PR146 at f431078](https://github.com/GettysburgResearch/collatz/tree/f431078244e868dc699fad011044f0d5e7f76437). The clock convention agrees because invariant colors are constant on entire forward components. In particular (2) applies to the indicator of the standard basin and to the indicator of any union of forward components.

For fixed step \(d\), a residue class intersected with an interval has centered total \(o(N)\) uniformly in the endpoints. Partition into consecutive \(d\)-blocks. Moving the value at the chosen residue to other places in its block changes the block comparison by at most \(d\) times its internal variation. Use the last two bounds of (2), including the two incomplete end blocks at an \(O(d)\) cost. Uniformity over **all** arithmetic progressions follows by first discarding those of step \(d>D\) at cost \(N/D+1\) and then taking \(D\) large. In particular
\[
 \sup_{P\subset[N]\text{ progression}}\left|N^{-1}\sum_{n\in P}a_N(n)\right|=o(1). \tag{3}
\]

## 2. A nilsequence pair estimate and its inputs

Use total \(\sigma\)-equidistribution in the Frantzikinakis–Host convention. Every zero-Haar-mean test of Lipschitz norm at most 1 has average on every progression of absolute size at most \(\sigma\), with the normalization \(1/N\) even for short progressions. For \(s_0\)-step \(G\), write \(G_{s_0}\) for the last nontrivial **lower central** group. Distinguish it from the fixed filtration used to define adapted polynomial maps. A vertical function of frequency \(\chi\) satisfies \(F(zx)=\chi(z)F(x)\) for \(z\in G_{s_0}/(G_{s_0}\cap\Gamma)\).

**Pure pair estimate.** Fix \(X\), its rational filtration, distinct positive integers \(p,q\), nonzero vertical character \(\chi\), a Lipschitz bound and \(\tau>0\). There exist \(\sigma>0,\ N_0\) such that, if \(L\ge N_0\) and \(h(n)\Gamma\) is totally \(\sigma\)-equidistributed on \([L]\), then
\[
 \sup_{P\subset[L]\text{ progression}}
 \left| L^{-1}\sum_{n\in P}F(h(pn)\Gamma)\overline{F(h(qn)\Gamma)}\right|\le\tau . \tag{4}
\]
This holds uniformly in allowed \(h,F\). To locate the external argument precisely, start at equation (7.4) of Frantzikinakis–Host (FH). Sections 7.5–7.9 derive failure of total equidistribution of \(h\) from a large sum of exactly this form. The progression in (7.4) is arbitrary for the remainder of that argument. Their torus decomposition in §6.2 explicitly fixes **distinct positive integers** \(p,q\). Proposition 6.5 and the iterated-commutator Proposition 6.6 produce the top central translations with exponents \(p^j,q^j\), \(j\ge1\). Since \(p^j\ne q^j\), these translations force the vertical pair integral to vanish, contrary to a large pair average. The only use of primes is earlier, in §7.4 where Kátai's criterion produces one pair from multiplicativity. Here the pair comes from §4 below. If \(h(0)\ne1_G\), write \(h(0)=a\gamma\) with \(a\) in a bounded fundamental domain and \(\gamma\in\Gamma\). Replace \(h(n)\) by \(a^{-1}h(n)\gamma^{-1}\) and \(F(x)\) by \(F(ax)\). The translated function has the same top character and a uniformly bounded Lipschitz norm. Haar measure is invariant, and both \(a\) and \(a^{-1}\) induce uniformly Lipschitz translations. This is the \(k=0\) case of FH §7.3. [FH, Theorem 5.2, §6.2 and §§7.3–7.9](https://arxiv.org/pdf/1403.0945)

**Affine pair estimate.** Suppose additionally \(b,c\) are fixed integers and \(m\) ranges over a progression \(S\) in a positive interval comparable to \([N]\), meaning, for fixed \(0<\alpha<\beta\), \(\alpha N\le m\le\beta N\). If \(g\) is sufficiently totally equidistributed on \([N]\) then
\[
 \left|N^{-1}\sum_{m\in S}F(g(pm+b)\Gamma)\overline{F(g(qm+c)\Gamma)}\right|\le\tau . \tag{5}
\]
Constants may depend on all the displayed fixed data. After interchanging factors and conjugating, take \(p>q\). Define
\[
 K=p-q,\quad h_0=pc-qb,\quad n'=Km+b-c,\quad H(t)=g((t+h_0)/K).
\]
There is an exact equality of paired values because \(H(pn')=g(pm+b)\) and \(H(qn')=g(qm+c)\). To interpret \(H\), extend one Taylor product representation of \(g\) to real arguments using unique real powers in \(G\). Each factor has the form \(g_j^{P_j(t)}\), \(g_j\in G_{(j)},\ \deg P_j\le j\). Composing with a rational affine map preserves these degree bounds, so the resulting restriction to integer arguments is an adapted polynomial map. This uses the group property for polynomial maps or equivalently the product-of-real-monomials description in [Green–Tao–Ziegler, Example 4.4](https://annals.math.princeton.edu/wp-content/uploads/annals-v176-n2-p11-p.pdf). Choices of extension away from integer arguments have no effect on the exact paired values.

Take \(L=\lceil C N\rceil\) large enough that all \(n'\) lie in \([L]\) for large \(N\), with \(C\) fixed. The sequence \(H\) is as totally equidistributed on \([L]\) as (4) requires if \(g\) is sufficiently totally equidistributed on \([N]\). Indeed, if \(H\) fails the required bound, FH Theorem 5.2 provides a nontrivial bounded horizontal character \(\eta\) with \(\|\eta\circ H\|_{C^\infty[L]}\) bounded by a fixed constant. Write the binomial coefficients of this torus polynomial as \(\alpha_j\bmod 1\), with representatives satisfying \(|\alpha_j|\ll L^{-j}\) for \(j\ge1\). Now \(g(n)=H(Kn-h_0)\). Each polynomial \({Kn-h_0\choose j}\) has integer binomial-basis coefficients of degrees at most \(j\), bounded in terms of \(K,h_0,j\). Substitution therefore gives \(\|\eta\circ g\|_{C^\infty[N]}\ll1\), and FH Lemma 5.3 precludes sufficiently strong total equidistribution of \(g\). This works also for different comparable scales \(L,N\). Finally the image of \(S\) under \(m\mapsto n'\) is a progression in \([L]\). Apply (4) at precision \(\tau N/L\), decreasing the initial precision by a fixed factor. [FH, §§5.1–5.2](https://arxiv.org/pdf/1403.0945)

## 3. An averaged test on a dyadic shell

Fix an accuracy, then restrict to \(R\) comparable to \(N\), with \(2R\le N\). We use \([R,2R)\), allowing real \(R\). For \(P\subset[N]\) a progression and \(F\) a bounded vertical function of a fixed nonzero character, put
\[
 B(n)=1_P(n)F(g(n)\Gamma),\qquad
 \phi(t)=(\log 2)2^t B(\lfloor R2^t\rfloor),\quad 0\le t<1 .
\]
Up to an \(O(1/R)\) endpoint error, the normalized shell sum \(R^{-1}\sum_{n\in[R,2R)}a_N(n)B(n)\) equals \(\int_0^1 (u_R-c_N)\phi\,dt\). Translating the test by \(i\theta\) on the circle costs \(O(i\|u_R(\cdot+\theta)-u_R\|_1)\). For fixed \(J\), (2) and Cauchy–Schwarz give the bound
\[
 o_{J}(1)+\left\|J^{-1}\sum_{i=0}^{J-1}\phi(\cdot+i\theta)\right\|_2.
 \tag{6}
\]
The squared norm has diagonal \(O(1/J)\), uniformly for \(\|F\|_\infty\le1\). We bound the distinct-rotation inner products for \(g\) sufficiently totally equidistributed. No correlation estimate for \(f\) has been substituted into these inner products.

## 4. Floors, progression masks and partial summation

For fixed \(i\ne j<J\), split the circle into intervals at the two wrap points of \(t+i\theta,\ t+j\theta\). On a piece, with \(x=R2^t\), the two integer arguments are \(\lfloor d_i x\rfloor,\lfloor d_j x\rfloor\), where each \(d_i=3^i/2^{e_i}\) is fixed on the piece and lies between \(1/2\) and \(2\). The constants are distinct because \(3^{i-j}\) is no power of 2. The product of the two test weights and \(dt\) becomes
\[
 (\log2)\,d_i d_j\,\frac{x\,dx}{R^2}.
\]
Choose a common positive denominator \(D\) with \(p=Dd_i,\ q=Dd_j\) positive integers. Write \(x=Dm+u,\ 0\le u<D\), and integrate in \(u\) while summing in \(m\). For each fixed \(u\) the arguments are now
\[
 pm+b,\quad qm+c,\qquad b=\lfloor d_i u\rfloor,\quad c=\lfloor d_j u\rfloor .
\]
Only finitely many \(b,c\) occur. The wrap-piece inequalities restrict \(m\) to an interval, and \(\alpha N\le m\le\beta N\) for some fixed positive \(\alpha,\beta\) as in (5). The two conditions \(pm+b,qm+c\in P\) additionally cut this interval by at most one congruence class, or give the empty set. This follows by solving two linear congruences and intersecting arithmetic progressions. Every prefix of the resulting progression remains an allowed progression in (5).

Apply (5) and partial summation with the weight \((Dm+u)/R\) on this interval. Both the supremum and total variation of the weight are bounded by 2. The integral for each pair is then bounded by \(O_{J,R/N}(\tau)\), including the harmless fixed length \(D\) of the \(u\)-integral. These estimates are uniform in the original progression \(P\). For a requested shell accuracy choose \(J\) first to make the diagonal in (6) small, then choose \(\tau\) to bound all the off-diagonal terms and finally \(\sigma,N_0\) in (5). Thus (6) is arbitrarily small whenever the original \(g(n)\Gamma\) meets this total equidistribution threshold on \([N]\).

## 5. From minor arcs to arbitrary polynomial nilsequences

For any prescribed error and fixed manifold, the shell conclusion extends to every zero-mean \(F\) of bounded Lipschitz norm. Smooth in the last lower-central torus (a product Fejér kernel suffices) and approximate uniformly by finitely many vertical Fourier modes with frequencies and Lipschitz constants bounded in terms of the manifold, the original Lipschitz norm and the error. Translation by an element of the compact central torus has uniformly bounded Lipschitz constant. Nonzero modes are covered by §§3–4. The zero mode descends to the quotient by the last lower-central group, remains zero mean, and has a bounded Lipschitz norm in the fixed quotient metric. Total equidistribution projects with a fixed constant loss. Induct on nilpotency class, ending with the trivial manifold. This is the vertical decomposition of FH §§7.1–7.2. Discard \(n\le\epsilon N\) and split the remainder into a fixed number of dyadic shells \(R=N/2^k\), completing down to a dyadic cutoff at most \(\epsilon N\). End cells and \(n=N\) cost \(O_\epsilon(1/N)\). We have proved that the left side of (1) is arbitrarily small for every zero-mean \(F\) when \(g\) is sufficiently totally equidistributed on \([N]\).

For general \(g\), apply the Green–Tao factorization theorem in FH Theorem 5.6. For \(1\le M\le M_1\) it gives
\[
 g(n)=\varepsilon(n)g'(n)\gamma(n).
\]
Here \(\varepsilon\) is \((M,N)\)-smooth, \(g'\) is totally \(\omega(M)\)-equidistributed in a member of a finite collection of rational connected subnilmanifolds, and \(\gamma\) is rational with \(\gamma(n)\Gamma\) of period at most \(M\). Fix the rational period classes and cut each into intervals of length at most a small fixed multiple of \(N\), chosen in terms of \(M\) and the desired accuracy. Replacing \(\varepsilon(n)\) by its value at one endpoint changes \(F\) uniformly by that accuracy because the smooth factor stays in a bounded set and all relevant group actions on the compact quotient have uniform Lipschitz bounds there (FH §§5.5, 8.6). More explicitly, for the right-invariant Mal'cev distance the error \(d_X(\varepsilon(n)y,\varepsilon(n_0)y)\le d_G(\varepsilon(n),\varepsilon(n_0))\) is uniform in \(y\). There are at most \(H(M)\) pieces for a suitable \(H\) independent of \(\omega\). Intersect each with \(P\).

On a piece choose \(\alpha\) in a finite bounded set of rational representatives with \(\gamma(n)\Gamma=\alpha\Gamma\). Then \(g'(n)\alpha=\alpha(\alpha^{-1}g'(n)\alpha)\). FH Corollary 5.5 transfers total equidistribution to the conjugate orbit on its rational subnilmanifold with tolerance \(\rho_M(\omega(M))\to0\) as \(\omega(M)\to0\). The test \(x\mapsto F(\varepsilon(n_0)\alpha x)\) has Lipschitz norm bounded as a function of \(M\). Subtract its Haar mean. The mean contributes \(o(1)\) after summing by (3). For the centered test apply the preceding minor-arc theorem on \([N]\) with its piece progression mask. There are finitely many relevant conjugated nilmanifolds and uniform Lipschitz bounds for each \(M\). Choose \(\omega(M)\) **before** the factorization, small enough to give the desired remaining error divided by \(H(M)\) on each one. The bounds \(H(M)\), the conjugates and the test norms depend on \(M\) independently of \(\omega\). After factorization \(M_1\) is fixed, so the maximum of the finitely many required thresholds for \(N\) and the finitely many errors in (3) are admissible. This proves (1). [FH, Theorem 5.6, Corollary 5.5 and §§5.5, 8.4–8.6](https://arxiv.org/pdf/1403.0945)

## 6. Interval Gowers norms and progressions of colors

Use the normalized interval Gowers norm, extending the function by zero from \([N]\) to \(\mathbb Z/M\mathbb Z\) for \(M>2^sN\) and dividing by \(\|1_{[N]}\|_{U^s(\mathbb Z/M\mathbb Z)}\). A norm bounded below for some fixed \(s\ge2\) produces, by the Green–Tao–Ziegler interval inverse theorem, a nonzero correlation with a bounded Lipschitz nilsequence from a fixed finite list of nilmanifolds of step at most \(s-1\). Its Lipschitz and correlation bounds depend only on the lower bound and \(s\). Equation (1) with \(P=[N]\) excludes this, uniformly for labels changing with \(N\). [Green–Tao–Ziegler, Theorem 1.3 and the lower-order results recalled in its introduction](https://annals.math.princeton.edu/wp-content/uploads/annals-v176-n2-p11-p.pdf)

For example fix \(k\ge3\), and for each position \(0\le j<k\) take any invariant indicator \(f_j\), allowing different components or their complements. Write \(c_{N,j}=N^{-1}\sum_{n\le N} f_j(n)\). For a uniformly chosen increasing \(k\)-term arithmetic progression within \([N]\),
\[
 \mathbb E_{\substack{x,d\ge1\\ x+(k-1)d\le N}}
     \prod_{j=0}^{k-1} f_j(x+jd)
       =\prod_{j=0}^{k-1}c_{N,j}+o_k(1).                              \tag{7}
\]
For the standard generalized von Neumann deduction, extend each factor and the interval indicators by zero outside \([N]\), choose a prime cyclic modulus between \(2^kN\) and \(2^{k+1}N\), and first allow all signed common differences. Modular progressions with all positions in \([N]\) are ordinary progressions of one signed difference since each consecutive difference has a unique representative in \((-N,N)\). Uniformly approximate the restriction to positive differences by trigonometric polynomials in \(d/M\) with arbitrarily small mean absolute error on the cyclic group. This can be done with a bounded number of modes at each fixed accuracy by convolution with a Fejér kernel, uniformly in \(M\), since the positive-difference interval has two endpoints. Expand the product into constant means times interval indicators and terms with at least one centered zero-extended factor. For a specified centered factor choose two *other* positions to absorb the character, using the invertibility of their nonzero index difference modulo the prime. Then the generalized von Neumann inequality for a \(k\)-term progression bounds that term by the centered factor's \(U^{k-1}\) norm. The favorable domain contains \(\asymp_k N^2\) pairs, so normalization preserves \(o(1)\). The estimate covers every prescribed pattern of basin memberships, including a pattern distinguishing the first and last positions. For \(k=2\) ordered pairs follow directly from (2) and summation by parts.

## 7. Consequence for the convergence problem

Under the separately sourced positive lower predecessor density theorem for each *fixed positive target coprime to 3*, any failure of Collatz gives standard-basin densities bounded away from both endpoints for all large \(N\). Indeed predecessors of 1 and of a nonconvergent positive unit lie on opposite sides. Then (7) gives every fixed binary color pattern on \(k\)-term progressions with positive lower frequency, quantitatively bounded below in terms of the two fixed target densities and \(k\). Equation (1) rules out a fixed-complexity nilsequence detecting a nonvanishing covariance with that genuine basin indicator, even when fitted separately at each cutoff. This is a restriction on a counterexample's ordinary basin. Finding any necessary finite-complexity additive bias for a nonstandard basin would contradict it. The functional equations compare proportional one-variable forms (for example \(n\) and \(2n\)); (7) averages two freely varying parameters and supplies no such bias for the functional equations themselves. Full ordinary convergence remains **OPEN**. [PR200, macroscopic rigidity §4 and its fixed-target source qualification](https://github.com/GettysburgResearch/collatz/blob/39918be724038ac550d77c7fc95d17e05251dfc6/research/regularity-rigidity-20261124/continuation/MACROSCOPIC_RIGIDITY.md)

**A genuine finite-defect control.** Let \(v(n)\) indicate whether the ordinary shortcut orbit from \(n\) ever visits 5. It satisfies every edge equality except \(5\mapsto8\), and exact doubling holds everywhere. The same high-input estimates (2) apply. In a shell of input size \(R\), truncate the PR146 pair comparisons at \(h=\lfloor\frac12\log_2 R\rfloor\). Both positive arms stay above 5 through this comparison for all sufficiently large \(R\), since every shortcut step is at least half its input. A meeting by \(h\) therefore gives identical visit-5 decisions. The PR146 bound for a fixed affine pair at that time costs \(O(R/\sqrt{\log R})\), by covering in full binary blocks of length \(2^h\). This applies to the pairs \(n,3n\) and \(n,n+1\), using the arbitrary-offset estimate in its same proof. The octave and interval arguments in (2) now apply literally. Consequently (1) and (7) hold for this particular \(v\). Every predecessor of 5 has value one, whereas every predecessor of 85 has value zero because \(85\mapsto128\mapsto64\mapsto32\mapsto16\mapsto8\mapsto4\mapsto2\mapsto1\) misses 5, and the forward orbit of 5 misses 85. The sourced positive lower density of each of those two unit-target predecessor sets thus gives two colors of positive lower density. This exhibits on the ordinary graph why higher-order uniformity and nontrivial color variance are compatible even under every edge equation save one. A closing use has to exploit information lost by the high-input estimates.

**Verification scope.** The asymptotic argument is written mathematics relying on the indicated primary literature and pinned repository inputs. Ordinary Python and optimized Python both reproduced 8,064 exact floor/pair checks, 48,384 progression membership checks and 8,064 progression shape checks. Local Lean 4.36.0 compiled the two denominator-cleared affine identities and injectivity of the reindexing in `DilateAlignment.lean`. No local or externally reported compilation of the analytic theorem is asserted.
