# High local orders put the exponents on a short list of difference equations

**Proposed theorem.** This argument uses ordinary algebraic geometry,
determinants and elementary convergent power series over complete
nonarchimedean fields. It makes no assumption from the December
preprints. The main technical point is uniformity in the coefficients
of the exponential sum, even if their rational heights are unbounded.

Take either $(p,b)=(2,3)$ or $(3,2)$. Let $m\ge2$, $N\ge1$ and
$c_1,\ldots,c_m\in\mathbb Q_p$ with $\max|c_i|_p=1$. Put
$$
 L=\max(16,m,\lceil\log_2(2N)\rceil).
$$
There is an absolute constant $C$ such that, for
$T=L^{m^{Cm}}$, all integer tuples in $[0,N]^m$ with
$$
               v_p\left(\sum_i c_i b^{s_i}\right)\ge T
                                                                    \tag{1}
$$
lie in the union of at most $T$ affine hyperplanes of the form
$$
                  s_i-s_j=a,\qquad i\ne j,\quad a\in\mathbb Z .
$$
Zero values are included. In particular for fixed $m$ the number
of distinct finite orders of the sum is at most a power of $\log(2N)$,
uniformly in arbitrary coefficients, by merging a tied pair and
inducting on $m$. The theorem does **not** bound the largest order.

We use $|p|_p=p^{-1}$ with unnormalized integer order $v_p$. Split
$s_i=e_i+2x_i$ with $e_i\in\{0,1\}$. On a parity class consider
$$
 F(X)=\sum_{i=1}^m d_i\exp(\alpha X_i),\qquad
        d_i=c_i b^{e_i},\qquad \alpha=\log_p(b^2),
                                                                    \tag{2}
$$
where the logarithm in this formula is the local power series.
In the two cases $v_p(\alpha)$ equals 3 and 1 respectively.
Thus the series converge with norm at most one on the closed
polydisc of radius $p^{1/4}$, by $v_p(k!)\le k/(p-1)$.
At integer points (2) is the sum in (1).

## 1. The dimension reduction to be proved

Consider an irreducible affine variety $V\subset\mathbb A^m$ over
$\mathbb Q$ containing an integer point under study. Use its
projective closure to define the degree $D$ and the primitive
integer Chow polynomial $\Phi_V$, and write
$h=\log_2\|\Phi_V\|_1$, with the coefficient sum norm.
Let
$$
        P\ge \max(L,D,1+h).
$$
For this one dimension reduction, **controlled** means bounded by
$P^{m^{C_0}}$ for an absolute constant $C_0$. The constant may
increase a fixed number of times during the proof. For polynomials
over the integers we control the total degree and the **logarithm**
of the coefficient sum norm. For rational functions over $\mathbb Q$
we control both integral polynomials in a presentation as a quotient.

If any $X_i-X_j$ is constant on $V$, its value at the integer point
gives the desired equation. Otherwise we will prove the following.

* Above a controlled order threshold the integer points of $V$ in
  $[0,N]^m$ satisfying that threshold for $F$ are covered by a
  controlled number of varieties over $\mathbb Q$ of strictly smaller
  dimension, each with controlled degree and Chow height.

Only positive dimension $d=\dim V$ needs to be considered. If $V$ is
not geometrically irreducible, no $X_i-X_j$ can be constant on any
geometric component. Otherwise its algebraic constant would satisfy
one fixed irreducible rational polynomial on the full variety by
conjugacy. The rational point makes that polynomial linear.

Here are useful size conventions. A sum or product of a controlled
number of integral polynomials of controlled size remains controlled.
For rational functions first use common denominators. Determinants of
controlled size matrices are controlled as well, by first clearing
denominators and then using the factorial bound in the coefficient
sum norm. These operations over a fixed number of stages preserve our
meaning of controlled. An iteration of $m$ derivatives used below
has a separate common-denominator estimate.

### Cutting by a polynomial

