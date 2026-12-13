# Near cancellation of a bounded number of rational powers

**PROPOSED written theorem.** This note proves a polynomial bound on
the required precision exponent as a function of the saving parameter,
for a fixed number of terms. The threshold height and the implied
constant in the counting bound are allowed arbitrary dependence on that
parameter. This distinction is important for the application to
iterated differences.

We use the uniform o-minimal parameterization theorem and elementary
properties of algebraic curves. The proof of the precision bound is
given here. The fixed-parameter comparison is
[PR 234, FEW_SUMS §1](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/waves/FEW_SUMS.md),
which uses Habegger's theorem for points near definable sets.

## 1. Statement

Fix an irrational \(\alpha\) satisfying
\(\|n\alpha\|\ge c |n|^{-B}\) for integers \(n\ne0\), with
\(c>0,B\ge1\). Fix \(d>1\), \(F\ge1\) and a positive integer R.
For an integer pair \(z=(p,q)\) write
\[
          \ell(z)=p\alpha-q,\qquad \lambda(z)=d^{\ell(z)}.
\]
For \(r\le R\) take \(z_0=(0,0)\), \(|z_i|_\infty\le H\) and
\(|\ell(z_i)|\le F\). Let \(0<\tau<1\) and \(A\ge1\).
There are constants C and K depending only on the fixed data
such that for all sufficiently large H and any real coefficients
\(|c_i|\le1\) the conditions
\[
 \left|\sum_{i=0}^r c_i\lambda(z_i)\right|
          \le H^{-C(A+1/\tau)^K},\qquad
 \min_{\varnothing\ne J\subsetneq\{0,\ldots,r\}}
       \left|\sum_{i\in J} c_i\lambda(z_i)\right|\ge H^{-A}          \tag{1}
\]
hold for \(O_{A,\tau}(H^\tau)\) tuples. The threshold for H
can depend also on A and \(\tau\). Dependence on the fixed data is
implicit throughout. We assume \(r\ge1\) in (1).

**Consequence for signed supports.** For each sufficiently large H
there is a symmetric set \(\mathcal E\subset\mathbb Z^2\), containing
zero, of size \(O_\tau(H^\tau)\) with the following property. Let
\(Z\) be a signed list of at most R integer pairs satisfying the
same size and \(\ell\) bounds, with no prescribed initial pair.
For the signed sum write
\(s(Z)=\sum_{z\in Z}\varepsilon_z\lambda(z)\).
If
\[
                         |s(Z)|\le H^{-C'\tau^{-K'}},              \tag{2}
\]
its terms can be partitioned into groups of at least two terms
such that all pairwise displacements in a group belong to
\(\mathcal E\). Moreover every group of size two consists of
identical pairs with opposite signs. The constants \(C',K'\)
again use only the fixed data.

To see this, use (1) with \(2H,2F\) after dividing by the first
monomial of any sublist. For a list of size two, a sufficiently
small sum forces an opposite identical pair by the type bound and
the mean value theorem. For each successive size j use (1) with
the proper-subsum exponent larger by a fixed constant than the
precision already sufficient for all smaller sizes. Increase the
new precision to absorb the bounded normalization factors and
the replacement of H by \(2H\). If any proper subsum is smaller
than the threshold, both it and its complement meet the earlier
precision requirement, so split and recurse. Otherwise put all
pairwise displacements of the possible normalized configurations
into \(\mathcal E\). There are only boundedly many choices of
sizes and signs. This finite recursion in polynomials in
\(1/\tau\) proves the assertion.

We call a signed list clean when every displacement between
distinct occurrences avoids \(\mathcal E\). In particular it has
no repeated points. If a difference of two clean lists satisfies
(2), the groups can only be pairs across the two lists. Thus the
two lists agree as signed multisets, as long as their combined
size is at most R. This applies to translates which stay in the
prescribed box, since cleanliness is translation invariant.

## 2. A lower bound on algebraic arcs

We keep track of polynomial dependence in the **exponents** of H.
All degrees and exponents are fixed before H grows. Write
\(P(\cdot)\) for a positive polynomial with nonnegative coefficients,
which may change from line to line. Its degree and coefficients
depend only on the fixed data and fixed ambient dimension. Constants
outside powers of H, including bounds on numbers of intervals in a
partition, can depend on every fixed exponent and degree.

