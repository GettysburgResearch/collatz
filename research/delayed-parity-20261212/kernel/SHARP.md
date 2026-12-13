# A weighted doubling identity and the global error

**PROPOSED written theorem.** Use [EXPANSION](EXPANSION.md)
and [OCTAVES](OCTAVES.md) with their inputs. In the notation
of EXPANSION (2)–(3), for every fixed $i\ge0$, uniformly
in $|w_r|\le1$,
$$
          \boxed{\|C_{m,i}(w)\|_2
               \ll_{\epsilon,i}(1+m)^{-1/4+\epsilon}.}             \tag{1}
$$
This extends OCTAVES (1) to all the Taylor corrections.
A bound on each date separately loses the cancellation
between weighted consecutive dates.

With the same hypotheses and notation as [GLOBAL](GLOBAL.md)
let $M_{n,b}(h)=-\pi_{n-m}(d)\sum_r b_{d+r}B_{-r}(c)$,
$h=3^dc$ in centered representatives. Then
$$
 \boxed{\displaystyle
 \sum_{h\ {\rm odd}}
 \left(
  |\widehat F_{n,b}(h)-M_{n,b}(h)|^2
     +\left||\widehat F_{n,b}(h)|^2-|M_{n,b}(h)|^2\right|
 \right)
                 \ll_\epsilon n^{-1/2+\epsilon}.}                 \tag{2}
$$
The sampling laws in [NORMAL (2)](NORMAL.md) have the
same $O_\epsilon(n^{-1/2+\epsilon})$ sum of absolute errors,
also with the grade retained. Both profile energy estimates
in NORMAL (1) improve to
$$
          \boxed{2\sqrt{M/\pi}+O_\epsilon((1+M)^\epsilon).}        \tag{3}
$$
In particular for $M^{1/2+\delta}\le K=o(M)$ with fixed
$\delta>0$, the energy on the K octaves $M<m\le M+K$
is asymptotic to $K/\sqrt{\pi M}$, uniformly in the phase.
All assertions are about the spectrum. They do not
establish the pointwise upper bound in [TRANSFER](TRANSFER.md).

## 1. A formal stationary equation with the grade variable

Use $V(z)=\sum_{i\ge0}c_i(z-1)^i$ and $\lambda=(1+z)/2$
as in EXPANSION (3). All operations below are at fixed
Taylor orders. By [MARKS §§3–4](MARKS.md) the coefficients
of $F_s(z)/\lambda^s$ converge in integral norm to those
of V. Passing to the limit in the outermost bit recursion
there gives
$$
   \lambda V(z)(y)=V(z)(2y)+\tfrac z3 V(z)((2y-1)/3),\qquad
                           \int V(z)=1 .
$$
On the unit circle define
$$
  F(t,z)=\sum_{x\in\mathbb Z}V(z)(x-t),\qquad
  H(t,z)=\sum_{x\ {\rm odd}}V(z)(x-2t),\qquad
  Lg(t)=\tfrac13\sum_{l=0}^2g((t+l)/3).
$$
Their respective means are 1 and $1/2$ for F and H.
Then with $\Theta(t,z)=\sum_{s\ge0} z^s L^s(F-1)(t,z)$
we have
$$
     \boxed{H(t,z)-\tfrac12=\Theta(2t,z)-\lambda\Theta(t,z).}     \tag{4}
$$
Indeed summing the density equation gives
$H(t,z)=F(2t,z)-\lambda F(t,z)+zL H(t,z)$,
as in [MISMATCH §1](MISMATCH.md). Center both sides,
use that L commutes with doubling and iterate. The
remainder from $(zL)^s(H-1/2)$ tends to zero at each
Taylor order by the estimates below.

Here are details of convergence and regularity, writing
$\Theta_i$ for the i-th Taylor coefficient. It has mean
zero and belongs to $L^4$, with
$$
   \|\Theta_i(\cdot+h)-\Theta_i\|_2
         \ll_{i,A}(1+k)^{-A}\qquad(|h|\le2^{-k})                  \tag{5}
$$
for every A. To see this, first truncate the defining
series of $c_i$ in MARKS at increment index $l\le R$.
The truncated function is bounded in absolute value
by $O_i((1+R)^{i+2}) f$ since
$\sum_q|a_{l,q}|\le2f$. The absolute periodization
of the omitted tail has fourth norm $O_{i,A}((1+R)^{-A})$.
For each l use MARKS (4) in integral norm and the bounded
periodization of f in supremum norm, interpolating before
summing with the polynomial Taylor factors. This works
for both periodizations, and also for $H_j^w$ in OCTAVES §1
uniformly in j by the same bounds there.

For $L^s(F-1)$ and $L^s(H-1/2)$, truncate at $R=s$,
centering each part separately. L is contractive on
$L^4$. On the truncated part use the translated mesh
estimate of [GRIDS (6)](GRIDS.md) at denominator $3^s$
and the variation bound there for the smoothed density.
Indeed the full or odd mesh has spacing $1/3^s$ or
$2/3^s$, and the error of a Riemann sum is bounded by
spacing times total variation. This gives every inverse
power of $1+s$ in fourth norm on each fixed coefficient.
Hence the series for $\Theta$ converges in the asserted
sense. Similarly translation by $|h|\le 2^{-k}$ changes
each coefficient of F by $O_{i,A}((1+k)^{-A})$ in
quadratic norm. Truncate at $R=k$ and use GRIDS (4)
in integral norm and the polynomial supremum bound.
Translation after $L^s$ uses a shift $h/3^s$ before
applying the operator. Combining this estimate with
decay in s by geometric mean allows summation even with
the polynomial factors from $z^s$, proving (5).

