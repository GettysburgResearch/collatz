# A periodic Mellin identity on the odd grids

**PROPOSED written theorem, source-qualified.** Here we identify
the individual nonzero Fourier coefficients of
[NOMINAL](NOMINAL.md)'s limiting trit profile by a transform of
the ordinary labels. We first give the density estimates needed
for that transform. This part uses the specific version f of
[PR 229, DENSITY][D], [ASYMMETRY §1](ASYMMETRY.md), and
[JOINT §2](JOINT.md) with their inputs.

All logarithms are natural except $\log_2$. Write
$z=2\pi i n/\ln2$ with n a fixed nonzero integer, so $2^z=1$.
Real powers with complex exponents use the real log of the
positive base. For odd $D\ge1$ put
$X_D=\{a/D:a>0\ {\rm odd}\}$. At a point of such a grid put
$$
 J_z(y)=\frac{f(y)}{z}
       +\int_0^\infty s^{z-1}
           \big(f(y-s)-\mathbf1_{s\le1}f(y)\big)\,ds .             \tag{1}
$$
Use zero at $y\le0$. In particular the first term is part of
the definition. We prove
$$
 \boxed{\displaystyle
 J_z(y)=3^{z-1}\sum_{g\ge1}J_z((2^g y-1)/3).}                     \tag{2}
$$
The auxiliary function
$$
 W_z(y)=\tfrac12\sum_{l\ge0}\max(1,2^l y)^{z-1},\qquad y>0
$$
equals $y^{z-1}$ for $y\ge1$. Let $F$ be a bounded invariant
label on the positive odd integers with $F(Sy)=F(y)$ and
extend it to the positive rationals with power-of-three
denominator by applying the ordinary shortcut until reaching
an odd integer. Set $b=\pi(F)$ as in EXTRA. Then
$$
 \boxed{\displaystyle
 \lim_{d\to\infty}\frac2{3^d}\sum_{x\in X_{3^d}}
           F(x)(W_z(x)-J_z(x))=b(1-1/z).}                         \tag{3}
$$
The terms in this difference are grouped before summing.

## 1. A Dini estimate uniform in the odd denominator

For every A, $m\ge1$, we claim
$$
 \sup_{D\ {\rm odd}}\frac2D\sum_{x\in X_D}
       \sup_{0\le u\le2^{-m}}|f(x-u)-f(x)|\ll_A m^{-A}.           \tag{4}
$$
There is the same integral estimate with $dx$ instead of the
grid sum. Here are the details to handle denominators growing
with m. We may take m large. The inverse-square bound handles
$x>m^{A+3}$, so restrict to the remaining points.

Use the proof of [ASYMMETRY (2)](ASYMMETRY.md) with
$P_i(x)=2^i\Pr(x-2^{-i}<R\le x)$ and chronological offsets
$B_w$ of words of length i and grade q. In the telescoping
formula for $f-P_{\lceil m/2\rceil}$ the terms with
$q>m^{1/8}$ have total absolute value smaller than every
fixed inverse power of m uniformly in the argument by
[DENSITY (3)][D]. For smaller q put $b_0=\lfloor m^{1/3}\rfloor$.
For a given x it suffices to have at every $i\ge m/2$
and all these words
$$
                      |x-2^{-i} B_w|\ge 2^{-m/3}.                \tag{5}
$$
Indeed the negative arguments contribute zero, and the positive
arguments in the telescoping formula at $x-u$ are at least
$2^{i-m/3-1}$. For fixed $i,q$ the half-cells are disjoint
by distinctness of offsets, so the absolute sum is bounded
by a constant times $\Pr(3^qR\ge 2^{i-m/3-1}-1)$.
This is exponentially small in i by the finite half moment.
Finally the $P_{\lceil m/2\rceil}$ term changes by
$O(2^{-m/2})$ using boundedness of f.

If $D\le2^{b_0}$, (5) holds at every grid point. Write
$B_w=\sum_{r=1}^q2^{a_r}3^{q-r}$ with strictly increasing
$0\le a_r<i$. Choose $j\in[i-m/4,i]$ such that none of
these exponents lies in $[j-4q-b_0-4,j)$, possible since
$q(4q+b_0+4)=o(m)$. The part below j is at most
$2^{j-b_0-1}$. The remaining part is divisible by $2^j$ and
cannot equal $2^i x$. In fact if nonempty its binary valuation
is its least exponent, less than i. Hence its distance from
$2^i x$ is at least $2^j/D$. Subtracting the small part gives
(5).

