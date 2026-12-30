# How much of each moving spatial window is uniform?

**Explore · PROPOSED.** Use the binary shortcut T and
two-sided parity convention of [Normal](Normal.md).
Here the measure varies with the size of the window.
The endpoint weights in that argument can be obtained
from finite conditional probabilities. All entropies
are in bits.

## 1. A bound by the ratio of two entropies

Let $\mu_N$ be any sequence of T-invariant probability
measures on the binary integers converging weakly to an
**ergodic** limit $\mu$ of positive entropy h. For example,
repeat a finite parity word periodically and sample the
phase uniformly. No ergodicity of the approximating laws
is required. Let $H_{N,r}$ be the entropy of a block of
r parity letters. Suppose $L=L_N\to\infty$ and
$$
        \liminf_N\big(H_{N,L+k}-H_{N,L}\big)\ge k h'
                           \qquad(k\ge1\text{ fixed})              \tag{C116}
$$
for some $0<h'\le h$. Draw $W\sim\mu_N$ and consider
the random probability measure
$$
          R_N=\frac1L\sum_{m=1}^L\delta_{W/2^m\bmod1}.
$$
In **every subsequential distributional limit R**,
$$
        \boxed{\quad \mathbb E\,u(R)\ \ge\ h'/h,\qquad
 u(\rho)=\max\{u\ge0:\rho\ge u\operatorname{Leb}\}.\quad}         \tag{C117}
$$
In particular when $h'=h$, $R_N$ converges in probability
to Lebesgue measure. The same conclusions hold when W
is sampled **conditional on oddness**. The expectation
in (C117) is taken after extracting a uniform component
of the random measure. A uniform component of the same
size in the average alone would be a weaker conclusion.

## 2. Proof

