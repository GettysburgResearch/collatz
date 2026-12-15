# A strict entropy cost for polynomial heights on a simple orbit

**Proposed theorem, using the additive lifts of
[PR 232, GROUP_LIFTS][lifts] and hence the rational Subspace
Theorem.** Use binary logs, $\gamma=\log 3$,
$\alpha=1/\gamma$. Let $x_i$ be a single nonrepeating positive
shortcut orbit. Suppose that along a subsequence of lengths $N$
the empirical parity law converges to a stationary **ergodic**
law $\mu$ of entropy $h$ bits per date. Then

* at $h=0$ almost all states exceed $N^C$ for every fixed $C$,
* at $h>0$ there is a $\delta=\delta(\mu)>0$ such that
  $$
       \boxed{\displaystyle
       \frac1N\#\{0\le i<N:\ x_i\le N^{1/h+\delta}\}
                    \longrightarrow0 .}                        \tag{1}
  $$

All limits here use the same subsequence. The exponent gain is
strict, with no useful numerical estimate. The proof applies
also to simple finite positive segments varying with $N$.
It does not assert an entropy lower bound for arbitrary
superpolynomial heights.

For context see [Paper 170, §5][170] and the earlier
[single-orbit entropy bound][old]. The distinct-word argument
gives the threshold $1/h$ for an ergodic limit. To go beyond
it we show that attaining it would force the output of a
sum of many almost independent residues to contain a fair
Bernoulli component. We use the digit convolution argument of
[PR 232, ERASURE_LOSS][loss]. Its original test excludes a
fixed word using a fixed ratio of heights. Here only
subpower variation of the heights is available. We keep the
fraction of output words that must be fair, which yields a
necessary condition also for some nonergodic laws.

[lifts]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/GROUP_LIFTS.md
[loss]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_LOSS.md
[old]: https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/analysis/SPARSE_ORBIT_ENTROPY.md
[170]: https://rstation.ai/problems/collatz/papers/170

## 1. A quantitative fair component in a sum

Work modulo $2^m$ with $k$ arbitrary random summands
$Z_1,\ldots,Z_k$ and side data $D$. Let $V$ be obtained from

$$
                   A(D)+\sum_{i=1}^k Z_i\bmod2^m
$$

by reading the binary digits from low to high through a tree
permutation, possibly depending on $D$. A tree permutation
means that at every length the output prefix is a bijective
function of the input prefix. Define

$$
         I=\sum_i H(Z_i\mid D)-H((Z_i)_i\mid D).
$$

Suppose $k$ is fixed while $m\to\infty$, $I=o(m)$ and
$H((Z_i)_i\mid D)\ge (a-o(1))km$ for some $0<a\le1$.
For any fixed binary word $w$ of length $d$ and any
$0<\rho<1$,

$$
 \liminf_m \mathbb E\frac{\#\{0\le j\le m-d:
                   V_{[j,j+d)}=w\}}{m}
       \ \ge\ (1-\rho)2^{-d}
                 \big(a-H_2(B/k)\big)                            \tag{2}
$$

for a $B=B(d,\rho)$ and $k\ge2B$.

Indeed, condition on $D$ and all summands' digits below $j$.
Write $P$ for the joint conditional law of their next $d$-bit
blocks as residues, $P_i$ for the marginals, and
$u_i\le1/2$ for the smaller of the two first-digit probabilities
under $P_i$. These laws and numbers depend on the history.
When $\sum_i u_i\ge B$ the convolution of the $P_i$ gives
every value mass at least $(1-\rho)2^{-d}$. For each nontrivial
character the squared modulus of its average is bounded by
$1-c_d u_i$ on the $i$-th input. Compare two independent
samples of opposite parity, whose phases differ by at least
a fixed chord. Fourier inversion gives the assertion for $B$
large. The carry is fixed and some block of the sum gives $w$.

