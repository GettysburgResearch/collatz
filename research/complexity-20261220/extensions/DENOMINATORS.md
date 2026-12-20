# Many independent rational denominators on one ordinary trajectory

**PROPOSED.** This is a fixed-source test for ordinary Collatz. It treats both escape and a nontrivial cycle, with no analytic or computational cutoff. The test has two very different outcomes. The argument does not determine which one occurs for every source.

Run the shortcut $T(2y)=y$, $T(2y+1)=3y+2$ from one fixed positive integer $x$. After $N$ steps put $X=T^N x$. For each **even** length $t\in[N,2N]$ close the actual next $t$ parities periodically. With $q_t$ their number of ones and $Y_t=T^t X$, the unique rational periodic point following these parities is
$$
 Z_t=\frac{2^t Y_t-3^{q_t}X}{2^t-3^{q_t}} .
$$
The sign may be negative, and an all-even word gives zero. The denominator is odd so parity is interpreted modulo two, as in [Period](PERIOD.md). Write $D_t$ for the **reduced positive denominator** of $Z_t$ and let
$$
 B_N=\log_2 \operatorname{lcm}_{t} D_t,\qquad
 r_N=\operatorname{rank}_{\mathbb Q}(v_p(D_t))_{t,p}.
$$
The latter is the multiplicative rank of the denominators. Equivalently any description $D_t=\prod_{j=1}^r b_j^{a_{tj}}$ by common positive rational bases and integer exponents needs $r\ge r_N$, even with arbitrary exponents and bases chosen separately for each $N$. The bit length of an integer simultaneously clearing all these rational points is at least $B_N$.

**Theorem.** Both implications hold for all sufficiently large $N$ depending only on $x$.

* If $X\in\{1,2\}$ then $B_N=r_N=0$.
* Otherwise, simultaneously for every real $\alpha$, put
$$
 W=1+\max_{0\le i\le2N}|q_i-\alpha i|,
 \qquad F=\max(\sqrt N,N/W).
$$
Then
$$
                    B_N\gg NF,\qquad r_N\gg F.                   \tag{1}
$$

Here and below the constants in (1) are absolute. The lower bounds persist if any $N/100$ denominators are removed. Thus any family of common rational bases of size $o(\sqrt N)$ fails even with this error allowance on every sufficiently large window of a nonconvergent positive source. This is a restriction on exact arithmetic representations, not an unrestricted circuit lower bound. The raw parity word has length only $2N$ and already describes all the denominators by a different algorithm.

For a fixed nontrivial cycle the bound is linear in $N$ for rank, taking $\alpha$ to be its odd frequency. On an escape of polynomial height $T^j x\le(j+2)^A$ it gives rank $\gg_A N/\log N$ using $\alpha=\log_3 2$, as explained in §4. In particular a fixed source reaches one **if and only if**
$$
           \liminf_{N\to\infty}r_N/\sqrt N=0 ,
$$
and likewise with $B_N/N^{3/2}$. This formulation keeps the same original launch across all lengths. There is no deduction from counting starts separately at each length.

## 1. A denominator that survives cancellation

