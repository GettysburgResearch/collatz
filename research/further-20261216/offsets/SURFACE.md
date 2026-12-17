# A surface with additional independent coordinates

**Proposed written theorem.** Assume rational-point truncated Vojta as in
[Triples](TRIPLES.md). On simple positive odd trajectories use the weights
of [Hilbert §1](HILBERT.md), with a fixed list of comparable dates, last
date N, fixed or varying odd launch X, and \(\log X=o(N)\).
Write \(Y_i=2^{A_{n_i}}x_{n_i}/(3^{n_i}X)\) and \(M_i=1-Y_i\).
Suppose that a subset of the dates, called the core, has coordinates
generic on an irreducible surface over \(\mathbb Q\). Let J index all
remaining dates. Assume the \(Y_a\) for \(a\in J\) are algebraically
independent over the rational function field F of the core in the
field of sampled sequences, so the joint locus is a product.

Then the primes occurring to odd order in the product of the offsets at
**all** these dates have total binary log weight \(\gg N\), provided
that the following conditions hold.

* The terminal date is in the core and every pair of core coordinates
  is generic in the plane.
* If J is empty, the product of the core \(M_i\) is not a square in F.
  This is automatic for an odd number of core dates, by the real sign.

There is no nonsquareness condition when J is nonempty.

We prove the stronger necessary condition that negligible weight forces
every consecutive ratio of **core** dates to be at most .587 in the limit.
The proof uses the argument of Hilbert with a different justification for
the comparison of dimensions. The square root of the core product alone
may generate a varying field with large discriminant. We use differential
determinants on a fixed algebraic surface instead of applying the Subspace
Theorem in those varying fields.

## 1. The determinant inequality on the surface

Take a subsequence or a nonprincipal ultrafilter throughout. Divide
log heights, logs of absolute values and orders at two by
\(H_*=\gamma N\), \(\gamma=\log_2 3\), before taking limits.
In the rest of this proof lower-case h and local heights in sums denote
these limiting weights unless stated otherwise. Thus
\[
  h(Y_i)=L_i,\quad v_2(Y_i)=K_i\ge L_i/\gamma,\qquad
  -\log_2|Y_j-Y_i|=m_{ij}\quad (i<j).
\]
Here and below \(v_2\) on the left also denotes normalized limiting order.
The three-adic log absolute values of \(Y_i\) have weights \(L_i\).
Their real log absolute values, and those of \(M_i\), have weight zero.
The total denominator weights away from two and three are zero.
The prime orders of \(M_i\) and of the corresponding offset agree outside
\(6X\). Primes dividing \(6X\) have total truncated weight zero.

Put \(P=\prod_{i\text{ in core}} M_i\in F\). Assume the primes of odd
order in \(P\prod_{a\in J}M_a\) have weight zero. Write
\[
         l=\sum_{a\in J}L_a,\qquad k=\sum_{a\in J}K_a,\qquad
                        \delta=k-l/2\ge0 .
\]
If J is nonempty, \(\delta>0\) and P is not a square times a constant
in F. Otherwise the product of the \(M_a\) for \(a\in J\) has negligible
odd support, hence its radical away from \(6X\) has weight at most
\(l/2\). Vojta on the product of the corresponding projective lines
with boundary \(0,1,\infty\) in each factor gives lower bound k for
this radical, since the contacts with zero together cost at most
\(l-k\) and the poles have negligible truncated count. This is impossible.

Generic rational points make F regular over \(\mathbb Q\).
First suppose the quadratic extension \(E=F(U),\ U^2=P\), is regular
too. The sole remaining case is J empty and \(P=cV^2\) with
\(c\in\mathbb Q^*\) nonsquare, \(V\in F\), since new algebraic constants
in E would generate a quadratic number field. We treat that case in §7.

