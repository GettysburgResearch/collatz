# When failure to see a binary word forces a large fall in height

**PROPOSED.** This refines [Precision](constraints/PRECISION.md) and [Low](constraints/LOW.md) by retaining the minimum height between two successive groups of exceptional dates. There is a separate argument in §3 for algebraic corrected height, including rational values.

Use shortcut time $T(2z)=z,\ T(2z+1)=3z+2$, $x_i=T^i x_0$, $h_i=\log_2 x_i$, $\gamma=\log_2 3$. Use the interval $[0,L]$ up to the completion of N odd departures on a fixed escaping trajectory, or one primitive cycle with N odd departures in a sequence with $N\to\infty$. In the cycle case choose an initial date and permit a cyclic interval in the definition of drops below, using pairwise disjoint interiors on the cycle. The full cycle counts as an interval.

On the escape set $c_N=h_L/N$, and on cycles set $c_N=0$. Define
$$
 B_\tau(N)=\frac1N\sup\sum_{[i,j]} \big((1-\tau)h_i-h_j\big)_+ ,
$$
where the supremum is over intervals of shortcut dates in the sample with disjoint interiors. Only falls by a fixed positive **fraction of the bit length** count when $\tau>0$. On cycles one can equivalently use the limit per period of the linear supremum on repeated periods, normalized by the total number of odd steps. Indeed cut each period at a minimum. Any profitable interval crossing a cut can be ended at that cut without reducing its profit. Thus the supremum on concatenated periods cut there is additive.

Fix $0\le a<b<1$, a finite list of fixed nonempty binary words, and $\epsilon>0$. Let M count odd departures at which **some** listed word occurs fewer than $h_i^{1-\epsilon}$ times wholly in the digit band $[a h_i,b h_i]$, numbered from the least significant bit. For every fixed $0<\tau<(b-a)/(1-a)$ we have
$$
 \boxed{\displaystyle
 \frac MN\ \le\ \frac{1-b}{\gamma(1-\tau)}
                  \big(c_N+B_\tau(N)\big)+o(1).}                 \tag{1}
$$
One may take the minimum with the unconditional bound $(1-b)(\gamma-1)/\gamma+o(1)$ from Low. For instance the following implications hold.

* A positive lower bound for $M/N$ on a subsequence with $h_L=o(N)$ forces disjoint drops of total excess $\Omega(N)$, even after subtracting $\tau h_i$ at the start of each. This also holds for the repeated-cycle convention.
* If on an escape $h_i/i\to\rho>0$ in shortcut time, then $\limsup M/N\le (1-b)\rho/(1+\rho)$. Indeed $N/L\to (1+\rho)/\gamma$ by the log recurrence, and $B_\tau(N)=o(1)$ for each fixed $\tau>0$ by eventual comparison of $h_i$ with $(\rho\pm o(1))i$. Send $\tau$ to zero.
* If $h_L=o(N)$ and $B_\tau(N)\to0$ for every fixed $\tau>0$, almost every odd state has the asserted counts in every fixed band. This includes sublinear growth asymptotic to an increasing function, and cycles with $\max h_i/\min h_i\to1$. No assumption is made about an approximation to the orbit by a random walk.

## 1. The arithmetic bound

First use the exceptional dates of [Precision (1)](constraints/PRECISION.md), with parameters $a,\theta$ in place of $a,b$, where $a<\theta<1$. We retain all notation from that proof locally in a segment $[0,l]$ of $O(H)$ steps with heights between H and $O(H)$. Write $Q_i$ for its cumulative number of odd departures. For $t\le u$ put
$$
       D(t,u)=h_t-\min_{t\le r\le u}h_r .
$$
In estimating the three-place size $w(Z_u-Z_t)$ for a nonzero difference, keep its real upper bound $h_0-(1-a)\min_{t\le r\le u} h_r+o(H)$ unchanged. This gives, instead of the coarser estimates (3) and (4) there,
$$
\begin{aligned}
 W(t,u)&=\gamma(Q_u-Q_t)-(\theta-a)h_t+(1-a)D(t,u),\\
 W_0&=\gamma Q_{s_1}+h_0-(1-a)\min_{0\le r\le s_1}h_r .
\end{aligned}
$$
In fact add $-t-\theta h_t+\gamma Q_u$ for the two finite places in the first line, and use $h_0-t=h_t-\gamma Q_t+o(H)$. The second line is for the difference against the initial integer. Both right sides are nonnegative up to $o(H)$ for the terms used. The segment has only a bounded number of groups, by the coarser estimate. Apply [Precision (6)](constraints/PRECISION.md) with these W values. A vanishing initial difference can be omitted, since $W_0\ge0$.

Sum over the groups with first and last mark $s,t$, respectively. Denote the last mark overall by $t_*$ and put $Q_{\rm in}=\sum(Q_t-Q_s)$. Since $t_*=h_0+\gamma Q_{t_*}-h_{t_*}+o(H)$, cancellation gives
$$
 \gamma Q_{\rm in}+(\theta-a)\sum h_t
 \le h_0+(1-a)\left(h_{t_*}+\sum_{t,u} D(t,u)\right)+o(H).
$$
We discarded the negative initial minimum. In each gap take the interval from its initial t through a minimum. At the last mark take the interval from $t_*$ to l. They have disjoint interiors. Each gap drop is paid by $\tau h_t$ plus the excess of that interval, and the last height by $h_l+\tau h_{t_*}$ plus the last excess. If $E_\tau$ is the unnormalized supremum for this piece, we obtain
$$
 \gamma Q_{\rm in}+\big(\theta-a-(1-a)\tau\big)\sum h_t
                     \le h_0+(1-a)(h_l+E_\tau)+o(H).
