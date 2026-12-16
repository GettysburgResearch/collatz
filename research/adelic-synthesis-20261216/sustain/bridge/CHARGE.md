# Absolute summability of the critical clock discrepancies

**PROPOSED, assuming only joint fine-scale mixing (J) in [Source](SOURCE.md) among the external analytic results.** At exponent one the mass itself is infinite on the full positive set. Subtracting one free geometric letter and retaining the clock gives a different conclusion. On a full range of ternary representatives, the total variation of this difference has a finite limit. It is the norm of an absolutely summable array indexed by escaping components, class dates and clock cells. The array determines the whole class profile, even if its total on a component were zero. Proving it vanishes is OPEN.

## 1. The two finite measures at an endpoint

Use the odd map $S$, clock $T_n$, weights $g_n$, $H_n$, $W_n$ of Source and let $\pi_j$ be the law of the sum of $j$ independent positive letters with probabilities $2^{-a}$. In particular $\pi_0=\delta_0$. At any positive odd target $z$ let
$$
  Q_{n,z}=\sum_{S^n x=z} g_n(x)\delta_{T_n(x)}
       =3^n\Pr(Y_n\equiv z\bmod3^n,\ V_n\in\cdot)
$$
as in [Clock](CLOCK.md). The zeroth measure is $\delta_0$. Write
$$
   D_{n,z}=\frac{Q_{n+1,z}-\pi_1*Q_{n,z}}{z},\qquad
   \chi_a(x)=3{\bf1}_{2^a x\equiv1\bmod3}-1,\qquad
   K_x=\sum_{a\ge1}2^{-a}\chi_a(x)\delta_a.
$$
Here $*$ denotes convolution on the integer clock and the norm sums absolute values. Each $K_x$ has norm at most two and its sum over a full set of $x\bmod3$ is the zero measure. One inverse step at the **launch** gives
$$
      D_{n,z}=\sum_{S^n x=z}
           H_n(x)^{-1}\delta_{T_n(x)}*K_x .                      \tag{1}
$$
Indeed a predecessor $(2^a x-1)/3$ contributes the additional multiplier $3/2^a$ precisely on the indicated congruence. The total mass of $K_x$ equals $\mathbf1_{x\equiv2\bmod3}-\mathbf1_{x\equiv0\bmod3}$.

