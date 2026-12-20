# Bias cancellation at any fixed order

**PROPOSED.** This extends [Rate](RATE.md) under exactly its written inputs. The application to individual trajectories is in [Time](TIME.md). No estimate uniform in the extrapolation order is claimed.

## 1. A hierarchy of tests

Write $C=p\log(2/\sqrt3)$ and use $B_m^*,r_i$ as in Rate. For a fixed positive integer l let
$$
 c_j=\prod_{1\le b\le l,\ b\ne j}\frac{j}{j-b},\qquad
 F_l(m)=\sum_{j=1}^l c_j B_{jm}^*,\qquad
 D_l(m)=\sum_{i\ge1}\min(1,(i^2/m)^l)\,r_i .
$$
These are Lagrange interpolation weights at zero for the nodes $1,1/2,\ldots,1/l$. In particular $F_1=B_m^*$ and $F_2=2B_{2m}^*-B_m^*$. Then for positive constants depending on l,
$$
  a_l D_l(m)-K_l m^{-l}\le C-F_l(m)
                 \le b_l D_l(m)+K_l m^{-l}.                      \tag{1}
$$
This controls the **excess** over C even if the undershoot decays slowly. For instance the [census](CENSUS.md) gives $F_2(40)\simeq0.18700$, well above the full target. The unknown constant matters.

Consequently the following are equivalent for each l.

1. $B_m^*$ has an expansion through order l in inverse powers of m with remainder $o(m^{-l})$.
2. $F_l(m)\ge C-O_l(m^{-l})$ for all large m.
3. $\sum i^{2l}r_i<\infty$.

Indeed interpolation cancels the positive powers below l in the first condition, and (1) followed by monotone convergence for $m^l D_l(m)$ gives the third condition from the second. The proof below gives the expansion under the third condition. If the moment is infinite then $m^l(C-F_l(m))\to+\infty$.

## 2. Unrestricted kernel at one site

Use even t and a site $(i,r)$ with $0\le r\le i$, $i\ge1$. Let $K_n(a)=2^{-n}\binom na$ on the binomial support and zero elsewhere, including for negative n. Define
$$
 R_t(i,r)=K_{t-i}(t/2-r)/K_t(t/2),\qquad
 U_t(i,r)=1-\sum_{j=1}^l c_j R_{jt}(i,r).
$$
For large t at a fixed site $R_t$ equals $P_{i,r}(1/t)$, where $P_{i,r}$ is a rational function given by multiplying the factors
$$
       1+\frac{(1-2\delta)(2v-u)z}{1-uz}
$$
over any path of bits $\delta$ from $(0,0)$ to $(i,r)$, with $(u,v)$ the position before the bit. This is the one-step formula in Rate. Write $p_k(i,r)=[z^k]P_{i,r}(z)$. For any fixed disk $|w|\le A$ as $i\to\infty$,
$$
  P_{i,r}(w/i^2)
   =\exp\left(\frac{i/2-2(r-i/2)^2}{i^2}\,w+O_A(1/i)\right).       \tag{2}
$$
Indeed every increment of the factors from 1 is $O_A(1/i)$. The sum of squared magnitudes is $O_A(1/i)$ and replacing the inner denominators by 1 has the same total error. The sum of the linear numerators telescopes by the change of $(v-u/2)^2$. Thus the assertion holds uniformly on complex disks, giving convergence of each coefficient after scaling along any sequence with $r/i$ converging. On a sufficiently small fixed disk the bound also covers small i.

Taylor's estimate on this disk gives $|p_k(i,r)|\ll_k i^{2k}$ and for each fixed $d\ge1$
$$
 \left|R_t(i,r)-\sum_{k=0}^{d-1}p_k(i,r)t^{-k}\right|
                                      \ll_d (i^2/t)^d .          \tag{3}
$$
For $i^2/t$ small use the analytic bound. Otherwise $R_t=O(1)$ if $i\le t/2$ by the maximal binomial mass. If $i>t/2$ use $R_t\ll\sqrt t\ll i^2/t$ and the coefficient bounds. It follows that $|U_t|\ll_l(i^2/t)^l$.

