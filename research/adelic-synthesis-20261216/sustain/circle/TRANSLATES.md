# Three prime directions on a translated shortcut cycle

**PROPOSED. Collatz remains OPEN.** Positivity and binary divisibility
give a partial three-direction upgrade of the [pair theorem](../../CYCLE.md).
There is also a counterexample to the stronger upgrade for rational
cycles, even imposing the dynamics at every date. Both use the shortcut
clock. See [the single cube obstruction](../../CYCLE_THREE_CLOCK.md) for
what can fail when only one eight-point relation is tested.

## 1. Primitive modes for squarefree periods with three primes

Let $x_t$ be a primitive positive integer cycle of length $M$, with
$u_t=x_t\bmod 2$ and
$$
                   2x_{t+1}=3^{u_t}x_t+u_t.
$$
Take three distinct prime divisors $p,q,r$ of $M$ and write
$G=\langle M/p,M/q,M/r\rangle$ in $\mathbb Z/M$. Use coordinates
$i,j,k$ modulo $p,q,r$ on any coset of $G$.

**Claim.** If no nonzero Fourier mode of $x$ has order divisible by
all three full prime powers, the parity table on every coset has the
following restrictions.

* For three odd primes it is a sum modulo two of functions of the
  individual coordinates, at least one of them constant.
* For $p=2$ the two $i$-slices are identical or complementary.

In particular **every positive primitive integer cycle of period
$M=pqr$ has a mode of order $M$**. By rational conjugacy this gives
all $\varphi(M)$ primitive frequencies. Together with the pair theorem,
the full-order conclusion holds for any squarefree period with at most
three prime factors.

To prove the claim, put $z_t=2x_t+1$ and
$d_t=u_t z_t=2x_{t+1}-x_t$. The missing modes hypothesis gives zero
alternating sum for each of $z,d,z-d$ on **every** box with two
distinct choices in each coordinate. Indeed each mode is invariant
in at least one direction, hence killed by the product of any three
coordinate differences. These statements apply also to the constant
mode. All $z$ are positive, odd and pairwise distinct.

On an eight-point box the number of ones is even by reduction of the
$d$ identity modulo two. It cannot be two. Their two nonzero $d$ values
would have to sum to zero or coincide. Applying the same argument to
$z-d$ rules out six. Thus the number is $0,4$ or $8$.

Fix two choices in each of two coordinates. For each value $k$ of a
third coordinate of size at least three, let $c_k$ count ones in its
four-point slice. Then $c_k+c_l=0\bmod 4$ whenever $k\ne l$. Using three
distinct values gives $2c_k=0\bmod 4$. Every such two-dimensional face
has even parity. If all three axes are odd, every pair of coordinate
differences of $u$ over $\mathbb F_2$ therefore vanishes. By telescoping
from a base point,
$$
                      u(i,j,k)=f(i)+g(j)+h(k)\pmod 2.
$$
If all three functions vary, choose two values with distinct bits on
each axis. The ones are precisely one sign class in that alternating
sum, contradicting positivity of $d$ there. If $p=2$, the faces
involving $i$ still have even parity, so $u(0,j,k)+u(1,j,k)$ modulo two
is independent of $j,k$. This proves the claim.

For $M=pqr$ there is only one coset. An inactive coordinate gives a
nontrivial period of the parity word. Two states with the same infinite
future bits have difference divisible by every $2^n$, by iterating the
affine rule, and must coincide. The complementary case with $p=2$
would give exactly $M/2$ odd departures. But
$$
                  2^M=\prod_{u_t=1}(3+1/x_t)\le 4^{\sum u_t}.
$$
Equality forces every odd state to be 1, impossible on a primitive cycle
of this length. The strict inequality is the only step that uses the
lower bound 1 on all heights.

## 2. A family with exact translated cancellations at odd denominator

Fix three distinct odd primes $p,q,r$ and put $L=pqr$, $M=8L$. Take
$f_d(s)=\mathbf 1_{d\mid s}$ for $d=p,q,r$. Prescribe bits in each
block $s\bmod L$ by
$$
  (u_{8s},\ldots,u_{8s+7})
    =(f_p(s),1-f_p(s),f_q(s),1-f_q(s),
      f_r(s),1-f_r(s),1,1).
$$
Each block has five ones. Composing the affine branches gives
$$
  256x_{8(s+1)}=243x_{8s}+P_s,\qquad
  P_s=81(2-f_p(s))+108(2-f_q(s))+144(2-f_r(s))+3\cdot64+128.
$$
Indeed the $j$th one, numbered from zero at offset $b_j$, contributes
$3^{4-j}2^{b_j}$. There is a unique cyclic solution with all coordinates
positive rationals of odd denominator. The denominator divides
$256^L-243^L$ at block starts, and rotating the full word gives the
same bound at every other date. At such denominators the affine
equation forces the prescribed parity modulo two, so this is a genuine
cycle of the rational shortcut map, including at the seam.

This word is primitive. For any $d=p,q,r$, a shift by $M/d$ changes
one of the $d$ bits somewhere. A shift by $M/2$ takes the constant phase
6 to a varying phase 2. Any smaller period dividing $M$ would make
one of these shifts a period. All the rational states are distinct by
determinism. They even exceed 1. For example $x_{8s}\ge\min P/13>50$
and no prefix loses more than a factor eight from the three zero bits.

At block starts $x_{8s}$ is a linear combination of shifts of $P_s$,
by the cyclic affine equation, hence a sum of three univariate functions
of $s\bmod p,q,r$. After each complete complementary pair the multiplier
is constant, so the same assertion holds. Between the two members of
a pair the multiplier and additive correction depend on only one
coordinate. Thus at **every phase** the height is a sum of terms
involving at most two coordinates, also after either of the last two
fixed bits. Consequently the triple mixed difference vanishes on all
translates, and no Fourier frequency has order divisible by $pqr$.

These solutions cannot be integer cycles. The block equation puts
every block start in $[\min P/13,\max P/13]$, of length
$(81+108+144)/13<26$. There are at least $3\cdot5\cdot7=105$ distinct
starts. This example passes the complete translated tests, real
positivity, and binary integrality. It also passes 3-adic integrality
because $256^L-243^L$ is prime to three. A proof for general periods
needs additional information distinguishing ordinary integers from
such rational points. In particular, moving the inactive axis from
coset to coset is a real obstruction to the argument of §1.

Run `python3 -B check_translates.py` here for exact finite checks.
