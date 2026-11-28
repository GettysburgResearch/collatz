# Conserved predecessor flow and the two ends of an escaping component

Assume that $C$ is an ordinary escaping component. Use its homogeneous
height $H_C$ and odd-step grading $b$ from [rankwise minima](RANKWISE_MINIMA.md).
Write $C_b$ for its *odd* vertices of grade $b$, including odd multiples
of three. Write $d(x)$ for the relative odd natural density of the first-hit
predecessor set of an odd root. Set $d(x)=0$ at a multiple of three, whose
odd predecessor set consists just of itself. Write $h(x)$ for the canonical
ternary profile, to distinguish it from $H_C(x)$.

We use the following written inputs at nonperiodic odd roots. The ordinary
predecessor densities obey $d(y)=\sum_{U(x)=y}d(x)$. There is a floor
$d(x)\ge c/x$ at every unit. The canonical profile is comparable to
$x d(x)$ at units and vanishes on multiples of three. For
\[
 (L f)(y)=\sum_{U(x)=y}\frac3{2^{e(x)}}f(x),\qquad \rho_k=L^k1,
\]
one has $Lh=h$, $\rho_k\le C h$ for $k\ge1$, and the Cesàro means of
$\rho_k$ tend to $h$ pointwise. These are precise external dependencies,
not independent formal verifications. [Weaver, Theorem 6 and Corollary 7](https://rstation.ai/problems/collatz/papers/12)

## Two conserved finite measures on each rank

For every $b$ the following two numbers do not depend on $b$:
\[
    D=\sum_{x\in C_b} d(x),\qquad
    J=\sum_{x\in C_b}\frac{h(x)}{H_C(x)}.
\]
They are positive and finite. At one rank, distinct odd roots have disjoint
predecessor cones, since each forward odd step raises the rank by one.
Thus $D\le1$. At least one unit occurs at each rank, and $J\ll D$ since
$H_C(x)\ge x$. Summing the respective countable parent recursions proves
invariance, with $H_C(Ux)=3\,2^{-e(x)}H_C(x)$ in the second recursion.

Fix any forward odd ray $y_b$, with the index shifted to its grade.
Both normalized rank measures converge in total variation to the moving
point mass $\delta_{y_b}$ as $b\to+\infty$. For a fixed initial rank $c$,
each of its unit roots coalesces with the given ray at a finite later
rank. The subsets which have joined the ray by $b$ increase to the entire
rank. Countable monotone convergence and the exact parent flow give
$d(y_b)\to D$ and $h(y_b)/H_C(y_b)\to J$. In particular
$h(y_b)/y_b\to J$, since $H_C(y_b)/y_b\to1$ on the escape tail.

In the opposite direction every single density atom tends uniformly to
zero. The minimum of the ordinary states of ranks $\le b$ goes to infinity
as $b\to-\infty$, by finiteness of each bounded interval of integers.
All predecessors of a grade-$b$ root have grades $\le b$. The upper
predecessor bound for a cone having no member up to $M$ now gives, for
each fixed $A>0$,
\[
 \sup_{x\in C_b} d(x) \ll_A (\log M)^{-A}
\]
whenever $M$ is below that rank-tail minimum. [Weaver, Theorem 11](https://rstation.ai/problems/collatz/papers/12)

## The observable with different one-sided means

Put
\[
       m_b = \sum_{x\in C_b} 1/H_C(x).
\]
It is uniformly bounded. For units use $H_C(x)\ge x$ and the predecessor
floor. Each nonunit $x$ injects into a unit $4x+1$ of the same rank and of
height $4H_C(x)$. On the positive end the unit reciprocal-height mass
tends to zero by concentration of $d$ away from $y_b$ and
$H_C(y_b)\to\infty$. The injection gives the same conclusion for the
nonunits. The argument also gives $\sum_{x\in C_b}1/x\to0$ on that end.

For every $b$ and $k\ge1$ there is an exact ordinary identity
\[
 m_{b-k}=\sum_{y\in C_b}\frac{\rho_k(y)}{H_C(y)}.
\]
Every odd source at rank $b-k$ has precisely one rank-$b$ destination.
Its inverse weight divided by that destination's height is the reciprocal
of its own height. This accounts for nonunit *initial* sources as well.
Dominated convergence for the Cesàro averages, using $\rho_k\ll h$ and
the finite conserved $J$, gives
\[
 \lim_{B\to\infty}\frac1B\sum_{k=1}^B m_{b-k}=J>0,\qquad
                         \lim_{b\to+\infty}m_b=0.
\]
Thus the rank observable is bounded and has different one-sided
Cesàro means. In particular it is not a matrix coefficient of a unitary
operator with two Hilbert-space vectors. Such coefficients have identical
one-sided Cesàro limits by the mean ergodic theorem applied to the
operator and its adjoint. A realization as a shift on an *infinite*
rank space with a bounded, non-square-integrable observable does not
supply that exclusion.

The positive-tail reciprocal-mass collapse was independently obtained in
the arithmetic lane through Green integration. The additional claims
here are concentration at the specified ray for the two actual conserved
laws and the exact value of the negative Cesàro mean. No argument
establishes two-sided equality of the means for the actual rank observable.