Let W be a smooth projective resolution of the compactified core on
which all coordinates are morphisms to the projective line. Write D
for the reduced union of their pole divisors and B for the reduced sum
of prime divisors outside D where P has odd order. Add an auxiliary
reduced divisor A disjoint in components from D and B. Arrange simple
normal crossings of their union by resolution, always recomputing D
and B on the resulting model. Include in the union all zeros and poles
of the \(Y_i,M_i,Y_j-Y_i\) from the core. The auxiliary support can be
enlarged by any fixed finite list of nonzero rational functions. We
can ensure that the components of B are mutually disjoint, even
geometrically. At an intersection outside D of two such components,
blow up the point. The exceptional order of P is even, since any
other component of the divisor of P has already been separated at
that point by normal crossings. Over D every exceptional component
belongs to D.

The generic samples lift generically to W with ample height \(O(H_*)\)
before normalization by a rational inverse on an open set.
Let \(S=\{2,3,\infty\}\), and write \(\lambda_C(S)\) for the sum at S
of local heights of a divisor C. Apply Vojta to
\(W\times\prod_{a\in J}\mathbb P^1_a\) with boundary given by \(D+B+A\)
and \(Y_a=0,1,\infty\) in each additional factor. The points are generic by the independence hypothesis.
We obtain
\[
 \boxed{\quad h(K_W+D+B/2)+\lambda_{B/2+A}(S)\le-\delta .\quad}  \tag{1}
\]
Indeed the pole counts are negligible, and the combined count at
\(Y_a=0\) for \(a\in J\) is at most \(l-k\). The count at A costs at most
\(h(A)-\lambda_A(S)\). For nearly every remaining prime the order of
contact with B plus the sum of orders of contact with \(Y_a=1\) is even, since
the divisor of P away from D agrees with B modulo two. Thus the
truncated count of their union costs at most
\((h(B)-\lambda_B(S)+l)/2\). Here “nearly every” discards primes of
negligible total truncated weight, including all of bad reduction of the
fixed models, all primes of denominator contact, and the odd support
in the assumption. The ordinary local heights of effective divisors
are bounded below up to summable constants. The left side of Vojta
before subtracting these costs is \(h(K_W+D+B+A)+l\), giving (1).
All tolerances in Vojta may be sent to zero after taking the limits.

## 2. Measuring differential tensors

Here are precise conventions for the local estimates. At a point of
the smooth model take local étale coordinates \(x_1,x_2\), using local
equations for the components of the boundary through the point.
The following frames of differentials will be used:
\[
        e_i=x_i^{-\beta_i}dx_i,\qquad
 \begin{array}{c|cccc}
        & D & B & A & \text{other}\\ \hline
   v\notin S & 1& 1/2&0&0\\
   v\in S    & 1& 1  &1&0 .
 \end{array}                                                       \tag{2}
\]
The half power uses a local square root. Equivalently at an ordinary
prime outside S take ordinary differentials in the coordinate
\(\sqrt{x_i}\) along B, retaining logarithmic differentials along D.
Local square roots of units, and the harmless factors two, are allowed.
For places in S all indicated boundary directions are logarithmic.
These are local frames for calculations and do not require a global
choice of roots.

At a place v, the vanishing of a tensor means the minimum of
\(-\log_2|c|_v\) over its coefficients in this frame, at the sampled
point. In these local definitions logs are unnormalized before summing
and taking limits. Use ordinary extensions of the absolute value
to algebraic numbers. At good finite primes choose charts containing
the reduction, and at every remaining place take charts on compact
subsets where local units and inverse transition matrices stay bounded.
The valuations of tensors are unchanged up to summable bounded errors
on changing these choices. Indeed new equations for the same divisor
differ by a unit, and
\[
 (ux)^{-\beta}d(ux)=u^{1-\beta}x^{-\beta}dx
                      +u^{-\beta}x^{1-\beta}du.
\]
The matrices in both directions are integral and bounded in these
charts. The same holds for the ordinary directions. One may use finite
étale charts separating geometric components or make a finite constant
extension for the charts and average over its places. Outside a fixed
finite set all these comparisons hold over integral models. At a fixed
place the bounded comparisons follow from the usual local description
of Weil functions on a projective variety, or by a finite cover of
the compact set of local points by smaller coordinate neighborhoods.
We use only finitely many functions, derivatives and charts in each
application.

