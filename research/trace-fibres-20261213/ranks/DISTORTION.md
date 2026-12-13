# Exact exponential rank cost when addresses multiply

**PROPOSED, source-qualified.** Use the finite matrix $M_n$ and the
normalization of [RANK](RANK.md), and the unit-group conditional
limit of [FORK (2)](../flow/FORK.md). The finite algebra below is
unconditional. We give also a binary version with rank taken in
characteristic two. No assertion is made that imposing convolution
structure preserves the optimal approximate rank in the unrestricted
problem.

## 1. Distortion curve

Fix any sequence of positive integer rank budgets $R_n$ with
$n^{-1}\log_3 R_n\to\theta\in(0,1)$. Fix $b_n\ge0$ integral, with
limit $b\in\{0,1,\ldots,\infty\}$, and arbitrary $q_n\ge1$ integral.
Minimize
$$
             \frac1{N^2}\|M_n-Z-G\|_F^2
$$
over $Z(u,v)=z(uv)$ of rational rank at most $R_n$, with
$z$ taking values in $2^{-b_n}\mathbb Z$, and arbitrary errors
$G(u,v)\in2^{q_n}\mathbb Z$. Here $N=2\cdot3^{n-1}$.
Let $P_\theta$ be the random variable of FORK (2) at zero,
using the failure indicator on terminal labels. Equivalently color the
distinct outputs of the duration-$2\theta$ coalescing Brownian map
independently with Bernoulli(p) labels, where p is the mass of
eternal failure under $\pi_*$. Integrate the resulting step function
on the input line against the centered Gaussian of variance
$2(1-\theta)$. Then the optimum converges to
$$
 \boxed{\displaystyle
     J_b(\theta)=\mathbb E\,g_b(P_\theta),\qquad
     g_b(x)=x(1-x)+\operatorname{dist}(x,2^{-b}\mathbb Z)^2 .}   \tag{1}
$$
For $b=\infty$ take the distance term to be zero. In particular
$$
       J_\infty(\theta)=p(1-p)(1-2\arcsin\sqrt{\theta}/\pi),
   \qquad J_0(\theta)=\mathbb E\min(P_\theta,1-P_\theta).
$$
The same $J_0$ holds for the least fraction of wrong entries of
a binary convolution matrix of **binary rank** at most $R_n$.

There is a version for any fixed Boolean mark of the odd landing,
with its own p. A changing mark converging pointwise on the
positive odd integers suffices, by total variation convergence
of the landing laws. This is why the finite test with the extra n
iterates works for the eternal-failure mark.

## 2. Rigidity of the exact algebraic level

Identify $G_n$ with a cyclic group of order N by using 2 as
generator. A function on $G_n$ factors through $G_k$ precisely
when its sequence has period $D_k=2\cdot3^{k-1}$, $1\le k\le n$.
A convolution matrix from such a function has at most $D_k$
different rows. Conversely if its smallest such k is $k\ge2$,
its rank over the rationals (for rational entries), or over
$\mathbb F_2$ (for binary entries), is at least
$$
                   \varphi(3^{k-1})=2\cdot3^{k-2}.                \tag{2}
$$
It suffices to work at depth k, since the larger matrix repeats
rows and columns. In characteristic zero some Fourier coefficient
of order $3^{k-1}$ or $2\cdot3^{k-1}$ is nonzero, or else the
sequence has period $D_{k-1}$. All of its cyclotomic conjugates
are then nonzero. Rank counts nonzero coefficients, since
reversing one index turns the matrix into a circulant.

In characteristic two write $W(X)=\sum_{j<D_k}z(2^j)X^j$.
A sequence with period $D_{k-1}$ has W divisible by
$$
      \frac{X^{D_k}-1}{X^{D_{k-1}}-1}=\Phi_{3^{k-1}}(X)^2 ,
