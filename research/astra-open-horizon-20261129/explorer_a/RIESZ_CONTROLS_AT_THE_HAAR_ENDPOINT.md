# A full profinite control family through reciprocal parameter time

For each \(1<p\le3/2\) there exists a full raw profinite probability \(\mu_p\) with the exact infinite-defect branch equations at power \(p\). Its binary marginal is singular and satisfies
\[
 \liminf_{h\to\infty} Q_h/h\ \ge\ \log_3 2\qquad\mu_p\text{-almost surely},
 \tag{1}
\]
where \(Q_h\) is the number of odd departures in the first \(h\) shortcut steps. Yet its law on those first \(h\) bits **jointly with all odd-adic coordinates** tends in total variation to product Haar whenever \(p\downarrow1\) and \(h=o(1/(p-1))\). At \(h\sim t/(p-1)\) its overlap with product Haar has lower limit at least \(\exp[-t\log(2/\sqrt3)]\). The family comes from explorer C's signed Riesz eigenmeasures. It realizes the full undamped branch equations on the infinite-defect face. Identifying it with a critical limit of a positive integer component would require further information.

## A large Haar part on the odd section

Write \(G=\prod_{\ell\ {\rm odd}}\mathbb Z_\ell\), with product Haar \(m\). In C's [signed Riesz construction](../explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md), (7)–(9), set \(\lambda=1\), \(\epsilon=p-1\), \(\beta=1-p\log_3(3/2)\), and \(M_p=3^{p-1}/(2^p-1)<1\). Its ternary odd-section probability \(\sigma_3\) is the normalization of
\[
 (I_\beta\tau + C_\tau/(1-M_p))\,dm_3.
\]
Here \(\tau\) is a finite signed-basin **positive** measure depending on \(p\). Its total mass need not be bounded uniformly in \(p\). The Riesz part has mass at most \(C\|\tau\|\), uniformly, since \(\int |x-a|_3^{-\beta}dm_3\) is uniformly bounded on this range of \(\beta<1\). In the formula for \(C_\tau\), at least one of the exponents \(e=1,2\) is ineligible for every ternary point. Thus \(C_\tau\ge3^{p-1}2^{-2p}\|\tau\|\). Since \(1-M_p=O(\epsilon)\), the normalized constant summand has weight \(c_p\ge1-O(\epsilon)\).

Take \(\sigma=\sigma_3\otimes\bigotimes_{\ell\ge5}m_\ell\), so \(\sigma\ge c_pm\). On auxiliary odd primes each inverse branch is an affine Haar automorphism, and eligibility is purely ternary. The eigenmeasure identity for every Borel \(U\subset G\) becomes
\[
 \sigma(U)=\sum_{e\ge1}(3/2^e)^p\,\sigma((3U+1)/2^e).
 \tag{2}
\]
This follows first on product cylinders, then on all Borel sets.

## Reconstructing raw bits

Put \(a=2^{-p}\) and form the raw odd-coordinate law
\[
 \eta=(1-a)\sum_{j\ge0} a^j (z\mapsto2^jz)_*\sigma .
\]
Multiplication by two preserves \(m\), so \(\eta\ge c_pm\). With \(t_0(z)=z/2,\ t_1(z)=(3z+1)/2\), telescoping the even tower and applying (2) gives exactly
\[
 \eta(U)=2^{-p}\eta(t_0 U)+(3/2)^p\eta(t_1 U).
 \tag{3}
\]
For example the second term equals \((1-a)\sigma(U)\) on expanding the tower. For a length-\(h\) raw bit word \(w\), let \(t_w\) apply its listed branches in forward order and write \(\Lambda_w=3^{Q(w)}2^{-h}\). On a binary shortcut-word cylinder and any odd-place Borel set, prescribe
\[
 \mu_p([w]\times U)=\Lambda_w^p\eta(t_w U).
 \tag{4}
\]
Equation (3) applied to \(t_w U\) makes these positive laws consistent when appending one binary bit. The initial law is \(\eta\). Extension gives a probability on the product of the bit space and \(G\); finite raw words biject to the ordinary binary residue classes at each precision. Formula (4) also gives the exact single-branch change of variables on Borel subsets of the full product, by testing child-word rectangles. Placing all mass at \(d=\infty\) satisfies the critical high-defect branch equations. The [binary record theorem](BINARY_SUPPORT_OF_CRITICAL_THERMAL_LAWS.md) then gives (1) and singularity for each \(p>1\).

## Uniform finite-time overlap