Write \(d(T)\) for the limit of the sum of these vanishings, divided
by \(H_*\), for a nonzero tensor T rational over F. It exists along
the ultrafilter and is finite by the height bound for evaluations of
fixed rational functions, since changes to the displayed frames are
algebraic of fixed degree. Multiplication by a nonzero rational function
does not change d, by the product formula. The same convention applies
to a tensor equal to a rational tensor times U, since
\(\log|U|_v=\frac12\log|P|_v\). In particular signs of U at the
individual places can be chosen freely. Tensor products add the
vanishings, and contraction by alternating or symmetric projection
can only increase them, with bounded errors. For any nonzero
rational two-form \(\eta\), (2) gives
\[
                 d(\eta)=h(K_W+D+B/2)+\lambda_{B/2+A}(S)
                             \le -\delta.                        \tag{3}
\]
This is the local definition of the height of a line bundle using a
rational section. The extra logarithmic directions at S give exactly
the extra local heights.

We will prove the following assertion in §§4–6:
\[
            d(\omega)\le0\qquad (0\ne\omega\in\Omega^1_{F/\mathbb Q}).
                                                                    \tag{4}
\]
It implies that **every rational covariant tensor has nonpositive d**.
To see this, if antisymmetrizing any pair of indices gives a nonzero
tensor, remove that determinant factor and induct on the remaining
number of indices, using (3). Otherwise the tensor is symmetric.
View it as a binary form. At each sample factor it into linear forms
over the algebraic numbers, retaining multiplicities. The degree of
the product is the sum of the degrees of the factors. For this last
calculation take all places of a splitting field with local-degree
weights divided by the field degree. The equality at finite places
is the Gauss norm identity, and at infinity the norm of a product
of a fixed number of binary forms is comparable to the product of
their norms, by compactness after normalization. Scalars have total
log zero. The degrees of individual factors can equivalently be
computed at each sample before taking limits. For two nonproportional
factors the sum of degrees is at most the determinant degree up to
bounded errors, by taking their wedge. If no factor occurs more than
half the time, duplicate the multiset and pair all factors into
nonproportional pairs. Such a pairing exists by ordering equal
factors consecutively and shifting by half the doubled length.
Otherwise pair all the nonmajority factors to copies of the majority
factor. The latter is defined over F up to scalar by uniqueness, so
the remaining copies have nonpositive degree by (4). The factor
multiplicities and the identified majority line persist at generic
samples, by factoring over the algebraic closure of F and excluding
the specializations at which distinct roots coincide or leading
coefficients vanish. This proves the assertion. It also applies
after multiplying any rational tensor by U.

## 3. A differential determinant and the spacing inequality

We first deduce the result assuming (4). For functions
\(g_1,\ldots,g_n\in E\) independent over \(\mathbb Q\), form the rows
of their derivatives in two separating coordinates. Order the rows
by total differential order, starting at zero. The span over E
eventually has rank n. Indeed a shortest nonzero column relation
annihilating every derivative row, normalized to have a coefficient
one, differentiates to a shorter such relation unless all coefficients
are constants. The common constants are \(\mathbb Q\), by characteristic
zero and the regularity of E.

