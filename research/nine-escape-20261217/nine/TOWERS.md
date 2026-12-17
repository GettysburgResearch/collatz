# A compactness proof of rapid trit cancellation

**PROPOSED written proof.** This gives the weighted Fourier estimate
used in [Transfer §1](TRANSFER.md), including conditioning on the
total clock near its mean. See [Tao §7][tao] for the original
unweighted estimate and [Joint affine mixing][mix] for the weighted
statement. Compare also [binary entropy and character decay][entropy].
The argument here uses the full complex expectation on finite blocks.
It makes no estimate of the positive majorant in Tao (7.10).

Let $G_i$ be independent with $\Pr(G_i=k)=2^{-k}$ for positive
integers $k$. Write $S_j=G_1+\cdots+G_j$ and
$Z_n=\sum_{j=1}^n3^{j-1}2^{-S_j}$. In a ternary character, fractions
are evaluated modulo the indicated power of three. Use
$e(t)=\exp(2\pi i t)$, and let $\|t\|$ denote distance to zero on
$\mathbb T=\mathbb R/\mathbb Z$.

For every $A>0$ there is $\epsilon_A>0$ such that, uniformly in
$3\nmid h$ and $|s-2n|\le\epsilon_A n$,
$$
 \left|\mathbb E\left[e\left(\frac{h Z_n}{3^n}\right)
                                 \mid S_n=s\right]\right|
                              \ll_A (1+n)^{-A}.                   \tag{1}
$$
In particular
$$
 \sup_{\substack{3\nmid h\\|w|\le1}}
 \left|\mathbb E\left[w(S_n)e\left(\frac{h Z_n}{3^n}\right)\right]\right|
                              \ll_A (1+n)^{-A},                  \tag{2}
$$
by the exponential tails of $S_n$ outside this fixed relative
window. No external mixing estimate is needed in this proof.

## 1. A qualitative estimate on a compact group

A tower is a sequence $\theta=(\theta_q)_{q\ge0}$ on $\mathbb T$
satisfying $3\theta_{q+1}=\theta_q$. These sequences form a compact
space in the product topology. Let $b_0,b_1,\ldots$ be independent
bits of parameter $p$, put $R_i=\sum_{j<i}b_j$, and define
$$
  F_L(\theta)=e\left(\sum_{i<L}b_i2^i\theta_{R_{i+1}}\right),
  \qquad
  K_L(\theta,p)=
       \sum_{g=0}^L\left|\mathbb E_p[\mathbf1_{R_L=g}F_L(\theta)]\right|.
$$
For fixed $\tau>0$,
$$
          \sup_{\|\theta_0\|\ge\tau} K_L(\theta,1/2)
                         \longrightarrow0.                       \tag{3}
$$

For each $p$, $K_L$ is nonincreasing in $L$ by the triangle
inequality, since the next factor is determined by $R_L$ and the
next bit. These functions are continuous in the tower and $p$
for each fixed $L$. Thus pointwise convergence at $p=1/2$ on
$\|\theta_0\|\ge\tau$ suffices by compactness.

Fix such a tower and use fair bits. For $0\le j<l$, pair the bits
at $2j,2j+1$ and set
$$
       g_j=b_{2j}+b_{2j+1},\qquad
       \phi_j=4^j\theta_{R_{2j}+1}.
$$
Conditional on the pair totals the mixed orientations are independent
and fair. Their two phase contributions differ by $\phi_j$, giving
$$
             K_{2l}(\theta,1/2)
       \le\mathbb E\prod_{0\le j<l:\,g_j=1}|\cos(\pi\phi_j)|.
                                                                    \tag{4}
$$
Almost surely, a positive limiting product forces
$\|\phi_j\|\to0$. Indeed for any fixed $r>0$, dates with
$\|\phi_j\|\ge r$ are recognizable before exposing the current
pair, which is mixed with conditional probability $1/2$. Infinitely
many such dates almost surely yield infinitely many mixed ones.
For example, after any starting date the probability of seeing
at least $k$ of these dates with the first $k$ all unmixed is
at most $2^{-k}$ by successive conditioning. Take countably
many starting dates and rational $r$.

On the event $\|\phi_j\|\to0$, the centered lifts for all
sufficiently large $j$ satisfy the exact real identity
$$
                      3^{g_j}\phi_{j+1}=4\phi_j .
$$
The difference is an integer of absolute value less than one.
By the strong law $R_{2j}/j\to1$, so products of these real
multipliers from any fixed index grow exponentially, with logarithmic
rate $\log(4/3)$. Hence $\phi_j$ must eventually vanish. As
$R_{2j}\to\infty$, the tower then consists entirely of dyadic
rationals by compatibility. For every tower with a nondyadic
coordinate, (4) therefore tends to zero by bounded convergence.

Suppose all coordinates are dyadic. They have the same order
$2^d$, with $d\ge1$, since multiplication by three preserves
dyadic order and $\theta_0\ne0$. For odd $u$ we can write
$\theta_q=u3^{-q}/2^d$ with the inverse taken modulo $2^d$.
For $L\ge d$ the character $F_L$ depends only on the first $d$
bits and has mean zero. In fact
$$
       (b_0,\ldots,b_{d-1})\longmapsto
                \sum_{i<d}b_i2^i3^{-R_{i+1}}\pmod{2^d}
$$
is bijective, since the first differing bit forces a difference
at exactly that binary order. To retain $R_L$, let $P$ denote
the binomial mass of the last $L-d$ fair bits. Then
$$
 K_L(\theta,1/2)=\sum_g\left|\mathbb E\left[
               F_d(\theta)\big(P(g-R_d)-P(g)\big)\right]\right|
   \le 2d\max P \longrightarrow0