$$
and conversely the quotient has degree below $D_{k-1}$, which
gives the repetition. The cyclotomic factor is irreducible over
$\mathbb F_2$: each primitive root has Frobenius orbit of size
$\operatorname{ord}_{3^{k-1}}2=2\cdot3^{k-2}$. Indeed $2^2-1$
has valuation one at three, and cubing increases that valuation
by one. Multiplication by W modulo $X^{D_k}-1$ has rank
$D_k-\deg\gcd(W,X^{D_k}-1)$, by taking its kernel. Failure of
repetition costs at least one whole irreducible factor in this
gcd, proving (2) even in the presence of repeated roots.

## 3. Optimization with the low trits revealed

Choose k maximal with $D_k\le R_n$ (eventually $1\le k<n$).
The optimum is squeezed between the unconstrained level
$k+1$ and level k optima, by (2). For the rational problem
we may first fold values by $x\mapsto\operatorname{dist}(x,2\mathbb Z)$,
a 1-Lipschitz function unchanged by the allowed errors and
fixing both Boolean values. This preserves the available
trit level and mesh. There is no need to assert that it
preserves rank. The level-k upper bound uses the actual rounded
function, with G zero.

Given the low digits let x be the conditional probability of a
one in the target. Reporting y has conditional squared error
$x(1-x)+(x-y)^2$. Optimizing over the mesh gives $g_{b_n}(x)$.
For binary rank the same reasoning applies with the two outputs
zero and one. Both comparison levels divided by n tend to
$\theta$. The low-trit predictions at either level converge
to $P_\theta$ by FORK. For a varying depth asymptotic to
$\theta n$ the change from $\lfloor\theta n\rfloor$ costs
$o(1)$ in mean square by [LAW (1)](../angle/LAW.md), since the
projections are nested and limiting conductor mass has no atom
at $\theta$. The changing finite test costs another $o(1)$ in
mean square by conditional contraction. Bounded convergence in
law and uniform convergence of the losses prove (1). LAW gives
the displayed $J_\infty$ by the variance identity.


## 4. Inverting the curve

Suppose $0<p<1$. For every b the function $J_b$ is continuous
and strictly decreasing from $g_b(p)$ at zero to zero at one.
Consequently at any fixed allowed squared distortion
$0<\eta<g_b(p)$ the minimum rank has logarithm to base three
$$
                    n J_b^{-1}(\eta)+o(n).                       \tag{3}
$$
For unbounded denominator precision the exponent is
$\cos^2(\pi\eta/(2p(1-p)))$.

Here are details of strictness, including for binary output.
The coupled predictions at $\theta_1<\theta_2$ in FORK form a
martingale pair: conditional on the earlier colored map, averaging
the independent new Brownian map convolves the Gaussian once
more to exactly the earlier variance. Thus their mean square
distance is the difference in second moments, continuous in
the two times by LAW. This proves continuity, also at the ends
by collapse of the variance at zero and of the expected Bernoulli
variance at one.

Conditional on almost every earlier map with labels, the second
prediction has both zero and one in the closure of its support.
Indeed both colors occur on nonempty open intervals almost surely,
by independence on infinitely many step intervals. Choose a compact
input interval of Gaussian mass exceeding $1-\varepsilon$. With
positive probability its two endpoints for the independent new
map meet before half the duration and finish in the same prescribed
open color interval, by the Brownian hitting and transition laws.
Monotonicity then puts that whole compact interval there.
The function $g_b$ is concave, as an infimum of affine risks in x,
vanishes at zero and one and is strictly positive between. No
supporting affine line at an interior prediction contains both
endpoints of its graph. Thus the conditional Jensen inequality
is strict. Formula (3) follows by bracketing between fixed nearby
exponents.

The proof gives no subexponential-rank upper bound at vanishing
error. Such a bound for the finite test would force $p=0$.
In particular it is important that even binary rank in this
structured problem can be exponentially expensive. One cannot
deduce a similar result for unrestricted binary approximants
from (2) by averaging translates: averaging can raise rank,
and division by N is unavailable in characteristic two.


**Finite check.** [check_level.py](check_level.py) compares the
polynomial formulas with direct elimination through depth four
for two marks and exhausts the binary words at depths one and two.
For both marks it tests (2) through depth ten. At depth ten, the
finite miss test has 6325 ones per row and both ranks are 39366,
the full dimension. Finite misses include delayed successes.
This exact rank is no evidence of a positive limiting failure mass.
