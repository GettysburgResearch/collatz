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
upper bound on the orbit. [Section 3](#3-exact-returns-at-five-times-the-value)
forces exact fivefold returns if (1) is weakened to a fifteenfold
bound and $m_n=o(n^2)$.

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

## 3. Exact returns at five times the value

There is a second restriction if the constant in the local upper
bound is weakened. Fix $\eta>0$ and suppose eventually
$$
                   x_{t+h}<15x_t+2\qquad (1\le h\le\eta t).      \tag{6}
$$
For all sufficiently large n, for **every** positive p satisfying
$$
 \begin{split}
      &p+2\le\eta n,\\
      &\delta_p^{(5)}:=\lceil p\gamma-\log_2 5\rceil+\log_2 5-p\gamma
                                 < \frac{p}{64 m_n},
 \end{split}                                                       \tag{7}
$$
there is $t\ge n$ with
$$
       x_{t+1+p}=5x_{t+1},\qquad
       x_{t+p}\in\{(5x_t+1)/2,\ 10x_t+3\}.                       \tag{8}
$$

In particular, if $m_n=o(n^2)$, every sufficiently large p with
$\delta_p^{(5)}<3/p$ has such a return with $t/p\to\infty$.
There are infinitely many such p. More quantitatively, take any
sufficiently large continued fraction denominator Q of $\gamma$ and
$n=\lceil(2Q+2)/\eta\rceil$. Under (6), **at least**
$$
                     Q\min(1,Q/(64m_n))-4                         \tag{9}
$$
different distances in $[Q,2Q)$ have (8) for some $t\ge n$.
The values $x_{t+1}$ from these distances are all different.
For example if $c i^\alpha\le x_i\le C i^\alpha$ eventually, with
$1<\alpha<2$ and $0<c\le C<15c$, this requires
$\gg_{c,C,\alpha} Q^{2-\alpha}$ different exact fivefold returns.
This counts many exact integer relations on a single orbit.
An individual fivefold return is possible even on a converging
orbit, for example $31\mapsto155$ after nine odd steps.

**Proof of (8).** The threshold $\delta_p^{(5)}$ is positive
by unique factorization. At a date $j\ge n$ with $x_j=m_n$,
the p states starting there are below $15m_n+2$. Hence
$$
 E_j(p)>p\log_2(1+1/(45m_n+6))>p/(64m_n).
$$
For instance $\ln(1+u)\ge u/(1+u)$ proves the final bound.
Under (7) let t be the last date with $E_t(p)>\delta_p^{(5)}$.
At the next date we have only a weak inequality. Write $X=x_t$,
$Y=x_{t+p}$ and $k=\lceil p\gamma-\log_2 5\rceil-
\sum_{i=t}^{t+p-1}a_i$. As in §1,
$$
        Y>5\cdot 2^k X,\qquad 3Y+1\le 5\cdot2^k(3X+1).
$$
The possibilities are as follows.

* $k\le-2$ is impossible since
  $0<3(2^{-k} Y-5X)\le5-2^{-k}\le1$.
* $k=-1$ forces $2Y-5X=1$ and equality in the second comparison.
  Thus $3Y+1=5(3X+1)/2$, proving (8) after removing all factors
  of two. In particular $X\equiv1\pmod4$. At sufficiently late
  dates X and Y are ternary units, forcing $X\equiv2\pmod3$.
* $k=0$ would give $0<3(Y-5X)\le4$, impossible by oddness.
* $k=1$ forces $Y=10X+1$ or $10X+3$. The former gives
  $x_{t+p+1}=15X+2$, contrary to (6). For the latter
  $3Y+1=10(3X+1)$, so again $x_{t+p+1}=5x_{t+1}$.
* $k\ge2$ contradicts (6) directly.

**Count.** For a convergent $a/Q$ the Q points
$\{\log_2 5-p\gamma\}$, $Q\le p<2Q$, are within $1/Q$ on the
circle of a rotated grid of spacing $1/Q$. Indeed keep $Q\gamma$
fixed and replace $(p-Q)\gamma$ by $(p-Q)a/Q$. Braces here mean
fractional part, which equals $\delta_p^{(5)}$ on the indicated
argument. An open interval of length $L\le1$ thus contains at
least $QL-4$ of them, by shrinking each end by $1/Q$. Take
$L=\min(1,Q/(64m_n))$ to get (9) from (7). Two different p
cannot have the same $x_{t+1}$ in (8), since its fivefold
multiple occurs at a unique date. In the polynomial example choose
$\eta>0$ so that $C(1+\eta)^\alpha<15c$. Then (6) holds and
$m_n\le Cn^\alpha\ll Q^\alpha$.

Finally the same grid argument on $1\le p\le Q$, replacing
$p\gamma$ by $pa/Q$, gives a point in $(0,3/Q)$ for all sufficiently
large Q. Indeed one grid point is in $(1/Q,2/Q)$ since $\log_2 5$
is irrational. Hence $0<\delta_p^{(5)}<3/p$ infinitely often,
since no fixed p works as Q goes to infinity. If $m_n=o(n^2)$,
take $n=\lceil Kp\rceil$ with any fixed $K>2/\eta$.
Then (7) holds for all sufficiently large such p. The chosen last
crossing depends only on p, giving $t/p\to\infty$ as claimed.

**Localization and a residue.** Suppose $c i^\alpha\le x_i\le C i^\alpha$
eventually, with $1<\alpha<2$ and $0<c\le C<16c$. There are fixed
positive integers $K<L$ such that for every sufficiently large
convergent denominator Q, $\gg Q^{2-\alpha}$ distances $Q\le p<2Q$
give **distinct** $t\in[KQ,LQ]$ satisfying
$$
        x_{t+p}=8x_t+1,\qquad x_{t+p+2}=9x_t+2,\qquad
                         x_t\equiv11\pmod{12}.
$$
Indeed choose $K$ with $C(1+3/K)^\alpha<16c$, put
$D=1/(16C(K+3)^\alpha)$ and choose $L$ with $2/(cL^\alpha)<D$.
The grid argument gives at least $D Q^{2-\alpha}-4$ distances with
$D Q^{1-\alpha}<\delta_p<2D Q^{1-\alpha}$. Since
$1/(4x)<\log_2(1+1/(3x))<1/x$ for $x\ge1$, we have
$E_{KQ}(p)>2D Q^{1-\alpha}$ and $E_i(p)<D Q^{1-\alpha}$ for
every $i\ge LQ$. Thus §1 gives a last crossing in the stated range,
with $k=3$ by the envelope. Distinct p give distinct t by simplicity.
Both $X=x_t$ and $8X+1$ are ternary units, forcing $X\equiv2\pmod3$.
If $X\equiv1\pmod4$, then $x_{t+1}\le(3X+1)/4$ and
$x_{t+p+3}=(27X+7)/2$. Their ratio is at least $18-o(1)$,
contradicting the same envelope. Finally **if $C<15c$**, take K
with $C(1+3/K)^\alpha<15c$. Using $\delta_p^{(5)}$ in place of
$\delta_p$ in this argument localizes the same count of (8)
to $t\in[KQ,LQ]$ by the weak comparison above.

## 4. Relation to earlier arguments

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
