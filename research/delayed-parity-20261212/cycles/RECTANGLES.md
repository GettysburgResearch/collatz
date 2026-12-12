# Large gcd tests across two entire windows at once

**Proposed elementary theorem.** The window bound of
[RETURN_HEIGHTS](RETURN_HEIGHTS.md) holds for the **whole
Cartesian product** of two date intervals. In particular its
cost need not be paid separately on each diagonal. The two clocks
can run in either order. A leading-term constraint makes their
signed displacements agree up to an error controlled by the
heights of the equations.

Let $2^{a_i}x_{i+1}=3x_i+1$ and $2^{b_j}y_{j+1}=3y_j+1$
be any positive odd paths. Set $H=\log_2 s$. Fix $\delta,\rho>0$,
nonconstant integer polynomials F and G irreducible over
$\mathbb Q$, and a finite set S of primes including 2, 3
and all prime factors of the two leading coefficients.
Use $U_S$ for the nonzero rational S-units. All logs are binary.

**Window theorem.** In a square of $\lfloor H\rfloor$ by
$\lfloor H\rfloor$ dates, the number of pairs $(i,j)$ with
all the following properties is $O(\log H)$.

1. $s\le x_i,y_j<4s$.
2. $\gcd(|F(x_i)|,|G(y_j)|)\ge s^\delta$ and
   $F(x_i)/G(y_j)\notin U_S$.
3. There is no positive $q\in\mathbb Q\setminus\langle 2,3\rangle$
   of reduced numerator and denominator at most $s^\rho$
   with $|y_j-q x_i|\le s^\rho$.

For $F=G$ of degree at least two **replace** property 3 and the
S-unit condition by $x_i\ne y_j$. Constants depend only on the
fixed data. No recent preprint, Subspace Theorem or cycle hypothesis
is required for either version.