Take the list of orders \(j_1,\ldots,j_n\) where the successive ranks
increase, with repetitions for the increases within one order.
The determinants made from one row of order \(j_i\) at each position i
are the components of a nonzero covariant tensor
\[
               \mathcal W\in\bigotimes_i
                        \operatorname{Sym}^{j_i}\Omega^1_E.
\]
In fact any determinant in which the order at one or more positions
is lowered and none is raised is zero, by the rank definition.
Changing derivative frames therefore transforms the determinant by
just the top-order symbols, since differentiations hitting transition
coefficients give lower orders. This also proves the assertion for
noncommuting local vector fields, since a commutator lowers the order.
One can take arbitrary iterated derivatives in the duals of (2) to
compute the local tensor entries. Extensions to algebraic function
fields for the local charts and roots preserve these identities.
If each column function belongs to F or to UF, the tensor is rational
up to a power of U. Thus (4) gives \(d(\mathcal W)\le0\).
A constant change of the n columns multiplies the tensor by its
determinant, so independent rational bases may be used at different
places, at a cost of bounded log errors for fixed n.

Here are the relevant estimates for these derivatives.

* Outside S, polynomials in the core coordinates and their products
  by U are integral with all derivatives in the dual frames, with
  negligible total loss. Indeed at a reduction off the poles, P is
  a unit times nonnegative monomial powers in boundary equations.
  The odd exponents use exactly the half-coordinate directions along
  B. Regular functions in those square-root coordinates stay regular
  under the dual fields. At the finitely many bad places constants
  in the estimates are harmless. Even near D a fixed polynomial or
  U times it has at worst fixed pole orders in D, preserved by the
  logarithmic fields. The total local height of D outside S is zero
  in the limit, since D is bounded by the sum of the coordinate
  poles and their total denominator loss there is \(o(N)\).
* At every place of S, each \(Y_i,M_i,Y_j-Y_i\) and U is a monomial,
  possibly with half exponents, times a local unit in the indicated
  logarithmic directions. Consequently the valuation of a product
  of fixed powers of these functions is retained as a lower bound
  on the valuations of all its iterated derivatives. In estimates
  using an additional fixed rational function, its zeros and poles
  may be included from the outset in the auxiliary support.
* At two use the branch of U approaching 1. The Taylor expansion
  \(U=(\prod(1-Y_i))^{1/2}\) to any fixed total degree b can be used
  in all derivative rows with limiting error order at least
  \((b+1)\min K_i\). Indeed the square of the Taylor polynomial
  differs from P only in higher degrees. Divide that difference by
  the sum of U and the polynomial, of limiting order zero, and use
  the derivative bounds just given and the quotient rule.

These statements concern a fixed finite calculation before passing
to any limit in the size of a basis.

Use the spaces \(B_t\) and ideals \(I_u\) of [Hilbert §3](HILBERT.md)
**over \(\mathbb Q\)**, using only the core variables. The origin O is
a point of the core surface by the positive two-orders.
To avoid conflicting letters, write \(D_0\) for the leading constant
of \(\dim B_t\), and \(E_0\) for the local bound. For any core label j,
Hilbert §3 gives
\[
 \dim B_t=D_0t^2/2+O(t),\qquad
 \dim R/I_u\le E_0u^2/2+O(u+1),\qquad
                     E_0=\gamma L_jD_0/K_j.
\]
Here \(B_t\) is spanned by Y-monomials of L-weight below t, R is
the core local ring at O, and \(I_u\) is generated by Y-monomials of
K-weight at least u. The bounds are just the weighted monomial counts
and quotient by \(Y_j\) in that note.

Apply the tensor determinant to a basis of \(B_t\) and to a second copy
multiplied by U. The resulting \(n=D_0t^2+O(t)\) functions are independent
because P is nonsquare in F. At three use a filtered monomial basis.
The cost is at most
\[
                    2D_0t^3/3+o(t^3).
\]
At infinity use the basis adapted to
\((Y_j-Y_i)^b B_{t-bL_j}\) as in Hilbert §3 for any core \(i<j\).
The derivatives of the factors retained in that construction give
a saving of at least
\[
                    \frac{m_{ij}}{L_j}\frac{D_0t^3}{3}+o(t^3).
\]
The U multiplier in each estimate changes the sums by \(O(t^2)\).

