# A character whose values are normal on every escaping orbit

**PROPOSED written theorem.** Use the ordinary positive odd map
$2^{a_i}x_{i+1}=3x_i+1$ with all $x_i$ odd and $a_i\ge1$.
There exists a **single computable** completely multiplicative
function $\chi:\mathbb N_{>0}\to\{z:|z|=1\}$ with both
properties below.

1. It is injective. Its extension to positive rationals is
   injective as well.
2. On every fixed nonrepeating positive orbit the sequence
   $\chi(x_i)$ is completely uniformly distributed. For each
   fixed d, the empirical law of d consecutive terms converges
   to product Haar probability on the d circles. The same
   conclusion holds uniformly over all hypothetical cycles
   as their least odd periods go to infinity.

A random choice giving independent Haar values to the primes
works almost surely. Section 4 gives the deterministic construction.
In particular a fixed positive orbit must have one of three
limiting one-coordinate laws. They are the atom at one,
the uniform law on the images of the points of an extra cycle,
or Haar measure. We cannot exclude either of the latter two
alternatives. The normality assertion is conditional only on the
path being simple, and proves no existence of such an infinite path.

There is also a finite-field version at **any sufficiently
large prescribed prime**. This is character orthogonality in
the multiplicative group of the prime field and uses no zero
estimate, large characteristic sheaf calculation, or distributional
hypothesis on the parities.

## 1. Quantitative version

Let $N\ge3$, $U=\log_2 N$. Use a collection of $\le N^B$
specified **simple** paths of N consecutive odd states, meaning
the states of each path are distinct. Require
$\log_2 x_0\le C N$ and fix at most $N^B$ complex weight lists
per path, with $|b_i|\le1$. Paths and weights are chosen
before the character, and weights may depend on the individual
path. For $0\le h\le U$ choose integers $e_0,\ldots,e_h$,
with d positive as defined below,
$$
        d=\#\{j:e_j\ne0\},\qquad
                          \prod_{j=0}^h(1+|e_j|)\le N^{1/8}.
$$
For every $A>0$, except with probability $O_{A,B,C}(N^{-A})$,
**simultaneously** for the whole collection, all such exponents
and every real t,
$$
  \boxed{\displaystyle
  \left|\frac1N\sum_{0\le i<N-h} b_i e^{2\pi\mathrm i t i}
                    \prod_{j=0}^h\chi(x_{i+j})^{e_j}\right|
   \ll_{A,B,C}
      \frac{d^{3/4}}{(U\log_2(2U))^{1/4}}+\frac hU .}             \tag{1}
$$
This holds for either of two choices.

* Give the primes independent Haar values and extend
  completely multiplicatively.
* Take **any prime** $q\ge 2^{N^2}$ and a uniform multiplicative
  character of $\mathbb F_q^\times$, using the reductions of
  the ordinary states. For large enough N they are all units.
  This samples among all characters, with no fixed order.

One example of a collection is all simple prefixes from
positive odd starts at most $N^D$ together with all phases
of **all** cycles of least odd period N, for D fixed.
For the latter, [ORBIT](ORBIT.md) gives the height bound
with $C=4$. The classical finite Diophantine type of
$\gamma=\log_2 3$, as in
[G26 §1](../grid/SHORT_PERIODS.md), implies that the minimum
s of each such cycle is at most a fixed power of N.
Indeed $\|N\gamma\|\ll N/s$ by multiplying the steps,
whereas $\|N\gamma\|\gg N^{1-\nu}$ for some finite $\nu$.
Each minimum gives at most one cycle with N phases. This
is the only reason a transcendence bound is needed here.
The estimate (1) for specified collections uses just the
elementary [ORBIT (2)](ORBIT.md) and orthogonality.

## 2. Rank for arbitrary monomials of nearby states

Write $v(x)$ for the prime valuation vector of a positive
rational. Define
$$
   Y_i=\prod_{j=0}^h x_{i+j}^{e_j},\qquad
   T=\frac{d^{3/4}}{(U\log_2(2U))^{1/4}}+\frac hU .
