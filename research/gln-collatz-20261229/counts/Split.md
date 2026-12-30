# Split the path test at the exact zero-drift line

**Explore · PROPOSED.** This extends [Path](Path.md), using
the endpoint form of [PR 237, Progressions (1)][prog]. Compare
[Bands](../geometry/Bands.md) on odd steps. Here the finite
tests use the same weight on both sides, no endpoint even in
the weight, and no buffer at the separating irrational slope.

Let $\lambda=\log_3 2$, $Q_t$ the number of odd departures in t
positive shortcut steps, and $c(x)=3\mathbf1_{x\equiv2\bmod3}-1$.
Keep the cutoff paths of Path, so $h_0=0$, increments are 0 or 1,
and $h_t\ge.63t$. For a region W in the time and count plane put
$$
 V_N(W)=\max_{\text{paths}}\frac1N\sum_{t<N}
       \sum_{\substack{x\le2^t,\ Q_t(x)\ge h_t\\(t,Q_t(x))\in W}}
                 c(x)/x.
$$
Take any one of the following.

| Region W | Family D |
|---|---|
| $k\ge\lambda t$ | All escaping starts |
| $.63t\le k<\lambda t$ | All starts entering a nonstandard cycle |
| $|k-\alpha t|\le\sqrt t$ for a fixed rational $.63<\alpha<\lambda$ | All starts entering a cycle with exactly $\alpha$ odd fraction |

In the third row a cycle's odd fraction is the count of odds per
primitive shortcut period divided by its length. Each finite region
test is exact, using $3^k\ge2^t$ for the irrational boundary.
For **each row separately**, if D is empty the maximum tends to
zero. If D is nonempty with minimum M, then
$$
                       \liminf_N V_N(W)>.018/M.                  \tag{21}
$$
In particular another type of failure cannot by cancellation
invalidate the test. One can additionally require
$h_t\ge\lceil\lambda t\rceil$ in the first row by clamping.
No unconditional upper for either side has been obtained.

## 1. The fixed-input split

On escape the positive trajectory is simple and tends to infinity.
The sum of reciprocal odd departures is finite by the packing
argument in [Peak §2](../winners/Peak.md) or
[Finite §2](../diagonal/Finite.md). Thus multiplication of the
shortcut identities gives
$$
             Q_t(x)-\lambda t
        =\log_3(T^t x/x)-\sum_{i<t:\ T^i x\ {\rm odd}}
                  \log_3(1+1/(3T^i x))\longrightarrow+\infty .
$$
On any cycle the odd fraction is strictly below $\lambda$ by the
positive correction each lap. On a nonstandard cycle it exceeds
.63 by the verified floor and the lower estimate in Binary §3.
On a path entering such a cycle $Q_t$ is its odd fraction times t
up to bounded error. On successes that fraction is $1/2$.
Thus for each fixed x the condition $(t,Q_t(x))\in W$ agrees
eventually with $x\in D$ in all three cases.

## 2. Restricting the heat proof before removing the restriction

For nonempty D use (9) in Binary on **only** launches in D.
This works exactly since $x\in D\iff Tx\in D$ at every x,
including the two branches and the extra periods in b.
The least member M is odd, is above the verified floor, and
all its future states are at least M. The argument of (10)
applies with this M. Every shortcut state of every member of D
is at least M, which is all the parity survival count uses.
The upper bounds for low sources and the extra periods in b
are unchanged. Thus Path gives (21) with the sum over $x\in D$
in place of the regional condition.

For the last substitution use (12) of Binary twice, once on all
starts and once with the additional restriction $x\in D$.
For the latter version use that the joint law in [Progressions][prog]
retains $T^t x$ as well, so restriction to D is projection onto
some of the retained endpoints. The two tails above X have
uniformly small 1-norm in k. Selecting the region or any cutoff
cannot increase this error. Below X the two sums eventually
agree by §1. Hence the error tends to zero uniformly in cutoff
at each date. This proves the result for nonempty D and also
proves vanishing when D is empty.

[prog]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
