# Full Hankel rank just before a large odd state

**PROPOSED written theorem.** Use odd time, any fixed positive odd c, and positive odd integers
\[
  2^{a_i}x_{i+1}=3x_i+c,\qquad
  A_i=\sum_{j<i}a_j,\qquad v_i=A_i-i,\qquad w_i=2^{v_i}.
\]
All logs in this note are binary. Write \(\lambda=\log 3,\ \gamma=\lambda-1\). For \(1\le J\le L\le N\) put
\[
       B_N(L,J;w)=
       (w_{N-1-i-j})_{0\le i<L-J+1,\ 0\le j<J}.
\]
This matrix uses the last L entries of w before N. Put \(h=\log x_N\). The following statements are about rank over the rationals.

* At any sufficiently large **record** \(x_N\) take
  \[
                      L=\lfloor45h/32\rfloor,\qquad
                      J=\lfloor 3h/25\rfloor .
  \]
  If \(N\ge L\), the matrix has **full column rank**. Only \(x_{N-j}\le x_N\) for \(0\le j\le L\) is needed.
* At a large endpoint take \(L=2\lfloor h/\lambda\rfloor-1\), assuming \(N\ge L\). Suppose as \(h\to\infty\) there are slopes \(0\le\beta\le\gamma\), allowed to vary, with
  \[
                \max_{0\le j\le L}|v_N-v_{N-j}-\beta j|=o(h).
                                                                    \tag{1}
  \]
  For every fixed \(0<\epsilon<1/\lambda\) we have **full column rank** with
  \[
                       J=\lfloor(1/\lambda-\epsilon) h\rfloor
  \]
  for all sufficiently large h. This allows nearly square matrices. [Stability](STABILITY.md) controls their smallest singular value and largest Smith invariant factor after scaling.

Both conclusions apply to the same matrix of the clock \(2^{A_i}\), and to \(B_{N+1}(L+1,J;C)\) of the offsets \(C_i=2^{A_i}x_i-3^i x_0\). This follows by removing geometric row and column factors and using \(C_{i+1}-3C_i=c2^{A_i}\). In particular a recurrence of order less than J cannot hold on the entire indicated interval for any of these sequences.

For a fixed launch, \(x_N+c\le(3/2)^N(x_0+c)\), so the length requirements hold at all sufficiently large h. Every escape has arbitrarily large records. The second test applies at **all sufficiently late dates** if \((\log x_N)/N\to\delta>0\), when \(\beta=\gamma-\delta\) and the widths approach \((\delta/\lambda)N\). It also applies to \(x_N=N^{p+o(1)}\) for \(p>0\), with \(\beta=\gamma\). In both cases this follows by summing
\[
             \log x_{i+1}-\log x_i=
             \gamma-(v_{i+1}-v_i)+\log(1+c/(3x_i)) .            \tag{2}
\]
The error sum is \(o(N)\) in the first case and \(o(h)\) on the last L dates in the second. The rank bounds do not exclude such growth on their own.

The method builds on [PR 238, two partitions in a Padé test][P] and [D10, short clock and offset matrices][D]. D10 detects a high start with a floor on subsequent states. Here we work backwards from an endpoint, using divisibility by three and powers of two simultaneously. The scaled argument retains a linear rank test for every positive exponential rate, including rates below the maximum. The results concern ordinary additive recurrences, independently of any multiplicative dependence of offsets.

## 1. An integer kernel test

Write \(m=L-J+1,\ z=2/3\) and \(g_i=w_i x_i\). The exact identity and its reverse iteration are
\[
     2g_{i+1}=3g_i+cw_i,\qquad
     g_{N-j}=z^j g_N-\frac c3\sum_{\ell=1}^j z^{j-\ell}w_{N-\ell}.
                                                                    \tag{3}
\]
Let \(Q(X)=\sum_{j<J}q_j X^j\) be an integer polynomial whose coefficient vector is killed by \(B_N(L,J;w)\). Then
\[
            Z_i=\sum_{j<J} q_j g_{N-i-j}\quad(0\le i\le m)
\]
satisfies \(2Z_i=3Z_{i+1}\) for \(0\le i<m\). In particular \(3^m\mid Z_0\).

