# How soon must new parity words appear?

See [RETURNS](RETURNS.md) for stronger observation bounds
using the same language count at low dates.

**PROPOSED consequences.** Use the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$, and $\gamma=\log_2 3$.
Let $p_N(n)$ count distinct n-blocks in the first N departure
parities. We use [HEIGHT_COST (1)](HEIGHT_COST.md) with its
classical inputs. Put $c=\gamma(2\gamma-1)=3.439\ldots$,
where the displayed decimal is illustrative. The scale
thresholds remain ineffective.

## 1. Polynomial observation lengths

Suppose $x_0,\ldots,x_{N-1}$ are distinct, $N\ge n$ and
$x_0\le 2^{Bn}$ with B fixed. For fixed $D>0$ put
$$
       K=\left\lfloor
            \gamma\max(B,\gamma D)+\gamma(\gamma-1)D
                         \right\rfloor+1 .
$$
Then for all sufficiently large n,
$$
                    p_N(n)\le Dn
          \quad\Longrightarrow\quad N\le (Dn)^K+K n .             \tag{1}
$$
Indeed in the indicated event all states through date $N-n$
are below $2^{K n}$ by HEIGHT_COST. Each full Kn-block is
specified by its K consecutive n-blocks. But equal Kn-blocks
would imply equal input states modulo $2^{K n}$ by the affine
formula, hence equal states by the size bound. There are
$N-Kn+1$ full Kn-blocks if $N\ge Kn$. This proves (1).

In particular on **every** family of such simple paths with
$n\to\infty$ and $\log N/\log n\to\infty$,
$$
                             p_N(n)/n\to\infty .                  \tag{2}
$$
For a fixed escaping path the first
$\lceil n^{\log\log n}\rceil$ dates, for example, already give
this conclusion. No lower bound on its growth is needed.

When $\log_2 x_0=o(n)$ and $N\ge n^{r+\epsilon}$ for fixed
integer $r\ge1$ and $\epsilon>0$, we have
$$
                         \liminf p_N(n)/n\ \ge\ r/c.              \tag{3}
$$
Apply (1) with any $0<D<r/c$ and B small enough that $K\le r$.

For a family of primitive cycles of minimum s tending to
infinity, take a lap from a minimum with N the least shortcut
period. We have $N\gg s^\eta$ for some fixed $\eta>0$ by
the standard linear forms estimate in
[SHORT_PERIODS §1](../grid/SHORT_PERIODS.md) applied to
the odd states. Thus (2) applies simultaneously at any
sequence of lengths with $\log s=O(n)$ and
$\log n=o(\log s)$. In particular this gives superlinear
complexity at every fixed positive multiple of the bit length
of a minimum. Counting wrap-around words can only increase
the count. No restriction on the maximum of the cycle is used.

## 2. A positive growth rate forces linearly many different words

On any path from a fixed start let
$h_N=\max_{0\le i\le N}\log_2 x_i$. Fix $0<\rho<1$ and
take $n=\lfloor\rho N\rfloor$. Then
$$
             \frac{p_N(n)}{N}\ \ge\
               \frac{h_N/N-(\gamma-1)\rho}{c}-o(1).              \tag{4}
$$
Indeed $p_N(n)/n\le N/n$ stays bounded. On any subsequence
where this ratio converges to d, apply HEIGHT_COST with
$D>d$ arbitrarily close and B arbitrarily small. Use also
its bound for the final n steps, giving (4) on the subsequence.
Boundedness and extraction prove the assertion.

In particular along any sequence of N with
$\log_2 x_N\ge (a-o(1)) N$ for fixed $a>0$, the lower limit of
$p_N(\lfloor\rho N\rfloor)/N$ is at least
$(a-(\gamma-1)\rho)/c$. This lower bound stays positive
as $\rho$ decreases to zero **after** the large N limit.
For example at the maximal exponential rate $a=\gamma-1$
the resulting bound is about $0.17$.

Equivalently, if all n-blocks of this prefix must occur in
some collection of finite comparison words, their total
length must be at least the count in (4) times N, even when
chosen after seeing the path. This rules out concentration
of macroscopic blocks in libraries of vanishing relative
length along any exponentially high sequence. These conclusions
allow many irregular parity words and do not preclude escape.
