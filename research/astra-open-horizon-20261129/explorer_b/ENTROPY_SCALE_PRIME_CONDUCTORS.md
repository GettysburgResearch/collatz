# The entropy threshold for most exponentially large prime conductors

Let \(p=\log_3 2\), \(k=\lfloor pn\rfloor\), and
\(h=-p\log p-(1-p)\log(1-p)\). Logs are natural. Write
\(\mu_{n,k,d}\) for the distribution of the cycle numerator \(B\)
of a uniform exact-grade word modulo \(d\). For a prime chosen uniformly
from \(e^{tn}\le d\le2e^{tn}\), the following hold for each fixed \(t\).

* If \(0<t<h\), except for a fraction \(O_t(e^{-c_t n})\) of the primes,
  \(\|\mu_{n,k,d}-U_d\|_{\rm TV}\le O_t(e^{-c_t n})\).
* If \(0<t<h/2\), with the same form of exception,
  \(\max_r|d\,\mu_{n,k,d}(r)-1|\le O_t(e^{-c_t n})\).
* If \(t>h\), the total variation distance tends to 1 exponentially
  at **every** such prime, since the distribution is supported on at
  most \(\binom nk=e^{hn+O(\log n)}\) residues.

Here \(c_t>0\) may vary from line to line. The first range reaches the
information-theoretic threshold on its open lower side. The second
gives a relative estimate for every residue at the same prime.
The results also hold under removal of imprimitive words and for
positive Syracuse compositions, including primitive ones. These are
statements about the whole dyadic prime interval. The exceptional
set can contain every prime there dividing \(2^n-3^k\).