We also need to remove any factor \(3X-2\) from Q. If \(Q=(3X-2)U\), U has integer coefficients by Gauss's lemma. Put
\[
            V_i=\sum_{j<J-1} u_j w_{N-1-i-j}\quad (0\le i\le m)
\]
for its coefficients \(u_j\). Again \(2V_i=3V_{i+1}\) for \(i<m\), so \(3^m\mid V_0\). If \(V_0=0\), U satisfies the original kernel test with a trailing zero coefficient. We will force both \(V_0=0\) at every division and \(Z_0=0\) after all divisions. For the remaining nonzero polynomial the inequality
\[
                           |Q(z)|\ge 3^{-(J-1)}                  \tag{4}
\]
will then contradict (3).

## 2. A record

First use the wider auxiliary matrix with the same L and
\[
                   J'=\lfloor3h/8\rfloor,\qquad D=\lfloor2h/5\rfloor .
\]
In this section use \(J'\) in the kernel test and \(m'=L-J'+1\) for its number of rows. The growth bound read backwards gives
\[
               x_{N-j}+c\ge (2/3)^j(x_N+c) \qquad(0\le j\le L).
\]
As \(45\gamma/32<1\), all these states are exponentially large in h. By (2) and the record condition
\[
                    v_N-v_{N-j}\le\gamma j+o(1)
                         \qquad(0\le j\le L).                     \tag{5}
\]

We claim there is no nonzero integer kernel vector with \(\max|q_j|\le2^D\). This bound persists on dividing by \(3X-2\), since at a largest coefficient of U one has \(|3u_j-2u_{j+1}|\ge |u_j|\). Both \(V_0,Z_0\) are divisible by \(2^{v_{N-J'}}\) by monotonicity of v and by \(3^{m'}\) in their respective tests. Their absolute values are at most \(J'2^D g_N\), by \(g_{N-j}\le g_N\), \(w_{N-j}\le w_N\le g_N\). Hence both vanish when required, since
\[
            m'\lambda > h+D+v_N-v_{N-J'}+\log J'
\]
for large h by (5) and \(33\lambda/32>1+2/5+3\gamma/8\). After division, (3) with \(Z_0=0\) gives
\[
                      |Q(z)|\le cJ'2^D/x_N ,
\]
contradicting (4) since \(3\lambda/8+2/5<1\).

Divide the auxiliary matrix by the common factor \(2^{v_{N-L}}\). By (5) its entries are integers at most \(2^{\gamma L+o(1)}\). Put r equal to its rank, and choose r independent rows. On vectors from \(\{0,\ldots,2^D-1\}^{J'}\) the map to these rows is injective by the kernel test. Counting possible outputs gives
\[
         D J'\le r(D+\gamma L+O(\log h)),\qquad
         \liminf r/h\ge
           \frac{(3/8)(2/5)}{2/5+45\gamma/32}>3/25 .              \tag{6}
\]
If the narrower matrix of width J in the record claim had a column dependence, shift its coefficient vector right by each \(k=0,\ldots,J'-J\), padding by zeros. Every shifted vector belongs to the kernel of the auxiliary matrix, since row i uses row \(i+k\) of the narrow one. Their first nonzero coordinates show independence. This gives \(r\le J-1\), contradicting (6).

## 3. Slopes up to the critical value

Now assume (1). Put
\[
 E=2+\left\lceil \max_{0\le j\le L}|v_N-v_{N-j}-\beta j|\right\rceil,
 \quad D=\left\lceil\sqrt{h(E+\log(2+h))}\right\rceil,\quad
 J'=\lfloor(1/\lambda-\epsilon/2)h\rfloor,\quad m'=L-J'+1 .
\]
Here \(D=o(h)\) and \(E+\log h=o(D)\). We exclude a kernel vector on the wider matrix with integer coefficients
\[
             q_j=2^{\lfloor\beta j\rfloor}b_j,\qquad
                              \max |b_j|\le2^D.                    \tag{7}
\]
This needs control of the division procedure even for \(\beta=\gamma\).

### Cost of division

If \(Q=(3X-2)^k U\) for integer polynomials and Q satisfies (7), each \(u_j\) is divisible by \(2^{\lfloor\beta j\rfloor}\). This follows by solving backwards from the highest coefficients, since division by three preserves binary divisibility. At the lowest nonzero coefficient, say l, we have \(q_l=(-2)^k u_l\), so \(k\le D\). For \(k>0\), expanding at infinity gives
\[
       u_j=\sum_{s\ge k}3^{-k}(2/3)^{s-k}
                               {s-1\choose k-1} q_{j+s}.
\]
Use \(2^{\beta s}\le(3/2)^s\) and sum the binomial coefficients. Thus
\[
               |u_j|\le 2^{D+\beta j}{J'\choose k}
                                \le 2^{\beta j+o(h)}.             \tag{8}
\]
The last bound is uniform for \(k\le D=o(h)\) by the elementary binomial estimate. It also holds for the original coefficients.

### The two integer tests

At each allowed division \(V_0\) is divisible by \(2^{v_N-E-2}\) if that exponent is positive, by (1) and the divisibility of \(u_j\). Its absolute value is at most \(w_N 2^{o(h)}\) by (8). Since \(3^{m'}\mid V_0\) and \(m'\gg h\), this forces \(V_0=0\). Thus the kernel property persists. After all divisions take the resulting polynomial as Q in the test for \(Z_0\). The same binary divisibility holds for \(Z_0\), while
\[
             |Z_0|\le g_N 2^{o(h)}
\]
by \(g_{N-j}\le z^j g_N\) and (8). We have \(m'\lambda\ge h+\lambda\epsilon h/2-O(1)\), so again \(Z_0=0\).

Finally, the error in replacing \(g_{N-j}\) by \(z^j g_N\) in (3) is at most \(c J' 2^{E-\beta j} w_N\), by \(z^{j-\ell}\le 2^{-\beta(j-\ell)}\). Therefore
\[
                        |Q(z)|\le 2^{-h+o(h)}.
\]
This contradicts (4), as \(J'\lambda\le h-\lambda\epsilon h/2\).

### Counting and shifting

Perform the counting argument now in the variables \(b_j\). The matrix is
\[
 M_{ij}=2^{v_{N-1-i-j}-v_N+\lfloor\beta(i+1)\rfloor+
                                      \lfloor\beta j\rfloor+E}.    \tag{9}
\]
Its entries are integers at most \(2^{2E}\), by (1) and the definition of E. Its rank r is unchanged by the row and column scalings. The kernel exclusion gives
\[
                       D J'\le r(D+2E+O(\log h)).
\]
Thus \(r\ge J'-o(h)\). Shifting a putative dependence of the narrow matrix as in §2 proves full rank.

For example, at a growing sequence of peaks on cycles with \(\log(\max x_i/\min x_i)=o(h)\), one can take \(\beta=\gamma\) in (1) by (2) on the last L dates including earlier laps if necessary. The result imposes a width constraint rather than excluding cycles. A fixed positive \(3x+c\) example such as \(1\mapsto4\mapsto2\mapsto1\) in shortcut time for \(c=5\) has bounded h.

[check_clocks.py](check_clocks.py) checks an ordinary record at odd date 334. The two vanishing inequalities and the counting bound certify width nine on the last 108 dates, with auxiliary bit bound 23. The script also checks the ranks directly modulo a prime.

[P]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/tensors/PADE_RANK.md
[D]: https://github.com/GettysburgResearch/collatz/blob/d9bf978c07c552675232707dce3df2209829e97d/research/nine-escape-20261217/dependence/HANKEL.md
