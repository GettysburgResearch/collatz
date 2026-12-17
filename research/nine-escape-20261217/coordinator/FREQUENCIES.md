# A power saving for parity sources in exponentially short intervals

**P6, PROPOSED written proof using the p-adic Subspace Theorem.**
The theorem below is about the **initial integer** of a parity word, rather than its final ternary residue. The paired-bit idea was suggested in the work on visits to a floor. Compare [Weaver–Wren, paper 91][ww] for Fourier analysis of survivor ensembles. We use an unrestricted Bernoulli law and bound the sum of the absolute Fourier coefficients. No Fourier estimate from that paper is assumed. The arithmetic input is [the p-adic Subspace Theorem, Theorem 9.2 in Evertse's notes][st] in dimension two at the places infinity, two and three. The resulting threshold in m is ineffective.

Use the positive shortcut $T(x)=(3^e x+e)/2$ where $e=x\bmod2$. Take any $m\ge1$ and let $e_0,\ldots,e_{m-1}$ be independent bits with probability p of one, $1/2\le p\le3/4$. Write $Q_i=\sum_{j<i}e_j$. The unique starting residue modulo $2^m$ with these bits is
$$
      X=-\sum_{i<m} e_i2^i3^{-Q_{i+1}}\pmod{2^m}.
$$
Indeed the formula follows by iterating T. At the first difference the two sums differ at exactly that binary order, so the map on words is bijective. Write $\widehat\mu_m(b)=\mathbb E\exp(2\pi i bX/2^m)$.

For $\epsilon=10^{-7}$ and all sufficiently large m, uniformly in p,
$$
     \boxed{\displaystyle
       \sum_{1\le b\le2^{\epsilon m}} |\widehat\mu_m(b)|
                                  \le 2^{0.02\epsilon m}.}        \tag{1}
$$
The number $0.02$ can be replaced by any fixed positive constant by reducing $\epsilon$. In particular, for **any** interval J of at most $2^{(1-\epsilon)m}$ consecutive residues,
$$
                     \Pr(X\in J)\ll 2^{-0.98\epsilon m}.         \tag{2}
$$
[Implications for escape and for the critical residue bound](POWER.md) use the fact that $0.98$ is strictly greater than $h_2(\log_3 2)$.

## 1. Paired bits

Pair dates $i,i+1$ for even $0\le i\le m-2$ and let $g_i=e_i+e_{i+1}$. For even $0\le i\le m$ define
$$
       \theta_i=\theta_i(b)=\frac{d_i}{2^{m-i}}\in[-1/2,1/2),
       \qquad 3^{Q_i+1}d_i\equiv b\pmod{2^{m-i}},\quad d_i\in\mathbb Z .
$$
Condition on the pair totals and any unpaired bit. Each mixed pair has two equally likely orientations, independent of all other orientations. Their two contributions to the source differ up to sign by $2^i3^{-Q_i-1}$ with no change to later terms. Thus
$$
       |\widehat\mu_m(b)|\le\mathbb E\prod_{i:g_i=1}|\cos(\pi\theta_i)|.
                                                                    \tag{3}
$$
Call a pair date marked if $|\theta_i|\ge1/16$, and put $B_i=\mathbf1_{\rm marked}$, $R=\sum_i B_i$. The indicator $B_i$ is a function of **earlier** pair totals. A mixed pair has probability $2p(1-p)\ge3/8$ given that past, and $|\cos(\pi\theta_i)|\le0.99$ at a marked date. Consequently each next factor of
$$
        \prod_i\frac{0.99^{B_i\mathbf1_{g_i=1}}}{(1-0.00375)^{B_i}}
$$
has conditional expectation at most one, and the expectation of the product is at most one. With $\delta=1/25000$, the cost in (3) of $R\ge\delta m$ is at most $\exp(-0.00375\delta m)$. Summed over the indicated frequencies this is $o(1)$, since $0.00375\delta>\epsilon\log2$ with natural logs.

We can also discard paths for which some $t\ge m/4$ has $Q_t<m/16$. By the binomial lower tail at $\lceil m/4\rceil$ their probability is at most $\exp(-m/32)$, before summing over b. It remains to count b on **each fixed remaining path** having $R<\delta m$. This is where a sum over frequencies helps.

## 2. An arithmetic injection on one short block

For each full pair let
$$
              c_i=3^{g_i}\theta_{i+2}-4\theta_i .
$$
This is an integer by the defining congruences. It has absolute value at most six. It is zero if both phases have absolute value below $1/16$, since $(9+4)/16<1$.

Take even $m/4\le s<t\le3m/4$ with $t-s\ge2\epsilon m$. We claim that for all sufficiently large m **the single block**
$$
                       (c_s,c_{s+2},\ldots,c_{t-2})              \tag{4}
$$
determines b on our frequency range, for every fixed path with $Q_t\ge m/16$. In particular there is no need to specify the phases at its endpoints.

Suppose b and $b'$ share the block, and write $D_i=d_i(b)-d_i(b')$. Then $D_s=3^{Q_t-Q_s}D_t$, by iteration. Hence for some integer v,
$$
      x=3^{Q_t+1}D_t,\qquad y=2^{m-s}v,\qquad
      x-y=b-b',\qquad |D_t|\le 2^{m-t}.
