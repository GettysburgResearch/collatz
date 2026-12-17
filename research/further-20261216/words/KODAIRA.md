# Algebraic dependence over units with few prime divisors

**Proposed written theorem.** Assume the rational-point specialization of
[VojtaBothDegrees](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean)
used in [Moving](../states/MOVING.md). The main arithmetic argument
is in §1. Sections 3 and 4 use additional published geometric theorems
specified there. In particular §3 gives an alternative to the
EffectiveSubspace input in [UnitClosure](UNITCLOSURE.md).

All log heights are absolute and binary. Fix a sequence of real scales
\(H\to\infty\) and a nonprincipal ultrafilter. Identify sequences
agreeing on a set in this ultrafilter and take limits along it. Let
\(L\) denote the field of rational sequences of log height \(O(H)\)
and \(K\subset L\) the subfield of log height \(o(H)\). Both are fields
by the usual height inequalities. The field K is relatively algebraically
closed in L by the algebraic root height bound.

Call a nonzero \(u\in L\) a unit for this note if
\[
               \sum_{q\ \mathrm{prime}:\ v_q(u)\ne0}\log q=o(H).
\]
We allow this prime support to vary. Let \(z=(z_1,\ldots,z_m)\) be
any fixed finite list in L with
\[
              \log\operatorname{rad}\operatorname{den} z_j=o(H)
                      \qquad (1\le j\le m),                        \tag{1}
\]
using reduced denominators. The following conclusions hold.

* The smooth open model of the affine locus of z over K, taken
  proper over that locus, has logarithmic Kodaira dimension at most
  zero.
* Units \(u_1,\ldots,u_s\) multiplicatively independent modulo \(K^*\)
  are algebraically independent over K.
* For such units write \(E=K(u_1,\ldots,u_s)\). If z is algebraic
  over E, all its entries are **Laurent polynomials in fixed roots**
  \(u_i^{1/D}\) with coefficients algebraic over K.
* If \(\operatorname{trdeg}_E E(z)=1\), over an algebraic closure of E
  the coordinate functions of z are polynomials or Laurent polynomials
  in one common parameter. In fact their function field on any
  geometric component is rational and the union of their poles has
  at most two distinct points.

The case \(s=0\) is allowed. The conclusions impose no conditions on
the limiting orders of the units at two or three.

## 1. Two independent logarithmic sections are impossible

Let F be the affine locus of z over K, that is, the spectrum of
\(K[z_1,\ldots,z_m]\). Its function field is regular over K by the
relative algebraic closure above and characteristic zero. Take a
smooth projective resolution V of its closure in
\((\mathbb P^1)^m\), with the reduced inverse image D of the union of
the coordinate poles a simple normal crossings divisor. Thus
\(X=V\setminus D\) is smooth and proper over F. We claim
\[
                     \bar\kappa(X)=\kappa(V,K_V+D)\le0 .            \tag{2}
\]
The value \(-\infty\) is possible. If (2) fails, some fixed positive
multiple \(a(K_V+D)\) admits two linearly independent sections,
already over K by base change. Their ratio \(R\in K(z)\) is
nonconstant, so \(R\notin K\).

Choose finitely many elements \(\beta\) of K so the equations
generating the ideal of F, the resolved model, morphisms, divisors,
and both sections are defined over \(K_0=\mathbb Q(\beta)\).
The ideal over \(K_0\) is precisely the ideal of z over \(K_0\), by
faithful scalar extension to K. Take a smooth projective model B
of \(K_0\) with a fixed very ample divisor A. The rational parameter
points \(b\) supplied by \(\beta\) lift generically to B, with
\(h_A(b)=o(H)\) by evaluation of fixed rational functions. Here
generic means that every fixed proper closed subset is avoided
on a set in the ultrafilter.

Form the closure of \((b,z)\) over \(\mathbb Q\) in
\(B\times(\mathbb P^1)^m\). Its generic fiber is the chosen
projective closure over \(K_0\). Spread the resolved generic model
over an open subset of B, take a projective closure of its graph
over the whole base and resolve to obtain a smooth projective model W
with reduced simple normal crossings inverse image \(\Delta\) of
the coordinate poles. The generic fiber can be kept unchanged
by performing the last resolution away from the smooth locus with
normal crossings. Equivalently take a common resolution and pull
the two sections back, using that pullbacks of logarithmic top
forms are logarithmic for the reduced inverse boundary. The lifted
rational points P are generic on W, of height \(O(H)\) for any fixed
polarization, by the rational inverse on a dense open. Write
\(\pi:W\to B\) for the projection.

