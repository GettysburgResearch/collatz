# The share of a local interval that meets the base trajectory

**PROPOSED, conditional on [Order](ORDER.md) and [Additive](ADDITIVE.md) and their inputs.** The calendar comparison follows the comparable-height work of [Lean Assurance Lab 355, C1356–C1357](https://rstation.ai/problems/collatz/papers/355). See Additive for related moving-offset results and the distinction between a first meeting and eventual agreement. Here we calculate a distribution over ordinary starting integers. Each integer is tested against an entire interval of other launches.

## 1. A local random fraction

Let $T$ be the shortcut map, $d=2-\log_2 3$, $B\to\infty$, $R\to\infty$ and $X=B2^R$. Draw x uniformly from the integers of $[c_1X,c_2X)$ with $0<c_1<c_2$ fixed. Two launches meet above B if they have a common state before either first reaches a state at most B. The dates need not agree.

Take $0<a<1$, $\log_2 H=(1-a)R+o(R)$, with H a positive integer. Form
$$
 P(x)=\frac1H\#\{0\le D<H:\ x+D\text{ meets }x\text{ above }B\}.
$$
Here and below D is integral. Use the standard normal distribution function F. Let Z be standard normal and independent of a pair of nonnegative random variables $(U,V)$ whose joint survival is
$$
     \Pr(U>u,\ V>v)=\operatorname{erfc}(c(u+v)),\qquad
     c=\sqrt{\frac{1-a}{4a}},\qquad u,v\ge0.
$$
This law has density $4c^3(u+v)e^{-c^2(u+v)^2}/\sqrt\pi$ on the positive quadrant. We obtain
$$
          \boxed{\qquad P(x)\ \Longrightarrow\ F(Z+V)-F(Z-U).\qquad}         \tag{1}
$$
Its mean is $(2/\pi)\arcsin\sqrt a$ by Additive. Its k-th moment is
$$
    \mathbb E\operatorname{erfc}
    \left(c\left(\max_{0\le i\le k} Z_i-\min_{0\le i\le k} Z_i\right)\right),
                                                                                \tag{2}
$$
for independent standard normals $Z_i$. The limit is nonconstant and lies strictly between zero and one almost surely. In particular, for every sequence $\epsilon_R\downarrow0$ the proportion of x with $P(x)\le\epsilon_R$ or $P(x)\ge1-\epsilon_R$ tends to zero. At the endpoints $a=0$ and $a=1$ the first moment alone gives convergence in probability to 0 and 1 respectively under the hypotheses of Additive.

There is a simultaneous version of (1). Use any fixed finite list of intervals of integer launches
$$
       \lfloor\lambda_i x\rfloor+E_i+D,\quad 0\le D<H_i,\qquad
       \lambda_i=3^{M_i}2^{-\nu_i},\quad
       \frac{2M_i-\nu_i}{\sqrt R}\longrightarrow s_i .
$$
The $M_i,\nu_i,E_i,H_i$ are integers, $|\log_2\lambda_i|=O(1)$, $H_i>0$ and
$$
       \log_2 H_i=(1-a)R+o(R),\qquad
       \log_2(1+|E_i|)\le(1-a)R+o(R).
$$
Write $P_i(x)$ for the share of this interval meeting x above B. With the **same** random variables as in (1) for all coordinates,
$$
       \boxed{\quad (P_i(x))_i\ \Longrightarrow       \left(F(Z+V-s_i/\sigma)-F(Z-U-s_i/\sigma)\right)_i,\qquad
          \sigma=\sqrt{2(1-a)/d}.\quad}                                    \tag{3}
$$
For instance the shares on the left and right of x at this exponent differ by $o(1)$ in probability, although each has a nonconstant limit law. One may replace the meeting test by equality of first states at most B requiring both to exist.

## 2. A vector version of smoothing

Use $L_B$, $\Phi(w)=e_{L_B(\lfloor w\rfloor)}$ and $A_H$ of Additive, including the extra symbol for failure. Use real x uniform on the same shell for now. Write
$$
   u_i=2M_i-\nu_i,\qquad Q_i(x)=A_{H_i}\Phi(\lambda_i x+E_i).
$$
Add the reference window $i=0$ with $H_0=\min_{i\ge1}H_i$, $\lambda_0=1$, $M_0=\nu_0=E_0=0$. Take
$$
  n=\left\lfloor\frac{\log_2 H_0-R^{3/4}}d\right\rfloor,\qquad
  r=R-dn\sim aR,\qquad y=2^{-dn}x.
$$
Let $v=V_n-2n$ for the sum $V_n$ of n independent positive geometric letters with probabilities $2^{-j}$ at $j\ge1$. Uniformly for $|z|\le H_0$ we have
$$
       \mathbb E_x\left\|Q_i(x+z)-
         \mathbb E_v\Phi(2^{[u_i-v]_d}y)\right\|_1=o(1).                    \tag{4}
$$
The norm here is the sum over all symbols. The uniformity concerns the displayed integrated error for each fixed z.

To see this, the first part of [Additive §3](ADDITIVE.md) replaces the initial interval by the average of intervals multiplied by $G_v=2^{-dn-v}$. For every initial x and z the error for each assignment of signs to symbols is bounded by the same $o(1)$, by the high-interval estimate [Diffusion §2](../dual/DIFFUSION.md) iterated to the n-th odd departure. The smallest width still has retained log width at least $R^{3/4}-O(\sqrt R\log R)$ and all translated initial intervals lie in a fixed-factor shell. Thus the estimate is pointwise before taking the supremum over sign assignments. This gives the sum norm of the error also as $o(1)$ without a factor for the number of symbols.

On the retained clocks $|v|\le\sqrt R\log R$ we have
$$
          G_v(H_i+|E_i|+\lambda_i H_0)\le2^{o(R)} .
$$
Removing any fixed displacement inside the scaled interval costs $o(1)$ in the integrated sum norm. Indeed two unit coordinate vectors have distance at most twice the indicator of failure to merge by time $\lfloor r/4\rfloor$. The pair bound of [Two groups (2)](../dual/TWOGROUP.md) at gap zero, applied to each of the at most two possible floor displacements, gives $o(1)$ as in Additive (5). Average over the interval. The remaining argument is $G_v\lambda_i x$. Its log difference from $2^{[u_i-v]_d}y$ is an integer multiple $dj$ of d with $|j|\ll1+|v|+|M_i|$. The comparison [Arcsine (4)](ARCSINE.md) from the same pair bound therefore costs $O(\sqrt{(1+|j|)/r})=o(1)$. It too bounds the failure of an actual merger while both paths are above B. This proves (4), hence also
$$
              \sup_{|z|\le H_0}\mathbb E_x\|Q_i(x+z)-Q_i(x)\|_1=o(1).          \tag{5}
$$

## 3. Common-symbol moments

We can repeat entries of the list in §1, so it suffices to compute a product with one occurrence of each of k listed coordinates. First use the common symbol $L_B$ for the comparison with x. For real x the moment to compute is
$$
                  \mathbb E_x\sum_b \Phi(x)_b\prod_{i=1}^k Q_i(x)_b,
                                                                                \tag{6}
$$
where b runs over the symbols. The original integer sampling changes (6) by $o(1)$, since moving each window endpoint by a bounded distance costs $O(1/H_i)$ and the base label already uses the floor. The source end cells cost $O(1/X)$.

Translating x by any $0\le z\le H_0$ costs $O(H_0/X)$ at the ends. Replace $Q_i(x+z)$ by $Q_i(x)$ using (5) and the bound one on each factor. Average in z. The reference vector $\Phi(x)$ in (6) is now replaced by $Q_0(x)$. Apply (4) to each vector with independent clocks $v_i$, including $i=0$. Every replacement costs $o(1)$ by telescoping in the sum norm. The resulting expression is the probability that the $k+1$ symbols
$$
                        L_B(\lfloor2^{[u_i-v_i]_d}y\rfloor),
                           \qquad 0\le i\le k,
$$
are all equal. This is a single common real y at available rank r and a list of integer indices $w_i=u_i-v_i$.

Restrict the indices to $|w_i|\le K\sqrt r$. The omitted probability becomes arbitrarily small as K increases by the variance $2n$ of each clock. By [Order (1)](ORDER.md) and a finite union bound, conditional on any such indices, all symbols agree if the outer two agree, with error $o(1)$ uniform in the indices. Thus by Order (2), after removing the truncation the moment in (6) equals
$$
              \mathbb E\operatorname{erfc}
              \left(\sqrt{\frac d{8r}}(\max_i w_i-\min_i w_i)\right)+o(1).
$$
By the central limit theorem $w_i/\sqrt R$ converge jointly to $s_i+\sigma Z_i$ with $s_0=0$. Since $\sigma\sqrt{d/(8a)}=c$, the moment limit is
$$
           \mathbb E\operatorname{erfc}
           \left(c\left(\max_i (Z_i+s_i/\sigma)-\min_i(Z_i+s_i/\sigma)\right)\right).
                                                                                \tag{7}
$$

Conditional on the normals, (7) tests that all $Z_i+s_i/\sigma$ lie in $[Z_0-U,Z_0+V]$, by the joint survival formula and inclusion of the reference index. Conditioning instead on $Z_0,U,V$ gives the product of the k coordinates claimed in (3). Polynomial approximation on the compact cube proves convergence in distribution. For the base window this proves (2).

## 4. Restoring the first meeting

Nonarrival contributes $o(1)$ in each averaged marginal by [Additive §2](ADDITIVE.md), since all launches stay in a fixed-factor shell with probability mass $O(1/X)$ per integer. The common-symbol first moments for each window agree in the limit at B and $2B$ by the proof above, since changing R by one leaves every scaled parameter unchanged. Equality of symbols at $2B$ implies equality at B. If both launches arrive at $2B$ with equal symbols then they meet above B, since each first state at most $2B$ was reached from a state exceeding $2B$. A meeting above B also forces equal symbols at B. Thus the mean absolute discrepancy between each symbol share and the meeting share is $o(1)$. This proves (3) and (1).

The argument gives convergence for a uniformly sampled base integer. It leaves room for exceptional starting integers even in the assertion about vanishingly small shares.
