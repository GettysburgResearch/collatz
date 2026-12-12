# A positive middle-slice test and a moderate-deviation correction

**Proposed written theorem, conditional only on the cited written inputs.**
Let \(T(2u)=u,\ T(2u+1)=3u+2\), let \(q_n\) count odd departures
in the first n steps, and put
\[
 M_n(k)=\sum_{1\le x\le 2^n:\ q_n(x)=k}\frac1x,
 \qquad \pi_n(k)=2^{-n}\binom nk,
 \qquad \nu=\log 2-\tfrac12\log 3,\qquad c=\tfrac12\log 3.
\]
Logs are natural. Write \(d_1\) for the logarithmic density of the
component of 1. For \(t=(2k-n)/\sqrt n\) in any fixed compact interval,
uniformly,
\[
 \frac{M_n(k)}{\sqrt{2n/\pi}}=
     c e^{-t^2/2}+\nu d_1\int_0^1 s^{-1/2}e^{-t^2/(2s)}\,ds+o(1).
                                                                    \tag{1}
\]
In particular every positive integer reaches 1 if and only if
\[
 \boxed{\displaystyle
   \limsup_{n\to\infty}\frac{M_n(\lfloor n/2\rfloor)}{\sqrt{2n/\pi}}
              \ \ge\ c+2\nu.}                                       \tag{2}
\]
This uses a single positive sum on a binary slice. Equivalently,
for each word of weight \(\lfloor n/2\rfloor\), with one positions
\(0\le i_1<\cdots<i_k<n\), sum the reciprocal of the positive
representative modulo \(2^n\) of \(-\sum_{a=1}^k 2^{i_a}3^{-a}\).
This follows by the affine iterate formula and the parity bijection.

There is a different normalization beyond the central window.
For \(h=n/2-k\), \(\sqrt n\ll h\le A\sqrt{n\log n}\) with
\(h/\sqrt n\to\infty\) and A fixed,
\[
 \frac{2h^2}{n^2}
 \left(\frac{M_n(k)}{\pi_n(k)}-2kc\right)\longrightarrow \nu d_1.       \tag{3}
\]
The first term alone at these k cannot distinguish the alternatives.
The proposed lower bound in (2) remains open.

## 1. A signed renewal on the grade lattice

Write \(\alpha=(1+z)/2\), and introduce the polynomials
\[
 D_n(z)=\sum_{x\ge1}\frac{z^{q_n(x)}-\alpha^n}{x},\qquad
 S_j(z)=\sum_{x\ge1} b_x z^{q_j(x)},\qquad
 b_x=\frac{3\mathbf1_{x\equiv2\pmod3}}{2x-1}-\frac1{2x}.
\]
Sums use increasing x. By the parity bijection, each coefficient in
the numerator of \(D_n\) is periodic modulo \(2^n\) of mean zero,
and the absolute sum in one period for coefficient k is at most
\(2\cdot 2^n\pi_n(k)\). The tail past the first period therefore costs
\(O(\pi_n(k))\) by summation by parts.

We use two inputs. First, with coefficient-sum norm and every B,
\[
 \sup_{j\ge0}\left\|\sum_{x>X} b_x z^{q_j(x)}\right\|_1
                      \ll_B (1+\log X)^{-B}.                         \tag{4}
\]
Indeed apply [PR215, native transfer (3), count marginal](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md)
to \((3\mathbf1_{x\equiv2\pmod3}-1)/2\) and use partial summation
with exponent \(B+2\). The error from the remaining \(O(x^{-2})\)
is absolutely summable. Second, [HARDY §1](../ramanujan/HARDY.md)
gives \(\sum_x b_x=\nu\), \(\sum_{x\in C_1}b_x=\nu d_1\) with ordinary
cutoffs, and strict positivity of the logarithmic density of each
nonempty component. This last input gives the equivalence in (2).

Splitting \(D_{j+1}\) by the first bit gives exactly
\[
 D_{j+1}=\alpha D_j+z(S_j-\nu\alpha^j)
                +\tfrac12\log2\,(z-1)\alpha^j.
\]
Indeed the centered degree-j terms from the even and odd inputs
are respectively \(D_j/2\) and \(z(D_j/2+S_j-\nu\alpha^j)\), by
the increasing odd image progression. Centering the first bit
costs the alternating harmonic series times \((z-1)\alpha^j/2\).
Iterate from \(D_0=0\), restore the mass
\((n\log2+O(1))\alpha^n\), and combine the elementary terms. This gives
\[
 M_n(k)= 2kc\,\pi_n(k)
   +\sum_{j=0}^{n-1}[z^{k-1}]\alpha^{n-1-j} S_j(z)
   +O(\pi_n(k)).                                                     \tag{5}
\]
In the first term we used \(n\pi_{n-1}(k-1)=2k\pi_n(k)\).
This grade recurrence is related to the parity-window increment in
[ONECLOCK](../pressure/ONECLOCK.md). It retains the grade accumulated
before reaching the signed source.

