# A sharp effective growth bound for a sparsely forced carry

**PROPOSED.** The effective radical bound is conditional on [Joint cancellation](PLACES.md) and
thus on the OpenAI effective Vojta preprint. All logs are binary.
The version with multiplicities and ineffective constants follows
from the classical Subspace Theorem as explained at the end of
[Joint cancellation](PLACES.md).
The model is the local recurrence in
[PR 233, LOCAL §1](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/LOCAL.md).
We give an endpoint estimate with the full integral unforced exponent, a
computable error, no bound on intermediate sizes, and **no bound
at all on the powers of two in the forcing**.

Let $z_0,\ldots,z_L$ be nonzero signed integers, $L\ge1$, with
$$
  2 z_i=3 z_{i-1}+2 \sum_{j:t_j=i} c_j 2^{m_j},\qquad 1\le i\le L.
$$
There are at most K interventions in the whole window. The
$t_j\in[1,L]$ and $m_j\ge0$ are integers, and the $c_j$ are
nonzero signed integers. Repeated dates are allowed. Set
$$
 \lambda=\log 3,\quad
 P=1+L+\log|z_0|+\max_j\log|c_j|,\quad
 D=1+\sum_{p>3:\ \exists j,\ p\mid c_j}\log p+
                  (\log3)\max_j v_3(c_j),
$$
with empty maxima zero. For each rational $\eta>0$ there is a
computable $C=C(K,\eta)$ such that
$$
        \boxed{\displaystyle
          \log\!\left(\frac{|z_L|}{2^{v_2(z_L)}}\right)\ge\lambda L-\eta P-C D .}   \tag{1}
$$
In particular for $|z_0|\le2^{A L}$, fixed A, coefficients
of size $2^{o(L)}$ give $\log|z_L|\ge(\lambda-o(1))L$.
The same conclusion holds for coefficients of size $2^{O(L)}$
having $D=o(L)$. This bound is sharp. In the unforced case
$z_0=2^L$ gives $z_i=3^i2^{L-i}$, in particular $z_L=3^L$.
The coefficient $\log3$ exceeds the real growth rate $\log(3/2)$.
The extra bit per step comes from charging real and binary
cancellation jointly.

## 1. Separating binary exponents

Put $m_*=v_2(z_L)$ and $c_*=-2^{-m_*}z_L$. Suppose
$\log|c_*|<\lambda L$, as otherwise there is nothing
to prove. The endpoint equation is
$$
      3^L z_0-2^L z_L+\sum_j c_j2^{m_j+t_j}3^{L-t_j}=0 .            \tag{2}
$$
Treat the second term as an extra intervention marked $*$ at
date L, of exponent $m_*$ and odd coefficient $c_*$. Use binary
exponents 0 on the first term and $m_j$ on each intervention,
putting everything else in the integer coefficients.
These coefficients have log sizes at most $3P$. Sort the
exponents and split at each gap exceeding $B=4P+K+4$. Each group
has width at most $(K+1)B$. The sum below a cut has absolute value
less than two to the first exponent above the cut. By (2) it
is divisible by this power and must be zero. Thus each group
sums to zero.

Within each group partition into minimal nonempty zero lists.
Assign the initial term date 0. Associate to each list the
closed interval from its earliest date a to its last date b.
These intervals cover $[0,L]$. Indeed if an open step $(i,i+1)$
were uncovered, the sum of all terms through date i would be
zero since it is a union of complete lists. That sum is
$2^i3^{L-i}z_i\ne0$ by the recurrence. This is exactly where
nonvanishing of the intermediate values enters.

## 2. The cost of each interval

Use $S=\{\infty,2,3\}$. Fix a small rational $\rho>0$ and put
$$
                          E=\rho P+C_{K,\rho}D .
$$
Enlarge the computable constant to cover the finitely many list
sizes below. Within any list one can subtract its minimum binary
exponent from all the exponents by common scaling. After that
operation the total height is $O_K(P)$ by §1, with computable
constants. A list containing the initial term already has
minimum exponent zero.

**A list without the marked endpoint.** Suppose $a<b$. Omit
one earliest term. This removes the initial term if present.
After the scaling just described, the remaining terms are
integers with outside log radical at most D. They have no
vanishing subsum by minimality. Their sum has 3-order at
least $L-a$ by the omitted term. A latest term has 3-order
at most $L-b+\max_j v_3(c_j)$. Apply (2) of
[Joint cancellation](PLACES.md) at three with a sufficiently
small parameter depending on $K,\rho$. It follows that
$$
                             b-a\le E.                              \tag{3}
$$

**The list with the marked endpoint.** Remove that endpoint.
After common scaling the remaining sum F has odd part of
absolute value $|c_*|$. Its terms have no vanishing subsum.
Let x be one earliest remaining term, of date a, using the
initial term if present. All other terms have outside log
radical together at most D. By (1) of Joint cancellation,
dropping positive parts for a lower bound and using infinity
and two simultaneously,
$$
  \log |x|-\log|F|+v_2(F)-v_2(x)
               \le c_S(x)+E\le\log|x|-v_2(x)-(\log3)v_3(x)+E .
$$
For a singleton this is immediate from $F=x$. Since
$v_3(x)\ge L-a$, this gives
$$
                    (L-a)\lambda-\log|c_*|\le E.                   \tag{4}
$$

There are at most K lists other than the endpoint list, so
coverage and (3) give $a\le K E$ for the a of (4).
Thus $\lambda L-\log|c_*|\le(1+K\lambda)E$. Choose
$\rho=\eta/(2K+1)$ to prove (1). Using only a real absolute
value in (4) would miss the binary contribution.

Nonvanishing cannot simply be dropped. Start at 2, add $-3$
on date one and add 1 on date L with $L\ge2$. All intermediate
carries are zero and the endpoint is one, with bounded forcing.