The argument uses Montgomery and Vaughan's additive large sieve,
Theorem 1 in [*The large sieve* (1973)](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf),
and the classical prime number theorem. Related entropy-threshold
work for a fixed affine multiplier and independent increments is
[Eberhard–Varjú](https://arxiv.org/abs/2003.08117). Our variables are
the fixed-grade Collatz numerators. The all-conductor estimate for
smaller moduli is [GROWING_DIVISOR_MIXING.md](GROWING_DIVISOR_MIXING.md);
the complementary result on the full gcd at every relation modulus is
[COMPLETE_RELATION_GCD_LAW.md](COMPLETE_RELATION_GCD_LAW.md).

## Energy on a full block

Set \(N_{m,j}=\binom mj,\ T_{m,j}=2^{m-j}3^j\), \(Q=e^{tn}\).
The \(N_{m,j}\) numerators are distinct: for \(j>0\), their successive
one-positions can be recovered from the 2-adic valuations after
subtracting each preceding contribution. The values lie in
\([0,T_{m,j})\); place every one as late as allowed in the positive
sum defining \(B\) to get \(B\le 2^{m-j}(3^j-2^j)\).
The local Lean file verifies exact fixed-length/grade injectivity and
the support bound.

Write \(\langle\cdot\rangle\) for the average over primes in \([Q,2Q]\).
All fractions \(a/d,\ d\) prime in that interval and \(1\le a<d\),
are distinct and \(1/(4Q^2)\)-spaced on the circle. The large sieve
for the Fourier polynomial with coefficient \(1/N_{m,j}\) at each
numerator therefore gives
\[
 \left\langle\sum_{a=1}^{d-1}|\widehat\mu_{m,j,d}(a)|^2\right\rangle
 \ll (\log Q)\frac{T_{m,j}/Q+Q}{N_{m,j}}.                              \tag{1}
\]
The \(\log Q\) accounts for the number of primes. By Plancherel and
Cauchy–Schwarz, the mean total variation is at most half the square
root of this right side.

For relative pointwise error, split all \(m\) bits into two halves
of lengths \(m_i=m/2+O(1)\), condition on the grades \(j_1+j_2=j\)
and use \(B(uv)=3^{j_2}B(u)+2^{m_1}B(v)\). Both frequency maps are
permutations. Fourier inversion and Cauchy–Schwarz first on
frequencies and then on the prime average bound the conditional mean
relative error by the geometric mean of the two right sides in (1).
The grade-pair probability is \(N_1N_2/N_{m,j}\).
Now \(\sqrt{T_1T_2}=\sqrt{T_{m,j}}\), \(T_i\le3^{(m+1)/2}\), and
\(\sum_{j_1}\sqrt{N_1N_2}\le \sqrt{(m+1)N_{m,j}}\) by Vandermonde's
identity. Expanding
\(\sqrt{(T_1/Q+Q)(T_2/Q+Q)}\) with
\(\sqrt{a+b}\le\sqrt a+\sqrt b\) yields, uniformly in all grades,
\[
 \left\langle\max_r|d\mu_{m,j,d}(r)-1|\right\rangle
 \ll (\log Q)\sqrt{m+1}\,
 \frac{\sqrt{T_{m,j}}/Q+3^{m/4}+Q}{\sqrt{N_{m,j}}}.                   \tag{2}
\]
In particular, at \(m=n,\ j=k\), write
\(b(p)=\log2+p\log(3/2)\). The TV bound is exponentially small for
\(b(p)-h<t<h\). The pointwise bound is exponentially small for
\((b(p)-h)/2<t<h/2\), since \(h>\tfrac12\log3\).

## Shorter blocks fill the smaller exponential scales

Select an initial block of \(m\) bits, condition on its grade \(J\)
and on the entire suffix. Any affine translation and unit scaling
of the block distribution has the same two errors as that block, so
the full-law errors are bounded by the expectations of the block
errors under \(J\). Take \(p_n=k/n\). For every nonnegative \(F\),
\[
 \mathbb E_{\rm exact} F(J)
 \le O(\sqrt n)\sum_j N_{m,j}\,p_n^j(1-p_n)^{m-j}F(j).                 \tag{3}
\]
Indeed the exact-grade law is iid Bernoulli \(p_n\) conditioned on
its total, an event of probability \(\gg 1/\sqrt n\).
Put \(X_n=\sqrt{p_n^2+(1-p_n)^2}\) and
\(Y_n=\sqrt{3p_n^2+2(1-p_n)^2}\). Cauchy–Schwarz on \(j\) gives
\[
 \sum_j\sqrt{N_{m,j}}p_n^j(1-p_n)^{m-j}\le\sqrt{m+1}X_n^m.
\]
With an additional factor \(\sqrt{T_{m,j}}\), the right side becomes
\(\sqrt{m+1}Y_n^m\). Thus (1)–(3) and convexity give
\[
\begin{aligned}
 \langle {\rm TV}\rangle
 &\ll n^{O(1)}(Q^{-1/2}Y_n^m+Q^{1/2}X_n^m),\\
 \langle \max_r|d\mu(r)-1|\rangle
 &\ll n^{O(1)}(Q^{-1}Y_n^m+3^{m/4}X_n^m+QX_n^m).                      \tag{4}
\end{aligned}
\]
There is no charge of \(Q\) against an uncontrolled tail of atypical
local grades.

For clarity the elementary numerical margins at \(p=\log_3 2\) are
\(\log Y<0.20,\ -\log X>0.30,\ \tfrac14\log3<0.28,\ h>0.65,\)
and \(b(p)-h<0.30\). They follow, for instance, by evaluating the
displayed expressions on \(0.630<p<0.632\). They persist for \(p_n\)
on sufficiently large rows. For the first line of (4), choose
\(m=\lfloor2tn\rfloor\) when \(t\le1/2\). The two exponents per block
length are then \(\log Y_n-1/4<0\) and \(\log X_n+1/4<0\).
For \(1/2<t<h\) use the full-block TV estimate. For the second line
choose \(m=\lfloor4tn\rfloor\) when \(t\le1/4\); the three exponents
are \(\log Y_n-1/4,\ \log X_n+\log3/4,\ \log X_n+1/4\), all
negative. For \(1/4<t<h/2\) use (2) with the full block.
The means are therefore exponentially small in every asserted range.
Markov's inequality gives the exceptional-prime assertions.

Proper powers have probability \(O(n^2e^{-hn/2+O(\log n)})\) on the
critical row, directly from their repeated-block binomial counts.
This changes TV by that absolute amount and the maximum relative
error by \(O(Q n^2 e^{-hn/2+O(\log n)})\), admissible in the second
range. A uniform composition is a word forced to start in 1, for which
\(B(1v)=3^{k-1}+2B(v)\); the remaining length and grade differ by 1
and have the same limiting proportion. The preceding arguments allow
these \(O(1)\) changes. The proper-power estimate persists on this
event of probability \(k/n\) bounded below. The large-sieve and
asymptotic arguments are written proofs.
