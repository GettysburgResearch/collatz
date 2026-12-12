# Finite convolution powers at positive real contraction

**PROPOSED theorem and written proof.** Use either Collatz law in
[PRESSURE.md](PRESSURE.md), with prime d and parameter p. Assume

\[
 \begin{array}{c|c}
 d=2 & \log_3 2 < p < 1\\
 d=3 & 0<p<\log_3 2 .
 \end{array}
\]
These are exactly the regimes \(\mathbb E\log(d|u_i|)<0\)
for the real multipliers of the maps there. The dyadic interval
includes biases relevant to positive escape. The individual
dyadic laws there have collision dimension **strictly below**
one. Already their one-step collision probability is
\(p^2+(1-p)^2>1/2\), and independent concatenation gives its
n-th power for the n-bit collision probability by the word
bijection.

For every sufficiently large integer r depending on p there are
constants \(C_r<\infty,\ \delta_r>0\) such that, for any r
units \(c_j\) and any rational t,

\[
 \boxed{\displaystyle
  \Pr\left(\sum_{j=1}^r c_j V(w_j)=t\text{ in }\mathbb Q\right)
      \le C_r d^{-n}(1-\delta_r)^n .}                         \tag{1}
\]
Here the words are independent n-words. In particular, for even
\(r=2m\) sufficiently large,

\[
          \sum_{k\bmod d^n}|\widehat\mu_n(k)|^{2m}=d^{o(n)}.  \tag{2}
\]

Indeed (1) bounds the exact common-grade collision probability
\(E_n\) of [PRESSURE.md](PRESSURE.md), and its rate identity
gives (2). Thus for every choice of at least r unit coefficients,
all atom probabilities of the corresponding sum modulo \(d^n\)
are \(\le d^{-n+o(n)}\), uniformly even for coefficients varying
with n, by Fourier inversion and Hölder. In particular some fixed
finite convolution power has full collision dimension. The strict
saving in (1) requires the **rational** equation. It does not
transfer to all congruence atoms. Neither convergence of the
Fourier series nor a bound for a single copy follows from (2).

## 1. Aligning the digit constraints

The idea is to make the loss in contracting a real target only
polynomially small in the number of arms. This beats the
exponentially small error from the first-digit constraint.

Use the notation \(f_i(x)=a_i+d u_i x\). A target t of reduced
denominator divisible by d gives no solutions. At each date take
r fresh independent letters conditioned only on

\[
             \sum_j c_j a_{i_j}\equiv t\pmod d .
\]

Update \(t\gets(t-\sum_j c_j a_{i_j})/d\) and
\(c_j\gets c_j u_{i_j}\). An exact equality requires these
constraints throughout and final target zero. After l steps the
residual target and coefficients are

\[
 t'=d^{-l}\big(t-\sum_j c_j V(w_j|_l)\big),\qquad
 c_j'=c_j U(w_j|_l).                                            \tag{3}
\]

The first digit of one fresh offset is nonconstant. For d=2 it is
the bit. For d=3 it is \((-1)^g\bmod3\). Let \(\beta<1\)
bound the absolute values of its nontrivial characteristic
coefficients. For any k units the probability of any specified
sum digit among k independent arms lies in

\[
         d^{-1}\big[1-(d-1)\beta^k,\ 1+(d-1)\beta^k\big]     \tag{4}
\]
by Fourier inversion. Thus every experiment is nonempty for large
r. The cost of restoring the raw probabilities through n dates is
at most \(d^{-n}(1+(d-1)\beta^r)^n\).

By (4) the conditional marginal of any single arm differs from its
unconditioned letter law by a multiplicative \(1+o_r(1)\)
uniformly in the letter and state. The same is true for any
**other** arm if one chosen arm is fixed arbitrarily at that date.
This follows by taking ratios in (4) with k=r, r−1 or r−2.
Choose \(0<\eta\le1\) small and \(g_0<1\) such that for
all large r,

\[
                    \mathbb E(d|u_i|)^\eta\le g_0             \tag{5}
\]
for any of these nonforced marginals. The unconditioned derivative
at zero is negative and finite. The multipliers are bounded
above by two, and in the ternary case the gap has finite mean.

Iterating conditional expectations for a nonforced arm over l
letters gives

