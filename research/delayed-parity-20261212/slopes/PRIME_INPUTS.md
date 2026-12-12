# Arithmetic inputs for the prime-label argument

**Dependency guide and elementary estimates.** The label theorems
are proposed written arguments. Here is the separation between the
prime inputs and the dynamical inputs.

* [Prime labels (1)–(2)](PRIMES.md) uses the ordinary prime number
  theorem on fixed proportional intervals. Its fixed-progression
  corollary uses the prime number theorem in fixed reduced classes.
  The two classical statements can be found, for example, at
  (1.5) and its discussion in
  [Green and Tao, *Linear equations in primes*](https://arxiv.org/pdf/math/0606088).
  Section 1 below proves the upper sieve bound needed on short
  intervals and in progressions. [PRIME_GRIDS §1](PRIME_GRIDS.md)
  gives the full local exponential sum calculation using Vaughan's
  identity. There is no prime number theorem invoked on short cells.
* [Prescribed prefixes](PRIME_PREFIXES.md) proves (2) on the
  absolute scale \(N/(\phi(q)\log N)\) for \(q=N^{o(1)}\).
  For the **relative** statement (1) with \(q=2^h\) it also uses
  the zero-free region, log-free density estimate and explicit formula
  in [Maynard, *On the Brun–Titchmarsh theorem*, Propositions 6 and 8
  and (4.4)–(4.5)](https://arxiv.org/pdf/1201.1777).
  The application for moduli supported on fixed primes is given
  in PRIME_PREFIXES §4.
* [Sums of primes](PRIME_SUMS.md) uses these same estimates, allowing
  a possible exceptional real character at auxiliary moduli, and
  [Green and Tao, *Restriction theory of the Selberg sieve*,
  Propositions 3.1 and 4.2 (4.8)](https://www.numdam.org/item/JTNB_2006__18_1_147_0.pdf).
  The application to the form \(qv+r\) and arbitrary subsets of
  its prime values is in PRIME_SUMS §2. The prime sum calculations
  are included to give the dependence on the history length.
* The independent dynamical inputs are the scalar counted fusion
  estimate in PR231, the precritical path, order, landing and spectral
  arguments of PR230, the joining estimate of PR222, and the pair
  estimate proved here, with links and pins in
  [PRIMES](PRIMES.md) and [CURVES](CURVES.md).
  The arithmetic separation step of CURVES §1 uses the Subspace
  Theorem cited there.

## 1. Divisors and progression upper bounds

Write \(\mu_M\) for Möbius, \(\tau\) for divisor count and
\(\phi\) for Euler's totient. The divisor estimate
\(\log\tau(m)\ll\log m/\log\log m\) for large m follows by
splitting the primes at \(\sqrt{\log m}\). For smaller primes,
the sum of the logarithms of one plus the exponents is
\(O(\sqrt{\log m}\log\log m)\). For larger primes the sum of
the exponents is \(O(\log m/\log\log m)\). We also use
\(m/\phi(m)\ll\log\log m\). In the Euler product for this ratio,
primes exceeding \(y=\log m\) contribute a bounded factor as there
are \(O(\log m)\) of them. The remaining product is at most a
constant times \(\zeta(1+1/\log y)\ll\log y\). Indeed the
logarithmic cost of replacing \(1/p\) by \(p^{-1-1/\log y}\)
is \(O(\sum_{p\le y}(\log p)/(p\log y))=O(1)\), by partial summation
and the elementary Chebyshev bound or the prime number theorem.

Here is the form of Brun–Titchmarsh used in the notes. In an
interval of length H the number of primes in a fixed reduced
class modulo q is
\[
             \ll H/(\phi(q)\log(H/q))\qquad(H/q\ge 2),
\]
also for \(q=1\). Put \(Y=H/q,\ z=Y^{1/10}\). We may take Y
large. Use the squarefree integers \(d\le z\) coprime to q and
write \(G=\sum_d 1/\phi(d)\). For those indices define
\[
        y_r=\mu_M(r)/(\phi(r)G),\qquad
        \lambda_d=d\sum_{r:\ d\mid r}\mu_M(r/d)y_r .
\]
Then \(\lambda_1=1,\ |\lambda_d|\le d\) and
\(\sum_{d:\ r\mid d}\lambda_d/d=y_r\) by inversion. Majorize
primes exceeding z by \((\sum_{d\mid n}\lambda_d)^2\).
Counting multiples in the progression gives at most
\[
    z+ Y\sum_{d,e}\frac{\lambda_d\lambda_e}{[d,e]}+O(z^4)
         =z+ Y\sum_r \phi(r)y_r^2+O(z^4)=z+Y/G+O(z^4),
\]
where the equality of quadratic forms uses
\(\gcd(d,e)=\sum_{r\mid d,\ r\mid e}\phi(r)\).
Grouping integers according to the product of their distinct
prime factors gives \(G\ge\sum_{n\le z,\ (n,q)=1}1/n\).
Factoring an arbitrary integer as a product of one supported on
primes dividing q and another coprime to q gives
\(\sum_{n\le z}1/n\le(q/\phi(q))G\). This proves the claimed bound.
