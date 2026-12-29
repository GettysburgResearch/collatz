# Almost quadratic pointwise lower bounds for the real shadow

**Explore · PROPOSED, written proof with an integer certificate.**
For the real affine law $\mu=\operatorname{Law}(Y)$ of
[Shadow](Shadow.md), with $\nu(n)=\mu([n-1,n))$, we have
$$
   \mu((x-h,x+h))\gg h^{1.02}(1+x)^{-2.02}
          \qquad (x\ge0,\ 0<h\le1),\qquad
                           \nu(n)\gg n^{-2.02}.                   \tag{1}
$$
Thus even in the **single** central progression of Shadow §1,
a failure of the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ at $n$
forces a gap $\gg n^{-2.02}$ above $1/2$ in its scalar
odd-frequency test. No ordinary failure or convergence is
assumed in (1). This improves the elementary bound in Shadow §4.
The endpoint exponent two would require further work.

## 1. A compactly supported subsolution

Put $s=1+1/50$. There is a function $g:\mathbb R\to[0,1]$
supported in $[0,192]$, with $g\ge1/2$ on $[0,1)$, such that
$$
       g(x)\le 2^{s-1}g(2x)+\frac{(2/3)^{s-1}}3 g((2x-1)/3)
                             \qquad (x\in\mathbb R).              \tag{2}
$$
The finite proof is in [lower.cpp](lower.cpp). Compile and
run from this directory:

```sh
c++ -std=c++17 -O3 lower.cpp -o /tmp/collatz-lower
/tmp/collatz-lower
```

More precisely $g$ is constant on $[i/L,(i+1)/L)$ with
$L=1024$, represented by an integer $g_i$ in units of
$10^{-11}$. Set it to zero outside $0\le i<192 L$. On the
half-cell $[j/(2L),(j+1)/(2L))$ the indices in (2) are
$\lfloor j/2\rfloor,j,\lfloor(j-L)/3\rfloor$ respectively.
The code constructs a candidate by decreasing entries starting
from a constant table. It then tests all 393,216 relevant
half-cells with the two coefficients **rounded down** and
tests positivity on the indicated compact range. The minimum
integer entry there is 74,774,259,012.

The coefficient bounds follow by raising positive numbers
to the fiftieth power with upward rounding in units of
$10^{-9}$ at each multiplication. Compile-time assertions
check the upper bounds against two and two thirds, the latter
for three times the second coefficient. The only products in
the table construction and its final checks are fixed
coefficients times nonnegative entries at most $10^{11}$.
Their sums fit in signed 64-bit integers by the last static
assertion. No convergence rate for constructing the table
is used to accept it.

## 2. From subsolution to mass

Under independent fair choices apply the inverse affine maps
$x\mapsto2x$ and $x\mapsto(2x-1)/3$ to the whole open
interval. Write $x_i,h_i$ for the resulting centers and radii.
The fixed-point identity of $\mu$ shows its mass is a bounded
martingale. By (2), $h_i^s g(x_i)$ is a submartingale.
Stop at the first radius at least one. This happens almost
surely because the log derivative has positive mean
$1-(\log_2 3)/2$. At and before this stop, radii are at
most two. Both stopped processes are bounded, so the
corresponding expectation relations hold at the stop.

At that time the interval mass dominates a positive constant
times $h_i^s g(x_i)$, by compact support of $g$ and full
support of $\mu$ on $[0,\infty)$ from Shadow §4. Thus
$\mu((x-h,x+h))\gg h^s g(x)$ for $0<h\le1$, proving the
desired lower bound on $[0,1)$.

For $x\ge1$ use the tilted stopping argument of Shadow §4.
Under odd probability $3/4$ the derivative product $A$
tends to zero, so the center falls below one almost surely.
Its first such position is in $[1/3,1)$ and $A\ge1/(3x)$.
The ratio of the fair probability to this tilted probability
of each stopped word is $A$. Summing over these words,
their fair mass is at least $1/(3x)$, and on each the
available radius is at least $h/(3x)$. The compact bound
now proves (1), taking $x=n-1/2$, $h=1/2$ for point masses.

At $s=1$, integrating (2) would force equality almost
everywhere. A nonzero integrable subsolution would then
already give an invariant density after normalization.
Increasing the mesh resolution in this finite test alone
does not justify passing to that endpoint.