At two use the Taylor substitution for U. The map of the column
space to \(R/I_u\) has rank at most \(E_0u^2/2+O(u+1)\), and its kernel
gives combinations with all derivative rows of order at least u.
Indeed terms of K-weight at least u retain that bound, including
after multiplication by any fixed element of R. A denominator
nonvanishing at O has limiting order zero and its derivatives have
nonnegative orders, by the polynomial and quotient rules.
As in Hilbert §2 the maps are compatible at any finite list of u.
Use a basis adapted to their kernels and sum the lower orders at
integer u up to \(t\sqrt{2D_0/E_0}\). This gives a saving of at least
\[
                    \frac{2D_0t^3}{3}\sqrt{2D_0/E_0}+o(t^3).
\]
The two-adic estimates use only rational constant column operations.
In a determinant each term uses every column once, so the summed
bounds hold for the tensor. Its nonpositive degree therefore yields
\[
              1-\frac{m_{ij}}{2L_j}
                        \ge\sqrt{\frac{2K_j}{\gamma L_j}} .
                                                                  \tag{5}
\]
[Hilbert (6)–(7)](HILBERT.md) gives \(L_i/L_j\le .587\).

For the terminal count, let i denote the penultimate core label.
The coordinates at i, the terminal date and all the dates in J are
jointly independent by hypothesis. Their excess above the radical
has weight at most .37 by [Fold (2)](FOLD.md).
Writing b for the sum of the orders at these labels and c
for the sum at all other labels, at any prime
\[
             b\le c+2(b-1)_++{\bf1}_{b+c=1}.
\]
The last indicator has negligible weight. Hence
\[
         1+L_i+l\le .74+\frac{.587}{1-.587}L_i ,
\]
which is impossible since \(L_i\le .587\). It remains to prove (4).

## 4. A line of positive degree and a single derivation

Suppose \(d(\omega)>0\) for a nonzero rational one-form on W.
We need a divisorial version of this positivity, so that the
differentiation estimates are valid also at zeros of both coefficients
of the form.

For the first row of (2) let \(Z_0(\omega)\) be the divisor, possibly
fractional, of generic common zeros minus poles of its coefficients.
In a chart with \(\omega=a_1dx_1+a_2dx_2\), its multiplicity at a prime
divisor is the minimum of the two orders of
\(a_i x_i^{\beta_i}\), computed at the generic point. These multiplicities
are well defined by the change-of-frame formula. Define
\(Z_1(\omega)\) similarly using the second row. Write
\[
   z(\omega)=h(Z_0(\omega))
                   +\lambda_{Z_1(\omega)-Z_0(\omega)}(S).
\]
For a determinant form \(\eta\) define these divisors with just the one
coefficient. Then \(z(\eta)=d(\eta)\). All these conventions are unchanged
in degree upon multiplying by a nonzero rational function.

After further resolution we can assume
\[
                    z(\omega)>0,\qquad z(\eta)\le-\delta .         \tag{6}
\]
Here is a justification, including the effect of the half powers.
On finitely many old charts principalize both fractional ideals with
generators
\[
                   a_1^2 x_1^{2\beta_1},\qquad
                   a_2^2 x_2^{2\beta_2}.
\]
There is one such pair of generators for each row of (2). One may
principalize all the ideals at once, treating each pair as rational
functions on the whole old model, clearing a common divisor of poles,
then resolving the resulting ideals and boundary. The first row uses
local coordinates adapted to D and B alone and the second to all
three divisors. The local étale coordinates can be taken as rational functions
on Zariski open sets after a finite constant extension, by smoothness
and simple normal crossings. Include the conjugates of the charts
and ideals in the resolution.

