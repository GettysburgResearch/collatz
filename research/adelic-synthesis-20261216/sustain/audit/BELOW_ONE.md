# Rényi rates below order one

**PROPOSED corollary of the Shannon case of [Rényi (1)](RENYI.md).**
The rate at orders $0<v<1$ can be smaller than both the entropy
of the gaps at order v and the capacity of a trit. The change
occurs when the **Shannon entropy of the reweighted gaps** reaches
that capacity. The only input about the trit map is the Shannon
case for each of those gap laws.

## 1. Statement

Use base-two logs, $L=\log 3$, and independent positive integer
gaps $a_i$ of law p with $\sum_a p_a 2^{ca}<\infty$ for some
$c>0$. Write $A_j=\sum_{i=1}^j a_i$ and let $\mu_n$ be the law of
$$
          \sum_{j=1}^n 3^{j-1}2^{-A_j}\pmod{3^n}.
$$
For $t>0$ put $Z(t)=\sum_a p_a^t$ and $q_t(a)=p_a^t/Z(t)$.
Write H for Shannon entropy in bits and
$H_v(P)=\log(\sum_x P(x)^v)/(1-v)$. For every $0<v<1$,
$$
 \boxed{\quad
 R(v):=\lim_{n\to\infty}\frac{H_v(\mu_n)}n
   =\min_{v\le t\le1}
       \frac{(1-v/t)L+(v/t)\log Z(t)}{1-v}.
 \quad}                                                       \tag{1}
$$
One may choose the minimizing t as follows.

* If $H(p)\ge L$, take $t=1$. The rate is L.
* If $H(q_v)\le L$, take $t=v$. The rate is $H_v(p)$.
* If $H(p)<L<H(q_v)$, take $t=t_*$ with $H(q_{t_*})=L$.
  The rate is strictly smaller than $\min(L,H_v(p))$.

The exponential moment makes each $q_t$ exponentially decaying.
In particular $p_a\le C2^{-ca}$, and powers of $|\log p_a|$
on the positive support can be absorbed in any smaller positive
power of $p_a$. This also justifies termwise differentiation on
compact intervals in $t>0$. With $f(t)=\log Z(t)$ we have
$H(q_t)=f(t)-tf'(t)$ and
$f''(t)=(\ln 2)\operatorname{Var}_{q_t}(\log p_a)\ge0$.
Thus $H(q_t)$ decreases weakly, strictly unless p is uniform
on its support. In the third case $t_*$ exists and is unique.
The derivative of the expression minimized in (1) is
$v(L-H(q_t))/((1-v)t^2)$, giving the stated strict comparison.

## 2. Upper and lower bounds

For $v\le t\le1$ concavity on the $3^n$ cells gives
$$
 \sum_z\mu_n(z)^v
    \le 3^{n(1-v/t)}\left(\sum_z\mu_n(z)^t\right)^{v/t}
    \le 3^{n(1-v/t)}Z(t)^{nv/t}.
$$
The second inequality expands the word probabilities in each
cell and uses $(x+y)^t\le x^t+y^t$ for nonnegative x and y.
Countable sums follow by monotone convergence. This proves the
upper bound for every t, already at finite n.

For a probability Q supported on the support of a finite law P,
nonnegativity of its relative entropy from the law proportional
to $P^v$ gives
$$
              H_v(P)\ge H(Q)-\frac{v}{1-v}D(Q\Vert P).
$$
Take $P=\mu_n$ and let Q be the trit law for independent gaps of
law $q_t$. Grouping the two word laws into the same trit cells
gives $D(Q\Vert P)\le nD(q_t\Vert p)$ by the log-sum inequality.
[Rényi (1)](RENYI.md) at order one for $q_t$ therefore gives
$$
 \liminf_n H_v(\mu_n)/n
       \ge \min(L,H(q_t))-\frac{v}{1-v}D(q_t\Vert p).          \tag{2}
$$
At $t=1$ and $H(p)\ge L$ this gives L. At $t=v$ and
$H(q_v)\le L$ it gives $H_v(p)$, by direct expansion.
In the remaining case $H(q_{t_*})=L$ and
$$
 D(q_{t_*}\Vert p)
       =\frac{(1-t_*)L-\log Z(t_*)}{t_*}.
$$
Substitution into (2) gives the right side of (1) at $t_*$.
In every case the lower bound meets one of the upper bounds.

## 3. The tilted Collatz law

Take $p_a=3/4^a$ as in [Mass](../dual/MASS.md). Now $q_t$ has
probabilities $(1-r)r^{a-1}$ with $r=4^{-t}$. At $v=1/2$,
$Z(v)=\sqrt3$ and $H_v(p)=L$, while $H(p)=8/3-L<L$ and
$H(q_v)=2>L$. Hence the third case applies. The critical value
$r_*=4^{-t_*}$ solves
$$
       -\log(1-r_*)-\frac{r_*}{1-r_*}\log r_*=L .
$$
The cross entropy of $q_{t_*}$ against p is $2/(1-r_*)-L$.
Consequently
$$
     R(1/2)=L-D(q_{t_*}\Vert p)=3L-\frac{2}{1-r_*},
     \qquad 1.47129<R(1/2)<1.47131 .
$$
For an integer check, at $r=a/b$ the left side of the critical
equation exceeds L exactly when
$b^b>3^{b-a}(b-a)^{b-a}a^a$. The function increases strictly
with r. Checking the two pairs $(43,110),(1944,4973)$ gives
$43/110<r_*<1944/4973$, hence $0.6775<t_*<0.6776$.
The displayed rate bounds follow using
$1054/665<L<7863/4961$, also checked by integer powers.

For this law [Powers §1](../dual/POWERS.md) gives the stronger
constant and projection conclusions in its range. Formula (1)
gives exponential rates only. It supplies no bound on a specified
moving positive integer and leaves the uniform integrability
question of [Mass §3](../dual/MASS.md) open.
