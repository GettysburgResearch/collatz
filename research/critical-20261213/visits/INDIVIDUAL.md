# Individual positions in folded odd states

**Proposed written theorem.** Fix $a>0$ and $0<\epsilon<1$. On any
segment of $N\ge X^a$ consecutive positive odd states with positive integral exponents
$$
       2^{a_t}x_{t+1}=3x_t+1,\qquad \frac1N\sum_{0\le t<N}1/x_t\le 1/X,
$$
define $Y_t=X\,2^{\{\log_2(x_t/X)\}}\in[X,2X)$. For example all states may be at least X. In general X can be
as large as their harmonic mean. No upper bound on the states
or distinctness hypothesis is needed. For $e(y)=\exp(2\pi i y)$,
$2\le M\le X^{1-\epsilon}$, put
$$
 A(M)=\left|\frac1N\sum_{t<N}e(Y_t/M)\right|,\qquad
 R(M)=2+\left\lceil\log_2\frac{\log X}{\log M}\right\rceil.
$$
For some $\kappa>0$, uniformly,
$$
             A(M)\ll\exp(-\kappa\log M/R(M)).                      \tag{1}
$$
Unsubscripted logarithms are natural. In particular $Y_t/M\bmod1$
is equidistributed on these segments if $\log M/\log\log X\to\infty$,
by applying (1) to $M/j$ for each fixed positive integer $j$ and
using Weyl's criterion.

This tests each specified interior digit position separately.
For instance take $X$ a power of two, $M=2^k$, and
$\log\log X=o(k)$, $k\le (1-\epsilon)\log_2 X$. At a uniformly
chosen date each fixed-length binary word immediately below position
$k$ in $Y_t$ has limiting frequency $2^{-\text{length}}$. These
digits lie $\log_2 X-k+1$ places below the leading one in $x_t$,
starting at the first digit of the word. If the original states
are all within a fixed factor of X the discrepancy in the positions
counted from the units digit is bounded. The result concerns the
folded positions. It does not prove uniformity after conditioning
on the exponent used in folding, or at the units digit.

For a primitive odd cycle take one period, $X$ the largest power of
two no larger than the harmonic mean $V=N/(\sum_t1/x_t)$.
The hypotheses hold for some absolute $a>0$ and all large V. Indeed $\gamma=\log_2 3$ has finite
type, so for some integer $B\ge2$ and all large Q,
$$
        \min_{1\le q\le Q}\|q\gamma\|\ge Q^{-B}.                  \tag{2}
