# A bound on the valuation of a number with few digit changes

**Proposed written theorem.** Let \(b\ge2\), let p be a prime
dividing b and let N be a positive integer with \(b\nmid N\).
Suppose
\[
                      N=\sum_{j\ge0}d_j b^j
\]
is a finite signed expansion with integral \(|d_j|\le b-1\).
For m the number of nonzero digits in this expansion,
\[
                \boxed{\quad
                  \log(2+v_p(N))\ll_b \frac{m}{\log(m+2)} .
                       \quad}                                     \tag{1}
\]
The implied constant is effective. In particular one may take
the ordinary expansion. This removes the factor \(\log\log(m+3)\)
in the bound of [David G. Radcliffe, aiXiv 2612.02954,
Theorem 1](https://aixiv.online/pdf/2612.02954#page=1).
The proof uses the same quantitative Subspace Theorem as that
paper, organizing the exponents as monotone lists as in
[LOGCAPACITY §§3–4](LOGCAPACITY.md). It also works when counting
only the **changes** between adjacent digits.

In detail, given an integer A, first remove all its trailing base-b
zeros. With the remaining digits \(c_j\), indexed from zero and
padded on both sides by zeros, the digits
\(d_j=c_{j-1}-c_j\) represent \((b-1)\sum_j c_j b^j\).
They satisfy the hypotheses and count exactly the changes, which
are unaffected by dropping trailing zeros. Also \(p\nmid b-1\).
Consequently the nonzero digit count and the change count of
\(a^n\) are both
\[
                         \gg_b \log n\log\log n                   \tag{2}
\]
for all sufficiently large n if the ratios
\(v_q(a)/v_q(b)\), \(q\mid b\) prime, are not all equal.
The same conclusions hold for \(n!\) if the \((q-1)v_q(b)\)
are not all equal. These are the hypotheses of Radcliffe's
Corollaries 2 and 3, and (2) removes the triple logarithm in
their denominators. The examples include \(2^n\) and \(n!\)
written in decimal. The condition on the primes does not include
\(3^n\) written in binary.

## 1. A bad scale

Put \(v=v_p(b)\) and \(\tau=v\log_b p\in(0,1]\). Choose a small
positive dyadic \(\theta\le\tau/16\) and a power of two
\(L\ge32/\tau\) with \(L\theta\) integral, both depending only
on b and p. Fix a positive power of two K. For a dyadic integer
scale M with \(M\ge C_b(K+1)^2\), where \(C_b\) is sufficiently
large, split \([0,M)\) into LK blocks of equal integer length
\(D=M/(LK)\). Call M bad if **some** N and expansion satisfying
the hypotheses with \(v_p(N)\ge v M\) have fewer than K blocks
in \([\theta M,M)\) containing a nonzero digit.

On such a scale take the initial interval \([0,\theta M)\) and
the occupied blocks beyond it, merging consecutive intervals that
touch. In order they are \([l_i,r_i)\), \(1\le i\le d\), with
\[
  d\le K+1,\quad W=\sum_i(r_i-l_i)\le\tau M/8,\quad
                 l_1=0,\quad l_{i+1}-r_i\ge D .
\]
Every interval contains a nonzero digit, since \(b\nmid N\).
Write
\[
                  Y_i=\sum_{l_i\le j<r_i} d_j b^j .
\]
These are nonzero, even with signs, as the leading term dominates
the sum of all smaller ones. In particular
\[
       b^{l_i}\le |Y_i|< b^{r_i},\qquad
       v_q(Y_i)\ge l_i v_q(b)\quad(q\mid b).
                                                                    \tag{3}
\]
The sum of all these coordinates is nonzero by the same argument.
It is divisible by \(p^{v M}\) since the omitted higher digits
are. Thus with \(U=\log_b\max |Y_i|\), and
\(G=\log_b\gcd(Y_1,\ldots,Y_d)\),
\[
          \tau M-\log_b d\le U\le M,\qquad G\le r_1\le W.
\]
In particular \(d\ge2\) and \(U-G\ge\tau M/2\).

## 2. Exponent lists of exponential cardinality

Let \(x_i=Y_i/b^G\), a primitive integral vector of height
\(H=b^{U-G}\). At infinity and each prime dividing b take the
coordinate forms, except at p replace the first coordinate by the
sum of all coordinates. The determinants have absolute value one.
Write \(S=\{\infty\}\cup\{q:q\mid b,\ q\text{ prime}\}\),
and for each place s use the ratios
\(\lambda_{is}=|L_{is}(x)|_s/\max_j |x_j|_s\). With
\(g_q=v_q(b^G)\), equations (3) give
\[
 \begin{split}
 \lambda_{is}&\le H^{-f_{is}},\\
 f_{i\infty}&=\max\left(0,\frac{U-r_i}{U-G}\right),\\
 f_{iq}&=\max\left(0,
         \frac{(l_i v_q(b)-g_q)\log_b q}{U-G}\right)
                              \qquad(q\mid b),
 \end{split}
\]
where in \(f_{1p}\) we replace \(l_1=0\) by M. The latter estimate
uses the divisibility of the sum. Since
\(\sum_{q\mid b} g_q\log_b q\le G\),
\[
      \sum_{i,s}f_{is}\ge d+\frac{\tau M-W}{U-G}
                          \ge d+\tau/2 .
\]
All the entries are bounded above by \(2/\tau\). Apart from the
single entry \(f_{1p}\), each list for fixed s is monotone in i.

Fix a rational \(0<\epsilon<\tau/4\). Round down to multiples of
\(\epsilon/(|S|d)\), losing at most \(\epsilon\) in total. Decrease
further in deterministic order to obtain sum exactly
\(d+\epsilon\). The number of possible lists is \(\exp(O_b(d))\).
Indeed a monotone list of length d with \(O_b(d)\) possible values
can be specified by their multiplicities in
\(\binom{d+O_b(d)}{d}\) ways. The extra entry costs only
\(O_b(d)\) choices. Deterministic decrease introduces no choices.

Use [Evertse–Ferretti, *A further improvement of the Quantitative
Subspace Theorem*, Theorem 3.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12).
For each final list use the negatives of its exponents. The field
is \(\mathbb Q\), the coefficient height and degree bounds are one,
the form count is at most \(|S|d\), and x satisfies (3.7) there.
Our lower bound on H gives \(H>d^{d/\epsilon}\) by taking
\(C_b\) sufficiently large. Formula (3.10) therefore covers the
solutions by \(\exp(O_b(d))\) proper rational linear subspaces.
Together with the choices of dimensions and lists, this gives
\(\exp(O_b(K))\) subspaces.

## 3. Counting scales

Fix any one resulting subspace and a nonzero rational equation
\(\sum c_i x_i=0\) vanishing on it. There must be two indices with
nonzero coefficients such that the ratio of absolute values of
their terms is between \(1/d\) and d. Indeed take the two largest.
In increasing index order \(i<j\), (3) gives
\[
            D-\log_b d\le\log_b|c_i/c_j|\le M+\log_b d.
\]
The left endpoint is at least \(D/2\) for our range of M. Thus
each fixed pair can occur on \(O_b(1+\log K)\) dyadic scales.
It follows that there are at most \(\exp(O_b(K))\) bad scales
in total. Their locations do not need to be determined.

Set \(V=\lfloor v_p(N)/v\rfloor\) and suppose V is large. Choose
K a power of two comparable to a sufficiently small constant times
\(\log\log V\). Among the dyadic scales \(V^{1/2}\le M\le V\)
take every \(1+\log_2(1/\theta)\)-th to make the ranges
\([\theta M,M)\) disjoint. All but \(o(\log V)\) are good. Each
supplies K distinct nonzero digits, so
\(m\gg_b(\log V)\log\log V\). Inverting gives (1), with the
bounded V range absorbed in the constant.

For the stated applications, the number of trailing zeros is
\(\min_{q\mid b}\lfloor v_q(A)/v_q(b)\rfloor\). In the power case
the normalized valuations before taking floors are n times the
specified ratios. In the factorial case they are
\(n/((q-1)v_q(b))+O_b(\log n)\) by counting multiples of the
successive powers of q. In either case under the stated hypothesis
some prime valuation after removal of trailing zeros is
\(\gg_b n\), which proves (2). For powers the least possible
positive difference between ratios is bounded below in terms of b
alone. Every constant and onset here can therefore be made effective
in terms of b alone. No lower bound of positive digit density
follows from this argument.
