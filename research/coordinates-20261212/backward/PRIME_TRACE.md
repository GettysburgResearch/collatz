# A von Mangoldt trace at the identity

**PROPOSED written theorem, conditional on (S) of
[DENOMINATORS §1](DENOMINATORS.md).** This uses the integer
lattice, [LOG_MULTIPLIER](LOG_MULTIPLIER.md) and
[DYADIC_TOWER](DYADIC_TOWER.md). A real convolution in
the very large prime terms makes the order of summation
explicit. The trace here is tested at the **identity**,
unlike the almost-everywhere statement in
[PRIME_AVERAGES](PRIME_AVERAGES.md).

For \(d\ge1\), \(L=3^d\) and n a positive integer, use
\[
  C_{d,\epsilon}(n)=\frac1n
       \sum_{a=0}^{n-1}(P_\epsilon*f_d)(2La/n)-\nu ,
      \qquad P_\epsilon(x)=\frac{\epsilon}
                               {\pi(\epsilon^2+x^2)} .
\]
Use \(C_d(n)\) for the same finite average of \(f_d\) itself.
Thus \(C_d(1)=C_d\) in LOG_MULTIPLIER. Define
\[
 \begin{split}
   W_d&=\lim_{\epsilon\downarrow0}\,
       \sum_{p\ge5\ {\rm prime}}(\log p)
                         \sum_{a\ge1} C_{d,\epsilon}(p^a),\\
   W_d^*&=\sum_{\substack{p^a\le L^3\\p\ge5\ {\rm prime},\ a\ge1}}
                            (\log p) C_d(p^a)
           +\sum_{\substack{L^3<p\le L^{210}\\p\ {\rm prime}}}
                            (\log p) C_{d,L^{-200}}(p).
 \end{split}
\]
Both give the same first-order asymptotic,
\[
   \boxed{\displaystyle
       W_d^*=W_d+o(1)
          =-(\log2)\sum_{x\in E_\infty}
                              w(x) H_d(x)+o(d),}                 \tag{1}
\]
where \(w(x)=\Lambda(x)c_\infty(x)/x\) on the integer
\(E_\infty\), and
\[
  H_d(x)=\sum_{t=1}^{\lfloor d\log_2 3\rfloor}
     \Pr\{Q_t(x)+\operatorname{Bin}(\lfloor d\log_2 3\rfloor-t,1/2)
                                                              \le d\}.
\]
Here \(Q_t\) counts odd departures in t actual shortcut steps.
Equivalently the first sum in \(W_d^*\) uses just
\[
    C_d(p^a)=\frac{1}{p^a}\sum_{m>0\ {\rm odd}}
                        F^{[d]}(m/p^a,m/p^a)-\nu .
\]
The two scales in \(W_d^*\) are convenient coarse choices.
No assertion of absolute convergence of the unsmoothed
infinite prime sum is used.

In particular, writing \(\Delta=\Delta(1)\) as in
[RATIONAL_FLUX](RATIONAL_FLUX.md),
\[
   2\nu\Delta\ \le\ \liminf_d\frac{-W_d}d
       \ \le\ \limsup_d\frac{-W_d}d
                        \ \le\ (\log3)\Delta .                   \tag{2}
\]
Thus \(W_d^*/d\to0\) is equivalent to absence of integer
escape. The proof does not settle this limit or exclude cycles.
The constants in (2) result from the original prefix followed
by the fair continuation, with no hypothesis of a limiting
odd frequency on the escape.

## 1. The real log term is sublinear

With \(\mathfrak R_d\) as in LOG_MULTIPLIER, we claim
\[
                             \mathfrak R_d=o(d).                 \tag{3}
\]
Its lower estimate there suffices for one direction, since
\(\sum a_i<\infty\) implies
\(\sum_{i\le d} i a_i=o(d)\) and the error sequence is
summable. For the other direction we give the opposite
background comparison to LOG_MULTIPLIER (9).

Take \(H=\int_1^S P_s\,ds/s\) with \(S\ge1\). Restrict
each shell \(R\le |v-m|<2R\), R dyadic from 1 onward, to
\(0<v<R/2\). This lies off the positive diagonal.
Write \(n=\max(1,\lfloor(\log_3 R)/2\rfloor)\).
If \(d>n\), retain the pieces of last-minimum grade
\(i\le n/2\) and replace the remaining strict cumulative
by the one at total grade n, including the stationary tail.
The absolute shell comparison in LOG_MULTIPLIER §3 costs
\(O((1+n)^{-3})\). If \(d\le n\) retain the entire column
unchanged. The resulting function of the trits has period at
most \(3^n\), so the period estimate there applies to this
nonnegative replacement also.

