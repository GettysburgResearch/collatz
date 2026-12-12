# Absolute convergence of the prime trace without real smoothing

**PROPOSED written theorem.** The cancellation and the tail
bound below are unconditional. For their application to escape
in §5 we retain the strict estimate (S) of
[DENOMINATORS](DENOMINATORS.md). Use
[PRIME_TRACE](PRIME_TRACE.md), with \(L=3^d\), \(d\ge1\).
In its notation,
\[
   \boxed{\displaystyle
      W_d=\sum_{p\ge5\ {\rm prime}}(\log p)
                              \sum_{a\ge1}C_d(p^a),}             \tag{1}
\]
and this series is absolutely convergent. More precisely,
for all \(Q\ge2\),
\[
 \begin{split}
  \sum_{\substack{p\ge5,\ a\ge1\\p^a\ge Q}}
                     (\log p)|C_d(p^a)|
       &\ll L(1+d+\log Q)^{3/2}/\sqrt Q,\\
  \sum_{\substack{p\ge5,\ a\ge2\\p^a\ge Q}}
                     (\log p)|C_d(p^a)|
       &\ll L(1+d+\log Q)^2/Q^{3/4}.
 \end{split}                                                       \tag{2}
\]
In particular no smoothing is needed even in the transition
range of large primes. A cutoff \(Q=L^2(1+d)^4\) costs
\(o(1)\). For powers with exponent at least two one can use
\(Q=L^{4/3}(1+d)^4\). These estimates do not reach the
single power of L in the main prime range.

The proof has two parts. First a different continuous function
gives exactly the same unsmoothed samples at every denominator
prime to six. Its derivative has a useful small-interval bound.
Second, the resulting absolutely convergent sum agrees with
the Abel value. This equality requires an additional check
because the original fold can oscillate near zero real argument.

## 1. A centered fold and two arithmetic changes of scale

Keep \(K^{[d]}\) and \(G\) as in LOG_MULTIPLIER and put
\[
       M_d(v,z)=K^{[d]}(v,z)/v,\qquad
       R_d(v,z)=K^{[d]}(v,z)/(v+1/3)
\]
for \(v>0\), zero otherwise. Write bars for their trit means,
obtained by replacing K by G. For either function U and
a parity \(b\in\{0,1\}\) define
\[
   [U]_b(u)=\lim_{Y\to\infty}
      \left[\sum_{\substack{m\equiv b\bmod2\\0<m+u\le Y}}
                   U(m+u,m)-\frac12\int_0^Y\overline U(v)\,dv\right].
\]
The limit is periodic with period \(2L\), has mean zero
and is locally uniformly convergent in u at each fixed d.
Indeed \(K^{[d]}(v,m)=\rho_d(m)+O(L/\sqrt v)\) at infinity
by the square-root moment of B. The leading reciprocal sum
converges after centering by periodicity in m with mean one.
The remaining tail converges absolutely, and the mean is
checked before taking the limit by integrating over one period.
Write
\[
      A_d=[M_d]_0,\qquad B_d=[R_d]_1 .
\]
In this note \(B_d\) denotes this centered fold, distinct
from the stationary random variable B without a subscript.
The fold \(B_d\) is continuous everywhere, including at zero
real argument since \(G(v)\le2v\). For \(d\ge1\) the
even fold \(A_d\) is continuous near the origin since m zero
is a trit nonunit. All these regular points have a local
Hölder estimate at fixed d by the concentration proof of
LOG_MULTIPLIER §5 and the two summable kernel bounds at
infinity after taking differences.

The first reverse bit of the stationary series gives, for
\(d\ge1\),
\[
     M_d(v,m)=M_d(2v,2m)
       +1_{m\equiv2\bmod3}
           R_{d-1}((2v-1)/3,(2m-1)/3).
\]
Sum over both parities at \(v=m+u\). The even arguments
\(2m\) cover the even integers once, and the legal
\((2m-1)/3\) cover the odd integers once. The centering
terms also match since
\(\overline M(v)=\overline M(2v)+
                      \overline R((2v-1)/3)/3\).
