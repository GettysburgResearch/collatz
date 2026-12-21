# Two forbidden regions for the parity spectrum

**PROPOSED.** This note supplies the arithmetic estimate used in [Spectral paths](PATHS.md). It treats signed representatives, so divisibility always refers to the actual representative specified below. No assertion of formal verification is made.

Use $T(2x)=x$ and $T(2x+1)=3x+2$. For $j\ge0$ write $M_j=2^{j+1}$, $f_j(x)=(-1)^{T^j x}$ on $\mathbb Z/M_j$, $e(u)=\exp(2\pi i u)$, $F_j(k)=\mathbb E_x f_j(x)e(-kx/M_j)$ and $p_j(k)=|F_j(k)|^2$. These definitions are valid by the parity lifting rule, and Parseval gives total mass one. Choose $-M_j/2<k\le M_j/2$.

**Claim.** Uniformly for $1\le D\le j$ and every fixed $A>0$,
$$
\sum_{\substack{3\nmid k\\ |k|/M_j\le 2^{-D}}} p_j(k)
+\sum_{\substack{3^D\mid k\\ |k|/M_j\ge1/16}} p_j(k)
\ll_A D^{-A}.                                                    \tag{1}
$$
The first region is near zero and contains only frequencies prime to three. The second is far from zero and has very large three-adic valuation. Both are needed when a frequency crosses the edge of a cyclic group.

