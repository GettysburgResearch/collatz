# Higher precision and a real recursion for both clocks

**PROPOSED written theorem.** We give two ways to reach error
$\exp(-c(\log\log X)^2)$ in sum norm for the full joint
first-arrival law of [BOTH](BOTH.md), using starts only up to
$\exp((\log X)^\epsilon)$ with fixed $0<\epsilon<1$.
The shorter proof uses a real recursion, the other keeps
the pole expansion. In both cases the extra input is
[PROGRESSIONS (1)](../local/PROGRESSIONS.md) at modulus
three, including its stated dependencies. We use natural
logs, $T(2x)=x$, $T(2x+1)=3x+2$, and first arrival at 1.
Neither proof assumes that all starts reach 1.

## 1. A real formula with only finite arithmetic through each deadline

For real $W>0$ write $P_W$ for the array of joint masses
of shortcut time and odd count, with denominator W and
starts $1\le x\le W$, omitting failures. Let $U,V$ shift
an array up by one in the first and second index
respectively. For $X>Y\ge4$ set
$$
 \begin{gathered}
        W_{j,h}=X\,3^h 2^{-j},\qquad
        D(W)=P_W-\tfrac12 U P_{W/2}-\tfrac12 UV P_{3W/2},\\
        Q=\sum_{\substack{0\le h\le j\\
                          2/3\le W_{j,h}\le 2Y/3}}
                 2^{-j}\binom jh\, U^j V^h D(W_{j,h}).
 \end{gathered}                                                     \tag{1}
$$
Then
$$
          \boxed{\displaystyle
                   \|P_X-Q\|_1\ll \exp(-c(\log\log Y)^2).}        \tag{2}
$$
With only [TAO (1)](../harmonic/TAO.md) the error is
$O_A((\log Y)^{-A})$ for each fixed A. In both cases the
bound is independent of X. The sum converges absolutely.
Through date N one only needs $j\le N$ and starts at most
Y run through N steps. Equation (1) uses rational arithmetic
for rational X and Y. It is an expansion with signed weights
of the fair-width recursion used in [CLOCK](../trace/CLOCK.md).
Here the actual clocks to 1 are retained at every term.

Indeed let $e_y$ be the unit mass at the two first-arrival
clocks from y, zero on failure. Splitting starts by parity
and inserting the deterministic shifts gives, in sum norm,
$$
    D(W)=\frac{UV}{3W}\sum_{y\le3W/2}
                   (3\mathbf1_{y\equiv2\ (3)}-1)e_y+O(W^{-1})
                                                   \quad(W\ge1).
$$
The error covers the exceptional initial 1 and the endpoint
shift of at most one site. Take $m=\lfloor(\log_2 W)/2\rfloor$.
For $y>2^m$ the mass $e_y$ is determined by
$(q_m(y),T^m y)$. The smaller sites cost $O(W^{-1/2})$.
Hence $\|D(W)\|_1\ll\exp(-c_0(\log\log W)^2)$ for large W,
by the stated progression law, or the corresponding bound
using TAO. For $W<2/3$ we have $D(W)=0$ exactly.

Iterate the definition of D without the upper cutoff in
(1). In logarithmic size this uses a fair walk with
increments $-\log2,\log(3/2)$, of negative mean. The
terminal remainder tends to zero in norm since the widths
tend to zero almost surely and all the arrays $P_W$ have
norm at most one. The expected number of visits to each
unit interval of log width is bounded uniformly in its
location. Indeed after the first entry the probability
of another visit n steps later is exponentially small in n
by the binomial bound. This proves absolute convergence
and bounds the omitted sum by
$$
          O\left(\sum_{m\ge\log(2Y/3)-1}
                      \exp(-c_0(\log m)^2)\right)
            \ll\exp(-c(\log\log Y)^2)
$$
for large Y with any $0<c<c_0$. The polynomial version
follows by increasing the exponent. This proves (2).

## 2. Precision in the pole formula

Use now the explicit projected kernels of BOTH, still
with denominator X. Put
$$
       L=\log X,\quad M=\log L,\quad Y=\exp(L^\epsilon).
$$
One may use the following parameters for suitable constants
$\alpha,\sigma>0$ depending only on $\epsilon$ and the
estimates in PROGRESSIONS.

* Take $J=2\lfloor\alpha M\rfloor$ and
  $\eta=\exp(-2\sigma M^2)$.
* Keep $|k|\le\exp(4\sigma M^2)$ and replace the lower
  side of the strip in BOTH (2) by $-2\sigma M^2$.
* Take the fixed smooth cutoffs in [RESONANCES](RESONANCES.md)
  and BOTH with derivatives bounded by $C^{j+1}(j!)^2$.
  For example one can use translates and fixed rescalings
  of the integral of a normalized bump equal to
  $\exp(-1/(1-x^2))$ on $(-1,1)$ and zero elsewhere.
  The derivative bound follows from Cauchy's estimate
  on a disk of radius proportional to the distance d
  from the nearer endpoint, using
  $|\exp(-1/(1-z^2))|\le C\exp(-c/d)$ there and optimizing
  $d^{-j}\exp(-c/d)$. For the angular cutoff take this
  construction in the angle coordinate.

