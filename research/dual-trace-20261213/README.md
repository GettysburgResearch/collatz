# An ordinary cutoff determinant with three distinct contributions

**Proposed research. The Collatz conjecture is open.** For
$T(2u)=u,\ T(2u+1)=3u+2$, truncate the positive integers at N.
For each reached exit value $y>N$ redirect the last edge into y to
the **smallest** launch in $[1,N]$ whose first exit is y.
The graph now consists of cycles with attached finite trees.
Keep the original departure weights $w_x=3x/(3x+1)$ at odd x,
$w_x=1$ otherwise. On a resulting cycle of length t let q be the
product of these weights. Define
$$
 B_N(z)=\prod_{\text{cycles after redirection}}
                   \frac{q-z^t}{1-qz^t},\qquad |z|<1 .
$$

We seek to evaluate this using two descriptions of the same finite
graph. The first distinguishes genuine cycles and simple escaping
paths. The second computes the contribution from short paths near
N by a limiting integral on residue classes. This extends the
grouped product for genuine cycles by retaining the edges through
the boundary. See [source pins and recovery](../../reports/dual-trace-20261213/INTAKE.md).

## A uniform estimate needed for comparison

Use also the version with only the smallest launch among paths of
at most L steps to each exit, ignoring exits that have none.
Within either selection, the paths to distinct exits are disjoint,
and the original map is injective on their union with the genuine
cycles. The last vertices map to distinct exterior integers. No
two vertices within one path can have the same successor, since
the path exits without repetition.

Put $\rho=\max(3^{3/5}/2,3/2^{8/5},3/4)<1$. In any octave
$X\le x<2X$, X a power of two, the number of selected states that
have at least h steps remaining up to and including the exit step
(count infinity for cycles), for $0\le h\le\log_2 X$, is at most
$4X\rho^h$. Indeed their h-step images are distinct. With at most
$3h/5$ odd steps each image is bounded by
$2X3^{3h/5}/2^h+(3/2)^h$, by summing the affine corrections.
For the other inputs sum $2^{\#\text{ odd}}$ over the whole octave.
Every length-h parity word occurs $X/2^h$ times by the unique
source residue modulo $2^h$, so the sum is $X(3/2)^h$.
The threshold $2^{3h/5}$ gives the other term.

In particular, writing $a_x=-\log w_x\le1/(3x)$, we get the
following estimate with an absolute implied constant, uniformly
in N and in the choice of selection above. For $R\ge1$ and integral
$H\ge1$,
$$
 \sum_{x\ge R,\ \text{remaining steps}\ge H} a_x
 \ll \rho^{\lfloor\log_2 R\rfloor}+(H+1)\rho^H .                 \tag{1}
$$
To prove this set $m=\lfloor\log_2 N\rfloor$. At octave $2^j$
all exits take at least $m-j$ steps because $T(x)\le 2x$.
Use $h=\min(j,\max(H,m-j))$ and sum the two bounds
$\rho^j+\rho^{\max(H,m-j)}$. This also gives a uniform bound
on the entire loss. Thresholding at $H=1$ alone would leave a
nonvanishing boundary term even in the absence of escaping orbits.

The target is an independent bound on the determinant after the
short-exit contribution is removed. The estimate above alone does
not give that bound.