At sites with $|r-i/2|\ge i/10-1$, called edge sites here, $R_t=O(1)$ for all t. For $t/2<i\le t$ use the binomial tail bound $O(\sqrt t\,e^{-c i})$ for large i. Moreover if $i\to\infty$ along such sites and $i^2/t\to\infty$, each $R_{jt}\to0$. When $i\le jt/2$ this uses $R_{jt}\ll\exp(-c i^2/(jt))$, from the ratio of binomial probabilities to their mode as in [Rate §1](RATE.md). For $i>jt/2$ use the preceding tail estimate or zero.

Consider any sequence of edge sites with $i\to\infty$, passing to a subsequence with
$$
          i^2/t\to z\in[0,\infty],\qquad
          2(r/i-1/2)^2\to a\ge .02 .
$$
Then
$$
 \frac{U_t(i,r)}{\min(1,(i^2/t)^l)}
  \longrightarrow
  \begin{cases}
    a^l/(l!)^2 & z=0,\\
    (1-\sum_j c_j e^{-az/j})/\min(1,z^l)&0<z<\infty,\\
    1& z=\infty .
  \end{cases}                                                     \tag{4}
$$
At zero use (3) with $d=l+1$, the coefficient limit from (2) and $\sum c_j j^{-l}=(-1)^{l+1}/l!$. For finite nonzero z use (2) directly. The middle expression is strictly positive by the interpolation remainder for $e^{-azx}$ at $x=0$ on the nodes $1/j$, namely $(az)^l e^{-az\xi}/(l!)^2$ before division for some $\xi\in(0,1)$. The limits are bounded above and away from zero uniformly over these subsequences by compactness, or directly by this formula near zero and exponential decay at infinity.

## 3. Killing and summation

Start inside the strip $[.4i,.6i]$ at time $i\ge20$, and let $\sigma$ be the first later exit, with count $N_\sigma$. Let $h_{i,r}$ denote permanent survival. Let $L_t(i,r)$ be the normalized killed kernel as in Rate, zero for $t<i$. By subtracting at the first exit,
$$
 h_{i,r}-\sum_j c_j L_{jt}(i,r)
   = U_t(i,r)-\mathbb E[1_{\{\sigma<\infty\}}U_t(\sigma,N_\sigma)]. \tag{5}
$$
Every exit is an edge site. For each fixed k the site after k more steps has the same limits z and a as the starting edge site in (4). The denominator ratio tends to 1. In taking expectations, the ratio of absolute values of the exit term to the original denominator is at most $O_l((1+k)^{2l})$ by the two bounds on U at edge sites. Also $\Pr(\sigma=i+k)\le2e^{-k/50}$ as in Rate. Thus the right side of (5), divided by the denominator of (4), equals $h_{i,r}$ times the expression on the right of (4) plus $o(1)$ along every such subsequence. This follows first for bounded k by differencing the two normalized terms, then by the summable bound. Since $\inf h_{i,r}>0$, this proves positive two-sided comparability with $\min(1,(i^2/t)^l)$ for all sufficiently large edge sites, uniformly in t.

At arbitrary sites the absolute bound in (5) is $O_l((i^2/t)^l)$ by (3) and the exit tail. The analogous first-exit subtraction applied to (3) gives the Taylor coefficients of the killed kernel through any fixed order, by replacing each $p_k$ by its value minus the expected value at finite exit. The coefficients remain $O_k(i^{2k})$. For expansion through order l, after multiplication by $t^l$ the remainder tends to zero at each fixed site by (3) with $d=l+1$, and is dominated by $O_l(i^{2l})$ by (3) with $d=l$ and the coefficient bound. This also justifies the exit expectation.

Finally sum (5) against the sources and errors of [Rate §2](RATE.md) with $t=2m$. The initial row, lower edge and signed errors have moments of every order. Their combined contribution is $O_l(m^{-l})$. The nonnegative upper-edge sources compare with $r_i$ at times within bounded distance of $5i$ up to rapid errors, exactly as there. This proves (1). When the moment in condition 3 is finite all sources have finite absolute moment of order $2l$. Dominated convergence then gives the expansion through l for the full normalized coefficient, with constant C. This proves all three implications.

[Finite replay](check_rate.py) tests interpolation weights through order ten, path products in two orders, finite first-exit subtraction and the maximum-score decomposition used in [Time](TIME.md). For that decomposition it uses exact three-fifths prefixes with arbitrary endpoints and first arrivals at 1 above the nearby slope $14/25$. It does not test convergence rates.