$$
by unimodality. This cancellation on dyadic towers is why using
the full complex expectation is useful. It proves (3).

For any $0<\eta<1$, (3) and continuity now give a **fixed** length
$L$ and a neighborhood of $1/2$ in which
$$
                K_L(\theta,p)\le\eta\qquad
                \text{whenever }\|\theta_0\|\ge\tau .             \tag{5}
$$
Nothing here requires the dyadic cancellation at a fixed bias
different from $1/2$.

## 2. A reversed parity word

At total $S_n=s$ define a binary word of length $s$ by putting
ones at the positions $s-S_j$ for $1\le j\le n$, starting the
index at zero. Thus $b_0=1$. There are $n-1$ further ones, and
all such words are equally likely. Now use $R_i$ for counts
in this word, including $b_0$. Introduce the specific tower
$$
               \theta_q=\frac{h2^{-s}\bmod3^q}{3^q}\pmod1 .
$$
On the specified word the character in (1) equals $F_s(\theta)$.
Indeed the one at $i=s-S_j$ has $R_{i+1}=n-j+1$. In particular
the reversed order is important.

For large $s$ generate the bits after $b_0=1$ independently with
$p=(n-1)/(s-1)$ and then condition on $R_s=n$. This event has
probability $\gg s^{-1/2}$ by Stirling when $p$ is near $1/2$.
We will bound the expectation with its indicator, before division.
Take $\tau=1/10$ and choose $L$ from (5), with $\eta$ to be
specified. By reducing $\epsilon_A$ and taking $n$ sufficiently
large, we may use (5) and assume $0.49\le p\le0.51$.

Beginning at $i=1$ define $B_i=2^i\theta_{R_i}$. If fewer than
$L$ bits remain, read them individually and finish. Otherwise,
when $\|B_i\|<\tau$ read one bit. When $\|B_i\|\ge\tau$ take a
block of length $L$ and record only its total. Advance by the
length read and repeat. Let $J$ be the number of full blocks
taken in the latter case. These decisions depend only on previous
recorded totals and dates.

In a full block starting at $i$ use (5) on the tower
$\vartheta_q=2^i\theta_{R_i+q}$, whose initial member is $B_i$.
For a block with total $g$ let $C$ be the absolute conditional
expectation of $F_L(\vartheta)$ given that total. Conditional on the
past, $\mathbb E C\le\eta$. The factor for an individually read
bit has absolute value one. Given the final record, the interior
orientations in the blocks are independent, each with the
corresponding conditional law. In fact every choice with the same
block totals makes precisely the same decisions and fixes the same
towers at all later block boundaries. The condition $R_s=n$ is
also fixed by that record. Thus
$$
     \left|\mathbb E_p[\mathbf1_{R_s=n}F_s(\theta)\mid b_0=1]\right|
                        \le\mathbb E \prod_{\rm blocks} C .
$$
On the right we use the process with $b_0=1$ from the outset.
The expectation of $\eta^{-J}\prod C$ is at most one by successive
conditioning, padding the process to $s$ readings with factors
of one. For any real $j_0\ge0$ this gives
$$
                  \mathbb E\prod C\le\eta^{j_0}+\Pr(J<j_0).       \tag{6}
$$

## 3. How often a long block is used

Since $3\nmid h$ and $R_i\ge1$ for $i\ge1$, we have
$\|B_i\|\ge3^{-R_i}$ on **every** path, including paths with
$R_s\ne n$. On a run of indices from $i$ to $j$ with
$\|B_k\|<\tau$, the centered lifts satisfy
$3^{b_k}B_{k+1}=2B_k$ exactly, since $5\tau<1$. Hence
$$
                \|B_j\|=2^{j-i}3^{R_i-R_j}\|B_i\|
                                   \ge 2^{j-i}3^{-R_j}.          \tag{7}
$$
Except on an event of probability $O(\exp(-c\sqrt s))$ we have
$R_j\le0.55j$ for all $\sqrt s\le j\le s$, by the binomial tail
and a union bound. On this event of high probability a run in
(7) cannot reach $j\ge\max(\sqrt s,10i)$, since
$2^{0.9}>3^{0.55}$.

For precision, the first full block starts no later than
$\lceil\sqrt s\rceil+10$ for all sufficiently large $s$.
After a block starting at $i$, either the next full block starts
or the terminal remainder begins by
$\max(\lceil\sqrt s\rceil,10(i+L))+1$. The terminal remainder
starts at an index greater than $s-L$, including $s$ if no bits
remain. Starting with the bound $2\sqrt s$ and iterating, each
upper bound may be multiplied by $12$ for large $s$ at fixed $L$.
Thus $s-L\le 2\sqrt s\,12^J$. In particular one may take
$$
          j_0=\frac{\log s}{4\log12}
$$
in (6), with $\Pr(J<j_0)\ll\exp(-c\sqrt s)$ for large $s$.
The coefficient of $\log s$ is independent of the chosen $L$.
Choose $\eta=12^{-4(A+2)}$ in (5). Equations (6) and (7) give
$O_A(s^{-A-2})$ before conditioning. Division by the probability
of the specified total proves (1), hence (2).

## Scope

[check_towers.py](check_towers.py) checks the exact reversed phase,
run recurrence, dyadic cancellation and factorization over adaptive
blocks. Compactness and the asymptotic probability estimates are
written arguments. The proof gives no exponential rate. Substituting
(2) at the start of [Transfer §1](TRANSFER.md) bypasses the positive
majorant there. The critical upper bound for the residue eight
still requires control of the ordinary orbits after arrival.

[tao]: https://arxiv.org/pdf/1909.03562v7#page=35
[mix]: https://rstation.ai/problems/collatz/papers/5
[entropy]: https://rstation.ai/problems/collatz/papers/30
