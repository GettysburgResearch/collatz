# Algebraic relations among several shifted cycle states

**PROPOSED, source-qualified written proof.** Use the positive primitive
cycle, \(s,p,P,\gamma,M,g\) of
[NONCONCENTRATION](NONCONCENTRATION.md). Thus
\(2^{a_i}x_{i+1}=3x_i+1\), \(P=\sum a_i\),
\(g=\gcd(P,p)\), and \(M\) counts odd states at least \(4s\).
Take \(s\to\infty\), \(M=o(p)\), and assume
\(p\ge s^{1/3-o(1)}\). The last condition follows from
[Chudnovsky's stated Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
an external preprint input we have not independently verified.
We use the two-column curve bound in NONCONCENTRATION, in particular
its ordinary Subspace Theorem dependency. We need no Vojta input.
For the power-law lower bound for \(\|d\gamma\|\) with an unspecified
finite exponent one may use the classical Baker–Wüstholz theorem
as in [ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md#why-the-finite-hypothesis-holds-for-large-minima).

Fix \(m\ge3\). Choose m shifts on each cycle with
\[
       \min_{j\ne k}\operatorname{dist}
            (h_j-h_k,(p/g)\mathbb Z)\longrightarrow\infty .       \tag{1}
\]
In particular below eightfold spread it suffices that their
pairwise cyclic distances tend to infinity. Write
\[
                 X(i)=(x_{i+h_1},\ldots,x_{i+h_m}).
\]

**The plane test.** Let F be a nonzero polynomial of bounded degree,
allowed to change with the cycle, with arbitrary complex coefficients.
If its zero set in \(\mathbb C^m\) contains no rational affine plane
of dimension two projecting onto **every coordinate pair**, then
\[
                          \#\{i:F(X(i))=0\}=o(p).                  \tag{2}
\]
Here a rational affine plane is a translate by a rational vector of
the complex span of two rational vectors. The projection requirement
means that every two coordinate functions on the plane have linearly
independent linear parts. The degree bound is fixed before the limit.
The same test holds for a common zero set of any collection of
polynomials of bounded degree.

Examples, with coefficients still allowed to vary, include the following.

* For three columns every irreducible nonlinear surface satisfies (2).
  Thus any bounded-degree relation occurring with positive density
  in three columns has an affine linear factor accounting for positive
  density along a subsequence.
* For any m, no nonconstant product of nonzero one-variable rational
  functions \(\prod_j f_j(x_{i+h_j})\) can equal a prescribed value
  on a positive proportion of dates if the degrees are bounded.
  This includes
  \(x_{i+h_1}x_{i+h_2}=x_{i+h_3}x_{i+h_4}\) for four shifts.
* The same conclusion holds for a sum
  \(\sum_j f_j(x_{i+h_j})\) if one of the rational functions
  has a finite pole, or if the functions are polynomials and the
  largest degree is at least \(m-1\).

The first example leaves a genuine gap for planes in three or more
coordinates. In particular the test alone does not rule out all
additive relations among the states.

## 1. A common scalar for return maps

Suppose the claimed estimate fails. Pass to a subsequence with a
fixed positive fraction of hits. Discard the \(o(p)\) dates where
some coordinate is marked. All remaining values are in \([s,4s)\).
Write \(\theta_j=\{(h_j-h_1)P/p\}\). By the product of the odd
equations,
\[
 \log_2 (x_{i+h_j}/x_{i+h_1})=\theta_j+n_{ij}+O(p/s)
\]
for integers \(n_{ij}\) in a bounded range. Indeed one can sum
over a shift of length at most p, with each log correction
\(O(1/s)\) and \(P/p=\gamma+O(1/s)\).
We have \(p/s=o(1)\) by [GROUPED](GROUPED.md).
Keep a positive proportion on which \(n_{ij}\) is fixed for
each j.

For **any** pair of retained dates i and \(i+t\), \(1\le t\le p\),
the total binary clocks on the m intervening words coincide.
To see this subtract the two displayed ratios at the dates and
then use the product formula on the t-step words. The difference
of any two clocks is an integer \(O(p/s)\), hence zero. Denote
the common clock by a. The map taking \(X(i)\) to \(X(i+t)\)
is the homothety
\[
              H(X)=\lambda X+2^{-a}C,\quad
              \lambda=3^t2^{-a},\qquad U=\frac{C}{2^a-3^t},       \tag{3}
\]
where C is the vector of carries and U its rational center.
The coordinates of U are ratios of odd integers.
The multiplier is positive and different from one.

## 2. Recovering algebraic invariance from a dense set

Let D bound all degrees. Write \(\mathcal P\) for the rational
polynomials in m variables of degree at most D. For a subset I
of the retained dates take the linear span over \(\mathbb Q\)
of the evaluations \(\mathrm{ev}_{X(i)}\) in \(\mathcal P^*\),
\(i\in I\). Choose a subsequence and subsets I of density
bounded below by a fixed \(\epsilon>0\), minimizing the dimension
of these spans among all such choices of subsequence and
positive-density subsets. This is possible because the dimensions
are bounded integers. Consequently any subset of I with smaller
span has size \(o(p)\), uniformly. Otherwise one could select
such a subset on another subsequence, contradicting minimality.

Let V be the common zero set of the polynomials of degree at most
D vanishing on these \(X(i)\), over \(\mathbb C\). It lies in the
zero set under consideration. Span comparisons for evaluations
remain valid over \(\mathbb C\) by rationality of the points.

Fix a sufficiently large integer T, independent of the cycle.
Group all pairs \(i,i+t\) in I with \(1\le t\le T\) by their
m intervening words. Only boundedly many patterns are possible
by the clock bound \(a\le2t+3\) in NONCONCENTRATION §2.
For a pattern, if the evaluations on its first dates span less
than those on I, discard these first dates. The total discarded
is \(o(p)\). Let \(I'\) be the rest.

For each pair still present of distance at most T, the map H in
(3) sends V into V. Indeed for every defining polynomial G of V,
\(G\circ H\) of degree at most D vanishes on all first points
of the pattern, and hence on I by the span equality. It is
therefore among the polynomials defining V.
It follows that for every \(X\in V\) the entire line
\[
                         U+z(X-U),\qquad z\in\mathbb C            \tag{4}
\]
lies in V. Each defining polynomial vanishes at the infinitely
many distinct parameters \(z=\lambda^n\), by iterating H.

## 3. There are enough centers to give a plane

There must be at least one such pair for T large since
\(|I'|\ge\epsilon p/2\). For each coordinate j we claim the
j-coordinates of the centers in (4) are not all equal.
If they were equal, all represented words in that coordinate
would fix the same rational point. As in the last case of
[NONCONCENTRATION §3](NONCONCENTRATION.md#one-common-fixed-point),
each word would then be a power of one word of length d.
For some fixed finite \(\nu\) with
\(\|d\gamma\|\gg d^{1-\nu}\), every represented t would be a
multiple of d and would satisfy \(t\ll d^\nu\), since the
endpoints are unmarked. Any T consecutive dates would contain
\(O(T^{1-1/\nu})\) members of \(I'\). The implied constant is
independent of the rational center. Taking T large enough for
\(\epsilon\) gives a contradiction.

Fix one center U. For every other center \(U'\), composition of
(4) with parameter \(-1\) at the two centers gives translation
by \(2(U'-U)\). By iteration and polynomial vanishing, V is
invariant under translation by every complex multiple of this
vector. The rational span of the center differences is contained
in no coordinate hyperplane by the preceding paragraph. Hence
it contains a rational vector v with **all** coordinates nonzero,
by avoidance of finitely many proper subspaces over an infinite
field. All translations by complex multiples of v preserve V.

For each \(i\in I'\), (4) gives
\[
           U+\mathbb C v+\mathbb C(X(i)-U)\subset V .              \tag{5}
\]
It remains to ensure that one of these planes has all the desired
projections. A failure for coordinates j,k requires
\[
              v_j(x_{i+h_k}-U_k)=v_k(x_{i+h_j}-U_j).
\]
This fixed-for-the-cycle line captures just \(o(p)\) dates by
[NONCONCENTRATION (4)](NONCONCENTRATION.md#3-a-quantitative-bound-for-curves)
and (1). The estimate there is uniform over the lines. Taking
the union over finitely many pairs still leaves a positive
proportion of choices of i. For each of them (5) is a rational
plane with all pair projections surjective. This contradicts
the hypothesis and proves (2).

## 4. Testing products and sums

A plane in \(\mathbb C^3\) is a hyperplane. A polynomial vanishing
on it has its defining linear form as a factor, proving the first
example. Conversely an arbitrary polynomial has only boundedly
many irreducible factors at bounded degree. If no linear factor
accounts for positive density along a subsequence, discarding
their hits leaves a contradiction to (2) applied to the product
of the nonlinear factors.

On a plane as in (5) the coordinates are affine forms
\(\ell_j(u,v)\) with pairwise nonproportional linear parts.
No factor \(\ell_j-c\) can be a scalar multiple of
\(\ell_k-c'\) for \(j\ne k\). Consequently any finite zero or
pole of a nonconstant \(f_j\) gives an uncancelled divisor
of the product, ruling out constancy. This proves the product
claim. Likewise a finite pole of any summand cannot cancel
in a sum.

For polynomial summands let h be the largest degree. If the sum
is constant and \(h\ge m-1\), its leading homogeneous part gives
a nontrivial linear dependence among h-th powers of at most m
pairwise nonproportional binary linear forms. Choose a basis
in which their first coefficients are nonzero. Scale each form
to \(u+c_j v\). The coefficients of the first as many monomials
as there are forms give a Vandermonde matrix on the distinct
\(c_j\)'s, with nonzero row factors \(\binom h t\). This is
impossible.

For rational functions all assertions refer to dates where the
functions are defined. Clearing denominators gives a polynomial
of bounded degree. On any proposed plane every denominator
remains a nonzero polynomial since the corresponding coordinate
is nonconstant. Thus the arguments about rational functions on
the plane apply to the cleared equation.
