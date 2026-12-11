# Simultaneous polynomial representatives at two separate finite points

**PROPOSED written theorem** using the [quotient inequality](../arithmetic/QUOTIENT.md)
and therefore the [Plücker argument](PLUCKER.md) and the qualitative
p-adic Subspace Theorem. This permits simultaneous use of the entire
linear system over the unit field, including prescribed nonzero columns.
It is an asymptotic statement for a fixed number of sequences.

Use the field, weights and hypotheses of [the support theorem](PLUCKER.md).
In particular \(K=\mathbb Q(u_1,\ldots,u_d)\) is a purely transcendental
field of stabilized unit sequences. Write \(b_j=b(u_j),\ c_j=c(u_j)\).
Let \(z=(z_1,\dots,z_n)\) be a tuple of nonzero integer sequences with
\(h_i=\lim p^{-1}\log_2|z_i|\). Let \(V\subseteq K^n\) be the row space of
their coordinate matrix, of dimension r. Equivalently, V gives all rows
satisfying every K-linear relation on z. A basis of V may be chosen with
Laurent polynomial entries. These choices remain fixed throughout.

## The statement

Take independent indeterminates \(a_1,\ldots,a_d,t\), and put
\(F=\mathbb Q(a_1,\ldots,a_d)\). For an auxiliary unbounded sequence of
positive integers N, choose integer vectors B,C with
\[
                 B_j=Nb_j+o(1),\qquad C_j=Nc_j+o(1).                \tag{1}
\]
This is simultaneous approximation. For instance, partition the unit
cube in dimension \(2d\) into congruent small cubes and subtract two
fractional vectors in the same cube among sufficiently many multiples.
As the mesh tends to zero the denominators have an unbounded subsequence,
or a fixed positive denominator works exactly and we use its multiples.
For each N embed K into \(F(t)\) by
\[
                       u_j\mapsto a_j t^{B_j}(t-1)^{C_j}.            \tag{2}
\]
Thus a fixed power of two from the original unit group becomes a rational
constant times an a-monomial times powers of t and \(t-1\), with the latter
exponent eventually zero. The assertion for a power of three interchanges
the two points. Here a power may itself vary with the original sequence,
provided its Laurent expression was fixed. The independent a's make (2)
injective even in a direction of weight zero.

Write \(V_N\) for the resulting \(F(t)\)-space in \(F(t)^n\). The
polynomial lattice
\[
                   \mathcal L_N= V_N\cap F[t]^n
\]
has an \(F[t]\)-basis of r rows \(P_i\) with
\[
             \deg (P_i)_j\le N h_j+o(N)\qquad\text{for all }i,j.     \tag{3}
\]
The error is uniform on this fixed array. In particular a generic
constant linear combination of the rows is a solution of **all** the
specialized relations by polynomials, every one nonzero, with the
individual degree bounds in (3). No determinant cost for other columns
is added to those bounds.

The distinction between two finite points is essential. For instance
there are ordinary bounded Bézout coefficients
\(2^p A+3^p B'=1\), with \(|A|\le 3^p, |B'|\le 2^p\). Sending both powers
to positive powers of the *same* variable of degrees proportional to N
would force the height-zero last slot to vanish in every polynomial
solution obeying (3).

## Row degrees and a determinant test

Set \(H_j=\lceil N h_j\rceil\) and define the shift of a nonzero row by
\[
                        s(P)=\max_j(\deg P_j-H_j).
\]
Take the degree of zero to be minus infinity. For polynomial rows, define
the leading row at shift s by the coefficients of \(t^{H_j+s}\), with
zero for negative exponents.

For any subspace \(U\subset F(t)^n\) of dimension q, its polynomial
lattice is free of rank q, by clearing denominators and using the
principal ideal domain \(F[t]\). It is saturated in \(F[t]^n\),
so the maximal minors of a lattice basis have gcd one. Indeed, if they
had a common irreducible factor, the basis rows would be dependent
modulo that factor. A combination with at least one coefficient prime to
the factor could then be divided by it in the lattice, contradicting
the basis property.