\[
  \mathbb E (d^l |U(w)|)^\eta\le g_0^l,\qquad
  \mathbb E |V(w)|^\eta\le (1-g_0)^{-1}.                       \tag{6}
\]
The second estimate uses \(|a_i|\le1\), the first estimate at
every prefix and subadditivity of the power \(\eta\).
These estimates also hold in the auxiliary experiment that, at
each date, first fixes a specified pivot letter and then imposes
the digit condition on the remaining arms.

## 2. Contraction outside a polynomial range

Use real absolute values and set
\(M=\max_j|c_j|,\ z=|t|/M\). Choose an integer
\(B=O_p(\log r)\) with \(2^\eta r g_0^B\le1/2\).
Write \(D_l=r(2^l-1)\) and \(R=2D_B\), polynomially bounded
in r. For every l-word, \(|V(w)|\le2^l-1\), so at \(z>R\)
the magnitude of the numerator in (3) after B letters is at
least \(zM/2\). Therefore for
\(W(z)=(R/\max(R,z))^\eta\),

\[
       \mathbb E W(z')\le
       W(z)\cdot 2^\eta\mathbb E(d^B M'/M)^\eta
                        \le \tfrac12 W(z)                       \tag{7}
\]
by (6) and the maximum bound.

## 3. Exit by forcing a single arm

At \(z\le R\), take a pivot arm of maximal coefficient magnitude.
Set \(T=8Rr^{2/\eta}\). There is a single pivot word v of
length \(l=O_p(\log r)\) with

\[
           |V(v)|\ge T,\qquad
           d^l|U(v)|\le T/(4R),\qquad
           \Pr(v)\ge r^{-O_p(1)}.                               \tag{8}
\]

* For d=2 take K zeros followed by L ones. Choose K least with
  \(2^K/3\ge T\) and L least positive with
  \(2^K(2/3)^L\le T/(4R)\). The first one suffices for the
  value bound.
* For d=3 take K gaps of size 1 followed by one gap of size L.
  Choose K least with \((3/2)^K-1\ge T\) and L least positive
  with \(3(3/2)^K2^{-L}\le T/(4R)\). The first K gaps already
  contribute \((3/2)^K-1\).

Both K and L are logarithmic in r. In the auxiliary experiment
forcing v date by date, with probability at least \(1/2\) for
all large r the other arms satisfy

\[
       \sum_{j\ne\mathrm{pivot}}|V(w_j)|\le T/4,
       \qquad \max_{j\ne\mathrm{pivot}} d^l |U(w_j)|\le T/(4R).
\]
Indeed (6) bounds the failure probability by
\(r(4/T)^\eta/(1-g_0)+r(4R/T)^\eta\).
On this event the numerator in (3) has magnitude at least
\(M(T-R-T/4)\ge MT/2\), and \(d^l M'\le MT/(4R)\).
Thus \(z'\ge2R\). Returning to the experiment with no forced
arm costs at most the reciprocal of \(2^{-l}\Pr(v)\) in
probability ratio, by the uniform marginal estimate each date.
In particular, for some fixed positive C and all large r,

\[
           \mathbb E W(z')\le(1-r^{-C})W(z)\qquad(z\le R).     \tag{9}
\]

## 4. Applying the variable step bound

Increase C if needed so (7) also gives (9), with its own number
of steps. Put \(J=\max(B,l)\) and
\(\tau=(1-r^{-C})^{1/J}\). In the digit-conditioned process
the probability of ending at zero is at most
\(C_r\tau^n W(z)\). For \(n<J\) this holds with
\(C_r=\tau^{-J}/W(D_J)\), since the target cannot be met
if \(z>D_J\). Induct on n, using (7) or (9) according to z
and observing \(1-r^{-C}\le\tau^h\) for the chosen
\(h\le J\) steps. Finally
\(1-\tau\ge r^{-C}/J\), whereas the normalizer error in
(4) is exponentially small in r. Hence
\((1+(d-1)\beta^r)\tau<1\) for all large r. This proves (1).

The strict slope condition is used in (5). In particular this
argument supplies no finite-order conclusion at the critical
bias itself. It also leaves open the ordinary pointwise problem
for a single starting value.