We record the details of the height bound for intersection with any
controlled integral polynomial $B$ not identically zero on $V$.
The Chow polynomial here is the equation of the locus of $d+1$
ordered hyperplanes having a common point on the projective variety.
These elementary facts follow from the projective incidence variety.
Its fibers over the variety are products of hyperplanes, and after
fixing $d$ general hyperplanes their intersection with the variety
consists of $D$ distinct points in characteristic zero. Thus the
incidence image is a hypersurface irreducible over $\mathbb Q$.
Its equation has degree $D$ in each block, since with the first
$d$ blocks general it cuts the union of the $D$ distinct hyperplanes
in the final block, with multiplicity one. The latter follows also
by transversality at any one of the $D$ simple points when the last
hyperplane avoids the others. Under row operations it changes by
the $D$-th power of the determinant. Indeed a row addition preserves
the incidence locus and its scalar factor is constant in the added
parameter by invertibility for every value, and individual row
scalings give the claimed character.

With $A$ denoting $d$ hyperplane blocks and $U$ another, set
$$
       R(t)=\Phi_V(A,U+t X_0),
$$
where $X_0$ in this formula denotes the coordinate linear form at
infinity. At a simple root of $R$ its $U$-gradient is a nonzero
multiple of the corresponding projective point. Take the univariate
resultant in $t$ of $R$ and
$B^{\mathrm{hom}}(\nabla_U R)$, using the homogenization of $B$.
This is a nonzero polynomial in $A,U$, since a generic $d$-fold
hyperplane section consists of simple affine points off $B=0$.
Its size is controlled by the Sylvester determinant formula.
The Chow polynomial of each irreducible component of the affine
intersection divides that resultant. Indeed if the $A$ hyperplanes
meet the component at an affine point, choose $t$ making the last
hyperplane pass through that point. Its gradient is proportional
to the point, possibly zero, because $\Phi_V$ vanishes on the entire
linear hyperplane of final blocks through the point. This gives a
common root, and such incidence points are dense in the component's
Chow hypersurface. The case of constant $B$ is empty and can be omitted.
The affine components all have dimension $d-1$ by the principal ideal
theorem.

For clarity, a primitive integer factor of this resultant has controlled
size. If its ambient degree bound is $B_0$, substitute consecutive
powers $t^{(B_0+1)^i}$ for its variables, starting with $i=0$.
This preserves coefficients of the product and its factors separately,
and the new degree is at most $(B_0+1)^{O(m^2)}$, still controlled.
For an integral univariate polynomial, the coefficient sum norm of a
factor is at most $2^{\deg}$ times the coefficient sum norm of the
product, by the multiplicative Mahler measure and the root bound for
coefficients. Gauss's lemma applies to the primitive factors. This
also bounds the number of components by the degree of the resultant.
These arguments give the claimed size control without a choice of
arithmetic intersection normalizations.

## 2. A generic projection with bounded branches over the unit disc

Use an $m\times m$ matrix $A$ of algebraically independent entries
and coordinates
$$
                    (Z,W)=A X,\qquad |Z|=d,\quad |W|=m-d ,
$$
where the sizes here are numbers of coordinates. Write $A_i$ for
the corresponding linear forms. Use the Gauss norm on the entries
of $A$, and let $K$ be the completion of $\mathbb Q_p(A)$.
Both $A$ and $A^{-1}$ are integral there since the determinant has
norm one. Its value group is $p^{\mathbb Z}$.
For each complementary coordinate form
$$
 P_j(Z,U)=\Phi_V(A_1-Z_1X_0,\ldots,A_d-Z_dX_0,
                                        A_{d+j}-UX_0).           \tag{3}
$$
When $d=m$ there are no such polynomials and products over choices
of roots below consist of one empty choice.