There exists a lattice basis with independent leading rows. If the
leading rows are dependent, choose a relation over F and a participating
row of maximal shift. Cancel its leading row by adding combinations of
the other participating rows multiplied by nonnegative powers of t.
This unimodular operation reduces the sum of shifts. Each shift is at
least \(-\max_j H_j\), proving termination. For such a basis \(P_i\),
\[
 s\left(\sum_i f_iP_i\right)=\max_i(\deg f_i+s(P_i)),\qquad
 \max_{|I|=q}\left(\deg\det P_I-\sum_{j\in I}H_j\right)=\sum_i s(P_i).
                                                                    \tag{4}
\]
The first equality for polynomial coefficients follows by independence.
The second follows by choosing a nonzero leading minor. We use sum zero
for the zero subspace.

## Computing the sum of shifts from a primitive wedge

Let \(W\subset K^n\) have dimension q and primitive Laurent Plücker
coordinates \(\omega_I\). At places \(v=\infty,2,3\) put
\(\alpha_v=b+c,-b,-c\), respectively, and let \(\nu_v\) be the maximum
of this linear weight on Laurent supports. Put \(h_{j,\infty}=h_j\) and
\(h_{j,2}=h_{j,3}=0\). Use the notation
\[
                 N_v(W)=\max_I\left(\nu_v(\omega_I)
                                   -\sum_{j\in I}h_{j,v}\right).
\]
Individual values depend on the Laurent unit chosen in the primitive
wedge. Their sum is invariant.

Suppose W is allowed to vary with N, with some primitive wedge supported
in a box of radius \(O(N)\) about zero. Then the sum of shifts in (4) for
its specialized lattice is
\[
                        N\sum_v N_v(W)+o(N).                         \tag{5}
\]
To see this, first work in the ring \(F[t,t^{-1},(t-1)^{-1}]\).
The specialized wedge still has gcd one there. Indeed, adjoin
\(t,t^{-1},(t-1)^{-1}\) to the original Laurent ring, replace each
\(u_j\) by (2) using the inverse substitution for \(a_j\), and localize
at all nonzero Laurent polynomials in the a's. Coprime families in
these unique factorization domains stay coprime under polynomial
extension and localization. Therefore only the minimum orders at
0 and 1 need removing to get a primitive polynomial wedge.

At zero the order of an entry is precisely the minimum of \(B\cdot e\)
over its exponent vectors e. At one it is the minimum of \(C\cdot e\).
At infinity the degree of the rational function is the maximum of
\((B+C)\cdot e\). No cancellation at an extremum is possible since
distinct e give distinct a-monomials. The minimum orders must be
subtracted from each degree. The resulting wedge differs from the minors
of any polynomial lattice basis only by a scalar in \(F^\times\), by
primitivity. This proves (5) by (4), since the error \(o(1)\) in each
component of (1) times a support radius \(O(N)\) gives \(o(N)\).
No uniform bound on the number of monomials is needed.

## A gap forces descent to the original field

Take a basis as in (4) for \(V_N\) ordered by shifts
\(s_1\le\dots\le s_r\). All shifts are \(O(N)\), since their sum is
\(O(N)\) by (5) for the fixed V and each has the stated lower bound.
Suppose \(1\le k<r\) and \(s_{k+1}>s_k+1\). Let U be the
\(F(t)\)-span of the first k rows. Their span over \(F[t]\) is exactly
its polynomial lattice, by uniqueness of expansion in the full basis.

The field \(F(t)\) equals \(K(t)\) under (2), since all the a's can
be recovered. The derivation that kills K and sends t to one is
\[
     D=\partial_t-\sum_j\left(\frac{B_j}{t}+\frac{C_j}{t-1}\right)
                                     a_j\partial_{a_j}.
\]
It preserves \(V_N\) since the linear equations defining \(V_N\) have
coefficients in K. On polynomial rows the operator \(t(t-1)D\)
raises the shift by at most one. By (4) and the gap it takes each of
the first k rows into U. Thus \(D U\subseteq U\). Choose a basis of U
with a k-column identity minor. Differentiating it gives rows in U
with zeros in those k columns, so they vanish. In characteristic zero
the constants of \(K(t)\) for this derivation are K. Hence U is the
specialization of some \(W\subseteq V\) defined over K.