On the new model use the same rules for D and B. Include in the
second row all inverse images of the old boundary, allowing any
additional auxiliary components needed for normal crossings.
Pullback of both old frames is integral in the respective new
frames at every divisorial valuation. For the logarithmic directions
this is the logarithmic pullback rule. For an old B equation x with
order k at a new divisor over B and outside D, a term of
\(x^{-1/2}dx\) in the normal direction has order at least
\(k/2-1\) in ordinary differentials. If k is one, this divisor
is in the new B, since the old odd components are disjoint and
the parity of the pulled-back product there equals that of k.
The new half frame then absorbs the loss. For \(k\ge2\) there is
no loss, and over D the logarithmic frame always suffices.
The tangential terms are integral as well. Ordinary directions
pull back regularly.

Thus on each old chart the new \(2Z_j(\omega)\) dominates the divisor
of the corresponding principalized ideal. At a sample point, half
the local height of that latter divisor equals the old coefficient
minimum in (2), up to summable bounded errors, since the pulled-back
generators divided by a local generator have no common zero.
The comparison is local on the inverse image of the chosen chart.
At good primes use charts meeting the reduction, and elsewhere
finite compact subcovers as in §2. Summing outside S for the first
row and on S for the second gives new \(z(\omega)\) at least the
old \(d(\omega)>0\). Inequality (3) holds on the new surface as well,
by (1). This proves (6). Further blowups preserve the lower bound
by the same pullback argument if performed from a model with
disjoint odd components, as we may arrange. In particular we may
also resolve a fixed rational map to a curve when needed.

Fix a nonzero rational determinant form \(\eta\) and let
\[
                 \partial g=\frac{\omega\wedge dg}{\eta}
\]
be the induced derivation on F and its unique extension to E.
For \(n\ge1\) and \(g_1,\dots,g_n\) independent over the field of
constants of this derivation in E, the scalar Wronskian
\[
           W_\partial(g)=
             \det(\partial^{i-1}g_j)_{1\le i,j\le n}
\]
is nonzero by the same shortest-relation argument as in §3,
or by the ordinary Wronskian criterion. In using the argument,
the span of the initial rows increases by one at every step until
it has full dimension, since the first rank failure makes it
stable under differentiation.

