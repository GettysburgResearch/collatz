# Matching lower resonances in the opposite orientation

**PROPOSED theorem and written proof.** Use the two laws of
[ALL.md](ALL.md). Suppose the mean real multiplier of the
**inverse** maps contracts logarithmically. This means
\[
 \begin{array}{c|c}
  d=2 & 0<p<\log_3 2,\quad p\ne1/2\\
  d=3 & \log_3 2<p<1 .
 \end{array}                                                     \tag{1}
\]
The fair dyadic exception is Haar measure. Denote the other prime
by b. We prove a local limit profile for the large Fourier
coefficients of the original d-adic law \(\mu\). In particular,
for all sufficiently large fixed r,
\[
 \boxed{\displaystyle
  \sum_{\ell(\xi)=n}|\widehat\mu(\xi)|^r
                    = n^{-(r-1)/2+o(1)},\qquad
  \max_{\ell(\xi)=n}|\widehat\mu(\xi)|
                    = n^{-1/2+o(1)}.}                            \tag{2}
\]
The upper bounds are [BRIDGE.md](BRIDGE.md). The lower bounds
below use [REAL.md](REAL.md) and [SUM.md](SUM.md), including
their stated Diophantine inputs. In particular one fixed high
power cannot have superpolynomial tails in (1). This contrasts
with the regimes of SUM. We do not give a matching lower bound
at critical drift.

## 1. A common real and b-adic series

Use **individual** letters here. Write
\[
 f_i(z)=(c_i+d z)/b^{t_i},\qquad
 g_i(z)=(c_i+b^{t_i}z)/d .
\]
For d=2 the letter is a Bernoulli-p bit with \(c_i=t_i\)
equal to that bit. For d=3 it is a positive geometric-p gap
\(t_i\), with \(c_i=1\). Use the first map outermost. The law
\(\mu\) is obtained by iterating the f's on the d-adic integers.
Let \(S_n=\sum_{i=1}^n t_i\), and let \(m_0,\sigma^2\) be the
mean and variance of a single t. In (1),
\(m_0\log b<\log d\). The random rational
\(Z_n=g_1\cdots g_n(0)\) therefore converges almost surely both
in the reals and in \(\mathbb Z_b\). Denote the joint limit by
\(Z=(Z_{\mathbb R},Z_b)\). For some \(0<\eta\le1\) the
\(\eta\)-moment of \(Z_{\mathbb R}\) is finite, since
\(\mathbb E(b^{t_i}/d)^\eta<1\) for small positive \(\eta\)
and the digits are bounded. The b-adic convergence uses
\(S_n\to\infty\).

For \(q=a/b^h\) with integer a and \(h\ge0\) define
\[
 \chi_q(z,w)=\exp\!\left(2\pi i
                (qz-a[w]_{b^h}/b^h)\right),\qquad
                        F(q)=\mathbb E\chi_q(Z).
\]
The residue \([w]_{b^h}\) may use any representative. These
characters are independent of the choice of fraction and
are trivial on diagonally embedded integers. For a rational
with only powers of d and b in its denominator, its ordinary
value modulo one is the sum of its d-adic and b-adic
fractional parts modulo one, by the Chinese remainder theorem.
Consequently
\[
 \widehat\mu(k/d^n)=
                 \mathbb E\chi_{k b^{-S_n}}(Z_n).                \tag{3}
\]
Indeed dividing the numerator of \(f_1\cdots f_n(0)\) at
denominator \(b^{S_n}\) by \(d^n\) gives
\(g_n\cdots g_1(0)\). Reversing the iid letters preserves
their law and total. Apply the fractional-part identity to
the resulting rational \(k b^{-S_n}Z_n\). Also
\[
                         F(dq)=\mathbb E_t F(b^t q),            \tag{4}
\]
by separating the first inverse digit and using triviality
on diagonal integers.

For orientation, realize all gaps as distances between ones
in a Bernoulli-p string, including the initial distance from
the boundary. The joint series uses these same random objects.

* For d=2, Z is exactly the geometric-gap Syracuse series
  \(\sum_{j\ge1}3^{j-1}2^{-D_j}\), where \(D_j\) is the
  position of the j-th one.
* For d=3, \(Z=(1+2V)/3\) where
  \(V=\sum_{j\ge1}2^{D_j-1}3^{-j}\) is the dyadic parity series.
  At finite n the formula for \(Z_n\) uses only the first
  \(n-1\) terms of V.

## 2. Rapid tails on each multiplicative line