As in [Moving §§2–3](../states/MOVING.md), both sections on the
generic fiber extend to sections of
\[
                    a(K_W+\Delta)+c\,\pi^* A
\]
for one fixed c. Indeed the canonical factor from the base is a
constant line on the generic fiber. Trivialize it by a rational
top form and clear the finitely many vertical poles by pulling back
a suitable hypersurface of B. This preserves the ratio R.
At P the height of the ratio is bounded by the height of this
line bundle plus \(O(1)\). The bound also holds with base points,
by multiplying by generators of a sufficiently ample bundle and
subtracting its height.

Outside a fixed finite set of places reduction to \(\Delta\) forces
a pole of some \(z_j\), by properness and spreading out the maps.
Thus (1) gives \(N^{(1)}_\Delta(P)=o(H)\). Apply rational Vojta
to this one fixed model for each fixed positive tolerance, with an
ample height \(O(H)\). Genericity permits avoiding its exceptional set.
Consequently
\[
       h(R)\le a h_{K_W+\Delta}(P)+c h_A(b)+O(1)\le o(H).
\]
This puts R in K, a contradiction. No uniform Vojta estimate over
the separate fibers is used.

## 2. Independence of units

Apply (2) to the list of the \(u_i\) and \(u_i^{-1}\). If its
transcendence degree over K is d, choose a transcendence basis from
the list of units. Its d logarithmic differentials have nonzero
wedge, a global section of \(K_V+D\), since all the zeros and poles
of the units lie in D. Replacing one factor at a time by another
\(du_i/u_i\) yields further sections. By (2) every ratio to the
original nonzero section belongs to K, including a zero ratio.
Cramer's rule now puts the whole list of differentials in the
K-span of the first d.

Residues along boundary divisors give the integer vectors of the
orders of the units. These vectors are linearly independent over
\(\mathbb Q\) by multiplicative independence modulo \(K^*\). Indeed
a nowhere vanishing rational function of divisor zero on V is a
constant in K by properness and geometric integrality. Independence
over \(\mathbb Q\) implies independence over K for these same integer
vectors, giving \(s\le d\). This proves algebraic independence.

## 3. Relative transcendence degree zero

Apply (2) to the enlarged list \(u_i,u_i^{-1},z_j\).
We can work over the complex numbers. The field K embeds in
\(\mathbb C\) since it has characteristic zero and cardinality at
most that of the continuum, and geometric integrality and spaces
of logarithmic sections are preserved.