**Cycle application.** In the notation of
[INTERSECTIONS](INTERSECTIONS.md), on a primitive cycle of
minimum s and odd period p, delete a single set of
$O(M+s^{1/3-0.0001})$ dates by
[NONCONCENTRATION §1](NONCONCENTRATION.md#1-removing-dates-for-all-pairs-simultaneously).
Here M counts the states at or above $4s$. This step uses WEDGE
and hence the classical Subspace Theorem. **Simultaneously for
any two windows** of $\lfloor H\rfloor$ dates, only $O_\delta(\log H)$
ordered pairs of distinct remaining dates have gcd at least
$s^\delta$. Use $F=G=U$ and $S=\{2,3\}$, since distinct states
prime to six have non-S-unit ratio. The same conclusion with
the inequivalence condition holds for general F and G.
For the single nonlinear polynomial case one need delete only
the marked dates.

Consequently, fix any interval of $\lfloor H\rfloor$ shifts.
After the same global deletion, the large-gcd test for the raw
states has at most $O_\delta(p\log H/H)$ hits **summed over
all nonzero shifts in this interval**. Indeed partition the
first index into $O(p/H)$ blocks and cover each resulting
parallelogram by two squares, using $p\gg H$ as in
RETURN_HEIGHTS. The number of first dates with any partner
in this shift interval satisfies the same bound. When
$M=o(p)$ and $p\ge s^{1/3-o(1)}$, the global deletion costs
$o(p)$. This is still a statement about most dates.

## 1. Two different date gaps

Use $l(P)$ for the log of the maximum of two and the absolute
coefficients of an integral polynomial P. At two pairs satisfying
property 1 suppose we have primitive irreducible equations
P and Q of degrees between 2 and D over $\mathbb Q$,
respectively. Let t and u be the **signed** differences
of first and second indices, and $R=\max(|t|,|u|)$.
We claim
$$
 R\ll_D l(P)+l(Q)
 \quad\text{if}\quad R+l(P)+l(Q)<c_D H                             \tag{1}
$$
for sufficiently small $c_D>0$.

Write the map between the pairs as
$$
             T(U,V)=(B+3^t2^{-a}U,\ E+3^u2^{-b}V)
$$
using inverse maps for negative differences, identity for zero.
The clocks in absolute value and logarithmic heights of the
constants are $O(1+R)$ by the endpoint bounds of
[RETURN_HEIGHTS §1](RETURN_HEIGHTS.md#1-a-height-bound-for-nonlinear-returns).
Thus by the two height facts there, P and Q are absolutely
irreducible, and $Q\circ T=\lambda P$ over $\mathbb Q$.
Indeed the cleared composition has small logarithmic height and
a common large rational zero with P. A nonzero resultant would
contradict the size of that zero.

Let r be the common degree. The top part of P must contain at
least two different monomials. A single monomial would have
absolute value at least $s^r$ at the point, whereas the lower
terms total at most $O_D(2^{l(P)} s^{r-1})$. The top supports
of P and Q agree. At each top index $(v,r-v)$, comparison of
3-orders therefore gives
$$
           v_3(\lambda)=vt+(r-v)u+O_D(l(P)+l(Q)).
$$
Subtract at two distinct v to conclude that
$$
                   |t-u|\ll_D l(P)+l(Q).                          \tag{2}
$$
If the signs differ or either difference is zero, this proves (1).
Otherwise reverse the transition if necessary to take $t,u>0$.
Now B,E are dyadic. The displayed valuation is
$rR+O_D(l(P)+l(Q))$. Write $Q_{vw}(B,E)$ for the coefficient
of $Z^v W^w$ in $Q(B+Z,E+W)$. Comparing lower-degree terms gives
$$
          v_3(Q_{vw}(B,E))\ge R-O_D(l(P)+l(Q))\quad(v+w<r).
$$
Apply the elementary ideal identity proved in RETURN_HEIGHTS §1.
These coefficient polynomials generate an ideal containing
a nonzero integer of log size $O_D(l(Q))$ since Q is absolutely
irreducible and nonlinear. Evaluating at dyadic B,E proves (1).

## 2. Enough hits in a small box give an equation

Call the tested pairs satisfying the theorem's conditions hits.
Take any box with side lengths at most $L+1$ dates, $1\le L\le cH$.
The constant c is chosen sufficiently small in terms of all
fixed data. Order the first indices whose values belong to
$[s,4s)$, and likewise for the second, whether or not they
occur in hits. In each list, select indices of ranks differing
by more than J, where J is as in
[INTERSECTIONS §2](INTERSECTIONS.md#2-a-small-polynomial-from-enough-nearby-gcd-tests).
As there, the pulled-back F polynomials from the selected
first indices have pairwise disjoint root sets. The corresponding
claim holds for G and the second indices. For the proof take
each path from its own earliest in-range index and apply the
two-endpoint estimate of RETURN_HEIGHTS §2, with the J intermediate
in-range dates. No bound is imposed on the other dates.

Each first index belongs to only a bounded number of hits in
the box. In fact, from many such hits with the same index i,
select n second indices separated in rank as above, with fixed
$n\delta>\deg F$. The gcd's at the selected pairs each divide
$F(x_i)$, and their pairwise gcd's have logarithm $O(1+L)$
by the nonzero resultants of the pulled-back G polynomials.
Thus their lcm has log at least $n\delta H-O_n(1+L)$, larger
than $\log|F(x_i)|$ for small c. This bounds the row size.
The column bound follows by exchanging the paths.

Choose m and D as in INTERSECTIONS §2. There is a fixed integer
K such that any box with K hits contains m hits whose first
indices are pairwise separated by more than J ranks and whose
second indices are likewise separated. Each greedy selection
eliminates only a bounded number of hits by the row and column
bounds. Work at the pair of earliest in-range indices of the
box, which need not itself be a hit. Pull the selected F and G
polynomials back to these two independent origins. At each
selected pair impose membership in the ideal of its two
pulled-back polynomials as in INTERSECTIONS §2. There are
at most $m\deg F\deg G$ constraints, strictly fewer than
$(D+1)(D+2)/2$. This gives a nonzero integral equation of log
size $O(1+L)$ and degree at most D at the two origins. Indeed
the selected gcd's have lcm of log at least $m\delta H-O(1+L)$,
whereas the candidate evaluates to at most $2^{DH+O(1+L)}$
in absolute value and $D<m\delta$.

Transport this equation to **any** hit in the box by the two
inverse affine maps and clear denominators. It still has log
size $O(1+L)$. Take a primitive irreducible factor over
$\mathbb Q$ vanishing there. By the factor-height bound in
RETURN_HEIGHTS §1 it has the same log size bound. Exactly the
line exclusions in RETURN_HEIGHTS §2 apply at this hit.
Vertical and horizontal lines are impossible by height. For
$Y=qX+v$ one has $q>0$ and both coefficients have height
at most $2^{O(1+L)}$. Coprime $F(X),G(qX+v)$ would imply
a small gcd by their resultant. Otherwise they are proportional.
Property 3 forces $q\in\langle2,3\rangle$ and hence the values
are equivalent modulo $U_S$, contradicting property 2.
For a single nonlinear F the line would permute its roots
by a positive affine map, forcing $x_i=y_j$. In either case
we have obtained the required **nonlinear** equation.

## 3. Packing the nearest neighbors

Increase K to at least two. Divide the full square into boundedly
many boxes of side at most $c' H$ dates, with $c'$ small enough
to use §§1–2 including their coefficient costs. In a box with
at least K hits, let $L_z$ be the smallest radius in the maximum
norm about a hit z containing K hits in the box, including z.
It is a positive integer. The neighborhood has coordinate spans
at most $2L_z$, so §2 supplies an equation of log size $O(L_z)$.
For any two hits z and w in this box, (1) gives
$$
                        \|z-w\|_\infty\ll L_z+L_w .
$$
For one dyadic class $A\le L_z<2A$ the hits therefore have
diameter $O(A)$. A bounded number of squares of A consecutive
dates per side cover that class. Each contains fewer than K
of its hits by the definition of the radius. Thus there are
$O(1)$ hits per class. Summing over the $O(\log H)$ classes
and including the boxes with fewer than K hits proves the claim.
