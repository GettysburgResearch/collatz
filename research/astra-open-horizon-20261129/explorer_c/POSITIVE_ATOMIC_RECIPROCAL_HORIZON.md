# The positive integer eigenmeasure at the reciprocal parameter horizon

Assume a nonperiodic escaping ordinary component \(C\). On **actual positive integers** take the established homogeneous height measure
\[
 \pi_p(n)=\frac{H(n)^{-p}}{\sum_{j\in C}H(j)^{-p}}
          =\frac{F(n)^p n^{-p}}{\sum_jF(j)^p j^{-p}},\qquad p=1+\epsilon>1,
\]
where \(F=n/H\) on \(C\) and zero elsewhere. The transport \(H(Tn)=\lambda H(n)\) makes this an exact raw profinite eigenmeasure at power \(p\): the mass of a source equals \(\lambda^p\) times its own target mass. In particular its branch equations agree with the undamped, infinite-defect equations discussed in the [critical endpoint packet](FIRST_POWER_THERMAL_HAAR_ENDPOINT.md). Here the sampling law is the ordinary homogeneous height weight at exponent \(p\), with no low-temperature limit. The actual real defect \(d(n)=H(n)-n\) is still available as a separate physical observable of the sampled integer. [PR223, positive atomic left eigenmeasures](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md)

## Joint law of scale, residue and survival

Write \(b=\operatorname{mean}(F)>0\), and let \(\rho\) be the ordinary limiting distribution of \(F\) on all positive integers. Then, under \(\pi_p\) as \(\epsilon\downarrow0\),
\[
 \epsilon\sum_nF(n)^p n^{-p}\longrightarrow b,\qquad
 (\epsilon\log n,\ \epsilon\log d(n),\ z(n),\ F(n))
          \Longrightarrow (E,E,U,A).                                  \tag{1}
\]
Here \(E\) is a mean-one exponential, \(U\) is full profinite Haar, and \(A\) has law \(a\rho(da)/b\) supported on \(0<a<1\). The three variables \(E,U,A\) are independent. The ordinary moment and proper minimum inputs for the stated \(F\) law are the ones in the [one-sided series and physical survival theorem](ORDINARY_HARDY_AND_TERNARY_RIESZ.md).

Indeed every moment of the compact mark has an ordinary mean by the sourced minimum/terminal laws, so polynomial approximation gives \(\rho\). No mass of \(\rho\) is at one: on each of finitely many possible minimum cells inside \(C\), \(F(n)\le F(m)<1\) at its fixed minimum \(m\); outside \(C\) the mark is zero, and the omitted minimum cells have arbitrarily small upper density by tightness. The size bias removes the atom at zero. For each continuous \(g\) the mark \(F(n)g(F(n))\) has the same conditional mean in every fixed residue class. Indeed the cited counted adjacent-fusion argument gives \(\sum_{n\le X}|F(n+1)-F(n)|=o(X)\), which passes to this continuous function by uniform continuity. Cycle through the residue classes and use their unrestricted mean.

For fixed \(u>0\), summation by parts up to \(X_\epsilon=\exp(u/\epsilon)\) sends any bounded sequence of ordinary mean \(b_0\) to
\[
   \epsilon\sum_{n\le X_\epsilon} n^{-1-\epsilon}a_n
        \longrightarrow b_0(1-e^{-u}).
\]
The analogous full sum tends to \(b_0\). Apply this with the finite-conductor restriction and mark test just proved. Replacing \(F\) in its leading factor by \(F^p\) costs \(o(1)\) after the normalization, since \(a^{1+\epsilon}\to a\) uniformly on \([0,1]\). This proves the independence of \(E,U,A\). Finally \(\log(d(n)/n)=\log(F(n)^{-1}-1)\) is tight because the limiting \(A\) belongs to \((0,1)\); hence the second scale equals \(E\) in the joint limit.

## A separation from the continuous Riesz control using binary observations alone

Fix \(t>0\) and integers \(h\) with \(\epsilon h\to t\). Let \(W_h\) comprise the length-\(h\) binary residue cylinders of the first \(\lfloor2^h e^{-\sqrt h}\rfloor\) positive integers. Equivalently these are their length-\(h\) raw parity words, since the word map is a permutation of those residues. Their total Haar mass is at most \(e^{-\sqrt h}\). Nevertheless (1) gives
\[
                  \liminf\pi_p(W_h)\ge1-2^{-t}.                       \tag{2}
\]
The integer cutoff itself has normalized logarithm tending to \(t\log2\). This argument uses positive representatives and only \(h\) binary observations.