The cost of replacing $P$ by $\bigotimes_iP_i$ in this estimate
is $o(m)$ summed in expectation over $j$. Split into $d$
alignments. On each alignment the sum of the expected
conditional relative entropies is at most $I$ by the chain
rule. Include the two partial end blocks, and bound individual
entropies conditioned on the joint past by conditioning on just
that summand's past. Now apply Pinsker and Cauchy–Schwarz.

Finally the expected sum over $j$ of $\sum_i H_2(u_i)$ is at
least $H((Z_i)_i\mid D)-kd$ by the one-bit chain rule and
subadditivity. It costs at most $k$ at a position and at most
$k H_2(B/k)$ when $\sum_i u_i<B$, by concavity. Thus the
expected fraction of positions above the threshold is at least
$a-H_2(B/k)-o(1)$. This proves (2).

## 2. Critical families and entropy saturation

Here is a more general assertion used to prove (1).
Let $L\to\infty$, and choose a random positive shortcut segment
of length $2L$ from a family with

$$
             \log x_t=L+o(L),\qquad 0\le t\le2L,                 \tag{3}
$$

uniformly over the family. Suppose that on each fixed positive
fractional subinterval of $[0,2L)$ the expected local parity
frequencies converge to the same stationary law $\mu$ of
entropy $h$. If

$$
              H(e_0,\ldots,e_{L-1})=hL+o(L),                    \tag{4}
$$

then $\mu$ dominates $h$ times the fair Bernoulli measure
$\beta$. Thus either $h=1$ and $\mu=\beta$, or

$$
              \mu=h\beta+(1-h)\nu,\qquad h(\nu)=0.               \tag{5}
$$

In fact the mean parity of $\mu$ is $\alpha$ by the product
formula and (3), so $h=1$ cannot occur. Formula (5) then
requires $h\le2(1-\alpha)$. An ergodic law of positive
entropy is impossible under (3)–(4).

For the proof assume $h>0$. Put $m=\lfloor L/k\rfloor$
for fixed $k\ge2$. Split the first $L$ labels into $k$
groups of $m$ consecutive bits and a remainder of length below
$k$. Use the next $m$ bits starting at $L$ as the test.
Every group word $W_i$ has entropy at most $hm+o(m)$. For
clarity this estimate means the upper limit after division
by $m$ is at most $h$. For fixed $b$ partition into $b$-blocks
at each alignment, use subadditivity, average over alignments
and use concavity of entropy on the averaged $b$-word law.
The two partial end blocks cost at most $2b$. Let $b$ grow
after $L$ to obtain the bound.

The input from [GROUP_LIFTS (1)][lifts] is the following.
At a cost of $o(L)$ bits of class data, the residue
$x_L\bmod2^m$ can be expressed as a sum of $k$ such residues,
one from each group, plus a function of the remainder and the
class. Each summand is a function of its group word and the
class, injective in the word inside each class. The hypotheses
there hold by (3), with a fixed number of intervals, a full
$L$ bits observed and a disjoint test. Take $D$ to include
the remainder and class. The joint entropy of the summands
given $D$ is $hL+o(L)$ by (4), and the sum of their individual
conditional entropies is at most $hL+o(L)$. Hence $I=o(m)$.

The next $m$ shortcut parities are a tree permutation of
$x_L\bmod2^m$, by the parity bijection at every depth.
For any fixed $d,w,\rho$ their expected frequency has limiting
value $\mu[w]$. Apply (2) with $a=h$, let $k$ grow and then
$\rho$ decrease. Thus $\mu[w]\ge h2^{-d}$ for every cylinder,
proving domination. The remainder in (5) is stationary and
has entropy zero, since the entropy of a mixture is affine at
the rate level. Conditioning on the mixture label costs at
most one bit at any word length. This proves §2.

## 3. Passing from a single orbit to flat families

