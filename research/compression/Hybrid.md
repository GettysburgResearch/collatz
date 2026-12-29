# Using both primes for uniform interval compression

**Explore · PROPOSED, written proof for review.** Logs are binary.
Write $T(2u)=u,\ T(2u+1)=3u+2$ and $J_j(x)$ for the number
of odd inputs before date $j$. Here are our bounds, for any
$m$ consecutive nonnegative integers, $k=\lceil\log m\rceil$.
The implicit constants and onset are ineffective.

* At all times $t\ge10^6 k$ the number of distinct labelled images
  $(T^t x,J_t(x))$ from the interval is $O(m^{.936})$.
* A single orbit has $O(m^{.936})$ distinct states in the interval.
  In particular the sum of $x^{-s}$ over distinct states $x\ge Y$
  is $O_s(Y^{.936-s})$ for fixed $s>.936$, $Y\ge1$.
* The number of positive starts in the interval failing to drop
  strictly below half their own value by $\lfloor1.9 k\rfloor$
  is $O(m^{.936})$. This conclusion extends to the sparse
  [progressions](Strides.md) with the same hypotheses there.

[PR 229, Free][free] already gave $.939$ on intervals at a
quadratic clock and a shorter deadline for halving. Its
[Barrier][barrier] contains the more precise source bound
$.93898$. The preliminary [binary argument](Compression.md)
on the present branch gives $.94$ with a linear clock.
We use the entropy replacement method of that argument, inspired
by [Plasma AI L14335][pl]. The changes are to adapt the residue
prime to the sign of the local slope and allow **runs** of
activated blocks. With both changes we can charge the actual
local bias of the word without a linear penalty for the total
amount of local expansion. None of these estimates rules out
an exceptional trajectory.

## 1. Begin with a large family

Use the notation
$$
 \gamma=\log 3,\quad \alpha=1/\gamma,\quad
 \theta=H_2(\alpha),\quad \mu=\log(\alpha/(1-\alpha)),\quad
 \epsilon=10^{-5}.
$$
We prove that fewer than $2^{.936k}$ starts, for all sufficiently
large $k$, satisfy
$$
                 \gamma J_j-j\ge-\epsilon k
                     \qquad (0\le j\le\lfloor1.9k\rfloor).       \tag{1}
$$
Suppose this fails along a sequence. Include the [stride](Strides.md)
case $x=u+D z$, $0\le z<m$, $D$ odd of polynomial size supported
on a fixed finite set of primes, allowing $D=1$.

Fix integers $B,b$ and divide the first $k$ letters into
$B$ equal parts, each with $b$ equal blocks up to rounding.
We can assume the normalized cumulative excess curves
$$
           (\gamma J_{\lfloor kt\rfloor}-\lfloor kt\rfloor)/k,
                   \qquad 0\le t\le1,
$$
converge uniformly to a single Lipschitz curve $F$, for all
retained words, and fix the odd totals and maximum suffix
excesses in each block, keeping $2^{.936k-o(k)}$ starts.
Indeed first record the odd counts on a grid of $\lceil\sqrt k\rceil$
dates spaced evenly across the first $k$ letters. This has
$2^{o(k)}$ possibilities. Restrict to a largest class.
Interpolate the profile of one representative and take a
uniformly convergent subsequence by equicontinuity. The other
profiles differ by $O(k^{-1/2})$. Now impose the block records
for any fixed $B,b$ at polynomial cost, retaining this same $F$.
All inequality limits below can be taken with $k$ first,
then $B\to\infty$ with $b$ fixed, then $b\to\infty$.

For the uniform word $W$ on the retained starts, $H(W)\ge
.936 k-o(k)$ since parity words determine launch residues
modulo $2^k$ and $D$ is odd. Put
$\delta=\theta-.936<.014$, $V=F(1)$.
The mean fraction of ones is $\alpha+V/\gamma+o(1)$, and
$V\ge-\epsilon$. The cross entropy against independent bits of
bias $\alpha$ gives $\mu V/\gamma\le\delta$. In particular
$V+\epsilon<.03$, so every suffix of the first $k$ dates has
excess at most $.03k$ for large $k$ by (1).

## 2. Select the residue prime locally

On a part with interval $I$ write $v=B\int_I F'(t)\,dt$ and
$p=(1+v)/\gamma$. Thus $-1\le v\le\gamma-1$ and the mean of
$v$ over the parts is $V$. The uniform-word entropy bound gives
$$
   \delta\ \ge\ \mu V/\gamma+\langle d(v)\rangle,\qquad
       d(v)=D_2({\rm Bern}(p)\Vert{\rm Bern}(\alpha))
                                      \ge1.14v^2 .               \tag{2}
$$
Here $\langle\cdot\rangle$ is the average over the $B$ parts.
Indeed sum the log-count bounds at the given totals on the
parts, then take $k\to\infty$. The inequality for $d$ follows
from the second derivative, $2/(\gamma^2\ln 2)>1.14$.

Use this table with half-open ranges, taking the endpoint on
the right in the final positive range if desired. It gives
the probability $\lambda$ of activating an available block,
the maximum number $m_0$ of consecutive activations and the
stationary marginal $r$ or a lower bound for it. All outside
ranges are skipped with $r=0$.

| $v$ | prime | $\lambda$ | $m_0$ | $r$ |
|---|---|---:|---:|---:|
| $[-.22,-.13)$ | 2 | .9 | 3 | $\ge .70$ |
| $[-.13,-.05)$ | 2 | .9 | 6 | $\ge .80$ |
| $[-.05,0)$ | 2 | $6/7$ | 16 | $\ge .80$ |
| $[0,.0324)$ | 2 | .8 | unrestricted | .8 |
| $[.0324,.05)$ | 3 | .3 | unrestricted | .3 |
| $[.05,.075)$ | 3 | $2/7$ | unrestricted | $2/7$ |