Fix $0<c<h'$ and a large fixed k. In the two-sided parity
process use an indicator $b_m$ equal to one when the
conditional probability of the realized k-block ending
just before m, given the L letters immediately preceding
that block, is at most $2^{-ck}$. The indicators are
stationary translates, and
$$
  \liminf_{k\to\infty}\liminf_{N\to\infty}\mathbb E b_0
                             \ \ge\ \frac{h'-c}{h-c}.             \tag{C118}
$$
Indeed let $P_{N,k}$ be the unconditional law of that
block, and I minus the binary logarithm of its realized
conditional probability. Then
$\mathbb EI=H_{N,L+k}-H_{N,L}$.
For each value of the past, the expectation of the
positive part of $I+\log_2 P_{N,k}(\text{block})$
is bounded by an absolute constant. The tail above t
is at most $2^{-t}$ by summing over blocks with
conditional probability below $2^{-t}$ times the
unconditional one. Consequently
$$
 \mathbb E I\le ck(1-\mathbb E b_0)+hk\mathbb E b_0
  +\mathbb E\left|-\log_2 P_{N,k}(\text{block})-hk\right|+O(1).
$$
For fixed k the absolute-deviation expectation converges
by finite-block convergence and continuity, using zero
contribution for zero probabilities. For the limit law
it is $o(k)$ by the entropy theorem. To see this directly,
the block surprise conditional on the whole past is
a sum of k translates of the integrable one-symbol
surprise with mean h, so divided by k it tends to h in
$L^1$ by the ergodic theorem. The mean difference of
unconditional and conditional surprises is
$H_{\mu,k}-kh=o(k)$, and the negative part of that
difference has bounded mean by the same tail argument.
This proves (C118).

At heights $k<m\le L$, conditioning on the L letters
before the block fixes all parities from date zero
through date $m-k-1$. The proof of Normal (C112) thus
holds with exactly this finite conditioning. Stationarity
gives (C111) as before. The second moment in (C114),
using also its even-frequency modification in Normal §6,
gives for fixed nonzero integer a
$$
 \mathbb E e_0\left|\frac1L\sum_{m=1}^L
         b_m\mathrm e(aW/2^m)\right|^2
                  \ll_a 2^{-ck/2}+2^k/L                          \tag{C119}
$$
once $k>v_2(a)+2$. Here $e_0$ is the first parity
letter and $\mathrm e(t)=\exp(2\pi i t)$.

Choose k tending to infinity sufficiently slowly with
N that $2^k/L\to0$ and the lower bound in (C118)
holds along the diagonal up to $o(1)$. This is possible
by the two successive lower limits. Then (C119) gives
vanishing of the weighted nonzero coefficients in
probability on the odd event, and also unconditionally.
For the latter claim apply (C119) at each of a fixed
number H of preceding dates. The coefficients at
successive dates for frequencies $3^{e_0}a$ and a
respectively differ by $O_a(1/L)$ by the last formula
in Normal §4 and the shift of the weights. Only finitely
many frequencies occur for fixed H. The chance that
none of those dates is odd tends as N grows to the
corresponding probability under $\mu$, which goes to
zero with H by ergodicity.

Let $B_N=L^{-1}\sum_{m=1}^L b_m$. For odd sampling we
also have
$$
       \mathbb E[e_0 B_N]-(\mathbb E e_0)(\mathbb E B_N)\to0.
$$
Indeed shifting $B_N$ by one changes it by at most
$1/L$. Average the first factor over H consecutive
dates with cost at most $H/L$. Its mean absolute
deviation from the mean tends for fixed H to the one
under $\mu$, which goes to zero as H increases.

Pass along the proposed subsequence and further to
joint limits of $R_N$ and the submeasure with the
weights $b_m$ inserted. These random measures take
values in compact metrizable spaces. Domination is
closed and the limiting submeasure has all nonzero
Fourier coefficients zero almost surely by (C119)
and the transfer above. Its expected mass is at least
$(h'-c)/(h-c)$ for either sampling rule. It is a random
multiple of Lebesgue measure, proving the same lower
bound for $\mathbb E u(R)$. The maximum defining u is
upper semicontinuous by closedness of domination.
Let c decrease to zero to obtain (C117).

## 3. Polynomial-height ordinary segments

For comparison with [PR 266, Columns][columns] let
$x_0,\ldots,x_{N-1}$ be a segment of distinct positive
shortcut iterates at most $N^B$ for fixed B. Put
$n=\log_2 N$. Repeat their parity word cyclically and
take a uniform position. This gives a stationary law
$\mu_N$ via the parity bijection. Assume along a
subsequence that these laws have an ergodic limit of
entropy h. Then $h\ge1/B$. For
$L\to\infty$, $L/n\to\tau<\min(B,1/h)$, (C117)
applies to the actual ordinary states with
$$
             \frac{h'}h=\frac{1/h-\tau}{B-\tau}.                 \tag{C120}
$$
In particular at minimal entropy $h=1/B$ we get full
equidistribution in probability for each such $\tau$.

Indeed for $K=\lceil Bn\rceil+1$ the length K parity
words at positions with no wrapping are distinct,
since each determines the ordinary state modulo
$2^K$. Hence $H_{N,K}\ge n-o(1)$ by conditioning
on no wrapping. By block subadditivity and convergence
of every fixed block distribution,
$\limsup_N H_{N,r_N}/r_N\le h$ for every diverging
$r_N$. This gives the lower bound on h. Concavity of
block entropy in length gives for fixed k
$$
 \frac{H_{N,L+k}-H_{N,L}}k\ge
 \frac{H_{N,K}-H_{N,L}}{K-L}
                 \ge\frac{1-h\tau}{B-\tau}-o(1).
$$
Only $O(L)$ positions wrap in the windows at issue,
which is negligible also on conditioning on oddness.
Thus the same limit conclusion applies to the actual
ordinary values. The ergodic-limit assumption and
the equality $h=1/B$ in the full conclusion are
additional hypotheses. We have no proof of either
for a counterexample segment.

[columns]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/orbit-sums/Columns.md