Over the rational function field in $A,Z$, each $P_j$ has degree
$D$ in $U$ with $D$ simple roots, the respective $A_{d+j}$ values
on the generic section by the first $d$ hyperplanes. Its integral
coefficients are controlled, and it is primitive since the substitution
just renames the variables of each Chow block up to signs. In the
reduction modulo $p$, let $e_j$ be the total degree in $Z,U$.
The coefficient of $U^{e_j}$ is nonzero in this reduction.
Indeed invertible row operations on the $d+1$ Chow blocks act by
a determinant power, also in reduction. If the highest homogeneous
part vanished identically on the final coordinate axis for all
choices of the rows, the same would hold on every direction over
the infinite algebraic closure of the residue field. This contradicts
its definition. Also $e_j\ge1$, since a reduction constant in $Z,U$
would be a unit and (3) has an integral zero from our original point.

Use the radius
$$
                         R=p^{1/(4(m+1)D)}.
$$
In the algebra of convergent series on the closed radius-$R$ polydisc
the polynomial $P_j$ is a unit times a monic polynomial
$Q_j(Z,U)$ of degree $e_j$ in $U$. The coefficients of $U^i$ in
$Q_j$ have Gauss norm at radius $R$ at most $R^{e_j-i}$.
To see this, terms of total degree above $e_j$ in (3) have coefficient
norm at most $p^{-1}$ and total degree at most $(m+1)D$.
The coefficient of $U^{e_j}$ is a unit consisting of a norm-one
constant plus smaller terms. Divide by it. The terms above degree
$e_j$ in $U$ now have weighted norm strictly below $R^{e_j}$.
The part of degree at most $e_j$ is monic with the indicated bounds.

Here and below we use the elementary convergent division argument.
For a monic polynomial of degree $e$ with these coefficient bounds,
ordinary division, first on monomials, gives a quotient of norm at
most $R^{-e}$ times the input norm and remainder of norm at most the
input norm. This extends to convergent series by continuity. If an
extra series of norm strictly below $R^e$ is added to the divisor,
iterate division on the error, decreasing norms geometrically.
On dividing $U^e$ by this new divisor the quotient is one plus
a series of norm strictly below one. Subtracting the remainder from
$U^e$ gives the desired monic associate. This proves the assertion
over $K$ itself without a value-group extension.

At radius one all coefficients of $Q_j$ are integral, since
$R^{e_j}<p$ and the ground value group is discrete. Thus for integral
$Z$ every root of $Q_j$ has norm at most one and every integral root
of (3) is included. We deliberately allow combinations of **independent**
roots across the $j$'s. This avoids denominators from solving for all
coordinates using a single primitive element of the projection.

## 3. A lower norm bound from algebraic Wronskians

Now regard $Z$ too as independent Gauss variables and let $K_0$ be
the corresponding complete field over $K$. We prove a lower bound
$$
       \left|\sum_i d_i\exp(\alpha X_i)\right|_p\ge p^{-B_1},
             \qquad B_1\ \text{controlled},                     \tag{4}
$$
for each mixed choice of bounded roots of the $Q_j$ at this generic
point, setting $X=A^{-1}(Z,W)$. The bound is independent of the
$d_i$ apart from $\max|d_i|_p=1$.

First work algebraically with **all** choices of roots of the $P_j$,
bounded or not. Use the derivation $\partial=\partial/\partial Z_1$
fixing the other variables. For every such mixed choice,
$$
                      \partial(X_i-X_l)\ne0\quad(i\ne l).        \tag{5}
$$
For a true branch of the section by the first $d$ hyperplanes,
a nonconstant difference $L'=X_i-X_l$ together with the $d-1$
generic linear coordinates $A_2,\ldots,A_d$ is a transcendence
basis on its component. Indeed the differential of $L'$ is
nonzero generically in characteristic zero and can be completed by
generic linear forms. This proves the derivative claim on true
branches, since $Z_1,\ldots,Z_d$ are also separating coordinates.
For a mixed choice, the underlying true points for each complementary
coordinate may be chosen before the last $m-d$ rows of $A$ are varied.
Specialize the first complementary row to $L'$ and the others so the
matrix stays invertible. The reconstructed difference is then $L'$
of that first true point, with nonzero derivative. Thus the derivative
was not identically zero for the generic matrix. When $m=d$ this is
immediate from the generic inverse matrix.

