# Alternation defects and signed rational shifts

**D9, PROPOSED written proof using Evertse–Ferretti.** The
[companion threshold](REWARD.md) gives a logarithmic lower bound on
the number of defects of alternation in an ordinary escaping clock.
We strengthen the bound by allowing signed shifts in the interval
argument of [Interruptions](../bridge/INTERRUPTIONS.md).
We use the cited theorem as an input. No formal verification is
claimed.

Let $2^{a_i}x_{i+1}=3x_i+1$ be a fixed positive odd escape.
For any fixed $M\ge1$, let $p_i$ be arbitrary rationals of reduced
numerator and denominator bounded in absolute value by M.
They may be chosen separately at each horizon. Then
$$
  \#\{0\le i<N: 2^{a_i}p_{i+1}\ne 3p_i-1\}
        \gg \log N\log\log N .                                  \tag{1}
$$
The positive implied constant is absolute. The threshold may
depend on the trajectory and M. The equality being tested is
precisely exact transport of $x_i+p_i$ by $3/2^{a_i}$.
This is a bounded-height statement, unlike the nonnegative-error
theorem of Interruptions.

## 1. Signed lists with a dominant first coordinate

Use binary logs in this section. The argument of Interruptions §1
applies to a signed list of integers
$$
   V_0=3^B y,\qquad V_i=2^{s_i}3^{t_i}w_i\quad(1\le i\le k),
   \qquad 2^n\mid\sum_{i=0}^k V_i ,
$$
where $y>0$, $w_i\ne0$, $0\le s_i\le n$ are nondecreasing and
$0\le t_i\le B$ are nonincreasing. Require
$$
 n\ge1,\quad k\le n,\quad 0\le B\le 2n,\quad
 \log_2 y+\sum_{i=1}^k\log_2|w_i|\le n/2,\quad
                      V_0>\sum_{i=1}^k|V_i|.
$$
For each integer $m\ge0$, the possible $\lfloor\log_2 n\rfloor$
from all these lists of $k\le m$ occupy at most $\exp(C(m+1))$
bins, for an absolute C.

Here are the details concerning the signs and the use of that
argument. Repeatedly remove any nonempty zero subsum. Dominance
keeps the first entry, and all inequalities and order conditions
persist. Now no vanishing subsum remains. In dimension one the
divisibility contradicts $\log_2 y\le n/2$. With $d\ge2$ entries
use the same coordinate forms, replacing the first at two by
the sum form. Before making the vector primitive the product
of absolute values over infinity, two and three is at most
$2^{-n}y\prod|w_i|\le2^{-n/2}$ by cancellation of the powers of
two and three. Division by the common gcd can only decrease
the product. For the primitive vector of maximum absolute entry H,
the product is at least $1/(dH)$ since the sum is nonzero.
Thus for $n\ge32$,
$$
                         2^{n/4}\le H\le2^{7n}.
$$

The normalized negative log exponents at each place lie in
$[0,2]$. After the root they have total variation at most 40,
using the bound
$n+B\log_2 3+2\sum\log_2|w_i|$ before division by $\log_2 H$.
Weak monotonicity suffices. Their sum is at least $d+1/14$.
Rounding down to multiples of $1/(256d)$ costs less than $3/256$
in total, and there are $\exp(O(d))$ lists, by the signed
difference count of Interruptions. Scale to sum $d+1/32$ and
negate. [Evertse–Ferretti, Corollary 1.3][E] gives a proper
exceptional space defined by vanishing subsums, the bound
$H<d^{32d}$, or $\exp(O(d))$ height intervals of the form
$[H_j,H_j^{64d\log(6d)})$ with natural log in the exponent.
The first alternative was excluded by deletion. Each interval
meets $O(1+\log(2d))$ allowed dyadic bins of n by the height
comparison. Summation over dimensions proves the stated bound.

## 2. Why the first coordinate dominates

Take $h_i=2^{A_i}/3^i$ and $J_r=\sum_{i\ge r} h_i$ as in
[Reward](REWARD.md). Write $D=\operatorname{lcm}(1,\ldots,\lfloor M\rfloor)$
and $y_i=D(x_i+p_i)$, positive for all sufficiently large i
uniformly in the shifts. On a window $[r,8r)$ with $r=8^j$ set
$n=A_{8r}-A_r$ and $B=7r$. Then
$$
  2^n y_{8r}=3^B y_r+
     \sum_{r\le i<8r}2^{A_i-A_r}3^{8r-i-1}
         D(1-3p_i+2^{a_i}p_{i+1}).
$$
Keep only the indices counted in (1). Split each retained
parenthesis into $D(1-3p_i)$ at exponent $A_i-A_r$ and
$Dp_{i+1}$ at exponent $A_{i+1}-A_r$, omitting any zero term.
This preserves the two weak orders. Even a very large clock step
therefore costs only two coefficients of size $O_M(1)$.

After division by $3^B y_r$, the sum of the absolute values of
the split terms is bounded by
$$
   \frac{D}{h_r y_r}
      \sum_{r\le i<8r}\left(\frac{h_i}{3}|1-3p_i|
                           +h_{i+1}|p_{i+1}|\right)
                 \ll_M J_r/(h_r x_r) = o(1).
$$
This is where the ordinary escaping trajectory matters.
It justifies dominance even when the retained shifts are
chosen after inspecting the whole window.

For all large r we have $7r\le n\le16r$ by
$2^{a_i}x_{i+1}\le4x_i$ and $\log_2 x_r\le r$.
Also $\log_2 y_r\le r$ eventually. With at most m defects
in the window and $r\ge C_M(m+1)$ there are at most $2m$
split entries and the log cost including the root is at most
$n/2$. The intervals $[7r,16r]$ for the distinct powers of eight
meet disjoint dyadic bins. Hence at most $\exp(C'(m+1))$
such windows can have at most m defects, with $C'$ absolute.

Among the $J\asymp\log N$ windows ending by N take
$m=\lfloor\log J/(2C')\rfloor$. The excluded small r cost
$O_{M,x}(1+\log(m+1))$ windows and the exceptional bins cost
$O(\sqrt J)$. The rest each contribute more than m, proving (1).

## 3. The companion consequence

For $i\ge1$ choose $p_i=7$ if $a_{i-1}=1$, $p_i=5$ if
$a_{i-1}=2$, and zero otherwise. Take $p_0=0$.
Then $1+2^{a_i}p_{i+1}$ is $15,21,1$ for $a_i=1,2,\ge3$
respectively. Hence except at date zero the failures in (1)
are exactly the adjacent pairs other than $(1,2),(2,1)$.
In the notation of [Reward §2](REWARD.md),
$g_n\gg\log n\log\log n$. With at least three companions the
largest of any three eventually stays at least three. Its
$B_n$ is at least $(g_n-O(1))/3$, so (1) of Reward gives
$$
                J_n L^n \ge n^{c\log\log n}
$$
for all sufficiently large n and some absolute $c>0$.
This is a lower bound on the rescaled tail. It does not by
itself give an upper bound on $x_n$ at every late date.
It still allows the exponential rate $\lambda=\log L$.

Run `python3 -B check_defects.py` for finite tests. They check the
splitting, the signed product inequality after zero-sum deletion
and the classification of alternating pairs. They do not test
the external interval theorem.

[E]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
