# Weighting bit disagreements by the actual change of the entrance law

**PROPOSED, conditional on [Tangent](TANGENT.md), [Flips (2)](../landing/FLIPS.md) and [pair absorption (P)](../logspace_audit/PAIR.md).** This tests a possible way to sharpen the middle-bit disagreement. One can give all the weight to launches that send their first lower record into an already occupied site. Even an unbounded weighting by the entropy lost in the transfer gives the same limiting coefficient.

Use $r$ uniform in $[2^n,2^{n+1})$ and $i$ independent and uniform among integer positions in $[n/3,2n/3]$. Let $r'$ be $r$ with bit $i$ toggled and let $D=\mathbf1_{f(r)\ne f(r')}$. The Boolean mark $f$ is invariant above a fixed threshold and has natural mean $p$. In particular take failure to reach one, with no assumption that such a failure exists. Set $V=p(1-p)$ and write
$$
 c(z)=1-\frac2\pi\arcsin\sqrt{\frac{1-z}{1-\mu z}},\qquad
 \mu=1-\tfrac12\log_2 3,\qquad
 \bar c=3\int_{1/3}^{2/3} c(z)\,dz.
$$

Recall the first strict drop state $S(r)$ and the limiting entrance laws $e_r$. Let $a=e_r(r)$, $b=e_r(S(r))$ with $b=0$ when there is no drop. Define the nonnegative weight
$$
             H(r)=r\big((a+b)\log(a+b)-a\log a-b\log b\big).