For an indeterminate $u$ define
$$
 E_{0i}=1,\qquad E_{k+1,i}=\partial E_{ki}+u(\partial X_i)E_{ki},
 \qquad
 W_*(u)=\det(E_{ki})_{0\le k<m,\ 1\le i\le m}.
$$
For every fixed complex $u\ne0$ this determinant is a nonzero
algebraic function on each branch. One can specialize the independent
parameters other than $Z_1$ to generic complex constants, retaining
(5) and simplicity of the roots. Then $W_*$ is the Wronskian of the
analytic functions $\exp(u X_i)$ divided by their product. These
functions are linearly independent even over the algebraic functions
of $Z_1$. A shortest dependence, divided by one term and differentiated,
would force each remaining term to be constant. But the exponential
of a nonconstant algebraic function cannot be algebraic, since at a
pole on a compact smooth model it has an essential singularity.
The ordinary analytic Wronskian criterion follows, for example, by
taking a constant basis with distinct Taylor orders at an ordinary
point. This proves nonvanishing, simultaneously as an assertion for
each possible nonzero complex value of $u$.

We detail the size and local consequences of this algebraic
nonvanishing. Form the separable algebra
$$
 \mathcal A=\mathbb Q(A,Z)[W_1,\ldots,W_{m-d}]/(P_j(Z,W_j):j),
$$
of rank $a=D^{m-d}$, using the monomial basis of individual degrees
below $D$. The determinant of multiplication by $W_*(u)$ equals
the product over all mixed choices. Write it as
$$
                  H(A,Z,u)/H_0(A,Z)
$$
with controlled integer polynomials and nonzero denominator. Here are
details of why all sizes stay controlled.

* Multiplication by each $W_j$ uses the companion matrix of (3).
  Multiplication by $\partial W_j$ is obtained from
  $-(\partial P_j)/P'_j$ with $P'_j$ the derivative in its final
  variable and the numerator derivative taken on coefficients.
  The inverse exists by separability and has controlled size by
  Cramer's rule. These matrices and the matrix $B$ of derivatives
  of the monomial basis have a common controlled denominator.
* For a multiplication matrix $M_f$, the matrix of $\partial f$
  is $\partial M_f+[B,M_f]$, with the derivative on entries.
  Include the matrices of $\partial X_i$ in the fixed common
  denominator $R_0$. The recurrence for $E_{ki}$ then has denominator
  $R_0^k$ at step $k$, since differentiating $P/R_0^k$ uses
  $(R_0\partial P-kP\partial R_0)/R_0^{k+1}$. Numerator degrees
  grow at most linearly in $k$ times a controlled bound. Their
  logarithmic coefficient norms increase at each step by at most
  a controlled bound, using the product inequality for the coefficient
  sum norm, the current degree for a derivative, and the matrix sizes.
* Expanding the Wronskian, then the multiplication determinant, uses
  only controlled sizes. In particular $a\le P^m$, and both the
  degrees and the log norms of entries, with the common denominators
  specified above, are controlled.

Viewed as polynomials in $u$, the coefficients of the numerator
$H$ in the variables $A,Z$ have no common complex root other than
possibly zero. Their gcd is a power of $u$ up to a scalar.
Thus an integral polynomial combination of these coefficients is
$c u^k$ for an integer $c\ne0$ with $k$ and $\log_2 |c|$ controlled.
For an explicit size justification one can select at most
$1+\deg_u H$ polynomials reducing the gcd successively. Iterated
univariate Bézout gives a degree bound $(1+\deg_u H)^2$ for the
multipliers over $\mathbb Q$. Solve the resulting linear system by
minors and clear its denominator. Hence evaluation at $u=\alpha$
gives a Gauss norm of $H$ at least $p^{-B_2}$ for controlled $B_2$.
The denominator has norm at most one.

