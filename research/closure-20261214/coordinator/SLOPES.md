# Reading all cycle speeds and escape from one sign change

**Proposed written result with research inputs.** There is a single relative-width test of the stationary real and ternary series whose total mass always tends to one. Conditioned by this test, the time of a change of sign in the **real partial sum** has a limit law with a separate speed for the standard basin, another speed for each distinct period ratio, and one universal speed for escapes of any growth rate. Each speed has a Gaussian transition. Two or more distinct speeds give a nonzero limiting variance. Exclusion of such a variance is **open**.

The inputs are [CROSSOVER](CROSSOVER.md), [PR 229, DIAGONAL §§1–2][d] and simple-path packing in [PR 231, RECORD_CONES §1][p]. For related tests using one-sided widths, compare [PR 233, STRIP][s] and [PR 238, TRIT_MOMENTS][t], especially the negative rational terms in §4 of the latter. The variation here uses a width proportional to the **observed target**. This cancels the possible exponential growth of an escaping target in the residual clock.

[d]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md
[p]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[s]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/STRIP.md
[t]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/TRIT_MOMENTS.md

## 1. The observation

Take a fair word, first bit outermost, and the two stationary limits $(R,Z)$ as in [TRIT_FIBRES](TRIT_FIBRES.md). Write $\beta_j$ for the real partial sum from 0 through the j-th one. Use binary logs, $\gamma=\log_2 3$ and $\omega=2-\gamma$. On pairs of a word and a positive odd D use the finite measure
$$
  \sum_{D>0\ {\rm odd}}\frac{2\cdot(16/3)^g}{D}\,
  \mathbf1_{\{D<R<D+D(9/16)^g,\ \ Z\equiv D\bmod 3^g\}}\,
            d\Pr\,\delta_D .                                      \tag{1}
$$
Its mass tends to 1. On this measure observe the single random integer
$$
                   K_g=\min\{k\ge1:\beta_{g+k}>D\}.
$$
It exists since the partial sums increase to R, and $\beta_g<D$ as proved below. The congruence uses only the first g ones. The subsequent sign test uses no further ternary information.

For an odd positive integer x, put $Sx=(3x+1)2^{-v_2(3x+1)}$. Define $c(x)$ by the following alternatives.

| Orbit | $c(x)$ |
| --- | --- |
| Reaches 1 | 1 |
| Reaches any other cycle, with l shortcut steps per q odd departures | $2-(l/q-\gamma)/\omega$ |
| Escapes | 2 |

Every nonstandard cycle has $1.99<c(x)<2$. Indeed $l/q-\gamma$ is the average of $\log_2(1+1/(3u))$ over its odd states u, each greater than 200 by direct iteration.

Under (1), as finite measures, with convergence also of every fixed positive moment,
$$
            {\cal L}(K_g/g)\ \longrightarrow\
               \sum_{x>0\ {\rm odd}}2f(x)\,\delta_{c(x)}.           \tag{2}
$$
Here f is the real stationary density at integers. It is strictly positive. For each fixed $c\in[1,2]$ and real z the mass at
$$
                   K_g\le cg+ z\sqrt{2cg}/\omega
$$
tends to the mass in (2) strictly below c plus $\Phi(z)$ times its atom at c. This includes c equal to 2 even if an infinite sequence of cycle speeds accumulates there.

In particular these two statements are each equivalent to positive ordinary Collatz, with probabilities obtained by dividing (1) by its mass.
* $\liminf_g\Pr(K_g>3g/2)=0$.
* $\liminf_g\operatorname{Var}(K_g/g)=0$.

The variance criterion has no prescribed center. The standard speed has positive mass already from $x=1$. A failure supplies a second point at a distance of at least 0.99. Thus if its total odd f-mass with factor two is p, the limiting variance is at least $0.99^2p(1-p)$.

## 2. Pull back the real width

Let $L=L_g(x)$ be the time of g next-odd steps of x. Stop at the g-th one. Each prefix of length L has probability $2^{-L}$ and multiplier $3^g 2^{-L}$. As in [DIAGONAL][d], trit legality is exactly that the inverse residual x be a positive ordinary odd integer. Inverting a gap of size a sends a positive odd y to $(2^a y-1)/3$, again positive and odd if integral. The prefix determines the gaps in reverse, with $D=S^g x$ and $\beta_g=D-3^g2^{-L}x<D$. Conversely every positive odd x gives one summand of this kind.

On the remaining independent series $R'$ the interval becomes
$$
     x<R'<x+h_g(x),\qquad
     h_g(x)=D\,2^L(3/16)^g
       =(9/16)^g\, x\prod_{i<g}\left(1+\frac1{3S^i x}\right).
                                                                    \tag{3}
$$
The prefactor times the probability of the prefix is exactly $2/h_g(x)$. Thus the total contribution is at most $C/(1+x)^2$ by the density bound, and tends to $2f(x)$ by continuity since $h_g(x)\le (3/4)^g x$. The sum tends to one by the odd-mesh identity in [DIAGONAL (4)][d]. The remaining sign comparison is the comparison of the partial sum of the residual series to x.

For every fixed x,
$$
                 m_g(x)=-\log_2 h_g(x)=\omega c(x)g+O_x(1).         \tag{4}
$$
For a cycle this follows by taking one period of (3) after a finite preperiod, including $l/q=2$ at 1. For escape the sum of the logarithmic corrections is bounded by simple-path packing [RECORD_CONES][p]. There is no requirement on the speed of escape or on the existence of its parity frequency.

By [CROSSOVER (2)](CROSSOVER.md), for $k=c(x)g+O(\sqrt g)$ the conditional mass fraction of $K_g\le k$ in this x term is
$$
           \Phi\left(\frac{\omega(k-c(x)g)}{\sqrt{2k}}\right)
                              +O_{x,\epsilon}(g^{-1/2+\epsilon}).
$$
This proves convergence at each speed. It also gives concentration of $K_g/g$ at $c(x)$ by taking successively wider fixed Gaussian windows. Dominated summation proves both distributional claims. No rate in x for the preperiod is used.

## 3. No lost moments

For large enough absolute C, the unnormalized mass in (1) with $K_g>k$ is $O(e^{-\eta k})$ when $k\ge Cg$, for some absolute $\eta>0$. To see this, in the residual series,
$$
     \mathbb E\sqrt{R'-\beta'_k}
                =\mathbb E\sqrt{R'}\left(\sqrt3\sum_{a\ge1}
                                                 2^{-3a/2}\right)^k
$$
by independence at the k-th one. The factor is $\sqrt3/(2^{3/2}-1)<1$. If $R'>x$ and $\beta'_k\le x$, then either $R'-x\le2^{-\rho k}$ or $R'-\beta'_k\ge2^{-\rho k}$. Bounded density and Markov give probability $O(e^{-\eta_0 k})$ for small fixed $\rho>0$. Sum up to $x\le 2^k$ with the weights $2/h_g(x)\le 2(16/9)^g/x$ from (3). The remaining x cost $O(2^{-k})$ by the summable bound in §2. This proves the asserted tail and hence moment convergence.

## 4. The missing estimate

For one fair residual word under the real interval test there is a sharp date for the sign change. Under the added ternary congruence, the width **seen by this residual word** varies with the actual integer prefix. It would suffice to control its aggregate effect on the sign at $k=\lfloor3g/2\rfloor$. Replacing the congruence by a random event of its average size in a real interval does not justify such control. Equations (3)–(4) show exactly where such an argument would need to distinguish an atypical integer path.

[slope_crossing.py](slope_crossing.py) checks finite gap legality, the relative width, its weight and the change of sign.
