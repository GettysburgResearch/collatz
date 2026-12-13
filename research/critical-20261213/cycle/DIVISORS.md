# A bound for common divisors and fixed prime factors on one path

**Proposed, ineffective.** Write $g=\log_2(3/2)$ and fix a finite
set of primes $S\supseteq\{2,3\}$. Let $[n]_S$ be the part of a
positive integer n supported on S. On a primitive positive cycle
of odd period $p\to\infty$, take **any** fixed number r of distinct
odd states $x_{i_1},\ldots,x_{i_r}$. Write $G$ for the part of
their greatest common divisor outside S. Let $A=\max_i a_i$
be the largest valuation of the cycle. Then
$$
    \sum_{j=1}^r\log_2[x_{i_j}]_S+\max(A,r\log_2 G)\le gp+o(p).          \tag{1}
$$
There is no separation condition on the dates. In particular,

* any r states have greatest common divisor at most
  $2^{gp/r+o(p)}$, allowing arbitrary prime factors in this divisor,
* for each $\epsilon>0$, the sum of $\log_2[x_i]_S$ over **all**
  states with $[x_i]_S\ge2^{\epsilon p}$ is at most $gp-A+o(p)$.

For the second assertion first use (1) with a fixed $r>g/\epsilon$
to see that there are fewer than r such states, then apply (1)
to their actual number. Related estimates for a much larger but
moving prime set on a different height scale appear in
[PRIME_POOLS](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/delayed-parity-20261212/cycles/PRIME_POOLS.md).

## Path version

Let $L\to\infty$ and take $O(L)$ steps on a positive odd path
$2^{a_t}x_{t+1}=3x_t+1$, with distinct departures and
$H_t=\log_2 x_t=O(L)$. Take any r dates $i_1<\cdots<i_r$ with
$x_{i_j}$ prime to 3. Put
$$
 D(a,b)=H_a-\min_{a\le t\le b}H_t.
$$
Then
$$
 \sum_{j=1}^r\log_2[x_{i_j}]_S+r\log_2 G
 \le H_{i_r}+\sum_{j<r}D(i_j,i_{j+1})+o(L)
 \le H_{i_1}+g(i_r-i_1)+o(L).                                    \tag{2}
$$
Indeed, the second inequality uses
$H_b-\min_{a\le t\le b}H_t\le g(b-a)+O(\log L)$ by summing
$H_{t+1}-H_t=g-(a_t-1)+\log_2(1+1/(3x_t))$ and using distinctness.
On a cycle start at the minimum, with log height $o(p)$ by
[CLOCK](CLOCK.md) or the elementary logarithm bound cited in
[DRAWDOWN](DRAWDOWN.md). The same growth bound proves the $r\log_2 G$
part of (1).

For example, on **every** interval of $O(\log s)$ distinct odd
states all lying in $[s,s^{1+o(1)}]$, each r states have greatest
common divisor at most $s^{1/r+o(1)}$ as $s\to\infty$. The
product of $[x_i]_S$ over all dates with $[x_i]_S\ge s^\epsilon$
is at most $s^{1+o(1)}$ for fixed $\epsilon>0$. Indeed take
$L=\log_2 s$, so every decline in (2) costs $o(L)$, and again
first bound the number of qualifying dates. Here the labels
are assumed prime to 3 as in (2).

On any one escaping orbit there are only $O_{S,\epsilon,x_0}(\log N)$
dates $1\le i\le N$ with $[x_i]_S\ge2^{\epsilon i}$.
Apply (2) on each dyadic range $L\le i\le2L$, noting that
$H_i\le H_0+gi+O(\log i)$, and take $r>2g/\epsilon$.
This conclusion permits arbitrarily large exceptional dates.

## Proof of (2)

Use $V_t=2^{a_0+\cdots+a_{t-1}}3^{-t}$ and $Y_t=V_t x_t$.
All rational heights are $2^{O(L)}$ by the growth identity above.
For any $a<b$,
$$
 0< Y_b-Y_a
 =Y_a\left(\prod_{a\le t<b}(1+1/(3x_t))-1\right)
 \le V_a2^{D(a,b)+o(L)} .
