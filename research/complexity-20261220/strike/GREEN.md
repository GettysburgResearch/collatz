# Sum over all depths in the tilted Syracuse law

**PROPOSED, written proof.** We consider inverse paths of the positive odd return $Sx=(3x+1)/2^{v_2(3x+1)}$. The calculation in §§1–5 is on ternary Haar probability. [Integer transfer](ORDINARY.md) treats the different question of the actual values at positive integers. The argument below uses elementary probability, with no transfer of a Haar null set to an integer.

## 1. The tail and its constant

For independent positive gaps with $\Pr(g_i=g)=3/4^g$ put
$$
 t_i=g_1+\dots+g_i,\qquad Z_k=\sum_{i=1}^k3^{i-1}2^{-t_i}.
$$
Use the ternary law $\sigma$ of $Z_\infty$, with $Z_0=0$. On $\mathbb Z_3$ form
$$
 h_k(y)=3^k\sigma(y+3^k\mathbb Z_3),\qquad
 G(y)=\sum_{k\ge0}h_k(y),\qquad
 m=\log 9-\tfrac43\log 4>0 .
$$
All logs in this note are natural. For Haar probability P we obtain
$$
              \boxed{\displaystyle
        \lim_{u\to\infty}u\,P(G>u)=1/m.}                         \tag{1}
$$
More precisely the measures $u\,\mathbf1_{\{G>u\}}\,dP$ converge weakly to $\sigma/m$. At a large value of G, essentially all its weight is in a **single first branch**, and the same assertion holds for any fixed number of branches. The limiting law for this initial segment of gaps is the product law $3/4^g$. None of these conclusions requires independence between the different inverse branches at a given address.