As \([M_d]_1=f_d-\nu+B_d\), this gives the pointwise identity
\[
       f_d(u)-\nu=B_{d-1}(2u/3)-B_d(u)
                                    +A_d(2u)-A_d(u).             \tag{3}
\]
For a function U with indicated period P, put
\(U\langle n\rangle=n^{-1}\sum_{a=0}^{n-1}U(Pa/n)\).
Use the natural period \(2\cdot3^j\) at level j. For n prime
to six, the two changes of scale in (3) both induce
permutations on the relevant cyclic grids. Therefore
\[
       C_d(n)=D_d\langle n\rangle,\qquad
                  D_d(u)=B_{d-1}(u)-B_d(u),                      \tag{4}
\]
using period \(2L\) for D. Indeed in (3) the grid of
\(B_{d-1}\) is traversed with multiplier two and in (4) with
multiplier three. Also \(D_d\langle 3n\rangle=0\) for
all n. This follows by trit averaging, since averaging
\(B_d\) over the three translates by multiples of
\(2L/3\) gives exactly \(B_{d-1}\). One can check this
in the defining centered fold by reindexing the three
numerator progressions. In particular all modes of D whose
integer numerator is divisible by three vanish.

## 2. A short-interval estimate using the clock

Take the representative \(Z^\circ\) of the first d trits of Z
among \(1,3,\ldots,2L-1\). On the unit circle consider
\[
                          X=(B-Z^\circ)/(2L)\pmod1.
\]
For every interval I of length \(1/Q\), \(Q\ge2\),
\[
                 \Pr(X\in I)\ll(1+d+\log Q)/Q .                \tag{5}
\]
Take a fixed prefix of \(t=\lceil C(d+\log Q)\rceil\)
fair bits, with C sufficiently large. Its count r of ones
is at least d except with probability \(O(1/Q)\) by the
binomial tail, and \(2^t\ge Q\). Write
\[
                  B=(I_w+3^r B')/2^t
\]
with an independent real suffix. For \(r\ge d\), the integer
\(b_w=(2^t Z^\circ-I_w)/L\) exists and
\[
                  X=(3^{r-d}B'-b_w)/2^{t+1}\pmod1 .
\]
At fixed t,r these integers \(b_w\) are distinct modulo
\(2^t\). Indeed \(I_w\bmod 2^t\) determines the word:
the least binary exponent of the mark numerator gives the
last one position and its odd coefficient is fixed by the
remaining count. Subtract that term and repeat. Every
exponent used is less than t. Since L is odd this proves
the assertion also for \(b_w\). With \(B'\) fixed, at most
\(O(2^t/Q+1)\) words at each r can place X in the interval.
Sum over r with word probabilities \(2^{-t}\), proving (5).

The normalized distributional derivative of \(B_d\), on
the unit coordinate \(u/(2L)\), is the signed measure
\[
  \sigma_d=\tfrac12\mathbb E\left[
        \frac{\delta_X}{B+1/3}
         -\int_0^\infty
            \frac{\delta_{X+s/(2L)}}{(B+s+1/3)^2}\,ds\right].
                                                                    \tag{6}
\]
Here the normalization means
\(\widehat\sigma_d(k)=\pi i k\widehat B_d(k)/L\), with
\(\widehat B_d(k)\) the Fourier coefficient on period
\(2L\). To verify (6), differentiate the real cumulative
for each trit class, including the derivative of its weight.
Each class uses just one odd numerator modulo \(2L\), and
the normalization of the column is L. Testing with smooth
periodic functions gives the identity since the derivatives
have summable total variation over a period. Equivalently
one can first center at a large height Y in §1, where the
extra boundary term tends to zero by the fixed-d bound
\(K^{[d]}\le L\).

Both parts in (6) have bounded total mass and each satisfies
(5) up to a constant. For the integral part use
\((B+s+1/3)^{-2}\le(s+1/3)^{-2}\) and apply (5) on the
translated interval. Hence
\[
         \sum_{|k|\le Q}|\widehat\sigma_d(k)|^2\ll1+d+\log Q.
                                                                    \tag{7}
\]
For example, use the Fejér kernel of order \(\lceil2Q\rceil+1\)
to majorize the sum by twice the corresponding integral
against the total variations. The kernel is bounded by
\(C Q/(1+Q\|u\|)^2\) in the circle distance. On intervals
of length \(1/Q\) this gives a summable sequence of bounds
times the right side of (5).

## 3. Absolute convergence and the prime tails

The previous estimate gives
\[
        \sum_{U\le |k|<2U}|\widehat D_d(k)|^2
                 \ll L^2(1+d+\log U)/U^2                          \tag{8}
\]
for \(U\ge2\), since changing from period \(2L/3\) to
\(2L\) merely triples the indices. Cauchy–Schwarz on the
dyadic bands gives absolute summability even after multiplication
by \(\log(2+|k|)\). Thus (4) can be evaluated by summing
the modes divisible by n. A prime power at least Q divides
only nonzero numerators of size at least Q here, and the sum
of the \(\log p\) for all prime powers dividing k is at most
\(\log |k|\). Applying (8) and summing the bands proves
the first inequality of (2).

If the powers have exponent at least two, the number of
eligible k in a band is at most
\[
       C U \sum_{p^a\ge Q,\ a\ge2}p^{-a}
                         \ll U(1+\log Q)/\sqrt Q .
\]
Use the elementary count \(O(\sqrt V\log(2V))\) such
powers per dyadic interval starting at V. Cauchy–Schwarz
on this smaller support proves the second inequality of (2).

## 4. Matching the Abel value

Let \(\mathcal R U\) denote (1) of LOG_MULTIPLIER at the
origin with U in place of the centered fold and U of mean
zero. All terms below are bounded, periodic and locally
Hölder at zero for fixed d, so the integral and the
Abel interpretation apply. With \(a>0\) we have
\[
         \mathcal R(U(a\cdot))=\mathcal R U+(\log a)U(0)
\]
by scaling the convolution parameter. Equation (3) yields
\[
          \mathfrak R_d=\mathcal R D_d+
                 \log(2/3)B_{d-1}(0)+(\log2)A_d(0).             \tag{9}
\]
For powers of two, (3) gives
\[
 \begin{split}
  C_d(2^k)-D_d\langle2^k\rangle
     ={}&B_{d-1}\langle2^{k-1}\rangle-B_{d-1}\langle2^k\rangle\\
       &+A_d\langle2^{k-1}\rangle-A_d\langle2^k\rangle
                                               \quad(k\ge1).
 \end{split}
\]
The average grid values on the right tend to zero by ordinary
Riemann summation. Indeed the only possible failures of
continuity are at finitely many zero real arguments per period,
and the folds are bounded. Summing gives
\[
        \sum_{k\ge1}C_d(2^k)
               =\sum_{k\ge1}D_d\langle2^k\rangle
                                 +B_{d-1}(0)+A_d(0).             \tag{10}
\]

The absolutely convergent sum in (1) can be evaluated on D
by the divisor identity as in PRIME_TRACE (5). There are
no trit-power terms by §1. It equals
\[
     \mathcal R D_d+(d\log3-\log\pi)C_d(1)
                         -(\log2)\sum_{k\ge1}D_d\langle2^k\rangle .
\]
By (9) and (10) this is
\[
     \mathfrak R_d+(d\log3-\log\pi)C_d(1)
              -(\log2)\sum_{k\ge1}C_d(2^k)+(\log3)B_{d-1}(0).
                                                                    \tag{11}
\]
At n one, (4) gives
\(B_{d-1}(0)=B_0(0)-\sum_{1\le j<d}C_j(1)\).
It remains to show
\[
                B_0(0)+C_0(1)=-\sum_{j\ge1}C_0(3^j).             \tag{12}
\]
For an odd positive q, let \(O(q)\) be
\[
      \lim_{Y\to\infty}
       \left[\frac1q\sum_{0<m\le qY,\ m\ {\rm odd}}
                \overline M(m/q)-\tfrac12\int_0^Y\overline M(v)dv\right].
\]
At depth zero the relation
\(\overline M(v)=\overline M(2v)+
                           \overline R((2v-1)/3)/3\)
holds by real stationarity. Sum it on all positive
\(m/q\) through Y with the corresponding integral removed.
The first term on the right uses exactly the even numerators
through \(2Y\) and the second every positive odd numerator
on the \(3q\) grid through \((2Y-1)/3\). After cancellation
of the even terms in the centered limits, this proves
\[
                 O(q)=O(3q)-C_0(3q).
\]
The limits exist since \(G(v)=1+O(v^{-1/2})\) at infinity.
Also \(O(q)\to0\) by ordinary quadrature, for example by
bounded variation on each octave up to one, using
\(G(v)\le2v\), and finite variation above one. Now
\(O(1)=B_0(0)+C_0(1)\), so iteration gives (12).
Substitution in (11) agrees exactly with PRIME_TRACE (5).
All limits for this identification were at fixed d.
In particular the geometric tail convergence in PRIME_TRACE
§2 at fixed d requires only \(K^{[d]}(v,z)\le 2Lv\) near
zero and \(K^{[d]}\le L\) elsewhere. Its variation estimate
then holds with a constant depending on d without (S).
This proves (1).

## 5. Consequence

Under (S), PRIME_TRACE (1) now holds with its ordinary prime
power sum in place of the smoothed version. One can sum over
only prime powers through \(L^2(1+d)^4\) by (2), with error
\(o(1)\). In particular an integer escape would force a
negative term linear in d in this finite sum. The remaining
issue concerns the signs and sizes of the samples in a
growing range of denominators.
