# A factor of three gives the whole transition in total variation

**Proposed theorem using [PR 231, RECORD_CONES][R], and [PR 230, PAIR][P] for the sparse version.** Take x from $[X,3X)$ with probability proportional to $1/x$. The entire distribution of $T^t x$ has an approximation in sum norm, before, through and after the usual logarithmic time. It has three terms. One Gaussian in **log size** gives the part still approaching a terminal root. A different Gaussian in **ordinary date** runs down each escaping component. The rest is uniform on each cycle with its own component weight. This gives an explicit distance law for two arbitrary observation dates and two arbitrary large scales. Even one selected smooth progression can give the same law.

Related [LAGS](../trits/LAGS.md) and [UPPER](../trits/UPPER.md) analyze two neighboring inputs and their joint statistics. [THREE_DATES](THREE_DATES.md) uses reciprocal sums without a source restriction. Here the two probability laws can use unrelated scales and dates. Their late distance is proportional to the **linear density of escape**, even for infinitely many unbounded components mixed with arbitrary cycles. The required vanishing remains open.

## 1. A distance formula with no trajectory parameters except densities

Throughout use $T(2x)=x,\ T(2x+1)=3x+2$. Put
$$
     L=\ln X,\qquad b=\ln 3,\qquad \nu=\ln2-b/2,\qquad
     \sigma=\frac b{2\nu^{3/2}} .
$$
Let $P_{X,t}$ be the distribution on positive integers of $T^t x$ with the stated input law. Write $G_{X,t},g_{X,t}$ for the ordinary probability densities on the real line of
$$
        N(L-\nu t,b^2t/4),\qquad
        N(t-L/\nu,\sigma^2 L)
$$
respectively. Write $\Phi,\phi$ for the standard normal distribution function and density and
$$
        p_{X,t}=\Phi\left(\frac{t-L/\nu}{\sigma\sqrt L}\right)
                       =\int_0^\infty g_{X,t}(v)\,dv .
$$
For two choices $(X_i,t_i)$ use subscripts 1 and 2. As **both scales and both integer dates tend to infinity**, without relative restrictions, we obtain
$$
 \boxed{\displaystyle
  2d_{\rm TV}(P_1,P_2)
    =\int_0^\infty |G_1-G_2|
         +d_{\rm e}\int_0^\infty |g_1-g_2|
         +(1-d_{\rm e})|p_1-p_2|+o(1).}                          \tag{1}
$$
Here $d_{\rm e}$ is the natural density of the unbounded positive orbits, and total variation is half the sum norm. All integrals in (1) are on the positive half-line. In particular after both transitions, when $(t_i-L_i/\nu)/\sqrt{L_i}\to+\infty$, this is just $d_{\rm e}$ times the total variation between two full normal laws, on dividing both sides by two.

Use the same X on the two sides, $t$ after the transition, and a nonnegative integer lag h. Uniformly in h,
$$
        d_{\rm TV}(P_{X,t},P_{X,t+h})
               =d_{\rm e}\left(2\Phi\!\left(\frac h{2\sigma\sqrt L}\right)-1\right)
                       +o(1).                                    \tag{2}
$$
No lower bound on escape speed is needed. Different dates on a single simple path are distinguishable however little their magnitudes differ.

**Sparse choices.** Either input independently may be restricted to any one residue class modulo an odd $M\le X^{1-\epsilon}$, keeping probabilities proportional to $1/x$, provided
$$
      t\ge (\ln M)/\nu+\epsilon' L
$$
for fixed $\epsilon,\epsilon'>0$ and M has part outside a fixed finite set of primes equal to $X^{o(1)}$. In particular at and beyond the transition just $M=3^k\le X^{1-\epsilon}$ works for any such k. There is no dependence on the selected residue.

For an explicit finite test fix $0<\epsilon<1$, take $X=3^m$, $M=3^{\lfloor(1-\epsilon)m\rfloor}$, and run the starts
$$
          x=M j,\qquad X/M\le j<3X/M
$$
with probabilities proportional to $1/j$. Compare their endpoint histograms at $10m$ and $11m$ using total variation. The distance tends exactly to $d_{\rm e}$ by (2), since $\ln 3/\nu<10$. A zero lower limit suffices to rule out every escape. Also the mass above two at date $10m$ tends to the full failure density, including extra cycles, so a zero lower limit there suffices for Collatz. Each component has strictly positive density under the cited inputs. No claim is made here that either distance or mass tends to zero.

## 2. Splitting all starts

