# An explicit transition law on sparse progressions

**Proposed, using [Late](LATE.md) and the high-trit estimate of [Renew](../prediction/RENEW.md).** We compute the common law of the exact count and integer state in Late, including the range where the number of steps exceeds the bit length of the free variable. The short-block version is related to [Renewal §§2,4](../flip_audit/RENEWAL.md). The error is in total variation on the pair. In particular this is a sum estimate over exact atoms, with no relative estimate claimed at a rare atom.

Use $T(x)=(3^e x+e)/2$ with $e=x\bmod2$, $Q_n$ counting odd departures, $\gamma=\log_2 3$ and $\mu=1-\gamma/2$. Let $\pi_r$ be the law modulo $3^r$ of
$$
               \sum_{i=1}^r 3^{i-1}2^{-(G_1+\cdots+G_i)}
$$
for independent gaps with $\Pr(G_j=k)=2^{-k}$ for $k\ge1$. These laws are consistent. They are also the stationary laws of the two equally likely affine maps $B\mapsto(3^e B+e)/2$ at the given precision. Reading backwards to the last $r$ ones proves both descriptions.

Take an integer interval $I=[V,V+H)$, $V\ge1$, and a uniform start in a class modulo $M$ satisfying [Late (1) and its prime hypothesis](LATE.md). The following sampler is within $o(1)$ TV of $(Q_n,T^n)$ whenever $r\to\infty$ and
$$
                     \gamma r\le\log_2 H-\mu n-\eta n              \tag{1}
$$
for fixed $\eta>0$.

1. Draw $Q$ binomial with $n$ fair trials. Independently draw $b$ with law $\pi_r$.
2. Draw $y$ uniformly among the **integers** in $3^Q2^{-n} I$ congruent to $b\bmod 3^r$.
3. Return $(Q,y)$. An empty choice in step 2 can return any fixed value.

For example the precision $r$ can diverge arbitrarily slowly. No fixed rate in the progression central limit theorem is needed.

## 1. One short terminal block on a translated interval

Let $l\to\infty$. First consider unrestricted uniform integers in a translated interval $J$ of length $B\ge 2^{(1+\delta)l}$ with fixed $\delta>0$. We allow auxiliary starts at zero. The analogous sampler with $l,J$ holds initially for $K=\lfloor l^{1/8}\rfloor$ trits.

In each complete length $2^l$ block the departure word $w$ is uniform. Discard any excess edge at cost $O(2^l/B)$. For fixed word with count $a$ all starts form a class modulo $2^l$ and the outputs are in one class modulo $3^a$ determined by the offset
$$
                   B_w=T^l x-3^a2^{-l}x .
$$
In fact, on the real interval $3^a2^{-l}J+B_w$ every integer in this class occurs once, with the rational offset reduced using the inverse of 2 at three. One can equivalently start on the original interval, choosing a uniform word at cost $O(2^l/B)$ since the word frequencies differ from uniform by this relative error. Shifting the interval back by $B_w$ costs $O((1+l^4)2^l/B)$ outside $B_w>l^4$, which has probability $O(l^{-2})$ by the square-root moment.

By [Renew §§1–2](../prediction/RENEW.md), jointly with $a$ the residue law modulo $3^a$ changes by $o(1)$ if we retain just its low $K$ trits and redraw the rest uniformly. Discard $a<K$ at exponentially small cost. Drawing a uniform lift and then a uniform integer in it gives a uniform point of the original low class in $3^a2^{-l}J$ up to $O(2^l/B)$ because each lift has $B/2^l+O(1)$ points. The low trits and count can now be replaced by independent $\pi_K$ and binomial variables at cost $O(\sqrt{K/l}+\exp(-cK))$ by the last-$4K$-bit argument in [Renewal §4](../flip_audit/RENEWAL.md). This proves the short-block assertion. Rounding either endpoint of $J$ to an integer costs at most a bounded number of starts and affects the target intervals by at most two sites per residue class. All errors are uniform in translation.

## 2. Combining the count bins

By [Late](LATE.md) we can use the full interval. Use that proof's last $L=\lfloor c n\rfloor$ steps, $t=n-L$, and its bins for $Z_t=(Q_t-t/2)/\sqrt n$ with fixed $R,\xi$. Recalling its §§3–4, up to error with limiting upper bound $O_c(\xi)+O(R^{-2})$ plus arbitrarily small offset error, one may use the independent ideal cell and bin, choose a representative count $g$ in that bin, and start the final block at
$$
                              \lfloor3^g2^{-t} X\rfloor
$$
for a uniform **real** $X\in I$ independent of the bin. Indeed the fractional trits of the cell determine every such floor and the real uniform law loses only the two end cells. For large $n$ one may use the bin of an independent $A\sim\operatorname{Bin}(t,1/2)$ by the ordinary central limit theorem. Assign arbitrary output on overflow. Use $K=\lfloor L^{1/8}\rfloor$.

Given $g$, the floor is uniform on the integer points of $J=3^g2^{-t}I$ up to exponentially small error from its endpoints. Its logarithmic length is at least $\epsilon n+\mu L-O_R(\sqrt n)$, which exceeds $L$ by a fixed linear margin for the chosen $c$. Apply §1. The proposed output now has count $Q=g+W$ with $W\sim\operatorname{Bin}(L,1/2)$ independent. The state kernel given that count uses only $3^Q2^{-n}I$ and $\pi_K$, with no dependence on $g$. Thus one may replace $g+W$ by $A+W$ at cost $O((1+\xi\sqrt n)/\sqrt L)$ by binomial unimodality, conditioning on $A$. This is where the exact count is recovered in TV. Send the bin width and tail errors to zero to obtain the stated sampler at precision $K$.

## 3. Any diverging precision with a size margin

For $j$ large, the TV distance between $\pi_j$ and the uniform lift of $\pi_{j-1}$ is $O_D(j^{-D})$ for every fixed $D$. To see this, start the random affine process from zero and use $4j$ fair bits. With exponentially high probability at least $j$ ones occur, giving the stationary residue through level $j$. [Renew §§1–2](../prediction/RENEW.md) replaces all trits above $\lfloor (4j)^{1/8}\rfloor$ up to the count by uniform ones with arbitrary inverse-power accuracy. Project to level $j$, dropping the exponential exceptional event. This approximating law is already a uniform lift from $j-1$. The triangle inequality and marginal contraction prove the assertion.

It follows by summation that between any two diverging precisions the higher law is within $o(1)$ of the uniform lift of the lower. On $|Q-n/2|\le n^{2/3}$, every class at the higher of $r,K$ has exponentially many representatives in $3^Q2^{-n}I$ by (1) and Late (1). Their numbers differ by at most one. Hence uniform lifting followed by a uniform point in the higher class has the required lower-class law to $o(1)$, uniformly. The discarded count tail is negligible. This proves the sampler.

The use of $\pi_r$ is substantive. In particular the law at the lowest trit need not be uniform. Nor can one apply the sampler at a bounded final height, where individual integer atoms may control convergence.