$$
The product is polynomially bounded by distinctness, and its
difference from one is at most the product times the sum of the
reciprocal terms.

Assume the first inequality fails by $\epsilon L$ on a sequence.
Pass to subsequences fixing all limits $v_q(x_{i_j})/L$ for
$q\in S$, and $L^{-1}\log_2 G$. By diagonal selection decide
every fixed rational linear relation among the selected $Y_i$
as eventually true or eventually false. Work modulo eventual
equality.

A key observation is that in any fixed nonzero relation the first
two participating dates $a<b$ have $\sum_{a\le t<b}a_t=O(1)$.
Indeed the 2-orders of the $Y_i$ are strictly increasing, so if
this difference exceeded a fixed bound depending on the coefficients,
the first term would have uniquely least 2-order. Consequently
$\gcd(x_a,x_b)=O(1)$ since it divides the positive translation
numerator in the affine recurrence from a to b, which then has
bounded length and bounded exponents.

In particular, if $\log_2 G$ has positive limiting ratio to L,
all r selected rows are independent. And for each $q\in S$
outside two and three, the rows with $v_q(x_i)/L$ having positive
limit are independent **as a group for that q**.

Take any rational basis among the selected rows, at dates
$t_1<\cdots<t_s$. Use $Y_{t_j}/G$ as coordinates, clearing
denominators by a common power of three, of net cost one in the
product over infinity and S. At 2 and 3 use coordinate forms.
At infinity replace every row except the last by the next row
minus that row. The total log cost at these three places is at most
$$
 H_{t_s}+\sum_{j<s}D(t_j,t_{j+1})-s\log_2 G+o(L),
$$
since the factors $V_{t_j}$ cancel. Omitting dates from the list
cannot increase the height expression since $D(a,c)\le D(a,b)+D(b,c)$
for $a<b<c$ and $H_a\le D(a,b)+H_b$. Also
$s\log_2 G=r\log_2 G+o(L)$ by the independence observation.

For each remaining $q\in S$ extend its independent group above to
a basis among the selected rows. Use that basis at q as fixed
rational forms, still dividing all rows by G. The log cost there
is $-\sum_j v_q(x_{i_j})\log_2 q+o(L)$, as $G,V_i$ are units at q.
These changes of basis need not agree across primes.

The resulting product is $2^{-\Omega(L)}$ by the assumed failure.
All coordinates are integers of size $2^{O(L)}$ after clearing,
so the rational Subspace Theorem gives a recurring fixed rational
relation, impossible by the choice of basis and diagonal selection.
For dimension one the product formula already suffices. This
proves (2).

## Saving the largest valuation

Start the cycle at its minimum and let $t\in[1,p]$ satisfy
$a_{t-1}=A$. If the successor $x_t$ is the minimum, represent
that state at $p$ instead of 0. Include date $t$ in the list
if not already present and repeat the argument without dividing
by any common divisor. Choose a rational basis among the selected
rows containing $Y_t$. This is possible since it is nonzero.
At infinity keep this row. Replace all other rows by differences
from their respective neighbors **toward** date t.

For neighboring basis dates $a<b\le t$, the estimate for
$Y_b-Y_a$ can omit the endpoint b from the defining minimum of
$D(a,b)$, since only the departures enter the product. Hence
$$
 \log_2((Y_b-Y_a)/V_a)
       \le\sum_{a\le i<b-1}(a_i-1)+o(p).
$$
For $t\le a<b$, forward iteration of the affine maps gives
$$
 (Y_b-Y_a)/V_b=x_b-(V_a/V_b)x_a\le p(3/2)^{b-a}.
$$
Consequently the total log cost at infinity, two and three is at most
$$
 H_t+\sum_{0\le i<t-1}(a_i-1)+g(p-t)+o(p)
                        = gp-A+o(p)
$$
by the growth identity from the minimum. At the remaining primes
all the original savings still apply. This proves the A part of
(1) by the same Subspace Theorem contradiction.
