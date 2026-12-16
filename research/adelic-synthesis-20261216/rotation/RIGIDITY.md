# Rigidity of the actual height table, with arbitrary missing entries

**Proposed written theorem, conditional on [Joint rotation](ROTATE.md)
and therefore [PR 236, Endpoint][E] with its dependencies.** We
bound the agreement of **any fixed-rank real matrix** with the
integer heights at many lags of one individual trajectory. The test
allows a fixed positive density of entries chosen after the fit.
No divisibility of the approximating matrix is assumed.

## 1. Statement

Use (1) of [Slopes](SLOPES.md). In particular the N ordinary odd
states are distinct, $N\ge X^a$ for fixed $a>0$, $X\to\infty$,
and $N^{-1}\sum_{t<N}1/x_t\le1/X$. A primitive odd cycle may be
read for one lap. Choose any set H of distinct lags in
$\{0,\ldots,N-1\}$. Form the table
$$
                 A_{h,t}=x_{t+h},\quad h\in H,\quad 0\le t<N.
$$
Use cyclic indexing on a cycle. On a segment cells with $t+h\ge N$
are missing. Call a cell selected if it exists and $x_{t+h}\le CX$
for fixed C. For any fixed $B\ge0$ and integer $r\ge0$,
$$
 \boxed{\quad
  \sup_{\operatorname{rank}_{\mathbb R} L\le r}
  \frac{\#\{(h,t)\text{ selected}: |A_{h,t}-L_{h,t}|\le B\}}
       {|H|N}\longrightarrow 0
       \quad (X\to\infty,\ |H|\to\infty).
       \quad}                                                     \tag{1}
$$
One may additionally erase any entries, keeping the same denominator.
There is no common upper bound on the unselected entries.

This applies for instance to $X$ the harmonic mean of a primitive
odd cycle. There the polynomial relation between X and N follows
from the usual finite irrationality measure of $\log_2 3$ applied
to the product of the recurrences, as explained in [Endpoint][E].
For a bounded-spread family and the full cyclic table, changing
any fixed proportion strictly below one of its entries arbitrarily,
then perturbing all other entries by any fixed bounded amounts, still
leaves rank tending to infinity. More generally a rank-r cyclic fit
on the full table with positive density of hits anywhere is impossible
when the empirical $x_t/X$ are tight. The assertion is about absolute
error at the integer scale. It gives no growth rate in (1).

## 2. Bounded-coefficient prediction from a fixed number of lags

We first show that for fixed $d\ge1$, fixed $D>0$, fixed $\delta>0$
and arbitrary source lags $h_1,\ldots,h_d$, there are at most
$O_{a,B,C,d,D,\delta}(1)$ distinct target lags h admitting
$$
 \left|x_{t+h}-\sum_{j=1}^d c_{h,j}x_{t+h_j}\right|\le B,
              \qquad |c_{h,j}|\le D,                              \tag{2}
$$
at $\delta N$ dates t or more with all $d+1$ cells selected.
No independence is assumed between the source lags. No lower bound
on a coefficient is needed.

Suppose otherwise along a sequence. Ignore dates where any of these
$d+1$ cells is below $cX$ for sufficiently small fixed $c>0$.
At most $(d+1)cN$ per h are lost by the harmonic bound. For
each h, pigeonhole the source grades
$g_j=\lfloor\log_2(x_{t+h_j}/X)\rfloor$ on the retained hits.
After taking a subfamily growing to infinity, there is a **common**
grade vector with a fixed hit proportion $\rho>0$ for each h.
The corresponding predictors on all t are
$$
          P_h(t)=\sum_j v_{h,j}Y_{j,t},\quad v_{h,j}=2^{g_j}c_{h,j},
 \qquad Y_{j,t}=X2^{\{\log_2(x_{t+h_j}/X)\}}.
$$
To define $Y$ at missing segment dates, extend each source track
by cyclic indexing just for these functions. The wrap of each
source need not obey the recurrence. Instead restrict **all**
averages in the argument to the common source prefix
$0\le t<N-\max_j h_j$ on a segment. This prefix has at least
$\rho N$ dates, satisfies the harmonic bounds with a fixed
implied constant, and meets the length condition with exponent
$a/2$ for X large. Thus no wrap is actually used for a segment.
On a cycle average over all N columns. Write $\mathbb E$ for
the resulting uniform mean.

Fix a large k, $M=2^k$. By (5) of [Slopes](SLOPES.md), except
on fewer than $\rho N/4$ dates for each h, the selected target
has its residue in a common set $R_k$ of size
$\le 2^{H_2(\beta)k}$, with $H_2(\beta)<1$. On surviving hits,
$P_h(t)/M$ modulo one lies within $B/M$ of $R_k/M$. Choose k large
enough for a fixed nonnegative trigonometric polynomial f majorizing
the indicator of these arcs, with mean below $\rho/8$. To construct f
take the continuous majorant in Slopes §2, approximate uniformly and
add the approximation error. Use $e(z)=\exp(2\pi iz)$,
$f(z)=\sum_{|l|\le L}f_le(lz)$.

Fix any sufficiently large **constant** J for now. From the
unbounded list choose J distinct target lags with
$\max_{h,h'}\|v_h-v_{h'}\|\to0$ as X increases along the sequence.
This follows by partitioning the fixed coefficient box into cubes
of side tending sufficiently slowly to zero. We keep the indices
$h=1,\ldots,J$ as labels for these targets.

## 3. Excluding repeated predictions without losing many hits

Let R be a large constant to be fixed independently of J.
Choose a smooth even function $\phi$ decreasing weakly for positive
argument, one on $[-2R,2R]$, zero outside $[-4R,4R]$, with values
in $[0,1]$. Use another such function $\psi$ with the intervals
$[-m,m]$ and $[-2m,2m]$. Set
$$
       n_h(t)=\sum_{k=1}^J \phi(P_h(t)-P_k(t)),\qquad
       g_h(t)=\psi(n_h(t)).
$$
Here k in the sum labels targets, unrelated to the digit depth.
Take $m\ge1$ sufficiently large in terms of $R,B,\rho$ only.
Every hit of (2) on which $g_h<1$ has more than m nearby predictors
$P_k(t)$ at distance $\le4R$. A fixed k can be near at most
$1+\lfloor 8R+2B\rfloor$ such hits. Their actual terminal integers
are distinct at fixed t and lie in the interval of radius $4R+B$
around $P_k(t)$. Counting pairs, the number of lost hits at any date
is therefore at most $J(1+\lfloor8R+2B\rfloor)/m\le\rho J/8$.
Consequently
$$
         \sum_h\mathbb E\,[g_h f(P_h/M)]\ge 5\rho J/8 .
$$
The constant mode contributes at most $\rho J/8$. For some
$1\le |l|\le L$ this forces
$$
            \left|\mathbb E\sum_h g_h e(lP_h/M)\right|\ge p J      \tag{3}
$$
with $p>0$ independent of $R,m,J$. In particular this test did
not condition angular cancellation on a residue or grade mask.

## 4. Rotating the second moment

By Cauchy–Schwarz the square of the left side of (3) is bounded by
$$
           \sum_{h,k}\mathbb E\,g_hg_k e(l(P_h-P_k)/M).            \tag{4}
$$
We may rotate the underlying vector of source angles by a common
$\theta$, averaging over $0\le\theta<1$, at an additive cost $o(1)$
for fixed $J,R,m$. Here are details. Each summand is a bounded
continuous function of the finitely many differences
$P_h-P_s,P_k-P_s$ through the cutoffs and the indicated exponential.
Approximate $\psi$ uniformly on $[0,J]$ by a polynomial. Expand the
products and use Fourier inversion on each smooth compactly supported
$\phi$, whose Fourier transform is integrable. For every fixed list of
Fourier variables the phase is a linear combination of differences.
The coefficients on the original $Y_{j,t}$ therefore tend to zero.
For a nonzero coefficient vector, take the reciprocal of its maximum
norm as the **growing modulus** in (1) of [Joint rotation](ROTATE.md)
with bounded rescaled coefficients. With zero coefficients the identity
is exact. Dominated convergence and then arbitrary approximation
accuracy prove the rotation assertion. There is no uniformity in J
required at this step.

For fixed source angles at a date t, partition $[0,1)$ by the at most
d folding cuts. Within each piece every rotated $P_h$ is $2^\theta$
times a constant. All absolute differences therefore increase weakly,
so all $g_h$ increase weakly on this piece. On the part where
$|P_h-P_k|\ge R$, integration of the rotated summand costs
$O(M/R)$ in modulus, uniformly in J and m. Indeed the phase derivative
in $\theta$ has monotone magnitude at least $(\log2)R/M$,
and the multiplier is monotone in $[0,1]$. This is the elementary
first derivative test with partial summation.

On the part where $|P_h-P_k|<R$, count pairs before integrating.
For each fixed $t,\theta,h$ with rotated $g_h>0$ there are fewer
than $2m$ such k by the definition of $n_h$. Their total contribution
in absolute value after integration is at most $2mJ$. It follows that
$$
                p^2J^2\le 2mJ+O_d(MJ^2/R)+o(1).
$$
First fix R so the implicit second term is below $p^2J^2/3$,
then fix m as in §3, and then J sufficiently large. Sending X to
infinity gives a contradiction, proving §2.

## 5. Removing the choice of predictors

Suppose a matrix L of rank at most r agrees on a $\delta$ fraction
in (1). We can assume $r\ge1$ by increasing r. Choose $r+1$
distinct rows uniformly without replacement. For each column count
the fraction of rows with selected agreement there. Convexity of
$x^{r+1}$ and sampling with replacement give expected joint agreement
at least $\delta^{r+1}N$. Switching to distinct rows changes this by
$O_r(N/|H|)$. For large $|H|$, a fixed positive proportion of the
tuples thus have joint agreement on at least $\delta^{r+1}N/4$ columns.

In each such tuple take a nonzero real dependence of the rows of L.
Solve for one with coefficient of largest absolute value, so the
other r coefficients have absolute value at most one. At the jointly
good columns the corresponding target row of A is predicted by those
r rows of A to accuracy $(r+1)B$. Each choice of r source rows has
only a bounded number of possible target rows by §2. This gives
$O(|H|^r)$ such tuples, contradicting a positive proportion. This
proves (1).

**Scope.** This is a fixed-rank obstruction with real, absolute
rounding errors. No fit of this type is forced by escape or by the
cycle equation. The number of allowable lags at each fixed dimension
can depend very strongly on that dimension and the error. This
does not establish any claimed superlinear rigidity or descent.

[E]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/ENDPOINT.md