For context see the [periodic-tail notes](../../integrated/periodic-tails/README.md) and their [scope correction](../../integrated/ERRATA.md#e-d-002--positive-realization-and-controller-scope). The calculation here is independent. The displayed formula for $Z_t$ is the fixed point of the forward affine word. Divisibility by $2^t$ in the odd-denominator rationals fixes all the branch bits, since word residues are bijective by lifting the next binary digit. Thus this point really returns at $t$. Subtracting $X$ gives
$$
 Z_t-X=\frac{2^t(Y_t-X)}{2^t-3^{q_t}},\qquad
 D_t=\frac{|2^t-3^{q_t}|}{\gcd(2^t-3^{q_t},Y_t-X)} .              \tag{2}
$$
Only the absolute value of the entire difference is used. In particular, if $Y_t=X$ then $D_t=1$. If $X=1,2$, every even date is such a return.

Suppose $X\notin\{1,2\}$. No two consecutive even dates can both be returns, since this would give $T^2 X=X$. The two-step affine formula gives only $1,2$ as positive solutions. There are therefore at least $N/4-O(1)$ nonreturns.

Write $M_t=\max(2^t,3^{q_t})$. With $\log_2(3/2)<3/5$ and $t\ge N$ we have
$$
 X\le(x+1)2^{3N/5},\qquad
 |Y_t-X|\le M_t X2^{-t}+(3/2)^t\le M_t(x+2)2^{-2t/5}.          \tag{3}
$$
The first bound follows from $T(z)+1\le3(z+1)/2$ and the second by bounding all additive contributions with the all-odd recurrence.

Omit dates with $|2^t-3^{q_t}|<M_t2^{-N/20}$. There are only $O(1)$ of them. Indeed for two such dates $t,t+g$,
$$
 0<|3^{q_{t+g}-q_t}2^{-g}-1|\le 8\cdot 2^{-N/20}
$$
for large $N$, by comparing their ratios to one. The left side is at least $2^{-g}$, forcing spacing $g\ge N/20-3$. At every remaining nonreturn, (2)–(3) imply
$$
             \log_2 D_t\ge 2t/5-N/20-\log_2(x+2)\ge N/3
$$
for all sufficiently large $N$. After any allowed deletions at least $N/5$ such dates remain. In particular, summing over all retained dates,
$$
                  S=\sum_t\log_2 D_t\ge N^2/15 .                \tag{4}
$$

## 2. How often can one prime power be reused?

Count each prime power $p^e$ dividing some $D_t$ separately, weighted by $\log_2 p$. Its number $m_{p,e}$ of retained occurrences contributes $m_{p,e}\log_2 p$ to $S$ and $\log_2 p$ to $B_N$ for the retained set. Singletons have infinite minimum gap. For every other prime power choose a pair of occurrences attaining the smallest gap $g>0$. Then
$$
                  m_{p,e}\le1+N/g,\qquad
                  p^e\mid 2^g-3^d,\qquad d=q_{t+g}-q_t.           \tag{5}
$$
Indeed $D_t$ divides $2^t-3^{q_t}$ and is odd. Dividing the two congruences cancels a unit, even at different counts. For the same gap $g$, the number of distinct $d$ is at most $\min(g+1,5W)$ since $0\le d\le g$ and $|d-\alpha g|\le2(W-1)$.

Assign each prime power just once to its chosen pair of parameters $(g,d)$. For a fixed pair the sum of the assigned weights is at most $\log_2|2^g-3^d|\le2g$. For $1\le G\le N$, the part of $S$ with minimum gap at most $G$ is bounded by
$$
   \sum_{g\le G}(1+N/g)2g\min(2g,5W)
                             \le \min(8NG^2,20NGW).               \tag{6}
$$
Take $G=\lfloor F/1000\rfloor$, positive for large $N$. The last bound is at most $N^2/30$ by using the first term when $F=\sqrt N$ and the second otherwise. All other prime powers occur at most $1+N/G$ times each. Equations (4)–(6) give the first bound in (1), including after deletions.

## 3. From common denominator size to rank

For the retained set let $A_{t,p}=v_p(D_t)\log_2 p$, dropping zero columns. The row sums are at most $4N$ since $D_t\le M_t\le 3^{2N}$. Merge each column into a bucket indexed by a row where it attains its maximum. This forms a square nonnegative matrix $R$ by right multiplication, with the same row sums and trace exactly the logarithm of the retained least common multiple. Every eigenvalue has absolute value at most the maximum row sum, and the number of nonzero eigenvalues with multiplicity is at most the rank. Consequently
$$
 \log_2\operatorname{lcm}_{t\text{ retained}}D_t
       \le4N\operatorname{rank}_{\mathbb R} R
       \le4N\operatorname{rank}_{\mathbb R} A=4N r_{\rm retained}.
$$
The last equality uses real column rescaling and equality of real and rational rank for the unscaled integer matrix. This proves (1).

## 4. Interpreting the discrepancy

On a periodic tail of period $P$, taking its exact rational frequency gives $W\le1+P$. On an escape all visited states are distinct, and the sum of their reciprocals is finite. Here is an elementary justification. In the octave $[2^j,2^{j+1})$ the number of starts with more than $3j/5$ odd departures through $j$ steps is at most $2^j e^{-j/50}$ by binary parity bijectivity and the binomial tail bound. All remaining visits have distinct images after $j$ steps of size at most $2(3^{3/5})^j+(3/2)^j$ by the affine formula. Both counts give geometrically summable reciprocal costs since $3^3<2^5$.

For $\alpha=\log_3 2$, the identity
$$
 (q_i-\alpha i)\log 3
  =\log(Y_i/X)-\sum_{0\le j<i,\ Y_j\ {\rm odd}}\log(1+1/(3Y_j))
$$
uses natural logarithms. The sum is uniformly $o(1)$ on late windows of an escape by the preceding argument. Thus the log range of the heights on those windows controls $W$, in particular for polynomial height. Constant-width height windows force linear rank.

The lower bound concerns denominators of **rational closures of actual prefixes**. It does not assert multiplicative independence of the original states. The different [state Hankel estimates of PR 247](https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/dynamics/STATE_RANK.md) use the integer states themselves. No unconditional reason is known here for a small common denominator or small rank on a fixed positive trajectory. In particular a tiny input description does not give either.

## Replay

[check_denominators.py](check_denominators.py) verifies the exact closures, reduced denominator identities, gap assignments and trace estimate on small ordinary windows. The code checks rational closures by the signed integer map with the selected fixed denominator. It does not produce an infinite nonconvergent source.
