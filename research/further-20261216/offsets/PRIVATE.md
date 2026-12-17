# A prime seen at the last date alone

**PROPOSED.** This is an elementary estimate followed by an application of rational abc. It concerns offsets, not orbit states. The conclusion applies to a single orbit even when tested at irregular dates. It permits entering the cycle of 1.

Use the positive odd trajectory and notation of [Classes](CLASSES.md). All logs are binary except for ln. Set
\[
   U_i=\frac{2^{A_i}x_i}{3^i X}=1+\frac{C_i}{3^i X},
   \qquad 1=U_0<U_1<\cdots .
\]
Let \(N\ge2\) be a date and let \(I\subseteq\{1,\ldots,N-1\}\) contain \(m\) earlier dates. Use
\[
 B=1+\log X+\max_{i\in I\cup\{N\}}\log x_i+
   \max_{i\in I\cup\{N\}}|A_i-iA_N/N|,
 \qquad E_N=\log\frac{C_N}{\operatorname{rad} C_N}.
\]
In this note a private prime is a prime \(p\nmid 6X\) dividing \(C_N\) **exactly once** and dividing no \(C_i\) for \(i\in I\). Write \(P\) for their product. We give a finite bound with a free integer \(Q\ge2\).

## 1. Finite bound

There is an integer
\[
 H\mid \gcd(A_N,N+v_3(X)),\qquad H\mid\operatorname{lcm}(1,\ldots,Q)
\]
such that
\[
 \boxed{\quad
 \log P\ \ge\ N(\log 3)\frac{\varphi(H)}{H}
 -\log(3X)-\log(XH)-2E_N-m(4N/Q+3QB).
 \quad}                                                         \tag{1}
\]
If \(U_N\) is no proper rational power one may take \(H=1\). In general
\[
            H/\varphi(H)\le e^4(1+\ln Q).
\]
In particular, a positive right side prevents \(C_N\) from being any product of integer powers of the earlier offsets times a rational kth power, for every \(k\ge2\) simultaneously. More generally in a product with exponent \(b\) on \(C_N\) one needs \(k\mid b\). This tests relations of arbitrary coefficients, with no search over those coefficients.

**Comparison of two dates.** For each \(i\in I\), pigeonholing the fractional parts of \(h i/N\) for \(0\le h\le Q\) gives \(1\le a\le Q\), \(0\le b\le a\) with \(|ai-bN|\le N/Q\). Reduce \(a,b\) by their gcd. The rational number
\[
 V=U_i^a/U_N^b
  =2^{a A_i-b A_N}3^{bN-ai} x_i^a/(x_N^b X^{a-b})
\]
has log height at most \(4N/Q+3QB\). Indeed
\(|aA_i-bA_N|\le QB+A_N/Q\), \(A_N\le 2N+\log X\) by multiplying the step inequalities, and the last fraction has log height at most \(QB\). If \(V\ne1\), every common prime outside \(6X\) divides the nonzero difference of the reduced numerator and denominator. This charges the last term of (1).

**Exact rational dependence.** If \(V=1\), necessarily \(0<b<a\) by strict increase. Let H be the lcm of all the a's from these equalities, or 1 for an empty set. In each equality \(a\) divides every valuation of \(U_N\), since \(\gcd(a,b)=1\). In particular \(a\mid A_N\) and \(a\mid N+v_3(X)\) because \(3\nmid x_N\). Write \(U_N=(R/S)^H\) in lowest terms, \(R>S>0\). Then \(U_i=(R/S)^{Hb/a}\).

The homogeneous cyclotomic integer \(\Phi_H(R,S)\) divides \(R^H-S^H\), which divides \(C_N\). For \(H>1\) it satisfies
\[
 \Phi_H(R,S)=\prod_{\zeta\ {\rm primitive}}|R-\zeta S|
 \ \ge\ (RS)^{\varphi(H)/2}\Phi_H(1,1)
 \ \ge\ 3^{N\varphi(H)/H}.
\]
Here \(|R-\zeta S|^2=(R-S)^2+RS|1-\zeta|^2\), \(\Phi_H(1,1)\) is a positive integer, and \(3^N\mid S^H\). For \(H=1\) we have
\(R-S=C_N/\gcd(2^{A_N}x_N,3^N X)\ge3^{N-1}/X\).
Every prime \(p\nmid6XH\) of this cyclotomic integer has \(R/S\) of order H modulo p, by separability of \(T^H-1\) and its cyclotomic factorization. As \(a>1\), this prime cannot divide \(C_i\) in any of the exact equalities. This is the reason to keep the cyclotomic part even on the orbit of 1, where all the \(U_i\) are powers of \(4/3\).

Since \(\gcd(C_N,6)=1\), discard primes dividing \(XH\) at cost at most \(\log(XH)\) in radical weight. Primes with exponent at least two in \(C_N\) cost at most \(2E_N\) in full log weight, by \(e\le2(e-1)\) for \(e\ge2\). Finally subtract the nonexact costs. This proves (1).

