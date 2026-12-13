# A ninefold rise or a quadratic lower bound along a subsequence

**PROPOSED elementary theorem.** Write the positive odd orbit as
$2^{a_i}x_{i+1}=3x_i+1$ with $x_i$ odd and $a_i\ge1$. Assume
$x_i\to\infty$ and let $m_n=\min_{i\ge n}x_i$. Use binary logs,
$\gamma=\log_2 3$ and $\delta_p=\lceil p\gamma\rceil-p\gamma$
for positive integers p.

**Dichotomy.** If $\limsup m_n/n^2=0$, there are arbitrarily late
dates t with
$$
                 x_{t+h}\ge9x_t+2,\qquad h=o(t).
$$
Here $h=o(t)$ is along the sequence of witnesses. More precisely,
fix any $\eta>0$. Suppose all sufficiently late t satisfy
$$
                 x_{t+h}<9x_t+2\qquad (1\le h\le\eta t).         \tag{1}
$$
Then
$$
       \limsup_{n\to\infty}\frac{m_n}{n^2}
             \ \ge\ \frac{\eta^2}{27\ln 2}.                      \tag{2}
$$
For example no escaping orbit is eventually confined to
$c n^\alpha\le x_n\le C n^\alpha$ with $0<\alpha<2$ and
$0<c\le C<9c$. Take $\eta$ so small that
$C(1+\eta)^\alpha<9c$. The theorem imposes no global polynomial
upper bound on the orbit.

## 1. Exact pairs at prescribed distances

The following assertion about **every** escape uses no growth
hypothesis. For every positive p with
$\delta_p<\log_2(1+1/(3x_0))$, there is a date t with
$$
      x_{t+p}=2^k x_t+s,\quad k\ge3,\quad s\text{ a positive odd integer},
                      \quad 3s<2^k-1.                             \tag{3}
$$
If $k=3$ then $x_{t+p+2}=9x_t+2$. If $k\ge4$ then already
$x_{t+p}\ge16x_t+1$. These distances p include all sufficiently
large denominators of upper continued fraction convergents of
$\gamma$, and even a set of positive natural density by irrational
rotation. We may take t tending to infinity as $\delta_p\to0$.
There is some control on where the pair occurs in height. Put
$D=1/(3(2^{\delta_p}-1))$. Our choice satisfies
$$
       x_i>D\quad(i>t),\qquad x_t>(2D-1)/3,\qquad
       \min_{t\le i<t+p}x_i<\frac{1}{3(2^{\delta_p/p}-1)} .       \tag{4}
$$

To prove this, slide a fixed p-step window along the orbit. Define
$$
 E_j(p)=\sum_{i=j}^{j+p-1}\log_2(1+1/(3x_i)),\qquad
 k_j=\lceil p\gamma\rceil-\sum_{i=j}^{j+p-1}a_i .
$$
The identity
$$
                 2^{E_j(p)-\delta_p}
                       =\frac{x_{j+p}}{2^{k_j}x_j}
$$
shows that $E_j(p)$ never equals $\delta_p$. Equality would make
two distinct odd iterates differ by a power of two as a ratio,
forcing a repeated value. As $j\to\infty$ with p fixed, $E_j(p)\to0$.
Whenever **any** $E_j(p)>\delta_p$, take the last such date
$t\ge j$ and put $k=k_t$, $X=x_t$, $Y=x_{t+p}$. The two successive
strict comparisons give
$$
           Y>2^kX,\qquad 3Y+1<2^k(3X+1),
$$
because $k_{t+1}=k+a_t-a_{t+p}$. Thus
$0<3(Y-2^kX)<2^k-1$, forcing first $k>0$ and then $k\ge3$.
For $k=3$ the only option is $Y=8X+1$ and the next two odd steps
are $6X+1,9X+2$, using oddness of X. This proves (3).

The stated hypothesis on p ensures $E_0(p)>\delta_p$.
For each fixed j, $E_j(p)\ge\log_2(1+1/(3x_j))$, proving the
assertion on the date as $\delta_p\to0$. For every $i>t$ the
same bound and $E_i(p)<\delta_p$ imply $x_i>D$. Now
$2x_{t+1}\le3x_t+1$, and one summand of $E_t(p)$ exceeds
$\delta_p/p$, proving (4).

## 2. A lower bound for the entire tail

Assume (1). For all sufficiently large n, for **every** positive p
with $p+2\le\eta n$, we have
$$
                 9m_n+2> \frac{1}{3(2^{\delta_p/p}-1)} .          \tag{5}
$$
Indeed $E_j(p)<\delta_p$ for all $j\ge n$, since a last
downward crossing at $t\ge j$ would violate (1) at distance p
or $p+2$. Choose $j\ge n$ attaining $x_j=m_n$. The p states
from j are all below $9m_n+2$ by (1). Inserting this upper bound
in the sum for $E_j(p)$ proves (5).

There are arbitrarily large p with $\delta_p<1/p$ by the
upper convergents. Take $n=\lceil(p+2)/\eta\rceil$ and let p
tend to infinity to obtain (2). If $m_n=o(n^2)$, (1) must fail
arbitrarily late for each $\eta=1,1/2,1/3,\ldots$, giving the
claimed sequence of witnesses.

**Optional estimate at every large n.** Suppose
$|\gamma-u/v|\ge c v^{-\mu}$ for all integers u and $v\ge1$,
with $c>0$ and $\mu\ge2$. Then under (1)
$$
                      m_n\gg_{\eta,c,\mu} n^{1+1/(\mu-1)}.
$$
Bracket $\gamma$ by adjacent reduced Farey fractions $a/b<c'/d$
of order $Q=\lfloor\eta n\rfloor-2$, translated by one.
Their separation is $1/(bd)$ and $b+d>Q$. Writing
$r=\min(b,d)$ gives $c r^{-\mu}<1/(bd)<2/(Qr)$, so
$bd\gg Q^{1+1/(\mu-1)}$. Use $p=d$ in (5) with
$\delta_d/d\le c'/d-\gamma<1/(bd)$. For example the bound
$\mu(\log_2 3)\le3$ stated by
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
would give $m_n\ge n^{3/2-o(1)}$ under (1). This numerical
consequence is conditional on that unverified preprint. Neither
the dichotomy nor (3)–(5) uses an irrationality exponent.

## 3. Relation to earlier arguments

The order calculation is close to the folded rank comparison
for cycles below eightfold spread in
[PR 229, Rank rotation](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
and the span method of
[rStation 259](https://rstation.ai/problems/collatz/papers/259).
[PR 228, First crossing](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/escape/FIRST_CROSSING_GAP.md)
considers crossings of a fixed height on a specific initial
excursion. Here the comparison is between the two ends of a moving
window on one infinite path. The last reversal is forced by escape,
and its sole case at ratio below 16 forces a further rise two odd
steps later. Large or irregular rises, and paths satisfying (2), remain
possible under this argument. [Finite arithmetic controls](check_crossings.py)
test the local argument only.