All individual branch values of $E_{ki}(\alpha)$ have norm at most
$p^{B_3}$ for controlled $B_3$. Indeed they are eigenvalues of the
multiplication matrices just estimated, and a nonzero integral
denominator polynomial in Gauss variables has norm at least two
to the negative log of its coefficient sum norm. The lower bound on
the product thus gives
$$
                   |W_*(\alpha)|_p\ge p^{-B_4}
$$
on **each** branch, with $B_4$ controlled.

For completeness the derivation on $K_0$ is bounded by one, by the
Gauss norm and quotient rule. Its extension to the field generated
by a mixed tuple has operator norm at most $p^{B_5}$ for controlled
$B_5$. To see this choose a linear combination $w$ of the $W_j$
with integer coefficients between 0 and $a^2$ separating all tuples.
The finitely many pairwise equalities exclude fewer than $a^2$
proper hyperplanes, so such a grid point exists. For rank one the
base field suffices. The characteristic polynomial of multiplication
by $w$ has controlled coefficients and nonzero discriminant of
controlled size. Thus each root and each inverse difference of
distinct roots has norm at most $p^{B_6}$ with $B_6$ controlled, by
the preceding matrix bound and the discriminant product. The element
$w$ generates the chosen field over $K_0$ by separability. Writing
an element in the power basis of $w$, its coefficients have norm
at most $p^{B_7}$ times the element norm by Vandermonde inversion,
since all conjugates over the complete field have the same norm.
The same matrix estimates bound $\partial w$, proving the operator
bound by differentiation in this basis.

At a bounded mixed tuple the local exponential series now differentiate
term by term by continuity. The vector of derivatives of orders
$0,\ldots,m-1$ of the sum in (4) equals the matrix $(E_{ki}(\alpha))$
times the vector with entries $d_i\exp(\alpha X_i)$, of maximum norm
one. The determinant lower bound and the entry upper bounds give a
controlled lower bound $p^{-B_8}$ for the derivative vector norm.
The operator bound, iterated at most $m-1$ times, proves (4).

## 4. One convergent equation on the projected coordinates

Return to the radius-$R$ algebra in §2. Impose the monic equations
$Q_j(Z,W_j)=0$ independently. This gives a finite free algebra over
the series ring in $Z$, with basis $W^\beta$, $0\le\beta_j<e_j$,
of rank $a'=\prod e_j\le a$. The division estimates give the
usual weighted norm with basis weights $R^{|\beta|}$. In particular
the image of (2), with $X=A^{-1}(Z,W)$, has norm at most one.