This uses the ball identity of [Weaver, Proposition 11](https://rstation.ai/problems/collatz/papers/9/v2) at integer arguments in the companion note. The square weights also appear in [Weaver's collision analysis](https://rstation.ai/problems/collatz/papers/146/v1) and [PR 246, Interaction](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/INTERACTION.md). Here G sums normalized ball masses of the **tilted** law over all depths. In particular G differs from the square of a density of the fair-gap law, which includes cross terms. We control the overlap by an entropy estimate for the first branches. See also [Weaver on entropy of tilted laws](https://rstation.ai/problems/collatz/papers/135) for context.

## 2. A bound without a separation assumption

Write $F_g(z)=(3z+1)/2^g$, $r_g=9/4^g$, $p_g=r_g/3$, and for any word w use composition with the first letter outermost, $r_w=\prod r_g$, $p_w=\prod p_g$, $C_w=F_w(\mathbb Z_3)$. Then $C_w$ is a cylinder of Haar mass $3^{-|w|}$. On it $F_w^{-1}$ transports normalized Haar to Haar. Exactly
$$
 h_k(y)=\sum_{|w|=k}r_w\mathbf1_{C_w}(y),\quad
 G=1+\sum_g X_g,\qquad
 X_g(y)=\mathbf1_{C_g}(y)\,r_gG(F_g^{-1}y),                      \tag{2}
$$
where each term is zero off its cylinder. For $1/2<p<1$,
$$
 b_p=\sum_g r_g^p/3=\frac{3^{2p-1}}{4^p-1}<1,\qquad
       \mathbb E_P\left(\sum_{k\ge l} h_k\right)^p
                     \le b_p^l/(1-b_p).                         \tag{3}
$$
Use strict log convexity between the two roots and subadditivity. Thus G is finite almost everywhere despite infinite mean.

Put $V(t)=\mathbb E_P\min(G,e^t)$. With a fresh variable $L=\log r_g$ of probabilities $p_g$, its mean is m and $L\le a=\log(9/4)$. Truncating the nonnegative sum in (2) gives
$$
       V(t)\le 1+\mathbb E V(t-L),                                \tag{4}
$$
since $\sum_g \mathbb E_P\min(X_g,e^t)=\sum_g p_g V(t-\log r_g)$. Stop the independent walk $S_j'=L_1+\cdots+L_j$ at the first $N$ with $S_N'\ge1$. Its tail is exponentially small by $\mathbb E e^{-(1-p)L}=b_p<1$. Iterating (4) up to $N\wedge j$ gives
$$
                         V(t)-V(t-1)\le \mathbb E N .
$$
Indeed the unfinished expectation is at most $e^{(1-p)t} b_p^j/(1-b_p)$ by (3). The finished part is at most $V(t-1)$ by monotonicity. On $G>e^t$ the difference of the two truncations is $(1-e^{-1})e^t$. In particular
$$
      uP(G>u)\le C,\qquad
      0\le V(t+s)-V(t)\le Cs\quad(s\ge0),                         \tag{5}
$$
the second bound by integration. Also $uP(X_g>u)\le C p_g$.

## 3. Separation in the limiting measure

Let $\sigma_w=p_w(F_w)_*\sigma$. For distinct words of the same length these measures are mutually singular, even though the cylinders can coincide. Here are details avoiding any assumed separation of the maps.

With $W=(g_1,\ldots,g_n)$, $R_n=Z_n\bmod3^n$ and $A_n=3^n/2^{t_n}$, the nonnegative real number
$$
       D_n=Z_n/A_n=\tfrac13\sum_{i=1}^n 2^{t_n-t_i}3^{i-n}
$$
has expectation $n/3$ since $\mathbb E 2^g=3$. We use instead a fractional moment. For $v=1/2$, $\mathbb E (2^g/3)^v=\sqrt3/(2\sqrt2-1)<1$, giving $\sup_n\mathbb E D_n^v<\infty$ by subadditivity.

At fixed $t_n$ and $R_n$ the possible real $D_n$ differ by integers, and each occurs at most once. The integer numerator $2^{t_n}Z_n$ has distinct binary exponents $t_n-t_i$ with odd coefficients $3^{i-1}$. From its least power of two one recovers the penultimate gap sum, subtracts that term, and continues. Thus $W$ is determined by $R_n,t_n,\lfloor D_n\rfloor$. The entropy of the last variable is bounded uniformly by comparison with a probability proportional to $(1+j)^{-2}$, using the fractional moment.
Given $R_n$ and $\lfloor D_n\rfloor$, the distinct choices of $t_n$ have probabilities proportional to $4^{-t_n}$. Compared with the least possible clock, the probability of excess j is at most $4^{-j}$. Thus even this conditional clock entropy is bounded by an absolute constant. More precisely for any event A specified by $R_n$, with probability $q>0$ under the word law,
$$
     H(W\mid R_n, A)\le C\log(2/q).                               \tag{6}
$$
Here we condition on A occurring. The clock argument is unchanged and Jensen bounds the conditional expectation of $\log(1+D_n)$ by $O(\log(2/q))$ using the fractional moment divided by q.

In particular $H(W\mid Z_\infty)\le H(W\mid R_n)=O(1)$. The left side equals $nH(g_1\mid Z_\infty)$. Given the preceding letters and $Z_\infty$, undo their injective ternary map. The resulting tail address and fresh word have their original joint law independently of the preceding letters. The entropy chain rule proves the equality. It follows that the first gap, and by iteration each fixed prefix, is almost surely recoverable from the infinite address. This gives the claimed singularity.

## 4. From singularity to the missing unit in (4)

For a union A of cylinders at any fixed depth k put $q=\sigma(A)$. Then
$$
        \limsup_{u\to\infty} uP(y\in A,\ G>u)
                         \le C q\log(2/q),                        \tag{7}
$$
with an absolute C, taking the bound to be zero at $q=0$. The uniformity of C over the depth matters. Weak first-moment bounds cannot in general be added with a fixed constant.

The sum at depths below k is bounded by $\sum_{i<k}3^i$. The rest is a sum over $|w|=k$ of $X_w=r_w\mathbf1_{C_w} G(F_w^{-1}y)$. We have $uP(X_w>u)\le C p_w$. Within a cylinder B of depth k only its own words contribute. Allocate shares $\lambda_w=p_w/\sigma(B)$ there, ignoring cylinders of zero mass which have no such words. If their sum of $X_w$ exceeds v, then either some $X_w>v$ or the sum of terms satisfying $\lambda_w v/2<X_w\le v$ exceeds $v/2$. The expectation for each such truncated term is at most $C p_w(1+\log(2/\lambda_w))$ by integrating its tail. Sum the union and Markov bounds over $B\subset A$ and use (6) with $n=k$ on the posterior word probabilities $\lambda_w$. This gives (7) by taking $v=u-\sum_{i<k}3^i$. The proof works for countably many words by nonnegativity.

Consequently for distinct g and h,
$$
                       uP(X_g>u,\ X_h>u)\to0.                     \tag{8}
$$
Indeed one can separate $\sigma_g,\sigma_h$ by a clopen set B up to arbitrarily small error in both measures, by singularity and regularity of finite measures on ternary space. On B use (7) for the preimage of B under the branch of small mass there. Use the other branch on the complement. More explicitly the bound for $uP(y\in B,X_g>u)$ is in limsup at most $Cp_g q_g\log(2/q_g)$ with $q_g=\sigma(F_g^{-1}B)$. This tends to zero with $\sigma_g(B)$. The same proof applies to distinct fixed words of equal length.

We claim
$$
                  V(t)-\mathbb E V(t-L)\longrightarrow 1.        \tag{9}
$$
For $u=e^t$, adding the 1 in (2) inside the truncation changes its expectation by $1+o(1)$ since G is finite a.e. It remains to show that truncating the sum of $X_g$ differs in expectation by $o(1)$ from summing the truncations. The nonnegative difference in the latter direction is at most
$$
  \mathbf1_{\{G>u\}}\sum_{g\ne g_*}\min(X_g,u),
$$
where $g_*$ indexes a largest term, breaking ties by order. On $\{G>u\}$ each term truncated at $\epsilon u$ costs at most $C\epsilon$ in expectation by (5). For fixed g the event $g\ne g_*,X_g>\epsilon u$ has probability $o(1/u)$ by (8), first taking finitely many competitors and then bounding the tail of competitors by $C\sum_{h>H}p_h/(\epsilon u)$. Finally the expectation for each g on $\{G>u\}$ is bounded by
$$
        \int_0^u\min(C/u,Cp_g/v)\,dv
                   =C p_g(1+\log(1/p_g)),
$$
summable over g. Dominated convergence gives (9). The proof also shows that the second-largest branch is negligible compared with u on the $1/u$ probability scale.

## 5. Identify the slope and unsmooth

Every divergent sequence of translates $V(T+s)-V(T)$ with $T\to+\infty$ has a locally uniformly convergent subsequence by (5). Write v for the limit. Since $\mathbb E|L|<\infty$, the same Lipschitz bound permits passage to (9), giving
$$
                  v(s)=1+\mathbb E v(s-L),\qquad v(0)=0 .
$$
Every increment $f(s)=v(s+b)-v(s)$ is bounded continuous and satisfies $f(s)=\mathbb E f(s-S_n')$ for all n. The law of the sum of n gaps has total variation distance $o(1)$ from its unit translate. Indeed it has mass $\binom{k-1}{n-1}3^n4^{-k}$ at $k\ge n$, is unimodal by the successive ratios, and has peak $O(n^{-1/2})$ by Stirling at $k=4n/3+O(1)$. Thus f has period $\log4$. Its one-step equation now gives period $\log9$ too. These periods are incommensurable, so f is constant. All increments being constant gives $v(s)=s/m$. This identifies every subsequential limit.

For each $c>1$, $V(\log(cu))-V(\log u)\to\log(c)/m$. This difference is the integral of $P(G>z)$ over $[u,cu]$. Use this interval for a lower bound on $uP(G>u)$, and $[u/c,u]$ for an upper bound, then send c down to one. This proves (1).

For the measure assertion use the decomposition at a fixed word length k from §4. Each word has $uP(X_w>u)\to p_w/m$. Inside any cylinder B at that depth, finite unions and the version of (8) for words give a lower limit at least $\sigma(B)/m$. Summing over the finite partition and using (1) proves equality. Moreover the sum of these single-word contributions exhausts the full tail. In detail take any finite list of words of mass at least $1-\epsilon$, use the union of $\{X_w>u\}$ on the list, and send $\epsilon$ to zero. On this union contributions other than the indicated word exceed $\delta u$ with probability $o(1/u)$ for fixed $\delta>0$ by the same truncation and integration estimates as in §4, now with $\sum_{|w|=k}p_w\log(1/p_w)<\infty$. This proves the branch statement.