For comparison take the full profinite infinite-defect family \(\mu_p\) in [the signed Riesz lift](../explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md). That previous result of this pass gives common mass at least \((\sqrt3/2)^t-o(1)\) with product Haar on the same binary window, even jointly with all odd-adic coordinates. It follows that
\[
 \liminf_{\epsilon\downarrow0}
       \|\pi_p|_{h\,\mathrm{bits}}-\mu_p|_{h\,\mathrm{bits}}\|_{\rm TV}
             \ \ge\ (\sqrt3/2)^t-2^{-t}>0.                            \tag{3}
\]
In fact (2) bounds the first measure on the specific event \(W_h\), while the second assigns it probability at most \(1-(\sqrt3/2)^t+o(1)\). Thus the exact native equations and the continuity of the Haar endpoint allow two quantitatively separated laws at this finite scaled time. The comparison uses one explicit continuous solution. No bound of this kind against every possible profinite solution follows.

At shorter finite conductors the positive physical law itself satisfies
\[
      \|\pi_p\bmod M-u_M\|_{\rm TV}
          \ll_C\sqrt{\epsilon\log(2+M)}
          \qquad (\epsilon\log(2+M)\le1).                              \tag{4}
\]
Use the dyadic shift calculation in the [signed ordinary control](FIRST_POWER_THERMAL_HAAR_ENDPOINT.md). On a successful counted fusion of \(n,n+j\), either both marks vanish or their homogeneous heights agree exactly. In the latter case \(|F(n+j)^p-F(n)^p|\le 2j/n\) for \(1<p\le2\), by the bounded derivative on \([0,1]\) and \(F\le1\). The resulting weighted sum of these successful-pair differences is \(O(1+\log(2+M))\), cutting at \(n=j\). The failed-pair term is \(O(\sqrt{\log(2+M)/\epsilon})\) by the same growing-gap prefix estimate, and (1) supplies the normalizer. If \(\epsilon\log M\to\infty\), almost all ordinary mass is on \(n<\sqrt M\) by (1) and tightness, and its total variation distance from uniform tends to one. Formula (3) retains a distinction already where \(\epsilon\log M\) is one fixed positive constant. All arguments in this note are written proofs.

## Exact large-window exponent from the ordinary tail

Write \(O_{p,M}=1-\|\pi_p\bmod M-u_M\|_{\rm TV}\) for the common mass. Uniformly along \(\epsilon\downarrow0\) and \(M\to\infty\), the physical tail satisfies
\[
        \pi_p(n\ge M)=(1+o(1))M^{-\epsilon},\qquad
 \pi_p(n\ge M,\ n=r\bmod M)\le
             (b^{-1}+o(1))M^{-1-\epsilon}                             \tag{5}
\]
for all residues. For the first statement, summation by parts on \([M,\infty)\) uses the ordinary mean of \(F\) and uniform approximation by \(F^p\): the relative error after division by \(M^{-\epsilon}/\epsilon\) tends to zero because the summatory error is \(o(X)\) uniformly for \(X\ge M\). Divide by (1). For the classwise upper, use \(F^p\le1\) and compare the decreasing weights of one progression with one term at \(M\) plus the integral divided by \(M\). The unnormalized bound is \(M^{-1-\epsilon}(1+1/\epsilon)\).

At finite \(\epsilon\log M\to u>0\), the tail is consequently dominated by \((e^{-u}/b+o(1))u_M\). Dividing that submeasure by the maximum of one and its domination constant yields a common part. Conversely the set of small positive representatives up to \(M e^{-\sqrt{\log M}}\) has negligible Haar mass and ordinary mass at least \(1-e^{-u}-o(1)\). Thus
\[
      \min(b,e^{-u})\le\liminf O_{p,M}\le\limsup O_{p,M}\le e^{-u}.
                                                                        \tag{6}
\]
In particular the exact finite-window answer is \(e^{-u}\) whenever \(u\ge\log(1/b)\). For arbitrary \(\epsilon\log M\to\infty\), (5) places the entire physical tail under Haar for all large indices. Using also a cutoff \(B_M=M^{1/(1+\epsilon)}\), we have
\[
 (1+o(1))M^{-\epsilon}\le O_{p,M}
                \le B_M/M+\pi_p(n>B_M)
                \le (2+o(1))M^{-\epsilon/(1+\epsilon)}.
\]
Hence \(\log O_{p,M}/(\epsilon\log M)\to-1\). For \(M=2^h\) the physical common-mass decay rate per \(\epsilon h\) is exactly \(-\log2\); the continuous Riesz family's exact rate is \(-\log(2/\sqrt3)\) by [A's profile](../explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md). These constants distinguish the two branch-equation solutions even when both common masses are tending to zero. The additional input behind the physical rate is the ordinary mean of the positive source weights, not a new estimate for arbitrary profinite eigenmeasures.
