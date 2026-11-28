# Exact inverse-gain rays and the all-odd local model

For a positive integer $y$ let $G(y)$ be the maximum of $3^b/2^s$ over all positive sources reaching $y$ after $s$ shortcut steps with $b$ odd inputs. Include the length-zero path. This is the established inverse-gain statistic. Any candidate of gain at least one has source at most $y$, by positivity of the forward affine correction. A nonperiodic target can be visited at most once from each such source. At a periodic target every extra lap has gain strictly below one. Hence the maximum is attained at every positive target. [Weaver, *Finding remote Collatz visitors before first descent*](https://rstation.ai/problems/collatz/papers/219/v1).

Take a source $u$ in the minimum homogeneous class of a hypothetical escaping component as in [the dyadic-extrema argument](BALANCED_CLASS_EXTREMA.md). At every forward date,

$$ G(T^t u)=3^{q_t(u)}/2^t. $$

The original prefix supplies this gain. A larger contributor, reached backward from the same endpoint, would supply a mixed walk from $u$ of multiplier below one. In fact a positive ordinary source with the displayed identity at **every** date must escape, since a repeated positive cycle multiplies the right side by a factor strictly below one while repeating the argument of $G$. Thus the existence of an infinite ordinary ray attaining the complete inverse maximum at every date is equivalent to the existence of an escaping component, without any assumption on positive cycles.

The full mixed-walk obstruction can be expressed in $\mathbb Z_2\times\mathbb Z_3$. A forward step selects the branch from the first coordinate and applies the same affine update to both. In reverse there is always the even parent $E(z)=2z$, and there is an odd parent $O(z)=(2z-1)/3$ when the ternary coordinate is $2\bmod 3$. Branch multipliers are $2$ and $2/3$ in reverse. Any finite undirected walk reduces to a forward prefix and a backward path after cancelling consecutive retracings. A backward step followed by a forward step always retraces, since forward evolution is deterministic.

## A complete all-clock local obstruction

The pair $(-1,0)$, with first coordinate binary and second ternary, has no finite mixed walk of multiplier below one. The same holds for $(-1,1)$. These are statements about distinct local coordinates. Neither pair is an ordinary positive integer.

Write the starting ternary coordinate as the ordinary integer $c=0$ or $1$. After $t$ native steps the binary coordinate is still $-1$ and all $t$ steps have been odd. Its ternary coordinate is the dyadic rational

$$ y_t=(3/2)^t(c+1)-1. $$

A backward path of $s\le t$ steps has total mixed multiplier at least $(3/2)^{t-s}\ge1$. For a longer path consider its first $t$ reverse steps. The resulting coordinate $v$ is an integer. Indeed it is a rational with possible denominator involving only 2 and 3, every reverse step clears one binary denominator digit, and ternary integrality clears the powers of 3. If $d$ of these reverse steps are even then their combined mixed multiplier is exactly $3^d$. Also

$$ 3^d(c+1)-2^d\ \le v\ \le 3^d(c+1)-1. $$

For the upper bound use $O(z)+1=(2/3)(z+1)$ and $E(z)+1=2(z+1)-1$. To minimize the endpoint at fixed counts, place all odd reverses first, then all even reverses. Interchanging an odd followed by an even with the opposite order increases the output by $1/3$ before subsequent positive multipliers. The resulting minimum gives the left bound. In particular $v\ge0$, and the remaining legal reverse path stays on the nonnegative integers.

If its total mixed multiplier were below one, its final integer $m$ would satisfy $m<c+1$. This follows by bounding each reverse step above by its homogeneous part and using $v<3^d(c+1)$. For $c=0$ this forces $m=0$. Its only forward orbit is zero, so $v=0$ and $d=0$. The matched prefix and all remaining even reverse steps then have multiplier at least one. For $c=1$, we have $v\ge1$, so $m=1$. The only possible forward values are 1 and 2. Every $d\ge1$ would give $v\ge4$, hence $d=0$ and $v=1$. Each reverse path from 1 back to 1 consists of full laps with multiplier $4/3$. This too excludes a multiplier below one.

Consequently for every $r,k\ge1$, an ordinary $n$ such that

$$ n\equiv-1\pmod{2^r},\qquad n\equiv c\pmod{3^k},\qquad c\in\{0,1\}, $$

has no negative-log-multiplier mixed walk with original forward length $t\le r$ and reverse odd count at most $t+k$. Its first $t$ steps are all odd and the difference of the ternary endpoint from $y_t$ is $3^t(n-c)/2^t$, divisible by $3^{t+k}$ in $\mathbb Z_3$. Reverse legality through the stated odd count and the path multipliers agree at the two roots. This works at every reverse clock meeting the grade bound. Finite independent binary/ternary covers by negative-gain walks cannot cover the entire compact product. The ordinary-integer coupling or an increasing-depth argument is essential.

For comparison, the previously published inverse-minimum results protect fixed odd-depth budgets for words of exponents one or two and give deep ternary exclusions. Here the all-odd mixed-place model rules out negative homogeneous multiplier across *all* forward and reverse dates at two specified nonordinary pairs. [Weaver, *Inverse minima and escape to smaller Collatz sources*](https://rstation.ai/problems/collatz/papers/1).

## A positive-source switch at the first even block

Suppose a positive odd $n>1$ starts with exactly $r\ge1$ consecutive shortcut odd steps followed by **at least two** even steps. Then $m=(n-1)/2$ has a common future with $n$ at which the mixed multiplier from $n$ to $m$ is exactly $1/2$. In particular this $n$ cannot initiate an all-date maximizing ray.

Write $n=2^r b-1$ and $x=(3^{r-1}b-1)/2$. The condition $3^r b-1\equiv0\bmod4$ makes $x$ odd. After $r$ steps, $m=2^{r-1}b-1$ reaches $x$ with $r-1$ odd inputs (including the case $r=1$). The original reaches $3x+1$ after $r+1$ steps with $r$ odd inputs. One further step on each path reaches $(3x+1)/2$. The original used $r+2$ steps and the smaller source $r+1$, both with $r$ odd inputs. This switch operates at a physical source, while the compact obstructions explain why a fixed independent local cover cannot supply such a switch universally.

An infinite calibrated ray would therefore start with two or more odd steps and exactly one even step in its first halving block. This restriction alone does not settle later returns.
