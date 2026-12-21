# Which side can the balanced sum approach from?

**PROPOSED.** Use [Bridge](BRIDGE.md) and its inputs for the positive shortcut $T(2x)=x,\ T(2x+1)=3x+2$. Preserve its notation $B_m^*$, $\tau$ for first arrival at 1, $Q_t$ for the odd count, $u_{t,j}$ for harmonic first-arrival rows, p for the success density. Set
$$
       C=p\log(2/\sqrt3),\qquad
       r_i=u_{5i,3i}=\sum_{\tau(x)=5i,\ Q_{5i}(x)=3i}\frac1x .
$$
This displaced row is for **successes**, different from the interval in Heat §1, where every match witnesses another cycle. The sum $\sum_{i\ge1}r_i$ is finite. There exist constants $c_1,c_2,c_3>0$ such that for every m,
$$
  c_1 D_m-c_3/m\ \le C-B_m^*\le\ c_2 D_m+c_3/m,\qquad
        D_m=\sum_{i\ge1}\min(1,i^2/m)\,r_i.                     \tag{1}
$$
In particular
$$
                   B_m^*\le p\log(2/\sqrt3)+O(1/m).
$$
There is also an alternative with an actual limit:
$$
 \begin{array}{ll}
       m(C-B_m^*)\to+\infty &\text{if }\sum_i i^2r_i=\infty,\\
       m(C-B_m^*)\text{ has a finite signed limit}
                             &\text{if }\sum_i i^2r_i<\infty .
 \end{array}                                                    \tag{2}
$$
The constants in (1) are not evaluated. There is no lower estimate here tending to the full value $\log(2/\sqrt3)$ without p. A finite computation above that value is compatible with an unknown $O(1/m)$ term.

## 1. An estimate for a killed binomial kernel

Take even $t=2m$ and use the cone $I_i=[.4i,.6i]\cap\mathbb Z$ and the kernels of [Heat §4](HEAT.md). For a site $(i,r)$ set $d=r-i/2$, and let
$$
 L_t(i,r)=G_{i,r}(t,t/2)/K_t(t/2),\qquad
 R_t(i,r)=K_{t-i}(t/2-r)/K_t(t/2).
$$
Use zero for both when $i>t$. The first kernel imposes survival and the second is unrestricted. Write $h_{i,r}$ for survival forever. We claim that at either edge $|d|\ge i/10-1$, for **all sufficiently large i**, uniformly in even t,
$$
        h_{i,r}-L_t(i,r)\asymp \min(1,i^2/t) .                   \tag{3}
$$
The left side in particular is positive. On arbitrary sites the absolute difference is $O((1+i)^2/t)$. For each fixed site its product with t converges to a finite real number.

Start with the unrestricted quantity. For every fixed site
$$
               t(R_t(i,r)-1)\to i/2-2d^2 .                      \tag{4}
$$
One elementary verification is to advance from $(0,0)$ along a fixed path to the site. At a step from $(u,v)$ with centred height $e=v-u/2$, the ratio of the next R to the present one is $1-2e/(t-u)$ on an increment 1 and $1+2e/(t-u)$ on an increment 0, by cancellation of binomial factors. The first-order terms add to $i/2-2d^2$ by telescoping the squares of the centred positions.

We need uniform versions. For $i\le t/2$ we have $R_t\le C_0$ by the maximal binomial probability and $|R_t-1|\ll (1+i)^2/t$ by summing the one-step differences. For $t\ge A i$ with A a sufficiently large absolute constant and $|d|\ge i/10-1$, large i,
$$
                    1-R_t\ \gg\ \min(1,i^2/t).                   \tag{5}
$$
Indeed the largest mass at length $t-i$ divided by $K_t(t/2)$ is at most $\exp(O((i+1)/t))$ by Stirling with its $O(1/n)$ relative error. Moving $\lfloor |d|\rfloor$ sites from the nearest mode decreases the mass by at least a factor $\exp(c\lfloor |d|\rfloor^2/(t-i))$. This follows by multiplying the successive outward ratios, each at most $\exp(-c' j/(t-i))$ at step $j\ge1$ from the nearer mode. This proves (5), with absolute constants for $A\ge4$.

Now let $\sigma$ be the first exit time from the strip after the starting site, with count $N_\sigma$. Unconditionally
$$
                 \Pr(\sigma=i+k)\le 2e^{-k/50},\quad k\ge1 ,
$$
since either exit requires a centred displacement of at least $k/10$. Conditioning on that exit in the unrestricted walk gives
$$
 L_t(i,r)=h_{i,r} R_t(i,r)+
 \mathbb E\!\left[1_{\{\sigma<\infty\}}
             (R_t(i,r)-R_t(\sigma,N_\sigma))\right].             \tag{6}
$$
For $t\ge 2i$ the last term has absolute value $O((i+1)/t)$. To see this, up through $3t/4$ a single step of R changes it by $O((u+1)/t)$ using the bounded kernel and the one-step formula, or zero if the starting kernel of the step is zero. Sum over the steps up to exit using the exponential tail. Later exits have exponentially small probability even after paying $O(\sqrt t)$ for R. The same argument, first keeping only finitely many exit dates and then summing the tails with the factor t included, proves the fixed-site convergence using (4).

Since the survival probabilities have a uniform positive lower bound, (5) dominates the error in (6) for large i and $t\ge Ai$, choosing A sufficiently large. This gives (3) in this range, including the upper bound by the earlier absolute estimates. For $i\le t<Ai$ the edge requires a deviation of order i in at most Ai steps, so $0\le L_t\le R_t\ll_A\sqrt t\exp(-c_A i)$, with the equal-date case immediate. For $i>t$ use the definition. On nonedge sites with $t<2i$ the trivial $O(1+\sqrt t)$ bound is already $O((i+1)^2/t)$. This completes the kernel estimates.

## 2. Transfer to first arrivals

By [Bridge §3](BRIDGE.md) the harmonic row has the representation (6) of Heat with absolutely summable nonnegative sources $s_{i,r}$ and signed errors $e_{i,r}$ decreasing faster than every power. In particular
$$
   C-B_m^*=\sum_{i,r}(s_{i,r}+e_{i,r})
                    [h_{i,r}-L_{2m}(i,r)] .                     \tag{7}
$$
The errors and the finite initial region contribute $O(1/m)$ with a limit after multiplication by m. The lower-edge sources have all polynomial moments. Indeed (5) of Bridge confines their starts to an interval of size comparable to $2^i3^{-.4i}$ up to constant factors. To have $Q_i=.4i+O(1)$ there costs $O_B(i^{-B})$ for every B by Uniform (1) exactly as in Heat §5, with harmonic weights bounded by the reciprocal scale. The upper-edge source locations satisfy the hypotheses of (3).

The upper-edge sources and $r_i$ control one another up to constant factors, dates within a bounded distance of $5i$ and errors decreasing faster than every power. Use the two bounded-step paths of Heat §5 with the recurrence of Bridge (6). Its proof applies throughout a slightly larger strip, for example $.39\le j/t\le.61$, since $1-.61\log_2 3>0$. This proves $\sum r_i<\infty$ and the two-sided bound (1), as $\min(1,i^2/m)$ changes by at most a constant factor under the date comparison and the rapid errors contribute $O(1/m)$. For the infinite case of (2) apply monotone convergence to $mD_m$. In the finite case the summed sources have a finite second moment, so the absolute kernel bound and the pointwise limit permit dominated convergence in (7).

[Check](check_rate.py) verifies finite first-exit subtraction and the one-step ratios. It cannot bound the constants in the asymptotic inputs or decide which case of (2) occurs.
