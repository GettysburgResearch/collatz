# Any growing modulus on a single orbit, including unrelated primes

**Proposed theorem.** This argument is independent of the analytic
work in PRs 234–239. It also avoids any lower bound on the observation
length as a power of the height. A trajectory-specific affine term
lets us convert congruences at arbitrary growing moduli into a constraint
on the **homogeneous** real angular motion. Bounded-complexity rational
errors are permitted. This strengthens the growing-modulus consequence
of [Odometer](ODOMETER.md).

## 1. Main statement

Take a sequence of segments of N consecutive positive odd Collatz
states
$$
     2^{a_t}x_{t+1}=3x_t+1,\qquad a_t\ge1,\qquad
              X\to\infty,\quad N\to\infty .
$$
No distinctness is required. Assume fixed $C,\rho>0$ satisfy
$$
      \frac1N\sum_{t<N} \frac1{x_t}\le\frac1X,\qquad
                   \#\{t:x_t\le C X\}\ge\rho N.                   \tag{1}
$$
Let $m\to\infty$ with $m=o(N)$. Observe
$$
   A(i,j,k)=x_{i+j+k},\quad 0\le i,j<m,\quad 0\le k\le N-2m .
$$
For a cycle we may use all N dates with cyclic indexing and
$m\le N$ instead. Let $M\to\infty$ be **arbitrary positive integer
moduli**, possibly different primes at every size. Suppose
$$
           A=Z+M G+L,\qquad Z,L\in\mathbb Q,\quad G\in\mathbb Z    \tag{2}
$$
entrywise. Require the values of L to be tight in the **discrete**
space $\mathbb Q$ under uniform entry sampling. This means for every
$\eta>0$ there is a fixed finite set of rationals containing the
error on all but an $\eta$ fraction of cells for all sufficiently
large sizes.

**Conclusion.** The rational slice rank of Z tends to infinity.
Equivalently boundedly many terms, each separating any one of the
three indices from the other two, are impossible. The conclusion
applies to exact agreement modulo M outside arbitrary vanishing
erasures, with completely unrestricted rational values on the erasures.
It also applies to bounded RMS noise with a common fixed lattice
denominator, again allowing vanishing erasures. Moduli need not
exceed the noise-free heights or grow at any specified rate.

There is no exclusion of high complexity and no statement excluding
all escapes or cycles. In particular (1) requires appreciable occupancy
near a common height. This is automatic at the minimum in families
of bounded-spread cycles with diverging minima, and need not hold
for general segments.

## 2. A stationary joint limit with recovery of every finite pattern

Suppose each Z in a subsequence has rational slice rank at most r.
Draw independent uniform indices I,J,K from the three ranges. Retain
all the finite shifts around this cell, including the coordinates
$$
       Y_s=x_{I+J+K+s}/X,\quad a_{I+J+K+s},\quad
       E_{ijk}=L(I+i,J+j,K+k)\qquad (s,i,j,k\in\mathbb Z).
$$
Use arbitrary padding outside the ranges, reducing only the date
coordinate modulo N on cycles. For each fixed finite list the probability
of padding tends to zero. Take a subsequential weak limit in the
countable product of compact metric spaces obtained by using
$[0,\infty]$ for heights and adding one point at infinity to each
discrete alphabet of exponents and errors. Write $Y_s,a_s,E_{ijk}$
for its coordinates. It is stationary under simultaneous shift of s
and k by one, by translation of K. Each error is finite rational
almost surely by tightness. The sampled date is asymptotically
uniform by $m=o(N)$, or exactly uniform on the cycle. Thus almost
surely $Y_s>0$ for all s, by the bound $\Pr(Y_s<d)\le d$ from (1),
and $\Pr(Y_0\le C)\ge\rho$.

Finite height is forward invariant modulo null sets because
$Y_{s+1}\le 3Y_s/2$ on finite heights. By stationarity this gives
an invariant event up to null sets. Restrict and normalize the
measure to that positive-mass event. Now every $0<Y_s<\infty$
and $a_s<\infty$ almost surely. Indeed $a_s\ge b$ forces
$Y_{s+1}\le3Y_s/2^b$ for each fixed b. Passing to the limit for
each finite exponent gives exactly
$$
              2^{a_s}Y_{s+1}=3Y_s .                             \tag{3}
$$
These limit statements follow by taking the closed inequalities on
the compactified height intervals with the vanishing $1/X$ correction.
The exponent comparisons are clopen in their alphabet.

Fix a typical realization. Every finite joint pattern of its exponents
and rational errors occurs in unpadded original blocks along arbitrarily
large moduli. Indeed the cylinders specifying those finite values are
clopen and, apart from a countable null union, each such observed
cylinder has positive measure even before restricting to finite heights.
We will also use recurrence under the stationary shift. For every l
there are infinitely many positive t for which the exponents
$a_t,\ldots,a_{t+3l}$ and errors $E_{i,j,t+k}$ for $0\le i,j,k<l$
repeat their initial values, with $Y_t$ bounded above and bounded
away from zero. This is Poincaré recurrence applied to the countably
many such cylinders intersected with $Y_0\in[1/D,D]$ for positive
integers D.

## 3. A single characteristic-zero lift for all the observations

For this realization there are complex numbers $y_s$, $s\ge0$,
with
$$
       2^{a_s}y_{s+1}=3y_s+1,                                  \tag{4}
$$
such that on **each** prefix cube $0\le i,j,k<l$,
$$
                   y_{i+j+k}-E_{ijk}                             \tag{5}
