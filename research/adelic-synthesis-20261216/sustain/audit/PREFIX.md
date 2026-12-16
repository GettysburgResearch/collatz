# A short initial cube controls the precision of fits with errors

**PROPOSED.** The elementary comparison in [Budget](../../BUDGET.md)
gives a short proof of the fixed-launch invariant in [Fixed §1](FIXED.md).
Using [Grid](GRID.md) instead gives a quantitative bound even when the
rank grows. Neither argument constructs a fit from non-descent.

## 1. Restriction to an initial cube

Use the positive ordinary shortcut orbit
$$
  x_0=X,\qquad 2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod 2.
$$
On the side-$n$ cube $A(i,j,k)=x_{i+j+k}$, with indices starting at
zero, select a finite nonempty set of prime powers, one $p^{a_p}$
per prime. At each prime allow a fit of slice rank at most $r\ge1$
with failed fraction $\epsilon_p$, in any model of
[Budget §1](../../BUDGET.md). This permits rational slices with
successful differences in $p^{a_p}\mathbb Z_{(p)}$, slices over
$\mathbb Z/p^{a_p}$, and at depth one slices over any field of
characteristic $p$. The fits and failed cells may vary independently.
Put
$$
 W=\sum_p a_p\log p,\qquad
 \epsilon=W^{-1}\sum_p a_p(\log p)\epsilon_p .
$$
Logs are natural unless a base is indicated. On an initial cube
of side $1\le k\le n$ the same fits restrict to rank at most $r$,
with unchanged precision and weighted error $\epsilon(k)$ satisfying
$$
 \epsilon(k)\le (n/k)^3\epsilon,\qquad
 H_k=\log\max_{0\le t<3k}x_t\le\log X+3k\log2.                 \tag{1}
$$
The first estimate counts all failed cells against the smaller volume.
The second uses $x_{t+1}\le2x_t$. The orbit supplies the extra dates
in $H_k$ even when the cube ends at date $3k-3$.

## 2. The fixed-launch invariant

Fix $X$. Call $r$ admissible if on an unbounded sequence of sides
$n\to\infty$ the above fits exist with $W\ge\eta(3n-3)$ for some
fixed $\eta>0$ and $\epsilon\to0$. As in [Fixed](FIXED.md), let
$d(X)$ be the least admissible rank, or infinity if none exists.

Suppose first that the orbit escapes every fixed bound. Its states
are all distinct. If a fixed $r$ were admissible, choose
$0<\delta<1$ with $36\delta\log2<3\eta$ and set $k=\lfloor\delta n\rfloor$.
By (1), $\epsilon(k)\to0$. Eventually $k\ge C r^2$,
$\log_2 X\le k/16$ and $\epsilon(k)\le c r^{-6}$ for the constants
of [Budget (1)](../../BUDGET.md). Its periodic alternative is
impossible, so [Budget (2)](../../BUDGET.md) gives
$$
 \eta(3n-3)\le W\le12\big(\log X+3k\log2+\tfrac12\log(2r+1)\big).
$$
Divide by $n$ and pass to the limit to contradict the choice of
$\delta$. In fact, for fixed $r$ and any $\epsilon\to0$ on this
escape, taking arbitrarily small fixed $\delta$ gives $W=o(n)$.

The other possibility is eventual entry into a primitive cycle $y$
of length $M$, since infinitely many visits to a bounded set force
a repeated state. Extend $y$ periodically with the phase of this tail.
Its rational shift dimension $d$ is the number of nonzero Fourier
coefficients, by diagonalization of cyclic shift over $\mathbb C$
and equality of rational and complex ranks. Expressing the shifts
of $y$ in a rational basis gives a rank-at-most-$d$ slice fit along
one leg. Only the finitely many initial dates can fail, costing
$o(1)$ at any precision.

Conversely, for an admissible $r<d$ choose three independent uniform
integer offsets in $[n/8,n/4]$ and use consecutive lists of length
$M$ from these offsets. All dates are in the tail for large $n$.
At any one of the $M^3$ positions, translation of the offsets is
injective, so its expected failed weight divided by $W$ is
$O(\epsilon)$. Some box therefore has every cell successful at primes
of total weight at least $(1-O_M(\epsilon))W$. Its first $M$ sum
rows against the $M$ third coordinates are the cyclic shifts of $y$.
A nonzero integer minor of order $r+1$ has magnitude bounded in terms
of $y$. At each fully successful prime this minor vanishes modulo
$p^{a_p}$ by the sum-row factorization of [Budget §2](../../BUDGET.md).
Indeed for list length $M>r$, the products of the first two
annihilators have dimension at least $2M-1-r_1-r_2$ modulo $p$,
where $r_i$ counts slices singling out leg $i$. The same unit-minor
argument there leaves at most $r_1+r_2+r_3\le r$ coordinates.
The combined log divisibility tends to infinity, a contradiction.

This proves $d(X)=d$ for the periodic case and $d(X)=\infty$ on
escape. A positive cycle has a constant Fourier mode, and all
nonreal modes occur in conjugate pairs. Dimension at most two thus
forces period dividing two. There is no positive fixed point, and
the two-cycle has one odd step and one even step. Its odd phase
satisfies $x=(3x+1)/4$, giving $x=1$. Hence $d(X)=2$ exactly when
$X$ reaches 1. This proof of the fixed-launch assertion uses neither
the defect criterion nor a Subspace Theorem.

## 3. A bound with variable rank, height and error

Let $C,K\ge1$ be absolute constants sufficient for [Grid (1)](GRID.md).
For any $X,n,r$ in §1 define
$$
 L=\lceil(16r)^{1/3}\rceil,\qquad R=L^3,\qquad
 k=\left\lceil\max\left\{16\log_2 X,\ C R^2,\
               (4K)^{1/3}R n\epsilon^{1/3}\right\}\right\rceil .
$$
Assume $k\le n$, the first $3k$ states are distinct, and no actual
periodic tail of primitive period at most $2^R$ begins by $k/6+R$.
The last two assumptions hold on every escape. Then
$$
 \boxed{\quad W\le4\big(\log X+3k\log2+\tfrac12\log R\big)
          \ll \log X+r^2+nr\epsilon^{1/3}.\quad}                \tag{2}
$$
The implicit constant is absolute.

Indeed restrict to side $k$ and use width $R$ in Grid. At prime $p$
reuse its highest fit at each depth $1,\ldots,a_p$ by reduction,
keeping the same failed cells. A fit over a characteristic-$p$
field only occurs at depth one. Dropping the positive parts from
the left side in Grid gives
$$
 W\big(1-8r/R-KR^3\epsilon(k)\big)
       \le H_k+\tfrac12\log R .
$$
Here $16r\le R\le128r$ and by (1) $KR^3\epsilon(k)\le1/4$.
Thus the parenthesis is at least $1/4$, proving (2).

In particular, for any sequence of escaping launches with
$\log X=o(n)$ and $W\ge\eta(3n-3)$, $\eta>0$ fixed, one has
$$
 r\gg_\eta \min\{\sqrt n,\epsilon^{-1/3}\},                     \tag{3}
$$
omitting the second term at zero error. Otherwise along a
subsequence $r^2=o(n)$ and $r^3\epsilon=o(1)$, so $k=o(n)$ and
(2) gives $W=o(n)$. The same argument works on finite segments
whenever the distinctness and no-tail hypotheses above hold at the
chosen $k,R$. If $\log X$ is comparable to $n$, (2) can still allow
linear precision. A floor condition alone supplies no upper
construction of the fits in §1.
