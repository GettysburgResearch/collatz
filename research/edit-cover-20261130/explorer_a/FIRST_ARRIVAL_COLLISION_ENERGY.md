# A linear bound for the first-arrival collision energy on positive integers

Let $U(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers. The energy below admits a universal linear upper bound. A single escaping orbit forces linear lower growth at every sufficiently large depth. When every orbit is eventually periodic, the energy is sublinear, even if the collection of cycles is infinite. The same criterion uses a finite rational sum at each depth.

The argument uses the all-unit Syracuse atom floor, uniform correction on positive simple paths, and a published first-hit estimate. It counts simultaneous peaks at distinct ordinary roots. The single-root moving peak and the canonical trace criterion for a finite collection of cycles are prior results. Weaver 176 already detects each individual escaping source by a reciprocal-square tilted moment, allowing any additional cycles. Here the square of an entire first-arrival column includes pairs of different ordinary sources. The global Haar collision energy has linear growth unconditionally and uses another measure. [PR224, fixed positive roots and cycles](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/FINITE_TRACE_ON_POSITIVE_CYCLES.md) · [Weaver 176/v1, §5.1, tilted ordinary moment](https://rstation.ai/problems/collatz/papers/176/v1) · [Weaver 146/v1, Haar energy](https://rstation.ai/problems/collatz/papers/146/v1)

## First arrivals

Write $e(x)=v_2(3x+1)$, $c(x)=3x/(3x+1)$, $c_0(x)=1$ and $c_m(x)=\prod_{i<m}c(U^ix)$. Write $D_m(x)=\sum_{i<m}e(U^ix)$ and let $\tau_z(x)$ be the first odd time at $z$, including time zero. Put

$$
 b_m(z)=\sum_{\tau_z(x)=m}\frac{c_m(x)}x
       =\frac1z\sum_{\tau_z(x)=m}\frac{3^m}{2^{D_m(x)}},
 \qquad E_m=\sum_{z\text{ positive odd}}b_m(z)^2.                 \tag{1}
$$

Indeed $c_m(x)/x=3^m/(2^{D_m(x)}U^m x)$. All source states here are actual positive integers.

Let $d_z$ denote the relative odd natural density of the positive odd predecessors of $z$, including $z$ itself. For odd multiples of three $d_z=0$, since no positive odd step lands there. The needed imported bound is

$$
      b_m(z)\le C d_z \qquad(m\ge1).                               \tag{2}
$$

For nonperiodic units this is Weaver's Corollary 5. For periodic units the proof of that corollary gives exactly this bound on the first-hit layer before summing returns. In its normalization one can use $C=2K_*$. Unit sources in a fixed noncycle layer form a forward antichain. Sources divisible by three are charged to their unit forward images one layer closer to $z$. The total gain in that charge is at most $32/21$. A first-hit layer at a cyclic target has at most one extra cyclic source. At a nonunit target both sides of (2) vanish. At depth zero $b_0(z)=1/z$, so (2) would fail there for nonunits. [Weaver 12/v1, §7, proof of (18)–(22), and Input C](https://rstation.ai/problems/collatz/papers/12/v1)

## The total contribution of sibling pairs

For any two distinct odd states $u,v$ with $Uu=Uv$, call $(u,v)$ an ordered sibling pair. Then

$$
         \sum_{u\ne v:\ Uu=Uv} d_u d_v\le3.                       \tag{3}
$$

First consider pairs for which neither child is cyclic. Their Cartesian predecessor sets $\mathcal P(u)\times\mathcal P(v)$ are disjoint as the ordered pair varies. If two source trajectories enter the two indicated branches, they meet at the common parent. Before that join those two trajectories have disjoint forward prefixes, since a previous common vertex would give a unique continuation and would put $u$ downstream of $v$ or conversely. Distinct noncyclic siblings cannot be comparable. After the join the trajectories follow the same forward path, and cannot later enter two different noncyclic sibling branches. Equivalently, each starting pair admits at most one such ordered join. Finite rectangular density sums are thus at most one. Take the supremum over finite collections.

At a cyclic parent $z$ there is exactly one cyclic child, the preceding odd phase. Each member of that cycle $A$ has the same predecessor density $d_A$. All the off-cycle immediate attachment subtrees over all phases of $A$ are disjoint and lie in its basin. Consequently the ordered pairs with precisely one cyclic child cost at most $2d_A^2$ over this cycle. Distinct cycle basins are disjoint, so $\sum_A d_A^2\le1$. This proves (3), using only finite density additions and subsequent monotone suprema.

## Propagation of the square

For nonnegative $v$ put $Pv(z)=\sum_{Ux=z}c(x)^2v(x)$. Its total mass decreases and that of $P^jv$ equals $\sum_xc_j(x)^2v(x)$. Define the finite positive measure

$$
       J(z)=C^2\sum_{u\ne v:\ Uu=Uv=z}d_u d_v .
$$

Dropping a possible previous visit to $z$ gives $b_{m+1}(z)\le\sum_{Uu=z}c(u)b_m(u)$. The diagonal terms of its square give $P(b_m^2)(z)$, and (2) bounds the remaining terms by $J(z)$ for $m\ge1$. In particular

$$
 E_m\le E_1+\sum_{i=0}^{m-2}\sum_z J(z)c_i(z)^2
      \le E_1+3C^2(m-1),\qquad m\ge1.                            \tag{4}
$$

An empty sum is zero. The unrestricted one-step cylinder density is at most two, so $E_1\le4\sum_{z\text{ odd}}z^{-2}=\pi^2/2$. If every orbit is eventually periodic, $c_i(z)\to0$ for each fixed $z$, by the strict loss on its eventual positive cycle. Dominated convergence with (3), then Cesàro averaging in (4), gives $E_m=o(m)$.

## Simultaneous peaks and a finite criterion

Suppose an odd unit $x$ escapes, and put $z_k=U^k x$. Its iterates are distinct. The ordinary simple-path correction bound gives $c_k(x)\ge\gamma_x>0$ for all $k$. Let $\rho_j(z)$ be the full Syracuse density normalized against all ternary Haar measure, with $\rho_0=1$. Let $0<\alpha\le1$ be its all-unit floor. For $0\le k\le m$, attach every true $(m-k)$-step path to $x$ to the chosen $k$-step path from $x$ to $z_k$. The result first hits $z_k$ at depth $m$, since $z_k$ is nonperiodic. It follows that

$$
           b_m(z_k)\ge \frac{c_k(x)}x\rho_{m-k}(x)
                     \ge \frac{\alpha\gamma_x}{x}.                 \tag{5}
$$

Thus $E_m\ge(m+1)(\alpha\gamma_x/x)^2$ at every depth. An escaping orbit starting at a nonunit gives a unit after one odd step. This is an actual simultaneous amplification of the known one-word moving peak. [Ordinary simple-path correction bound used here](CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) · [Weaver 12/v1, Input D and positive path formula (21)](https://rstation.ai/problems/collatz/papers/12/v1)

Every step satisfies $Ux+1\le3(x+1)/2$. For fixed $x$ and large $m$ all the $z_k$ in (5) are at most $2^m$. Therefore the finite rational quantity

$$
        R_m=\frac1m\sum_{\substack{z\le2^m\\z\text{ positive odd}}}
                              b_m(z)^2                             \tag{6}
$$

satisfies $\liminf_m R_m=0$ if and only if every positive orbit is eventually periodic. In the affirmative case $R_m\to0$. A finite computation can determine each summand without a return-time oracle. If $U^Pz=z$ for a least $P\le m$, let $a_P=3^P/2^{D_P(z)}$ and subtract $a_P\rho_{m-P}(z)$ from $\rho_m(z)$ before dividing by $z$. Otherwise divide the original $\rho_m(z)$ by $z$. The subtracted terms are exactly the paths making at least one final return; removing that last lap is a bijection. Each $\rho_j$ is a finite rational residue table because the geometrically weighted exponent sum can be grouped over the period of two modulo $3^j$.

The remaining issue is the unconditional little-$o$ improvement in (4) or (6). Pairwise disjointness already gives finite total mass to the off-diagonal source $J$. A fixed atom of $J$ can propagate down an escaping trajectory with positive surviving weight. The upper argument still permits precisely that contribution. It supplies no exclusion of an additional positive cycle.

The [exact finite replay](check_first_arrival_energy.py) computes (6) through $m=5$, checks 143 true bounded-exponent first-arrival words against complete rational columns, and checks 20 simultaneous native extensions at source 31. Normal and optimized Python gave identical [outputs](../../../reports/edit-cover-20261130/explorer_a/first_arrival_energy.txt). These finite observations do not estimate the asymptotic limit.