At each place choose local generators \(b_\omega,b_\eta\) for the
divisors \(Z_j(\omega),Z_j(\eta)\), with \(j=1\) on S and \(j=0\)
elsewhere. In this wording a generator for an effective divisor
is a local equation vanishing along it. We allow rational powers
of the boundary equations as in (2). In the dual frame the operator
\[
                   \partial'=(b_\eta/b_\omega)\partial
\]
has regular coefficients, by the definition of the divisors.
For the half powers this can be checked in a chart taking square
roots of the B equations. The frame coefficients divided by their
common divisorial factor have no remaining divisorial poles,
so are regular by normality. More explicitly, for the half frame
use the ordinary coordinates \(\sqrt{x}\) along B, where the
differential is \(2d\sqrt{x}\). Near D the logarithmic directions
are retained. Regular coefficients can vanish together, which
does not cause a loss. Thus iterates of \(\partial'\) obey exactly
the local derivative bounds of §3. Repeated differentiation of
regular coefficients in the adapted coordinates preserves regularity.

Triangular row operations give
\[
          W_{\partial'}(g)=(b_\eta/b_\omega)^{n(n-1)/2}W_\partial(g).
\]
For columns individually in F or UF, the original scalar determinant
is a rational function times a power of U. Its total vanishing is
zero by the product formula. It follows that the sum over the places
of the local vanishing of the **normalized** determinant satisfies
\[
 \boxed{\quad
       \sum_v \operatorname{van}_v W_{\partial'}(g)
          =\binom n2\big(z(\eta)-z(\omega)\big)
          =-\epsilon\binom n2,\qquad \epsilon>0 .
       \quad}                                                      \tag{7}
\]
Here the sum on the left is normalized and taken in the limit as
before, and the normalization \(\partial'\) is local. To implement
this with finitely many charts the rational divisors \(Z_j\) have
fixed local equations on a finite cover, or on finite étale charts
and the indicated square-root charts. At the good finite places
all coefficients are integral on the models. Errors at the remaining
places are bounded for every fixed determinant.

## 5. The constants of the derivation

Write \(K=\ker(\partial:F\to F)\). This field has transcendence degree
at most one, since \(\partial\ne0\) in characteristic zero. If K has
transcendence degree zero, it equals \(\mathbb Q\). Take a rational
basis of the core \(B_t\) of §3. The determinant of its first n
derivatives is nonzero over F using constants K, even without
considering E. Here \(n\asymp t^2\). Its normalized vanishing is
at least \(-nt\), by the estimates of §3, since every column has
three-adic cost at most t and all other places have nonnegative
limiting total vanishing. This contradicts (7) for large t.
Thus K has transcendence degree one.

Suppose first that the constants in E are still K. The ring generated
by the core coordinates over K now has dimension **one**. For its
L-filtered spaces of monomials let \(D_1>0\) be such that the
dimensions are \(D_1t+O(1)\), by the same standard monomial count as
in Hilbert §3. Select a filtered K-basis of monomials and its copy
multiplied by U. These \(n=2D_1t+O(1)\) functions are K-independent,
since \(U\notin F\). Their normalized determinant in (7) has cost at
three at most
\[
                   D_1t^2+O(t)=\frac{n^2}{4D_1}+O(n).
\]
At infinity and at all places outside S there is no loss.

At two expand each U by the Taylor rule in §3. Each term in the
multilinear expansion of the determinant comes from n monomials in
the Y's, with rational scalar factors. Any term whose monomials are
K-dependent vanishes identically, since the derivation kills K.
The dimension of the K-span of monomials with K-weight below u,
where **weight** here uses the numbers \(K_i\), is at most
\(\gamma D_1u+O(1)\) by \(L_i\le\gamma K_i\).
Thus the total weight of n independent monomials is at least
\[
                          \frac{n^2}{2\gamma D_1}-O(n).
\]
This is a lower bound on the vanishing of the determinant at two,
using the dual fields of (2) as in §4. The Taylor truncation can be
taken sufficiently late for each fixed n to make every term with
a remainder exceed this bound. No small-height assumption on K is
made and no change of columns over K is needed.
Since \(\gamma<2\), the saving exceeds the cost for large n,
contradicting (7).

## 6. When there are new constants

If E has a constant outside K, write it as \(c_0+c_1U\) with
\(c_0,c_1\in F,\ c_1\ne0\). The nontrivial involution commutes
with the derivation by uniqueness of extension. Taking the
anti-invariant part shows that
\[
                      g=c_1^2 P\in K^* .
\]
The function g is nonconstant since P is not a square times
a rational constant. Resolve the map \(g:W\to\mathbb P^1\),
retaining (6) as in §4. Every component of B is now vertical
for g, that is, mapped to a point, because g has odd order there.
The form \(dg\) is proportional to \(\omega\), so \(z(dg)>0\).

We compare this with the Vojta inequality on the generic list
consisting of g and all the \(Y_a\) for \(a\in J\). Choose a reduced finite divisor T of the projective
line containing all images of vertical boundary components, all
values with nonreduced divisorial fiber, and infinity. Include
Galois conjugates. These sets are finite by generic smoothness.
For a prime divisor G over T let \(e_G\) be its fiber multiplicity.
In ordinary differentials the divisorial zeros minus poles of dg
are
\[
        g^*(\operatorname{div} dt)+
                        \sum_{G\text{ over }T}(e_G-1)G .
\]
Indeed in a parameter at the image value the pullback has order
\(e_G\), so its differential has order \(e_G-1\) in the normal
direction. Along any horizontal divisor the tangent restriction
of dg is nonzero in characteristic zero. In particular in (2)
horizontal components add no divisorial vanishing. At S we have
\(Z_1(dg)\le g^*(\operatorname{div}dt+T)\). Away from S the
corresponding bound for \(Z_0\) has a saving on each G outside D
of one copy of G, or half a copy if G belongs to B.

Write \(N_T\) for the normalized truncated count of contacts with T
outside S. At each good prime with contact and no denominator loss,
the savings just described pay at least one copy of its log, unless
the total order of contact with B is odd, in which case they pay
at least half. Indeed every point of a fiber over T belongs to
a divisorial component of that fiber, and two copies on B already
suffice. Contributions at the discarded primes, of negligible
truncated weight, need no saving. Odd B contact outside these
exceptions requires odd order of \(\prod_{a\in J}M_a\). Let R
be the weight of these exceptional half savings, counting one log
per prime. Consequently
\[
      z(dg)\le h\big(g^*(K_{\mathbb P^1}+T)\big)-N_T+R/2 .       \tag{8}
\]

Every odd contact with \(\prod_{a\in J}M_a\) is already counted
at T up to negligible weight, since all of B lies over T.
Even contacts outside T can occur. The count of contacts with
the \(M_a\) outside T has weight at most \((l-R)/2\).
Apply Vojta on the product of projective lines with T on the g
line and \(0,1,\infty\) on each additional line. By the independence
hypothesis the samples are generic there. This gives
\[
  h\big(g^*(K_{\mathbb P^1}+T)\big)+l
           \le N_T+(l-R)/2+(l-k).
\]
Combining with (8) yields \(z(dg)\le-\delta\le0\),
the required contradiction. When J is empty this uses only
the g line, and R is zero.

This proves (4), hence (5), in the regular case.

## 7. A nonsquare constant times a square

It remains to handle J empty and \(P=cV^2\), \(V\in F\), with c a
nonsquare rational number. Here B is empty. The determinant inequality
(1) still holds with zero on the right. The proof of (4) in §§4–5
still gives a nonconstant rational function g in K if a positive
line exists, using only F in the argument with \(n\asymp t^2\).
For **any** such g the vertical hypothesis of §6 is automatic
because B is empty. Thus (8) with \(R=0\) contradicts positivity,
and every rational tensor has nonpositive degree as before.

Use the determinant in §3 with just a rational basis of \(B_t\).
The three-adic cost and the real saving are now halved. At two we
also halve the rank bound on the local maps, as follows. Write
\(V=G/H\) with G and H in the core coordinate ring. Let \(S_u\)
be a sufficiently long Taylor polynomial of \(\sqrt P\) at the
origin. In \((R/I_u)\otimes\mathbb Q(\sqrt c)\), use the quotient by
\[
                      G-H S_u/\alpha,\qquad \alpha^2=c.
\]
The two choices of \(\alpha\) give quotients of equal dimension by
conjugacy. Their dimensions sum to at most \(\dim R/I_u+O(u+1)\)
by the two-ideal exact sequence. Indeed their sum ideal contains H
since \(S_u\) is a unit, and the dimension modulo H and \(I_u\) is
\(O(u+1)\) by the maximal ideal power bound and Hilbert–Samuel on
the ring of dimension at most one modulo H. This is also the
calculation in [Hilbert §2, Case B](HILBERT.md).

Choose the sign so \(\alpha V\) approaches 1 at two. The element
\(G-H S_u/\alpha\) and all its derivatives have order at least u
by the Taylor argument in §3, multiplying by H which is polynomial
in the coordinates. The kernel combinations give the same order
bound as before. A constant change of basis over the fixed quadratic
field at the chosen two-adic place is allowed, since it multiplies
the rational tensor by a fixed nonzero algebraic determinant of
limiting order zero. Thus all three leading terms in §3 are
halved, and (5) and the terminal contradiction follow unchanged.

This proves the theorem. All arithmetic estimates in this proof
are rational-point Vojta on fixed varieties. No extension of that
estimate to differential forms of intermediate degree is assumed.
