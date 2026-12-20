# A critical moment for the probability of further zero trits

**PROPOSED written results.** Continue with the independent gaps,
positive odd lift $X_n$, and unnormalized finite measure
$\beta_n(y)=3^n\Pr(X_n=y)/y^2$ of [Trit](TRIT.md). Use zero off
that lift range. All limits here use ordinary integer addresses.
Put
$$
 Z_{n,r}(y)=3^r\Pr(X_{n+r}=y\mid X_n=y)\qquad (r\ge1).
$$
Set this to zero on a null conditioning event. It tests whether
the next $r$ ternary digits of $(X_{n+r}-1)/2$ after its first
$n$ digits are all zero. The factor $3^r$ is the normalization
for uniform trits. The actual trits are dependent.

## 1. Results

For **every** $0<p<1$,
$$
 \boxed{\displaystyle
        \lim_{r\to\infty}\ \sup_{n\ge0}
                \sum_y\beta_n(y)Z_{n,r}(y)^p=0 .}                  \tag{1}
$$
For the **first** moment, uniformly for $n\ge r$ as $r\to\infty$,
$$
        \sum_y\beta_n(y)Z_{n,r}(y)
                  = M+o(1),\qquad
        M=\sum_{x\ {\rm odd}\ge1}w(x)^2/x^2.                       \tag{2}
$$
Thus (1) at $p=1$ would rule out every escape. It is also necessary
for their absence, by the upper bound in §2.

There is more than fractional moment decay. Define
$\rho=\log_3 2$, $H=-\rho\log_2\rho-(1-\rho)\log_2(1-\rho)$,
and $p_0=H/(1+H)<1/2$. For every $p_0<p<1-p_0$ the limits exist
and
$$
 \boxed{\displaystyle
 \sum_{r\ge1} \lim_{n\to\infty}
                \sum_y\beta_n(y)Z_{n,r}(y)^p <\infty.}             \tag{3}
$$
In particular the square-root moments are summable. The order of
limits in (3) matters. A further consequence for any fixed
$b<1+1/H$ is
$$
 \lim_{R\to\infty}\limsup_{n\to\infty}
 \frac1R\sum_{r=1}^R\sum_y \beta_n(y)Z_{n,r}(y)
           \mathbf1_{\{Z_{n,r}(y)\le R^b\}}=0.                    \tag{4}
$$
The exponent $1+1/H$ is about 2.053. On average over the extra
length, even a cutoff growing slightly faster than its square
misses **all** of any surviving first moment.

We use the exact change of measure of Trit §2, elementary counting
and the bounded reciprocal sum there. The same odd merger index
appears in [PR 246, Increments §1](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md).
The summability below is for **squared** launch weights. We need
no signed cancellation theorem or positive density of a component.

## 2. Transport and uniformity

Write
$$
  P_n(y)=\sum_{x:\Phi^n x=y} w_n(x)^2/x^2,\qquad
  V_n(y)=\sum_{x:\Phi^n x=y} m(x),\qquad m(x)=w(x)^2/x^2
$$
with odd starts throughout. By (2) of Trit,
$\beta_n=P_n\mathbf1_{y<2\cdot3^n}$. The nested residues give
$$
  \beta_n(y)Z_{n,r}(y)=P_{n+r}(y)\mathbf1_{y<2\cdot3^n}.           \tag{5}
$$
This holds even when the conditioning event has zero mass.
Indeed a larger lift equal to this $y$ forces $X_n=y$.
In particular the left side of (2) is at most
$\sum_y P_{n+r}(y)\to M$. For a fixed start $x$ and $n\ge r$,
$\Phi^{n+r} x < (x+1)(3/2)^{2n}$ is eventually below $2\cdot3^n$.
Truncation in $x$ using $\sum x^{-2}<\infty$ proves (2).

For $0<p<1$ the expression in (1) equals the overlap
$$
             \sum_{y<2\cdot3^n}P_n(y)^{1-p}P_{n+r}(y)^p.           \tag{6}
