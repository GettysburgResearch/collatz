# Three paths with constants uniform across logarithmic scale ratios

**PROPOSED.** This strengthens [Chambers](Chambers.md) for three arms.
In that note the error in a fixed-ratio step can be made small, but
paying even a small fixed loss at every scale would miss the endpoint
in [the integral test](Radius.md). We only need a summable **total**
loss between a scale and a polylogarithmic multiple of it.

Use the affine labels, common real center, grades and notion of join in
Chambers. In this note the initial scale $m$ need not count any steps
already taken. At scale $m+t$ center each grade by a common real
number $b+t/2$, with $b$ fixed at the start, and divide by $\sqrt{m+t}$
to obtain $z_i(m+t)$. For $z=(z_1,z_2,z_3)$ set
$$
 V(z)=(1+\max_i|z_i|)^p,\qquad
 D(z)=\left|\prod_{i<j}(z_j-z_i)\right|,\qquad p=8 .
$$
Assume initially $\max_i |B_i|\le\exp(C\sqrt m)$, with $C$ fixed.

## 1. Bounds used later

Uniformly for $m\to\infty$, $m\le n\le m(\log m)^J$ with $J$ fixed,
$$
   \Pr(\text{no join in }n-m\text{ steps})
                  \ll (m/n)^{3/2} V(z(m)).                         \tag{1}
$$
If $z(m)$ is in a fixed compact subset of the open ordered chamber,
and $2m\le n\le m(\log m)^J$, then
$$
   \Pr(\text{no grade tie in }n-m\text{ steps},\
                   z(n)\in\mathcal B)\gg (m/n)^{3/2}.              \tag{2}
$$
Here $\mathcal B$ may be any box of fixed positive radius with center
in another fixed compact subset of that chamber. Constants may depend
on the indicated compact sets, $C,J$ and the radius.

## 2. A little quantitative activity suffices

For one block from scale $m$ to $Am$ with fixed integer $A\ge2$, put
$N=(A-1)m$. Stop at a grade tie, denoting the first tie by $\tau$.
If the initial grade spread is at most $m$, then for every pair the
sum $S_N$ of its conditional covariances on dates $t<N,\ t<\tau$
satisfies
$$
                  \mathbb E|S_N|\ll_A m(\log m)^{-1/4}.            \tag{3}
$$
Here the increments are centered by $1/2$ but **not** divided by
$\sqrt m$. To check the rate in Chambers §2a take
$K=\lfloor(\log_2 m)/5\rfloor$, and tolerance $K^{-1/4}$.
The valuation sum on any interval in one residue class used there
is bounded by
$O((1+\ell)L/2^\ell+\log(2+m))$ simultaneously for $\ell\le K$,
since all nonzero levels have size $O_A(m)$. The sum of normalized
inner products in the incidence estimate is bounded by
$$
 C_A\big(1+K^2+2^K\log(2+m)/\sqrt m\big).
$$
This includes the diagonal. The replacement by empirical laws in
that squared norm costs at most $O_A(16^K K/m)$ using the crude
$O(K/N)$ per word-pair variance and the factor $4^K$ in the norm.
The exceptional word mass is therefore
$O_A((1+K)\exp(-\sqrt K))$ and truncating the active prefix costs
$O(K/m)$. This gives (3), since the covariance is half the
negative of the mismatch indicator centered at $1/2$.
In particular $\|S_N\|_2\ll_A m(\log m)^{-1/8}$ by boundedness.

## 3. A polynomial with zero boundary values

For either convention of killing (first grade tie or first join),
let $I$ indicate survival of this block, including both endpoints.
We have, for some $c>0$,
$$
   \left| A^{3/2}\mathbb E[I D(z(Am))]-D(z(m))\right|
                       \ll_A (\log m)^{-c} V(z(m)).                \tag{4}
$$
For this statement the bound on initial residuals is as in §1.

First kill on a tie and order the starts. The signed Vandermonde
$P(x)=\prod_{i<j}(x_j-x_i)$ in unscaled centered grades is zero
at the tie, and positive in the original order before it. Its
Laplacian vanishes, since it is alternating of degree three and every
alternating polynomial of degree less than three is zero. At a live
step the vector of centered increments has two opposite equiprobable
values. Odd terms in its Taylor expansion give zero in expectation.
The three diagonal variances are equal, so the only conditional
drift terms are the mixed second derivatives (linear forms) times
the corresponding conditional covariances. After stopping, hold
the centered process fixed.