Let $G(Z)$ be the determinant of multiplication by this image.
Then $\|G\|_R\le1$. Indeed the entry at row $\gamma$, column $\beta$
of its matrix has norm at most $R^{|\beta|-|\gamma|}$, and these
weights cancel in every term of the determinant. At the Gauss
point of radius one the determinant is the product over the
bounded mixed tuples, so (4) gives
$$
                     \|G\|_1\ge p^{-a'B_1}.                     \tag{7}
$$
At an actual integral point $x\in V$ each complementary coordinate
of $A x$ is a root of the appropriate $Q_j$, by (3) and boundedness.
Every root of each specialized $Q_j$ is integral there. Hence
$$
                     |G(Z(x))|_p\le |F(x)|_p.                  \tag{8}
$$
The determinant product formula still holds for repeated roots at
a specialization, counting their multiplicities. It follows for
example by triangularizing multiplication in the finite algebra
after extending scalars.

Divide $G$ by a scalar of its radius-one norm. The normalized
function has a nonzero reduction polynomial in $Z$ of degree at
most $4(m+1)D a' B_1$, by $\|G\|_R\le1$ and (7). If it reduces
to a constant, (8) excludes all points of order greater than $a'B_1$.
Otherwise make an integral linear change of $Z$ of unit determinant
in absolute value so that its reduction has full degree, say $e$,
in the last coordinate. This is possible because the residue field
of $K$ is infinite. The change is used over $K$ for the determinant
estimate only. We continue to write $Z$ for the new coordinates.

Together with the $Q_j$ equations this gives the following
approximation, for all integer points $x\in V$ under consideration
with
$$
                    v_p F(x)\ge a'B_1+H .
$$
Any integral monomial in the original $X$ coordinates, evaluated
on these points, agrees to order $H$ with an integral combination
over $K$ of the columns
$$
 W^\beta Z_d^i (Z'-Z'_0)^\gamma,\qquad
 0\le\beta_j<e_j,\quad 0\le i<e,\quad |\gamma|<H,               \tag{9}
$$
after fixing the residue class of $x$ modulo $p$.
Here $Z'=(Z_1,\ldots,Z_{d-1})$ and $Z'_0$ is its value at the
chosen residue representative.

Indeed first reduce the monomial by all $Q_j$ at radius one.
The coefficients of the remainders are integral. For each
$W^\beta$ coefficient divide by the normalized $G$ at radius
one in the $Z_d$ coordinate, using the same convergent division
as §2. The integral quotient times that function vanishes to order
$H$ by (7)–(8). The remainder has degree below $e$ in $Z_d$.
Translate its integral series in $Z'$ by $Z'_0$ and truncate at
total degree $H$. The omitted terms have order at least $H$
since $|Z'(x)-Z'_0|_p\le p^{-1}$. All changes and divisions are
independent of the point within the fixed class. When $d=1$ the
empty multi-index contributes just one column per $\beta,i$.

## 5. Integral interpolation and termination

Choose $d$ original coordinates algebraically independent on $V$.
Use their monomials of total degree at most $B$, numbering
$M=\binom{B+d}{d}$. Put
$$
          H=\lceil 4(B\log_2(2N)+\log_2(2M))\rceil .
$$
Choose $B\ge m$ of controlled size large enough that
$$
              a'e\binom{H+d-2}{d-1}<M/2 .                     \tag{10}
$$
For instance $M\ge(B/d)^d$, $\log_2 M\le d\log_2(2B)$,
and $H+d\le 20 B(L+m)$ for $B\ge m$. Thus
$B=\lceil 4 a'e d^d(20(L+m))^{d-1}\rceil +m$ suffices.
Both $H$ and the threshold $a' B_1+H$ are controlled.

Every $M$-row square evaluation determinant on these points is
an ordinary integer of absolute value at most $M! N^{BM}$.
Modulo $p^H$ its columns lie in the span of fewer than $M/2$
integral columns over $K$ by (9)–(10). Expanding in the errors
therefore gives order at least $HM/2$, greater than
$\log_p(M! N^{BM})$. The determinant vanishes. This use of
the auxiliary field does not require any height bound on the
matrix entries of the linear coordinate changes.

There is consequently a nonzero integral polynomial in the chosen
independent coordinates vanishing at every selected point of the
class, and not identically on $V$. Select maximal independent rows
and columns of the integer evaluation matrix and use minors to
produce its coefficients. Their log sizes are at most
$O(M\log(2M)+BM\log(2N))$, hence controlled. The cut in §1,
applied separately in at most $p^m$ residue classes, proves
the dimension reduction.

Start with $V=\mathbb A^m$, with Chow polynomial a determinant.
At each step discard varieties with no points of interest. For
a variety with a constant difference, record the corresponding
equation and stop along that branch. Otherwise use the dimension
reduction. A zero-dimensional branch containing an integer point
already gives a constant difference. At most $m$ reductions occur
on any branch. Every one-step bound, including the branching factor,
is at most $P^{m^{C_0}}$ after increasing an absolute constant.
Iteration at most $m$ times starting with $P=O(L^3)$ therefore
keeps the thresholds and the total number of terminal equations
below $L^{m^{Cm}}$ for a sufficiently large absolute $C$. This
also absorbs the initial $2^m$ parity classes. Converting the recorded
differences back to $s_i-s_j$ proves (1).

The use of a high-order **inequality** here is important. None of the
high-order points have to be actual zeros of the local exponential
function. The integer determinant in §5 converts approximate relations
to exact algebraic equations of controlled size in the exponents.