$$
Uniformly in both dates, ignoring starts above $D$ in each factor
costs $O_p(D^{-p}+D^{p-1})$ by Hölder and
$|a^p-b^p|\le |a-b|^p$. Among the finitely many retained starts,
a second start going to a cycle has vanishing weight uniformly
as $r\to\infty$. A second escaping start cannot meet an eventually
periodic first one. Two escaping starts can have
$\Phi^n x=\Phi^{n+r} z$ for **at most one** lag $r$, allowing all
$n$. Two distinct lags would give a repetition after advancing to
a common first date. This proves (1).

## 3. The exact overlap at fixed lag

Group escaping odd starts by component $C$ and index $k$. Choose
one escaping odd representative $v_C$ in each component. Write
$k(x)=j-i$ when $\Phi^i x=\Phi^j v_C$. The same nonrepetition
argument gives uniqueness. Then $k(\Phi x)=k(x)+1$. Two members
of a component at the same index agree after equally many further
steps. Put
$$
              a_{C,k}=\sum_{x\in C,\ k(x)=k}m(x).
$$
For each fixed $r\ge1$ the limit of (6) is
$$
              D_p(r)=\sum_{C,k} a_{C,k}^{1-p}a_{C,k-r}^p.         \tag{7}
$$
Indeed $\|P_n-V_n\|_1\to0$ by dominated convergence. For fixed
$r$ the lift restrictions discard $o(1)$ in either factor.
For finitely many starts the coincident endpoints group exactly
by the displayed indices when $n$ is sufficiently large. The
same Hölder truncation works before and after grouping. This
proves (7) without a bound on meeting times.

## 4. A compression estimate

For every $d>H$ the number of occupied pairs $(C,k)$ among the
odd starts $x\le X$ is $O_d(X^d)$. It suffices to take $d<1$.
Choose $1/2<\theta<\rho$ with $h_2(\theta)<d$. For $X=2^t$,
use $t$ shortcut steps. At most $2^{t h_2(\theta)}$ starts
have $Q_t\ge\theta t$, by the parity bijection and the
binomial bound (or evaluate $(1+z)^t z^{-\theta t}$ at
$z=\theta/(1-\theta)$). For the others $T^t x\le2\cdot 3^{\theta t}$.
Indeed the main term is at most $3^{Q_t}$ and the additions
contribute at most $(3/2)^{Q_t}-1$, attained by putting the odd
steps last. Removing any trailing powers of two from $T^t x$
gives an odd endpoint whose index is $k(x)+Q_t$.

Let $N(t)$ count the pairs through $2^t$. The count and the
endpoint label specify the original label, so with
$\gamma=\theta\log_2 3<1$ we have
$$
         N(t)\le 2^{t h_2(\theta)}
                       +(t+1)N(\lceil\gamma t\rceil+1).
$$
Induction gives $N(t)\ll_d2^{dt}$ since for sufficiently large $t$
the second index is smaller and
$(t+1)2^{d(\lceil\gamma t\rceil+1-t)}<1/2$. Round up for general $X$.

Now take $p_0<s<1$, and choose $d>H$ so $d(1-s)<s$. On
$X\le x<2X$, total mass is $O(1/X)$ and there are $O_d(X^d)$
possible labels. The sum of the $s$ powers of their masses on
this shell is $O_d(X^{d(1-s)-s})$ by concavity. Geometric summation
and subadditivity give
$$
                         \sum_{C,k}a_{C,k}^{s}<\infty .           \tag{8}
$$
In (7) both $p$ and $1-p$ meet this requirement. Summing over
lags costs at most the product of the two sums in (8), proving (3).
For $0<b<1/p_0$, choose $p$ in the same range with $b(1-p)<1$.
Use $Z\mathbf1_{Z\le R^b}\le R^{b(1-p)} Z^p$ and (3) to prove
(4). The remaining $b$ follow by monotonicity.

## 5. The missing estimate

For any nonnegative $\psi$ bounded on compact intervals, with
$\psi(0)=0$ and $\psi(z)=o(z)$ at infinity, (1) proves uniform
decay of its integrals if $\psi(z)=O(z^p)$ near zero for some
$p>0$. Split at a large fixed level and use (5) for the tail.
In particular the first moment divided by *any* divergent
increasing factor at least one vanishes, when the division is
inside the integral and the factor is evaluated at $Z_{n,r}$.
The proof gives no uniform integrability at the first moment.
A hypothetical escape puts the surviving mass on events of
vanishing ordinary weight.
