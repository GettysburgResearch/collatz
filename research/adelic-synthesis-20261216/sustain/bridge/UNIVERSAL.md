# A sublinear total-precision bound with no designated prime or date

**PROPOSED theorem.** This combines the exact case of [Seam](../dual/SEAM.md) with the discrepancy-slot argument in [Unshifted](UNSHIFTED.md). The primes may be unrelated to the states. The fits at different primes may be unrelated to one another. For any fixed exact rank bound their combined log precision is $O(\sqrt N)$. The argument uses the fixed-dimensional p-adic Subspace Theorem through [Compression](COMPRESSION.md).

## 1. The universal bound

Take shortcut states $x_0=X\to\infty$, $x_t\ge X$ through $N=3n-3$ and $N/\log_2 X\to c>2\log2/\log(4/3)$. Form the side-$n$ cube $x_{i+j+k}$. Define as in [Unshifted](UNSHIFTED.md)
$$
        \omega_r=\min_{1\le h\le r,\ 0\le a\le h}
                        |(a/h)\log3-\log2|>0.
$$
Assume $1\le r\le N^{1/4}$ and select one precision $p^{a_p}$ at each prime in any finite set. Suppose that at every precision the full cube admits an **exact** fit of slice rank $\le r$ in the models of [Budget §1](../../BUDGET.md). There is no condition of divisibility of any state. Then
$$
      \boxed{\qquad
       W=\sum_p a_p\log p\ll_c r^4+r\sqrt{N/\omega_r}.
       \qquad}                                                   \tag{1}
$$
This includes powers of two and three. As usual one can take the best depth at each prime.

The proof first gives $W=O_c(N)$ in this regime, then uses that bound to handle the case in which the second term on the right is comparable to $N$.

## 2. A periodic branch template with isolated discrepancies

We give the exact short-window argument since the parameter regime is different from Seam. Suppose $W>C_0 r^4$ for a sufficiently large absolute constant $C_0$. Put $m=1000(r+1)^2$, which fits with $m=o(N)$ in the indicated range.

On any window of $m$ departures, with starting date $s$, run the actual affine branches from an indeterminate seed $U$. Write $Y_t(U)$ for its states. The full sum-row matrix of the original cube factors through at most $r$ coordinates at each selected precision by [Budget §2](../../BUDGET.md). Thus the $(m-r+1)$-by-$(r+1)$ Hankel matrix of $Y(U)$ on this window has all its maximal minors zero at $U=x_s$ modulo every selected precision after clearing its entries by $2^m$. This assertion at two is about the **cleared** matrix, whose evaluated entries are exactly $2^m$ times the actual integers. All the required indices are available by translation of the sum-row matrix. The resulting integer polynomials have degree $\le r+1$ and log coefficient height $O(rm)$.

If these minors had no common complex zero, [Large primes §2](LARGE_PRIMES.md) applied to their coefficient rows would give an integer linear combination of their monomial shifts equal to a nonzero integer of log size $O(r^2m)=O(r^4)$. Its value at $x_s$ is divisible by every selected precision, contradicting $W>C_0r^4$. Hence there is a common complex seed. This also covers the case of identically zero minors.

At that seed a trimmed kernel gives a two-sided recurrence agreeing with $Y$ on $[s+r,s+m-r]$. The symmetric-square extension and periodic projection in [Lifting §§3–4](LIFTING.md) give a periodic choice of bits $v$ and rational reference $b$ of logarithmic height at most $r\log6$ at every phase. Complex initial values cause no difficulty by [Large primes §2](LARGE_PRIMES.md). On this trimmed interval the actual branch word and $v$ can differ on **at most one** departure. Any discrepancy requires the common value $-1/2$ at its input, and from that point both affine branches decrease the rational 2-order by one, so no later discrepancy can occur.

The local references agree on all overlaps as in [Seam §3](../dual/SEAM.md). For adjacent starts remove at most two discrepant dates and find a common run of length $\gg m$. Through $h$ identical branches the difference of the initial 2-integral reference values has 2-order at least $h$. This forces equality because a nonzero numerator over the product of the denominators has magnitude at most $2\cdot6^{2r}$. Equality persists by the unique branch with 2-integral output and periodicity. This gives a single globally indexed $v,b$. On the core
$$
                        \mathcal I=[2m,N-2m)
$$
the discrepancies $\mathcal D=\{t\in\mathcal I:u_t\ne v_t\}$ are pairwise separated by at least $m/2$. The same separation from nearby discrepancies outside the core holds for each core discrepancy, by centering its window.

The floor and [Compression §2](COMPRESSION.md) imply both $|\mathcal D|\to\infty$ and $\operatorname{diam}\mathcal D\gg_c N$. Indeed otherwise one can pass to a subsequence and cover the discrepancies and outer margins by boundedly many intervals of total length $o(N)$, using the height-$O(r)$ periodic references elsewhere. 

## 3. The whole modulus at an actual discrepancy

