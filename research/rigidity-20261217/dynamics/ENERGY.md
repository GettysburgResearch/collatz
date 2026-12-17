# A polynomial rank bound from conditional variance

**PROPOSED written theorem.** For a primitive positive shortcut cycle of length M for \(3x+c\), let H be the number of odd departures and \(Q=M/\gcd(M,H)\). Let r be the Fourier rank of the height word \(x_t\), the number of nonzero complex Fourier coefficients. For any fixed positive odd c, as \(M\to\infty\),
\[
 \boxed{\quad r\ \ge\ Q^{\,\rho-o(1)},\qquad
     \rho=\frac13\left(1-\frac{13}{21\ln3}\right)>0.1455.\quad}      \tag{1}
\]
In particular \(r\ge M^{0.028}\) for sufficiently large M, using the published estimate on two logarithms specified below. With the elementary logarithm bound in the repository the same proof gives \(r\ge M^{1/365}\). The threshold is ineffective. These are restrictions on any such cycles, without an existence assertion.

This strengthens the rank consequence of [Joint](JOINT.md) and [Cycle](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/CYCLE.md). The proof needs only one prime at a time. **Counting the Fourier energy with weight the logarithm of the order lets those bounds add.** The elementary first-power version already gives \(Q^{1-1/\ln3-o(1)}\). We use a cube of the heights to optimize this argument. All rank conclusions here are about the heights themselves.

## 1. Projection in one coset

Write \(H/M=h/Q\) in lowest terms. Set \(\Delta=\log_3(2^M/3^H)\). As recalled in [Joint §§2–3](JOINT.md), \(\Delta=o(1)\) for fixed c and
\[
  \log_3 x_{t+b}=\log_3 x_t-bh/Q+n_{t,b}+\epsilon_{t,b},
          \qquad n_{t,b}\in\mathbb Z,\quad|\epsilon_{t,b}|\le\Delta       \tag{2}
\]
for arbitrary \(b\ge0\). Thus \(Q\to\infty\). We will use all powers \(p^a\mid Q\), not just the full powers.

Take \(p^e\Vert Q\), \(p^f\Vert M\), and \(1\le a\le e\). Put
\[
     N=p^{f-a+1},\quad B=p^{e-a+1},\quad b=M/N.
\]
On a coset \(t+jb\), \(0\le j<N\), the phases \(-jbh/Q\bmod1\) are a uniform grid of denominator B, with repetitions. Indeed \(b\) has p-adic valuation \(a-1\) and contains all powers of other primes in Q. Fix any positive integer m and take \(y=x^m\) pointwise. We claim on that coset
\[
       1-\frac{(\sum y)^2}{N\sum y^2}
          \ \ge\ \gamma_m-O_m(\Delta+B^{-1}),\qquad
       \gamma_m=1-\frac{2(3^m-1)}{m\ln3\,(3^m+1)}.                  \tag{3}
\]
The left side is the minimum over \(\lambda>0\) of the average of \((1-\lambda y)^2\). Use the periodic function
\[
       g_m(s)=\min_{n\in\mathbb Z}(1-3^{m(s+n)})^2 .
\]
This is Lipschitz on the circle. In fact, setting \(R=3^m\), one uses the power \(z=3^{m(s+n)}\) in \([2/(R+1),2R/(R+1)]\), where both adjacent powers are at least as far from 1. The endpoints give equal errors. By (2), for any \(\lambda>0\), the average on our coset is bounded below by the average of \(g_m\) on a translate of the B-grid less \(O_m(\Delta)\). This is uniform in \(\lambda\) and in all integer lifts. The grid average differs by \(O_m(B^{-1})\) from
\[
   \int_0^1 g_m(s)\,ds
     =\frac1{\ln R}\int_{2/(R+1)}^{2R/(R+1)}(1-z)^2\,\frac{dz}{z}
     =\gamma_m .
\]
This proves (3).

## 2. Spectral averaging