For fixed $b$ skip also any part on which
$\int_I |F'-v|>\zeta/(Bb)$ with $\zeta=b^{-2}$.
Set $r=0$ on these additional skips too. Their fraction tends to zero as $B\to\infty$ because the
piecewise averages converge in $L^1$ to $F'$.
On every other part each block of length $\ell$ has odd count
$q$ and maximum suffix excess $P$ satisfying
$$
 \gamma q=(1+v+O(\zeta))\ell+o(k),\qquad
 P=(v_++O(\zeta))\ell+o(k),\qquad v_+=\max(v,0).
$$
Indeed every subinterval deviation from the straight line is
at most the indicated integral in normalized units.

Use independent stationary schedules in separate parts.
After $m_0$ consecutive activations the next block must
be inactive, resetting the run length to zero. Otherwise
activate with probability $\lambda$. For the finite caps the
stationary weights for run lengths $0,\ldots,m_0$ are
proportional to $1,\lambda,\ldots,\lambda^{m_0}$, giving
$r=(\lambda-\lambda^{m_0+1})/(1-\lambda^{m_0+1})$.
Generate in order from right to left, forcing the very last
block generated in each part inactive. This changes the total
active length by at most $k/b+o(k)$. The schedule is independent
of the true word.

## 3. The available length of the second observation

Let
$$
          A=\langle r(1+v_+)\rangle,\qquad
          P_2=\langle r v_+\mathbf1_{\rm binary}\rangle.
$$
We have $.04<A<.87$ for large $B$ at fixed $b$. For the upper
bound check each row. If $A\le.04$, at most $.14$ of the parts
are eligible since every active row has $r\ge2/7$.
The function $1.14v^2+.16v$ is at least $.0184$ outside
the table, and everywhere at least $-.0057$. The irregular
fraction vanishes, so (2) implies
$$
  \delta\ge .86\cdot.0184-.14\cdot.0057
                 -(\mu/\gamma-.16)\epsilon-o_B(1)>.014,
$$
a contradiction. The same calculation works if all skip
decisions are based on the limiting profile at the stated
partition.

Choose $t=\lceil(A+\rho) k\rceil$ with $\rho=b^{-1/2}$
and $b$ large, so $t<.9k$. Write
$$
 N(W)=\sum_{i<k} W_i2^i3^{J_k-J_{i+1}},\qquad
 f(N)=\big[[2^{-k}(N+3^{J_k}u)]_{3^{J_k}D}\big]_{2^t}.
$$
Brackets denote least nonnegative residues. The two estimates
proved in [Runs](Runs.md) give
$$
 \frac1k H(f(N(W)))\ \ge\
      A-P_2-2\big(\delta-\mu V/\gamma-\langle d(v)\rangle\big)
                   -o(1)                                        \tag{3}
$$
in the stated order of limits, meaning an error tending to
zero with $k$, then $B$, then $b$.
The opposite bound is the same as [Compression §3](Compression.md)
with the progression quotient in [Strides](Strides.md):
$$
       \frac1k H(f(N(W)))\ \le\
          \theta(A+\rho)+\mu(V+\epsilon)/\gamma+o_k(1).           \tag{4}
$$
Indeed the next $t$ parities determine $T^k x$ modulo $2^t$.
Its quotient on division by $3^{J_k}D$ has only $O(k+1)$
possible integer parts by the affine formula. Those parities
have at least $\alpha t-k(V+\epsilon+o_k(1))/\gamma$ ones by
(1), so cross entropy against bias $\alpha$ gives (4).

In (3) the binary alphabet costs its excess when lifted past the
binary length. The ternary rows incur no corresponding limiting
cost.

## 4. Numerical separation

Combining the estimates with that binary charge gives
$$
  \delta\ge \left\langle 1.14v^2+.16v+
     \tfrac r2\big(.05(1+v_+)-v_+\mathbf1_{\rm binary}\big)
                    \right\rangle
     +(\mu/(2\gamma)-.16)V-\mu\epsilon/(2\gamma)-o(1).
$$
The averaged function is $\ge .01406$ on all regular parts.
On the first three ranges minimize the quadratic using
$r\ge.70,.80,.80$ respectively. On the fourth the minimum
is at $v=.0324$ and exceeds $.014068$. On the last two use
the left endpoints. Outside the table the quadratic alone
suffices. The irregular parts contribute a vanishing error.
Since $V\ge-\epsilon$ and $\mu/(2\gamma)>.16$ this contradicts
$\delta<.014$. The [rational checks](hybrid.py) include these
margins. The proof concerns the large family in (1), with no
iteration of an unconditioned random-bit assumption.

## 5. Consequences

[Compression §5](Compression.md) now applies verbatim with
$.936$ in place of $.94$ and $1.9$ in place of $8/5$.
Indeed the first failure of (1) puts the state below
$2^{-\epsilon k}x+1.9k$. At fixed failure time and odd count
all such endpoints from an interval of width $2^k$ occupy
a translated interval of size at most
$2^{(1-\epsilon/2)k}$ for large $k$. The remaining time from
$10^6 k$ is enough to recurse since $10^6\epsilon/2>1.9$.
The first-failure halving estimate also works without recursion
for sparse progressions.

[free]: https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/FREE.md
[barrier]: https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/BARRIER.md
[pl]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L14335_binary_followers_from_correlated_digits/_proof.md
