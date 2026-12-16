# Binary Taylor extraction for the prefix intercepts

This elementary analogue of [JETS](../JETS.md) exchanges a large starting
state for the binary depth already traversed. It works on every positive
path from a fixed start, including a repeated period. It also works for
valuation words supplied without a launch. The heights here are controlled
by elapsed time, even when the physical states grow or shrink irregularly.

Given positive integers $g_j$, write $t_i=\sum_{j<i}g_j$ and
$$
  M_i=\sum_{j<i}3^{i-j-1}2^{t_j}.
$$
For $i>0$ this is a positive integer coprime to six. Fix $C\ge2$.
Suppose $N\to\infty$ and $t_{2N}\le CN$. Every orbit from a fixed positive
start satisfies this for some C, since $2^{t_i}x_i\le4^i x_0$.

**Claim.** On the columns $M_i$ with $N\le i\le2N$, the rational rank
of their prime valuations is $\gg_C N/\sqrt{\log N}$. Furthermore in
some consecutive window of length $\gg_C(N^2/\log N)^{1/3}$ the
intercepts themselves are multiplicatively independent.

## Binary extraction

Fix a block $h,\dots,h+n$ inside $[N,2N]$ with
$t_{h+n}-t_h\le2Cn$. One exists for every $n=o(N)$ and all large N by
partitioning into intervals with n steps and adding the clock variations.
Set
$$
 A_i=t_{h+i}-t_h,\quad r_i=\sum_{j<i}2^{A_j}/3^{j+1},\quad
 E=2^{t_h}/M_h,\qquad
 R_i=\frac{M_{h+i}}{3^i M_h}=1+Er_i\quad(0\le i\le n).
$$
In particular $R_0=1$ and $v_2(E)=t_h\ge N$.

Let $w_0,\ldots,w_n$ be integers of magnitude at most H summing to zero,
with $\prod R_i^{w_i}=1$. For $1\le k\le n$ assume
$$
          (n+1)H(3^n2^{2Cn})^k < 2^{N}/(k+1).                 \tag{1}
$$
Then $\sum w_i r_i^j=0$ for $0\le j\le k$. Indeed the 2-adic logarithm
series is a homomorphism on $1+4\mathbb Z_2$, by the formal identity
and convergence. After lower moments vanish, its order j identity gives
$$
 v_2\big(\textstyle\sum w_i r_i^j\big)
    \ge \min_{s>j} ((s-j)N-v_2(s))\ge N-\log_2(j+1).
$$
Here $s\le(j+1)2^{s-j-1}$ and using the factor j only improves the bound.
After multiplying the moment by $3^{nj}$ we have an integer of the same
binary valuation. Its absolute value is at most the left side of (1) since
$0\le r_i\le 2^{2Cn}$. This proves vanishing.

For a nonzero relation there are at least $k+2$ nonzero coefficients by
Vandermonde. Order their indices $s_0<\cdots<s_d$. Testing the moments
against the polynomial with roots $r_{s_{d-1}},\ldots,r_{s_{d-k}}$ gives
$$
             3^{k(k+1)/2}\mid w_{s_d}.
$$
Indeed $v_3(r_j-r_i)=-j$ for $j>i$ by the last summand. The last
polynomial value therefore has valuation $-ks_d$, the earlier nonzero
ones have valuation $-\sum_{a=1}^k s_{d-a}$. This repeats the triangular
argument in [JETS](../JETS.md) after the binary extraction.

## Rank and full independence

Put $L=2C+\log_2 3$. For the first claim take
$k=\lceil3\sqrt{\log N}\rceil$, $n=\lfloor N/(3Lk)\rfloor$,
$D=N^2$ and $H=nD$. Both (1) and $H<3^{k(k+1)/2}$ hold eventually.
Thus products of $R_1,\ldots,R_n$ with independent exponents in
$[0,D)$ are all distinct. A collision would give the relation just
excluded by adding a coefficient at index zero to center the exponents.

The valuation matrix of these ratios has entries $O_C(N)$ by the size
bounds in the definitions. If it has rational rank r, projection onto r
independent rows distinguishes the products. Thus
$$
              D^n\le (1+O_C(nDN))^r,\qquad r\ge(1/2-o(1))n.
$$
The valuations of the original intercepts span these columns together
with the single prime 3 row direction, so their rank is at least $r-1$.

For full independence take
$n=\lfloor (N^2/(1000L^2\log N))^{1/3}\rfloor$ and
$k=\lfloor N/(3Ln)\rfloor$.

If the $R_1,\dots,R_n$ were dependent, maximal minors of a minimal
dependent set would supply a relation with magnitude at most
$(O_C(nN))^n$ by expanding determinants. Adjoin a balancing index zero
as above, giving $\log H\le (5/3+o(1))n\log N$. This satisfies (1)
and $H<3^{k(k+1)/2}$ since $k^2\sim(1000/9)n\log N$. Thus the
ratios are independent. A block of $n+1$ consecutive original columns
therefore has rank at least $n-1$.

To extract a consecutive independent interval split the block into three
disjoint consecutive intervals as evenly as possible. Dependence on
all three would give three disjointly supported independent kernel
vectors, impossible since the nullity is at most two. This proves the
second assertion without transferring a relation across the normalization.

The result puts many independent prime directions in prefix corrections.
Even the orbit of 1 has this feature. An argument against exceptional
orbits needs a coupling that distinguishes them from this control.