Write $Q_s(x)$ for the number of odd departures and use the score $D_s=22s-35Q_s$. A strict prefix of length s has $D_s>D_i$ for all $0\le i<s$. An admissible word of length j has $D_i\le0$ throughout $1\le i\le j$. Length zero is allowed for both. For $u\ge3$ let $A_u$ be the strict cone of all positive starting points x with such a strict prefix ending at u. We use [RECORD_CONES (1)–(5)][R]. Each cone has natural density
$$
                d_u=\lambda_u/(\nu u),\qquad
        0\le\lambda_u\ll1,\qquad
        \#(A_u\cap[1,Z])\ll Z/u.
$$
For failures the cited partition uses the roots E admitting all durations. To cover the standard basin as well, add the set $E_0$ of $u\ge3$ reaching 4 with admissible duration to 4, including 4 itself. Indeed every converging $x\ge3$ first reaches 4 before 2, and cutting at the first maximum of D through that visit to 4 gives a strict prefix followed by exactly such a remainder. Conversely a concatenation like this cannot have an earlier visit to 4 as a path from 4 cannot return to a value above two. Thus
$$
             \{x\ge3\}=\coprod_{u\in\mathcal E} A_u,
                       \qquad \mathcal E=E\cup E_0.
$$
The strict date of x at its root is unique, by the same cut or the cited partition. We have $\sum_{u\in\mathcal E}1/u<\infty$. In fact for large u in $E_0$ the date of arrival on 4 is at least $\log_2(u/4)$. In the octave $Y\le u<2Y$ all roots must therefore be admissible through $\lfloor(\log_2 Y)/2\rfloor$ for Y large. This selects $O(Y^{1-\delta})$ integers by the parity bijection and a binomial upper tail at $22/35>1/2$. Consequently
$$
      \sum_{u\in\mathcal E}d_u=1,\qquad
      d_A=\sum_{u\in\mathcal E\cap A}d_u                           \tag{3}
$$
for each component A, by the uniform cone bound above. Here A consists of all positive starts with paths meeting one another, possibly at different dates. Include the standard component in every cycle sum below.

## 3. The effect of the logarithmic band

For an ordinary contiguous band, write $H_X(u,s)$ for the probability mass of strict prefixes of length s ending at u under this input. We count such prefixes at **all** $u\ge3$, with no requirement that u belong to $\mathcal E$. The approximation from [RECORD_CONES §1 and (2)][R] is the following. Put $K_s(k)=2^{-s}\binom sk$, $R=2^s3^{-k}$ and
$$
      V_u(s,k;f)=\sum_{\substack{T^s x=u,\ Q_s(x)=k\\\text{strict}}}
                      \frac ux f\left(\frac{x}{uR}\right).
$$
The arguments of f and the supports of measures $\eta_u$ are in a common compact subinterval of $(0,1]$. The mass of $\eta_u$ is $\lambda_u$. For test functions of bounded supremum and Lipschitz norms,
$$
              V_u(s,k;f)=K_s(k)\eta_u(f)+O((1+s)^{-1})            \tag{4}
$$
uniformly, with the bound on those norms fixed.

To handle even an atom at a cutoff, smooth the weight of the initial band first. Replace $\mathbf1_{[0,1)}(\log_3(x/X))$ by $\psi(\log_3(x/X))$ where $\psi$ is the convolution of this indicator with the uniform probability density on $[-\rho,\rho]$, $0<\rho<1/4$. Use weights $\psi/(bx)$, normalized only by b. Their sum-norm discrepancy from the original input is $O(\rho)+o(1)$ by the two boundary intervals and harmonic summation. Write $H_X^\rho$ for these new masses. The identity
$$
                        \sum_{k\in\mathbb Z}\psi(v-k)=1             \tag{5}
$$
is the reason for the factor of three.

For every fixed C on $|\ln u-(L-\nu s)|\le C\sqrt s$ and large s, we have
$$
        H_X^\rho(u,s)=
             \frac{\lambda_u}{u}\,G_{X,s}(\ln u)
                           +O_{\rho,C}\!\left(\frac1{us}\right).   \tag{6}
$$
Indeed for each k use in (4) the function
$$
       f(z)=\psi\!\left(
          \frac{\ln u+s\ln2-L+\ln z}{b}-k\right).
$$
Only boundedly many k occur, within bounded distance of $k_0=(\ln u+s\ln2-L)/b$. These are valid grades for large s in the indicated range. By the elementary local binomial estimate they all have
$$
        K_s(k)=\frac2{\sqrt s}
              \phi\!\left(\frac{2(\ln u+\nu s-L)}{b\sqrt s}\right)
                        +O_C(s^{-1})
$$
by Stirling's formula. Sum (4), divide by $bu$ and apply (5). This proves (6).

For a fixed root u and $|s-L/\nu|\le C\sqrt L$, the main term in (6) equals
$$
       d_u\,\frac1{\sigma\sqrt L}
             \phi\left(\frac{s-L/\nu}{\sigma\sqrt L}\right)
                     +O_{C,u}(L^{-1}).                           \tag{7}