For $D>2^{b_0}$ discard the grid points within $2^{-m/3}$
of any of those offset values. Their first
$l=\lfloor b_0/3\rfloor$ fractional binary digits, using
terminating expansions for the offsets, have a simple cover.
Each $B_w$ has at most $q^2$ ones by the digit bound of
[DENSITY §1][D]. Thus each unit interval needs at most
$\sum_{r\le m^{1/4}}\binom lr=2^{o(l)}$ intervals of length
$2^{-l}$ enlarged on both sides by $2^{-m/3}$. Each such
interval has normalized grid mass $O(2^{-l}+D^{-1})$.
Counting the polynomially many relevant unit intervals
gives a negligible discarded mass. This proof works also
for Lebesgue measure. It proves (4) and its integral version.

## 2. The transform and the summable difference

Absolute convergence in (1) follows from (4) by dyadic
subdivision near zero, on each fixed grid and Lebesgue
almost everywhere. Equivalently, (1) is the limit as
$\epsilon\downarrow0$ of
$$
        \int_\epsilon^\infty s^{z-1} f(y-s)\,ds
                            +\epsilon^z f(y)/z .
$$
Use the gap equation $f(y)=\tfrac13\sum_{g\ge1}f((2^g y-1)/3)$
and substitute $s'=2^g s/3$ in each term. The powers
$2^{-gz}=1$ give (2) once passage to the limit is justified.

We record a bound that also verifies this passage. For
$x\ge4$ the part $s\ge1$ of (1) equals
$$
                        x^{z-1}+O_z(x^{-2}\ln x).
$$
Indeed put $v=x-s$, compare to $x^{z-1}$ through $v\le x/2$
by the mean value bound using
$\int_0^{x/2}v f(v)\,dv\ll\ln x$, and use the quadratic tail
on the remainder, including the tail of the mass being
approximated. The absolute bound $O_z(1/x)$ for this part
also holds with an arbitrary larger lower cutoff. For $s<1$,
(4) bounds the sum of the absolute errors over the whole
grid, uniformly after grid normalization. For fixed y in
(2), the positive points $(2^g y-1)/3$ form a distinct
subset of $X_{3D}$ and grow geometrically. For a cutoff
above one the additional term is bounded by $f(x)/|z|$.
These bounds give summable domination even when the cutoffs
in the new variables differ. This completes the proof of
(2).

On $x\in X_D$ the residual $W_z-J_z$ can be approximated in
normalized sum norm, uniformly in D tending to infinity, by
a fixed compactly supported step function, with the same
approximation in real integral norm. Indeed discard the
part of the integral in (1) below $2^{-m}$ by (4), with
uniformly small cost. For fixed m the residual tail above
a large x is $O_{z,m}(x^{-2}\ln x)$ by the preceding bounds.
Near zero $W_z(x)\ll1+|\ln x|$, and the truncated $J_z$
is bounded there for fixed m, giving uniformly small cost.
On the remaining compact interval the truncated expression
is Riemann integrable by continuity of f except possibly
on a countable set and the positive integral cutoff.
Use upper and lower step approximations on real and imaginary
parts, followed by ordinary grid sums.

The integral of this residual equals $1-1/z$. In fact, for
$M>1$,
$$
 \int_0^M W_z(x)\,dx=1+(M^z-1)/z,\qquad
 \int_0^M J_z(x)\,dx=\frac1z\int_0^M f(v)(M-v)^z\,dv .
$$
The first identity follows termwise from $2^z=1$. For
the second use the cutoff formula, integrate in x first and
let the cutoff go to zero by (4). The last integral without
$1/z$ equals $M^z+o(1)$ by dominated convergence after
division by $M^z$. Finally the fixed step function comparison
[JOINT (5)](JOINT.md), extended by linearity, gives the limit
in (3). Indeed taking d odd steps carries the mark exactly
to F on the ordinary odd integers by invariance.

[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
