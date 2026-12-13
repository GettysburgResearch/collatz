# Independent Collatz labels on the powers of one prime

**PROPOSED written theorem.** Use the shortcut map
$T(2n)=n,\ T(2n+1)=3n+2$ on positive integers. This uses
[COARSE](COARSE.md) with its density, grade, and spectral
inputs, and the prime number theorem, Brun–Titchmarsh and
Vaughan's identity. We give the polynomial exponential
sum argument below.

## 1. The conclusion

Take v uniform among the positive integers up to X, or
uniform among the primes up to X. For every fixed positive
integer r,
$$
     \boxed{\displaystyle
        (C(v),C(v^2),\ldots,C(v^r))
                 \ \Longrightarrow\ d^{\otimes r}.}              \tag{1}
$$
Here $C(x)$ is the component of starts whose trajectories
meet the one from x, possibly at different dates, and d
is the ordinary component distribution. Convergence is
in total variation. Each coordinate can instead use a
fixed integer polynomial of its indicated degree with
positive leading coefficient, omitting the finitely many
nonpositive inputs. One may retain only a subset of the
degrees.

Thus if even one positive integer fails, for every fixed r
a positive proportion of primes p have **all of**
$p,p^2,\ldots,p^r$ in its particular component. One can
also prescribe different components, or ask for several
fixed marks as in [COARSE (1)](COARSE.md) at each degree.
In particular every component has the same relative
density among squares, and among squares of primes,
as among ordinary integers. This gives no instruction
for deciding an individual square.

The assertion applies in any fixed proportional interval
$XI\subset(0,\infty)$ as there. Use weights 1 on integers
or $\log X$ on primes, restricted to $XI$. The coarse
upper bound in COARSE follows by counting or Brun–Titchmarsh.
For a sufficiently short fixed initial binary length,
say $\lfloor(\log_2 X)/4\rfloor$, every class has the
required upper bound by counting or by Brun–Titchmarsh
again (primes in this range are odd). Thus it remains
only to verify COARSE (2). The prime number theorem
normalizes the resulting mark means. One may then
omit a small initial proportion of $[1,X]$ and restore
it by the prime number theorem or counting. Finite
truncation using total mass one of d, as in
[APPLICATIONS](../slopes/APPLICATIONS.md), yields total
variation.

## 2. Two elementary inverse estimates

All degrees and dimensions are fixed. The notation
$K^{O(1)}$ below includes fixed factors, $K\ge2$.
We state estimates with lengths large compared with
a sufficiently large fixed power of K whenever indicated.
Distances $\|\cdot\|$ are taken modulo one.

**Small values on a dense set.** If
$$
       \|\alpha n^j\|\le r
$$
on at least a $1/K$ fraction of $1\le n\le M$ with
$j\ge1$ and $0<r\le K^{-C}$ for sufficiently large
fixed C, then some $1\le q\le K^{O(1)}$ satisfies
$$
             \|q\alpha\|\ll K^{O(1)}r/M^j.                         \tag{2}
$$
The same conclusion holds for a general polynomial of
degree j and leading coefficient $\alpha$ when M is
at least a sufficiently large fixed power of K.
For the homogeneous case on shorter intervals starting
at one, a single hit suffices after increasing the
power of K. For the general case use induction.
The linear estimate with arbitrary constant term is the
spacing proof in [BILINEAR §2](BILINEAR.md). For $j>1$
at least $\gg M/K^2$ differences h have
$\gg M/K^2$ pairs of hits. For each, the difference
polynomial has leading coefficient $jh\alpha$ and
hits radius $2r$ with this density up to constants,
on using the full interval to count possible first
members. Induct and pigeonhole the multiplier, then
apply the linear estimate in h. This proves (2).
For a product of independent linear variables in a
box the corresponding estimate with denominator the
product of the lengths is already BILINEAR (2).

**Large polynomial means.** For a fixed real polynomial
phase
$R(\mathbf n)=\sum_{\mathbf a}c_{\mathbf a}\mathbf n^{\mathbf a}$
of bounded degree (the coefficients may vary), suppose
$$
       \left|\mathbb E_{\mathbf n}e(R(\mathbf n))\right|
                         \ge 1/K