$$
This follows from [Baker and Wüstholz](https://doi.org/10.1515/crll.1993.442.19)
on nonzero linear forms in $\log 2,\log 3$. Alternatively (2) with
$B=53$ follows from the elementary [LOG estimate](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md)
by taking the nearest integer to $q\gamma$ and absorbing the fixed constant. The product around
the cycle gives $\|N\gamma\|\le N/V$, forcing the assertion by (2).

The starting range with M at least a fixed power of X is also
available by the methods of
[WINDOW §§3–5](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/WINDOW.md).
[BANDS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/BANDS.md)
tests frequencies averaged over arbitrarily slowly growing bands
in the bounded-ratio case. Here the idea is to pass **from** an
individual low-position bias **to** a bias at a larger modulus,
repeating this until the starting range can be used. We include a
short proof of that starting estimate.

## 1. Short progressions at a near return

Write $\phi_t=\log_2(Y_t/X)$, so
$\phi_{t+1}=\phi_t+\gamma+\epsilon_t\bmod1$ with
$0<\epsilon_t=\log_2(1+1/(3x_t))<1/x_t$.
Take a return $q$ with $q\gamma\equiv\zeta\bmod1$,
$\delta=|\zeta|\le1/2$. Suppose
$$
       0<H\delta<1/10,\qquad Hq\le N.
$$
For each $0\le h<H$,
$$
 \left|\frac1N\sum_{t<N}e(2^{h\zeta}Y_t/M)
             -\frac1N\sum_{t<N}e(Y_t/M)\right|
     \le 1000(H\delta+Hq/N+Hq/M+q/(X\delta)).                                \tag{3}
$$
On each progression of step q, lift the phase so its increments
are $\zeta$ plus the sum of the q corrections. All these nonnegative
added corrections together cost at most $qN/X$. Greedily split each
progression into maximal successive blocks on which the total
internal correction is at most $H\delta$. The crossing edge to
the next block, added to that internal sum, costs more than
$H\delta$. Thus there are at most $q+qN/(XH\delta)$ blocks in total.
Within each block of length L the lift stays within $H\delta$ of
an exact progression with step $\zeta$. At most
$(L\delta+3)(6H+1)$ dates are then within $2H\delta$ of an integer,
by counting the exact progression within $3H\delta$.

Discard these dates and the last $Hq$ dates of the segment.
For the displacement $hq$ let $E_{t,h}$ be the sum of the intervening
corrections. We have $\sum_t E_{t,h}\le HqN/X$, so at most
$qN/(X\delta)$ more dates have $E_{t,h}>H\delta$. Elsewhere no
integer cut separates the lifted endpoints, and
$|Y_{t+hq}-2^{h\zeta}Y_t|\le 4X E_{t,h}$ by the mean value theorem.
Summing, allowing for both ends of the shifted interval and using
$|e'|=2\pi$, proves (3).

## 2. Passing a bias to a larger modulus

Fix a small $\beta>0$ with
$$
     (B+2)\beta<\min(a,1-\epsilon).
$$
Suppose M is sufficiently large, $M<X^\beta$, and
$c=A(M)\ge M^{-1/40}$. There is an $M'$ satisfying
$$
  \frac{M^2c^6}{10^{11}}\le M'\le M^{B+2},\qquad
                        A(M')\ge c^2/8 .                          \tag{4}
$$
Use $H=\lceil32/c^2\rceil$, $Q=\lfloor c^4 M/10^8\rfloor$, and
choose $1\le q\le Q$ with $Q^{-B}\le\delta\le1/Q$ by Dirichlet
and (2). Then $q/(X\delta)\le M^{B+1}/X=o(c)$, $H\delta\le66\cdot10^8/(c^6M)=o(c)$,
$Hq/N=o(c)$ and $Hq/M\le33c^2/10^8$. Thus (3) costs at most $c/2$.

Average $e(2^{h\zeta}Y_t/M)$ over $0\le h<H$. The absolute value
of the t-mean of this average is at least $c/2$. Its mean square
over t is at least $c^2/4$, and the diagonal costs $1/H\le c^2/32$.
Some two distinct h and j therefore give
$$
 M'=M/|2^{h\zeta}-2^{j\zeta}|,\qquad A(M')\ge c^2/8.
$$
The denominator is between $\delta/2$ and $2H\delta$. These
inequalities give (4).

## 3. The terminal estimate

There is a $\sigma>0$ with
$$
            A(M)\ll X^{-\sigma}\quad
                  (X^\beta\le M\le X^{1-\epsilon}).               \tag{5}
$$
Choose $0<\rho<\min(a,\epsilon,\beta)/(100B^2)$.
Use $Q=\lfloor X^\rho\rfloor$, $Q^{-B}\le\delta\le1/Q$ as
before, and $H=\lfloor X^{\rho/2}\rfloor$. The right side of
(3) saves a fixed power of X. Averaging first over h reduces
the estimate to cancellation in
$$
        \frac1H\sum_{0\le h<H}e(F 2^{h\zeta}),\qquad
                         X^\epsilon\le F\le 2X^{1-\beta}.
$$

Let r be the first positive integer for which
$\lambda=F\delta^r\le X^{-\rho}$. Then r is bounded in terms of
the fixed parameters, $r>10B$, and
$\lambda>X^{-(B+1)\rho}$. We give the elementary derivative
test details. Set $U=\lfloor(H^{-1/2}/\lambda)^{1/(r-1)}\rfloor$,
so $H^{1/r}\le U\le H^{1/2}$ for large X.
Apply van der Corput differencing $r-1$ times with shifts at most U.
In each application the square of the normalized absolute sum over
an interval in $[0,H)$ is at most
$$
     O\left(\frac1U+\frac1U\sum_{j=1}^U
                  \left|\frac1H\sum_h z_{h+j}\overline{z_h}\right|\right),
$$
where $|z_h|\le1$ and the sequence is extended by zero. This follows
by averaging U translates and applying Cauchy. Shifts below
$UH^{-1/(8r)}$ cost $O(H^{-1/(8r)})$ at each averaging step.

For any of the remaining choices $j_1,\ldots,j_{r-1}$ the final
phase is $F 2^{h\zeta}\prod_i(2^{j_i\zeta}-1)$ on an interval.
Its derivative is monotone of absolute size
$\asymp_r\lambda\prod_i j_i$, between a fixed positive multiple of
$H^{-5/8}$ and $O_r(H^{-1/2})$. The unnormalized sum is
$O_r(H^{5/8})$ by the first derivative estimate. Indeed the
successive phase differences are monotone with the same bounds,
and summation by parts with the reciprocal of $e(\Delta)-1$
costs $O_r(H^{5/8})$ in supremum and total variation. Unwinding the
bounded number of differences gives a power saving in H and proves
(5).

## 4. Accounting

Take $m=\log M$ and $d=10+\log(1/A(M))$, handling zero separately.
Under (4) the updates satisfy
$$
             m'\ge 2m-6d,\qquad d'\le 2d.
$$
Write $R=R(M)$ at the initial modulus. If
$d_0\le\kappa m_0/R$ with $\kappa>0$ small enough, then through
at most R updates
$$
       d_j\le2^j d_0,\qquad
       m_j\ge2^j(m_0-3j d_0)\ge0.9\cdot2^j m_0.
$$
In particular $d_j\le2\kappa m_j$ and (4) remains applicable
while $M_j<X^\beta$, taking $\kappa<1/100$ and the initial M
large. The lower growth bound forces us to reach $X^\beta$ by
step R. At first arrival $M_j\le X^{1-\epsilon}$ by the choice
of $\beta$, also true if the initial M is already there.
But (5) contradicts $d_j\le2\kappa m_j$ if $\kappa<\sigma/4$ and
X is large. This proves (1), increasing its implied constant
for bounded initial M.

## 5. Actual odd states and arbitrary weights

**Corollary.** Suppose also that $X/C\le x_t\le CX$ for a fixed $C\ge1$.
For each fixed $\tau>0$ there are constants D and J such that
for all large X, for every weight sequence $|w_t|\le1$, at most J
integer positions k in
$$
       D\log\log X\le k\le (1-\epsilon)\log_2 X
$$
fail the following test on the original odd states for some
interval I of the circle, where the test is
$$
  \left|\frac1N\sum_{t<N} w_t
        \left({\bf1}_I(x_t/2^k\bmod1)-|I|\right)\right|\le\tau .    \tag{6}
$$
The weights are fixed across the tested positions. For example, one
can count on any positive-density selection of dates, including one
specified by congruences of nearby states. J and D can depend on
$a,\epsilon,C,\tau$, uniformly in the weights and segment. This
bounds the **number** of exceptional positions even when testing a
sparse list. It gives no locations. The same statement for $Y_t$
requires no C hypothesis.

First fix $h\ge1$ integral and $\eta>0$. Put
$f_k(t)=e(hY_t/2^k)$. For distinct k and l in the tested range,
the absolute inner product with normalized counting measure is
at most $\eta^2/2$ for D sufficiently large. Indeed use (1)
with $\epsilon/2$ and $M=1/(h|2^{-k}-2^{-l}|)$, which is between
$2^{\min(k,l)}/h$ and $2^{\min(k,l)+1}/h$.
For any weight sequence of norm at most one, at most $2/\eta^2$
of these functions can have absolute inner product above $\eta$
with the weights. For m of them, summing after phase adjustment
gives inner product above $m\eta$, whereas the squared norm of
the sum is at most $m+m^2\eta^2/2$. Conjugation handles negative h.

For $Y_t$ this suffices to prove (6). Here are details of passing
to intervals with general weights. Choose a fine fixed equally
spaced grid so that rounding the endpoints of any I in and out
costs total length below $\tau/10$. For each grid interval choose
a trigonometric polynomial uniformly within $\tau/20$ of a
continuous approximation to its indicator, valued in $[0,1]$
before the uniform approximation and differing from the indicator
only in two short endpoint arcs. Make those arcs of total length
below $\tau/10$. Include the grid cells and endpoint arcs in a
finite list of intervals for the unweighted test. Their unweighted
masses differ from length by less than $\tau/20$ simultaneously
for all k provided D is large. Indeed approximate their indicators
above and below by continuous functions, then uniformly approximate
those by trigonometric polynomials and use (1) at each of their
finitely many nonzero frequencies. Equivalently one may use this
argument directly on a finite list including all choices of rounding
arcs. Outside a bounded number of k, the weighted test on each
of the first polynomials costs below $\tau/10$ by the preceding
inner-product bound at its nonzero frequencies. The mean of the
polynomial differs from the grid length by at most $3\tau/20$,
and replacing it by its grid indicator in the weighted sum costs
at most $\tau/4$. Rounding endpoints costs at most $3\tau/10$
in total in (6). These errors prove the assertion.

Finally $x_t=2^{g_t}Y_t$, $|g_t|\le G=\lceil\log_2 C\rceil$.
Apply the folded assertion with $\epsilon/2$ to the $2G+1$ weights
$w_t{\bf1}_{g_t=g}$ with tolerance $\tau/(2G+1)$ at positions
$k-g$. Increasing D absorbs the bounded shifts. Taking the union
of their exceptional positions and summing proves (6).