## 2. The local limit

By \(\|\pi_m\|_\infty\ll (1+m)^{-1/2}\), deleting \(x>X\) from every
\(S_j\) in (5) costs \(O_B(\sqrt n(1+\log X)^{-B})\).
Fix one remaining x and consider
\[
 K_n(x,k)=\sum_{j<n}\pi_{n-1-j}(k-1-q_j(x)).
\]
If \(x\in C_1\), then \(q_j(x)=j/2+O_x(1)\).
For \(m=n-1-j\ge\epsilon n\), the local binomial theorem by Stirling
gives summands
\(\sqrt{2/(\pi m)}\exp(-t^2 n/(2m))+o_{x,\epsilon}(n^{-1/2})\)
uniformly for bounded t. Sum by Riemann integration and bound the
omitted summands by \(O(\sqrt{\epsilon n}+1)\) before sending
\(\epsilon\downarrow0\). This gives the integral in (1) after division
by \(\sqrt{2n/\pi}\).

If \(x\notin C_1\), every odd input is at least 3 and
\(q_j(x)\ge\rho j-\log x/\log(10/3)\), with
\(\rho=\log2/\log(10/3)>1/2\), by the height bound
\(1\le T^j x\le x(10/3)^{q_j(x)}2^{-j}\).
The first \(\epsilon n\) summands cost \(O(\epsilon\sqrt n+1)\)
for \(\epsilon<1/2\), and all subsequent terms are exponentially
small by the binomial tail bound. Thus this x gives zero in the
normalized limit. Letting \(X\to\infty\) now proves (1).

## 3. Extracting the moderate-deviation correction

For every positive x and every j,
\[
                  q_j(x)-j/2\ge-C\log(2x).                           \tag{6}
\]
Use the same height argument until the first visit to 1, followed
by the alternating cycle. Set \(a=2h^2/n\to\infty\), with
\(a\le 2A^2\log n\). In (5) truncate all signed sums first at
\(X_n=\exp(n^{1/4})\). By (4) the cost is \(O_B(\sqrt n n^{-B/4})\),
negligible compared with \(\pi_n(k)n/a\) for B sufficiently large
since \(\pi_n(k)\sim \sqrt{2/(\pi n)}e^{-a}\).

For \(x\le X_n\), \(m=n-1-j\ge1\), the binomial point upper bound
\(\pi_m(l)\ll m^{-1/2}\exp(-2(l-m/2)^2/m)\) and (6) give
\[
 \frac{\pi_m(k-1-q_j(x))}{\pi_n(k)}
   \ll \sqrt{n/m}\exp\big(a-(a-o(1))n/m\big)
   \ll \exp\big(-a j/(3n)\big).                                    \tag{7}
\]
Here \(2(h-O(n^{1/4}))^2/n=a-o(1)\). The point upper bound follows
from Stirling on the middle half and the strict improvement of the
relative-entropy exponent over its quadratic bound off that interval.
For \(m=0\) the numerator vanishes by (6). Because the bound depends
only on the grade and holds on its whole truncated support, (4)
bounds the portion \(X<x\le X_n\) after normalization by
\(O_B((1+\log X)^{-B})\) for every fixed X.

For fixed \(x\in C_1\), uniformly on \(j\le R n/a\) for any fixed R,
Stirling and \(q_j(x)=j/2+O_x(1)\) give
\[
 \frac{\pi_m(k-1-q_j(x))}{\pi_n(k)}
         =\exp(-a j/n+o(1)).
\]
Indeed the exponent changes by \(-a(n/m-1)+o(1)\), and
\(a(n/m-1)-aj/n=o(1)\) in this range. Thus
\(aK_n(x,k)/(n\pi_n(k))\to1\), by (7) and then \(R\to\infty\).
For fixed \(x\notin C_1\) the same normalized sum tends to zero.
On \(\epsilon n/a\le j\le Rn/a\) the linear excess in the previous
section is \(\gg_{\epsilon} n/a\), giving exponential suppression
\(\exp(-\Omega_{\epsilon}(n/a^2))\) before division by \(\pi_n(k)\).
Use (7) on both remaining ranges and let \(\epsilon\downarrow0\)
and \(R\to\infty\). Summing fixed x through X, then sending
\(X\to\infty\), proves (3) by (5).
