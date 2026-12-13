# Uniform control at every starting phase

**PROPOSED written theorem.** Use the shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$, also on signed integers
and rational numbers in $\mathbb Z[1/3]$, and
$E_n(x)=2(T^n x\bmod 2)-1$. For $k\ge1$ put
$$
 \mathcal A_{n,k}(u)=2^{-n}
       \sum_{1\le z\le 2^n u} E_n(z/3^k)\qquad(0\le u\le2),
$$
extended with period two. The two endpoint values agree by
the parity bijection modulo $2^{n+1}$. Fix $\epsilon>0$.
For $\epsilon n\le k\le(1/\gamma-\epsilon)n$, $\gamma=\log_2 3$,
uniformly in real a and $0<v\le1$,
$$
 \boxed{\displaystyle
    |\mathcal A_{n,k}(a+v)-\mathcal A_{n,k}(a)|
       \ll_\epsilon \frac{v\log(2/v)}{\sqrt n}+e^{-c_\epsilon n}.} \tag{1}
$$
In particular, the divisor projection in [SPLIT (2)](SPLIT.md)
for the unmarked sign has size $O_\epsilon((1+b)/\sqrt n)$
for $b=\log_2(2^n/(3^k X))\ge0$ on **every** translate of
an integer interval of length X when $b<\sqrt n$. Indeed the
rounding error $O((n+1)/X)$ there is then exponentially small.

Our inputs are [GRIDS](GRIDS.md) and [TAO (1)](../harmonic/TAO.md)
with their stated dependencies. The high-width argument follows
[PR 229, Balance §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/BALANCE.md).
Compare [PR 229, Conditioning](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Conditioning.md)
for smoothing a grade with an independent real tail. Here
the phase is arbitrary and the mesh may be very coarse.

## 1. A free block on every shifted mesh

Let $f_{s,q}$ be the density of the stationary real series
with the number of ones q in its first s outermost bits.
For $s\ge q\ge1$, $l=\lfloor q/2\rfloor$ and
$m=\lfloor l/2\rfloor$, we claim
$$
 \boxed{\displaystyle
 \frac1D\sum_{z\in\mathbb Z}
 \left| f_{s,q}((z-a)/D)
   -\sum_h\pi_m(q-h)f_{s-m,h}((z-a)/D)\right|
                     \ll_B(1+q)^{-B}}                            \tag{2}
$$
for all $D=3^d$, $d\ge0$, real a and every B. This differs
from GRIDS (2) in that there is no averaging in the translate
and an independent binomial block is kept instead of a Taylor
polynomial. We need the assigned point values in GRIDS (1).

Take q large. By [MARKS (4)](MARKS.md), iterating the
one-bit approximation m times gives
$$
       g_j=f_{l,j}-\sum_{h}\pi_m(j-h) f_{l-m,h},
           \qquad \sum_j\|g_j\|_1\ll_B q^{-B}.