$$
For any subset of $\rho N$ permitted i with $\rho\ge C_0 T$,
the rank of the $v(Y_i)$ over the rationals is at least
$$
                  c_C(\rho U/d)^{3/2}\sqrt{\log_2(2U)} .           \tag{2}
$$
Here $C_0$ is a sufficiently large constant depending on C.
When the lower bound for $\rho$ exceeds one there is no
assertion. Below we work for large N in terms of C.

Suppose instead the rank r is at most the right side
with a small constant c. Project injectively on r prime
coordinates using pivot rows. For each offset in the support
of e use the prefix code of ORBIT (2) for the integer
valuations on these coordinates. Since $d\le U+1$ and
$\rho\ge C_0 T$ we have $\rho U/d\gg U^{1/3}$, so
$\log(2+\rho U/d)\asymp\log(2U)$ and $r\le U^2$.
Thus the total mean cost per starting date for the d
codes, summed over the permitted dates and divided by N,
is $O_C(c^{2/3}\rho U)$. Use the empty code when $r=0$.
Making c small, at most $\rho N/4$ starts use more than
$U/8$ bits.

Record also the full clock word $a_i,\ldots,a_{i+h-1}$
in unary. By $\sum a_i\le2N+\log_2 x_0$ its mean cost
is $O_C(h)$. Since $h\le\rho U/C_0$, for large $C_0$
at most $\rho N/4$ require more than $U/8$ such bits.
This leaves at least $\rho N/2$ starts with at most
$O(N^{1/4})$ combined code values. The projection determines
the exact rational $Y_i$ because the projected valuation
of that rational is known and the projection is injective
on the span.

For each clock word, the states at the offsets are affine
functions of $x_i$ with positive slopes and distinct roots.
Indeed for cumulative clock $A_j$ from i, the jth root is
$-\sum_{l<j}2^{A_l}/3^{l+1}$. Hence $Y_i$ is a nonconstant
rational function of $x_i$ on this word, even for signed
exponents. A given value has at most
$\sum |e_j|\le N^{1/8}$ preimages. Since the $x_i$ are
distinct, the combined count $O(N^{3/8})$ contradicts
$\rho N/2$. This proves (2).

## 3. Independent subsets and the moment bound

Use $m=2\lceil U\rceil$. In the Haar model, on any set of
indices with independent valuation vectors over the rationals
the values $\chi(Y_i)$ are independent Haar variables.
Indeed the expectation of every nonconstant integral
monomial, allowing negative exponents, vanishes by
independence at primes.

For each set of l such indices the $L^m$ norm of a
linear combination with coefficients of modulus at most
one is $\le\sqrt{ml}$. On expanding its absolute mth
power, the two ordered lists of $m/2$ indices must have
the same multiset to contribute. There are at most
$l^{m/2}(m/2)!$ choices.

The same moment holds for the uniform character modulo q.
All positive and negative products tested in this moment
have numerator and denominator of binary log at most
$$
                  m(C+1)N\sum_j|e_j| < N^2
$$
for large N, since $x_i\le2^{(C+1)N}$. Congruence of the
two positive integers modulo q is therefore equality.
By character orthogonality there are exactly the same
surviving terms. This step concerns moments of the sampled
character. It does not assert full independence on a finite
field with that character fixed.

Greedily take independent groups of sizes at least the
bound (2) from the remaining dates while their fraction
$\rho$ relative to N is at least $C_0T$. A group of l
terms contributes to the normalized $L^m$ norm at most
$$
       \frac lN\sqrt{\frac m l}
          \ll_C \frac lN\,\rho^{-3/4}
                  \frac{d^{3/4}}{(U\log_2(2U))^{1/4}}.
$$
These are norm estimates, so groups need no joint
independence. The sum of $(l/N)\rho^{-3/4}$ is at most
$\int_0^1 t^{-3/4}\,dt=4$ by using the remaining fraction
before each removal. The discarded fraction contributes
at most $C_0 T$. This proves an $O_C(T)$ norm bound at
each test.