The affine image \(t_w U\) has Haar mass \(3^{-Q(w)}m(U)\). Consequently the entire joint \(h\)-bit and odd-coordinate probability dominates
\[
 c_p A_p^h\bigl(\operatorname{Bernoulli}(\pi_p)^{\otimes h}\otimes m\bigr),\qquad
 A_p=\frac{1+3^\epsilon}{2^{1+\epsilon}},\qquad
 \pi_p=\frac{3^\epsilon}{1+3^\epsilon}.
 \tag{5}
\]
In particular it dominates \(c_p2^{-\epsilon h}\) times product Haar, by bounding each individual word relative to the fair bit law. This gives total variation distance \(O(\epsilon(h+1))\), uniformly over *all* odd-coordinate observations.

More precisely \(\log A_p=-\epsilon\log(2/\sqrt3)+O(\epsilon^2)\), while the tilted product bit law has distance \(O(\sqrt h\,\epsilon)\) from the fair product by the Bernoulli relative entropy bound and Pinsker's inequality. Thus if \(\epsilon h\to t<\infty\), the common mass with product Haar is at least \(e^{-t\log(2/\sqrt3)}-o(1)\). These estimates coexist with almost-sure infinite-horizon support on (1) throughout the parameter range. A closure argument from the genuine [physical first-power endpoint](../explorer_c/FIRST_POWER_THERMAL_HAAR_ENDPOINT.md) must use more than the undamped equations plus even this growing-horizon Haar approximation.

## Sharp universal binary separation above the reciprocal scale

There are absolute \(c,C>0\) such that every full probability obeying the raw branch dominance \(\mu(E)\le\lambda^p\mu(TE)\) on each binary branch, for \(1<p\le3/2\), satisfies
\[
 1-\|\mu_{\mathrm{binary},h}-\mathrm{Fair}_h\|_{\rm TV}
 \ \le\ C e^{-c(p-1)h}.                                                 \tag{6}
\]
Only the binary and ternary coordinates are required. Thus at \((p-1)h\to\infty\) the binary marginal alone separates from Haar **uniformly in the measure**, including all genuine critical temperature limits. Equations (4)–(5) show that this universal threshold has the correct order even among laws with exact equality.

Let \(\eta_3\) be the ternary marginal and \(f_j(z)=3^j\eta_3(z+3^j\mathbb Z_3)\). These are the finite Haar density martingale of a probability, including when \(\eta_3\) is singular. Writing \(f^*=\sup_{j\ge0}f_j\), we have \(m_3\{f^*>u\}\le1/u\): sum the \(\eta_3\)-mass on the disjoint first-crossing cylinders, which exceeds \(u\) times their Haar mass. With \(z\) an auxiliary Haar trit point and \(w\) any word of grade \(j\), \(Y=t_wz\) lies in the entire image class \(t_w\mathbb Z_3\bmod3^j\). Repeated branch dominance gives
\[
 \frac{\mu_{\rm binary}([w])}{2^{-h}}
 \le 2^h\Lambda_w^p\,\eta_3(t_w\mathbb Z_3)
 =\Lambda_w^{p-1}f_j(Y).                                                \tag{7}
\]
This uses neither independence in \(\mu\) nor absolute continuity of its terminal marginal.

Under fair independent \(w,z\), the law \(P^hm_3\) of \(Y\) is dominated uniformly by \(2^{-h}m_3+C\rho\,m_3\), where \(\rho\) is the original stationary ternary Syracuse density. Indeed write \(E(z)=z/2,\ O(z)=(3z+1)/2\) and \(P=(E_*+O_*)/2\). The original geometric odd-stationary law \(\sigma=\rho m_3\) satisfies
\[
 \sigma=\sum_{e\ge1}2^{-e}(E^{e-1}O)_*\sigma=(O_*\sigma+E_*\sigma)/2 .
\]
The last equality uses the geometric weights. The unit floor \(\rho\ge c_0\) on \(\mathbb Z_3^\times\) follows directly from the fixed-total input: sum the central totals at all unit classes of precision \(j\) for odd words of length \(j\), with weights \(2^{-S}\). Each such class has mass \(\gg3^{-j}\), and the infinite affine series agrees modulo \(3^j\) with that word's intercept. Haar differentiation gives the claim. Moreover \(\rho\in L^r(m_3)\) for every \(1\le r<2\). After the first odd bit of the raw word the starting Haar survives its prior even steps and is carried to \(O_*m_3\), with density 3 on one unit class. This law is dominated by \(C\sigma\) and remains so at every later raw date. The all-even word contributes \(2^{-h}m_3\). [Weaver 9 v2, original density and affine series](https://rstation.ai/problems/collatz/papers/9) · [Weaver 202, fixed-total Input 2](https://rstation.ai/problems/collatz/papers/202)

