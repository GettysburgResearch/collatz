# Exact boundary motion and a deterministic threshold

**Explore · PROPOSED.** The reference path itself can serve as
the absorbing boundary in [Path](../counts/Path.md). The sum of
all losses has a closed formula. For a *single* infinite witness
one can instead run a deterministic backward threshold on absolutely
summable masses, using a signed progression estimate only to take
the final limit. Both arguments work without a record subsequence.
The missing upper for the finite signed sums remains OPEN.

Use ordinary positive integers, $T(2u)=u$, $T(2u+1)=3u+2$,
$Q_t$ odd departures before time $t$,
$c(x)=3\mathbf 1_{x\equiv 2\ (3)}-1$, and
$$
 L_t(h)=\sum_{1\le x\le2^t,\ Q_t(x)\ge h}c(x)/x.
$$
An admissible path starts at zero, has increments zero or one,
and lies above or on $\gamma t$. Put
$V_N(\gamma)=\max_h N^{-1}\sum_{t<N}L_t(h_t)$.
All interpolating paths here are count paths. They need only
represent a parity word, possibly infinite and 2-adic.

Suppose $M$ is the least start failing to reach 1. The two
choices of constants proved below give the following implications.

| Verified finite floor $B<M$ | $\gamma$ | $\rho$ | Strict lower for $M\liminf V_N(\gamma)$ |
|---:|---:|---:|---:|
| 256 | .63 | .12 | .02 |
| $2^{34}$ | .63092 | .01589 | .23006 |

The finite-horizon conclusion needs no progression estimate.
It applies also at any weaker cutoff such as $.63$ in the second
row. Under input **P** of [Review](REVIEW.md), the same strict
bounds hold for the limit inferior of the averages on **one**
admissible infinite path. With P both statements hold also for
each region in [Split](../counts/Split.md) separately, replacing
$M$ by the least member of its family. The individual cycle-slope
region still admits an eventually periodic choice.

## 1. Common arithmetic

Write $D$ for the set of failures or any one of the nonempty
families in Split. Then $x\in D$ if and only if $Tx\in D$. For
$M=\min D$ and $q_t=Q_t(M)$ the minimum gives
$$
 2^t\le(3+1/M)^{q_t},\qquad q_t\ge\beta t,\qquad
 \beta=1/\log_2(3+1/B)>\gamma.
$$
Also every fixed $x\in D$ satisfies
$Q_t(x)\ge\beta(t-\log_2(x/M))$.

For odd $x\in D$, let $h$ be the minimum of $3^{Q_i(x)}/2^i$
over $0\le i\le n$ and $C=(1+1/(3B))^n$. Then $x\ge M/(Ch)$.
Each word of $n$ parities starting odd gives one launch residue
modulo $2^n$. The first possible term and an integral for the
rest bound
$$
 R=M\sum_{x\in D,\ x\text{ odd}}\frac1{3x^2}
 \le \frac13\sum_{\text{words starting odd}}
       \left(\frac{(Ch)^2}{B}+\frac{Ch}{2^n}\right)<\rho .
$$
[check_motion.py](check_motion.py) uses $n=4,31$ respectively.
For $B=256$ it checks strict drops directly in at most 59 steps,
sufficient by strong induction. For $B=2^{34}$ it relies on the
separate [floor replay](REVIEW.md). The respective right-hand
sides before rounding are about $.11962350$ and $.01588505$.
Both slope comparisons are exact integer power tests.

## 2. Finite signed sums without P

First take $D$ to be all failures. For a finite horizon $N$, use
independent fair bits $X_i$. Set
$$
 K_N=q_N,\qquad K_t=\min(q_t,K_{t+1}-X_{t+1}),\qquad
 r_t=\mathbf1_{K_{t+1}-X_{t+1}>q_t}.
$$
Since $K_{t+1}\le q_t+1$, we have the pathwise identity
$$
 K_{t+1}-K_t=X_{t+1}+r_t\in\{0,1\}.