There are polynomially many exponents to check.
For each h their number is at most
$$
             N^{1/4}\left(\sum_{a\in\mathbb Z}(1+|a|)^{-2}
                         \right)^{h+1}.
$$
Use a mesh of $N^2$ equally spaced phases t modulo one,
costing an additive $O(1/N)$ by the derivative bound.
If M is the maximum over all the indicated mesh tests
of the left side of (1) divided by T, then
$$
                           \|M\|_{m}\ll_{B,C}1                     \tag{3}
$$
since the number of tests is polynomial and $m\ge2U$.
Markov gives (1) on increasing its constant in terms of A.
The first assertions follow almost surely by Borel–Cantelli
and the Weyl criterion, using weight one. For a cycle the
missing wraparound terms cost at most $h/N$. Injectivity
holds almost surely by considering the countably many
nonidentity rational arguments.

## 4. A computable choice

We give a construction without assuming any effective value
of a constant from the asymptotic estimates. Its cost can
be very large. Use the Haar model with one binary expansion
of the angle for each prime. For every integer $D\ge1$
and $N\ge3$ form the finite maximum $M_{D,N}$ above with
weights all one and the following paths.

* Include all simple prefixes of N odd states from odd
  starts at most $N^D$.
* Include all phases of all cycles of least odd period
  N with minimum at most $N^D$, found by testing the
  same starts for a return at N with distinct states.

Use zero for an empty maximum. For fixed D this has
polynomially many tests as N grows and satisfies (3),
with a constant depending on D. Each $M_{D,N}$ is a
computable continuous function of finitely many circle
coordinates. All date and exponent bounds are decidable
by integer arithmetic, e.g. by raising to the eighth
power. The t mesh is finite. Set
$$
     F_{D,N}=\frac{2^{-D}}{N^2}
           \frac{M_{D,N}^m}{1+\mathbb E M_{D,N}^m}.
$$
The expectation in the denominator is computable by
finite-dimensional integration. For example the finite
maximum of the given trigonometric sums has an effective
Lipschitz bound obtained by summing absolute frequencies
and coefficients in each variable. The same holds after
the indicated power using the trivial upper bound.
Thus ordinary mesh integration with a computable error
suffices. The total sum of the expectations of these
nonnegative functions has an effective tail by the
bound $2^{-D}/N^2$.

Enumerate positive rational numbers other than one as
$r_j$, starting at $j=1$. Write $\chi(r_j)=e^{2\pi\mathrm i t_j}$
and add the functions
$$
              G_{j,k}=\max(0,1-2^{j+k}\|t_j\|),\qquad j,k\ge1.
$$
Here $\|\cdot\|$ denotes distance to the nearest integer.
These functions are computable and continuous on the
circles. Their means are $2^{-j-k}$ because each
$\chi(r_j)$ is Haar in the random model. Their sum of
expectations has an effective tail as well.

Order all binary digits in all coordinates in a computable
sequence exhausting them, for instance diagonally in
prime index and digit index. At step l the two conditional
means of the full sum given the next digit and earlier
choices are computable. For the tail, multiply the original
expectation bound by $2^l$, since the conditioning cylinder
has probability $2^{-l}$. For finitely many terms integrate
on the corresponding dyadic rectangles as before.
Choose a digit whose conditional mean is at most the
preceding mean plus $2^{-l}$ by approximating both
means to error less than $2^{-l-2}$. This is possible
since their average equals the preceding mean.

The resulting angles are computable. Every finite partial
sum is continuous on its finite coordinate torus, so its
value at the chosen point is the limit of its means on
the nested cylinders, also at any dyadic boundary. These
means are bounded by the initial expectation of the full
sum plus one. Hence the full sum is finite there. If any
$\chi(r_j)=1$, the sum over k for that j would diverge.
For fixed D the finiteness of $\sum_N F_{D,N}$ and (3)
give $M_{D,N}=O_D(1)$, since $(2^D N^2)^{1/m}$ is bounded
in N. This proves the required estimates for the specified
families and gives the claimed computable character.
This construction does not give a practical short algorithm
to evaluate its values.