$$
In particular if $U(x)$ and $S(x)$ denote the unique terminal root and its strict date from §2, then in sum norm on $(u,s)$ their original law differs by $o(1)$ from the product of $(d_u)_{u\in\mathcal E}$ and the normal density in (7) sampled at integer s. Take fixed finitely many roots and a fixed central window first. The errors in (6)–(7) sum to $o(1)$ there at fixed $\rho$. The total mass of the omitted part can be made arbitrarily small by (3), the integral of the Gaussian and the $O(\rho)+o(1)$ smoothing cost. This proves the assertion by positivity, letting $\rho$ decrease. Use zero for negative s in the true measure.

## 4. A universal background for the earlier part

Set $h(u)=\tfrac12\log_2u$. For $y\ge3$ put
$$
       B(y)=\sum_{u\ge3}\frac{\lambda_u}u
                 \sum_{\substack{0\le j<h(u),\ j\ \mathrm{admissible}\\
                                           T^j u=y}}1 ,
$$
and $B(1)=B(2)=0$. This is the limiting short part of [RANKS §2](RANKS.md). We need two estimates,
$$
   \sum_{e^v\le y<e^{v+1}} B(y)\to1\quad(v\to\infty),\qquad
        \sum_{y\in\mathcal P}B(y)<\infty                           \tag{8}
$$
for the distinct values $\mathcal P$ of any single positive trajectory.

