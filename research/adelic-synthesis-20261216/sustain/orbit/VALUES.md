# Square factors of moving polynomials in actual states

**Proposed conditional theorem.** In addition to the algebraic limit and
date assumptions of [Module](MODULE.md), use [Theorem A of the December
11 Vojta preprint][V] as an unverified hypothesis. The statement is
asymptotic. No effective threshold or unconditional squarefree result
is claimed.

Fix an ordinary escape in odd time. In the notation of
[Saturation](SATURATION.md) assume
$$
 \xi\in\overline{\mathbb Q},\qquad
 i_j/N\to t_j>0\ \text{with distinct }t_j,\qquad
 \log x_{i_j}=\mu_jN+o(N),\quad\mu_j>0,\qquad
 \log\theta_{i_j}=o(N).                                           \tag{1}
$$
In particular (1) allows all distinct positive scaled times when
$\log x_i/i$ tends to a positive constant and $\xi$ is algebraic.

Let $F_N\in\mathbb Z[X_1,\ldots,X_r]$ be primitive and squarefree
over $\mathbb Q$ of bounded degree. Each coefficient may be a sum of
a bounded number of rationals of height $O(N)$ for which the total
absolute logarithmic valuation away from a fixed finite set of primes
$S\supseteq\{2,3\}$ is $o(N)$, exactly as in Module. This allows all
integer coefficients of log size $o(N)$, and also bounded sums of
$S$-units of log height $O(N)$. Put $M_N=F_N(x_{i_1},\ldots,x_{i_r})$.
Then $M_N\ne0$ eventually and
$$
 \boxed{\qquad
             \sum_{p^2\mid M_N}v_p(M_N)\log p=o(N).
 \qquad}                                                       \tag{2}
$$
One can take an entire product of distinct primitive irreducible
factors in a single test. For instance, for two distinct positive
scaled times the product
$$
        x_i(x_i-1)(x_i+1)x_j(x_j-1)(x_j+1)(x_i-x_j)
$$
loses only $o(N)$ logarithmic weight on removing every prime occurring
at least twice in it. Moving shifts such as $x_i-2^{\lfloor N/5\rfloor}$
are permitted as additional distinct factors for large $N$.

The small-height parameters in the proof need not be independent,
and neither do the original units. We use a fixed variety for a
subsequence, so the external hypothesis is only used in fixed
dimension with fixed boundary.

## 1. Separating parameters

Suppose (2) fails along a sequence. By [Module §3](MODULE.md),
$M_N\ne0$ eventually and every prime in $S$ has $v_p(M_N)=o(N)$,
since primitivity gives $\max_a |c_a|_p=1$ among the coefficients.
Restrict to fixed degree and fixed numbers of summands. Each nonzero
summand is a rational of height $o(N)$ times a positive $S$-unit of
height $O(N)$ by removing the factors in $S$. Include the units
$q_{i_j}$ in the list of units $v=(v_1,\ldots,v_m)$.

Pass to a subsequence on which all normalized local logarithms
$N^{-1}\log |v_k|_p$ converge. The lattice
$$
       \{a\in\mathbb Z^m:h(v^a)=o(N)\}
$$
is saturated, by the height formula. Complete a basis to an integral
basis of $\mathbb Z^m$. This gives by monomials some small-height
units and a list $u=(u_1,\ldots,u_d)$ such that **every nonzero**
$m'\in\mathbb Z^d$ has $h(u^{m'})/N$ tending to a strictly positive
limit. All original units are Laurent monomials in the new units.

Collect the small-height units and rational factors in a bounded
tuple of parameters. After extraction they are generic on an
irreducible variety over $\mathbb Q$. Here generic means that any
fixed proper closed subset contains only finitely many sequence
points. One can decide eventual vanishing for each polynomial by
diagonal extraction, giving a prime ideal. Use a smooth projective
model $B$ of this variety and denote the lifted parameter points by
$b_N$. They lie in the birational isomorphism open eventually.
The height for any fixed ample bundle on $B$ is $o(N)$, by writing
the lifting map in projective coordinates on a fixed open. All
nonzero rational functions in $K=\mathbb Q(B)$ therefore give
eventually nonzero rationals of height $o(N)$ at these points.
The construction includes $B$ a point.

## 2. Genericity on the product

The tuples $(b_N,u)$ are generic on $B\times\mathbb G_m^d$.
Otherwise take a relation
$$
       \sum_m c_m(b_N)u^m=0,\qquad c_m\in K^*,
