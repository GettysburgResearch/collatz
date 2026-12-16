# Exact inverse tail constant and the singular law of large gains

**PROPOSED for the maximum incoming gain.** The tilted law, its dimension and an analogous Gaussian transition for a different conditioning occur in [Weaver 9 §§3–6](https://rstation.ai/problems/collatz/papers/9). See [prior work](PRIOR.md). This strengthens [Inverse §§1–3](INVERSE.md) using a scalar flux identity. The normalized large-gain sets converge weakly to a constant times a singular measure supported on all ternary units. We compute its local dimension. The arguments are for ternary Haar measure. They provide no automatic control on the shrinking positive-integer test of Inverse §5.

Use the shortcut affine branches
$$
F_0(z)=z/2,\qquad F_1(z)=(3z+1)/2
$$
on $\mathbb Z_3$ and the maximum incoming gain $D$ of Inverse. With $\mu$ Haar probability, put
$$
\nu_t(B)=e^{2t}\mu\{z\in B:D(z)>e^t\},\qquad G(t)=\nu_t(\mathbb Z_3).
$$
For some constant $0<c\le1$ and a probability measure $\sigma$,
$$
 \nu_t \ \longrightarrow\ c\sigma\quad\text{weakly as } t\to+\infty,
 \qquad
 \sigma=\tfrac14(F_0)_*\sigma+\tfrac34(F_1)_*\sigma.              \tag{1}
$$
Here $\sigma$ is the unique stationary law for these weights. For $\sigma$-almost every $z$,
$$
 \lim_{q\to\infty}\frac{-\log\sigma(z+3^q\mathbb Z_3)}{q\log3}
 =\frac83\log_3 2-1\ \approx 0.68248.                             \tag{2}
$$

## 1. An integrable loss

Write $a=\log2$, $b=\log(3/2)$ and $m=(3b-a)/4>0$. Consider
$$
 L(t)=\tfrac14G(t+a)+\tfrac34G(t-b)-G(t).
$$
For $t\ge0$ the large-gain set is exactly the union of the images of the two tests at $t+a,t-b$ under $F_0,F_1$, respectively. Indeed an incoming witness must have a last step, and deleting it gives the indicated test. Those branches scale Haar measure by $1,1/3$. Thus $L(t)$ for $t\ge0$ is $e^{2t}$ times the measure of the overlap. For $t<-a$ all three values are given by $G(v)=e^{2v}$. By Inverse, $G$ is bounded above everywhere and bounded below by a positive constant on the positive half-line.

Telescoping across a cutoff $u$ gives
$$
 \int_{-\infty}^u L(t)\,dt
 =\tfrac14\int_u^{u+a}G(t)\,dt-\tfrac34\int_{u-b}^uG(t)\,dt.      \tag{3}
$$
Boundedness and nonnegativity of the loss on the positive half-line give $L\in L^1(\mathbb R)$. This uses no independence of different inverse branches.

## 2. A unique scalar limit without a renewal hypothesis

For any sequence $u_i\to+\infty$, the functions $e^{-2v}G(u_i+v)$ are nonincreasing in $v$ and locally uniformly bounded. By subsequence extraction on rational points and monotonicity, $G(u_i+\cdot)$ has a subsequence converging locally in $L^1$ to a bounded function $J$. Since translates of $L$ tend to zero locally in $L^1$, this limit satisfies almost everywhere
$$
 J(v)=\tfrac14 J(v+a)+\tfrac34 J(v-b).
$$
Iterate $n$ times. The result is a binomial average at $v-nb+j(a+b)$ with weights $\operatorname{Bin}(n,1/4)$. Comparing with the same average shifted by $a+b$, the essential supremum of the difference is at most twice $\|J\|_\infty$ times the maximum binomial mass, tending to zero by unimodality and Stirling. Hence $a+b$ is a period almost everywhere. The equation gives $b$ as another period. Their ratio is irrational by unique factorization, so $J$ is constant almost everywhere, for instance by convolving with smooth approximate identities.

Equation (3) now forces the **same** limit on every subsequence,
$$
 c=-m^{-1}\int_{\mathbb R} L(t)\,dt.
$$
It is positive by the lower bound of Inverse. Local $L^1$ convergence promotes to pointwise convergence at $v=0$ by monotonicity of $e^{-2v}G(u_i+v)$ and continuity of $ce^{-2v}$. This proves $G(t)\to c$. In particular $L(t)\to0$ pointwise.

## 3. The conditional ternary law

For $t\ge0$ the signed difference
$$
 \tfrac14(F_0)_*\nu_{t+a}+\tfrac34(F_1)_*\nu_{t-b}-\nu_t
$$
is positive with mass $L(t)$. Iterate a fixed number $n$ of times for $t>nb$. The total error tends to zero. At depth $q$, each composition containing at least $q$ ones is constant modulo $3^q$. Its input mass tends to $c$ regardless of the fixed time shift. The total weight of other compositions is at most $\Pr[\operatorname{Bin}(n,3/4)<q]$. First let $t$ tend to infinity and then $n$ tend to infinity. This proves (1) on each cylinder, hence weakly by compactness. Explicitly, $\sigma$ is the law of
$$
 \lim_{n\to\infty} F_{u_1}\circ\cdots\circ F_{u_n}(0)
$$
with independent bits of mean $3/4$ listed from the endpoint backwards. The same contraction argument gives uniqueness. Its support is exactly $\mathbb Z_3^\times$. One occurrence of $F_1$ makes a unit, and $F_0$ acts transitively on units at every finite depth. For the latter, 2 has order $2\cdot3^{q-1}$ modulo $3^q$, by $v_3(4^{3^j}-1)=j+1$ from binomial expansion. Any number of initial zero bits has positive probability.

## 4. Why different histories do not destroy the dimension

Stop the reverse bits at the $q$-th one. In forward order this word consists of $q$ blocks $10^r$ with independent lengths, $\Pr(r=j)=(3/4)4^{-j}$. Its total length $n_q$ satisfies $n_q/q\to4/3$ almost surely. The word has probability $3^q4^{-n_q}$ and fixes one depth-$q$ cylinder. Its real correction $R_w$ from Inverse has expectation $q/3$. Indeed each block has correction $1/3$ and reciprocal gain $2^{r+1}/3$ of mean one. Contributions from later blocks are multiplied by the preceding reciprocal gains.

Write $\beta=(8/3)\log_3 2-1$. The mass of the sampled cylinder is at least its word probability $3^{-(\beta+o(1))q}$, giving the upper bound for the exponent in (2). For the other direction fix $\delta>0$. Eventually almost surely,
$$
 n_q\le2q,\qquad 3^q4^{-n_q}\le 3^{-(\beta-\delta)q},
 \qquad R_w\le 3^{\delta q},
$$
by the strong law, Markov and summability. At any fixed $q,n_q$ a given cylinder fixes $B_w$ modulo $3^q$ and $0\le B_w\le 3^{(1+\delta)q}$. Each intercept determines at most one word by [Inverse §3](INVERSE.md). Thus any one cylinder gets at most
$2q(1+3^{\delta q})3^{-(\beta-\delta)q}$ from words meeting these bounds.
At most $3^{(\beta-3\delta)q}$ cylinders have mass exceeding $3^{-(\beta-3\delta)q}$. The probability of reaching any such cylinder **with a word meeting the bounds** is summable. Borel–Cantelli and then $\delta\downarrow0$ give (2). The limit is below one, so the law is singular. Indeed for any $\beta<\gamma<1$ the cylinders of mass above $3^{-\gamma q}$ have summable total Haar measure as $q$ varies, yet contain a typical $\sigma$ point for all sufficiently large $q$.

## 5. Interpretation

The weights $1/4,3/4$ come from squaring the affine gain and multiplying by the ternary volume ratio. They describe which inverse histories dominate the **rare event in Haar measure**. Formula (1) applies to fixed continuous probes, including every fixed finite-order character. It cannot be applied uniformly through the full frequency range growing with the gain threshold. A hypothetical positive escaping endpoint could follow an exceptional history with zero $\sigma$ probability.