For one of these linear forms let $U_t$ be its value on the stopped
centered grades. It is a martingale. Its covariance multiplier is
$S_{t+1}-S_t$, known at date $t$. Consequently
$$
    \mathbb E\sum_{t<N} U_t(S_{t+1}-S_t)=\mathbb E[U_N S_N].
$$
This costs $O_A(m^{3/2}(1+\|z(m)\|_\infty)(\log m)^{-1/8})$
by (3) and the stopped second moments. Dividing by $m^{3/2}$ proves
(4) for spread at most $m$. For larger spread, or whenever
$\|z(m)\|_\infty>\sqrt m/2$, the unrestricted bound
$O_A((1+\|z(m)\|_\infty)^3)$ for both normalized terms already
suffices by the higher power in $V$.

Now allow a tie without a join. Except on a set of exponentially
small probability in $\sqrt m$, the residuals stay bounded by
$\exp((C+2)\sqrt m)$ throughout the block, by Chambers (3).
At a tie at least $m^{3/4}$ dates before the end with residuals in
range, [Pair (P)][pair] gives conditional failure to join by the end
$O_A(m^{-1/8})$. The expected contribution to (4) is negligible by
Cauchy–Schwarz and marginal sixth moments. For a later tie, one
difference of centered grades divided by $\sqrt m$ has second
moment $O(m^{-1/4})$ from that stopping date to the end. Use this
factor in $P$ and Cauchy–Schwarz on the other two. This proves (4)
also for killing only on a join. The argument allows an initial tie.

## 4. Preventing mass from accumulating near the boundary

Choose $A$ large and fixed. Uniformly at large $m$,
$$
     A^{3/2}\mathbb E[I V(z(Am))]
               \le \tfrac12 V(z(m))+C_A D(z(m)).                 \tag{5}
$$
For $\|z(m)\|_\infty\ge\sqrt A$ the unrestricted $p$-moment bound
$C_p A^{-p/2}V(z(m))$ suffices. On the remaining compact set the
no-join probability from Chambers §2 tends to zero uniformly as
$D(z(m))\to0$ and $m\to\infty$, by passage to subsequences with tied
limiting starts. Conditional moments here are bounded for the
**unrestricted** block, so Cauchy–Schwarz gives the first term in
(5) in a sufficiently small fixed boundary neighborhood. Off that
neighborhood $D$ is bounded below, giving the other term. The
stronger killing rule only decreases the left side.

Let $m_j=A^j m$. For each convention let $d_j,v_j$ be the means
of $D,V$ at scale $m_j$, multiplied by $A^{3j/2}$, with paths killed
so far set to zero. Require also the residual bound
$\exp(C'\sqrt{m_j})$ at every block boundary for $C'>C+2$.
By (3) of Chambers the **conditional** probability of violating the
next such bound from any allowed data is $O(e^{-c'\sqrt{m_j}})$.
Cauchy–Schwarz and the moment bound absorb this loss in (4).
Therefore
$$
       |d_{j+1}-d_j|\le\epsilon_m v_j,\qquad
       v_{j+1}\le\tfrac12 v_j+C_A d_j,\qquad
       \epsilon_m=O_A((\log m)^{-c}).
$$
Only $O_{A,J}(1+\log\log m)$ steps occur. The second inequality gives
$\max_{i\le j} v_i\le v_0+2C_A\max_{i\le j} d_i$, and the first now
gives $\max_i v_i=O_A(v_0)$ and $\max_i|d_i-d_0|=o(v_0)$.
In (1) use the last scale at most $n$ and add back the probability
of violating a residual bound, which is exponentially small in
$\sqrt m$ even without the killing. This proves (1).

For (2), use the last scale $m_j\le n/2$. Initially $d_0$ is bounded
below and $v_0$ bounded above. Thus a fixed positive amount of the
rescaled mass is in a compact subset of the open ordered chamber.
Indeed $D/V$ is small at large norm and $D$ is small in a bounded
thin neighborhood of the boundary. Use Chambers §2 for the final
ratio $n/m_j\in[2,2A]$ and positivity of its Brownian density on
interior boxes. This yields (2). No concentration estimate for a
single Fourier coefficient of an ordinary outcome is involved.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
