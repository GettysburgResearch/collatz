# A Maxwell law on arbitrary fine rectangles for the stationary joint law

**Explore · PROPOSED, source-qualified.** The main earlier result
is [PR 252, Collisions][col]. It treats an absolutely continuous
initial box evolved for a deterministic number of steps. Here we
sample the **singular stationary measure itself**, at arbitrary,
possibly very unequal, finite precisions. We also give a sharp
information asymptotic in [Information](Information.md).

[col]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
[real]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/FOURIER.md
[trit]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md

## 1. Observation and normalization

Use $G=\mathbb R\times\mathbb Z_3$ with volume $\lambda$ equal to
Lebesgue measure times Haar probability. Let $g_i$ be independent
positive gaps with probabilities $2^{-g}$ and $S_j=\sum_{i\le j}g_i$.
Evaluate the **same** sum in both coordinates,
$$
          (X,Z)=\sum_{j\ge1}3^{j-1}2^{-S_j}\in G,
             \qquad \mu=\mathcal L(X,Z).
$$
Equivalently use independent fair bits with successive ones in
the positions $S_j$. The law is stationary under a fresh random
map $L_b(z)=(3^b z+b)/2$, $b\in\{0,1\}$ fair. Both marginals have
densities, by [Real][real] and [Trit][trit] respectively.

Write $P$ for the action of the random map on densities on $G$,
and let $h={\bf1}_{(0,1]\times\mathbb Z_3}$. For integer
precisions $\ell,m\ge1$, record
$$
           \mathcal O_{\ell,m}
                   =(\lfloor2^\ell X\rfloor,\ Z\bmod3^m).
$$
On each cell let $q_{\ell,m}$ be its probability divided by
$2^{-\ell}3^{-m}$, its volume. Set
$$
 \gamma=\log_2 3,\qquad \rho=1-\gamma/2,\qquad
                      n=\left\lfloor\min(2m,\ell/\rho)\right\rfloor .
$$
As both precisions tend to infinity at **any relative rates**,
$$
 \boxed{\begin{split}
       \|q_{\ell,m}-P^n h\|_{L^1(\lambda)}&\longrightarrow0,\\
       \frac{q_{\ell,m}(X,Z)}{\sqrt n}
             &\ \Longrightarrow\ M,\qquad
       \Pr(M\in dx)=\frac4{\sqrt\pi}x^2 e^{-x^2}\,dx\quad(x>0).
 \end{split}}                                                     \tag{1}
$$
This is a limit under sampling by the actual cell masses. For
example it makes the leading scale explicit even when almost all
the retained digits are trits. The argument gives no relative
error on a chosen cell of very small probability, in particular
at an integer point. The two densities compared in the first
line live on the same space. The singular $\mu$ itself could not
be compared in this norm with a density.

## 2. Stability under sublinear changes to time

We first show
$$
                \|P^{a+r} h-P^a h\|_1=o(1)
          \quad(a\to\infty,\quad r\ge0,\quad r=o(a)).           \tag{2}
$$
By [Collisions (1)][col], both squared $L^2$ norms divided by
$\sqrt a$ tend to $2/\sqrt\pi$. We claim their inner product
has the same limit.

Apply the **exact** two-word identity [Collisions (3)][col] to
$P^a f_1,P^a f_2$ with $f_1=h,\ f_2=P^r h$. At each positive
grade difference $d$ and each ordering $(i,j)$ the contribution is
$$
   \sum_{c\in\mathbb Z} p_a(d,c)
            \int_G f_i(v)f_j(3^d v+c)\,d\lambda(v).              \tag{3}
$$
Here $p_a(d,c)$ is the probability on one binary Haar tape $U$
that $U,3^d U+c$ have met at date $a$ **with adjusted grades
equal**. Their initial grades are $0,d$, each incremented on
an odd departure. This is an arithmetic test on finitely many bits.

The coefficients multiplying $p_a(d,c)$ are nonnegative and sum
to **one**. Indeed their sum is the integral of
$\overline f_i(z)\overline f_j(3^d z)$ over the compact quotient
$G/\Delta\mathbb Z$ with Haar probability, by periodization as
in [Collisions (4)][col]. Here the bars denote sums over integer
translates. One factor is the periodized box, identically one
almost everywhere. Multiplication by three preserves Haar
probability on this quotient. This uses no uniform mixing estimate
for the varying density $P^r h$.