$$
For $\tau<(\theta-a)/(1-a)$ apply [Precision (5)](constraints/PRECISION.md), namely $\gamma Q_{\rm in}\le(1-\theta)\sum h_t+o(H)$. Since the number $M'$ of marked dates in the piece is at most $Q_{\rm in}+O(1)$, this yields
$$
       \frac{\gamma(1-\tau)}{1-\theta} M'
            \le \frac{h_0}{1-a}+h_l+E_\tau+o(H).
$$

## 2. Summation and word counts

Use the random height bands of [Precision §3](constraints/PRECISION.md). At internal cuts both endpoint charges are controlled by the same sum of cut heights. Its expected cost divided by N can be made arbitrarily small by first choosing the band ratio large, then the allowed piece length large compared with the ratio. The sum of the excesses is at most the global supremum. The initial charge vanishes after normalization, using repetitions for cycles. Only the true terminal charge $c_N$ remains. This proves (1) with $\theta$ for the arithmetic marks.

For the word count, fix $a<a'<\theta<b$ with $\tau<(\theta-a')/(1-a')$. Use [Low §§3–4](constraints/LOW.md) to convert a positive excess of word failures into a contradiction to the arithmetic estimate. Specifically, pass to a subsequence on which the right sides converge. At the test precision $\theta$ use an intermediate precision strictly between $\theta$ and b in the interior change argument, and permit numerator size $2^{a' h_i}$ and denominator $2^{o(h_i)}$. A set of exceptional dates larger than the arithmetic bound by a fixed amount contains a positive fraction outside these tests even when the relative denominator bound is made some sufficiently small constant, by diagonalization. The compact shift argument applied just to the remaining failures provides one fixed D and hence one of the excluded tests on a positive fraction. Send $\theta$ to b and $a'$ to a. This proves (1).


## 3. A future drop at each exceptional approximation

For the next statement suppose that $\liminf h_i/i>0$ on a fixed escape and that
$$
 P=\lim_{i\to\infty}2^i3^{-Q_i} x_i
      =x_0\prod_{i\ge0:\ x_i\ \rm odd}(1+1/(3x_i))
$$
is **algebraic**, rational values included. Here Q starts at the actual launch. Neither hypothesis is known to follow from escape. Compare [PR 247, Direction][Di], which treats a larger family of tests under positive limiting growth and an algebraic irrational P.

For every $0\le a<b<1$, at **every** sufficiently late date i with
$$
       v_2(D_i x_i-c_i)\ge b h_i,\qquad
       \log_2 D_i=o(h_i),\qquad \log_2(1+|c_i|)\le a h_i+o(h_i)
$$
for positive integer $D_i$ and integer $c_i$, one must have
$$
                \inf_{r\ge i}h_r\ \le\ (1-b)h_i+o(h_i).          \tag{2}
$$
The asymptotic means there are no such dates tending to infinity with a fixed positive relative margin in the opposite direction. For example an odd date starting at least $b h_i$ consecutive odd departures requires this fall, by taking $D_i=1,c_i=-1$. A block of identical binary digits across a prescribed interior band has the same obstruction, after moving the endpoints inwards slightly. If $h_i/i\to\rho>0$, such approximations become impossible altogether, and [Low](constraints/LOW.md) gives full density in every band.

Write $m_i=\inf_{r\ge i}h_r$. The difference of P from its partial sum at i is $O(i 2^{-m_i})$. Indeed through a sufficiently large fixed multiple of i each increment is $O(2^{-m_i})$ by the convergent product, and above this cutoff the positive exponential lower growth gives a smaller geometric tail, using $m_i\le h_i=O(i)$. Set
$$
        A=2^i(D_i x_i-c_i),\qquad B=3^{Q_i} D_i .
$$
We have $A/B=P+O(2^{-m_i+o(h_i)}+2^{-(1-a)h_i+o(h_i)})$. If the opposite inequality to (2) holds by a fixed positive relative margin, this error is $\le2^{-(1-b+\delta)h_i}$ for some fixed $\delta>0$ on a subsequence. Also $\log_2 B=i+h_i+o(h_i)$.

Use the two linear forms $B,A-PB$ at infinity, and the coordinate forms at two and three. The product of local absolute values is at most
$$
              B^2 2^{-(1-b+\delta)h_i}2^{-i-bh_i}3^{-Q_i}
                 \ \le\ 2^{-\delta h_i+o(h_i)} .
$$
The integral vectors have height $2^{O(h_i)}$. Division by a gcd cannot increase the product. By the [Subspace Theorem][ST] some fixed rational line recurs infinitely often, so $A/B$ is constant and equal to P there. Even if P is rational this is impossible since $v_2(A/B)\ge i+bh_i-o(h_i)$ while P is fixed and positive. This proves (2).

To transfer (2) quantitatively to individual word failures, the same selection argument as Low §3 gives the following statement on odd dates. Apart from $o(N)$ exceptions among the first N, each failing date has a future height at most $(1-b+\zeta)h_i$ for every **fixed** $\zeta>0$. Indeed if a positive fraction of the failures avoided that drop, select them and apply Low §3 with intermediate exponents $a<\sigma<\theta<b$ and $\theta>b-\zeta/2$. This contradicts (2) at a slightly smaller precision. The future may be restricted to dates at most a sufficiently large fixed multiple of i. No positive-density statement here controls a prescribed last digit.

[Di]: https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/orbits/DIRECTION.md
[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
