# Independent replacements with a compulsory gap

**PROPOSED.** This is the entropy step in [Compression](Compression.md).
It adapts [Channel §§2–4](../cycle-pressure/Channel.md) to the binary
parity word, with different exponents, a dependent activation rule
and a possibly large lift of the numerator. It needs no independence
of the actual parities. Use binary logarithms and entropies.

## 1. Block data

In a word of $k$ shortcut departures let $J_j$ count ones in
positions $0,\ldots,j-1$. For the word $w$ put
$$
   N(w)=\sum_{j<k} w_j\,2^j3^{J_k-J_{j+1}},\qquad
   2^k T^k x=3^{J_k}x+N(w)
$$
when the word starts at $x$. Split into $K$ blocks.
Work with an arbitrary distribution of words for which the
length $\ell_i$ and weight $q_i$ of each block are fixed. Put
$\gamma=\log 3$. Suppose each block has a fixed maximum suffix excess
$$
       P_i=\max_{\text{suffixes }v\text{ of block }i}
                         (\gamma\#1(v)-|v|),
$$
including the empty suffix. Its own numerator $Z_i$ satisfies
$0\le Z_i\le k 2^{\ell_i+P_i}$ term by term. In the full $N$ it
occurs with coefficient $v_i=2^{\#\text{earlier dates}}
3^{\#\text{later ones}}$. For integers $t\ge1$ we observe
$$
           f(N)=\big[ [2^{-k}N]_{3^{J_k}}\big]_{2^t}.
$$
Translating $N$ by a known integer permits translating this observation
at cost at most one bit in either direction, since the inner residue
wraps at most once after reducing the increment.

Fix a product law $Q=\prod_i Q_i$ on the blocks, with positive
probability on the support of the actual word $W$. Designate
some blocks eligible. In each eligible block take $Q_i$ to be
independent binary letters with one-probabilities in $[1/3,2/3]$,
allowed to differ by position. On other blocks the reference
is arbitrary. It need not have the actual fixed totals.

For replacement, independently of $W$, use uniforms
$$
      U_i\in\{0,\ldots,2^{d_i}-1\},\qquad
      d_i=\ell_i+\lceil P_i\rceil+\lceil\log(k+1)\rceil.
$$
In particular $0\le Z_i<2^{d_i}$. Use a random list $I$ of
nonadjacent eligible blocks specified in §4, each eligible block
having probability $4/9$ to belong. Then
$$
 \boxed{\displaystyle
   H(f(N(W)))\ \ge\
      H\left(f\left(\sum_{i\in I}v_iU_i\right)\,\middle|\,I\right)
       -\frac49\sum_{i\ {\rm eligible}} P_i
       -\frac{14}{9}D(W\Vert Q)-O(K\log(k+1)).
 }                                                               \tag{1}
$$

## 2. The binary entropy inequality inside a block

On a uniform pair the operator $P$ averaging a shift by a bit
of bias $p\in[1/3,2/3]$ obeys $\|Pg\|_{10}\le\|g\|_2$.
Indeed write $g=c\pm z$ and $Pg=c\pm(1-2p)z$.
Expand the tenth moment and compare with $(c^2+z^2)^5$ using
$\binom{10}{2j}3^{-2j}\le\binom5j$ at $0\le j\le5$.
A fixed extra translation does not affect the result.
By the variational calculation in [Channel §2](../cycle-pressure/Channel.md),
now with $a=1/5$, $b=2$, for a bit $U$ and arbitrary jointly
distributed bit $B$ we obtain
$$
 D(U-B\bmod2\Vert u)\le \tfrac15 D(U\Vert u)
                   +2\,\mathbb E D(B\mid U\Vert {\rm Bern}(p)),
$$
where $u$ is uniform. Indeed test the output by $g$, bound the
conditional expectation by the entropy cost plus
$2\log(P 2^{g/2})(U)$, and apply the variational formula on $U$
and the tenth-moment inequality.

For an eligible block suppress its index. Let $U$ range in
$\mathbb Z/2^d$ and allow arbitrary dependence with the block
word $W_0$ of fixed total $q$. Write $Z=N(W_0)$ for its own
numerator. In reading $U-Z$ from low bits to high, after exposing
the lower bits of $U$ and the preceding letters of $W_0$, the next
bit through position $\ell-1$ is the corresponding input bit minus
the present letter plus a known translation. Indeed at position $j$
its term in $Z$ has an odd coefficient after division by $2^j$ if
the letter is one, and all lower terms are known since $q$ is
fixed. Even if only one of the two bit choices is feasible, the
entropy inequality applies with the specified reference bias.
Above the word the translation is known outright.

Thus on $\mathbb Z/2^d$, using $u$ for its uniform law,
$$
 D(U-Z\Vert u)
       \le \tfrac15D(U\Vert u)
             +2\,\mathbb E D(W_0\mid U\Vert Q_0)
             +\tfrac45(d-\ell).                                 \tag{2}
$$
For precision, condition on the indicated input history at each
step. This determines the lower output bits, so summing conditional
output divergences bounds the full output divergence from above.
On the right the input and letter divergences with weights one
sum to $D((U,W_0)\Vert u\times Q_0)$ by the interleaved chain rule.
The input terms alone sum to at least $D(U\Vert u)$.
Charge the additional weight $4/5$ on the last $d-\ell$ bits by
at most $4/5$ per bit. This proves (2).

## 3. Removing a block

Process blocks in a fixed order. Let $V$ denote the remaining
original words excluding the current $W_0$, together with any
fresh uniforms retained from previous steps. Write $T_0$ for
their contribution to the full numerator. Define
$D_i=\mathbb E D(W_0\mid V\Vert Q_i)$. The uniforms are independent,
so this is the cost conditional on the yet unprocessed words alone.

At an eligible block use fresh uniform $U$ independent of all the
data, $G=f(T_0+v_i U)$ and $B'=[U-Z]_{2^d}$. The variable $B'$
is uniform and, given $B'$, one lift bit and one wrap bit recover
$G$ from $f(T_0+v_i Z)$. By (2) conditional on $G$,
$$
 I(B';G)\le \tfrac15 I(U;G)+2D_i+\tfrac45(d-\ell).
$$
Here $I(\cdot\,;\cdot)$ denotes mutual information. The cost given
$U,G$ is at most the one given $U,V$, since $G$ is determined
by $U,V$. Thus
$$
 H(f(T_0+v_iZ))\ge
       \tfrac45H(G)+\tfrac15 H(f(T_0))
               -2D_i-\tfrac45(d-\ell)-3 .                       \tag{3}
$$
Indeed the left side is at least $H(G\mid B')-2$, and
$H(G\mid U)\ge H(f(T_0))-1$ by reversing the known translation.

There is also an option to skip a block regardless of eligibility,
$$
          H(f(T_0+v_i Z))\ge H(f(T_0))-D_i-1 .                   \tag{4}
$$
Condition on $W_0$, undo the translation and use
$I(f(T_0);W_0)\le I(V;W_0)\le D_i$.
Both inequalities leave the **marginal** of the remaining original
words, with independent additional uniforms. In particular the
costs $D_i$ are deterministic, and $\sum_i D_i=D(W\Vert Q)$
by the reverse chain rule. The skipped blocks are charged too.

## 4. Schedule

Take the order from the rightmost block toward the left.
Generate a stationary Markov chain $A_i$ with states 0 and 1
and transitions
$$
  \Pr(A_i=1\mid A_{i-1}=0)=4/5,\qquad
  \Pr(A_i=1\mid A_{i-1}=1)=0 .
$$
Use a stationary predecessor, so $\Pr(A_i=1)=4/9$. Use (3)
only at eligible blocks with predecessor zero. There the two
terms correspond to $A_i=1$ and $A_i=0$. Otherwise use (4)
and generate $A_i$ by the same transitions independently of the
data, even at ineligible blocks. Take $I=\{i:A_i=1,\ i\ {\rm eligible}\}$.
Each eligible block uses (3) with probability $5/9$, giving
the charge $1+5/9=14/9$ on $D_i$ and $4/9$ on $d_i-\ell_i$.
Iteration proves (1).

For later use, for arbitrary real $b_i$,
$$
              \operatorname{Var}\sum_{i\in I} b_i
                            \le 9\sum_i b_i^2 .
$$
The covariance on the full chain is $(4/9)(5/9)(-4/5)^{|i-j|}$
by conditioning. Zero the weights at ineligible blocks and sum
the geometric series with $2|b_i b_j|\le b_i^2+b_j^2$.