For the first, a fixed j contributes the same limiting interval mass as with $u$ in any fixed log interval of length one and an admissibility test. To see this take a fixed parity word v of length j, grade k, so $y=3^k2^{-j}u+O_j(1)$. The corresponding range of u is just a translated interval in log size up to negligible endpoints. Its parity word selects one class modulo $2^j$. For fixed s the sum over grades of $V_u(s,k';1)$ differs by $o_s(1)$ as $u\to\infty$ (at fixed s) from a periodic function of u modulo $3^s$, of mean the fair probability $p_s$ of strictness at s. Indeed replace $u/x$ on each strict inverse word by $3^{k'}2^{-s}$, an asymptotically exact replacement at large u, and use legality in one class modulo $3^{k'}$. The sum over grades approximates $\lambda_u$ uniformly within $O((1+s)^{-1/2})$ by [RECORD_CONES (2)][R]. The Chinese remainder theorem and harmonic summation therefore give the limit $2^{-j}\lim_s p_s$ for this word. The limit exists by reading strict words backwards as positive-score prefixes.

Let $b_j$ be the probability of admissibility at j. We have $b_j\ll e^{-cj}$ and $\sum_{j\le n}b_j p_{n-j}=1$ by cutting a fair word at its first maximum. Thus the desired sum of limiting contributions is one. The interchange is justified since for output in a fixed log interval of length one, possible u at date j occupy $O(j+1)$ octaves by the elementary step bounds. Within each octave the short condition and parity bijection cost $O(e^{-cj})$ in reciprocal mass as in [RANKS §2](RANKS.md). This also proves a uniform bound in (8).

For the second assertion, the case of a bounded trajectory is immediate since $u\le y^2$ here. A simple positive trajectory has at most $O(Y^{1-\delta})$ distinct values up to Y for some $\delta>0$. Indeed use $m=\lfloor(\log_2Y)/2\rfloor$ and a fixed $\beta$ strictly between $1/2$ and $\log_3 2$. Values with $Q_m\ge\beta m$ are sparse by the parity bijection. The others are carried injectively along the trajectory into
$[1,Y(3^\beta/2)^m+(3/2)^m]$, also power-saving. For $U\le u<2U$ the short durations $j\ge c_0\ln U$ cost a summable amount by the exponential bound just proved. For shorter durations use at most $2^j$ inverse branches per possible path value up to $3U(3/2)^j$. Summing and dividing by U gives $O(U^{-\delta/2})$ if $c_0$ is sufficiently small. This proves (8).

In particular for $F=G_{X,t}$, or $F=|G_1-G_2|$,
$$
                   \sum_y B(y) F(\ln y)=\int_0^\infty F(v)\,dv+o(1).
                                                                    \tag{9}
$$
Indeed partition into unit intervals, use (8) and note that both the supremum and total variation of F tend to zero, while its integral is bounded. Replacing F by a step function on these intervals costs at most the total variation times the uniform interval bound.

## 5. The whole law

Choose any anchor $z_A$ in each component, on the cycle when one exists. For each cyclic A write $U_A$ for the uniform measure on that cycle. We claim
$$
 \boxed{\displaystyle
 P_{X,t}=
    B(y)G_{X,t}(\ln y)
      +\sum_{A\ {\rm escaping}}d_A\sum_{j\ge0}g_{X,t}(j)\delta_{T^j z_A}
      +p_{X,t}\sum_{A\ {\rm cyclic}}d_A U_A+o_{\ell^1}(1).}       \tag{10}
$$
First use the law of $(U,S)$ in §3 on $S\le t$. Pushing to the endpoint $T^{t-S} U$ gives the last two terms in (10). Indeed for any fixed root its path agrees with that of the anchor after a fixed shift and a finite delay. Both changes cost $o(1)$ because the sampled Gaussian has vanishing maximum and vanishing sum of adjacent differences. Its total over $j\ge0$ is $p_{X,t}+o(1)$. On a fixed cycle the masses on the different residues modulo its period agree up to $o(1)$ by the same shift bound. Use finitely many roots first and then (3). These estimates are uniform in t.

It remains to establish the background. For each $S>t$ the initial path through t can be cut at the first maximum of D through that date. Conversely consider the contributions to $y\ge3$ of precisely the cuts in B,
$$
      \sum_{u\ge3}
       \sum_{\substack{0\le j<h(u),\ j\le t,\ j\ \mathrm{admissible}\\
                                         T^j u=y}}
                               H_X(u,t-j).                         \tag{11}
$$
These use disjoint starts by uniqueness of the first maximum. They can overlap the mass already counted at $S\le t$ only at negligible cost. Indeed for such starts ending above two the first maximum through t is exactly S by the terminal-root rule of §2. Thus $t-S<h(U)$ is required. On any fixed finite list of roots this has probability $o(1)$ by (7) and sum-norm convergence, and the omitted roots have arbitrarily small total probability.

For fixed J and C retain in (11) only $j\le J$ and $|\ln y-(L-\nu t)|\le C\sqrt t$. Apply (6) at $s=t-j$ with the smoothed input. Since $|\ln u-\ln y|\le j\ln2$ and $t-s\le J$, the Gaussian there can be replaced by $G_{X,t}(\ln y)$ at cost $O_{C,J}(1/t)$ before multiplication by $\lambda_u/u$. All errors sum to $o(1)$ at fixed $\rho,C,J$ because the u in question occupy a log interval of length $O_{C,J}(\sqrt t)$, and j is bounded. Returning to the original band costs $O(\rho)+o(1)$ by disjointness. Thus (11) supplies the desired background from these cuts up to arbitrarily small sum-norm error. The omitted portion of the **proposed** background can be made uniformly small by the Gaussian tails with (8) and the $O((1+j)e^{-cj})$ bound per log interval in the proof of (8). Finally
$$
                  \int_0^\infty G_{X,t}=1-p_{X,t}+o(1)
$$
since in the transition window $t=L/\nu+O(\sqrt L)$ the standardizations agree up to $o(1)$, and outside it the two tails tend to the corresponding extremes whenever $|t-L/\nu|/\sqrt L\to\infty$. Thus (9) gives total mass one up to $o(1)$ for the full proposed expression. Positivity, disjointness up to the negligible overlap and this total mass show that no uncounted portion of the true distribution can have appreciable mass. This proves (10).

## 6. Comparison and sparse inputs

For (1), the background terms can be separated from all remaining terms when computing the sum norm of the difference. Indeed discard all but finitely many components at arbitrarily small cost. On their finitely many anchor trajectories each background has mass $o(1)$ by the second assertion of (8) and the vanishing supremum of G. Use (9) on the background difference. The cycle measures and the individual escaping trajectories have mutually disjoint supports. The sum of absolute differences on each simple path is its weight times the integral of $|g_1-g_2|$ over $[0,\infty)$ up to $o(1)$ by the total variation bound on those Gaussian densities. This proves (1). Formula (2) follows by splitting the two equal-variance normal densities at their midpoint.

For the sparse extension use [PAIR (1)][P]. Split $[X,3X)$ into finitely many intervals of length comparable to $\delta X$ for a fixed small $\delta>0$. Delete fewer than M integers from each interval to give length an integral multiple of M, losing a vanishing fraction both in the selected class and without the restriction. Each cofactor length V satisfies $\ln V\gg_\epsilon L$. The step is polynomial in V, its part outside the fixed prime set is $V^{o(1)}$, and the assumed date exceeds $(\ln M)/\nu$ by a fixed positive multiple of $\ln V$. Hence the joint laws of grade and endpoint for the **uniform** inputs in these intervals agree in total variation up to $o(1)$ with and without the class. Forget the grade. Replacing $1/x$ on each interval by its left-end value changes each normalized distribution by $O(\delta)$, and the interval weights themselves agree up to $o(1)$ by ordinary counting. Let $\delta\downarrow0$. Thus (10) and all consequences hold for the sparse sample at the indicated dates.

[Finite checks](harmonic_band.py) concern the full strict-cone partition through 4, the disjoint-cut comparison and the log-window identity. The asymptotic statements use the cited research inputs.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md