$$
has a slice decomposition over the complex numbers with at most r
single vectors per leg. This assertion keeps the constant $+1$
even though it disappeared in (3).

To prove it, introduce polynomial variables over $\mathbb Q$ for
all $y_s$ and a separate list of slice decompositions on each finite
cube. For cube l multiply the left side (5) by an integer $D_l$
clearing all its finitely many error denominators and equate it to
the corresponding sum of products of unknowns. These are integer
polynomial equations, as is (4).

Any finite sublist has solutions modulo arbitrarily large M. Take
a recovered original joint block from §2, large enough for all the
equations. Use its actual integers for y. On each requested cube
$D_l Z$ is integral by (2), and has rational slice rank at most r.
It has an integer decomposition with at most r singled-out vectors
on each leg, by the saturated-basis argument of
[Triangle §2](TRIANGLE.md). In detail, on each leg intersect the
rational span of the singled-out vectors with the coordinate lattice.
It is saturated, hence extends by a complementary summand to a
unimodular basis. In those three bases every coefficient outside all
three selected blocks is zero. Assign the integral coefficients in
their union to the first block containing them and collect each
block by its singled-out index. These integer coordinates witness
the equations modulo M, regardless of the prime divisors of $D_l$.

Consequently the ideal generated by all equations in the polynomial
ring over $\mathbb Q$ is proper. If 1 lay in the ideal, clearing
coefficients in a finite identity would force a fixed nonzero integer
to vanish modulo arbitrarily large M. Quotient by a maximal ideal.
The resulting field has characteristic zero and is countable as
there were only countably many variables. It embeds into $\mathbb C$
by sending a transcendence basis to an algebraically independent set
and extending across the algebraic extension. This proves (4)–(5),
dividing back by $D_l$ over the complex numbers. No compatible
choice of roots across moduli has been assumed.

## 4. Recovering the homogeneous height tensor by return

Divide (4) by (3) to get
$$
           \frac{y_t}{Y_t}=\frac{y_0}{Y_0}
                          +\sum_{s<t}\frac1{3Y_s}.                \tag{6}
$$
The sum tends to positive infinity by returns to a compact interval
of positive heights. For each fixed l, use the return dates t in §2.
Then $|y_t|\to\infty$, and for each $0\le h\le3l$ we have
$$
                    y_{t+h}/y_t\longrightarrow Y_h/Y_0
$$
by the repeated exponents and (3)–(4). The errors on the shifted
cube are fixed along these dates. Restrict the decomposition on the
prefix of side $t+l$ to this shifted cube and divide it by $y_t$.
It converges entrywise to
$$
                         Y_{i+j+k}/Y_0 .
$$
Having a slice decomposition with at most r singled-out vectors
per leg is a closed condition in this fixed finite format. Indeed
one may enlarge the three spaces of those vectors to dimension
$\min(r,l)$ and take convergent subsequences of their orthogonal
projections. Projection off all three spaces annihilates the tensor,
and this property passes to the limit. Expanding in adapted bases
gives the converse. Thus the homogeneous tensor has these same
bounds on every cube.

## 5. A finite recurrence contradicts the irrational angle

On a cube of side $l>r$ contract the first two legs against the
kernels of their singled-out vectors, each of dimension at least
$l-r$. Their coefficient convolutions span at least $2l-2r-1$
dimensions. To see this regard them as polynomial coefficient lists
and choose bases of increasing degrees. Multiply the first basis
by the lowest-degree polynomial of the second, then the last element
of the first by the remaining elements of the second. All resulting
degrees strictly increase. Every such contraction of the tensor lies
in the span of at most r remaining date vectors. Thus the ordinary
matrix with rows
$$
                 (Y_{h+k})_{0\le k<l},\qquad 0\le h\le2l-2
$$
has rank at most $3r$. Letting l increase gives a finite-rank infinite
Hankel matrix. Its first dependent row is a linear combination of
earlier rows, giving a homogeneous constant-coefficient recurrence
for $Y_t$. Removing initial zero coefficients yields on a tail
$$
             Y_{t+d}=\sum_{j<d} c_jY_{t+j},\qquad c_0\ne0,
             \quad d\ge1.                                      \tag{7}
$$
A single nonzero coefficient alone cannot annihilate a positive
sequence. One may take real coefficients by taking real parts in
the first dependence before removing initial zeros.

From (3), $Y_{t+j}\le(3/2)^{j-1}Y_{t+1}$ for $j\ge1$. Solving
(7) backwards thus gives $Y_t\le C'Y_{t+1}$ on that tail, so
$a_t$ is bounded. The ratios $Y_{t+1}/Y_t$ lie in a finite alphabet.
The last $d-1$ consecutive ratios determine the next by dividing
(7) by $Y_{t+d-1}$. Hence the ratio sequence is eventually periodic.
Over one period of length p its multiplier is $3^p/2^A\ne1$ for
an integer A. The heights therefore tend either to zero or to
infinity, contradicting returns to a compact interval. This proves
the theorem.

## Interpretation

The $+1$ correction is what makes the normalized affine lift diverge
in (6). The limiting tensor is forced to obey the *real* homogeneous
clock even if all the modular tests were at odd primes. The proof
does not require simultaneous equidistribution of the residues. Its
arithmetic input is that the same finite collection of equations can
be tested modulo unbounded integers. This obstruction gives no
upper bound on the ranks produced by a hypothetical counterexample.
