# The positive reciprocal-height Gibbs limit and its signed integer fibers

**SOURCE-QUALIFIED written theorem on a putative ordinary escaping component.** Fix such a component \(C\), its homogeneous height \(H\), \(F(n)=n/H(n)\) on \(C\), and \(F=0\) elsewhere. We use the raw shortcut \(T(2j)=j,\ T(2j+1)=3j+2\). With \(p>1,\ q\ge p\), normalize \(W_q(n)=n^{-p}F(n)^q\) to a probability and keep the positive scale \(v=q/n\) as well as the profinite integer \(z=n\). Every subsequential law has finite exponential moments in \(v\) of all orders below one. The exact limiting edge identities exclude mass at positive \(v\) on each ordinary positive periodic component. They permit a complete family of finite laws on each **ordinary negative periodic component**, including laws with continuous \(v>0\), even though the source normalization comes from positive integers. A centered ensemble has a further exact all-conductor \(2,3\) identity and excludes the trit atom \(-1\).

The real reflected correction and the positive-scale conformal obstruction have substantial priority. PR223 already shows \(d=H-n>1\) at every odd source, proves superlinear \(d\)-sublevel counts in each fixed ternary class, and gives an order-\(1/q\) ordinary high-moment lower bound. Its joint real/binary/ternary model keeps every centered tilt \(0\le c\le1\) and admits simultaneous terminating positive finite realizations. PR215 has an earlier squared-tilt model. The actual normalized limit, signed-diagonal fiber classification and exact valuation law below complement those results; they do not supersede the prior finite-realization theorem. [PR223, additive defect and loss endpoint](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md) · [PR223, real-scaled conformal component and earlier inputs](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/REAL_SCALED_CONFORMAL_COMPONENT.md) · [Ordinary Gibbs normalization](ORDINARY_HARDY_AND_TERNARY_RIESZ.md)

## 1. Real stress in the normalized original ensembles

For an odd source the reflected defect \(d(n)\) obeys \(d(n)=(1+2^e d(Un))/3\), and its convergent series has lower bound one. If \(h=v_2(n+1)\), its first \(h-1\) odd gaps are one and the next is at least two. That last source has defect at least \(5/3\); unwinding the rise steps gives
\[
                 d(n)\ge 1+(2/3)^h.                                 \tag{1}
\]
Even lifts obey \(d(2n)=2d(n)\). In particular \((n+1)/H(n)<1\) throughout the true component. Both \(F\) and \((n+1)/H(n)\) approach one on the escaping forward tail. Consequently both normalized high-power ensembles escape every fixed finite set of ordinary starts, by comparing that set to one fixed source with strictly larger mark.

For every \(0<A<1\) there is a cutoff \(N_A\), and a \(C_{A,p}\), such that for large \(q\)
\[
       \sum_{n\ge N_A}W_q(n)\exp(Aq/n)
                  \le C_{A,p}\sum_n W_q(n).                         \tag{2}
\]
To prove this first use only odd \(n\), and follow \(k\) odd steps to \(y\). Their affine form is \(y=\lambda(n+B)\), with \(\lambda=3^k/2^S\) and \(B=\tfrac13\sum_{j=0}^{k-1}2^{S_j}3^{-j}\ge 1-(2/3)^k\). Hence
\[
       W_q(n)=\lambda^p(1+B/n)^{-(q-p)}W_q(y).
\]
Choose \(k\) so the lower bound for \(B\) exceeds \(A\); then choose \(N\) and the lower \(q\)-cutoff so \((1-p/q)n\log(1+B/n)\ge A\) for every odd \(n\ge N\). Sum the inequality over all eligible words heading to \(y\). Their sum of \(\lambda^p\) is at most \([3^p/(2^p-1)]^k\), independently of \(y\). For even lifts \(n=2^j u\) with odd \(u\ge N\), use \(W_q(2^j u)=2^{-pj}W_q(u)\) and \(q/n\le q/u\). There are finitely many \(u<N\). For each such \(u\in C\), \(-\log F(u)>0\), and for sufficiently large \(N_A\) all its lifts above \(N_A\) satisfy \(A/n\le-\log F(u)/2\). Their total tilted numerator is exponentially small in \(q\). It is negligible compared with the denominator: choose a fixed component source with \(F\) arbitrarily close to one. This proves (2), including the small odd parts of potentially huge even starts.