$$
For distinct frequencies $x\ne0$ since $2^{m-s}>|b-b'|$. Also $|x|\ge3^{m/16}$, so $y\ne0$ and $y/x\to1$ uniformly. Use forms $x,x-y$ at infinity and $x,y$ at two and three. With $|p|_p=p^{-1}$ we obtain
$$
 \begin{split}
 |x|\,|x-y|\,|xy|_2\,|xy|_3
 &\le |D_t|\,|b-b'|\,2^{-(m-s)}
  \le 2^{\epsilon m-(t-s)}\le 2^{-\epsilon m}.
 \end{split}                                                       \tag{5}
$$
The height $\max(|x|,|y|)$ is at most $2^{4m}$. Thus (5) is at most that height to power $-\epsilon/4$. The forms are fixed and linearly independent in each pair. By the cited theorem all possible integer vectors lie on finitely many rational lines through zero. The same deduction in a primitive-vector convention follows by dividing by the gcd, which can only decrease the product and the height. Since $y/x\to1$, only the line $y=x$ can persist for unbounded m, contrary to $b\ne b'$. This proves the uniform injection. Here **a fixed positive fraction of m** for the block length is essential to this use of the theorem.

## 3. Counting and smoothing

Put $L=2\lceil\epsilon m\rceil$. Use disjoint blocks of length L with even endpoints in the middle half of the word, retaining all complete blocks starting from its first even index. For large m these cover at least $m/3$ symbols. If $R<\delta m$, one block has at most $6\delta$ of its pair dates marked. Among its $l=L/2$ entries in (4), at most $12\delta l+1$ can be nonzero, including the possible last endpoint. This is at most $l/1000$ for large m.

There are at most
$$
    \sum_{j\le l/1000}\binom lj12^j
     \le 2^{(h_2(1/1000)+\log_2(12)/1000)l}<2^{0.016l}
$$
possible lists, by binary entropy. The number of blocks is bounded in terms of $\epsilon$ alone. Apply the injection to each block, sum and take expectations in (3). Since $l=\epsilon m+O(1)$, this proves (1). To reduce the exponent constant, first reduce $\delta$ and the corresponding sparse fraction, then choose $\epsilon$ sufficiently small.

Finally use the Fejér kernel $F_K(t)=K^{-1}|\sum_{j=0}^{K-1}\exp(2\pi i jt)|^2$ with $K=\lfloor2^{\epsilon m}/4\rfloor$. Its Fourier coefficients lie in $[0,1]$ and vanish at $|b|\ge K$. On the arc of radius $1/(2K)$ it is at least $4K/\pi^2$. Center this arc on the scaled interval $J/2^m$, take expectation and apply (1) and conjugate symmetry. This proves (2).

[Finite checks](check_frequencies.py) test the parity bijection, pairing formula, integer carries, collision-vector identity and sparse entropy inequality. They do not test the ineffective finiteness assertion of the Subspace Theorem.

[ww]: https://rstation.ai/problems/collatz/papers/91
[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