$$
Zeros use $0\log0=0$. By [Flow §2](FLOW.md#2-measuring-an-outgoing-merge), this is positive exactly at odd units modulo three with an actual strict drop. Its value involves limiting probabilities of **ordinary positive** first entrances at threshold $r$. This is a mathematical weighting and need not be inexpensive to compute.

## 1. The disagreement formula

We have
$$
 \boxed{\displaystyle
       \lim_n\mathbb E H(r)=1,\qquad
       \lim_n\mathbb E\,[H(r)D]=2\bar c\,V
                                   =0.927511604\ldots\,V.}        \tag{1}
$$
More precisely take integers $m_i\ge1$ with $\max_i\log m_i=o(n)$, allowed to depend on $n$. Let $P_n$ be **any** real function bounded by one of $i$, the original value of bit $i$, and $r\bmod m_i$. The latter data give $r'\bmod m_i$ as well. Then uniformly over the functions,
$$
        \mathbb E\,[P_n H(r)(D-2c(i/n)V)]\longrightarrow0 .       \tag{2}
$$
This also holds if $H$ is replaced by one, or by the following tests on both arms. Write $A_r=(X_r,Y_r^*)$ for the scaled incoming and receiving weights of Tangent. Use any fixed continuous $G(A_r,A_{r'})$ satisfying
$$
 |G(A_r,A_{r'})|\le C\,[1+J_q(A_r)+J_q(A_{r'})],
                      \qquad 1\le q<1/(1-\eta),
$$
where $J_1(A_r)=H(r)$ and $J_q$ is as in Tangent. In particular selecting one side can give higher weight to large merges. The endpoint $q=2$, corresponding to the raw quadratic overlap, is outside this result.

For the specific Boolean mark of failure, the conclusions persist on replacing both observed bits by misses through $5n$, using [Finite (3)](FINITE.md#2-finite-minima-retain-all-the-entropy) or the separate input of [Binary §5](../landing/BINARY.md#5-fixed-visits-eventual-failure-and-queries). Keep the entrance weights themselves unchanged.

## 2. Small moduli with an arbitrary local rule

First omit $H$. Write $b_i$ for the original bit. For fixed $i$, conditional disagreement at $b_i=0$ is exactly the same as at $b_i=1$, by the involution swapping the pair. Flips (2) for singletons and the marginal mean give
$$
 \mathop{\rm avg}_i\left|\mathbb E[D\mid i]-2c(i/n)V\right|\to0 .
$$
It remains to remove the dependence on the residue.

For fixed $i$ take an independent uniform $d\in\{0,\ldots,m_i-1\}$. Shifting $r$ by $d$ changes its uniform interval law by $O(m_i2^{-n})$ in total variation. One can define all the bit operations by the same fixed digit rule outside the interval. Except on a set of probability $O(m_i2^{-i})$ the original bit is unchanged and the new toggled integer equals $r'+d$.

For either marginal $x=r,r'$, the pair $x,x+d$ synchronizes in counts and state by $k=\lfloor n/2\rfloor$ shortcuts except with probability
$$
            O\big((1+\sqrt{\log(1+m_i)})/\sqrt n\big)=o(1).
$$
Indeed the lower $k$ digits of $x$ are exactly uniform. Through this date the parity words are determined by these digits. Equality with equal grades, once true, persists, and at that date it is a test of the same digits since the common high-bit contribution cancels. This permits the use of pair absorption with an ordinary integer displacement. All states before this date exceed the fixed mark threshold since each update loses at most a factor two. Consequently shifting either argument preserves its mark except on a vanishing proportion, uniformly in $i$.

In the shifted expectation we can therefore keep $D,b_i$ unchanged, while $(r+d)\bmod m_i$ is uniform even conditional on the original $r,i$. This proves (2) without $H$. It also covers a test multiplied by any fixed bounded function of $r,r'$ modulo an additional fixed modulus, by increasing $m_i$ to their common multiple.

## 3. Inserting the entrance derivative

By [Tangent §3](TANGENT.md#3-why-the-moving-endpoint-can-be-used), for each desired accuracy the pair $A_r$ has an approximation in probability by a function of $r$ modulo a fixed power of two times a fixed power of three. The same approximation applies to $A_{r'}$ since the two marginals are identical. Both vectors are tight. Thus every bounded continuous test of the pair can be approximated in mean absolute value by bounded tests of those fixed residues. For the larger class in §1 first truncate the test. Uniform integrability follows from Tangent (3) and §5 there, separately for each marginal. This proves (2) and its variants by §2. For the finite miss approximation the probability of a changed $D$ is $o(1)$ and uniform integrability gives a vanishing weighted change.

Equation (1) follows from (2) and Tangent at $q=1$, since $H(r)$ is independent of the choice of $i$. No quantitative error estimate or uniformity over the choice of $G$ has been used.

## 4. Matching the two weights across a flip

There is a convenient joint model. In Tangent §1 use **one** shared fair binary stream for the two arms, and replace the two initial ternary addresses by $Z$ and $Z+U$, with $U$ independent and Haar uniform on the ternary units. The law of $(A_r,A_{r'})$ converges to the corresponding vectors $(A,A')$, independently in the limit of $i/n$.

Indeed the low bits agree. For any fixed number of binary and ternary digits the first arm has the uniform product law asymptotically, even fixing the original high bit $b_i$. Partition its octave into the prescribed half-blocks of length $2^i$ and count residues. At each $i$ the ternary displacement is $\pm2^i$, with sign given by $b_i$. As $i$ runs through any fixed subinterval of positive fractional length the powers of two are asymptotically uniform on the units modulo any fixed $3^k$. Their period is $2\cdot3^{k-1}$ by the binomial identity $v_3(4^{3^j}-1)=j+1$. Either sign has the same limit. Finally approximate the weights by fixed-digit functions as above, using the same truncations as in the joint law of Tangent. In particular
$$
       \mathbb E[G(A_r,A_{r'})D]\longrightarrow
                          2\bar c\,V\,\mathbb E G(A,A').
$$
The same model gives $\mathbb E G(A_r,A_{r'})\to\mathbb E G(A,A')$.

This is a limitation on the proposed disagreement strategy. Positive entropy weight rules out an immediate failure of descent at that particular launch, yet it does not change the asymptotic disagreement. A proof that exploited exact invariance at small states would still have to control effects beyond this one-record observation. In particular the result neither supplies the requested strict deficit nor rules out one by a different argument.

[check_weighted.py](check_weighted.py) checks finite shift identities, the entropy transfer at integer cutoffs and residue frequencies. The limiting weighting statement depends on the cited written inputs.