## 2. Cancellation of the weighted dates

Take m large, $R=\lfloor m^\eta\rfloor$, $0<\eta<1/2$,
and $l=m-R$. By the localization in EXPANSION §1,
up to $O_{i,A}(R^{-A})$ in band norm we need only
$$
     \sum_{j=l}^{m+R}\lambda^{m-j}H_j^w(V(z)).
$$
Here and below take the i-th Taylor coefficient and
restrict to $\mathcal H_m$ on the circle of length two.
Set $x_j=\lfloor2^ju\rfloor$ and
$Y_j(u)=w_{Q_j(x_j)}E_j(x_j)$. Replace $H_j^w(V(z))$
by $Y_l(u) H(2^{j-1}u,z)$. The total cost is at most
$$
         O_i(R^{D_i}m^{-1/4})+O_{i,A}(R^{-A})                     \tag{6}
$$
in quadratic norm, for some fixed $D_i$. Indeed truncate
each coefficient of V through index R as above. Its
pointwise envelope is polynomial in R times f. Thus
the replacement using $Y_j$ is bounded by a polynomial
times $d_j$ of MISMATCH (3), exactly as in OCTAVES §3,
since a fusion gives equality of the marks as well.
The quadratic norm of $d_j$ and that of $Y_{j+1}-Y_j$
are $O(m^{-1/4})$ there. The truncated H has polynomial
supremum bound. Sum over dates and the telescoping changes
of Y, including the Taylor factors from $\lambda^{m-j}$
which are polynomial in R. The removed tails at either
end of the replacement have the arbitrary savings of §1.

By (4) the resulting expression is exactly
$$
  Y_l(u)\left(
       \tfrac12\sum_{j=l}^{m+R}\lambda^{m-j}
       +\lambda^{-R}\Theta(2^{m+R}u,z)
       -\lambda^{R+1}\Theta(2^{l-1}u,z)\right).
$$
It has band norm $O_{i,A}(R^{-A})$. For the constant and
lower endpoint, translate by $2^{-m-1}$, whose difference
multiplier has modulus bounded below on this octave.
The fourth norm of the translated difference of $Y_l$
is $O(2^{-R/4})$ by its step size. Use Hölder with the
fourth norm of the coefficient of $\Theta$, and (5)
for the change in that coefficient. For the upper
endpoint each product $Y_l(u)\Theta_a(2^{m+R}u)$ has
mean zero on every dyadic cell of length $2^{-m-R}$,
since $Y_l$ is constant there. Pair with a test
trigonometric polynomial on the band, subtracting its
average on each cell. By Poincaré on the cells and the
quadratic derivative bound $O(2^m)$ times the test norm,
the pairing costs $O_a(2^{-R})$ times the test norm.
This bounds the band norm by duality. All powers of R
from $\lambda$ are absorbed. Choosing $\eta$ small
in (6) proves (1).

## 3. The sum over the spectrum

It suffices to work with a small fixed $\eta>0$ and
lose $O(\eta)$ in the exponents. For effective times
$t=n-m\le n^\eta$, the actual mass is $O(n^{-1/2+\eta/2})$
by GLOBAL §1 with $D=\lceil n^\eta\rceil$,
$X=2^{2D}$, since $|h|\ge2^{n-t}$ here. The model
mass is $O_\eta(n^{-1/2+3\eta})$ by (1) with
$\epsilon=\eta$ and $\sum_d\pi_t(d)^2\ll(1+t)^{-1/2}$.
These bound both errors in (2) in this range.

For larger t take J fixed so large in EXPANSION (2)
that the remainder is $O_\eta(n^{-4})$ on each of the
$O(n^2)$ nonempty bands $(m,d)$. It has negligible
total cost by Cauchy–Schwarz and Parseval. For each m
the quadratic norm over c and d of term i is bounded by
$$
        O_{\eta,i}\big((1+m)^{-1/4+\eta}
                                  (1+t)^{-i/2-1/4}\big)
$$
by (1), uniformly even though $w_r=b_{d+r}$ varies with d.
Use $\sum_d|\nabla^i\pi_t(d)|^2\ll_i(1+t)^{-i-1/2}$
by the maximum and sum norm bounds in MARKS §3.
For the squared approximation error sum the squares of
these bounds for $1\le i\le J$, with a fixed factor J.
For the absolute discrepancy of masses also allow
cross products with term zero by Cauchy–Schwarz at
each m. Both costs are bounded by a constant times
$$
     \sum_{m=0}^n (1+m)^{-1/2+2\eta}(1+n-m)^{-1}
                 \ll_\eta n^{-1/2+2\eta}\log(2+n).
$$
This proves (2).

For the grade-retaining law take $b_q=e^{i\theta q}$.
Apply the same proof in the quadratic norm also over
uniform $\theta$. Parseval in $\theta$ gives precisely
the joint quadratic norm over grades and frequencies,
so the cross products are estimated **after** extracting
the grade coefficients. The series in EXPANSION (3)
are linear in the weights, with uniformly convergent
finite truncations at each fixed order. Thus the
argument applies also to the Taylor terms. The cost
of including model indices outside the centered range
is $O_\epsilon(n^{-1/2+\epsilon})$ as in NORMAL §1.
This proves the asserted sampling errors.

Finally use NORMAL §2 with the improved total mass
error. Convolution with $u_j=4^{-j}\binom{2j}j$
now costs
$$
       O_\epsilon\left(\sum_{j=0}^M
        (1+j)^{-1/2}(1+M-j)^{-1/2+\epsilon}\right)
                       =O_\epsilon((1+M)^\epsilon).
$$
This proves (3) and the consequence by subtraction.
