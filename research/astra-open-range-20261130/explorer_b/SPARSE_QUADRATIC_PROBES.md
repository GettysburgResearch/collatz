# Comparing sparse adaptive phase observations of prime squares with a smooth source

**SOURCE-QUALIFIED written result.** This concerns the information that can be read from a bounded, or slowly growing, number of chosen observations. A full shortcut trajectory can depend on many more observations.

Put \(L=\log N\), \(\nu=\log 2-(\log 3)/2\). Fix positive \(c,\beta,R\), with \(c<(2-\beta)/\nu\). A probe with nonnegative integer indices \(s,k,h\) returns
\[
 P_{s,k,h}(x)=\lfloor (3^k/2^s)x\rfloor\bmod 2^h,\qquad
 cL\le s\le(2-\beta)L/\nu,\quad |k-s/2|\le R\sqrt L,\quad h\log2\le B.
\]
For any fixed number \(j\) of probes and \(B=o(L)\), the entire adaptive transcript has distributions within \(O(N^{-\epsilon_j})\) in total variation for any two of the following inputs.

* \(x=n^2\) for an integer \(n\) uniform in \([N,2N]\).
* \(x=p^2\) for a prime \(p\) uniform there.
* \(x=u^2\) for a real \(u\) uniform there.
* \(x=\lfloor u^2\rfloor\) for the same smooth law.