The pairing and multiscale argument is inspired by [Tao, §7, especially (7.4)–(7.10)](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F). See also [rStation 279, §4](https://rstation.ai/problems/collatz/papers/279) for another use of binomial count fluctuations. Here pairs are consecutive shortcut parities. We prove the estimate needed for both real and integer phases directly.

## 1. Pair cancellation

Let $w_0,\ldots,w_{2h-1}$ be independent fair bits. Write $q_l=\sum_{u<l}w_u$ and
$$
 R=\sum_{u<2h} w_u 2^u3^{-q_{u+1}}.
$$
For every $a$ we claim
$$
 \left|\mathbb E\left[1_{q_{2h}=a}\,e(\alpha R)\right]\right|\ll_A h^{-A}
                                                                   \tag{2}
$$
uniformly for either

* $1/16\le|\alpha|\le1/2$, or
* an arbitrary ordinary integer $\alpha$ prime to three.

Set $Q_i=q_{2i}$, $b_i=Q_{i+1}-Q_i$, $d_i=2i-\lambda Q_i$ with $\lambda=\log_2 3$. Given all $b_i$, each mixed pair is independently 01 or 10 with equal probabilities. The two contributions differ in phase, before applying $e$, by
$$
                  z_i=\alpha 2^{2i}/3^{1+Q_i}.
$$
All later pair contributions are unchanged, as is $q_{2h}$. Call date $i$ white when $\|z_i\|_{\mathbb R/\mathbb Z}>1/100$ and black otherwise. Each white mixed pair costs a factor at most $\cos(\pi/100)<1$ in the absolute conditional expectation. Whiteness is known before drawing $b_i$, whose mixed probability is $1/2$. For any $K$, the probability that there are at least $K$ white dates and fewer than $K/4$ white mixed pairs is $\le e^{-K/8}$ by Hoeffding. Indeed one may supply the draws at white dates from a separate iid sequence and use its first $K$ draws, including unused ones if necessary.

It therefore suffices to show, for every fixed $B,A>0$,
$$
         \Pr(\#\{i<h:i\text{ white}\}\le B\log h)\ll_{B,A} h^{-A}. \tag{3}
$$
Take $B$ large in terms of $A$ to conclude (2).

## 2. Control of a black stretch

Call a path regular when on every interval of length $l\ge L_0=\lceil(\log h)^3\rceil$ its $Q$ increment belongs to $[0.9l,1.1l]$. The probability of failure is $O(h^2\exp(-cL_0))$. Such intervals have $d$ increment at least $l/5$. The single-pair changes in $Q$ and absolute changes in $d$ are at most 2.

On a black date let $k_i$ be the nearest integer to $z_i$. At consecutive black dates,
$$
 3^{b_i} k_{i+1}=4 k_i ,
$$
since the error is at most $(9+4)/100<1$. Thus one dyadic rational
$$
                u=3^{1+Q_i}2^{-2i}k_i
$$
persists along a black stretch. Throughout it
$$
    |\alpha-u|\le (3/100)2^{-d_i},\qquad v_3(u)\ge1+Q_i.             \tag{4}
$$
At the large dates used below $k_i\ne0$ under regularity, since $|z_i|=|\alpha|2^{d_i}/3$ grows at least exponentially in $i$. We count lengths in integer dates, including both endpoints.

Three facts will be useful.

1. A regular black stretch starting at $i\gg L_0$ cannot contain both $i$ and $i+12i$. In the real case $|k_i|\le 2^{2i}+1$, but persistence forces divisibility by $3^{Q_{13i}-Q_i}$. In the integer case $u\ne\alpha$ by divisibility at 3, so $|\alpha-u|\ge 2^{-2i}$. At $13i$ this contradicts (4).
2. At the first date $t$ of a stretch of length $l\gg L_0$ after a white date, $t$ is the **least** nonnegative integer $v$ with $2^{2v}u$ integral. Otherwise $2^{2(t-1)}u/3^{1+Q_{t-1}}$ would already be integral by divisibility. From (4) at the last date and regularity, its distance to $z_{t-1}$ is at most $2^{-l/5}/100$, contradicting whiteness.
3. If $s$ is the last date of a stretch and $s+1$ is white, then either
$$
     |Q_s-(v_3(u)-1)|\le2
\quad\text{or}\quad
     |d_s-\log_2(3/(100|\alpha-u|))|\le2.                         \tag{5}
$$
Omit the second alternative when $\alpha=u$. Indeed some condition of (4) must fail at $s+1$, since if both hold the rational supplies a valid nearest integer there. Neither $Q$ nor $d$ changes by more than two.

## 3. A sparse band forces a narrow binomial count

Take a large integer $R_0$ with $h^{1/2}\le R_0$ and $50R_0<h$. Fix the history strictly before date $R_0$, and fix a constant integer $m\ge1$. We prove the following bound, uniform in that history,
$$
 \Pr\left(\text{regular and at most }m\text{ white dates on }
           [R_0,50R_0]\ \bigm|\ \text{history}\right)
                 \ll_m R_0^{-c_m},\qquad c_m>0.                        \tag{6}
$$
Here it suffices to impose regularity on intervals ending no later than date $50R_0$. Write $R=R_0$ for the scale within this section.

Choose a grid of $O_m(1)$ integer dates in $[2R,3R]$ with spacing at most $R/(10(m+1))$. On every qualifying path some grid date $i$ is followed by at least $R/(10(m+1))$ consecutive black dates, including $i$. This follows by counting the at most $m+1$ stretches. Fix such a grid choice. The stretch containing $i$ ends at $s\le39R$ by Fact 1. Partition all black dates in $[R,50R]$ into maximal stretches there. Among the $m+2$ disjoint ranges
$$
        [R^{\beta/5},R^\beta),\qquad
        \beta=\tfrac12\,5^{-j},\quad 0\le j\le m+1 ,
$$
one contains none of the at most $m+1$ stretch lengths. Fix that $\beta$. Call lengths at least $R^\beta$ long. The next long stretch after $s$ exists, and its first date $t$ satisfies
$$
               1\le t-s\ll_m R^{\beta/5}.                          \tag{7}
$$
Indeed all intervening stretches are shorter than $R^{\beta/5}$, with at most $m$ white dates.

Leave the pair counts of the first $L=\lfloor R^{7\beta/10}\rfloor$ dates from $R$ random, and fix all later pair counts. Write $U$ for the sum left random, of law $\operatorname{Binomial}(2L,1/2)$. For dates at and beyond $2R$ the functions $Q_v,d_v$ depend on the choices only through $U$, and their variation at fixed $v$ is $O(L)$.

We now compare **any two** remaining qualifying completions for the fixed grid point and $\beta$. Constants below can depend on $m$.

* Their dyadic rational $u$ at $i$ is the same. In general, two candidates at the same date $i$ differ by an integer multiple of $3^{1+\min Q_i}2^{-2i}$. Each is within $O(2^{-d_i-c_m' R})$ of $\alpha$ by (4) applied further into its long stretch. Since $d_i$ varies by only $O(L)$, these errors are smaller than half the spacing.
* Their two end dates $s$ differ by $O_m(L)$. For the earlier end apply (5). The other path must still satisfy (4) with this same $u$ at its own end. Either the relevant $Q$ or the relevant $d$ therefore has room to increase by only $O(L)$ between those dates. Regularity gives the bound, including the possible loss $L_0=o(L)$.
* Their next long starts $t$ differ by $O_m(L)$ by (7). Their new dyadic rationals $u'$ there must again be the same. For starts $t_1,t_2$ the spacing is at least $3^{1+\min(Q_{t_1},Q_{t_2})}2^{-2\max(t_1,t_2)}$ between distinct candidates. The two starting counts differ by $O_m(L)$, and each error is $O(2^{-d_{t_i}-c R^\beta})$ by regularity over the long stretch. Since $L=o(R^\beta)$ the spacing wins. Now Fact 2 fixes $t$ **exactly**.

Consequently $s$ is within $O_m(R^{\beta/5})$ of one fixed $t$. Transport (5) to this date by the single-step bounds. Since $Q_t$ equals a fixed number plus $U$, the possible $U$ lie in at most two intervals of length $O_m(R^{\beta/5})$. A binomial point mass is $O(L^{-1/2})$, so these completions have probability $O_m(R^{-3\beta/20})$. This applies after fixing any later counts, with the boundary histories independent of the resampled block. Summing over grid choices and $\beta$ proves (6).

Take integer scales $R=100^l$ between $h^{1/2}$ and $h/51$. There are at least $c\log h$ disjoint bands for large $h$. Under the event in (3), at least half have at most $m$ white dates for a fixed $m$ depending only on $B$. Apply (6) chronologically for each choice of those bands, requiring only regularity up to the end of each band. Iterated conditioning costs at most $(C_m h^{-c_m/2})^{c\log h/2}$ per choice. There are $h^{O(1)}$ choices. Adding regularity failure proves (3).

## 4. Return to cyclic frequencies

For large $D$ take $h=\lfloor D/8\rfloor$, $l=2h$. Given the first $l$ departure bits $w$, the remaining $T^l x=y$ is uniform modulo $M_{j-l}$. This follows from the parity bijection on the first $l$ bits and the odd slope after them. Inverting the branches gives
$$
      x\equiv 2^l 3^{-q_l}y - R\pmod {M_j},
$$
using modular inverses at three. Choose $m$ such that $3^l\mid k+mM_j$ and put $\alpha=k/M_j+m$. Then exactly
$$
    F_j(k)=\sum_{a=0}^l F_{j-l}(3^{-a} k\bmod M_{j-l})\,
                        \mathbb E[1_{q_l=a}e(\alpha R)] .       \tag{8}
$$
In the second region of (1) take $m=0$ and apply the real case of (2). In the first $3\nmid m$. Replacing $\alpha$ by $m$ in the expectation costs at most $2\pi 2^{-D}2^l$, since $|R|<2^l$. Apply the integer case of (2).

For fixed $a$, the map $k\mapsto3^{-a}k\bmod M_{j-l}$ is injective on the first region because its interval has length $<M_{j-l}$. It is also injective on the second, where different representatives in one fiber would be at distance at least $3^D M_{j-l}>M_j$. Hence the Euclidean norm of each restricted column from $F_{j-l}$ is at most one. The triangle inequality in (8), with arbitrary powers in (2), proves (1). Bounded $D$ can be included by enlarging the constant.
