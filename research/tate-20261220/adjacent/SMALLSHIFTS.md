# Resolving the angular law below the Brownian scale

**PROPOSED, source-qualified.** For integer values this uses [PR 239, LAW (2)][law]. For the assertion retaining clocks use the stronger [PR 239, Flow (2)][flow]. We use [Ties](TIES.md) and the prefix coupling in [Window §2](WINDOW.md). The input limit theorems have absolute errors. Here we obtain a **relative** result on a rare event even for shifts growing arbitrarily slowly. The proof does not assume a relative estimate at the integer boundary.

## 1. Two observations

Write $Y_i=S^n X(2^i u)$ and $T_i$ for the total shortcut time in these n odd steps, with the uniform unit u of [Rotation](ROTATION.md). Put
$$
         G_{ij}=\frac{j-i+T_i-T_j}{\sqrt n},\qquad i<j .
$$
Take any integer sequence $r=r(n)\to\infty$, $r=o(\sqrt n)$.

* On **unequal** integer pairs, in total variation of finite measures,
$$
     \frac{\sqrt n}{r}\,\mathcal L(Y_0,Y_r)\big|_{y\ne z}
            \longrightarrow \frac1{\sqrt{2\pi}}\,
                   (\pi_*\otimes\pi_*)\big|_{y\ne z}.             \tag{1}
$$
* Call the comparison distinct if $G_{0r}\ne0$ or $Y_0\ne Y_r$. As finite measures, weakly in the real gap and with discrete integer marks,
$$
 \frac{\sqrt n}{r}\,\mathcal L(Y_0,Y_r,G_{0r};\ {\rm distinct})
     \ \longrightarrow\ \frac1{\sqrt{2\pi}}\,
      \pi_*\otimes\pi_*\otimes
        \left[\mathbf1_{x>0}\frac{x}{4}e^{-x^2/8}\,dx\right].      \tag{2}
$$
In particular the Rayleigh gap occurs even without conditioning the two integer marks to differ. The rescaled mass with negative gap, or zero gap and unequal landings, tends to zero. The unscaled clock atom at zero has mass $1-(1+o(1))r/\sqrt{2\pi n}$. The coordinates on the right are independent after normalization.

The restriction $r\to\infty$ matters to this proof. At fixed r an initial grade tie followed by a split can cost the same order as the main term.

## 2. A single link on the common tape

Use the common cut $N=\lfloor n/2\rfloor$. Denote by $p_n(r)$ the probability that row zero at columns $0,r$ is not fused by this cut. We claim
$$
               \limsup_n\frac{\sqrt n}{r}p_n(r)
                                       \le \sqrt{2/\pi}.           \tag{3}
$$
In the prefix model of Window, after common date one the gap h is binomial $(r,1/2)$ and the expected square root of the normalized displacement is bounded. We spell out the needed uniformity, since the fixed-chart last line of Ties (1) alone does not yield (3).

For $h=o(\sqrt N)$, $h\ge1$, the first-tie tail is $(\kappa+o(1))h/\sqrt N$ uniformly in the intercept, $\kappa=2/\sqrt\pi$. The stopping proof in Ties §3 at $M=\lceil a\sqrt N\rceil$ is uniform in $0<h<M$: its error **after division by $h/\sqrt N$** is $O(\sqrt a)$ plus the upper-exit approximation errors for fixed a. For $h=0$ the tail is zero. Ties before $(1-\epsilon)N$ followed by nonfusion to N have total probability $O_\epsilon(1/\sqrt N)$ by the displacement estimate. For later ties simply include all paths with no tie through $(1-\epsilon)N$. Average over $h\le r$ and let $\epsilon$ decrease to zero. Since $r\to\infty$ the extra cost disappears. This proves (3).

## 3. Chaining at the level of measures

Let $m=\lfloor c\sqrt n/r\rfloor$ with fixed $c>0$, $R=mr$. Consider the chain of columns $0,r,\ldots,R$, all at row zero. Let F be the number of consecutive links unfused at common N and I the extreme nonfusion indicator at that cut. Then
$$
 \limsup_n\mathbb E(F-I)
              \le c\sqrt{2/\pi}-\operatorname{erf}(c/\sqrt2)
              =O(c^3) \quad(c\downarrow0).                       \tag{4}
$$
Indeed each link has probability at most $p_n(r)$, since the starting address can be shifted uniformly and extra common dates discarded. For the extremes use the moving-gap grade lower bound in Ties as in Window §5. All positions are measured before the first possible terminal landing.

A fused link has the same integer mark and the same **shifted** clock $T_i-i$ on both sides. If $F=1$, the extreme comparison is precisely the single unfused comparison, preserving both ordered marks and $G$ by telescoping. If $F=0$ they all agree. Hence for any function of the ordered marks and the signed gap, bounded in modulus by one and zero at equal marks and zero gap, the absolute difference between the sum over links and the extreme value is at most $3(F-I)$, since $F+1\le3(F-1)$ for $F\ge2$. Taking expectations uses stationarity of the individual comparisons without conditioning on the cut. After dividing by c, (4) costs $O(c^2)$ as c decreases. The normalization $m/c$ can be replaced by $\sqrt n/r$ using (3).

For (1), use tests vanishing at equal marks. At the extremes [LAW][law] gives in total variation the product restricted off the diagonal times $\operatorname{erf}(c/\sqrt8)$. Divide by c and then send c to zero. For (2), at fixed c apply [Flow][flow] with its **exact** clock coincidence indicator. The two starting positions are $0,c$ and elapsed Brownian time is two. On coincidence the two marks agree in the limit. The difference away from zero is Brownian motion of variance rate two killed at zero, so at the terminal date its subdensity is
$$
       \mathbf1_{x>0}\frac{1}{\sqrt{8\pi}}
                \left(e^{-(x-c)^2/8}-e^{-(x+c)^2/8}\right).
$$
The two marks there are independent of the gap and of each other. Division by c and dominated convergence give (2), using bounded continuous test functions with the distinct indicator imposed separately. Using also the exact unequal-mark, zero-gap event at the extremes in the chain comparison shows it is negligible even at this normalization. This proves the assertion on the atom.

## 4. Consequence for actual integer components

Let $b_n\to\infty$ at any speed. The probability that $Y_0,Y_r$ do not meet within $b_n$ odd returns on each side is
$$
        \frac{r}{\sqrt{2\pi n}}\left(1-\sum_Cw_C^2+o(1)\right).     \tag{5}
$$
Indeed this is an off-diagonal test varying with n, allowed in (1), and on the product law take dominated convergence. Formula (5) includes distinct cycles and escaping components. It provides a scale at which the coefficient is identified, without deciding whether it is zero. By contrast (2) has nonvanishing mass irrespective of convergence. Merely proving that the two clocks nearly coincide on the original probability scale does not suffice.

[law]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FLOW.md