For every fixed A and a sufficiently small fixed \(c>0\),
\[
 |F(a b^j)|\ll_A (1+|j|)^{-A}\quad
                 (0<|a|\le\exp(c|j|),\ a\in\mathbb Z).           \tag{5}
\]
For \(j>0\) this follows from REAL (1) at real frequency
\(a b^j\), with fixed scale \(2/3\) for V if d=3. For
\(j=-h<0\) the real factor can be dropped at an exponentially
small cost by the moment bound, choosing \(c<(\log b)/2\).
The remaining b-adic level is at least \(h/2-O(1)\), so
SUM (2) gives the result. Multiplication by \(2/3\) for
the dyadic V costs one level.

We also need this estimate **before** summing out the total.
For every fixed nonzero integer a, some fixed \(\epsilon>0\),
every A, and arbitrary integer U,
\[
 \left|\mathbb E\,1_{\{S_n=U\}}\chi_{a b^j}(Z_n)\right|
      \ll_{a,A}(1+|j|)^{-A}
                         \qquad (|j|\le\epsilon n).               \tag{6}
\]
Here are details of the clock conditioning. In the common
Bernoulli string expose the counts in the first
\(\lfloor n/4\rfloor\) bit pairs, then all remaining bits.
The event \(S_n=U\) is measurable. In the gap case there
are fewer than \(n-1\) bits in this paired segment, so the
location of the n-th one depends on it only through its total
count. All suffix coefficients beyond the segment also use
only its total. For \(j>0\) the mixed digits thus supply
the real product in REAL (1), long enough for sufficiently
small \(\epsilon\).

For \(j=-h<0\) drop the real factor as before. Except on a
set of probability exponentially small in n, the segment
has already reached at least h b-adic digits of the infinite
series. For d=2 this follows by binomial concentration on
the number of ones, for d=3 by the number of bits. The
conditional b-adic transform now agrees with the transform
given **all pair counts** for the infinite b-adic law,
since on this event the remaining bits do not enter the
character. Its expected modulus beats every inverse power
of h. This follows from [SUM §6](SUM.md) at the step before
taking the unconditional norm, namely
\(\mathbb E\|\widehat\mu_\omega\|_{\ell^r(\ell(\xi)=k)}
\ll_A(1+k)^{-A}\) for the relevant b-adic law. The expected
modulus bounds the transform with the indicated event inserted.
This proves (6).

## 3. A nonzero line sum

For nonzero integer a put
\[
                      S(a)=\sum_{j\in\mathbb Z} F(a b^j).
\]
By (5) this is absolutely convergent, and (4) implies
\(S(da)=S(a)\), since shifting the index preserves the sum
of absolute values for every t. We claim
\[
              S(a)\ne0\quad\text{for some }a\text{ prime to }bd.
                                                                    \tag{7}
\]
It suffices to show that these sums do not all vanish, since
also \(S(ba)=S(a)\). Change sign if desired by conjugation.

Let H be the entropy per individual letter. In (1) one has
\(H<\log d\). For d=2 this is strict binary entropy loss.
For d=3 the gap entropy is binary entropy divided by p,
at most \((\log2)/p<\log3\). Fix a sufficiently small
\(\delta>0\) and set
\[
     l=\lfloor(m_0-\delta)n\rfloor,\qquad
     D=\lfloor d^n b^{-3\delta n}\rfloor .
\]
With probability tending to one the first n letters lie
in a set of at most \(\exp((H+\delta)n)\) words with
\(l\le S_n\le (m_0+\delta)n\). Use the law of large numbers
for t and the negative log letter probability. For each
such word put a center on the circle at the phase of
\(\chi_{b^{-l}}(Z_n)\), measuring phase modulo one.
The phase for \(\chi_{b^{-l}}(Z)\) is within \(o(1/D)\)
of one of the centers in probability. Indeed the tail
in the joint argument is
\(b^{S_n-l}d^{-n} Z'\) with an independent copy \(Z'\).
Its b-adic component contributes zero, and its real
magnitude times D tends to zero in probability.

At these centers place translates of
\[
             K_D(x)=D^{-2}\left|\sum_{j=0}^{D-1}
                                      \exp(2\pi i j x)\right|^2
\]
and sum them to a nonnegative trigonometric polynomial G.
Its mean \(g_0\) on the circle is at most
\(\exp((H+\delta)n)/D\le\exp(-c_1 n)\), by choice of
\(\delta\), and every Fourier coefficient is bounded by
this mean. Let \(I_j\) be the expected value of G on the
phase of \(\chi_{b^{j-l}}(Z)\). Then \(I_0\ge1-o(1)\),
since one summand tends to one in probability.