$$
on $\prod_i[1,M_i]$ in the integers, where every
$M_i\ge K^C$ with C sufficiently large. Then there is
$1\le q\le K^{O(1)}$ with
$$
       \|q c_{\mathbf a}\|
            \ll K^{O(1)}\prod_i M_i^{-a_i}
                         \qquad(\mathbf a\ne0).                    \tag{3}
$$

For completeness, for each top-degree monomial choose
$j$ with $a_j>0$. Take $a_i$ differences in direction
i, except $a_j-1$ in direction j. The resulting linear
coefficient on $n_j$ is
$$
        c_{\mathbf a}(\prod_i a_i!)\prod h ,
$$
the product being over the difference variables.
Only that top-degree monomial can contribute to this
coefficient. By the ordinary differencing inequality
the original absolute mean raised to $2^{\deg R-1}$
is at most a fixed constant times the average, over
$|h|\le M_i$ in each differenced coordinate i, of
$$
        \min(1,1/(M_j\|c_{\mathbf a}(\prod_i a_i!)\prod h\|)).
$$
Indeed at each step square, bound the other coordinates
by Cauchy–Schwarz and expand in the chosen coordinate.
The inner sum after differencing is over intersections
of translated intervals with the original box, normalized
by its original volume. Cauchy–Schwarz to repeat the
operation costs only the fixed factors from the difference
ranges. At the last step sum the linear phase in $n_j$.
Zero differences are negligible here. Thus on a fraction
$\ge K^{-O(1)}$ of the positive absolute-difference
box the distance is $\ll K^{O(1)}/M_j$. By
BILINEAR (2) this proves (3) for each top coefficient.
For degree one sum the geometric series directly.
Take a common multiplier by multiplication, since
the number of coefficients is bounded.

To pass to lower degrees, split the top polynomial
into its rational part with this common denominator
and its remainder. The exponential of the rational
part is periodic with that modulus in every coordinate,
so has a finite Fourier expansion with total absolute
coefficient cost $K^{O(1)}$. The remaining exponential
has all mixed first derivatives on the box, in coordinates
rescaled to $[0,1]$, bounded by $K^{O(1)}$ by the
top coefficient bounds. By summation by parts in each
coordinate, some initial subbox has exponential sum
of the lower-degree polynomial plus a rational linear
form of size at least $K^{-O(1)}\prod_i M_i$ in absolute
value. Indeed the mixed first differences of the
remaining exponential sum absolutely to $K^{O(1)}$
on the box and on each terminal face. Every side of
the selected initial subbox has length at least
$M_i/K^{O(1)}$. Use induction there and multiply by
the top denominator to clear the rational linear
form. Taking C large enough for the finitely many
steps proves (3).

One useful form of (3) is for a shifted interval of
length $M_i$ at distance $O(Y_i)$ from zero,
$M_i\le Y_i$ up to constants. The original unshifted
coefficient of multi-degree $\mathbf a$ is an integer
linear combination of the shifted coefficients with
indices $\mathbf b\ge\mathbf a$ coordinatewise and
multipliers $O(\prod_i Y_i^{b_i-a_i})$. Thus when
$Y_i/M_i\ll X^\lambda$ the right side of (3) may
be replaced by
$$
             \ll K^{O(1)}X^{\lambda\deg R}
                                   \prod_i Y_i^{-a_i}.             \tag{4}
$$
This is also true for selected coefficients if the
ones required above them are all present.

## 3. Cancellation on the long cells

Write $d=\max\mathcal D$. Take $A=4d+5$ in COARSE (2).
The frequencies there give phases
$$
             R(v)=\sum_{D\in\mathcal D}\beta_D P_D(v+u)
                   =\sum_{j=0}^d c_j v^j,\qquad |u|\le X
$$
with u integral. Work on a subinterval of $XI$ of
length at most $H=X^{1-\kappa+o(1)}$.
Here and below $\kappa>0$ is sufficiently small in
terms of d. If there were no power saving in (2)
for fixed $\kappa,\epsilon$, take a sequence on which
the absolute sum is at least $HX^{-o(1)}$.
This notation means a loss smaller than each fixed
positive power of X along the sequence.
All uses of (2)–(4) of this note can then take
$K=X^{o(1)}$. We will obtain a positive integer
$q=X^{o(1)}$ for which
$$
        \|q c_j\|\le X^{4d\kappa-j+o(1)}
                             \qquad(1\le j\le d).                  \tag{5}