A query can be any deterministic function of all replies so far. Independent randomness in the query rule can be mixed afterwards. The constants are uniform over query rules. For fixed \(0<a<1\), \(B\le L^a\), one may take \(j\le c_a\log L\) with error \(O(\exp(-L^{a'} /4))\) for some \(a'>a\) and \(c_a>0\) depending on the fixed constants. The joint reference law preserves exact linear resonances among the phases.

## Nonzero low harmonics after clustering the observation dates

Write \(\gamma_i=3^{k_i}2^{-(s_i+h_i)}\), \(e(z)=\exp(2\pi i z)\). Consider \(\Lambda=\sum_i m_i\gamma_i\), ignoring zero \(m_i\), with \(|m_i|\le K\). Write \(H=\log K\). For any cluster of these terms starting at date \(u\) and ending at \(v\), a nonzero cluster sum has size at least
\[
 3^{\min_i k_i}2^{-\max_i(s_i+h_i)}
 \ \ge\ \exp[-\nu u-(\log 2)(v-u)-B-C_R\sqrt L].
\]
This follows by factoring the common powers of 3 and 2 from an integer linear combination. All terms with dates at least \(w\) together have size at most \(j\exp[H+C_R\sqrt L-\nu w]\).

Sort all active terms by increasing date. Start a cluster at its first date \(u\). If the next date is \(w\), append it when
\[
 \nu(w-u)\le(\log 2)(v-u)+B+H+2C_R\sqrt L+\log(2j).
\]
Otherwise close the cluster at \(v\). A nonzero closed cluster dominates the entire remaining sum by a factor at least two. Discard a closed cluster whose sum vanishes and continue. The span of any cluster is at most \(C_0^j(B+H+2C_R\sqrt L+\log(2j))\) for a fixed \(C_0>1\), by induction on the displayed append rule. Taking the first nonzero cluster gives, after enlarging \(C_0\) and fixed constants, either \(\Lambda=0\) or
\[
 \exp[-(2-\beta)L-C_0^j C_R(B+H+\sqrt L+\log(2j))]
 \le |\Lambda| \le j\exp[H+C_R\sqrt L-\nu c L].
\]
For fixed \(j\), choose \(H=\zeta_j L+O(1)\) with sufficiently small \(\zeta_j>0\). For \(B\le L^a\), choose \(a'=(1+\max(a,1/2))/2\), \(H=L^{a'}+O(1)\), \(j\le c_a\log L\) with \(a'+c_a\log C_0<1\). Both choices put every nonzero harmonic in \([N^{-2+\delta},N^{-\delta}]\) in absolute value for a fixed \(\delta>0\) depending only on \(c,\beta\). Reducing \(\zeta_j\) below preserves \(\delta\).

## Prime and ordinary exponential sums

For every \(\Lambda\) in this range the real-source mean of \(e(\Lambda u^2)\) is \(O((N^2|\Lambda|)^{-1})\) by integration by parts. The integer-square mean is
\(O(|\Lambda|^{1/2}+N^{-1}|\Lambda|^{-1/2})\) by the second derivative test.

For prime squares apply [A. Ghosh, Theorem 2, Proc. London Math. Soc. 42 (1981), 252–269](https://doi.org/10.1112/plms/s3-42.2.252). Its estimate in this normalization, for the sum of \(e(\Lambda p^2)\log p\) up to \(X\), is
\[
 \ll_\varepsilon X^{1+\varepsilon}
          (q^{-1}+X^{-1/2}+qX^{-2})^{1/4}
\]
when \((a,q)=1,\ |\Lambda-a/q|<q^{-2}\). [A. Languasco and A. Zaccagnini, Lemma 2, pp. 7–8](https://arxiv.org/pdf/1206.0246) states the prime-square bound with their parameter equal to \(X^2\). Choose the last continued-fraction convergent to \(|\Lambda|\) with denominator at most \(\lfloor N^{2-\delta/2}\rfloor\), using the exact fraction if the expansion has already terminated. In the nonexact case the next denominator exceeds this cutoff, so \(q|\Lambda-a/q|\ll N^{-2+\delta/2}\) (taking the positive sign). The reduced numerator is nonzero since \(|\Lambda|\ge N^{-2+\delta}\). Hence \(q|\Lambda|\ge1-o(1)\). Thus \(q\gg N^\delta,\ q\le N^{2-\delta/2}\), and the convergent error is strictly below \(q^{-2}\). Conjugation handles the negative sign. Ghosh's bound is power-saving throughout \(N\le X\le2N\), also for the preceding endpoint \(N\). Partial summation and the ordinary prime number theorem show that the unweighted prime mean is \(O(N^{-\eta})\) for some fixed \(\eta>0\). Reduce \(\eta\) to cover the two preceding estimates. A vanishing harmonic has mean exactly one for all three samples.

## From harmonics to adaptive replies

For fixed probe indices let \(\theta_i=\gamma_i x\bmod1\). Any bounded real test \(g\), of absolute value at most one on the product torus, which depends only on the cells of grids with \(2^{h_i}\) equal intervals gives an arbitrary test of the transcript. Smooth \(g\) by the product of degree-\(K\) Fejér kernels. Every coefficient has absolute value at most one. There are at most \((2K+1)^j\) harmonics, so two sample means of the smoothed test differ by \(O((2K+1)^jN^{-\eta})\), because exact resonances cancel.

For the unsmoothing put \(\Delta=K^{-1/3}\). The Fejér displacement exceeds \(\Delta\) in a coordinate with probability \(O((K\Delta)^{-1})\), by its elementary inverse-square tail. Each coordinate by itself has discrepancy \(O(K^{-1}+N^{-\eta}\log(2K))\), by Erdős–Turán using the preceding harmonic estimate at all \(1\le m\le K\). The chance to be within \(\Delta\) of some boundary of any grid is therefore
\[
 O\big(j e^B(\Delta+K^{-1}+N^{-\eta}\log(2K))\big).
\]
These estimates prove the claim for the first three samples at fixed indices, after taking \(j\zeta_j<\eta/4\) in the fixed-\(j\) case. Rounding \(u^2\) down changes each \(\theta_i\) by at most \(\gamma_i\ll e^{-\nu cL+O_R(\sqrt L)}\). Choose \(\zeta_j\) small enough so this is less than \(\Delta\), and use the same boundary estimate. For the growing count the preceding losses are \(O(\exp(-H/3+o(H)))\).

The number of candidate index lists is at most \((O(L^3))^j\). For any given list, the event that an adaptive observation pursues this list and lands in any prescribed set of transcripts is one grid test at these fixed indices. Sum over the lists. In the growing-count case this extra factor is \(\exp(O((\log L)^2))\), absorbed by the stated error. Variable-length rules can be padded with a trivial observation.

## The trajectory-selection boundary

The probe at fixed \(s,k,h\) reads an affine source approximation to the physical state. If \(k=Q_s(x)\) and a small integer intercept digit is also given, one can read the next parity block from enough of these bits. The theorem supplies the law of choices determined by the observed probes. An external announcement of \(Q_s(x)\) based on the complete previous trajectory can carry more information than those probes. The law of a terminal selected grade or component, and the behavior of a fixed ordinary source, remain open from this calculation.
