# At the central deadline a rank lower bound holds even under convergence

**PROPOSED, SOURCE-QUALIFIED.** This extends the tightness argument of [LATE](LATE.md) to the central distribution. The conclusion about rank at the central deadline does **not** assume that there is a failed start. It is conditional on the upstream written analytic inputs.

## 1. Statement

Use the shortcut map and timing convention of [LATE](LATE.md), $L=\ln X$, $\nu=\ln2-\tfrac12\ln3$, $\mu=\nu/\ln2$, $\gamma=\log_2 3$, $\sigma=\ln3/(2\nu^{3/2})$. Write $H(v)=[\tau(v)<\infty]$, let $p$ be its ordinary natural density, and set
$$
       M_z(v)=[\tau(v)\le L/\nu+z\sigma\sqrt L].
$$
For a nonnegative weight $w$ on $XI$ satisfying hypotheses 1–3 of [Coarse §1][C] in degree one with $P_1(v)=v$, the claim is
$$
   \frac1X\sum_{v\in XI}w(v)\big(M_z(v)-p\Phi(z)\big)=o(1)         \tag{1}
$$
for each fixed real $z$, where $\Phi$ is the standard normal distribution function.

Assume the sources in [LATE §§1–2](LATE.md), including the one-arm cell and landing argument, [Coarse §3][C] for the correction, and [PR 230, Spectrum (1)][S]. The ordinary inputs about hitting 1 are supplied by [ROOTS §§1–2](ROOTS.md). The cutoff and truncated-Gaussian argument below follow [PR 239, Products §4][P], which treats two factors and also a signed weight. Here we isolate the argument for a general **positive** weight under the three hypotheses of Coarse. The changes of support and the analytic-rank and information tests occur outside that argument. Merely applying its final assertion to a moving timed mark would be unjustified.

## 2. Keeping the grade in the landing comparison

If the total mass is $o(X)$ there is nothing to prove. Otherwise work along a subsequence on which the mass is at least a fixed multiple of $X$. Use the corrected density $w^\circ$ and cell size $h$ of [LATE §2](LATE.md), first with one fixed sufficiently small $\kappa>0$. All probabilities below are normalized on the retained complete cells under this law. Write $a=\lfloor\kappa L/\ln2\rfloor$ and $q_*=(L-a\ln2)/(2\nu)$.

The coupling in [LATE §2](LATE.md) can be made to a rounded normal integer $Q$, independent of the chosen cell, with pre-rounding mean $q_*$ and variance
$$
                     L v_\kappa,\qquad
                 v_\kappa=\frac{1-\kappa}{4\nu\mu^2}.
$$
Indeed first couple to its bin as there, then draw $Q$ within that bin by its own conditional law. For a representative $v_0$ of the cell set
$$
 i_Q=\lfloor\log_2 v_0+\gamma Q-a\rfloor+1,\qquad
 y_Q=\left\lfloor 2^{a-1+\{\log_2 v_0+\gamma Q\}}\right\rfloor .
$$
The same simultaneous joining event applies to the representative of **every** grade in the bin. Hence, except for an error of arbitrarily small probability in the limit for fixed $\kappa$,
$$
               H(v)=H(y_Q),\qquad \tau(v)=i_Q+\tau(y_Q).            \tag{2}
$$
The order of limits is first $X\to\infty$ with a fixed window and bins, then bin widths to zero and the window to infinity. The joint law of the cell and $Q$ is always exactly the product law. We may use (2) to compare any bounded expectations involving these variables up to the stated errors.

For every $Q$ the representative $y_Q$ under the cell marginal has point probabilities $O(2^{-a})$ on $[2^{a-1},2^a)$, with an absolute bound uniform in small fixed $\kappa$ for large $X$. This is the inverse image estimate of [LATE §2](LATE.md). By the ordinary clock, for $D$ large the probability on hits of
$|\tau(y_Q)-a/\mu|>D\sqrt a$ is arbitrarily small, uniformly in the iterated limit $X\to\infty$ then $\kappa\downarrow0$. Since
$$
     i_Q+a/\mu=L/\nu+\gamma(Q-q_*)+O(1),                            \tag{3}
$$
the expectation of $M_z(v)$ differs by $o(1)$ in that iterated limit from
$$
         \mathbb E\left(H(y_Q)
                  [\gamma(Q-q_*)\le z\sigma\sqrt L]\right).        \tag{4}