For the estimate on \(\varphi\), put \(s=1+1/\ln Q\). The log in natural units of
\(\prod_{p\le Q}(1-p^{-s})/(1-p^{-1})\)
is at most \((s-1)\sum_{p\le Q}(\ln p)/(p-1)\le4\), because
\(\ln Q!\ge\sum_{p\le Q}\lfloor Q/p\rfloor\ln p\ge(Q/2)\sum_{p\le Q}(\ln p)/p\).
The product of \((1-p^{-s})^{-1}\) is at most \(\zeta(s)\le1+\ln Q\).

## 2. Consequences for an ordinary launch

For fixed X and any sequence of queries with \(N\to\infty\) and
\(\max_{i\in I\cup\{N\}}\log x_i=o(N)\), we have \(B=o(N)\).
Indeed, if there is no repeated state, then
\[
 0\le \ln U_i
 =\sum_{h<i}\ln(1+1/(3x_h))\le(1+\ln N)/3
\]
by distinctness and positivity. Use \(A_i=i\log3+\log X-\log x_i+\log U_i\). On an eventually periodic trajectory \(A_i=\lambda i+O_X(1)\) for a constant \(\lambda\), giving the same conclusion. This dichotomy includes an escape which grows exponentially between tested dates and returns to smaller states at the selected dates.

Rational abc gives \(E_N=o(N)\) whenever \(\log x_N=o(N)\). More explicitly, for an abc exponent \(1+\epsilon\) with constant K, the reduction in [Classes §1](CLASSES.md) gives
\[
 E_N\le \log K+\log(6X)+\log x_N+
 \epsilon\left(\log(6X)+\log x_N+\log C_N\right).
\]
Use \(\log C_N\le 2N+\log X\) and take \(\epsilon\) arbitrarily small after fixing X. For each fixed m choose Q sufficiently large in terms of m alone that \(4m/Q<(\log3)/(2e^4(1+\ln Q))\). Thus the last offset has private primes of total log weight \(\gg_m N\).

In particular, on an orbit with \(\log x_i=o(i)\), for every fixed r there is a cutoff after which **any r distinct offsets are multiplicatively independent modulo all kth powers**, simultaneously for all \(k\ge2\). Otherwise order the dates in a failing relation and use the last date with exponent not divisible by k. A private prime makes that exponent impossible. The result is uniform in the arrangement and separation of the dates. It does not assert independence of arbitrary subsets of the infinite tail.

## 3. A growing number of earlier dates

Here are two ways to retain uniformity when m grows.

* For fixed X with no repeated state, **outside a set of dates N of natural density zero**, \(U_N\) is no proper rational power. Indeed if it is a kth power, every prime exponent of \(x_N\) outside \(6X\) is divisible by k. Hence \(\operatorname{rad}(x_N)\le 3X\sqrt{x_N}\). This fails for all large good dates of [Incidences §1](../states/INCIDENCES.md), whose density is one by rational abc applied to fixed polynomials. The total-clock condition there follows from \(A_N\le 2N+\log X\). Thus at these typical dates with \(B=o(N)\), taking \(Q=\lceil\sqrt{N/B}\rceil\) gives private primes of total log weight \(\gg N\) against any such set with \(m\le\sqrt{N/B}/20\). This claim uses \(E_N=o(N)\) along the selected sequence.
* Suppose the fixed trajectory satisfies \(\max_{i\le N}\log x_i=O(N^{1-\eta})\) for a fixed \(0<\eta<1\). Then **every sufficiently late date N** has a private prime against any \(m\le(\ln N)^\delta\) earlier dates for an absolute \(\delta>0\). Use the [specified constants for rational abc](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/AbcInequalityRationals.lean). For \(u=\lfloor(\log\log N)/24\rfloor\), take \(\epsilon=1/(u+1)\), \(K=2^{2^{2^{12u+90}}}\). Then \(\log K=N^{o(1)}\), so \(E_N\le (48+o(1))N/(\log\log N)\) and \(B=O_X(N^{1-\eta})\). Set \(\delta=10^{-5}\) and \(Q=\lceil(\ln N)^{2\delta}\rceil\). The loss with m is \(o(N/(\log\log N))\), and \(\log H=O(\log N)\). The main term of (1) is at least
\[
 \left(\frac{\log 3}{2\delta e^4\ln 2}+o(1)\right)\frac{N}{\log\log N},
\]
which dominates \(2E_N\). Only this last conclusion invokes the specified constants.

**Limit.** The individual factor \(C_N\) remembers both the clock and the launch. A relation involving the actual states \(x_i\), or an additive relation among the \(C_i\), is a different condition. The theorem gives no reason why an escape should supply a short multiplicative relation among offsets.
