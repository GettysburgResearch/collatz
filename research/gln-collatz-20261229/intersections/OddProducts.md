# Real-conditioned products of the actual odd states

**Proposed extension of [Products](Products.md).** This removes the affine shift $2x+1$. The point is to handle long even runs without assuming a fixed strip. All logarithms are binary. We use the same notation
$$
         \gamma=\log_2 3,\quad p=1/\gamma,\quad z=1-p,\quad
         \theta=H_2(p).
$$

Let $y_i$, $0\le i<K$, be consecutive **distinct odd states** of the ordinary process,
$$
       2^{g_i}y_{i+1}=3y_i+1,\qquad
       y_i\le 2^{N+o(N)},\qquad \log K=(\delta+o(1))N,\quad \delta>0.
$$
Indices in random samples are uniform and independent. With the same label hypotheses (2) as in Products on the odd clock, the conclusion
$$
 H\left(\prod_{j=1}^s y_{I_j}^{\sigma_j}\bmod 2^n\ \middle|\
                      \sum_{j=1}^s\sigma_j L_{I_j}\right)
                           \ \ge\ (1-\epsilon)n-o_s(N)           \tag{1}
$$
holds for every fixed $0<\alpha<\min(1,\delta/\theta)$, $n=\lfloor\alpha N\rfloor$, all sufficiently large fixed $s=s(\epsilon,\alpha,\delta)$ or larger and all signs, if
$$
                \delta\ge \frac{\theta}{1-\log_2 z}
                                 =0.3896401\ldots.                \tag{2}
$$
It also holds for all $\delta>0$ if the gaps are uniformly integrable under date sampling, allowing dependence of the required order on this tail bound. Below we give an intermediate sufficient condition for $0.305763<\delta<0.389641$.

The labels can include $i$ and $G_i=\sum_{j<i}g_j$ for every segment above. Indeed the mean gap is $\gamma+o(1)$ by summing log increments and using distinctness. In the strip $2^{N-o(N)}\le y_i\le2^{N+o(N)}$, include $\lfloor2^N\log y_i\rfloor$ as well. The increment is within $2^{o(N)}$ of $2^N(\gamma-g_i)$ and $g_i=O(N)$, so its entropy is $o(N)$ even with the cyclic exception. The exact signed log product bin at this resolution costs $O_s(1)$ extra bits given the labels.

## 1. Entropy at positions following odd dates

Expand to the full shortcut sequence from $y_0$ through $y_{K-1}$. There are $(\gamma+o(1))K$ states by summing the gaps. They are distinct because a repeated state would yield a repeated next odd state, counting the current state if odd. All are bounded by $2^{N+o(N)}$. Use cyclic parity letters $W_j$ on this longer sequence, starting at a uniform shortcut date, and write $p_N=\Pr(W_0=1)=p+o(1)$. Write $H_m=H(W_0,\ldots,W_{m-1})$, $h_l=H_{l+1}-H_l$. For an integer $R=N+o(N)$ exceeding every bit length we have
$$
          H_R\ge\delta N-o(N),\qquad
                 h_l\ge (H_R-H_l)/(R-l)
$$
as in [Products §1](Products.md). Write $b_l=H(W_l\mid W_0,\ldots,W_{l-1},\ W_0=1)$, with the entropy taken under conditioning on the event $W_0=1$. For any fixed integer $w\ge2$, put
$$
             a=\Pr(W_{-w}=\cdots=W_{-1}=0).
$$
The fundamental comparison for $l\ge1$ is
$$
               p_N\sum_{t=1}^{w} b_{l+t}\ \ge\ h_{l+w}-a.        \tag{3}
$$
Indeed the term indexed by $t$ is the entropy contribution of $W_l$ conditional on $W_{-t},\ldots,W_{l-1}$ on the event $W_{-t}=1$, weighted by its probability. It can only decrease by conditioning on the entire word from $-w$ through $l-1$. After this change all such words are counted at least once unless the first $w$ letters are zero. The total lost entropy is at most $a$.

For uniform integrability of gaps, choose $w$ large enough that $a$ is smaller than half the uniform positive lower bound for $h_{l+w}$ at $l\le n+O(1)$ from $H_l\le (\theta+o(1))l$. In fact each gap $g$ contributes at most $g\,1_{g>w}$ such dates. This proves a strictly positive lower bound in (3) in this case.

## 2. Charging a long zero interval against the prefix alphabet

Define $f(a)=(1-a)H_2(p/(1-a))$ for $0\le a\le z$. For $j\ge w$, conditioning on whether the previous $w$ letters were zero gives
$$
                   h_j\le f(\min(a,z))+o_w(1)+o_N(1).           \tag{4}
$$
Here $o_w(1)$ can be made small by taking $w$ large, then $o_N(1)$ by taking $N$ large for fixed $w$. To verify this, the event of $w$ zeros followed by a one has frequency $b\le 1/(w+1)$ by spacing. The right side before approximation is $aH_2(b/a)+(1-a)H_2((p_N-b)/(1-a))$, with zero mass terms omitted. Uniform continuity of finite-alphabet entropy gives (4), since $0\le a\le 1-p_N$. Thus for any fixed $\beta<1$ there is a positive lower bound in (3) uniformly over $1\le l\le \beta N+O(1)$ whenever
$$
             \delta>M(\beta),\qquad
 M(\beta)=\max_{0\le a\le z}\big((1-\beta)a+\beta f(a)\big).   \tag{5}