Here are conventions for arcs. In a fixed ambient dimension n
take a real analytic arc on an algebraic curve that is cut out
locally by \(n-1\) equations of degree at most D with independent
gradients. A coordinate t is a parameter, with invertible
Jacobian in the other coordinates. We allow real coefficients
depending on H. Rational functions along the arc are given by
quotients of polynomials in the ambient coordinates, with no poles
along the arc. We only need affine forms and rational functions
of degree bounded in numerator and denominator by a parameter J.
We use these facts.

* Differentiation in t of a rational function costs at most
  \(O_n(D+J)\) in degree by implicit differentiation and Cramer's
  rule. Each connected arc lies on one complex irreducible curve
  of degree at most \(D^{n-1}\), by independence of the gradients,
  analytic continuation and Bézout's bound for the degrees of
  components. Use degree one when the curve is a line.
* An affine function a and a rational function b of degree J
  on that arc satisfy a nonzero polynomial relation of degree
  \(P(D+J)\). Indeed on the complete smooth model the polar
  degree of a quotient of two degree-J homogeneous forms is
  at most \(JD^{n-1}\), by intersecting the denominator with
  the curve. Homogenize both polynomials to equal degree first.
  Monomials of total degree at most m in a and b have a common
  pole divisor of degree \(\le m(1+J)D^{n-1}\). Functions with
  these poles have dimension at most that degree plus one, by
  evaluation at sufficiently many distinct regular points.
  Choosing m slightly larger than \(2(1+J)D^{n-1}\) suffices.
* The arcs used below are from definable graphs with fixed degree
  bounds and variable coefficients. The partition of an interval
  into intervals of monotonicity for the functions used below has
  bounded size, uniformly in these coefficients. The same holds
  for their derivatives and threshold tests. We use ordinary
  o-minimal cell decomposition and monotonicity in
  \(\mathbb R_{\rm an}\). Exponentials occur only on bounded
  arguments. For the algebraic branches one may enumerate the
  finitely many nonsingular solutions in the other coordinates
  at fixed t in lexicographic order. Cell decomposition gives
  the analytic branches over open subintervals, with boundedly
  many endpoints. A continuous branch can switch its label only
  at these endpoints, since distinct nonsingular roots cannot
  coincide on an open subinterval.

First suppose a real polynomial \(Q(X,Y)\) has total degree at
most m and largest absolute coefficient one. On any interval I
of length \(0<\rho\le1\) contained in a fixed bounded interval,
\[
              \sup_I |Q(x,e^{-x})|\gg_m \rho^{(m+1)^2}.            \tag{3}
\]
Indeed the functions \(x^a e^{-b x}\), \(a,b\ge0,\ a+b\le m\),
form a fundamental set of solutions of the constant coefficient
equation with characteristic roots \(-b\) and multiplicities
\(m-b+1\). Their Wronskian is invertible everywhere. If there are
M such functions, at the midpoint some derivative of order
less than M is bounded away from zero uniformly by compactness.
After rescaling the interval to unit length, the Taylor polynomial
through degree \(M-1\) has sup norm \(\gg_m\rho^{M-1}\) by
equivalence of norms. The error is \(O_m(\rho^M)\). This yields
(3) first for sufficiently short intervals and then for all
the stated lengths by taking subintervals.

**Separated arc estimate.** Let \(u_i\) be bounded real affine
functions along such an arc and \(b_i\) rational functions of
degree at most J. On an interval of length at least \(H^{-L}\)
and at most 2, assume
\[
 H^{-A}\le |b_i|\le H^A,\qquad
             |u_i'-u_j'|\ge H^{-W}\quad(i\ne j).
\]
For a bounded number of terms, with a fixed bound on the \(u_i\),
\[
        \sup\left|\sum_i b_i e^{u_i}\right|
                  \ge H^{-P(A+W+L+D+J+1)}.                         \tag{4}
\]
All exponents here and below may be taken at least one.
The proof is by induction on the number of terms. One term is
immediate. Divide the sum by \(b_1 e^{u_1}\) and differentiate.
The new sum has terms indexed by \(i>1\), with
\[
        z_i=u_i-u_1,\quad r_i=b_i/b_1,\quad
        d_i=r_i'+z_i' r_i,\qquad \sum_{i>1}d_i e^{z_i}.             \tag{5}
\]
Pairwise derivative differences of the remaining exponents retain
their lower bound. We claim there is a common subinterval of
length at least \(H^{-L-2}\) on which all \(|d_i|\) lie between
\(H^{-K}\) and \(H^K\), with K a polynomial of the allowed kind.

