# Lifting classes with a correction bound on the same path

**PC7, PROPOSED, conditional on the arithmetic inputs to [PC6](HIGH_POWERS.md).** Use the hypotheses of [PC1](INCIDENCES.md). Let $m=\min_{0\le i<N}x_i$ over the **entire** simple segment and suppose in addition that, for fixed $B\ge1$,
$$
                      x_i\le (Nm)^B \qquad (i\in I).              \tag{1}
$$
Only the marked states have to satisfy the upper bound. For each $\epsilon>0$ and simultaneously for all $k\ge2$,
$$
       \boxed{\quad \#\{[x_i]_k:i\in I\}
                    \gg_{C,\delta,B,\epsilon}N^{1-\epsilon}. \quad} \tag{2}
$$
Consequently [PC2](CODES.md) holds with $\beta=1$ under (1) in all characteristics. The hypothesis covers polynomial-sized marked states and also windows high up on an escape with log height comparable to the log of the floor. The whole period of a cycle need not satisfy (1) with fixed $B$.

## Proof

It suffices to take $0<\epsilon<1$. Choose $r$ with $1/(r+1)<\epsilon/3$ and then fix
$q>r(2r-1)(2r-2)$. Choose $s$ such that $2/s<\epsilon/3$ and put
$$
          h=1+q+\cdots+q^{s-1}.
$$
Choose $\sigma>0$ so small that $3Bh\sigma<1/4$ and $3B\sigma<\epsilon/3$. By PC1 §1 with this fixed $\sigma$, we may discard $o_C(N)$ dates so that each remaining $x_i$ satisfies
$$
                 x_i=[x_i]_k u_i^k,\qquad u_i^k\le x_i^\sigma
                    \quad\text{for every }k\ge2
$$
where $u_i$ depends on $k$. At least $\delta N/2$ marks remain for large $N$. By PC6 there are $\gg N^{1-\epsilon/3}$ distinct $q$th-power classes among them.

Fix a $k$th-power class $D$ and restrict to these marks with $[x_i]_k=D$. If $m<N^2$, then (1) gives $u_i^k\le N^{3B\sigma}$. There are at most $N^{\epsilon/3}$ choices of $u_i$, which suffices. Now take $m\ge N^2$. Write $A_i=\sum_{j<i}a_j$ and
$$
     \log x_i=\log x_0+i\log3-A_i\log2+e_i,\qquad
     e_i=\sum_{j<i}\log(1+1/(3x_j))\in [0,N/(3m)] .            \tag{3}
$$
These are natural logs. In particular $e_i\le 1/(3\sqrt m)$.

Consider products of exactly $h$ of the multipliers $u_i$, allowing repetition. Two such products $U,V$ with the same sums of dates and accumulated clocks have
$$
                     |\log(U^k/V^k)|\le h/(3\sqrt m).
$$
The class factors $D$ cancel in (3). Yet $U^k,V^k$ are positive integers bounded above by $(Nm)^{Bh\sigma}\le m^{3Bh\sigma/2}$. If different their log gap is at least $m^{-3Bh\sigma/2}$ by integrating $1/t$ between them. Thus $U=V$ for all sufficiently large $N$. The number of products is bounded by
$$
                    (hN+1)(hCN+1)=O_{C,h}(N^2).                  \tag{4}
$$

Choose one representative $u$ from each $q$th-power class of these multipliers. Products
$$
                       u_0 u_1^q\cdots u_{s-1}^{q^{s-1}}
$$
are all distinct as the ordered tuple of representatives varies. Indeed equal products force equal first entries modulo $q$th powers and hence equal first representatives. Cancel them, take positive $q$th roots and repeat. These products have exactly $h$ factors, so by (4) there are $O_{C,h}(N^{2/s})$ classes of multipliers. Consequently there are at most $O(N^{\epsilon/3})$ classes $[x_i]_q=[D u_i^k]_q$ above each $D$ in both cases. Dividing the PC6 lower bound by this upper bound proves (2).

## An equivalent way to use the estimate on large excursions

The same argument works if the good marks of each $D$ can be partitioned into at most $N^\theta$ groups with the following property. In the temporal hull $[i_0,i_1]$ of each group, put $m'=\min_{i_0\le i\le i_1}x_i$. Require $x_i\le(Nm')^B$ for the marked members of that group. Apply (3) restarted at $i_0$, leaving the $O(N^2)$ count unchanged. The conclusion is then $\gg N^{1-\epsilon-\theta}$ classes.

Thus any failure of near-linear class growth requires repeated classes on opposite sides of deep descents. The same-class product argument cannot simply omit low states lying between selected dates. Their logarithmic corrections enter (3), even if they are never marked.