$$
Indeed use the secant from $H_{\lfloor\beta N\rfloor+O_w(1)}$ to $H_R$, (4) and monotonicity of $h_j$. Choose $w$ large enough compared with the strict margin in (5).

The concave function $f$ has derivative $\log_2((z-a)/(1-a))$ on $[0,z)$. For $\beta\ge\beta_0=1/(1-\log_2 z)$ the maximum is at zero, so $M(\beta)=\beta\theta$. When $\delta>\beta_0\theta$ and $\alpha<\min(1,\delta/\theta)$ we can take some $\beta\ge\alpha$ satisfying (5). At equality $\delta=\beta_0\theta$, take $\beta$ slightly below $\beta_0$ and above $\alpha$. Indeed the maximizing point is unique at $\beta_0$ and tends to zero from the left, where $f(a)-a>0$. Hence decreasing $\beta$ slightly strictly decreases $M$. More generally (5) at **any** $\alpha\le\beta<1$ suffices. The minimum possible $M$ is the unique solution $a_*$ of $f(a_*)=a_*$, approximately $0.3057627$. The lower bound follows by testing $a_*$ and equality is achieved at $\beta=1/(1-f'(a_*))$.

The leading role of the zero runs here is specific. An odd-state reading can miss the entropy carried at even starts. But a large mass of very long zero runs needed for this to happen depresses the whole prefix entropy budget.

## 3. Ratios have the same bit supply in bounded blocks

The cyclic law conditional on $W_0=1$ samples odd states uniformly. The parity/low-bit bijection and the negligible end correction transfer (3) to
$$
       H(y_I\bmod2^{l+w}\mid y_I\bmod 2^l)\ge c>0
                    \qquad (2\le l\le n+O(1)),                  \tag{6}
$$
shifting $l$ by one in (3). Use the **true** next odd state $Y=y_{I+1}$, with the extra final state used on the exceptional last date. The change of its law from that of $y_I$ costs $o(1)$ in these entropies. The increment in the multiplicative unit group is
$$
                   D=Y/y_I=3Y/(2^{g_I}Y-1).
$$
For fixed $g_I$, the last fractional linear map is an isometry on odd residues because its determinant is $-3$. The entropy of $g_I$ is $O(1)$ by bounded mean, for example by the code of $g_I-1$ ones followed by a zero. Thus for a sufficiently large fixed multiple $w'$ of $w$, chaining (6) and conditioning on $g_I$ gives
$$
        H(D\bmod2^{l+w'}\mid D\bmod2^l, g_I)\ge c'>0
                         \qquad(2\le l\le n-w').                \tag{7}
$$
For this deduction use (6) on $Y$ for the **whole** longer interval first, then subtract $H(g_I)$ just once. The isometry transfers the two residues simultaneously under the conditioning.

## 4. Filling longer blocks under multiplication

Take a fixed $L>w'$ and $L\le l\le n-L$. Condition on $g_I$ and $D\bmod 2^l$, denoting the low odd representative by $d$. Write $D=d+2^lV$ modulo $2^{l+L}$. Let $V'$ be an independent sample given the conditioning. From (7),
$$
                \Pr(V\not\equiv V'\pmod{2^{w'}})\ge c''>0.
$$
For example if this probability tended to zero, guessing by $V'$ and encoding the error with one flag and $w'$ bits on error would give vanishing conditional entropy. For $r$ independent factors with these separate conditionings, the product modulo $2^{l+L}$ equals
$$
          \prod_i d_i+2^l\sum_i V_i\prod_{j\ne i}d_j.
$$
The omitted terms contain $2^{2l}$. Divide the high sum modulo $2^L$ by the common odd unit $\prod_i d_i$ so the summands become $V_i/d_i$ with coefficients depending only on their own data.

For every character of $\mathbb Z/2^L$ of order at least $2^{w'}$, the expected squared absolute value of the conditional Fourier coefficient of $V/d$ is at most $1-c''(1-\cos(2\pi/2^L))$. Indeed it equals the expected cosine on $(V-V')/d$, and the event above forces a nontrivial root of unity. Independence raises this bound to the $r$th power for the high sum. The remaining characters number at most $2^{w'}$. By finite Fourier orthogonality the expected conditional collision probability is at most
$$
        2^{w'-L}+\left(1-c''(1-\cos(2\pi/2^L))\right)^r .
$$
Taking $r$ sufficiently large in terms of fixed $L$ gives conditional Shannon entropy at least $L-w'-1$ by Jensen. Conditioning only on the low bits of the product improves the bound. Partition the bits into consecutive $L$-blocks, omitting the first block and the final incomplete block. Choose $L$ large compared to $w'/\epsilon$ before choosing $r$. This proves [Products (5)](Products.md) for these odd ratios. Replacing the true successor by the cyclic successor again costs $o(1)$ for fixed $r$.

The transport argument [Products §3](Products.md) now gives (1). This proof uses the observed dates only through the finite entropy and height hypotheses. In particular it does not assume randomness of the gaps.

## Limit

The compatible labels in (1) carry the exponent information of the corrected heights $y_0\,3^i2^{-G_i}$. Conditional near-maximal low-bit entropy of ordinary products survives even these labels. The unknown is how to extract a sufficiently low **ordinary integer height** for a reading of these products. The high order required in this argument still prevents a contradiction by the product formula.