At a window containing a discrepancy, the local recurrence cannot coincide with its periodic reference, since the latter is 2-integral and the discrepant input of the former is $-1/2$. Its nonzero homogeneous part therefore supplies the normalized rational homogeneous trajectory $L$ of $v$, of shift dimension $\le r$. This trajectory and $b$ are both in the shift span of the local recurrence up to constant scaling. There is a common monic rational annihilator $F$ of degree $d\le2r$ killing every $v$-trajectory, with $2^d F$ integral. For example take the product of the two minimal polynomials as in [Seam §4](../dual/SEAM.md).

For any $t\in\mathcal D$ use the $(r+1)$-square Hankel matrix of $(2^d F)(S)x$ centered on $t+1-d$. It factors through at most $r$ coordinates at each selected precision. The isolation on both sides gives a zero triangle, antidiagonal $\pm2^{d-1}(2x_t+1)$, and all later entries multiples of $2x_t+1$ over $\mathbb Z[1/2]$. This is the isolated-discrepancy calculation of [Shifted §3](SHIFTED.md). It gives
$$
       a_2\le (r+1)(d-1),\qquad
        p^{a_p}\mid 2x_t+1\quad(p\ne2,\ t\in\mathcal D).          \tag{2}
$$
At two use the determinant directly, with $a_2=0$ if absent. At odd primes the matrix divided by the odd factor $2x_t+1$ has unit determinant, so all Smith orders equal $v_p(2x_t+1)$.

In particular $W=O_c(N)$ since $\log(2x_t+1)=O_c(N)$ and $r^2=o(N)$. Together with the alternative $W\le C_0 r^4$, this is the preliminary bound promised above.

We can also discard the three-part at cost $O_c(r)$ in log precision. Let $s$ be the first discrepancy in the core. Start $Z_s=-1/2$ and evolve it on the template $v$ in both directions. Modulo the entire odd part of the modulus, $Z_s\equiv x_s$, and equality of residues propagates forward through all subsequent core dates by (2). Thus at a distant last discrepancy $t$,
$$
              3^{a_3}\mid 2Z_t+1,
       \qquad Z_t=b_t+(Z_s-b_s)3^{Q_t}/2^{t-s},
$$
where $Q_t$ counts template ones from $s$ to $t$. Both $b_t,b_s$ are 3-integral by the periodic formula. If the template has no ones, all core ones are discrepancies and the floor is impossible. Indeed their number is at most $2N/m+1$ and the outer margins are $o(N)$, whereas multiplying the actual equations requires at least $(\log_3 2-o(1))N$ ones. Otherwise the denominator of the rational template density $\rho$ is at most $r$ by the homogeneous rank argument in [Unshifted §2](UNSHIFTED.md). Thus $Q_t\ge(t-s)/r-r\gg_c N/r$ by [Shifted (6)](SHIFTED.md). As $2b_t+1$ is nonzero of height $O(r)$, the displayed congruence forces $a_3=O_c(r)$.

## 4. Applying the slot argument with a new anchor

Assume now that (1) fails by an unbounded factor. By the preliminary bound $W=O_c(N)$ we get $r^4=o(N)$ and $r^2=o(N\omega_r)$. Let $M$ be the part prime to six, so
$$
           \log M=W-O_c(r^2),\qquad
                 \frac{\log M}{r^3+r\sqrt{N/\omega_r}}\to\infty.
$$
The reference $Z$ started at $-1/2$ in §3 has $w_s=Z_s-b_s\ne0$ of height $O(r)$. Its homogeneous trajectory has shift dimension at most $r$ since it is proportional to $L$. All core discrepancies satisfy $M\mid 2Z_t+1$ by (2). Also $|\mathcal D|\to\infty$ and $\operatorname{diam}\mathcal D\gg_c N$. The margins have size $O(r^2)$.

These are precisely the hypotheses used from [Unshifted §3](UNSHIFTED.md) onward. To make the transfer explicit, in that proof $\tau=s+1+v_2(w_s)=s$ now. The rational numbers $D_t=w_t/(-1/2-b_t)$ at discrepancy dates are all one modulo a common modulus of log $\ge\log M-O(r)$. The short-product argument puts the discrepancies into slots $s+gk$ with $g\gg_c\log M$, $g=o(N)$ and gives a common rational $\xi$ with $D_t=\xi^k$. In particular the input date $s$ itself gives $D_s=1$ and imposes no additional restriction. With $Z_s=-1/2$ the same estimates on $w_s,b$ and the clock still hold. The normalized slot sequence follows (9) of Unshifted. Its augmented Hankel determinant and the alternative of dependent correction rows contradict the launch and floor by [Unshifted §§4–6](UNSHIFTED.md). This proves (1).

## Limitation

For fixed rank the precision in (1) is of square-root size in the launch log, without selecting a state beforehand. The argument is for exact agreement only. It continues to give lower rank bounds. It does not convert non-descent into a low rank representation.
