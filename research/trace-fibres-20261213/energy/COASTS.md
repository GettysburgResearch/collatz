# A tag statistic with small coefficients and strong cancellation

**Proposed written theorem.** The phase of a product test can be
exponentially more biased under the independent-letter model than
on **any** sufficiently long segment with bounded spread. The test
uses a real linear combination of tags. The sum of powers of its
coefficients can be sublogarithmic for any prescribed power above
one. A deterministic centering, computed solely from the model and
the initial angle, lets us compare the averages even when the
calendar changes with the launch date.

Write \(e(v)=\exp(2\pi\mathrm i v)\), \(\gamma=\log_2 3\).
Take \(N\ge s^\eta\) consecutive positive odd states, with
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), and
\[
                      s\le x_i<2^m s .
\]
Here \(\eta>0\) and the integer \(m\ge2\) are fixed, and
\(s\to\infty\). No distinctness is required. Set
\[
 c_i\in\{1,2,\ldots,2^{m-1}\}\cap 2^{\mathbb Z},\qquad
 Y_i=c_i x_i\in[A,2A),\qquad A=2^{m-1}s,\qquad
 u_i=\log_2(Y_i/A).
\]
For a launch angle \(u\in I=[1/8,1/4]\) use the calendar
\[
 B_j=\lfloor u+j\gamma\rfloor,\qquad b_j=B_{j+1}-B_j,\qquad
 \lambda_j=3^j2^{-B_j}.
\]
Pair each winding one with its following two into a letter R and
keep each unpaired two as T. Use the alphabet of nondecreasing
pairs of tags on R and all single tags on T. For example, at
\(m=2\), R has options \((1,1),(1,2),(2,2)\).
Give the letters independent distributions, the same on all
occurrences of each type. The hypothesis on the two distributions
is that
\[
 \mathbb E_T e(t c)\ne0\quad(|t|\le 0.40),\qquad
 \mathbb E_R e(t(3c+2c'))\ne0\quad(|t|\le0.15).                 \tag{1}
\]
In particular the **uniform** laws work for \(2\le m\le5\).
For every m, any laws putting more than half their mass on one
option work as well. The laws here are fixed.

Fix \(1<r\le2\) and any \(\xi>0\). There are an integer
\(H\to\infty\), \(H\le s^\xi\), and real coefficients
\(d_j(u)\), \(0\le j<H\), constructed below independently of
the trajectory and the two laws. The calendar on these dates
consists of complete letters. Put
\[
 f_u(C)=e\left(\sum_{0\le j<H}d_j(u) C_j\right),\qquad
 Z(u)=\mathbb E_{\rm letters} f_u(C).
\]
For some \(0<\alpha<1\),
\[
 \sup_{u\in I}\sum_{j<H}|d_j(u)|^r \ll (\log s)^\alpha,
 \qquad
 \inf_{u\in I}|Z(u)|\ge \exp(-O((\log s)^\alpha)).              \tag{2}
\]
Yet for some fixed \(c>0\) the actual tags satisfy
\[
 \boxed{\displaystyle
 \left|\frac1N\sum_{\substack{i+H<N\\u_i\in I}}
      \frac{ f_{u_i}(c_i,\ldots,c_{i+H-1})}{Z(u_i)}\right|
                                \ll s^{-c}.}                       \tag{3}
\]
With the independent-letter expectation separately at each
angle, the left side would be \(|I|+o(1)\). This comparison
uses the law only on one launch at a time, so makes no assumption
that different launches are independent. In particular (3)
rules out a relative approximation to this one complex statistic.
It gives no contradiction with general correlated laws.

## 1. Products of near returns

Use the finite Diophantine type bound
\(\|j\gamma\|\gg j^{-B}\) for some \(B\ge1\), as in
[PR 232, ROTATION](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/ROTATION.md).
Choose \(1<\beta<r\). Use convergent denominators \(q_a\)
with corresponding numerators \(p_a\), and write
\[
 L_a=2^{q_a\gamma-p_a},\qquad
 P_n=\prod_{0\le a<n}(1-L_a),\qquad D_n=\sum_{0\le a<n}q_a,
 \qquad t_n=-\log |P_n|.
\]
Here log is natural. Take \(q_0\) sufficiently large. After n
factors, \(n\ge1\), choose \(q_n\) to be the largest convergent
denominator at most \(\exp(\beta t_n)\). If \(q^+\) denotes
the denominator immediately following a convergent q, then
\(\|q\gamma\|\asymp1/q^+\). Consequently
\[
 q_n^+>\exp(\beta t_n),\qquad
 (1+\beta)t_n-O(1)\le t_{n+1}\le(1+B\beta)t_n+O(1).
                                                                    \tag{4}
\]
Also \(\log q_{n-1}^+=t_n-t_{n-1}+O(1)\), so
\(q_n\ge q_{n-1}^+\) and \(q_n>D_n\) for large enough
\(q_0\). For the last strict inequality, inductively prove
\(q_n^+>D_{n+1}\), starting at \(n=0\). Given
\(q_n\ge q_{n-1}^+>D_n\), if \(q_n=q_{n-1}^+\) then
\(q_n\ll e^{t_n}\) and \(q_n^+>2q_n\) by (4).
If \(q_n>q_{n-1}^+\), the denominator just before \(q_n\)
is at least \(q_{n-1}^+\) and
\(q_n^+\ge q_n+q_{n-1}^+>D_{n+1}\).

Use the first n with \(t_n\ge\delta\log s\), where \(\delta>0\)
is a sufficiently small constant fixed below, and put \(H=D_n\).
By (4)
\[
 s^{-C\delta}\le|P_n|\le s^{-\delta},\qquad
 H\le2s^{\beta\delta},\qquad
 n=O(\log\log s),\qquad
 2^n\ll(\log s)^{\log 2/\log(1+\beta)} .                        \tag{5}
\]
The indices a in the product correspond to the subset sums j
of \(q_0,\ldots,q_{n-1}\), all distinct, with signs
\(\epsilon_j=(-1)^{\#\text{summands}}\). Denote their set
by J. On I, the \(\lambda_j\) for \(j\in J\) are fixed
and equal to the corresponding products of the \(L_a\).
Indeed \(\sum_a |q_a\gamma-p_a|<1/100\) for large \(q_0\).
Every \(j\in J\) starts an R, since its translated angle is
in \([1/8-1/100,1/4+1/100]\). This applies also at 0 and H.

Set
\[
 R_l=\sum_{j\in J,\ j>l}\epsilon_j\lambda_j ,\qquad
 d_l(u)=-\frac{R_l}{3\lambda_l},\qquad 0\le l<H .
\]
Between successive subset sums the numerator is constant. The
case \(n=1\) gives the constant \(-L_0\). On passing from n
to \(n+1\), the new numerators on the three pieces cut by
\(D_n,q_n\) are
\[
  R_l-L_nP_n,\qquad -L_nP_n,\qquad -L_n R_{l-q_n},
\]
with the old numerators on the right. Thus \(\sup_l|R_l|\le1.05\)
by making \(q_0\) large enough, since the sums of
\(|P_a|\) over \(a\ge1\) and of \(|L_a-1|\) over
\(a\ge0\) are small. The \(\ell^r\) norm of the numerators
satisfies
\[
 U_{n+1}\le (1+L_n^r)^{1/r} U_n
                    +q_n^{1/r} L_n |P_n|.
\]
The last term is bounded since \(\beta<r\), giving
\(U_n^r\ll 2^n\). This proves the coefficient bound of
(2), with \(\alpha=\log 2/\log(1+\beta)\), since
\(1/2<\lambda_l<2\).

## 2. The model and the observed phase

At a T starting at l the angle \(w_l=\{u+l\gamma\}\)
belongs to \([2-\gamma,\gamma-1)\).
Hence \(|d_l|\le1.05\cdot 2^{1/4-(2-\gamma)}/3<0.40\).
At an R starting at l we have \(R_l=R_{l+1}\), and the
contribution to the linear form is
\[
               -\frac{R_l}{9\lambda_l}(3 C_l+2 C_{l+1}),
            \qquad \frac{|R_l|}{9\lambda_l}
                    \le1.05\cdot 2^{1/4}/9<0.15.
\]
By (1) every factor in Z is bounded away from zero.
The log modulus of a characteristic function is \(O(t^2)\)
near zero for bounded variables. The lower bound in (2) follows
by summing over letters. To check the assertion about the
uniform laws, write the polynomials
\[
 T_m(X)=\sum_{a<m}X^{2^a},\qquad
 R_m(X)=\sum_{0\le a\le b<m}X^{3\cdot2^a+2\cdot2^b}.
\]
A unit-circle zero is a common root with the reciprocal
polynomial. For \(m=2,3,4,5\) the respective monic gcds
are \(X+1,1,1,1\) for T and
\(1,(X+1)(X^2-X+1),1,1\) for R. These suffice for (1)
and can be checked with [check_coasts.py](check_coasts.py).

Write \(Z(u)=e(M(u))W(u)\), with
\(M(u)=\mathbb E_{\rm letters}\sum d_l C_l\).
We have
\[
                   \|1/W\|_{\infty}+{\rm Var}_I(1/W)
                                      \le \exp(O(2^n)).            \tag{6}
\]
Here Var is total variation. In fact W is the product of
the centered characteristic functions. Use one factor at
each date, taking it to be 1 at the second date of an R.
Each factor as a function of u changes on only a bounded
number of cuts, since its type and coefficient are given by
\(w_l\), \(B_l\) and the fixed \(R_l\). Its distance
from 1 is \(O(R_l^2)\) by centering. Its inverse, too, is
within \(O(R_l^2)\) of 1 by (1). Use the product rule for
variation and \(\sum_l R_l^2\ll 2^n\).

For the true trajectory one has
\[
 u_{i+1}=u_i+\gamma+\epsilon_i^*-b_i^*,\qquad
 \epsilon_i^*=\log_2(1+1/(3x_i))\le 1/s,\qquad
        2^{b_i^*}Y_{i+1}=3Y_i+c_i .
\]
In particular the true windings are 1 or 2 and a winding
one forces \(c_i\le c_{i+1}\). The normalized angle
discrepancy is \(O(s^{-b})\) for some \(b>0\) by ROTATION
§1, using only the rotation equation. From now on take
\(b<\min(\eta,1)/10\), decreasing it if needed, and take
\(C\delta<b/100\), \(\beta\delta<\min(\xi,b/100)/2\)
in (5). The launches on which some partial winding sum
through date H differs from the mechanical calendar have
proportion \(O(H(H/s+s^{-b}))\), by the discrepancy at the
H cuts. For every other launch with \(u_i\in I\),
\[
    Y_{i+j}=\lambda_j
        \left(Y_i+\sum_{0\le l<j}\frac{c_{i+l}}{3\lambda_l}\right).
\]
The left side is integral. Sum with signs over J, use
\(\sum_J\epsilon_j\lambda_j=P_n\), and reduce modulo one.
This gives the exact identity
\[
    f_{u_i}(c_i,\ldots,c_{i+H-1})=e(A P_n 2^{u_i}).               \tag{7}
\]
By (2) exceptional launches and the final H dates can be
discarded at a power saving even with the factor \(1/Z\).

## 3. The linear phase of the model

The expected tag at date l is a fixed step function
\(m_0(w_l)\), according to which of the three positions in
letters occurs there. Write \(G(w)=2^{-w}m_0(w)\) on
\([0,1)\) and extend periodically. Set \(G_0=G-\int_0^1G\)
and \(D_j(u)=\sum_{l<j} G_0(u+l\gamma)\). Then
\[
 M(u)=2^u\big(C_0+F(u)\big),\qquad
 C_0=-\tfrac13\big(\int_0^1G\big)\sum_{j\in J} j\epsilon_j\lambda_j ,
 \qquad F(u)=-\tfrac13\sum_{j\in J}\epsilon_j\lambda_j D_j(u).   \tag{8}
\]
Use these fixed coefficients to define F on the entire circle.
In particular \(|C_0|\ll H 2^n\).
The discrepancy in **count** for a convergent block of length q
is bounded, by comparison with the equally spaced q-grid.
Integrating a function of bounded variation gives
\(\|D_q\|_\infty\ll1\). Each j in J is a sum of at most n
such denominators. Decomposing its sum into successive blocks
therefore gives
\[
              \|F\|_\infty\ll n2^n,\qquad
              {\rm Var}(F)\ll H 2^n.                              \tag{9}
\]

Take \(M_*=\lfloor s^{b/2}\rfloor\). Write \(F_*\) for the
Fejér mean of F of order \(M_*\). Then
\[
     \sum_k|\widehat{F_*}(k)|\ll n2^n(\log s)^2,\qquad
     \frac1N\sum_i|F(u_i)-F_*(u_i)|\ll s^{-b/4}.                   \tag{10}
\]
For the first estimate, the nonzero Fourier coefficient of
\(D_q\) at k for a convergent denominator q is
\[
   \ll |k|^{-1}
       \min(q,\|k\gamma\|^{-1},
                     |k|/(q\|k\gamma\|)).
\]
This follows from the geometric sum and bounded variation of G.
In any q consecutive k's the fractional parts are
\(1/(2q)\)-separated by the best approximation property of
convergents. Also for \(1\le k<q\) their distances to zero are
at least \(1/(2q)\). Thus the third estimate sums to \(O(\log(2q))\)
on \(1\le k<q\). On \(a q\le k<(a+1)q\) for \(a\ge1\)
the first two sum to \(O(\log(2q)/a)\) on taking their minimum.
Use both signs and sum over the convergent blocks in (8).
For the second estimate of (10), a translate by h changes F
in Lebesgue \(L^1\) by at most \(\|h\|{\rm Var}(F)\).
The first absolute moment of the Fejér kernel is
\(O(\log(2M_*)/M_*)\), directly by the sine quotient bound.
The variation of \(|F-F_*|\) is at most twice that in (9).
Hence the empirical mean is
\(O(H2^n(\log(2M_*)/M_*+s^{-b}))\), sufficient for (10).

## 4. Angular twists

We use the estimate
\[
 \sup_{J'\subseteq[0,1)}
 \left|\frac1N\sum_i 1_{J'}(u_i)e(v2^{u_i}+k u_i)\right|
        \ll s^{-c_1}\qquad
 s^{1-2C\delta}\le |v|\le s^{1-\delta/2},\quad
          k\in\mathbb Z,\quad |k|\le s^{b},                        \tag{11}
\]
with the supremum over intervals and some \(c_1>0\).
Here is a reduction to the untwisted ROTATION estimate. The
latter uses only the same angle equation and length bound
and applies on every closed subinterval of power exponents
between 0 and 1. In a shift by \(1\le h\le s^\omega\),
the twist in the correlation is the constant \(e(k h\gamma)\)
up to \(O(s^{b+\omega-1})\), since k is integral. Split
the shifted angle into the at most two wrap cases for
\(u_i+h\gamma\), discarding \(O(s^{-b}+s^{\omega-1})\)
in normalized count at endpoints and at the wrap. Up to
\(O(s^{\omega-\delta/2})\) the main frequency in each
correlation is
\[
                      v(2^{h\gamma-t}-1)
\]
for an integer t with \(|h\gamma-t|\le 1\). Its magnitude
is between \(\gg |v| s^{-B\omega}\) and \(|v|\).
Choose \(\omega>0\) small enough in terms of
\(B,b,\delta,\eta\), so that these exponents stay in a
closed subinterval of \((0,1)\) and all displayed errors
save a power. The remaining angle conditions are intervals.
Apply ROTATION, including the \(O(s^\omega/N)\) boundary
cost, then van der Corput with \(\lfloor s^\omega\rfloor\)
shifts. This proves (11).

In (3) replace the numerator by (7), divide by the model
using (6), (8), then replace F by \(F_*\) using (10).
All these replacements save a power. The new phase has
\(v=A P_n-C_0\) within (11). It remains to handle the factor
\(e(-2^u F_*(u))\). Use its Taylor polynomial through degree
\[
                     d=\left\lfloor
              \tau\frac{\log s}{\log\log s}\right\rfloor
\]
for a sufficiently small fixed \(\tau>0\).
Its uniform error is
\(s^{-(1-\alpha)\tau+o(1)}\), as an upper bound, since
\(\|F_*\|_\infty\le\|F\|_\infty\ll n2^n\) and the argument
is imaginary. At each order \(j\le d\), \(F_*^j\) has
Fourier degree at most \(d M_*\le s^b\), with coefficient
sum in absolute value at most
\(\max(1,O(n2^n(\log s)^2))^j\).
The extra factor \(2^{ju}/W(u)\) costs
\(O(2^j)\exp(O(2^n))\) by (6) and partial summation.
Thus all the terms together cost at most
\(s^{(2+\alpha)\tau+o(1)}\) times the bound in (11).
Choose \((2+\alpha)\tau<c_1\). This establishes (3).

## 5. Reproduction and scope

Run `python3 -B check_coasts.py` with assertions enabled.
The script checks the polynomial gcds and illustrates the
subset-sum construction and the exact phase identity with
small rational examples. The asymptotic proof is written.
Neither a Markov approximation nor a cancellation estimate
for any correlated model is assumed. In (2) it matters that
\(r>1\). Waiting for each near return costs
\(q_n |P_n|^r\) in the sum, and for \(r=1\) the displayed
construction no longer gives sublogarithmic cost.