Choose a mode of y randomly with probability proportional to its squared complex Fourier coefficient. Let D be its order. The projection onto functions constant on the cosets in §1 retains exactly the modes with \(p^a\nmid D\), since \(D\mid b\) is their survival test. On each coset the energy fraction lost by this projection is precisely the left side of (3). Hence
\[
 \begin{split}
 \mathbb E \ln\gcd(D,Q)
   &=\sum_{p^a\mid Q,\;a\ge1}(\ln p)\,\Pr(p^a\mid D)\\
   &\ge(\gamma_m-O_m(\Delta))\ln Q
          -O_m\left(\sum_{p\mid Q}\frac{\ln p}{p-1}\right)
    =(\gamma_m-o(1))\ln Q.                                       \tag{4}
 \end{split}
\]
For the last error, split the primes at any fixed large cutoff. Below it the contribution is bounded, above it the ratio to \(\ln Q\) is arbitrarily small. In particular some order D has \(\gcd(D,Q)\ge Q^{\gamma_m-o(1)}\). More generally any \(0<\delta<\gamma_m\) gives a positive lower bound, depending only on m and \(\delta\), for the energy fraction at orders with \(\gcd(D,Q)\ge Q^{\gamma_m-\delta}\), by (4) and the upper bound \(\ln Q\).

The support of the spectrum of \(y=x^m\) lies in the m-fold sum of the support for x. Each mode of order D therefore comes from orders \(D_1,\ldots,D_m\) for x with \(D\mid\operatorname{lcm}(D_1,\ldots,D_m)\). At least one of these has
\[
                         \gcd(D_i,Q)\ge Q^{\gamma_m/m-o(1)}.       \tag{5}
\]
Indeed \(\gcd(D,Q)\) divides the product of those m gcds. Since x is rational, all \(\varphi(D_i)\) primitive characters of that order occur. Use \(\varphi(D_i)\ge\varphi(\gcd(D_i,Q))\) and \(\varphi(n)\ge n^{1-o(1)}\). For the latter, take logarithms of the Euler product and split primes at a fixed cutoff as above. Taking \(m=3\) gives (1).

## 3. Transfer to M and to arbitrary distinct segments

Since \(Q\log_3 2-h=Q\Delta/M>0\), a bound
\[
                      \|q\log_3 2\|\gg q^{-A}\quad(q\ge1)
\]
gives \(Q\gg M^{1/(A+1)}\) for large M. One can take \(A=4.117\) by the estimate of Wu and Wang as stated explicitly in [Montgomery and Tenenbaum, Mathematika 63 (2017), p. 1083, (9)](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/153240/mtks0025579317000249.pdf#page=3). The norm there denotes distance to the nearest integer. The claimed \(0.028\) follows since \(\rho/5.117>0.0284\).

Alternatively [Log](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md) gives \(Q\ln 2-h\ln 3\gg h^{-52}\) directly, with \(h\le Q\le2h\) for large M from (2). This suffices since \(\rho/53>1/365\). The argument up through (5) uses no logarithm estimate.

Using the written continuation argument in [Rigidity §§1–4](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/RIGIDITY.md), the improved rank bound applies even with arbitrary erasures on one ordinary \(c=1\) segment. For clarity, suppose the first \(3n\) consecutive states are distinct with \(\log_2 x_0\le n/16\). If a characteristic-zero tensor agrees with \(x_{i+j+k}\), \(0\le i,j,k<n\), except on at most a fraction \(\varepsilon\) of cells, it must have slice rank
\[
                  \gg\min\{n^{0.028},\varepsilon^{-1/6}\} .       \tag{6}
\]
Drop the second term if \(\varepsilon=0\). Indeed if the rank s is below a sufficiently small multiple of the displayed minimum then \(n\gg s^2\) and \(\varepsilon\ll s^{-6}\) with the required constants. The continuation argument gives an actual periodic tail by \(n/6+s\), annihilated by a polynomial of degree at most s. This tail has period exceeding n by distinctness. Its Fourier rank is at most s, impossible by (1) and the M bound. With the elementary alternative the exponent in (6) may be replaced by \(1/365\).

The segment bound requires no assumption on what happens after the observed prefix. On a trajectory known to escape, the square-root bound of Rigidity remains stronger. Proving a contradiction for a cycle this way would still require forcing small rank or otherwise excluding high-order spectra.