$$
In detail, first fix $D$ to control the clock tail. The remaining disagreement can only occur in a band of width $O(D\sqrt a+1)$ about the grade threshold in (4), with rounded Gaussian probability $O(D\sqrt\kappa+L^{-1/2})$. Then take $\kappa$ small. This comparison never requires the residual clock to be independent of $Q$.

## 3. The truncated Gaussian still averages the label

Write $r_q=\Pr(Q=q)[\gamma(q-q_*)\le z\sigma\sqrt L]$ and $R=\sum_q r_q$. The rounded mass sequence is unimodal, and the upper cutoff preserves that property. Thus $\sum_q|r_q-r_{q-1}|\ll L^{-1/2}$ with a bound uniform in small $\kappa$. Summation by parts gives
$$
       \left|\sum_q r_q e(qt)\right|
                   \ll \min(1,1/(\sqrt L\|t\|)).
$$
Use $F(u)=H(\lfloor 2^{a-1+u}\rfloor)$ on $0\le u<1$ and extend periodically. Its mean tends to $p$ by ordinary density and partial summation. We claim
$$
         \left\|\sum_q r_q F(\,\cdot+q\gamma)-pR\right\|_2
                 \longrightarrow0                                  \tag{5}
$$
on the circle, in the same iterated limit. Indeed, for fixed $A_0\ge1$ the nonzero frequencies $\ell$ with $\|\ell\gamma\|\le1/(A_0\sqrt{a-1})$ contribute $O(1/A_0)$ to the limiting squared norm by [Spectrum (1)][S]. On the others the squared multiplier is $O(A_0^2 a/L)$. Parseval bounds their combined contribution by $O(A_0^2\kappa)$. Take $\kappa$ small first and then $A_0$ large.

The squared profile in (5), pulled back by $u=\{\log_2 v\}$ on $XI$, has uniform real mean tending to zero because this change of variables has bounded density and boundedly many wraps. Its total variation is $O(2^a)$ as $F$ has that variation, the $r_q$ are nonnegative with sum at most one, and squaring is Lipschitz on bounded intervals. Replacing the squared profile by the supremum on each cell therefore costs $O(2^a h/X)=o(1)$ in normalized real mean. The uniform cell upper bound now gives (5) for the representatives $v_0$ as well, just as in [Coarse §5][C]. Applying it to (4) gives $pR+o(1)$. Finally $\gamma^2 v_\kappa=(1-\kappa)\sigma^2$, so $R$ tends to $\Phi(z)$ in the iterated limit.

## 4. Return to the original law

For clarity, domination alone does not remove $w^\circ$ in a centered limit theorem. Along a further subsequence use the nested scales $\kappa_j=\kappa_*(A+4)^{-j}$ of [Coarse §3][C], where $A$ is the coefficient in its oscillatory hypothesis. That argument gives
$$
        \lim_{j\to\infty}\limsup_X
             X^{-1}\sum_{v}|Sw(v)-E_h w(v)|=0.
$$
Here $S,E_h$ depend on $j$ as in [LATE §2](LATE.md). The mass of $w^\circ$ is $O(X)$ with uniform constant, so the centered limit proved above holds with normalization $1/X$. The constant background $C_0$ has the same centered limit by [ROOTS (3)](ROOTS.md), also on any fixed positive interval by subtraction. The incomplete cells cost $o(X)$ mass. Subtract the background and the vanishing correction. The expression left is independent of $j$, proving (1) by subsequences.

## 5. Consequence for analytic rank

For the four-factor law of [the original note](../Collatz-Analytic-Rank.md), or the sparse supports in [SPARSE](SPARSE.md), take the unrestricted and the rank-selected weights there. Using the direct translation identity of [BIAS](BIAS.md) and the elementary oscillatory estimates of [SPARSE](SPARSE.md), (1) gives for every binary $B$ of analytic rank $o(\log X)$
$$
 \Pr(B\ne M_z(V))=p\Phi(z)+(1-2p\Phi(z))\,\mathbb E B+o(1).
$$
In particular at $z=0$ the best constant guess has error $p/2$, positive by [ROOTS](ROOTS.md). Beating it by any fixed positive amount requires analytic rank $\Omega(\log X)$ by subsequence contradiction. **Even if $p=1$**, no such selector predicts the central hit bit with success exceeding $1/2$ by any fixed amount. In contrast, $8\ln X$ lies beyond this window and its late errors on hits vanish. The rank conclusion concerns the one-hot multilinear extension only. It supplies no circuit lower bound or P-completeness result.

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md

[P]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/PRODUCTS.md