With these choices the sum norm in BOTH (3) is
$O_\epsilon(\exp(-\sigma M^2))$. This gives an expansion
with the same type of precision as (2). For a fixed
inverse power of L in BOTH one may instead retain the
old parameters and use the smaller cutoff in x
$$
                     Y=\exp(\exp(C_B\sqrt M))
$$
with $C_B$ sufficiently large.

## 3. Dependence on the Taylor order

We justify the changes in §2 since bounds with unspecified
constants for each order would be insufficient. Use the
sum norm $\mathcal W$ in the time variable of BOTH.
For $j\le J$, the derivative bounds (3) of RESONANCES
in this norm now have the form
$$
 \begin{split}
    \|\partial_s^j A(s,Z,V)\|_{\mathcal W}
       &\le (1+|\Im s|)\exp(C(J+1)^2),\\
    \|\partial_s^j(A-A_Y)(s,Z,V)\|_{\mathcal W}
       &\le (1+|\Im s|)\exp(C(J+1)^2-c_1(\log\log Y)^2).
 \end{split}                                                       \tag{3}
$$
Indeed on the octave $2^m\le x<2^{m+1}$ the comparison of
ARRIVAL §1 on arbitrary subintervals costs at most
$C 2^m\exp(-c_2\log^2(2+m))$ by PROGRESSIONS (1), using
the trivial estimate for lengths below $2^{m/2}$. Partial
summation and the explicit absolutely summable part cost at
most $(1+|\Im s|)2^{-m}C^{j+1}(j+1)(1+m)^{j+1}$.
Absorb the fixed-order powers of m by completing the square
in $\log(2+m)$, reserving half the negative quadratic exponent
for the tail. This proves (3) after shrinking $c_1$.

In the proof of BOTH §3 all other order-dependent constants
up to $l=J/2-1$ integrations by parts cost at most
$\exp(C'(J+1)^2)$ combined, for each fixed tail exponent
$N_0$ in (5) there. Here are details.

* Bounds for reciprocal denominators with j derivatives
  cost $C^{j+1}j!$ times the displayed powers of
  $(c_0+y^2)^{-1}$, with $c_0=1/L$. Expand the reciprocal
  locally in the increment of the analytic denominator,
  using submultiplicativity and the geometric sum norm.
  The remaining analytic factors on fixed disks use
  Cauchy's estimate, also for the first angular derivative
  and the divided differences on smaller disks.
* The bound (6) of RESONANCES for W through order J
  costs at most $C_{N_0}^{J+1}(J+1)!$ times a fixed
  power of $1+J$. Indeed on the bump integral the angle
  or s derivatives insert powers of a bounded variable
  and integration by parts in that variable uses only
  $N_0$ derivatives. Differentiating $(1+s)^{-1}$ costs
  factorials. The cutoff at $|y|\asymp L^{-1/2}$ uses
  the stated smooth bumps after rescaling, with the
  powers of $|r|^{-1}$ already charged in RESONANCES §4.
* The remaining operations are sums over at most J Taylor
  powers and differentiation of products of a bounded
  number of factors to order at most $J+O(1)$. Leibniz
  coefficients and bump bounds cost $\exp(O(J\log(2+J)))$.
  On the Laplace tails use the explicit derivatives of
  $(r-d_k)^{-1}$ away from its pole. In particular no
  unbounded number of factors of (3) is multiplied.

Thus before inverting the second clock the errors in BOTH
are bounded by a constant times
$$
 \begin{split}
   &\eta+ X^{-1}
       +e^{C_3(J+1)^2}\eta^{-1} L^{1-J/2}\\
   &\quad+e^{C_3(J+1)^2} L\eta^{-1}
       \left(e^{-c_1\epsilon^2 M^2}
                + e^{-2\sigma (N_0-1)M^2}\right).
 \end{split}                                                       \tag{4}
$$
The first exponential in parentheses is the signed tail in
(3), the second the discarded k range by (6) of RESONANCES.
For the constants one may fix $N_0=10$ throughout. Now take
$\sigma=\alpha/20$, then $\alpha>0$ small enough relative
to $C_3,c_1,\epsilon$. The bound is $O(e^{-2\sigma M^2})$
for large X. Inverting in V loses only $O(1+M^2)$ choices
per date, with discarded mass at most $e^{-2\sigma M^2}$.
This proves §2. At fixed order the smaller cutoff claim
follows directly from (3) and the polynomial bounds of BOTH.

The approximation leaves the actual small-start behavior
as data. Even extremely precise control of the error does
not replace those data by a uniform estimate on arrivals.