If every S vanished, Fourier expansion and absolute convergence
would give \(\sum_{j\in\mathbb Z}(I_j-g_0)=0\).
For \(|j|\le\exp(c_1 n/2)\) the total negative part tends
to zero since \(I_j\ge0\). Outside this range apply (5) on
all nonzero frequencies of G, valid uniformly since
\(\log D=O(n)\). The sum of absolute errors is bounded by
\(O_A(D\exp(-(A-1)c_1 n/2))\), which tends to zero for
large fixed A. This contradicts the contribution at zero
and proves (7).

## 4. A local limit with an ordinary integer numerator

For every fixed nonzero integer a and integer m with
\(\lambda=(m-m_0 n)/\sqrt n\) in a fixed bounded interval,
\[
 \boxed{\displaystyle
     \sqrt n\,\widehat\mu(a b^m/d^n)
       =\frac{\exp(-\lambda^2/(2\sigma^2))}
                   {\sigma\sqrt{2\pi}} S(a)+o(1)}              \tag{8}
\]
uniformly on that interval.

By (3) sum by \(j=m-S_n\). The terms with
\(|j|>\epsilon n\) have exponentially small total weight.
When \(n^{1/10}<|j|\le\epsilon n\) use (6) with a
sufficiently large fixed A. These contributions are
\(o(n^{-1/2})\) in total.

For \(|j|\le n^{1/10}\), replace \(Z_n\) by
\(Z_l\) with \(l=\lfloor n^{1/4}\rfloor\). The error in
expected character, even with the total specified, is
\(O(\exp(-c l))\) uniformly. Indeed \(S_l\ge n^{1/10}\)
except with exponentially small probability in l and the
real tail has \(\eta\)-moment \(O(\exp(-c'l))\), enough
even after scaling by \(b^{n^{1/10}}\). The same replacement
bound holds for Z. The probability of the remaining total,
given the first l letters, is
\[
  \Pr(S_{n-l}=m-j-S_l\mid\text{specified prefix value of }S_l)
     = \frac{\exp(-\lambda^2/(2\sigma^2))}
                       {\sigma\sqrt{2\pi n}}+O(n^{-3/4}),       \tag{9}
\]
where the left side uses a **fresh** sum of \(n-l\) letters
and the estimate is for \(S_l\le C l\). The exception for
large fixed C has exponentially small probability in l.
For (9) use Stirling in the binomial or negative binomial
probability. The standardized location differs from
\(\lambda\) by \(O(n^{-1/4})\) on a compact interval,
and the Stirling relative remainder after the quadratic
expansion there is \(O(n^{-1/2})\).

Multiplying by the prefix character and summing gives (8)
using (5), since \(n^{1/10}n^{-3/4}=o(n^{-1/2})\).
With a as in (7), the order-\(d^n\) frequencies in (8)
for \(|\lambda|\le1\) are distinct for large n, by the
multiplicative order calculation in ALL §4. There are
order \(\sqrt n\) such frequencies with coefficients at
least a constant times \(n^{-1/2}\) in modulus. This gives
both matching lower bounds in (2).

The proof detects a nonzero line, without specifying its
smallest numerator. The exceptional frequencies describe
a distribution of many paths, not a fixed ordinary forward
trajectory.

## 5. Finite checks

See [check_resonance.py](check_resonance.py). It checks
2,960 exact rational instances of the reversal and character
identities leading to (3), using all words through length four
with gaps at most four in the gap case. It also computes
a floating-point profile directly from the f recursions.
For \(d=3\) the geometric recursion is cut at multiplier index
\(-2N\), \(N=512\). The resulting error at any nonnegative m
before multiplication by the inverse Gaussian factor is at most
\(\Pr(S_N\ge 2N)\le(4p(1-p))^N\), using the exponential moment
at \(-\log(2(1-p))\) for the two sample values \(p>1/2\).
The binary recursion needs no truncation.

For example at \(d=2,p=1/4,a=1\) the central value of the
left side of (8) divided by the Gaussian factor was
\(0.428438+0.286796i\) at \(n=64\) and
\(0.398651+0.284599i\) at \(n=512\). Some of the other sample
profiles still depend strongly on the offset at these depths.
These computations neither prove convergence nor identify a
particular nonzero line rigorously.
