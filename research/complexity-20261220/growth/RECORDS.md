# No cheaper history at any earlier clock

**Proposed strengthening of [Synchronous](SYNCHRONOUS.md).** The same exponent survives allowing the smaller partner to arrive **earlier**. Here we also construct positive-probability paths whose affine multipliers dominate every history on a fixed ternary endpoint. The ternary assertion samples the starting trits independently of the parity stream. It does not yield a single divergent ordinary orbit.

## 1. Endpoint histories and records

Keep the word notation of Synchronous. Write $\lambda=\log_2 3$, $\alpha=1/\lambda$ and $S(w)=\lambda q(w)-|w|$. Define

$$
              C(w)=2^{-|w|}D(w)\pmod{3^{q(w)}}.
$$

The word is **eligible** at a ternary endpoint $y$ if $y\equiv C(w)\pmod{3^{q(w)}}$. A trajectory arriving from an ordinary integer always satisfies this test. Conversely, the affine inverse $(2^{|w|}y-D(w))/3^{q(w)}$ is defined over $\mathbb Z_3$ for any eligible $y$. Composable histories have composable eligibility by the affine identity. See [PR 244, INVERSE §1](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/INVERSE.md#L7-L23) for the maximum incoming multiplier viewpoint.

Among eligible words of length at most $t$ take the largest score S and break ties by largest $D$. This picks a unique word, since different $(t,q)$ have distinct scores and the fixed $(t,q)$ intercepts are distinct. If this winner has length $t$, call it the record at $t$. The empty word is eligible at every endpoint. A later record at the same endpoint always has strictly greater score.

We prove these two assertions.

1. For every $\alpha<p<1$ a Bernoulli-$p$ parity stream has positive probability of giving a record at **each** length $t$ simultaneously at every endpoint eligible for the given prefix.
2. If also
   $$
                  \Gamma=(3p)^\alpha(1-p)^{1-\alpha}>1,           \tag{1}
   $$
   let $z$ independently have Haar probability on $\mathbb Z_3$ and form $y_t=(3^{Q_t}z+D(w_t))/2^t$, with $w_t$ the length-$t$ parity prefix. With positive probability for **every** $t$, $w_t$ is the preferred maximum-score word over **all finite lengths** eligible at $y_t$. The parameter range includes an open interval just above $\alpha$, since at $p=\alpha$ the value in (1) is $2^{1-h_2(\alpha)}>1$.

## 2. Proof of the first assertion

For a length-$s$ random word $u$, consider the possibility of a same-length word $v$ with

$$
 q(v)\ge q(u)+r,\qquad D(v)\equiv D(u)\pmod{3^{q(u)}}.
$$

For fixed $r\ge1$, this event increases with $s$ under extension by common bits. Uniformly in $s$ its probability is $O_p(\exp(-c_p r))$ for some $c_p>0$.

Indeed for some $0<\eta\le1$,
$$
           (1-p)2^\eta+p(2/3)^\eta<1
$$
by differentiating at zero. The bound $\sup_s\mathbb E R(u)^\eta<\infty$ follows by subadditivity from the sum for $R$ in Synchronous, since each summand at position i is at most $2^i3^{-Q_i}$, with the count taken **before** that position. Restrict to $R(u)<B$ for integral $B\ge1$, costing $O_p(B^{-\eta})$ in probability. For exact count difference $l\ge r$ select one such v for each u. A given v determines the group of u, which contains at most B words in the restriction. Each u weighs $\rho^l$ times its selected v, with $\rho=(1-p)/p$. Summing bounds the probability by $O_p(B^{-\eta}+B\rho^r)$. Take $B=\lceil\rho^{-r/2}\rceil$. By monotonicity the bound also covers **any** length s from the same starting point.

Now prepend $k$ ones to a random Bernoulli-$p$ stream, where $k$ is a sufficiently large fixed constant. With probability bounded below independently of k the remaining stream belongs to $E_\infty$ from Synchronous. All suffixes starting within the prepended ones then pass the same-length test. For $d>k$, except on an event of probability $O_p(e^{-c k})$,
$$
                 Q_d-\alpha d\ge (p-\alpha)d/2
$$
simultaneously, by the binomial lower-tail inequality and summation over d. The initial prescribed ones only help this inequality. Independently of the choice of prefix length to be tested, discard also all events in which the suffix after any $d>k$ has any same-length competitor as above with count advantage at least $\lceil(p-\alpha)d/2\rceil$. By the previous bound and summation these cost $O_p(e^{-c' k})$. A positive probability remains, including after paying $p^k$ for the prepended ones.

Suppose a length-t prefix has an eligible competitor at an endpoint of that prefix, on the shorter clock $t-d$ with $1\le d\le t$ and strictly higher score. Then the competitor must have more than $Q_t-\alpha d$ odd departures. The suffix of our prefix after d steps has $Q_t-Q_d$ odd departures. Thus the competitor has strictly more odd steps than the suffix, by more than $Q_d-\alpha d>0$. These two words have equal lengths and a common eligible endpoint, so their intercepts agree modulo $3^{Q_t-Q_d}$. For $d\le k$ this contradicts membership of that suffix in E. For larger d it contradicts the events retained above. The same-clock comparison follows directly from E. This proves assertion 1.

## 3. Proof of the second assertion

For each endpoint $y$, give an eligible word w of length t and count q weight
$$
                    f(w)=(3p)^q(1-p)^{t-q}.
$$
Integrated over Haar endpoints, its weight becomes $p^q(1-p)^{t-q}$. This is exactly the joint law of prefix and endpoint under the model of assertion 2. In particular all words of length t have total integrated weight one.

At a common endpoint compare a record at t to the next record at $t+d$. The increase in count exceeds $\alpha d$, so the weight ratio is at least $\Gamma^d$. Send each nonfinal record to the next record. This map is injective at fixed endpoint. Let $a_t$ be the integrated weight of records and $b_t$ that of records for which no later record exists. Summing charges from $0\le t\le N$ gives
$$
 \sum_{t=0}^N(a_t-b_t)
 \le \Gamma^{-1}\sum_{t=0}^N a_t
       +\sum_{j>N}\Gamma^{-(j-N)}
 \le \Gamma^{-1}\sum_{t=0}^N a_t+1/(\Gamma-1).
$$
This allows infinite record sequences. By assertion 1, $\inf_t a_t>0$. Thus the lower Cesàro limit of $b_t$ is positive. But $b_t$ is nonincreasing. If at an earlier date there were any better eligible word, append the actual remaining suffix to it. This preserves eligibility and the score advantage, or the larger intercept in case of a score tie. Thus a final record at t forces a final record at each earlier prefix on the same path. The nested events have a positive-probability intersection.

## 4. Ordinary consequence of assertion 1

There are $2^{(h_2(\alpha)+o(1))n}$ positive n-bit integers $x$ for which every $T^i(x)$, $1\le i\le n$, exceeds x and cannot be reached by any $0<m<x$ in $0\le j\le i$ steps. To prove the lower bound, take prefixes with the record property of assertion 1 and use the top-bit argument in Synchronous §5. The empty word as a competitor forces every prefix multiplier above one. At fixed length a smaller actual launch could only have lower score, by the tie rule. For unequal scores write $A=3^q/2^i$ and $A'=3^s/2^j<A$. With $j\le i$ this implies $s<q$ and
$$
                 A/A'-1\ge 2^{-(i-j)}
$$
by integrality of $3^{q-s}$. For $s\ge1$ we have $R(v)\le 2^{j-s}\le x2^{-(i-j)}$, so
$$
                     T^j(m)=A'(m+R(v))<Ax.
$$
For $s=0$ the same strict inequality follows from $R(v)=0$. This proves the claim. The upper bound is already in Synchronous.
