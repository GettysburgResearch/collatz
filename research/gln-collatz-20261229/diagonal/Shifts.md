# A trap in comparing sampled ternary densities

**Explore. Exact negative result.** Let $h_n$ be the periodic trit
density in [Ternary](../independent/Ternary.md). Consider the real sum
$$
 D_n(a,b)=\sum_{x>0,\ x\ {\rm odd}}\frac{h_n(ax+b)}{x(3x+1)},
 \qquad a\in\mathbb Z_3^\times,\quad b\in\mathbb Z_3 .
$$
Only the trit argument changes. This is **not** the real cutoff and
rational grid in [PR 233](https://github.com/GettysburgResearch/collatz/pull/233).
One possible route to the escape question was to control the sign
of $D_n(1,0)-\nu$, $\nu=\log 2-\tfrac12\log3$, by local extremality.
The unshifted value does not even minimize over the shifts or the
dilations preserving the bottom four trits. In fact
$$
\begin{aligned}
 0.21412 &<D_8(1,0)<0.21416,\\
 0.12299 &<D_8(1,5265)<0.12303,\\
 0.12500 &<D_8(5266,0)<0.12504 .
\end{aligned}
$$
Here $5265=65\cdot3^4$. In particular both perturbed values
are strictly below $\nu$. The first two alternating bounds for
$\log(1+1/3)$ and its trivial upper bound give
$5/36\le\nu\le1/6$.

[shifts.py](shifts.py) verifies these intervals with integer operations.
At depth $n$ put $m=3^n$ and $q=2m/3$. The nonzero support lies
on the units. Multiplication by two cycles through the units in $q$
steps, by $v_3(4^j-1)=1+v_3(j)$ for $j>0$ (binomial expansion).
For $2w(y)-w(2y)=(2^q-1)u(y)$, solve
$w(1)=\sum_{j=0}^{q-1}2^{q-1-j}u(2^j)$ then propagate around the cycle.
Use $u$ equal to three times the old numerator at $(2y-1)/3$ for
$y=2\bmod3$, zero otherwise. Multiply the denominator by $2^q-1$.
These integer tables need no precision assumption.

In each interval $[2km,2(k+1)m)$ the odd summands use every
numerator once, with density sum $m$. For $k\ge1$ their contribution
is at most $1/(12k^2m)$, hence the whole remaining tail is less than
$1/(6m)$. The script rounds each of the first $m$ summands down at
resolution $10^{-9}$ and allows the entire rounding and tail error.
Output endpoints are in billionths. No limiting assertion about
the unperturbed value follows from these failures.