$$
In particular, even when $q$ is flat for long intervals,
$$
 \sum_{t<N}\mathbb E r_t=q_N-\mathbb E K_0-N/2\ge q_N-N/2.       \tag{C1}
$$
Writing $U_t(k)=\Pr(K_t\le k)$ and
$P^*u(k)=(u(k)+u(k+1))/2$, independence gives
$U_t-P^*U_{t+1}=(\mathbb E r_t)\mathbf1_{k=q_t}$ exactly.
The finite minimum representation
$K_t=\min_{0\le d\le N-t}(q_{t+d}-\sum_{j=1}^d X_{t+j})$
also shows $U_t(k)\ll e^{-ct}$ for $k\le\gamma t+2$, uniformly
in $N$. Indeed a minimizing date requires at least
$\beta d+(\beta-\gamma)t-2$ fair gains. Tilt by $4/3$ and sum
over $d$, using $(7/6)(4/3)^{-\beta}<1$.

Use the exact binary heat recursion [Binary (9)](../counts/Binary.md),
with $m_t(k)$ the positive harmonic count at $k$ up to $2^t$.
Pairing with $U$ and summing, the total loss is at least
$(q_N-N/2)/M-O_M(1)$ by (C1) since $m_t(q_t)\ge1/M$ once
$2^t\ge M$. The terminal pairing is nonnegative. In the odd
affine error, successful fixed launches eventually have
$Q_t(x)/t\to1/2$, so their pairing tends to zero by domination
by $1/(3x^2)$ and the tilt bound. The rest costs at most $R/M$
per date. The two extra parity periods have summable pairing
by the same tilt for low counts and the binomial tail for high
counts. Thus
$$
 \frac{q_N-N/2}M
 \le \frac12\mathbb E\sum_{t<N} L_t(K_{t+1}-1)
                      +\frac{RN}M+o(N).
$$
The path $h_t=\max(\lceil\gamma t\rceil,K_{t+1}-1)$ is legal.
Its expected total clamping error is $O(1)$ by the tilt bound
times $O(t+1)$ absolute row mass. Hence
$$
 M V_N(\gamma)\ge 2(q_N/N-1/2-R)-o(1).                         \tag{C2}
$$
This is stronger than the table because $q_N/N\ge\beta>\gamma$
and $R<\rho$.

For a specific family $D$ apply the same finite recursion with
$x\in D$ imposed throughout. This gives (C2) for those restricted
sums without P. Under P the uniform replacement of the restricted
sums by the finite region test costs $o(1)$ per date by Split §2.
The escape cutoff can finally be clamped at $\lceil t\log_3 2\rceil$
without altering that region test.

## 3. A deterministic infinite witness under P

Work on $D$ itself and take $1<\sigma<2$. Use all positive
launches in $D$, now with weight $x^{-\sigma}$. Let $m_t(j)$
denote mass at $Q_t=j$, $J_t(k)$ mass at $Q_t\ge k$, and
$L_t^\sigma(k)$ the same tail with signed multiplier $c(x)$.
Put $a=2^{-\sigma}$, $b=3^{\sigma-1}2^{-\sigma}$. Strict
convexity and equality at 1 and 2 give $a+b<1$.
The even inverse contributes $aJ_t(k)$, the corrected odd
inverse $b(J_t(k-1)+L_t^\sigma(k-1))$. The remaining positive
odd error $F_{t+1}(k)$ sums
$x^{-\sigma}-(x+1/3)^{-\sigma}$ over odd $x\in D$ with
$Q_{t+1}(x)\ge k$. This is at most $\sigma R/M$ by §1.
For any path with $k=K_{t+1}$ and $\Delta=k-K_t\in\{0,1\}$,
rearrange the two inverse contributions to obtain
$$
 \begin{aligned}
 b L_t^\sigma(k-1)
  ={}& J_{t+1}(k)-J_t(K_t)+(1-a-b)J_t(k)\\
    & +(\Delta-b)m_t(k-1)-F_{t+1}(k).
 \end{aligned}                                                   \tag{C3}