We need a degree bound on W, since (5) will be used with varying W.
Use a fixed Laurent matrix of equations for V. The polynomial rows of
shift at most \(s_k\) in \(V_N\) have \(O(N)\) unknown coefficients over F.
After clearing t and \(t-1\) denominators in the specialized equations,
coefficient comparison gives a homogeneous linear system whose entries
are Laurent polynomials in the a's of **bounded** support, independent
of N. This follows because the original defining matrix is fixed.
Only the t degrees, number of equations and rational coefficients can
grow. By Cramer's rule, a basis of the solution space over F can be
chosen with Laurent coefficients supported in a box of radius \(O(N)\),
by multiplying through by a maximal nonzero pivot determinant. By (4)
the span of those solutions over \(F(t)\) is U. Take any k independent
ones and their wedge. Its entries are polynomials in t with Laurent
coefficients in that same order of box.

Substitute \(a_j=u_j t^{-B_j}(t-1)^{-C_j}\). The wedge is proportional
over \(K(t)\) to a wedge over K by the descent just proved. Evaluate t at
a rational point other than zero or one where a nonzero entry stays
nonzero. This gives Laurent coordinates for W with support radius
\(O(N)\) in u. Dividing by their common gcd and translating by a common
monomial preserves this order of bound. Indeed the coordinatewise
support widths add under multiplication, also for the union of
supports when a common factor is multiplied into a family. This
verifies the hypothesis of (5).

## Excluding a large positive shift

The [quotient inequality](../arithmetic/QUOTIENT.md) gives
\[
                    \sum_v N_v(V)\le \sum_v N_v(W)
                    \qquad (W\subseteq V).
\]
For \(W=0\) this is the original Plücker estimate. Apply it also at each
gap above. By (5) for V and the descended W,
\[
                        s_{k+1}+\dots+s_r\le o(N).
\]
The argument takes N fixed when applying the arithmetic inequality.
Its bound is exact for **every** subspace over K and the subsequent
approximation errors are controlled by the support estimate just proved.

If \(s_r\ge\epsilon N\) for a fixed \(\epsilon>0\) infinitely often,
take the last gap greater than one, or use \(k=0\) if there is no gap.
On a subsequence k is fixed. All remaining shifts are then at least
\(\epsilon N-r\), violating this inequality. Thus \(s_r\le o(N)\),
which proves (3).

## Retaining individual heights, and units at the two points

One can require a single assignment \(P\in\mathcal L_N\) with
\[
              \deg P_j=N h_j+o(N)\qquad(1\le j\le n).
\]
Whenever the actual \(z_j\) has normalized 2-valuation tending to zero,
we may simultaneously require \(P_j(0)\ne0\). Whenever the normalized
3-valuation tends to zero, we may require \(P_j(1)\ne0\).

At a place v where the upper budget of a particular j is attained,
some maximizing basis in \(N_v(V)\) contains j. Otherwise express
\(z_j\) using a maximizing basis by Cramer's rule. Each nonzero
coefficient is a ratio of two primitive minors up to sign. The strict
loss under replacement gives an upper cost strictly below the attained
budget for each summand, by the
[valuation estimate](../arithmetic/LOWER_RANK.md#two-facts-about-a-fixed-field-of-units).
This is impossible. The assertion also holds for a budget attained
only as a limsup.

At zero and at one such a basis has a specialized primitive polynomial
minor of order zero, since the errors for the fixed primitive wedge
in (1) are \(o(1)\) and orders are integers. Thus some lattice basis
row has its j-th entry nonzero at the specified point. At infinity
the chosen basis has shifted determinant degree at least
\(\sum_i s_i-O(1)\), by the same fixed-wedge estimate and rounding of
the \(H_j\). One permutation of the determinant therefore has product
degree at least that bound plus the sum of its column budgets \(H_j\).
All slots satisfy the shift bound, so in particular some row i has
\(\deg(P_i)_j\ge H_j+s_i-O(1)\).

Put \(M=\max(0,s_r)=o(N)\). Combine all the rows by independent
polynomial coefficients of respective degrees at most \(M-s_i\).
The possible nonvanishing at each specified finite point is preserved
by a generic such choice. For each j the maximum possible degree is
between \(H_j+M-O(1)\) and \(H_j+M\), and a generic choice attains it.
All these choices exclude only a finite union of proper linear
subspaces over the infinite field F, giving the claimed assignment.

## Status and limit

The variable N is auxiliary and is chosen after stabilization of the
original arithmetic sequences. These representatives obey the
specialized *linear* equations. Products of representatives need not
represent products of the original sequences. They do not supply
polynomial solutions to every nonlinear relation, or a uniform result
as the number of marked states grows.