If z is algebraic over E, the morphism \(X\to\mathbb G_m^s\)
given by the units is dominant and generically finite by §2.
The pullback of the invariant logarithmic top form is nonzero,
so (2) gives \(\bar\kappa(X)=0\).
By [Fujino, On quasi-Albanese maps, Theorems 1.1, 10.1 and Corollary 10.2](https://www.math.kyoto-u.ac.jp/~fujino/quasi-albanese.pdf),
the quasi-Albanese map \(X\to A\) is dominant and the torus
morphism factors through it up to translation by a homomorphism
\(A\to\mathbb G_m^s\). Hence
\(\dim A=\bar q(X)=s\) and the homomorphism is an isogeny. In fact
A is itself a torus, since the image of its torus part has abelian
variety quotient in \(\mathbb G_m^s\), necessarily trivial.

Use [Fujino, Mendes Lopes, Pardini and Tirabassi, Erratum to A footnote to a theorem of Kawamata, Theorem 1.1](https://www.math.kyoto-u.ac.jp/~fujino/footnoteII8.pdf).
The quasi-Albanese map is birational and proper over the complement
of a subset of codimension at least two in A. Each \(z_j\) is
regular on X. Viewed as a rational function on A it has no poles
along any divisor, by the valuative criterion of properness at
the generic points of divisors. Normality therefore makes it
regular on A. These functions are Laurent polynomials, and the
isogeny is given by an integer exponent matrix invertible over
\(\mathbb Q\). Taking a common denominator D for its inverse gives
\[
      z_j\in\overline K[u_1^{\pm1/D},\ldots,u_s^{\pm1/D}]
                            \quad\text{inside }\overline E.        \tag{3}
\]

To justify descent in (3), each minimal polynomial over E has a
root with a given finite Laurent support in fractional powers after
scalar extension to \(\mathbb C\). Clearing denominators and matching
monomials is a finite system of coefficient equations, so a root
also exists over \(\overline K\) by the Nullstellensatz. All E-conjugates
of this root have the same form, since automorphisms preserve
\(\overline K\) and take the chosen roots of units to roots of unity
times themselves.

For units supported on a fixed finite set of rational primes one
can choose rational units \(V_i\) with \(u_i/V_i^D\in K^*\),
by rounding exponents. Enlarging the coefficients algebraically
absorbs those factors. In this case each \(z_j\) is in fact in
\(K[V_1^{\pm1},\ldots,V_s^{\pm1}]\). The field \(K(V,z)\) is
regular over K, so it is linearly disjoint from \(\overline K\)
over K. Expand the coefficients in a basis over K starting with 1
and take the coefficient of 1. This proves the claimed alternative
to [UnitClosure](UNITCLOSURE.md). In the balanced case there,
the unique extreme monomials give the two stated orders.

## 4. Relative transcendence degree one

Use the same enlarged list and base change as in §3. The general
fiber of \(X\to\mathbb G_m^s\) has dimension one. Normalize
\(\mathbb G_m^s\) in the relative algebraic closure of its function
field inside \(\mathbb C(X)\). The resulting variety T is finite
over the torus. The map \(X\to T\) is regular by normality of X,
since the added functions are integral over the torus coordinate
ring. Its geometric generic fiber is integral in characteristic
zero, hence its general fiber is irreducible. The logarithmic
Kodaira dimension of T is at least zero by the pullback of the
invariant logarithmic top form to a smooth model over T.

Apply [Fujino, Subadditivity of the logarithmic Kodaira dimension for morphisms of relative dimension one revisited, Theorem 1.1](https://www.math.kyoto-u.ac.jp/preprint/2015/02fujino.pdf)
to \(X\to T\). The general fiber has logarithmic Kodaira dimension
at most zero, by (2). On a smooth compactification of this curve
write g for the genus and b for the number of points removed.
These are the same as on the geometric generic fiber, by spreading
a smooth proper curve model and its finite reduced boundary over an
open subset of the base. The nonconstant regular coordinates force
\(b\ge1\), and \(2g-2+b\le0\). Hence \(g=0,\ b\le2\).
Equivalently, over an algebraic closure of E the functions \(z_j\)
on each component are polynomials in one parameter or Laurent
polynomials in one parameter, as asserted.

## 5. Fixed prime powers and unbounded prime moduli

For a fixed prime p, suppose \(f_1,\ldots,f_m\) satisfy (1), are
nonzero and have a relation
\[
          \sum_{q:\ p\nmid\sum_i b_i v_q(f_i)}\log q=o(H)
                      \quad (0\le b_i<p).                          \tag{4}
\]
One can hold the coefficients fixed along the ultrafilter. Then
\[
                         \prod_i f_i^{b_i}=c\,t^p
                   \quad(c\in K^*,\ t\in L)
\]
by keeping the sign and the least nonnegative residue of each prime
order in c. The element t still satisfies (1), since its poles occur
only at poles of the original functions. Consequently §4 applies also
to the cover obtained by adjoining t, when the \(f_i\) belong to a
list of relative transcendence degree one. On its geometric base
curve let \(b\in\{1,2\}\) count the union of the poles of the original
coordinate functions. Suppose the \(f_i\) are regular off those
poles. If the geometric extension has degree p and r affine points
have product order nonzero modulo p, logarithmic Riemann–Hurwitz
gives
\[
                             p(-2+b)+(p-1)r\le0 .
\]
Indeed remove all the points above the original poles upstairs.
Each affine branch point contributes \(p-1\), and ramification over
the removed points is absorbed by the two reduced boundaries.
The removed points remain poles of the original functions, so §4
gives the displayed upper bound. In particular r is zero if \(b=2\),
and when \(b=1\) it is at most two for \(p=2\) or one for \(p>2\).
A geometrically trivial extension already gives \(r=0\).

There is a different reduction if p in (4) tends to infinity and
the coefficient list is nonzero modulo p. For each fixed vector
\(a\in\mathbb Z^m\setminus\{0\}\), consider the log mass divided by H
of primes with order vector exactly a. All vectors with positive
limiting mass have \(\sum_i b_i a_i=0\bmod p\) along the ultrafilter,
for each fixed a. Their rational span is proper. Otherwise a fixed
nonzero determinant would be divisible by arbitrarily large primes.
Choose a nonzero integer vector e perpendicular to this span.
Then
\[
                              \prod_i f_i^{e_i}
\]
is a unit in the sense of this note. For each fixed M the total log
weight of primes with a coordinate order of absolute value greater
than M is \(O(H/M)\), by the height bound. All other order vectors
outside the chosen span contribute \(o(H)\) for fixed M. Let M
increase after taking limits. This proves the assertion. The new
unit may belong to \(K^*\) or be dependent on preceding units.
Otherwise §2 increases the number of algebraically independent
units by one.