Indeed \(\int |d_i|\ll H^{2A}\) by bounded variation of the
bounded \(z_i\) and of \(r_i/H^{2A}\) on boundedly many monotone
pieces. For the lower bound, if \(|d_i|<H^{-K}\) throughout
any interval of length \(H^{-L-3}\), then \(r_i e^{z_i}\)
varies by \(O(H^{-K})\). Divide \(r_i\) by one value of that
product, of magnitude \(\gg H^{-2A}\). This rational function
differs from \(e^{-z_i}\) by \(O(H^{-K+2A})\) there. Since
\(|z_i'|\ge H^{-W}\), the argument covers an interval of length
at least \(H^{-L-3-W}\). Apply the polynomial relation above
to this rational function and \(z_i\), normalizing its largest
coefficient to one. The mean value theorem and (3) contradict
each other for
\(K>2A+(L+3+W)(m+1)^2+2\), where \(m=P(D+J)\)
bounds the degree of the relation. Taking also
\(K>2A+L+3\), the two bad sets for all terms have total length
\(O(H^{-L-3})\) by boundedly many components and the integral
bound.

If the original sum had sup norm at most \(H^{-M}\), the
normalized sum after division would have sup norm
\(O(H^{-M+A})\). Its derivative in (5) has integral of its
absolute value \(O(H^{-M+A})\) by the same monotonicity
argument. Discard also the set on which that derivative exceeds
\(H^{-M+A+L+3}\) in magnitude. The remaining set still contains
an interval of length at least \(H^{-L-2}\), by the uniform bound
on the number of components. This proves the claim about
\(d_i\) and gives the derivative upper bound there as well.
The induction hypothesis applied on this interval contradicts
that upper bound for M a sufficiently large polynomial in the
original parameters. The number of induction steps is fixed.
This proves (4).

**Arc estimate allowing clusters.** Now suppose the \(b_i\)
are constants of absolute value at most one, \(u_0=0\),
and every nonempty proper subsum has absolute value at least
\(H^{-A}\) throughout the arc. Suppose at least one \(u_i\)
has \(|u_i'|\ge H^{-W}\) throughout the interval. Then (4)
still holds, with \(J=1\).
To see this, take thresholds \(V_0>W+1\) and
\(V_{j+1}=P_*(V_j+A+D+L+1)\) with \(P_*\) sufficiently
large as specified below. Use one more gap than there are pairs
of terms. By cutting at threshold tests on the absolute
derivative differences, take a subinterval of length
\(\ge H^{-L-1}\) on which all these comparisons are fixed.
Some gap has no derivative difference strictly between
\(H^{-V_{j+1}}\) and \(H^{-V_j}\). Group indices whose
derivative differences are at most \(H^{-V_{j+1}}\).
This is an equivalence relation by the gap and the triangle
inequality. There are at least two classes, by the hypothesis
on \(u_i'\) and the zero exponent.

In each class choose one representative. Replace all differences
of exponents from it by their values at one fixed parameter of
the interval. The error in the sum is \(O(H^{-V_{j+1}})\).
Each resulting coefficient has magnitude \(\gg H^{-A}\) by
the proper-subsum bound, and is bounded above. Apply (4) with
\(W=V_j\), enlarged exponents \(A+1,L+1\), and constant
coefficients. Choose \(P_*\) larger than all the resulting
polynomials plus two. The lower bound dominates the replacement
error. Since the number of thresholds is fixed, this proves
the claimed polynomial dependence.

## 3. Integer points near lower dimensional sets

We recall precisely the quantitative aspect of the determinant
argument we will need. Let Z vary in any fixed definable family
of subsets of \([-1,1]^j\) of dimension less than j. For
\(0<\epsilon<1\) there is a degree bound \(D_0\) and precision
exponent \(L_0\), both polynomially bounded in \(1/\epsilon\)
with coefficients depending only on j, such that points of
\(H^{-1}\mathbb Z^j\) in the box within \(H^{-L_0}\) of Z
lie on \(O_\epsilon(H^\epsilon)\) nonzero real polynomial zero
sets of degree at most \(D_0\). Here H is an integer. The implied
constant and height threshold can depend on the definable family.

Use [Bhardwaj and van den Dries, Corollary 7.2](https://arxiv.org/pdf/2010.14046#page=21)
to parameterize Z by boundedly many maps from open unit cubes
of dimension at most \(j-1\) with derivatives through order b
bounded by one. The cited result gives uniformity in the family.
When \(j=1\), uniform finiteness gives the assertion immediately.
For \(j\ge2\), use the M monomials of degree at most \(D_0\)
in j coordinates. Take
\(b\asymp_j D_0^{j/(j-1)}\)
with a sufficiently small leading constant so that the number
of monomials of degree less than b in \(j-1\) variables is
at most \(M/2\). Cut the parameter cube into cubes of side at
most \(H^{-\epsilon/j}\), with \(O(H^\epsilon)\) cubes.
Take \(D_0=\lceil C_j \epsilon^{-(j-1)}\rceil\) large
enough to have \(b\epsilon/j>3D_0\), and
\(L_0=4D_0\).

On each cube the M monomial values at nearby grid points
differ by \(O_{D_0}(H^{-3D_0})\) from a vector of Taylor
polynomials of degree less than b in the parameter, by Taylor's
theorem on the cube and the grid point tolerance. Those
polynomial vectors lie in a fixed subspace of dimension at most
\(M/2\). Any M-row determinant of the grid point vectors is
therefore \(O_{D_0}(H^{-3D_0 M/2})\), by multilinearity.
The denominator divides \(H^{D_0 M}\), so the determinant
vanishes for large H. Each cube thus yields one polynomial as
claimed. The argument allows points at the boundary of the
parameterized set by slightly enlarging the distance bound.

## 4. Reduction of dimension

Take integer H by rounding up and enlarging the precision
exponent if needed. Write the variables \((z_i/H)_{1\le i\le r}\)
as a vector of length \(n=2r\), in \([-1,1]^n\). The exponents
\(u_i=(\ln d)\ell(z_i)\) are affine in these coordinates,
bounded at all points of interest. The box, the exponent bounds
and the inequalities (1) define a set T in a fixed definable
family. The parameters include H and all thresholds. We use
restricted exponentials on the bounded range of the \(u_i\).

Suppose we are counting on a locus of \(n-j\) polynomial
equations with independent gradients, degrees at most D,
starting with no equations and \(j=n\). For \(j=0\) the
number is bounded by Bézout. For \(j>0\), choose j coordinates
on which projection is a local diffeomorphism, using all
possible choices. Work where the complementary Jacobian minor
is nonzero. Projection fibres there are finite with a uniform
bound by Bézout. Over open cells in the projection the locus
is covered by boundedly many analytic graphs, by cell
decomposition and the implicit function theorem. The number
of these graphs is uniform for any fixed degree bound.
Projections in remaining cells are already in definable sets
of dimension less than j.

For one graph consider T in its projection coordinates. On the
part where all partial derivatives of every \(u_i\) have absolute
value at most \(H^{-W}\), with \(W=B+3\), there are only boundedly
many grid points of the original locus. Indeed, parameterize this
part of the projection using the same uniform theorem as in §3
with first derivatives bounded. The image of any two parameter
points can be joined by the image of the parameter segment, of
bounded length inside this part. Thus each \(u_i\) varies by
\(O(H^{-W})\) on each such image. Distinct integer tuples force
a difference of order at least \(H^{-B}\) in some \(u_i\) by
the finite type assumption, including the trivial case of
equal p and different q.

On the remaining part specify one derivative with magnitude
greater than \(H^{-W}\). Take
\(\epsilon=\tau/(2n)\) and \(D_0,L_0\) from §3, using the
largest bounds needed for dimensions up to n. A ball of radius
\(H^{-L_0}\) inside this part is impossible. Along a segment
of length \(H^{-L_0}\) in the specified coordinate the graph
is an arc of the form in §2, with the other \(j-1\) projection
coordinates held constant. Apply the clustered arc estimate.
It contradicts (1) if its precision exponent exceeds
\(P(A+W+L_0+D+1)\). All points of this part are consequently
within \(H^{-L_0}\) of a definable boundary of dimension less
than j.

Apply §3 to all these boundaries and the earlier lower dimensional
cells. Lift each resulting polynomial in the projection coordinates
to the ambient space. At any counted point it vanishes, and some
derivative of it, possibly of order zero, vanishes there with
nonzero gradient in the projection coordinates. This follows
by taking one fewer derivative than the least order of a nonzero
Taylor coefficient, along a suitable multi-index. Add the
equation for that vanishing derivative, branching over all
choices. It gives an independent gradient because the projection
is a local diffeomorphism. The new degree bound is
\(\max(D,D_0)\). This finishes the dimension reduction.

At most n iterations cost \(O(H^{n\epsilon})\) choices, with
bounded contributions from the low-gradient parts at each
stage. All applications of §3 are uniform since polynomials of
bounded degree with arbitrary real coefficients belong to one
definable family. The degrees and \(L_0\) are polynomially bounded
in \(1/\tau\). Section 2 therefore requires only precision
\(C(A+1/\tau)^K\) as stated. This proves (1).