$$
on an infinite subsequence with the fewest possible terms. Divide
by one term to get a sum equal to $-1$. Every remaining term has
height $O(N)$ and total absolute log valuation outside $S$ of
$o(N)$. Each has height $\gg N$ by the lattice construction. At
some fixed place in $S\cup\{\infty\}$ along a further subsequence
one term has size $\exp(\Omega(N))$. Replace its coordinate by
the sum at this one place, retaining the coordinate bases elsewhere.
The product in the classical Subspace Theorem is exponentially small.
Indeed the unchanged product has log $o(N)$ by the product formula
and clearing denominators outside $S$ costs $o(N)$ in log size.
As in Module, this forces a fixed linear relation on the remaining
terms, contradicting minimality. A single term equal to $-1$ was
already impossible by height.

Write $z=(z_{i_1},\ldots,z_{i_r})$. The tuples $(b_N,u,z)$ are
generic on the full product. A putative fixed relation would give
a polynomial in $z$ with coefficients Laurent polynomials in $u$
over $K$. A nonzero coefficient remains nonzero eventually by the
preceding argument. Substituting $z_{i_j}=q_{i_j}x_{i_j}$ therefore
contradicts [Module (2)](MODULE.md) at any fixed prime in $S$.

## 3. A squarefree polynomial over the parameter field

Let $U,Z,X$ be indeterminates corresponding to $u,z,x$.
Over $K$ write $q_{i_j}$ as the evaluation of
$Q_j=B_j U^{m_j}$ with $B_j\in K^*$. The polynomial $F_N$ is
obtained from
$$
                 F\in K[U_1^{\pm1},\ldots,U_d^{\pm1}][X]
$$
at $(b_N,u)$. It is squarefree as an $X$-polynomial over $K(U)$.
A repeated nonconstant factor over that field would specialize to
one at the generic sequence points, contradicting the assumption.
The constant case of the theorem is immediate by primitivity.

Take out the Laurent content $P\in K[U^{\pm1}]$ of $F$ in the
$X$ variables. Then $F/P$ is squarefree in the full Laurent
polynomial ring by unique factorization. Make the invertible change
$X_j=Z_j/Q_j$ there. Multiply by a Laurent monomial $U^a$ to obtain
a polynomial $G\in K[U,Z]$ not divisible by any $U_l$. Thus $G$ is
squarefree in the ordinary polynomial ring, and
$$
          G(b_N,u,z)=u^a M_N/P(b_N,u).                           \tag{3}
$$
All functions used here are fixed after extraction.

For $p\notin S$, put $e_p$ equal to the largest denominator order
at $p$ among the specialized scalar coefficients from $K$ of $P$
and $F/P$, or zero if none. Then $\sum e_p\log p=o(N)$ and
$v_p(P(b_N,u))\ge-e_p$ because $u$ consists of units there.
By choosing a coefficient of $F_N$ of order zero at $p$, primitivity
also gives $v_p(P(b_N,u))\le e_p$. Hence in (3) the total absolute
difference in valuations away from $S$, weighted by $\log p$, is
$o(N)$.

## 4. Logarithmic sections detecting repeated roots

Write $Y=(U,Z)$ with $n=d+r$ coordinates, and $y=(u,z)$. We will
use a finite list of nonzero polynomials in $K[Y]$.

* Include each coordinate, $G$ and the minimal polynomial of $\xi$
  evaluated at each $Z_j$.
* Include equations for the reduced singular locus of $G=0$ and
  successively for its reduced singular loci until empty.
* Include every nonzero iterated coordinate partial derivative of
  this list.

The second step gives the following property over an algebraic closure
of $K$. At a singular zero of $G$, two polynomials in the list vanish
with independent gradients in the $Y$ variables. Indeed the first
singular locus has codimension at least two since $G$ is squarefree in
characteristic zero. Every point lies in the smooth part of some
successive locus. At such a point generators of its defining ideal
have Jacobian rank at least two. Use finite sets of ideal generators
over $K$ throughout. If the singular locus is empty this requirement
is vacuous.

Shrink to a fixed open of $B$ and omit finitely many primes so this
property holds on reduction as well. Explicitly the failure for a
singular zero is described by finitely many polynomial equalities and
inequalities, including the vanishing of the relevant minors. Empty
constructible sets on the geometric generic fiber remain empty after
shrinking, by clearing denominators in the Nullstellensatz identities
with inverse variables for inequalities. Ensure also that all list
coefficients are regular, and each nonzero constant at the end of a
differentiation chain is a unit, on this open model. Primes outside
$S$ at which $b_N$ does not reduce into this open, together with any
fixed exclusions, have total **radical** log weight $o(N)$. Indeed
in fixed projective coordinates a homogeneous equation vanishing on
the excluded closed set but not identically on $B$ has nonzero value
of log height $o(N)$ on primitive integral representatives, after
clearing fixed denominators. We call these primes bad.