Its trit mean integrated over \(0<v<R/2\) is at least
\(2\nu-O(1/R+e^{-cn})\). For the cutoff use
\(G(v)\le1\) in the full mean. For discarded pieces in
the shorter column, the mark of a nonempty outer word satisfies
\(\beta_w\ge A_w/3\) with \(A_w\ge e^{-\gamma' i}\)
for some fixed \(\gamma'>0\). Hence its real integral of
\(1/(v(3v+1))\) above the mark is \(O(1+i)\).
The Haar average of its outer weights is \(2^{-|w|}\)
and strict masses are bounded. The exponential binomial tail
of the last-minimum pieces proves the mean estimate.

Thus the lower comparison on these shells gives
\[
       \int_1^S (P_s*f_d)(0)\frac{ds}s
                                      \ge\nu\log S-O(1).
\]
Indeed \(\int_{R\le|u|<2R}H(u)\,du\ll1\), the missing
\(|u|<1\) integral is bounded, and the period errors
\(O(3^n/R)\) are summable. The uniform small-s estimate of
LOG_MULTIPLIER (12) now gives \(\mathfrak R_d\le C\),
proving (3).

## 2. Removing the smoothing on powers of two and three

We use the uniform estimate
\[
     |C_{d,\epsilon}(n)|+|C_d(n)|
        \ll \frac L n\big((1+d)^2+\log(2n)\big)                  \tag{4}
\]
for all positive n and \(\epsilon>0\). It suffices to bound
the same error on every real translate of the n-point grid.
We give the details including the behavior near zero in v.

At each trit argument z,
\(K^{[d]}(1,z)\ll(1+d)^2\) by the length-cell spacing
bound of [PRIME_AVERAGES (2)](PRIME_AVERAGES.md), applied
to the finite last-minimum expansion. Outer words of grade i
have \(O(1+i)\) possible lengths. At a fixed length their
legal marks are spaced by at least the common slope A,
and a nonempty word has mark at least \(A/3\). Strict
continuations have uniformly bounded mass. Thus the same
estimate works with the additional positive real tail.
For \(0<v<1/2\) the first fair bit must be zero, giving
\(K^{[d]}(v,z)=K^{[d]}(2v,2z)/2\). Iteration shows
\[
             \sup_{0<v\le1,z} F^{[d]}(v,z)\ll(1+d)^2 .
\]

Within each trit class of the odd integer m the fold and
the translated n-point sum use a real grid of spacing
\(a=2L/n\). Each class has coefficient \(1/n\) and the
continuum comparison has coefficient \(1/(2L)\).
If \(a<1\), discard \(0<v<a\) in both, at total cost
\(O(L(1+d)^2/n)\). On each octave between a and one the
sum over all trit classes of the variations of
\(F^{[d]}(\cdot,z)\) is \(O(L)\). Indeed on \([r,2r]\)
the variation is bounded by \(C K^{[d]}(2r,z)/r\);
sum using \(G(2r)\le4r\). The summed variation above one
is \(O(L)\) by monotonicity of the two factors and the
mean bound on the total mass. Grid quadrature proves (4).
For \(a\ge1\), discard only \((0,1)\) by the same
supremum bound and apply the variation estimate above one.
Convolution preserves the bound by averaging over translates.

For each fixed \(d\ge1\), \(C_{d,\epsilon}(n)\to C_d(n)\)
for every n coprime to three as in DYADIC_TOWER.
At \(n=3^a\), the samples are even integers or even
numerators with odd trit-power denominators, so no term
of the odd fold has zero real argument. For \(1\le a\le d\)
the trit averaging identity gives
\[
                C_d(3^a)=C_{d-a}(1).
\]
For \(a>d\), averaging first the subgroup of order L
gives the real fold at depth zero. The remaining samples
are on its grid of order \(3^{a-d}\), so
\(C_d(3^a)=C_0(3^{a-d})\). The same variation proof as
(4) at depth zero gives
\(\sum_{j\ge1}|C_0(3^j)|<\infty\).
All the geometric tails at fixed d permit removal of smoothing
by (4).

## 3. The divisor identity

For \(\epsilon>0\) the Fourier series is absolutely summable
also with a logarithmic weight, because of the factor
\(e^{-\pi\epsilon|k|/L}\) at integer numerator k.
On the nonzero modes the exact identity
\[
              \sum_{p^a\mid k,\ a\ge1}\log p=\log |k|
\]
therefore gives the sum over **all** prime powers.
Using \(\log |k|=d\log3-\log\pi+
\log(2\pi|k/(2L)|)\), then subtracting the powers of two
and three and taking \(\epsilon\downarrow0\), gives
\[
 \begin{split}
   W_d={}&\mathfrak R_d+(d\log3-\log\pi)C_d(1)
        -(\log3)\left(\sum_{j<d}C_j(1)+\sum_{j\ge1}C_0(3^j)\right)\\
        &\hspace{20mm}-(\log2)\sum_{k\ge1}C_d(2^k).             \tag{5}
 \end{split}
\]
The real multiplier limit is LOG_MULTIPLIER §6.
Since \(C_d(1)\) converges by LOG_MULTIPLIER (6), its value
minus its own Cesàro mean tends to zero. Thus all terms
in (5) except the last are \(o(d)\), by (3).
Now DYADIC_TOWER (1) proves the asymptotic for \(W_d\)
in (1). Its elementary bounds on \(H_d\), and
\(\sum w(x)=\Delta\), prove (2).

## 4. One finite truncation of the arithmetic sum

For completeness verify the particular smoothing and
truncation in \(W_d^*\). The concentration proof in
LOG_MULTIPLIER §5 gives a global Hölder exponent
\(\delta=\log(4/3)/\log32>0.08\) for G. Consequently
\(K^{[d]}(v,z)\) has this modulus with an additional factor L.
At a sample of order n every nonzero real argument has
absolute value at least \(1/n\). A zero real argument, if
present, has nonunit trit class because it equals an odd
integer plus a multiple of \(2L/n\) and \((n,3)=1\)
in the even orders we use. At pure powers of three the
zero argument never occurs. Thus for these orders a real
displacement \(|u|\le1/(2n)\) changes the sampled value
by at most
\[
                    C L n^2 |u|^\delta.
\]
This follows directly by differencing the two factors of F,
using \(K^{[d]}(v,z)\le2Lv\) near zero and the summable
derivative and kernel bounds above one.
Everywhere \(\|f_d\|_\infty\ll L\) by the same bounds.
Hence at \(\epsilon=L^{-200}\) the change under the real
convolution for \(n\le L^3\) is
\(O(L n^2\epsilon^\delta+L n\epsilon)\).

For the two geometric families of orders, summing this
bound up to \(L^3\) costs \(o(1)\), and (4) handles the
rest. For the other prime powers use the
cutoff \(n\le L^3\) in the total cost directly:
\[
  \sum_{n\le L^3}(\log(2n))
          (L n^2\epsilon^\delta+L n\epsilon)
                 \ll (1+d)(L^{10}\epsilon^\delta+
                                          L^7\epsilon).
\]
This tends to zero. The remaining powers with exponent at
least two cost \(o(1)\) in absolute value by (4).
Indeed in \([U,2U)\) there are at most
\(O(\sqrt U\log U)\) such powers, and
\(L(1+d+\log U)^4/\sqrt U\) is summable over dyadic
\(U\ge L^3\) with total \(o(1)\).

The logarithmic multiplier on the smoothed series differs
from (1) of LOG_MULTIPLIER by \(o(1)\) uniformly at this
choice of smoothing. To see this use its integral proof on
\(s\le\sqrt\epsilon\), where (12) there gives an error
\(O(\epsilon^{\eta/2})\). On the remaining s use
\(|\partial_s(P_s*f_d)(0)|\ll L/s\), and
\(|C_{d,\epsilon}(1)-C_d(1)|\ll L\epsilon^\delta\).
This gives a bound
\(O(L\sqrt\epsilon+L\epsilon^\delta(1+|\log\epsilon|))\).
The ordinary factor \(d\log3-\log\pi\) in (5) causes
only \(o(1)\) error as well.

Finally all Fourier coefficients before smoothing have
modulus at most \(\nu\) by nonnegativity and the mean.
The smoothed sum on prime powers above \(L^{210}\) costs
at most
\[
     2\nu\sum_{k>L^{210}}(\log k)e^{-\pi\epsilon k/L}=o(1).
\]
These estimates establish \(W_d^*-W_d\to0\) and complete
the proof.

The interval of primes above \(3^d\) is still a genuine part
of this test. The proof does not restrict its signed contribution
to \(o(d)\). Pointwise convergence of each fixed denominator
and the cancellation on each fixed frequency family in
FREQUENCIES do not justify such a restriction.
