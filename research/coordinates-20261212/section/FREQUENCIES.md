# Exact cancellation on each multiplicative family of frequencies

**PROPOSED written theorem.** The deficit measuring escape in
[RATIONAL_FLUX](../backward/RATIONAL_FLUX.md) has a spectral
description as a difference between two orders of summation.
On every single family of frequencies with fixed numerator
after removing powers of 2 and 3, the sum vanishes **absolutely
convergently**. Even a rapidly increasing number of such families
can be discarded at the boundary. The full sum in the physical
order has a prescribed sign and detects every escape. This is
a pointwise question.

We use [Tao's primitive ternary Fourier estimate](https://arxiv.org/pdf/1909.03562)
only for decay on individual families. For the asserted pointwise
limit we use the strict-column assumption (S) and its consequences
in RATIONAL_FLUX, including the individual-depth convergence.
The spectral recursion itself needs neither input.

## 1. The coefficients

Use independent positive gaps $G_i$ with probability $2^{-g}$
at g. Write $B,Z$ for the simultaneous limits in the reals and
the trits of
$$
    \sum_{i=1}^\infty 3^{i-1}2^{-(G_1+\cdots+G_i)}.
$$
We have $B\ge 2^{-G_1}$, $\mathbb E\sqrt B<\infty$.
The joint law is stationary for the two maps $v/2,(3v+1)/2$
chosen equiprobably. Use $e(t)=\exp(2\pi i t)$, natural logs,
and the character notation of
[PRIME_AVERAGES](../backward/PRIME_AVERAGES.md). The index set
is $\frac12\mathbb Z[1/3]$. For each nonzero index t write
$$
      t=h\,2^{r-1}3^j,\quad h\in\mathbb Z,\ (h,6)=1,\quad
      r\ge0,\quad j\in\mathbb Z,\qquad
      \lambda(t)=e(\{t\}_3-t)=\begin{cases}-1&r=0,\\1&r>0.\end{cases}
$$
Here $\{\,\}_3$ takes the negative powers of three modulo one.
Define the potential coefficient and the loss coefficient by
$$
 \begin{split}
 u(t)&=\tfrac12\,\mathbb E\,e(\{tZ\}_3)
                    \int_B^\infty e(-tv)\frac{dv}{v},\\
 f_t&=\tfrac12\lambda(t)\,\mathbb E\,e(\{tZ\}_3)
                    \int_B^\infty\frac{e(-tv)}{v(3v+1)}\,dv.
 \end{split}                                                       \tag{1}
$$
In both lines the expectation covers the entire product,
including the random lower limit. The first integral converges
as an improper oscillatory integral. The second gives exactly
the nonconstant Fourier coefficient of the odd fold f in
[DENOMINATORS §4](../backward/DENOMINATORS.md), by disintegration
and translation by one. Its constant coefficient is
$\nu=\log2-\frac12\log3$.

Then
$$
  f_t=u(t/3)+\lambda(t)u(t)-2u(2t/3).                               \tag{2}
$$
In fact apply stationarity to $u(2t/3)$. Under the first branch
the real change of variables gives $u(t/3)$. Under the second
it gives the integrand $3/(3v+1)=1/v-1/(v(3v+1))$ with character
factor $e(\{t/3\}_3-t/3)=\lambda(t)$. Include both probabilities
of $1/2$ and rearrange.

For each fixed h, abbreviate the entries by $u_{r,j},f_{r,j}$.
We claim
$$
 \boxed{\qquad
  \sum_{j\in\mathbb Z}\sum_{r\ge0} f_{r,j}=0,\qquad
  \sum_{j\ge-d}\sum_{r\ge0} f_{r,j}
               =-\sum_{r\ge0} \lambda(h2^{r-1}3^{-d-1})u_{r,-d-1}.
 \qquad}                                                          \tag{3}
$$
Indeed a row sum in (2) is the difference of the two successive
row sums of $\lambda u$, since
$\sum_{r\ge0}(u_{r,j}-2u_{r+1,j})=u_{0,j}-\sum_{r>0}u_{r,j}$.
All these sums on a fixed h are absolute, as proved next.
In particular even on allowing both signs of h, every finite set
of complete families gives zero.

## 2. Absolute convergence within a family

Uniformly for all t, with $b=\max(0,-j)$,
$$
 \begin{split}
  |u(t)|&\ll (1+\log|t|)/|t| &&(|t|\ge1),\\
  |u(t)|&\ll_A (1+\log^+(1/|t|))(1+b)^{-A} &&(A>0).             \tag{4}
 \end{split}
$$
For the first estimate bound the integral by the minimum of
$C/(|t|B)$ and $C(1+\log^+(1/(|t|B)))$, using integration by
parts. Average using $B\ge2^{-G_1}$, splitting at
$G_1=\lfloor\log_2|t|\rfloor$. The second bound for bounded b
uses the same estimates.

For large b replace B in the integral by its first
$m=\lfloor b/2\rfloor$ terms $B_m$. The absolute difference
of the two integrals is at most
$$
 \log(B/B_m)\le 2\sqrt{(B-B_m)/B_m}.
$$
Its expectation is exponentially small in m because
$B_m\ge2^{-G_1}$ and
$B-B_m=3^m2^{-G_1-\cdots-G_m}B'$ for an independent copy $B'$,
with $\sqrt3\,\mathbb E 2^{-G_1/2}<1$. Given the prefix, the
remaining trit character is primitive of depth $b-m$. Its
expectation is $O_A((1+b)^{-A})$ by Tao's estimate for the
Syracuse random variable, since this residue depends on just
$b-m$ more gaps. The expected absolute integral with $B_m$
is $O(1+\log^+(1/|t|))$. This proves (4).

For $j=-b<0$ the r with $|t|\le 1$ number $O(1+b)$ and have
$1+\log^+(1/|t|)=O(1+b)$. For $|t|>1$ use the geometric mean
of the two estimates in (4), summing over the doubling
frequencies. Together with the direct geometric bound for
$j\ge0$, this proves absolute convergence. It also proves
$$
        \sum_{r\ge0}|u_{r,-b}|\ll_A (1+b)^{-A}
              \quad\text{uniformly in h}.                        \tag{5}
$$

## 3. The order that sees ordinary trajectories

Take fixed $q\ge1$ coprime to six. Let
$$
 C_d(q)=\lim_{M\to\infty}
   \sum_{\substack{k\in\mathbb Z,\ 0<|k|<M\\q\mid k}}
      (1-|k|/M) f_{k/(2\cdot3^d)} .
$$
The assertion about physical order is
$$
 \boxed{\qquad \lim_{d\to\infty} C_d(q)=-\Delta(q)/q.\qquad}       \tag{6}
$$
In particular at $q=1$ this is zero if and only if there is
no escaping positive integer, using the hypotheses stated above.
It does not test additional cycles. The negative of this limit
is nonnegative. In contrast, grouping first by each h divisible
by q gives zero by (3), regardless of the value of the deficit.

Here is justification of the traces. Retaining the frequencies
$k/(2\cdot3^d)$ is averaging over $3^d\mathbb Z_3$ in the trits,
leaving a circle of length $2\cdot3^d$ with the trit class
fixed in the quotient coordinates. Averaging also over the
q-element group of DENOMINATORS retains exactly the k divisible
by q. Indeed substitution of $[2/q,2/q]$ in the character
gives a primitive q-th root raised to the k-th power. At
the identity the resulting average equals
$$
 \frac1q \sum_{\substack{x=m/q>0\\m\ \mathrm{odd}}}
     \frac{K^{[d]}(x,x)}{x(3x+1)},\qquad
 K^{[d]}(v,z)=3^d\Pr(B<v,\ Z\equiv z\bmod3^d).                   \tag{7}
$$
To see the use of the circle trace directly, write each
sample of the odd fold as the sum along the odd translates in
the definition of f, replacing K by $K^{[d]}$. The latter
replacement is its average on the cylinder by disintegration.
The q different translations together list the positive odd
numerators once, since q is odd.

At fixed d the averaged fold is continuous near each sampled
point as a function of the real translation. No term crosses
zero there for small translations. The bound $K^{[d]}\le 3^d$
gives a uniformly convergent tail. B is atomless: if it has
any atom, there is one of maximal mass at a positive point y.
Stationarity under the two maps implies the same mass at $2y$,
and then at every $2^i y$, an impossibility. Thus the average
in (7) is exactly $\nu+C_d(q)$ by Fejér convergence.

At each fixed point in (7) lower semicontinuity as in
DENOMINATORS §1 gives
$\liminf K^{[d]}(x,x)\ge K(x,x)$. On the other hand
$K^{[d]}(x,x)\le K_d(x,x)$ since truncating the positive real
series after d gaps only decreases its value, without changing
the trit class. Fatou for the lower limit of (7) and
$D_d(q)\to D(q)$ from RATIONAL_FLUX for the upper limit give
(6), with $D(q)=q\nu-\Delta(q)$.

## 4. Where a nonzero term must be

For every fixed $A>0$ the same limit (6) holds when discarding
from $C_d(q)$ **all** k whose part prime to six has size at
most $(1+d)^A$. Indeed for each such nonzero signed h divisible
by q, the remaining k in that family have the form $h2^r3^l$,
$r,l\ge0$. First let M grow at fixed d. By absolute convergence
on the family their contribution is exactly the second sum in
(3). Bound it by (5) at $b=d+1$, taking the exponent above
$A+2$. The same reasoning allows arbitrary uniformly bounded
weights on the discarded families that are constant within each.

Thus the pointwise obstruction cannot be supplied by any
polynomial number of specified multiplicative families.
There is no uniform bound here for summing (5) over all h.
Interchanging the two summation procedures on the basis of
the individual cancellations would assume the missing step.