The probability of \(n<N_A\) tends to zero. Thus the distributions of \((v,z)\) are tight on \([0,\infty)\times\widehat{\mathbb Z}\), and each weak limit \(\mu\) satisfies \(\int e^{Av}d\mu<\infty\) for \(A<1\), by truncation and (2). The argument permits an atom at \(v=0\); no positive lower mass at \(v>0\) follows.

## 2. Exact limiting branch measures

For every bounded continuous test, the restrictions to the even and odd binary half-cylinders are given by
\[
 \begin{split}
 \mu|_{z\text{ even}}&=2^{-p}[(v,z)\mapsto(v/2,\,2z)]_*\mu,\\
 \mu|_{z\text{ odd}}&=(3/2)^p
   [(v,z)\mapsto(3v/2,\,(2z-1)/3)]_*
           [\,1_{z=2\bmod3}e^{-v/2}\mu\,].                          \tag{3}
 \end{split}
\]
The first equality is exact already at finite \(q\). In the second take \(y=(3n+1)/2\) and \(x=(2y-1)/3\). Then
\[
 {W_q(x)\over W_q(y)}=(3/2)^p(1-1/(2y))^{q-p},
 \qquad {q\over x}=\frac{3(q/y)}{2-1/y}.
\]
On bounded \(q/y\) the factors converge uniformly to the ones in (3) as \(y\to\infty\). Use tightness and the escape of fixed positive starts; the finite ratio is bounded by \((3/2)^p\). The residue domains are clopen, and division by three on its legal domain is a continuous profinite map. This proves (3) along the same weak subsequence on all finite conductors.

Write \(\mu_a\) for the scale measure on \(v>0,\ z=a\), for an ordinary signed integer \(a\). Let \(y=Ta=\lambda a+c\) with \((\lambda,c)=(1/2,0)\) or \((3/2,1/2)\), according to its parity. Since each fixed contributing branch has a unique image, (3) yields \(\mu_a=\lambda^p[v\mapsto\lambda v]_*[e^{-cv}\mu_y]\). The rescaled, locally finite measures
\[
                  d\nu_a(v)=e^{-a v}v^{-p}\,d\mu_a(v)
\]
therefore satisfy \(\nu_a=[v\mapsto\lambda v]_*\nu_y\), using \(y=\lambda a+c\). This conjugation retains the affine constant.

Let \(a\) be on a nonzero signed cycle, and let \(D\) be the product of its shortcut multipliers on one lap. It is different from one by prime factorization. Its lap form is \(a=Da+B\) with \(B>0\), so \(D<1\) on a positive cycle and \(D>1\) on a negative one. The measure \(\nu_a\) is invariant under multiplication by \(D\). On a positive cycle any mass in a compact scale annulus with positive lower endpoint repeats at unbounded scales. Since \(d\mu_a=v^pe^{av}d\nu_a\), this contradicts finiteness. All preimages on the ordinary positive periodic component have zero mass at \(v>0\). The zero fixed point is also excluded: \(a=0,\ D=1/2\), and the factor \(v^p\) already grows unboundedly.

On a negative cycle root \(a\) choose any finite measure on \([1,D)\) and extend it multiplicatively \(D\)-periodically on \((0,\infty)\) as \(\nu_a\). Transport it along every vertex of the signed component by the unweighted edge identity. Different arrival times differ by laps, hence give the same measure. Reinsert \(v^pe^{zv}\) on every \(z<0\). This describes every positive-scale law satisfying (3) on that component, including its normalization as a restriction of a probability. Conversely every such choice gives a finite total measure: each \(\nu_z\) is a scale translate of \(\nu_a\), so the mass of any half-open annulus \([u,Du)\) is the same finite constant. Partition in annuli for \(|z|v\). This bounds each \(\int v^p e^{-|z|v}d\nu_z(v)\) by a uniform constant times \(|z|^{-p}\), using the geometric decay at zero and exponential decay at infinity. Now sum over distinct ordinary negative integers. Every legal ordinary inverse branch remains on the component, so the extension by zero satisfies (3) on the full joint space.

