# All nonempty subset products at once, including their powers

**PROPOSED written theorem.** Use the setting of
[PRODUCTS](PRODUCTS.md). Every subset of a fixed
finite list of independent integers or primes in
specified intervals is now allowed, with **no**
large-last-factor hypothesis. This uses
[COARSE](COARSE.md), [POLYNOMIALS](POLYNOMIALS.md)
and their indicated inputs. The earlier local
second moment calculation with a modular hyperbola
in PRODUCTS is independent of this improvement.

Let the scales $P_i$ tend to infinity with comparable
logarithms. Each $u_i$ is independent, uniform on
$[P_i,2P_i)$ in the integers or uniform among its
primes. For every fixed positive integer r,
$$
     \boxed{\displaystyle
        \left(C\!\left((\prod_{i\in E}u_i)^j\right)\right)_{
               \varnothing\ne E\subseteq\{1,\ldots,k\},\
               1\le j\le r}}
                                                                    \tag{1}
$$
tends in total variation to **independent** samples
of the ordinary component distribution. For instance
one may take all primes in one octave, obtaining every
nontrivial divisor of their squarefree product and
each of those divisors raised to each fixed power.
Repeated sampled primes have negligible probability.

More generally on each E take the marks and arms of
[COARSE (1)](COARSE.md) on $v_E=\prod_{i\in E}u_i$,
at scale $X_E=\prod_{i\in E}P_i$. Require its signed
slope condition only within each degree and each E.
The expectation of their product tends to the product
of the ordinary means.

## Proof

For each E of size $l\ge2$ we prove [PRODUCTS (4)](PRODUCTS.md)
for its list of marks, now including all degrees.
Thus arbitrary factors $g_i$ of modulus at most one,
each depending on all coordinates of E **except**
i, may multiply the centered product of the tests.
As there, reduce to $0\le g_i\le1$. Relabel the
coordinates from 1 through l, put $X=X_E$, and use
the weight
$$
       w(v)=X\,\mathbb E\big[\mathbf1_{v_E=v}
                            \prod_{i=1}^l g_i((u_j)_{j\ne i})\big].
$$
Each $P_i\ge X^\delta$ for some fixed $\delta>0$.
Verify the three hypotheses of COARSE.

First, for an interval J of length $\ge X^{1-\kappa_0}$
with $\kappa_0<\delta/4$ fix all but the last factor.
As in PRODUCTS §3 its remaining interval can be
covered by one of length $O(|J| P_l/X)$ at a fixed
positive power scale or larger. Counting or
Brun–Titchmarsh gives the required mass bound.

Second, take $m=\lfloor(\delta/4)\log_2 X\rfloor$.
Each factor has probability $O(2^{-m})$ in every
class modulo $2^m$. For primes this follows from
Brun–Titchmarsh and the prime number theorem.
The product law is thus dominated up to a constant
by the law of multiplying l independent uniform
binary inputs through m bits. This law puts vanishing
mass on any $o(2^m)$ classes. Indeed outside the
event that the product of the first $l-1$ factors
has valuation at least B, the last factor has at
most $2^B$ preimages for any product class. The
event omitted has probability tending to zero as B
grows, by the geometric valuation tails.

Finally put $d=\max\mathcal D$ for this list and
take $A=2ld+5$. Localize the product interval J
of length at most $H=X^{1-\kappa+o(1)}$ to complete
boxes of side lengths comparable to $P_i X^{-2\kappa}$,
using sufficiently small fixed $\kappa$. Boundary
boxes cost $X^{1-2\kappa+o(1)}$, and the total volume
of the complete boxes is $O(HX^{o(1)})$ by the divisor
bound. The probability normalization in w per tuple
costs at most a fixed power of $\log X$. Absorb the
prime indicators into the factors missing other
coordinates. If the power saving failed, on one
box the weighted mean for the phase
$$
       R(\prod_i u_i),\qquad
       R(v)=\sum_D\beta_D P_D(v+b)=\sum_{j=0}^d c_j v^j,
                              \qquad |b|\le X
$$
would have absolute value at least $X^{-o(1)}$.

Use the l applications of Cauchy–Schwarz of
PRODUCTS §3. For independent copies $u_i^0,u_i^1$
uniform in the integer coordinate intervals the
unweighted exponential mean of the phase
$$
       \sum_{\omega\in\{0,1\}^l}(-1)^{|\omega|}
                         R(\prod_i u_i^{\omega_i})
$$
is at least $X^{-o(1)}$. Superscripts here select copies.
Fix all copy-one coordinates retaining this absolute
lower bound on the mean over the others. In the phase
polynomial on the remaining coordinates, the coefficient
of $\prod_i(u_i^0)^j$ is exactly $c_j$ for $j\ge1$,
since every term except $\omega=0$ misses a coordinate.
[POLYNOMIALS (4)](POLYNOMIALS.md) with $\lambda=2\kappa$
and degree at most ld gives a common $q=X^{o(1)}$
with
$$
                  \|q c_j\|\le X^{2\kappa ld-j+o(1)}
                                        \quad(j\ge1).
$$
Translate back by $-b$ and clear the bounded denominators
of the triangular change of basis, exactly as in
POLYNOMIALS §3. The result contradicts the size and
smallness conditions on $\beta_D$ in COARSE (2).
This proves the last hypothesis and hence the asserted
uniform discrepancy for E.

Now take an inclusion-maximal E, fix the variables
outside E, and absorb all tests on other subsets into
the missing-coordinate factors. The just-proved bound
replaces the E tests by their product of means, uniformly.
Repeat as in PRODUCTS §5. The singleton lists are
[POLYNOMIALS (1)](POLYNOMIALS.md). Finite truncation
gives (1).

This common proof does not need a local second moment
for products of three or more primes in the same octave.
It gives no such moment estimate.