On $B\times(\mathbb P^1)^n$ take the boundary over this open given
by all listed zero sets and the coordinate infinities. Shrink the
open further to admit nonvanishing regular parameters for a rational
top form
$$
          \omega_B=\bigwedge_{k=1}^{\dim B}d\log R_k,
          \qquad R_k\in K^* .
$$
For this one may take a separating transcendence basis and remove
its zeros, poles and the degeneracy locus of the form. Use
$\omega_B=1$ in dimension zero. Include the complement of the open
in the resolution locus, taking an embedded log resolution $X$ with
reduced inverse boundary $D$, an isomorphism off the indicated closed
sets. Additional fixed exclusions in this construction are absorbed
in the same bad-prime estimate.

As in [Forest §2](FOREST.md) the sections
$$
          \omega_B\wedge d\log f_1\wedge\cdots\wedge d\log f_n
                   \in H^0(X,K_X+D)
$$
for listed functions $f_j$ are logarithmic because all the functions
are units off the boundary. We include also the sections using
$Z_j-\sigma\xi$ for conjugates of $\xi$, over a fixed splitting field.
In the frame $\omega_B\wedge dY_1\wedge\cdots\wedge dY_n$
the coefficient of a section is
$$
              \frac{\det(\partial f_i/\partial Y_j)}
                   {\prod_i f_i}.                              \tag{4}
$$
Only derivatives in $Y$ appear, since all base directions are already
used. Full product genericity makes this frame and all required
nonzero functions valid eventually at the sequence points.

For $p\notin S$, let $W_p$ be the maximum negative $p$-order in (4)
using just the rational sections. It is a nonnegative integer, since
the coordinate section has coefficient $1/\prod y_j$ and $y$ is
integral at $p$. At every good prime the following hold.

1. Any contact with the boundary gives $W_p\ge1$. For a vanishing
   listed polynomial, follow a chain of partial derivatives to a
   nonzero constant. At the last vanishing one the next derivative
   is a unit. Use this polynomial together with the other $n-1$
   coordinates in (4), omitting the differentiated coordinate.
2. If $v_p(G(b_N,y))\ge2$, then $W_p\ge2$. A unit partial of $G$
   gives this directly. Otherwise use the two equations with an
   invertible gradient minor from the singular-locus construction,
   completed by the other $n-2$ coordinates.

There is also a bound at **every** prime $p\notin S$, even a bad one.
Choose one chain of derivatives from $G$ to a nonzero constant $C\in K$.
Using the single-derivative sections in (4) successively yields
$$
              v_p(G(b_N,y))\le (\deg_Y G)W_p+v_p(C(b_N)),        \tag{5}
$$
since all other coordinate orders are nonnegative. The total
absolute log weight of the last term is $o(N)$.

## 5. The height comparison

The maximum-section lower bound of Forest §2 applies unchanged.
Use the coordinate sections at $S$, and at infinity the section with
$U_l$ and $Z_j-\xi$. The full conjugate list ensures the same choice
of the real value $\xi$ is available over each archimedean embedding
in the normalized absolute height. The unit coordinates contribute
zero in the sum over $S\cup\{\infty\}$. For the $Z$ coordinates use
the exact orders at 2 and 3 and nonnegative contributions at the
remaining primes of $S$. Together with infinity these give at least
$$
       \sum_j\big(\log q_{i_j}-\log|\xi-z_{i_j}|\big)
                         =-\sum_j\log\theta_{i_j}=o(N).
$$
Thus the lower bound on $h_{K_X+D}$ is
$\sum_{p\notin S}W_p\log p-o(N)$. On the other hand the truncated
count is at most $\sum_{p\notin S:W_p\ge1}\log p+o(N)$ by the first
contact property and the bad-prime estimate. As in Forest the fixed
proper model can be spread out so that reduction meets the resolved
boundary exactly over the downstairs closed sets, outside finitely
many primes.

Apply [Theorem A][V] to these rational points, with the pullback of
an ample bundle on the product as big bundle. Its height is $O(N)$.
The proper exceptional set is avoided eventually by genericity.
The discriminant term is zero. Taking arbitrarily small fixed
tolerances gives
$$
             \sum_{p\notin S}(W_p-1)_+\log p=o(N).              \tag{6}
$$
All good primes of order at least two in $G(b_N,y)$ have $W_p\ge2$,
so (5) and (6) bound their total order weight by $o(N)$. At bad
primes use also the radical estimate to pay the first unit of $W_p$.
This proves the analogue of (2) for $G$ away from $S$. The valuation
difference bound after (3) transfers it to $M_N$, since an order
$k\ge2$ compared with an order at most one costs at least $k/2$
in absolute difference. Together with the fixed-prime result in §1
this proves (2).

**Limit.** A supply of fresh simple primes is compatible with the
result. The theorem does not prove algebraicity of $\xi$, positive
speed or descent.

[V]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L240-L293