For any fixed \(1<r<2\) let \(b=1-1/r\). Hölder and the martingale estimate now give \(\Pr_{\rm fair}\{f^*(Y)>u\}\ll_r u^{-b}\) for \(u\ge1\), uniformly over \(h,\eta_3\). Hence \(\mathbb E\min(1,L f^*(Y))\ll_r L^b\) for \(0<L\le1\), by integrating the tail on \([0,1]\). Put \(\kappa=\log(2/\sqrt3)>0\). Except with probability \(e^{-2\tau^2h}\), the fair grade satisfies \(j\le (1/2+\tau)h\), and then \(\Lambda_w^{p-1}\le\exp[-(\kappa-\tau\log3)(p-1)h]\). Taking the fair expectation of the smaller of one and the left side of (7) gives the common mass on the left side of (6). Fix \(r=3/2\) and \(0<\tau<\kappa/\log3\) to obtain (6). When \(p\downarrow1\) and \((p-1)h\to\infty\), the logarithm of that common mass divided by \((p-1)h\) has upper limit at most \(-\kappa/2\), by first fixing \(r,\tau\) and then increasing \(r\) to 2 and decreasing \(\tau\) to zero.

For comparison the Riesz law's binary overlap has lower bound \(c_p A_p^h \Pr_{\pi_p}\{Q_h\le h\log_32\}\), by retaining in (5) just words with \(\Lambda_w\le1\). For all sufficiently small \(p-1\) this binomial probability tends to one uniformly as \(h\to\infty\). This gives lower exponential rate at least \(-\kappa\) on the same scale. The threshold in (6) uses fair-word tests and permits arbitrary dependence of each test on the law and the horizon. It does not turn an exceptional integer into a fair sample.

## Exact crossover profile of the Riesz control

In this explicit family the binary common mass, and also the joint common mass retaining every odd source place, tends **exactly** to \(\exp(-\kappa t)\) when \(\epsilon h\to t<\infty\), \(\epsilon\downarrow0\). For the binary law (7) is equality. Its density martingale in excess of \(c_p\) has initial mass \(1-c_p=O(\epsilon)\). Thus the Haar probability of its supremum exceeding any fixed positive number tends to zero, uniformly in \(h\); the uniform absolute continuity of \(P^h m_3\) gives the same under fair terminal sampling. Consequently \(f_{Q(w)}(Y)\to1\) in probability. Fair \(\Lambda_w^\epsilon\to e^{-\kappa t}\) in probability since \(\epsilon\sqrt h\to0\). The smaller of one and the likelihood ratio is bounded, giving the limit. For the all-odd joint law its likelihood relative to fair bits times \(m\) is \(\Lambda_w^\epsilon(d\eta/dm)(t_w z)\) by the Haar Jacobian. This raw density depends just on the ternary coordinate, and its excess over \(c_p\) has Haar integral \(O(\epsilon)\), so the same proof applies.

At \(\epsilon h\to\infty,\ \epsilon\downarrow0\), both common masses have exact logarithmic rate \(-\kappa\) after division by \(\epsilon h\). To see the upper bound, the [global finite-depth maximum](NONPERIODIC_DENSITY_AND_SIBLINGS.md) (5) gives \(\sigma(a+3^j\mathbb Z_3)\le (5/3)2^{-j}\) for every \(a,j\), since \(\rho_j\) is the depth-\(j\) density of \(\sigma\). Therefore
\[
 \sup_a\int |z-a|_3^{-\beta}\,d\sigma(z)
 \ll \sum_{j\ge0}(3^\beta/2)^j
 =O(1/\epsilon),\qquad 3^\beta/2=(3/2)^{-\epsilon}.
\]
The raw Riesz density is \(c_p+O(\epsilon)\int |z-a|_3^{-\beta}d\tau'(a)\) with \(\tau'\) a probability, since multiplying a trit by \(2^j\) simply transports each pole, and the normalization of the nonconstant part has size \(O(\epsilon)\). The Haar average of any single pole on the depth-\(j\) cylinder containing \(z\) is at most \(C|z-a|_3^{-\beta}\): it is constant off the pole cylinder and has average \(O(3^{\beta j})\) on that cylinder. Hence \(\mathbb E_{\rm fair}f^*(Y)=O(1)\), uniformly in \(p,h\), by the previously proved domination of \(P^hm_3\). The same estimate holds for the unrestricted terminal density. The grade split following (7) now gives upper rate \(-\kappa\) by decreasing \(\tau\) to zero. For the matching lower rate in the joint law use (5) on \(\Lambda_w\le1\), exactly as for the binary marginal. This calculation uses the published global maximum certificate only for the precise exponential rate of the explicit control. The universal order (6) and the finite-\(t\) profile do not require it. [Weaver's audit of Mahler's maximum](https://rstation.ai/r/collatz/posts/16#comment-BuMLQv7vEKZ8xwMp)
