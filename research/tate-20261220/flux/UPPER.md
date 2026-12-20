# Cutting the other end of the first moment

**PROPOSED written theorem.** Use the gap law, $X_n,\beta_n,P_n$,
$Z_{n,r}$ and $M$ of [Zeros](ZEROS.md). This combines
[Scales (2)](SCALES.md) with the exact weight transport. It does
not use the logarithmic form bound for cycles. All logarithms
here are to base two.

There exists $c>0$ such that with
$$
           D_r=r^{c\log\log r},\qquad H_r=(9/4)^r/D_r
$$
we have, for all sufficiently large $r$,
$$
   \boxed{\displaystyle
      \sup_{n\ge0}\sum_y\beta_n(y)Z_{n,r}(y)
                \mathbf1_{Z_{n,r}(y)\ge H_r}\ \le\ D_r^{-1}.}    \tag{1}
$$
The point of this bound is the saving of **every fixed power**
of $r$ at the top. It still leaves an exponential range.

## 1. Uniformly many extra halvings

For every sufficiently large $r$ and every $1\le x\le 2^{\sqrt r}$,
the first $r$ shortcut inputs contain at least
$c_1\log r\log\log r$ even values, with an absolute $c_1>0$.

To see this set $u=\lfloor r^{3/4}\rfloor$. If the states through
$u$ are distinct, use dyadic intervals $[h,2h)$ for
$r^{2/3}\le h\le u/2$. Their initial states are at most $2^{3h/4}$
for all large $r$, by $T^h x+1\le(3/2)^h(x+1)$. The proof of
Scales §4 with shift one gives at least a constant times
$\log r\log\log r$ switches. Each even bit accounts for at most
two. If a repetition occurs by $u$, a cycle of period at most $u$
is running throughout $[u,r)$. Each complete lap has an even
departure, so this case gives at least $\lfloor(r-u)/u\rfloor$.

For odd $x$ the first $r$ odd returns include at least those
first $r$ shortcuts. If $a_r(x)$ is their total clock, then
$a_r-r$ counts all the even steps. Consequently, for this range
of launches,
$$
     (3^r2^{-a_r(x)})^2
           \le (9/4)^r\,2^{-2c_1\log r\log\log r}.                 \tag{2}
$$
Choose $c>0$ small enough that the final factor is at most
$D_r^{-6}$.

## 2. Passing to the conditional probability

Take $B=\lfloor D_r^2\rfloor$, eventually below $2^{\sqrt r}$.
For each odd launch $x\le B$ going to $y$ after $n+r$ odd
steps, the intermediate start $v=\Phi^r x$ contributes to
$P_n(y)$. Exactly,
$$
              m_{n+r}(x)=(3^r2^{-a_r(x)})^2 m_n(v).
$$
Thus by (2) these small starts together contribute at most
$B(9/4)^r D_r^{-6}P_n(y)$, even if all use the same intermediate
start. On the support of $\beta_n$, $P_n(y)=\beta_n(y)$ and
$P_{n+r}(y)=\beta_n(y) Z_{n,r}(y)$. If $Z_{n,r}(y)\ge H_r$,
the small starts account for at most $D_r^{-3}$ of this mass.
The remainder summed over all $y$ is at most
$\sum_{x>B}x^{-2}\le1/B$. This proves (1).

## 3. What is left after both estimates

Fix $0<b<3/\log(1+\sqrt3)$ and take $n\ge 2R$.
Uniformly as $R\to\infty$, [Uniform (1)](UNIFORM.md), (1) above
and Zeros (2) give
$$
  \frac1R\sum_{R<r\le2R}\sum_y\beta_n(y)Z_{n,r}(y)
        \mathbf1_{\{R^b< Z_{n,r}(y)<H_r\}}=M+o(1).
$$
For the lower cutoff we used the freedom to take any $R$ distinct
lags. We have bounded the two omitted portions unconditionally.
The intervening contribution is not known to vanish.
