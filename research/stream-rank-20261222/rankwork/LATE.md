# From the unweighted first-hit clock to four-factor tables

**PROPOSED, SOURCE-QUALIFIED.** This proves the separate four-factor late-time hypothesis in [the analytic-rank proposal](../Collatz-Analytic-Rank.md) from specific ingredients of the existing one-dimensional arguments. It does not audit those analytic inputs. It also isolates a sufficient condition involving just a one-sided predictor, for which no clock input is needed.

## 1. Statement and source boundary

Use $T(2z)=z,\ T(2z+1)=3z+2$ on positive integers. Write $\tau(v)=\inf\{j\ge0:T^jv=1\}$ with $\inf\varnothing=\infty$, $H(v)=[\tau(v)<\infty]$, $L=\ln X$, $\nu=\ln2-\tfrac12\ln3$, $\mu=\nu/\ln2$ and $\gamma=\log_2 3$. For independent uniform integers $U_i\in[N,2N)$, $1\le i\le 4$, let $X=N^4$ and $V=\prod_i U_i$. Then

$$
 \lim_{D\to\infty}\limsup_{N\to\infty}
 \Pr\big(H(V)=1,\ |\tau(V)-L/\nu|>D\sqrt L\big)=0.                 \tag{1}
$$

In particular any deterministic deadline $L/\nu+\omega(\sqrt L)$ works in the finite analytic-rank test, including $\lceil 8\ln X\rceil$ since $1/\nu=6.9521\ldots$ (rounded down to four decimal places). This is an **absolute** probability among sampled tuples. No conditioning on a positive hitting probability is needed. No estimate is asserted for one exceptional input.

The proof uses these written inputs with their dependencies.

* [PR 237, All Products][A] proof of hypotheses 1–3, degree one, and [Coarse][C] §§2–5 up to and including the conditional single-arm landing grades. The hypotheses on the product law are also proved directly in [SPARSE §4](SPARSE.md). Only the positive cell law is needed. This is stronger than assuming just the final mean statement in Coarse.
* [PR 237, Curves §5][V] or [PR 237, Mergers §3 (4)][M] for the aligned mixed-family coupling. Below we detail why the grade identity is unnecessary and why the date identity holds in this use.
* [PR 230, Coalescence §3][T] for the ordinary first-hit clock on uniform integer octaves on hits, itself citing [PR 215, timed floors][F]. Alternatively [ROOTS §§1–2](ROOTS.md) derives this clock and the needed density entirely from PR 231 record cones. Either route concerns only a single site, 1, and has no product restriction.

The argument uses the same landing device as [PR 239, Products §4][P]. The simplification for (1) is that a single corrected cell law **dominates** the input law. There is no subtraction of signed errors, no spectral estimate, no small-scale limit for the cell parameter and no product-specific clock theorem in the hypotheses.

## 2. Proof

Let $w(v)=X\Pr(V=v)$ on $XI$, $I=[1,16]$. By [SPARSE §4](SPARSE.md) this is an admissible degree-one weight with $A=7$ in the notation of [Coarse §1][C]. The original [All Products][A] proof also gives admissibility with $A=13$. The same argument below works for any such weight on a fixed positive interval with $\sum_v w(v)\asymp X$.

Fix one sufficiently small $\kappa>0$ among the scales of [Coarse §3][C]. Put

$$
 h=2^{\lfloor((1-\kappa)L-\sqrt L)/\ln2\rfloor},
 \qquad a=\lfloor\kappa L/\ln2\rfloor .
$$

Use complete dyadic $h$-cells inside $XI$. The end cells have $O(h/X)=o(1)$ total probability by the interval upper bound. Let $E_h$ average on an $h$-cell and $S$ average the first $\lfloor X^{1-(A+1)\kappa}\rfloor$ nonnegative translates with zero extension. The interval bound gives $Sw\ll1$, $E_hw\ll1$. Take the fixed background $C_0$ in [Coarse][C] larger than $1+\sup Sw$. Then on the retained cells

$$
        w^\circ=C_0+w-Sw+E_h w\ \ge\ 1+w .
$$

Its total mass is comparable to $X$ and each cell has mass comparable to $h$. Thus its normalized law dominates the restricted raw law up to a fixed factor. The conditional array and path arguments for this law in [Coarse §§3–5][C] use those bounds, the unconditional path inputs, the oscillatory hypothesis on the tested frequencies and the cancellation of $w-Sw$ on slowly varying phases. Orthogonality across a sequence of cell scales is only needed to remove a correction in a signed average, which is unnecessary here. All remaining probabilities in the proof are for this one positive corrected law unless specified.

Let $Q_j$ be the number of odd departures in steps $0,\ldots,j-1$. Stop the first time $i$ that $3^{Q_i}2^{-i}v<2^a$, and write $q=Q_i$, $q_*=(L-a\ln2)/(2\nu)$. [Coarse §§2,5][C] gives, apart from probability tending to zero,

