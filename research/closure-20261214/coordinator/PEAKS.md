# The largest balanced fibre on a moving interval

**Proposed written theorem, with stated inputs.** A single parity grade and a maximum instead of a sum recover the density of the largest escaping component when there are no extra cycles. In the presence of even one extra cycle this same statistic tends to infinity. The statistic itself has no phase averages, subsequence choices, survival weights, component labels or tests for a return to 1. Its upper bound tending to zero remains open.

## Statement

Use the shortcut $T$ and $Q_j$ counting odd departures. Set
$$
 \nu=\log2-\tfrac12\log3,\quad
 P_g=4^{-g}{2g\choose g},\quad
 M_g(y)=\frac1{P_g}\sum_{\substack{x\ge1\\T^{2g}x=y,\ Q_{2g}(x)=g}}\frac1x.
$$
Take any integer $Y=Y_g\to\infty$ with $Y_g=o(\sqrt g)$, for example $\lfloor g^{1/4}\rfloor$. Form just
$$
          Z_g=\max_{3\le y\le2Y}\min(1,y/Y)\,M_g(y).              \tag{1}
$$
The sum is finite since $x\le (4/3)^g y$. If $d_C$ denotes natural density of a component on all positive integers, then
$$
 \lim_g Z_g=
 \begin{cases}
  +\infty,&\text{there is an extra positive cycle},\\
  \nu\max_{C\ {\rm escaping}} d_C,&\text{otherwise},
 \end{cases}                                                       \tag{2}
$$
where the empty maximum is zero. Every nonempty component has positive density under the inputs below. In particular a zero lower limit suffices for Collatz. The contrast with [BLOCKS](BLOCKS.md) is that we keep **reciprocals**, so a cycle can accumulate repeated visits without geometric damping, and we take one heaviest endpoint. Both tests inspect just the central grade.

A more precise uniform statement applies to the **nonperiodic** endpoints, even when extra cycles exist. For each escaping component $C$ fix the least start $v_C$. Write $R_j(x)=2Q_j(x)-j$. Uniformly on nonperiodic $y\ge H_g$ for any $H_g\to\infty$,
$$
 M_g(y)=
 \sum_{C\ {\rm escaping}}\nu d_C
 \sum_{j\ge0:T^jv_C=y}
      \exp\left(-\frac{R_j(v_C)^2}{4g}\right)+o(1).              \tag{3}
$$
At most one summand is present. There is no upper cutoff on $y$ in (3). In particular a persistent normalized peak at a large nonperiodic endpoint must sit exactly on one of finitely many fixed escaping paths. This statement permits arbitrarily long finite excursions.

## Inputs

We use [PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md), including its localized signed trit estimate and dependencies. We take those proposed estimates as inputs rather than rechecking them here. The constant $\nu$ and densities use that note's shortcut conventions. Related results are [PR 237, TARGET](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TARGET.md) for a general bound at one nonperiodic target and [PR 231, UNCORRECTED](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/UNCORRECTED.md) for the sum across all clocks at fixed odd count.

Here are the exact assumptions used. Set $D_t=22t-35Q_t$. A record at time $t$ means $D_t>D_i$ for every $0\le i<t$, including the empty record at time zero. For $u\ge3$, put
$$
 V_u(t,k)=\sum_{\substack{T^t x=u,\ Q_t(x)=k\\t\ {\rm a\ record}}}u/x,
 \qquad K(t,k)=2^{-t}{t\choose k},
$$
using zero outside valid grades. Uniformly in $u,t,k$,
$$
          V_u(t,k)=\lambda_u K(t,k)+O((t+1)^{-1}),\qquad
                 \lambda_u\asymp{\bf1}_{3\nmid u}.               \tag{4}
$$
For $E=\{u\ge3:D_i(u)\le0\text{ for all }i\ge1\}$ and each component $C$ disjoint from the basin of one, use
$$
               \sum_{u\in E\cap C}\lambda_u/u=\nu d_C>0.          \tag{5}
$$
The quantitative lower bound in (4) gives positivity at a unit root. If desired for (5), positivity of each component also follows from the predecessor density theorem at any fixed unit in it.

## Decomposition

Call a length $j$ from $u$ admissible when $D_i(u)\le0$ throughout $1\le i\le j$. Cut each path in the sum for $M_g(y)$ at the **first** maximum of $D$ over all its dates including both ends. The prefix is a record and the remainder admissible. Conversely these conditions give exactly this cut. Since $D_{2g}=9g$, the length $t=2g-j$ of the prefix is at least $9g/22$. For all $y\ge3$ we have the exact identity
$$
 M_g(y)=\sum_{\substack{u\ge3,\ 0\le j\le 2g\\
             T^j u=y,\ j\ {\rm admissible}}}
          \frac{V_u(2g-j,g-Q_j(u))}{u P_g}.                      \tag{6}
$$
The restriction $t\ge9g/22$ is automatic on nonzero terms. In particular (4) gives an absolute $O(1/u)$ for each term.

For nonperiodic $y$ each $u$ can occur at most once. In an octave $U\le u<2U$, take $r=\lfloor(\log_2 U)/2\rfloor$. Those with $j<r$ number at most $\sum_{j<r}2^j$ by the number of inverse branches. The others have $Q_r(u)\ge22r/35$, which selects at most $3^r2^{-22r/35}$ parity words by summing $2^{Q_r}$. Each word selects one class modulo $2^r$, giving $O(U^{1-\delta})$ values altogether for some $\delta>0$. Consequently for nonperiodic $y$,
$$
       \sup_{g,y} M_g(y)<\infty,\qquad
       \text{contribution of }u>B\text{ in (6)}\ll B^{-\delta}.   \tag{7}