Use a uniform date $i$ in $[0,N)$ on the given orbit. On simple
finite segments, windows too close to the end will be discarded.
A basic consequence of convergence to an ergodic $\mu$ is
the following. On any interval about $i$ with prescribed
endpoints displaced by $o(N)$ and with length tending to
infinity, the empirical parity law converges to $\mu$ **in
probability**. Indeed every limit of the distributions of
these random empirical laws is supported on stationary laws
by the length bound. Its barycenter is $\mu$ by the negligible
shifts in a uniform date. Ergodicity makes that limit a point
mass. The assertion holds for any fixed finite list of such
windows and frequency tests. It remains true after restriction
to any subsets of dates of probability bounded below, without
any rule for how they were chosen.

If a positive fraction of dates along a further subsequence
satisfies $x_i\le N^C$ for fixed $C>0$, choose these dates
uniformly and read $n=\lceil C\log N\rceil+1$ forward bits.
Discard the last $n$ dates when necessary. The entropy of
the word is at least $\log N+O(1)$ by distinctness and the
parity bijection. Its upper limit per bit is at most $h$ by
the blocking argument of §2 and the preceding convergence.
Thus $1\le Ch$, proving the first assertion and the non-strict
bound when $h>0$.

In this positive-fraction situation the mean $p=\mu[1]$
must be $\alpha$. On any prefix with length a fixed positive
fraction of $N$ the parity frequencies converge to $\mu$ by
the same extremality argument, using the split into that prefix
and the rest. Consequently
$\max_{t\le N}|Q_t-pt|=o(N)$ by a fixed mesh followed by
refinement. The sum of log corrections over $N$ steps is
$O(\log N)$ by distinctness and the harmonic-sum estimate.
Thus uniformly in $t$,

$$
      \log x_t=\log x_0+(\gamma p-1)t+o(N).
$$

A nonzero slope could have $\log x_t=O(\log N)$ at only
$o(N)$ dates, also for varying starts. This proves the claim.

Suppose now (1) fails for every $\delta>0$. For each large
integer $j$ take lengths with a positive fraction, at least
$\eta_j>0$, satisfying
$x_i\le N^{1/h+1/j}$. For fixed $j$ remove the dates with
$x_i<N^{1/h-1/j}$ and the last $2L$ dates, where
$L=\lfloor(\log N)/h\rfloor$. These removals have negligible
fraction by the non-strict bound. On the remaining dates,
use the preceding in-probability result for windows on the
scale $L$. In particular one may also require

$$
       \max_{0\le t\le 2L}
        \bigg|\sum_{i\le u<i+t} e_u-\alpha t\bigg|\le L/j
$$

except on a negligible fraction for each fixed $j$, by the
same mesh argument.

Choose one sufficiently large $N=N_j$ from this subsequence
for each $j$. Keep at least $\eta_j N_j/2$ dates satisfying
these requirements as well as word-frequency tests to
tolerance $1/j$ on the first $j$ entries of an enumeration
of all finite tests on rational fractional subintervals of
$[0,2L)$. Require also $\log(2/\eta_j)=o(L)$ along the
diagonal, by enlarging $N_j$ at each step. The ordinary
segments of length $2L$ on these dates satisfy (3) uniformly.
Indeed the initial logs differ from $L$ by $o(L)$, the
running log-slope sums are $o(L)$, and the correction over
these distinct $2L$ states is $O(\log L)$. The tests give
the frequency hypothesis of §2, extending from rational
intervals by approximation.

For the uniform distribution on these retained dates the
starting state has entropy $\log N_j+o(L)=hL+o(L)$. The
first $L$ parity bits determine it modulo $2^L$, leaving
only $2^{o(L)}$ lifts by (3). Hence (4) holds. The conclusion
of §2 contradicts ergodicity at $h>0$, proving (1).

The choice of subsequences and segments can even be made
from different orbit families tending to the **same** $\mu$.
This gives the dependence of the strict gain on $\mu$ alone.
No uniformity over all ergodic laws is implied.