Taking \(d\nu_a=dv/v\) gives the explicit law
\[
     d\mu(v,z)=\frac{\sum_{a\in C_-}\delta_a(dz)\,
                         v^{p-1}e^{-|a|v}\,dv}
                    {\Gamma(p)\sum_{a\in C_-}|a|^{-p}}.              \tag{4}
\]
For the component of \(-1\), every exponential moment below one is finite and the critical one diverges by the single \(-1\) fiber. Thus the range in the actual-limit bound (2) cannot simply be extended to exponent one by the limiting identities alone.

## 3. Centering at the negative fixed point

Write \(m=n+1\), \(F_1(n)=m/H(n)\), and normalize
\(\widetilde W_q(m)=m^{-p}F_1(m-1)^q\) on \(m\ge2\) with \(m-1\in C\). The shifted shortcut is \(m\mapsto3m/2\) on evens and \(m\mapsto(m+1)/2\) on odds. The first branch preserves \(F_1\) exactly, including its odd-source domain in the original variable. Therefore, for all \(q\) and \(k\ge1\),
\[
       \widetilde P_q(3^k\mid m)
                   =(2/3)^{pk}\widetilde P_q(2^k\mid m).             \tag{5}
\]
Indeed \(m\mapsto 3^k m/2^k\) is a bijection from positive multiples of \(2^k\) to positive multiples of \(3^k\), preserving the component of \(m-1\) in both directions. No missing endpoint \(m=1\) enters for \(k\ge1\). On any fiber \(m=2^\alpha3^\beta u\), \((u,6)=1,\ \alpha+\beta=t\ge1\), the normalized conditional distribution of \(\beta\) is truncated geometric with ratio \((2/3)^p\) on \(0,\ldots,t\). All nonempty fibers have their full ladder. In particular in any weak profinite limit of these centered ensembles the atom \(m=0\) at the ternary place is absent, even though the uncentered equations (3) allow (4).

There is no automatic contradiction between the two limits. The centered-to-uncentered ratio of the **unnormalized** weights at \(n=m-1\) is \((1+1/n)^{q-p}\). On bounded \(v\) this tends to \(e^v\), exactly the exponential moment outside the proven interval (2). More precisely, if an uncentered subsequential law has any of the nonzero negative fixed-point-cycle laws in §2 on \(v>0\), its integral of \(e^v\) diverges already on the \(-1\) fiber: every repeated log annulus then contributes the growing weight \(v^p\). Fatou with compact truncations makes the centered/uncentered normalization ratio diverge. Consequently the centered probabilities give vanishing mass to each bounded \(q/n\) range along that same subsequence. The cutoff \(m=0\) at the ternary place can therefore disappear by a genuine change of scale. A uniform ordinary bound on that normalization ratio would rule out this signed fiber for uncentered limits; neither it nor a proof that every escaping positive component supplies that fiber is available.

**Evidence boundary.** The finite comparisons and the scale conjugation are algebraic. Equations (2)–(5) and the component classification are written proofs. The joint limiting laws (4) have not been identified as limits of the infinite positive escape product. The stronger simultaneous positive *first-hit* realizations for a related off-diagonal model remain those of the cited PR223 packet.

## 4. Simultaneous terminating realizations of a negative cycle at both finite places

The discrete scale-orbit models in §2 also survive a positive ordinary first-hit test. This extends the terminating construction in the cited PR223 real-scale paper, which used the \(-1\) rising ray and a nonzero ternary displacement to obtain finiteness even with zero exponential damping. Here the displacement is zero, the exponential parameter is positive, and any ordinary negative cycle may be used.