$$

For any finite horizon start at $K_N=q_N$, use
$\tau=M^{-\sigma}$ and run backwards by
$$
 K_t=\max\{\lceil\gamma t\rceil,\
             k-\mathbf1_{m_t(k-1)\ge\tau}\}.
$$
Then $\lceil\gamma t\rceil\le K_t\le q_t$ and the increments
are zero or one. Indeed if $k=q_t+1$ the launch $M$ supplies
the needed mass to step down. The lower clamp can override a
step down only at $k=\lceil\gamma t\rceil$. But
$m_t(\lceil\gamma t\rceil-1)\to0$ by §1 and dominated
convergence since $\sigma>1$. Thus beyond a fixed date,
uniformly in the horizon,
$$
 (\Delta-b)m_t(k-1)\ge(\Delta-b)\tau.                             \tag{C4}
$$
Take a diagonal subsequence in the finite ranges of each $K_t$.
The resulting infinite path obeys the same local rule. In
particular (C4) holds for every sufficiently large $t$ on that
one path.

Sum (C3) over any prefix. The endpoint term is bounded, the
damping is nonnegative, and $\sum_{t<N}\Delta=K_N\ge\gamma N$
for the infinite path. Clamping $k-1$ to
$h_t=\max(\lceil\gamma t\rceil,K_{t+1}-1)$ costs $o(1)$ per
date by the same vanishing mass argument. Therefore
$$
 \liminf_N\frac1N\sum_{t<N}L_t^\sigma(h_t)
     \ge\frac{(\gamma-b)M^{-\sigma}-\sigma R/M}{b}.            \tag{C5}
$$
Through (C5) we have used no progression theorem.

To transfer back to finite signed harmonic tails $L_{t,D}$,
input P gives [Binary (12)](../counts/Binary.md) with the
restriction $x\in D$ by endpoint projection. The same uniform
tail bound up to a constant holds with extra factor
$x^{1-\sigma}$ by Abel summation, since partial intervals are
differences of two tails. For fixed $\sigma>1$ the infinite
tail past $2^t$ is $o(1)$ as $t\to\infty$. On a fixed finite
launch range the difference goes uniformly to zero as
$\sigma\downarrow1$. Consequently
$$
 \lim_{\sigma\downarrow1}\limsup_{t\to\infty}
    \sup_h |L_t^\sigma(h)-L_{t,D}(h)|=0.
$$
By (C5) and $R<\rho$, one fixed $\sigma>1$ sufficiently close
to 1 gives the stated strict bound on one admissible path.
There is no interchange of the supremum over paths with an
infinite-time limit. Remove the family restriction as in §2.

## 4. Individual cycle slope

For an eventual cycle of $M$ with $p$ steps, $r$ odd, take the
minimum in §2 over all future dates on one fair walk. It exists
almost surely by the strong law. Also $\mathbb E K_t\ge\beta t-O(1)$
by the same geometric tilt starting at $\beta t-u$ and summing
the bound in $u$. Thus (C1) with $\mathbb E K_N$ in place of
$q_N$ suffices. In fact $K_{t+p}$ has the law of $K_t+r$
eventually, so $\mathbb E K_N=(r/p)N+O(1)$. The common quantile
argument of [Persistent §2](../counts/Persistent.md) preserves
these one-date signed expectations, yields legal eventually
periodic cutoffs and allows bounded convergence of the averages
under P. This proves the strict bound on one such choice.

## Scope and replay

Run `python3 -B check_motion.py` from this directory. It checks
the two rational bounds of §1 and the small strict drops. It also
checks (C1) on every pair of binary reference and noise words of
length eight, 65,536 pairs. The all-length argument is the
one-line displacement identity above. Neither the backward
threshold nor a typical fair path gives an upper bound, an
ordinary integer realizing the test path, or a search bound
for a witness.