For fixed $0<\epsilon<C$ and $\epsilon\sqrt a\le d\le C\sqrt a$,
all contributing translations satisfy
$\log(2+|c|)=O(1+d+r)=o(a)$ by the real supports. Uniformly there,
$$
                       p_a(d,c)=\operatorname{erfc}(d/\sqrt a)+o(1).
                                                                    \tag{4}
$$
To check this application of [Ties §1][pair], the probability
of **grade** equality at some time by date $a$ is
$\operatorname{erfc}(d/\sqrt a)+o(1)$ by its moving-gap
survival result and compactness. This gives an upper bound.

For a lower bound stop at the first grade equality by
$(1-\delta)a$. The integer displacement there has
$\log(2+|D|)=o(a)$ in probability, by the square root moment
at a tie in [Ties (1)][pair] and the initial translation bound.
The unread tape is fresh at this stopping time. The first bound
there, with zero grade gap and at least $\delta a$ steps left,
shows failure of actual fusion has probability $o(1)$ on this
event, for each fixed $\delta>0$. Let $\delta$ decrease to zero.
This proves (4).

Keeping both orders and just this central range in (3), the
liminf of the normalized inner product is at least
$2\int_\epsilon^C\operatorname{erfc}(s)\,ds$. Sending the endpoints
to zero and infinity gives $2/\sqrt\pi$. Cauchy–Schwarz matches
it. Consequently, for $u=P^a h,v=P^{a+r}h$,
$$
                  \int (u-v)^2\,d\lambda=o(\sqrt a).
$$
On $u>b\sqrt a$ the volume is at most $1/(b\sqrt a)$, so the
integral there of $|u-v|$ is $o_b(1)$. Elsewhere the integral
of $(u-v)_+$ is bounded by the $u$-probability of $u\le b\sqrt a$.
By [Collisions (2)][col] this tends to $\Pr(M\le b)$, tending
to zero with $b$. The densities have equal mass, proving (2).

## 3. A comparison on the two sides of the observation scale

Let $\Pi$ average on the cells of $\mathcal O_{\ell,m}$ and use
$n_\pm=n\pm\lceil n^{3/4}\rceil$. Let $g$ be the product of the
two marginal densities of $\mu$. We claim
$$
   \|q_{\ell,m}-\Pi P^{n_+}g\|_1=o(1),\qquad
   \|\Pi P^{n_-}h-P^{n_-}h\|_1=o(1).                              \tag{5}
$$

For the first claim use the same $n_+$ bits for two initial
draws, one from $\mu$ and the other with density $g$. If
$2m\le\ell/\rho$, couple their real coordinates identically.
With probability tending to one the number of ones is at least
$m$, at which point the ternary cells agree. Otherwise couple
their ternary coordinates identically. The real multiplier
$3^Q2^{-n_+}$, $Q$ the number of ones, is at most
$2^{-\ell-c n^{3/4}}$ with probability tending to one by the
binomial tail for some $c>0$. Thus the real outputs differ by
$o_{\Pr}(2^{-\ell})$. The stationary output falls in a boundary
strip of width $o(2^{-\ell})$ around this grid with probability
$o(1)$ by its integrable real density, first restricting to a
bounded interval. This gives the required cell coupling.

For the second claim, outside words of total probability $o(1)$
the number of ones at $n_-$ is at most $m$, and the real multiplier
at least $2^{-\ell+c n^{3/4}}$. Each such word carries the box
to the product of one trit cylinder and a uniform real interval
of that multiplier's length. Cell averaging preserves its trit
part and costs $o(1)$ of its mass in the real coordinate by
the two boundary intervals. This proves (5).

Finally $\|P^{n_+}g-P^{n_+}h\|_1=o(1)$ by the fixed-density
mixing in [Collisions §1][col]. Apply (2), (5) and contraction
of $\Pi$ in $L^1$ to get the first line of (1). Under the
$q_{\ell,m}$ law the ratio $P^n h/q_{\ell,m}$ converges in
probability to one by that first line. Under the same law
$P^n h/\sqrt n$ converges in distribution to $M$ by total
variation and Collisions. Since $q_{\ell,m}$ is constant on
the cells, its distribution at the original sample is identical
to that under its own density. This proves (1).