Fix a negative odd root \(a\) on a signed shortcut cycle. Write \(s\) for its raw period, \(j\) for its number of odd departures and \(D=3^j2^{-s}>1\) for its multiplier. For each \(k\) choose an arbitrarily large positive even \(E\) such that
\[
    t=(2^E-1)/3\equiv a\pmod {3^{(j+1)k}},\qquad
    P_k=D^{-k}(t-a)\longrightarrow+\infty .
\]
Indeed \(2^E\equiv3a+1\bmod 3^{(j+1)k+1}\) has solutions since 2 generates the units modulo powers of three, and all its exponents are even modulo the order because \(3a+1\equiv1\bmod3\). Then \(P_k\) is a positive integer divisible by \(3^k\) and by \(2^{sk+1}\), since \(t\) and \(a\) are odd. The positive source \(a+P_k\) has the prescribed cycle prefix for \(k\) laps: at each raw date the difference from the signed point is the product of its step multipliers times \(P_k\), and the required parity follows from the initial binary divisibility. At the end it reaches \(a+D^k P_k=t\), whose next odd successor is one. No earlier fixed-prefix state reaches one for large \(k\): all lap-start differences are at least \(P_k\), each partial-lap multiplier is one of a fixed finite set of positive numbers, and all signed cycle states are bounded.

Let \(H_{\rm hit}\) denote the product-corrected height stopped at the first visit to one, with terminal height one. It is homogeneous along the path preceding that visit, and \(H_{\rm hit}(t)=2^E/3=t+1/3\). At the starting point,
\[
              H_{\rm hit}(a+P_k)=P_k+D^{-k}(a+1/3).                  \tag{6}
\]
For any ordinary signed ancestor \(x\to a\), let its fixed path multiplier be \(\lambda_x\), and take any integer \(d\). Put \(R=D^d/\lambda_x\). Then
\[
       n_k=RP_k+x,\qquad H_{\rm hit}(n_k)=R[P_k+D^{-k}(a+1/3)].       \tag{7}
\]
For a *fixed finite collection* of such pairs and their connecting paths, (7) holds simultaneously for all sufficiently large \(k\). All potential denominator factors in \(R\) divide six, so \(RP_k\) is eventually integral and tends to zero at two and three. The source follows its fixed ancestor path to \(a+D^dP_k\) and then follows \(k-d\) laps to \(t\). The minimum difference from the signed state on these finitely many initial paths and all remaining laps tends uniformly to infinity. Integrality and parity along the extended lap segment follow also directly from \(D^dP_k=2^{s(k-d)}3^{-j(k-d)}(t-a)\), with sufficient ternary divisibility even for fixed negative \(d\). This proves positivity and the first-hit assertion.

Consequently \(n_k\to x\) at both finite places, \(q/n_k\to c/R\) for \(q=cP_k\) with fixed \(c>0\), and
\[
      P_k^p n_k^{-p}\,[n_k/H_{\rm hit}(n_k)]^{cP_k}
                        \longrightarrow R^{-p}\exp(cx/R).            \tag{8}
\]
These are exactly the unnormalized relative masses in §2 when \(\nu_a\) is supported on one multiplicative \(D\)-orbit of scales (up to the common factor \(c^p\)). The finite set and the scale seed can be prescribed in advance. This realizes each finite piece through actual simultaneous terminating paths, without identifying the full normalized ordinary ensemble, without asserting convergence on the other profinite coordinates, and with a first-hit product in place of the infinite escape product. Continuous gamma mixtures are mathematical solutions of (3); (8) asserts the finite realization on a single discrete scale orbit.

[CenteredLadder.lean](CenteredLadder.lean) locally verifies the exact centered even branch and its \(k\)-step \(2^k\)-to-\(3^k\) ladder. [Local Lean 4.36.0 receipt](../../../reports/astra-open-horizon-20261129/explorer_c/CenteredLadder.lean.log)