$$
 i=\lfloor\log_2 v+\gamma q-a\rfloor+1,\qquad
 |T^iv-3^q2^{-i}v|\le L^C .
$$

The identity for $i$ uses a final halving at first crossing. The full orbit through landing stays above one, since the affine correction is nonnegative and the linear part at the crossing is at least $2^{a-1}$. The law of $(q-q_*)/\sqrt L$ given the $h$-cell converges in mean on every fixed finite interval partition to the corresponding centered normal law of variance $(1-\kappa)/(4\nu\mu^2)$. In particular finitely many bins of width at most $\eta$ in a fixed bounded window can be coupled to their ideal probabilities independent of the cell with $o(1)$ total cost. The window may first be chosen to make the tail arbitrarily small.

For each bin take the least grade $q_0$ in it. At a fixed point $v_0$ of a cell use

$$
 i_0=\lfloor\log_2 v_0+\gamma q_0-a\rfloor+1,\qquad
 y_0=\lfloor3^{q_0}2^{-i_0}v_0\rfloor .
$$

The representative and all candidates in the cell and bin join at a common absolute date, outside a set of **cells** of probability $O(\eta/\sqrt\kappa)+o(1)$ per bin. To see the date issue explicitly, take $i_{\max}$ the largest crossing date in the bin and cell and $z=\lfloor3^{q_0}2^{-i_{\max}}v\rfloor$. For all candidates of grade $q'$ and crossing date $i'$ the states are of the form

$$
 2^{i_{\max}-i'}3^{q'-q_0} z+c,\qquad
      |c|\le\exp O(\eta\sqrt L+\log L+1).
$$

The scaled variation over a cell at the baseline is $O(2^a h/X)=o(1)$. Taking $i_{\max}-i'$ actual steps leaves the same absolute date for all members. The remaining mixed-family bound is exactly the one used in [Curves §5][V] and [Mergers (4)][M], with an additional $\lfloor a/3\rfloor$ steps. The cellular estimate transfers since the event is a union of cells. Even by halving alone each candidate stays above one through this comparison. Hence
$\tau(v)=i_0+\tau(y_0)$ with the convention for infinity, outside these errors and the discarded paths. We only use equality of the absolute dates. Conditional grade convergence weights the bad-cell cost by the corresponding normal bin probability **before** summing it.

For each fixed $q_0$ the law of $y_0$ under the cell marginal is bounded by a constant times uniform on $[2^{a-1},2^a)$ independently of $q_0$. Each inverse image occupies boundedly many intervals of length $O(X2^{-a})$, the cell probability is $O(h/X)$ and $h=o(X2^{-a})$. The ordinary first-hit input [Coalescence §3][T] or [ROOTS §2](ROOTS.md) therefore gives on hits

$$
                   \tau(y_0)=a/\mu+O_{\Pr}(\sqrt a).
$$

This absolute tail estimate also transfers to a bin chosen independently of the cell and then to the actual bin by the same coupling. Since $i_0=(L-a\ln2)/\nu+O_{\Pr}(\sqrt L+1)$, the claim follows. Formally take a fixed window and bins, pass to the upper limit in $N$, then decrease the bin width and enlarge the window. The clock tails and the bin cost can be made arbitrarily small with $\kappa$ still fixed. Finally use domination to return to the raw product law. This proves (1).

## 3. The one-sided direction costs less

Assume the ordinary density and positive-weight transfer inputs of [BIAS §2](BIAS.md). The translation identity there removes the need for a partition-rank comparison. For any binary $B_N$ of analytic rank $o(\log X)$ these inputs give

$$
            \Pr(B_N=1,H(V)=0)=(1-p)\mathbb E B_N+o(1),             \tag{2}
$$

where $p$ is the natural density of the basin of 1. If $M_N$ records hitting by **any** chosen finite deadline (even tuple-dependent), then $M_N\le H(V)$. Consequently

$$
 \liminf\mathbb E B_N>0,\qquad
 \Pr(B_N=1,M_N=0)=o(1)
 \quad\Longrightarrow\quad p=1 .
$$

A subsequence suffices. There is no need to predict all hits or to control the deadline on any unselected inputs. Under the positive-density-of-each-component input, this forces universal convergence. This **sufficient** direction needs none of §2 of the present file. Conversely if Collatz holds, at the deadline of (1) the all-ones table works, under the inputs for (1). The missing step is a positive-mass certificate on ordinary tuples. The translation identity by itself gives no such certificate.

[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/ALL_PRODUCTS.md
[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[V]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/CURVES.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/MERGERS.md
[T]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/TIMED_FLOOR_AND_CLOCK_CENTRES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/PRODUCTS.md
