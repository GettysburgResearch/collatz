# Simultaneous depth and run length

**PROPOSED written theorem.** This strengthens [Zeros](ZEROS.md), using
[Trit §2](TRIT.md) and elementary counting. There is no assumption
of convergence, no bound on a possible cycle length and no waiting
for the distributions at fixed lag to settle.

Keep the same $X_n,\beta_n,Z_{n,r},P_n,m_n(x),M$. In particular
$Z_{n,r}$ is $3^r$ times the conditional probability that the
positive odd lift will stay unchanged for $r$ more trits. Put
$$
          s_*=\frac{\log_2(1+\sqrt3)}3=0.4833281\ldots .
$$
Then for every $b<1/s_*=2.0689879\ldots$,
$$
 \boxed{\displaystyle
  \lim_{R\to\infty}\sup_{n\ge0}
  \frac1R\sum_{r=1}^R\sum_y \beta_n(y)
                 \min\{Z_{n,r}(y),R^b\}=0.}                       \tag{1}
$$
The same holds for **any** set of $R$ distinct positive lags in
place of $1,\ldots,R$, uniformly over such sets. Without the
cap, the average for $1,\ldots,R$ tends to $M$ uniformly for
$n\ge R$, by Zeros (2). Any escape would thus put its full
surviving first moment above the cap, already on the diagonal
$n=R$. The cap retains a contribution of $R^b$ even on the
exceptional set.

## 1. Two different sums from one short computation

For positive odd $y$, let $S_j(y)$ be the portion of $P_j(y)$
from odd starts with **all** of $x,\Phi x,\ldots,\Phi^j x$
distinct. This allows a first visit to a cycle. For each
$s_*<s<1$,
$$
   \boxed{\displaystyle
    \sup_n\sum_{y<2\cdot3^n}P_n(y)^s<\infty,\qquad
    \sup_y\sum_{j\ge0}S_j(y)^s<\infty.}                            \tag{2}
$$
Both sums include only odd positive endpoints. The first bound
uses the lift cutoff. The second uses the distinction of states
and needs no cutoff. It suffices to take $s\le2/3$ by the
uniform bound $P_j(y)\le\pi^2/8$.

Handle $x=1$ directly. In the shell $2^{t+1}\le x<2^{t+2}$
use $t$ shortcuts and fix $q=Q_t(x)$. Write $B=\binom tq$.
There are at most $2B$ launches by the parity bijection,
and at most $5\cdot3^q$ values of
$$
                     v=\operatorname{oddpart}(T^t x)=\Phi^q x .
$$
Indeed the linear part of $T^t x$ is below $4\cdot3^q$,
the additions contribute at most $(3/2)^q-1$, and the odd
part is unchanged by any pending halvings. These statements
also hold at $q=0$.

* For the first bound in (2), a contributing start has
  $\Phi^n x=y<2\cdot3^n$. If its total clock through $n$
  odd returns is $a$, then $2^a y\ge 3^n x$, so $2^a>x/2\ge2^t$.
  Hence $q\le n$ and $v$ determines $y=\Phi^{n-q}v$.
* For the second bound, first take $j\ge q$. For a fixed $v$,
  the condition $\Phi^{j-q}v=y$ along a distinct path allows
  at most **one** such $j$. Each launch contributes at most
  once in total. The part $j<q$ lies in $j<t$ and contributes
  $O((t+1)2^{-st})$ on the shell even if the entire shell
  mass is allowed afresh at each such date.

Thus for each $q$ in either main sum the total mass is at most
$2B\,2^{-2t}$ and the number of possible bins is at most
$\min(2B,5\cdot3^q)$. Concavity bounds the sum of the $s$ powers by
$$
   \ll 2^{-2st} B^s \min(B,3^q)^{1-s}
          \ \le\ 2^{-2st}B^{2/3}3^{q/3}.
$$
The last inequality uses $s\le2/3$. Summing this bound over $q$
costs at most
$$
     2^{-2st}(t+1)^{1/3}
       \left(\sum_q\binom tq\,(\sqrt3)^q\right)^{2/3}
      =(t+1)^{1/3}2^{-2(s-s_*)t}
$$
by Hölder. This is summable in $t$. Subadditivity for nonnegative
$s$ powers justifies summing the separate bounds. Retaining the
binomial **mass** as well as the number of possible endpoints
improves the exponent from the count alone.

## 2. Using the column bound on only one factor

Let $K>0$ and $s_*<s<1-s_*$. For every $n$,
$$
 \begin{split}
 \sum_{r\ge1}\sum_y\min(S_{n+r}(y),K\beta_n(y))
 &\le K^s\sum_y\beta_n(y)^s\sum_{j\ge0} S_j(y)^{1-s}\\
 &\le C_s K^s .                                                   \tag{3}
 \end{split}
$$
No simplicity restriction is made at the earlier date. On the
other side write $e_j=\sum_y(P_j(y)-S_j(y))$. Then $e_j\to0$:
an escaping start never contributes, and every eventually periodic
start has weight tending to zero. Use domination by $x^{-2}$.
The need to treat arbitrarily late first repetitions is why we
give no rate for this term.

Let $D$ be any set of $R$ distinct positive integers. By Zeros (5)
and $\min(u+v,w)\le\min(u,w)+v$, the average capped at $K$ is at
most
$$
                C_s K^s/R+\frac1R\sum_{r\in D}e_{n+r}.             \tag{4}
$$
The latter tends to zero uniformly in $n,D$: at most a fixed
finite number of indices can exceed any given positive error.
Take $K=R^b$ with $bs<1$ for (1).

For $s_*<p<1-s_*$ the same proof without the cap yields
$\sum_r\lim_{n\to\infty}\sum_y\beta_n(y)Z_{n,r}(y)^p<\infty$.
Apply (2) with exponents $1-p,p$ to the simple portion. The
repeated portion tends to zero at each fixed lag by Hölder, so
pass to the limit first in finite sums and use Zeros (7).

## 3. Exact remaining term

For $n\ge R$ and $b<1/s_*$ we now have uniformly
$$
 \frac1R\sum_{r=1}^R\sum_y\beta_n(y)
                       (Z_{n,r}(y)-R^b)_+ = M+o(1).
$$
In fact, if there is escape, the sum of the untruncated first
moments of the simple portions over $1\le r\le n$ grows as $nM$
by (2) of Zeros and $e_j\to0$. Dropping $\beta_n^s$ in (3) loses the summability over
endpoints. In particular (4) does not justify removal of the cap.