$$
This is impossible. First translate back by $-u$
using the binomial coefficients, which preserves
(5). Express the nonconstant part in the triangular
basis of the fixed $P_D$, adjoining $v^j$ for
missing degrees. The change of basis has fixed
rational entries, and a coefficient of degree D
uses only degrees $\ge D$. Thus after multiplying
q by a fixed denominator,
$$
             \|q\beta_D\|\le X^{4d\kappa-D+o(1)}
$$
on every degree. Since $|\beta_D|\le X^{-\epsilon}$
the distances are actual absolute values for large X.
This contradicts $\max X^D|\beta_D|\ge X^{A\kappa}$.

For unit weights (5) follows at once from (4),
since a large sum forces interval length $HX^{-o(1)}$.

For primes first use von Mangoldt $\Lambda$.
[Vaughan's identity in PRIME_GRIDS §1](../slopes/PRIME_GRIDS.md#1-a-local-exponential-sum-bound)
with cutoffs $X^{1/5}$ reduces the claim to one of
two kinds of large sum, after dyadic localization,
all coefficient and logarithmic losses $X^{o(1)}$.
For sufficiently small $\kappa$ the initial short
term vanishes and the number of higher prime powers
is negligible on the H scale. Partial summation
over subintervals removes a logarithmic weight when
needed and ultimately gives the claim for the
log-normalized prime indicator.

**Type I.** For $a\asymp U\ll X^{2/5}$ there is an
unrestricted inner variable b of scale $V=X/U$
in $ab\in J$. Its interval has length $O(H/U)$.
A large sum forces at least $U X^{-o(1)}$ choices
of a giving absolute inner sums $\ge(H/U)X^{-o(1)}$
on some subintervals. Each has length at least that
large. Apply (4) to $R(ab)$ in b to get
$$
        \|q_a a^j c_j\|\le X^{d\kappa+o(1)} V^{-j},
                     \quad 1\le j\le d,\quad q_a=X^{o(1)}.
$$
Pigeonhole the multiplier and apply (2) on
$1\le a\ll U$ for each j, with the indicated
right side as radius. Each radius is smaller
than a fixed negative power of X, since
$V\gg X^{3/5}$. A common multiple by multiplication
gives (5) with $d\kappa$ in place of $4d\kappa$.

**Type II.** Now $a\asymp U,\ b\asymp V$, both scales
$\gg X^{1/5}$, $UV\asymp X$, and arbitrary separated
coefficients of size $X^{o(1)}$ are allowed.
Partition into boxes with side lengths comparable to
$U X^{-2\kappa},V X^{-2\kappa}$. Boxes straddling
the endpoints of $ab\in J$ contribute at most
$X^{1-2\kappa+o(1)}$ since each product is in an
endpoint strip of that length up to constants and
has $X^{o(1)}$ representations. The complete boxes
have total volume at most $HX^{o(1)}$. Thus on one
complete box the weighted absolute mean is
$\ge X^{-o(1)}$.

Two applications of Cauchy–Schwarz, first keeping
a fixed then keeping the duplicated b pair fixed,
give an unweighted mean of size $\ge X^{-o(1)}$ for
the phase
$$
        R(ab)-R(a'b)-R(ab')+R(a'b')
$$
over independent copies of the coordinates. Fix
$a',b'$ retaining that lower bound in absolute value.
Now use (4) in $a,b$, with $\lambda=2\kappa$ and
degree at most $2d$. The coefficient of $a^j b^j$
is exactly $c_j$ for every positive j, since the
other terms use at most one variable. This gives
(5). We have proved the required uniform power
saving and hence (1).

## 4. A distinction about equal leading powers

This permits, for instance, the prescribed simultaneous
labels of $p,p^2,5p^2,p^3+1$ at a prime p. The test
does not assert that $p^2$ and $p^2+p$ have independent
labels. Their leading-scale phases can cancel, leaving
a lower-degree term too small for some of the later
prospective grids. The distinct-degree condition and
the slope restriction within a degree are used in
[COARSE §4](COARSE.md).
