# Diffusive separation at the true minimum of every nearby product

**Proposed theorem conditional on stated ray results.** Fix $d\ge2$ independent ordinary inverse odd rays at fixed positive odd ternary units, with the natural law at nonperiodic roots or the canonical law, including at periodic roots. Write $x_{h,i}$ for vertex $i$ of ray $h$, starting at depth zero. For a positive integer $n$, write $a(n)$ for the smallest integer in its entire shortcut orbit and $k(n)$ for the number of odd departures up to its first visit to $a(n)$. These are defined even for an escape.

Fix $B>1$. There exists $\sigma>0$, depending only on $B,d$, with the following property. For $H=e^L$ take **all** choices
$$
 H\le x_{h,i_h}\le H^B,\qquad
        n\in\mathbf Z,\qquad
 \left|n-\prod_{h=1}^d x_{h,i_h}\right|\le H^\sigma .
$$
Put $D=k(n)-\sum_h i_h$. Then for every deterministic set $A_L\subseteq\mathbf Z$ of size $o(\sqrt L)$,
$$
       \Pr\{\text{some choice has }D\in A_L\}\ \longrightarrow\ 0. \tag{1}
$$
In particular
$$
 \lim_{\eta\downarrow0}\limsup_{L\to\infty}
       \Pr\{\text{some choice has }|D|\le\eta\sqrt L\}=0.
$$
Almost surely for all sufficiently large $H$, **every** choice satisfies
$$
        |D|>\sqrt{\log H}/(\log\log H)^{1+\epsilon}                \tag{2}
$$
for any fixed $\epsilon>0$. In (2) the exponent $\sigma$ can be decreased. No restriction is imposed on the destination of any of these integers, the length of its trajectory or the size of its last odd gap.

This uses the clock comparison of [PR 226](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/PRODUCTS_ON_TWO_FIXED_RAYS_REQUIRE_CLOCK_SEPARATION.md), which considered fixed targets, with a gap condition for its strongest estimate. Here the first visit to the actual minimum can end anywhere. To achieve this we use the simultaneous **sum** over parts in [FOREST](FOREST.md), and a power-saving sieve ensuring that the freely chosen minima stay below a small power. The latter requires dimension one of each input law, separate from smoothing of their sum.

## Sparse exceptions to power descent

For each fixed $0<\lambda<1$, the number of $x\in[X,2X)$ with $a(x)>X^\lambda$ is $O_\lambda(X^{1-c})$ for some $c=c(\lambda)>0$. We give an elementary proof, for dyadic $X$, to specify the type of estimate needed.

First let $X=2^b$, $t=b$. Except on $O(X^{1-c_0})$ inputs,
$$
  0.4t\le Q_t(x)\le0.6t,\qquad
  0\le\beta=T^t x-3^{Q_t(x)}2^{-t}x\le X^\delta
$$
for any sufficiently small fixed $\delta>0$, with $c_0=c_0(\delta)>0$. Use the parity bijection and the bounded $3/4$ moment of $\beta$ in [COVER §1](COVER.md). For these inputs $y=T^t x$ lies between $X^{0.6}$ and $X^{0.97}$ for large $X$. On a dyadic block $Y\le y<2Y$ the number of such inputs for any given $y$ is $O((1+\log X)X^{1+\delta}/Y)$, by fixing $Q_t$ and solving the displayed affine relation with the indicated error. 

Induct on the number of times the exponent $0.98$ is multiplied into itself. At exponent one the claim with threshold $X$ follows from the single block, using for instance $\delta=0.01$. Given the bound at exponent $\gamma\le1$ with saving $c$, any good-block input at $X$ failing the bound at exponent $0.98\gamma$ must land in a failing block at exponent $\gamma$, since $Y^\gamma\le X^{0.97\gamma}$. There are $O(Y^{1-c})$ such outputs per dyadic block. The preimage estimate summed over these blocks costs $O((1+\log X)^2 X^{1+\delta-0.59c})$. Choose $\delta<0.2c$ and add the exceptional inputs in the first block. This gives another positive power saving. A finite iteration proves the assertion.

## Passing to all products at once

The outside ray inputs here are as in [PR 226, (6)–(7)](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/PRODUCTS_ON_TWO_FIXED_RAYS_REQUIRE_CLOCK_SEPARATION.md) and [PR 224, two terminal corrections](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md). Specifically for clocks $t_{h,i}$ and limiting positive residuals $L_h$,
$$
 x_{h,i}=2^{t_{h,i}}3^{-i}L_h+O_\omega((2+i)^C),\qquad
               \log x_{h,i}\sim i\log(4/3).