$$
On a fine mesh $D'=3^{d'}$ with $d'\ge q/2$, this gives
$$
     \frac1{D'}\sum_{p\in\mathbb Z}
            \sum_j |g_j((p-v)/D')|\ll_B q^{-B}                   \tag{3}
$$
uniformly in real v. Indeed take the one-sided average $P_I$
of GRIDS at $I=\lfloor d'/2\rfloor$. Its grid sum costs at
most $1+2^I/D'$ times the integral norm. The cost of replacing
both density vectors by these averages is $O_B((d')^{-B})$
by GRIDS (6).

Expose the first $s-l$ bits in outermost-first order in both
laws of (2). For these words of grade i the remaining error
uses $g_{q-i}$. Only $q-l\le i\le q$ occurs. On the original
mesh each word contributes
$$
   3^{-i} g_{q-i}\left(
       \frac{2^{s-l}z-D B_w-2^{s-l}a}{3^{d+i}}\right).
$$
For fixed i the integers $2^{s-l}z-D B_w$ are distinct
over all pairs $(w,z)$. In fact the offsets $B_w$ at one
grade are distinct **modulo** $2^{s-l}$, by the parity
bijection applied at fixed grade or by reading and removing
the least bit of the offset successively. Also D is odd.
Thus the entire sum at i, after absolute values and the
original $1/D$ normalization, is bounded by the complete
shifted mesh sum (3). Summing over the at most $q+1$
choices of i proves (2) after increasing the exponent.
For bounded q use $f_{s,q}\le f$ and its inverse-square
envelope.

Two consequences are
$$
 \begin{split}
 \frac1D\sum_z f_{s,q}((z-a)/D)&\ll (1+q)^{-1/2},\\
 \left|\frac1D\sum_z(-1)^z f_{s,q}((z-a)/D)\right|
             &\ll_B (1+q)^{-1/2}(1+d)^{-B}.                     \tag{4}
 \end{split}
$$
For the first use (2), the maximum of $\pi_m$, and
$\sum_h f_{s-m,h}=f$. For the second when $d\le q$, use
the same maximum and the sum over h of the absolute
alternating sums for $f_{s-m,h}$. This sum is
$O_B((1+d)^{-B})$ by the proof of GRIDS (3), using its
(6) before averaging over the shift. The remainder in (2)
suffices after increasing the exponent. For $d>q$ use
that alternating bound directly with grade q at time s.
These estimates also hold at $q=0$ by the same direct
bounds. They require no control of exceptional pointwise
values of Taylor coefficients on arbitrary shifted grids.

## 2. Signed intervals of large width

For every real interval I of length $W\ge2^{3j/4}$,
$$
 \left|\sum_{x\in I\cap\mathbb Z,\ x\ {\rm odd}} E_j(x)\right|
                         \ll_B W(1+j)^{-B}.                      \tag{5}
$$
One may translate to positive inputs by a sufficiently
large multiple of $3\cdot2^{j+1}$. Adopt any fixed endpoint
convention, paying $O(1/W)$ in normalized error. Use the odd
first branch, dropping the shift and the prescribed trit
in its image. Next use fair splitting as in SPLIT §2.
While the current length is at least $2^{j/4}$, the error
for replacing a trit by the full interval mean is smaller
than every power of $1/j$. Apply TAO (1) if the remaining
number of steps is at least a quarter of the log base two
of the image length. Otherwise the period of the remaining
parity sign, coprime to three, gives the same conclusion by
complete periods. This also treats the odd first branch.
The probability under the fair walk of ever crossing below
$2^{j/4}$ by date j is exponentially small by maximal
Hoeffding as in SPLIT §3, since $3/4-\mu>1/4$. At that stop
the normalized mass is bounded. At a terminal leaf without
crossing, ordinary parity alternates, costing $O(2^{-j/4})$.
This proves (5).

## 3. Applying the two estimates to the primitive

Translating the source interval by an independent copy of
the real series as in [FILTER §1](FILTER.md) gives
$$
 \begin{split}
 &\mathcal A_{n,k}(a+v)-\mathcal A_{n,k}(a)\\
  &=\sum_{d=0}^k\int_a^{a+v}3^{-d}\!
       \sum_{z\in\mathbb Z} E_0(z)f_{n,k-d}((z-u)/3^d)\,du\\
  &\quad+\sum_{j=1}^{n-k}\int_a^{a+v}
       \sum_{x\in\mathbb Z,\ x\ {\rm odd}}
                E_j(x)f_{n-j,k}(x-2^ju)\,du+O_\epsilon(e^{-c_\epsilon n}).
 \end{split}                                                       \tag{6}
$$
Indeed the inverse word calculation is unchanged on signed
integers, and the shift in the initial numerator is $3^k R$.
Its cost in this normalization is
$O(2^{-n}+\mathbb E\min(v,3^k2^{-n}R))$, exponentially small
by the square-root moment under the upper bound on k.

The first sum in (6) is $O_\epsilon(v/\sqrt n)$ by (4),
splitting at $d=k/2$. In the second sum each date is
$O_\epsilon(v/\sqrt n)$ by (4) at $D=1$, so retain this
bound up to $j=4\log_2(1/v)$. At every later date,
substitution $y=x-2^j u$ leaves the odd sum over an interval
of length $2^j v\ge2^{3j/4}$. Use (5) and
$\int f_{n-j,k}=\pi_{n-j}(k)\ll_\epsilon n^{-1/2}$.
Summing proves (1).
