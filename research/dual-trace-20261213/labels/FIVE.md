# Five consecutive dilations are algebraically independent

**Proposed written theorem.** Let $f:\mathbb N_{>0}\to\mathbb F_2$
satisfy $f(Tn)=f(n)$ except at finitely many n, where $T(2n)=n$
and $T(2n+1)=3n+2$. Let $k=\overline{\mathbb F}_2$. If
$F(X)=\sum_{n\ge1}f(n)X^n$ is transcendental over $k(X)$, then
$$
         F(X),\quad F(X^3),\quad F(X^9),\quad
                       F(X^{27}),\quad F(X^{81})
$$
are algebraically independent over $k(X)$. The assertion also
holds with each argument independently multiplied by any root
of unity of 3-power order.

In particular, take the indicator of a nonempty proper union
of connected components in the positive Collatz graph, if one
exists. [Automaticity](AUTOMATIC.md) gives the required
transcendence. This implication constrains a possible second
component. It does not imply the existence of one, or show that
all positive integers reach one.

## 1. Two different slopes are necessary

Assume the dilation family algebraically dependent, and let d
be minimal with $F_i=F(X^{3^i})$, $0\le i\le d$, dependent.
Write $A$ for the algebraic closure of $k(X)$ within $k((X))$.
The following is the dependency chain for the two rational slopes
$\lambda,\beta$, with $\gamma=\log_2 3$.

1. [Algebraic slopes §§1–5](ALGEBRAIC_SLOPES.md) gives the
   first slope $\lambda$, its bounded-error approximation by
   the exponents $a_n$ of membership in $AM^{2^{a_n}}$, and a
   formal deformation. The simultaneous rotation construction
   is [FROBENIUS_ARC](FROBENIUS_ARC.md). Section 6 of algebraic
   slopes gives $1<\lambda<2$, using the [inverse path theorem](INVERSE_EXCESS.md)
   and the [rotation independence argument](ROTATIONS.md).
2. [CROSSING](CROSSING.md) bounds the inverse inseparability
   exponents from below. If the first slope is below $\gamma$,
   this uses [pole growth](ARC_GROWTH.md), [exclusion of negative
   units](ARC_POLES.md) and the polynomial coefficient bounds and
   height argument in [THREE §§3–6](THREE.md). If it is above
   $\gamma$, the bound follows directly from CROSSING §1.
3. [MAXIMAL](MAXIMAL.md) gives the second slope $\beta>\gamma$
   and the bounded-error approximation by the exponents $b_n$
   for the relatively separably closed fields $H_n$. The
   [inverse arc](INVERSE_ARC.md) produces the same coefficient
   identities as for the first slope. Consequently $\beta<2$:
   the argument for $\lambda\ge2$ of algebraic slopes §6 uses
   only those identities and nonzero support. In detail, fix a
   nonzero coefficient at t-degree $v2^j$ for v odd. At phase
   i the weight $j-\beta(i-i_0)$ is bounded below after phase
   reduction. One forward odd departure after removing any
   factors of two gives a ternary unit. A reverse path changes
   weight by its length minus $\beta$ times its odd count.
   If $\beta\ge2$, paths of arbitrarily large odd excess from
   this unit contradict the lower bound.
4. [MAXIMAL_POLES](MAXIMAL_POLES.md) excludes negative ternary
   units at this second slope. Thus the [positive cycle test](POSITIVE_CYCLES.md)
   and [reverse height argument](REVERSE_CROSSING.md) apply.
   They force $\lambda<\gamma$. Here the positive trajectories
   are on a rational exponent lattice. Their existence in the
   deformation is not a claim about an unbounded integer orbit.

In particular
$$
                 1<\lambda<\gamma<\beta<2 .                          \tag{1}
$$
Write $h_-,h_+$ for the reduced denominators of $\lambda,\beta$
respectively. Then $h_-\ge2$ and $h_+\ge3$, since the only
fraction of denominator two strictly between one and two is
$3/2$, smaller than $\gamma$ by $8<9$.

## 2. The two ties force distinct gaps

For an irreducible relation in a minimally dependent subfamily
use $c_i$ for the largest integer such that the exponents of
variable i are all divisible by $2^{c_i}$. Here i is the actual
dilation index. We allow at most one rotation at each such
index. For the unrotated first dependent segment, the minimum
$$
                         \min_i(c_i+i s)                           \tag{2}
$$
is attained at least twice for **each** $s=\lambda,\beta$, by
algebraic slopes §3 and MAXIMAL §2 respectively.

The same statement holds for arbitrary distinct indices and
independent rotations of 3-power order. To check this, use only
the variables of a minimal dependent subset and an irreducible
relation over A. The derivative in each separate binary power
is nonzero at the tuple by minimality, as in algebraic slopes
§3. For $\lambda$, shifting the relation forward by n gives
a tie at the minimum of $c_i+a_{n+i}$ by the expansion there.
The membership exponents are unchanged by rotation since the
fields are stable under rotations. For $\beta$, for all large n
there is a tie at the maximum of $b_{n-i}-c_i$ by the separability
argument of MAXIMAL §2, again unchanged by rotations since $H_n$
is rotation-stable. If the minimum in (2) were unique at index j,
take $a_{n+j}-(n+j)\lambda$ tending to its liminf in the first
argument, or $b_{n-j}-(n-j)\beta$ tending to its limsup in
the second. Each is bounded, and the positive gap in (2) then
contradicts the respective tie.

If we begin only with a dependence at rotated indices, the
unrotated family is indeed dependent. Choose a minimal subset,
undo the smallest dilation and rotate the variable so that
its first term is F. In undoing a dilation one may split
coefficients over the smaller Laurent field, retaining a nonzero
relation with algebraic coefficients. Equivalently substitute
a fractional power of X throughout and use transitivity of
algebraicity. We obtain
$$
        F(X)\ \text{algebraic over}\
           A(F(\xi_j X^{3^j}):1\le j\le l)
$$
for some finite l and roots in one finite group G of 3-power
order. The witness as a polynomial in F is nonzero by minimality.
Applying this assertion with argument $\xi X^{3^a}$, $\xi\in G$,
keeps all multipliers in G. For every n, backward induction
therefore makes $F_0,\ldots,F_{n-1}$ algebraic over the field of
$F(\xi X^{3^a})$ with $\xi\in G$ and $n\le a<n+l$, over A.
The transcendence degree is at most $l|G|$ independently of n.
This justifies starting with the unrotated family in §1.

Let $i_1<i_2$ be any two minimizers at $\beta$ and $i_3<i_4$
any two at $\lambda$. We have
$$
             i_1<i_2\le i_3<i_4,\qquad
        h_+\mid i_2-i_1,\qquad h_-\mid i_4-i_3 .
$$
Indeed the two minimizing inequalities for $i_2,i_3$ added
together give $(\beta-\lambda)(i_2-i_3)\le0$. Divisibility follows
by subtracting tied values in (2). The total span is at least
$h_++h_-\ge5$, ruling out a dependence in any five consecutive
indices. This proves the theorem and gives a restriction even for
indices with gaps.

## 3. Boundary of this argument

If a first dependence ends at $d=5$, equality in the span bound
requires $\beta=5/3$ and $\lambda=3/2$. The tie indices must
be $0,3$ and $3,5$, respectively, giving
$c_0-c_3=5$ and $c_3-c_5=3$. These conditions do not prove the
existence of such a relation. Excluding the mixed case in (1)
in general would give algebraic independence of every finite
subfamily of the unrotated dilations. That stronger independence
alone would still leave the graph connectivity question open.