Fix $L>\log(3/2)$. Restrict the sum over targets to $z\le e^{Ln}$, or more generally to $z\le Z_n$ with
$$
  e^{L n}\le Z_n\le e^{L' n}
$$
for fixed $L'\ge L$ and all sufficiently large $n$. One may take $Z_n=2\cdot3^n$, a complete positive odd representative set for $Q_{n,z}$. The longer density then uses its actual value at each of these representatives.

For every $A>0$ and $Y\ge2$, the part of (1) from $x>Y$ satisfies
$$
  \limsup_{n\to\infty}
     \sum_{\substack{z\le Z_n\\z\ {\rm odd}}}
          \|D_{n,z}|_{x>Y}\|_1
                      \ll_{A,L'}(1+\log Y)^{-A}.                 \tag{2}
$$
This takes the norm **after summing the launches in each cell**. To prove it, first cut off $x>e^{Cn}$ with $C$ large depending on $L'$. In this range $S^n x=z\le Z_n$ forces $2^{T_n(x)}\ge3^n x/z$ and hence $T_n(x)\ge(C-L')n/\log2$. The sum of the norms of the individual terms at $z$ is at most
$$
    2z^{-1}3^n\Pr(V_n\ge(C-L')n/\log2).
$$
Its sum over $z$ is exponentially small by $\mathbb E\,2^{V_n/2}=(\sqrt2-1)^{-n}$ and a sufficiently large $C$. Split the remaining $Y<x\le e^{Cn}$ into doubling intervals. On each interval starting at $X$, choose the $\epsilon$ of Source small enough that $j=\lfloor\epsilon\log_2 X\rfloor\le n$. On a cell $(s,w)=(T_j(x),S^j x)$, both the final endpoint and final clock are determined, and $1/H_n(x)$ is constant. The norm of its centered mark $K_x$ is at most two. [Source (4)](SOURCE.md) bounds the sum of the norms over all final cells from this interval by $O_{A,L'}((\log X)^{-A-2})$. A bounded initial range is harmless by $1/H_n(x)\le1/x$. Summation proves (2).

## 2. A signed array on the escaping classes

Use the equal-depth classes $C_k$ of [Motion](MOTION.md) in each escaping component $E$, normalized by a fixed reference $y=y_E\in C_0$. Thus $x\in C_k$ if $S^n x=S^m y$ for some $m,n\ge0$ with $m-n=k$. The index is unique by absence of repeats. The limit $H(x)=\lim_n H_n(x)$ is finite on an escape by the elementary argument in [Edge §2](../rigid/EDGE.md), and infinite on every eventually periodic trajectory. For escaping $x\in C_k$ put
$$
       v(x)=\log_2\frac{H(x)}{3^kH(y)},\qquad
       B_{E,k}(s)=\sum_{\substack{x\in C_k\\v(x)=s}}\frac1{H(x)} .
$$
As in [Track](TRACK.md), $v(x)=T_n(x)-T_m(y)$ at a meeting, so is an integer. At any one cell $(E,k,s)$ all the corrected heights are equal to $R=3^k2^sH(y)$, and $x\le R$. In particular $0\le B_{E,k}(s)\le1$, and a cell with $R<1$ is empty. No finiteness of the whole clock measure is needed yet.

Define
$$
      D_{E,k}=\sum_{x\in C_k} H(x)^{-1}\delta_{v(x)}*K_x .
$$
At a specified clock $s$ this sum is finite. Only $x$ with $v(x)<s$ occur, so their heights are bounded. Grouping the predecessors of these launches gives the pointwise equation
$$
              D_{E,k}=B_{E,k-1}-\pi_1*B_{E,k}.                   \tag{3}
$$
Indeed a predecessor with exponent $a$ is in $C_{k-1}$, with clock $v(x)+a$ and corrected height $2^aH(x)/3$.

The array satisfies
$$
  \boxed{\quad
   \sum_{E,k}\|D_{E,k}\|_1<\infty,\qquad
   \lim_{n\to\infty}\sum_{\substack{z\le Z_n\\z\ {\rm odd}}}
                     \|D_{n,z}\|_1
             = \sum_{E,k}\|D_{E,k}\|_1 .\quad}                  \tag{4}
$$
In fact the part of the array arising from $x>Y$ has norm $O_A((1+\log Y)^{-A})$ for all $A>0$. For each doubling interval this follows from Source (4) with $l=\infty$. Given $(s,w)=(T_j(x),S^j x)$, escape, component and class are determined. Indeed if $w\in C_i$, then $x\in C_{i-j}$ and $v(x)=v(w)+s$. Thus the destination of each translated $K_x$ is determined by the cell. Summing interval bounds proves the assertion, including convergence in the stated norm.

It remains to match the finite initial ranges $x\le Y$. The terms from eventually periodic starts tend to zero in norm. The escaping endpoints all lie in range eventually since $S^n x+1\le(3/2)^n(x+1)$. Distinct classes give disjoint endpoints at common depth, and every fixed finite selection from one class has merged by all sufficiently large depths. In that class the clocks differ from $v(x)$ by a common translation $T_{n+k}(y)$, which does not change the norm. Since $1/H_n(x)\to1/H(x)$, this proves (4) on the initial range. Now use both tail bounds and let $Y$ tend to infinity.

## 3. The array determines the profile

In fact
$$
 \boxed{\quad B_{E,k}=\sum_{j>k}\pi_{j-k-1}*D_{E,j}
                    \quad\text{in }\ell^1(\mathbb Z).\quad}      \tag{5}
$$
Iterate (3) for $m$ steps. The remainder at $s$ is $(\pi_m*B_{E,k+m})(s)$. Since $B$ is at most one and vanishes below corrected height one, the remainder is bounded by
$$
       \Pr\{V_m\le m\log_2 3 +\log_2(3^k2^sH(y))\}.
$$
This tends to zero at every fixed $s$ by the law of large numbers since $2>\log_2 3$. The series on the right of (5) converges in norm by (4), so the pointwise identity proves (5) and the finiteness of every $B_{E,k}$.

In particular with $b_{E,k}=\|B_{E,k}\|_1$ and $p_E=\sum_j\sum_sD_{E,j}(s)$,
$$
 \lim_{k\to+\infty} b_{E,k}=0,\qquad
 \lim_{a\to+\infty}b_{E,-a}=p_E\ge0,\qquad
 \sum_E\|B_{E,-a}-p_E\pi_a\|_1\longrightarrow0.                  \tag{6}
$$
The mass assertions follow by summing (5). For the last assertion a fixed term at $(E,j,s)$ contributes a translate $\delta_s*\pi_{a+j-1}$ in (5) for large $a$, differing from $\pi_a$ by $o(1)$ in norm. Indeed a fixed number of geometric letters amounts to a translation by a random variable with fixed law, and a fixed translation changes the unimodal $\pi_m$ by at most twice the translation length times $\|\pi_m\|_\infty=O(m^{-1/2})$. Use summable domination in (4). Under the additional literature inputs of [Front](FRONT.md), this $p_E$ agrees with its strictly positive weighted component mean. No positivity theorem for $p_E$ is needed for the following criterion.

Since every escaping launch contributes to a cell of $B$, (4) and (5) imply
$$
   \boxed{\quad
    \text{no positive escape}\ \Longleftrightarrow\
       \liminf_{n\to\infty}\sum_{\substack{z\le Z_n\\z\ {\rm odd}}}
        \frac{\|Q_{n+1,z}-\pi_1*Q_{n,z}\|_1}{z}=0 .
    \quad}                                                       \tag{7}
$$
One can even drop the clock inside the absolute value and replace the numerator by $|\rho_{n+1}(z)-\rho_n(z)|$, where $\rho_n(z)=\|Q_{n,z}\|_1$. Apply the proof of (4) after summing the signed measures over clocks. Its limit is $\sum_{E,k}|b_{E,k-1}-b_{E,k}|$. If this vanishes then each $b_{E,k}$ vanishes by the first limit of (6).

At each fixed $n$ the sum over **all** odd targets need not be finite, because a periodic difference is being divided by $z$. The exponential spatial cutoff matters. Estimate (2) removes the contribution of large launches, leaving precisely the unresolved contribution from individual fixed launches. It supplies no sign forcing the array in (4) to vanish and does not exclude additional cycles.