$$
The last estimate also applies to the corresponding sum of $1/u$ without any bound on the date. Likewise $\sum_{u>B,\ u\in E}1/u\ll B^{-\delta}$, using the same parity bound.
## Uniform profile and cycles

For a nonzero valid binomial term in (6), its displacement from twice the central count is $-R_j(u)$, with $R_j(u)\ge9j/35$ by admissibility. The elementary binomial estimate gives, uniformly on these admissible paths with $t\ge9g/22$,
$$
 \frac{K(2g-j,g-Q_j(u))}{P_g}
             =\exp(-R_j(u)^2/(4g))+o(1).                        \tag{8}
$$
Indeed for $j\le A\sqrt g$ this follows by Stirling uniformly for fixed $A$. Beyond that cutoff the Gaussian upper bound $K(t,k)\ll (t+1)^{-1/2}\exp(-c(2k-t)^2/t)$ makes the ratio $O(\exp(-c' A^2))$. The Gaussian on the right is also negligible at invalid grades, at shorter prefix lengths, or at $j>2g$. The error from (4) divided by $P_g$ is $O(g^{-1/2})$ per valid pair. By (7) this proves the same uniform formula with each contribution in (6) replaced by $\lambda_u/u$ times the Gaussian, and the restriction $j\le2g$ removed.

Now fix $B$. Of the finitely many $u\le B$, a point outside $E$ admits only finitely many dates. A point with bounded orbit has only finitely many images. Hence as $H_g\to\infty$ only escaping $u\in E$ among these finitely many origins can occur. Their forward tails in each component coincide with the tail from $v_C$. Beyond finitely many endpoints, the displacement $R_j$ computed from any of them differs from that for $v_C$ by a fixed additive constant. The resulting error in the Gaussian is $O_B(g^{-1/2})$ by its derivative. Thus each component represented among the finitely many roots contributes its restricted sum from (5) times the Gaussian in (3), uniformly for $y\ge H_g$. Let $B$ tend to infinity using both tail bounds in (7). This proves (3). No uniform time to reach the common tail is required.

For an extra cycle, take its minimum $m$. For every $j$ the path from $m$ is admissible. Indeed $m>200$ and
$$
  m\le T^j m\le m(3+1/200)^{Q_j(m)}2^{-j},
       \qquad (3+1/200)^{22}<2^{35}.
$$
Moreover $m$ is a trit unit since a cycle contains an odd departure and is carried thereafter through units. Take in (6) just $u=y=m$ and the dates $j\le\sqrt g$ that are multiples of the shortcut period. By (4) and (8) each contributes at least a fixed positive multiple of $1/m$ for large $g$. Therefore $Z_g\gg_m\sqrt g/Y\to\infty$.

In the absence of an extra cycle all endpoints in (1) are nonperiodic. The part $y\le\sqrt Y$ is negligible by (7). The rest has upper limit at most the second line of (2) by (3). For a fixed escaping component take the first visit from $v_C$ to $[Y,\infty)$. For large $g$ the endpoint is at most $2Y$, and the date is at most $Y$ by distinctness of the preceding positive states. Hence the Gaussian in (3) tends to one. This proves the lower bound. A nonempty collection of positive component densities has a largest member by summability.
## An elementary one-sided version for both failures

The following implications do not depend on (4), (5) or any positive lower bound for trit cylinders. Take the computable $b_g$ of [BLOCKS](BLOCKS.md). For a fixed odd trit unit $z$, the inverse paths of $k$ odd steps and total clock $s$ ending at $z$ have
$$
               \sum 1/x\ \ge\ D_{k,s}(z)/z
$$
since $3^kx\le2^s z$ on each of them. For parameters in the defining central window, $\pi_k(s)\gg P_g$ by the binomial local estimate.

* If an escape exists, fix an odd unit $z$ on it. Take the first crossing of $Y$ along the shortcut path from $z$. It takes $t\le Y$ steps, and the departure that crosses is odd. If necessary take the first crossing along the **odd map instead**, to ensure an odd terminal state. In the latter convention the first crossing uses $j\le Y$ odd steps, the odd endpoint $y$ lies between $Y$ and $2Y$, and the total clock satisfies $t\le 2j+\log_2 z$ since $2^t y\le4^j z$. Thus $k=g-j,\ s=2g-t$ are in the central window for all large $g$. Prepending all these paths to $z$ gives $Z_g\gg_z b_g$. In fact $Z_g\ge(1/2-o(1))b_g/z$.
* If an extra cycle exists, fix its minimum $m$ and an odd noncyclic unit predecessor $z$ of $m$ under the odd map. Such a predecessor is given by the side gaps in BLOCKS. Follow $z\to m$ by $i$ full laps for $0\le i\le c_m\sqrt g$ with $c_m>0$ small enough. The missing odd and shortcut counts $k,s$ are in the central window in every case. Prepend all the paths just described. The resulting starting sets for distinct $i$ are disjoint, since the first entry into the cycle occurs immediately after the marked $z$. This gives $Z_g\gg_m b_g\sqrt g/Y$.

Consequently the explicit inequality $Z_g<b_g/\log g$ at arbitrarily large $g$ suffices for full convergence, even without importing either analytic input. The inequality itself is open.

[peak_check.py](peak_check.py) compares (6) with direct iteration on all $1\le g\le 15$, $3\le y\le 30$, including the exact reciprocal sums and the partition of 918 starts counted with multiplicity across dates.