$$
The law of $\log_2 L_h$ is a countable sum of restrictions having, for every fixed $\xi>0$, an interval bound $C_\xi |I|^{1-\xi}$ on each piece, with piece-dependent constants. This follows from the gauge decomposition of PR 224, including the finite-exit partition at periodic roots. Also $Z=\sum_h\log_2 L_h\bmod1$ has an absolutely continuous law, by the same reference for the first two inputs and independence for the rest. The gauge and absolute continuity are only used for the sampled rays.

Take $\lambda=1/(16Bd)$ in the sparse estimate, with saving $c>0$ decreased to be less than $1/2$. Work at integer scales $L$ first. Almost surely eventually all relevant indices and raw clocks are $O_{B,d}(L)$. For any fixed $\xi>0$, at each sufficiently large scale along the sample, a specified tuple of vertices of product $P$ then forces the log residuals into a union of $O_{B,d}((1+L)^{2d})$ boxes of side lengths $x_{h,i_h}^{-1+\xi}$ up to absolute factors. Their centers are determined by the vertices and integer clocks. These boxes form a deterministic cover of the event after allowing the almost sure onset. On fixed pieces of the independent laws their total mass is $O((1+L)^{2d} P^{-1+2\xi})$.

For $P\in[X,2X)$, there are $O(X^{1-c})$ exceptional $n$ in $[X/2,4X)$ with $a(n)>H^{1/8}$ since $(4X)^\lambda<H^{1/8}$ throughout the range. Each permits $O(H^\sigma)$ choices of $P$, and each $P$ has $O_{\xi,d}(X^\xi)$ ordered factorizations into $d$ factors. The last elementary estimate follows by taking the product of $\binom{v+d-1}{d-1}$ over prime powers $p^v\Vert P$, bounded by $p^{v\xi}$ for all large $p$ and by a fixed multiple for each of the finitely many other primes. Thus a dyadic product block costs
$$
                     O((1+L)^{2d} H^\sigma X^{-c+3\xi}).
$$
Choose $\xi<c/8$, $0<\sigma<c/4$. This is summable over $O_{B,d}(L)$ blocks and integer $L$. Borel–Cantelli on each piece, then countable union, shows that almost surely eventually every eligible $n$ has $a(n)\le H^{1/8}$. The argument applies unchanged for the sequence of dyadic $L$ for (2). To cover all real $L$ in (1) one can enlarge $B$ slightly and decrease $\sigma$ when applying the integer-scale exceptional bound to $\lfloor L\rfloor$. The exponent $1/8$ is unchanged.

## The simultaneous obstruction

Let $K_a$ now denote the minimum part in FOREST, and put $r=H^{-1/2}$. The union over $a\le H^{1/8}$ of the circle sets
$$
 \big\{\log_2 a+\log_2(1-R)\bmod1 : R\in K_a\big\}
$$
has $r$-neighborhood of length $O(L^{-1/2})$. Indeed away from $R=0$ the summed neighborhoods in (2) of FOREST apply, because $1-R\ge c_*>0$ and the change of variable has bounded derivative with inverse derivative bounded as well. Near zero it costs only $O(H^{1/8}\sqrt r)$ to include every missing initial interval separately. No bound on the number of minima below an **arbitrary** cutoff after translating their empty marks is claimed.

By the exact finite multiplication formula, $3^{k(n)}2^{-t}n=a(n)(1-R(n))$ for the first minimum raw clock $t$. Since $|\log(n/P)|\ll H^{\sigma-d}$, division by the ray formulas shows for all choices, eventually almost surely,
$$
   \operatorname{dist}_{\mathbf R/\mathbf Z}\!
   \big(Z,\log_2 a(n)+\log_2(1-R(n))-D\log_2 3\big)<r.
$$
Consequently outside the vanishing onset exceptions, the event in (1) puts $Z$ in a deterministic set of length $O(|A_L|/\sqrt L)$. Absolute continuity proves both probability statements. For (2), apply this covering estimate at $L=2^j$ with $B$ doubled, the perturbation exponent correspondingly increased by a factor two (choose it smaller initially), and $|D|\le 3\sqrt L/(\log L)^{1+\epsilon}$. The lengths are summable in $j$. Lebesgue Borel–Cantelli and the law of $Z$ give (2) on all interpolated scales.

This rules out selecting unusually close clocks on fixed independently sampled rays, even when the actual products can be changed additively over a growing interval. A factorization theorem that changes the sampled rays with the scale need not contradict it. The estimate is compatible with convergence of every positive integer.
