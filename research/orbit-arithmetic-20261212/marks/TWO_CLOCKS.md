# Two clock identities for nested tangencies

**PROPOSED written theorem, unconditional.** The result addresses the
parametrized curve in POWERS.md. A bounded discrepancy between the
halving clock and a fixed positive linear function rules out every
tangency family with two or more internal exponents. This leaves
the single internal monomial, which occurs in SHARP.md.

For a word with exponents in \([1,B]\), put
\[
  A_i=\sum_{k<i}a_k,\qquad U_i=\sum_{k<i}2^{A_k}3^{-k-1}.
\]
Take a second such word with clock \(A'_j\) and values \(U'_j\).
The words may coincide. Fix \(d\ge2\). Consider a list of pairs
\(i\) strictly increasing and \(j\) strictly decreasing such that
\[
 \begin{split}
 U_i&=P(r)=c+\sum_{0<\nu<d}\frac{\nu}{d}c_\nu r^{\nu-d},\\
 U'_j&=Q(r)=e-\sum_{0<\nu<d}\frac{d-\nu}{d}c_\nu r^\nu
 \end{split}                                                       \tag{1}
\]
at a nonzero parameter r for each pair. All coefficients are fixed
along this list and can be arbitrary in a field of characteristic
zero. Let u and v denote the smallest and largest internal exponents
with nonzero coefficients. In their absence the list has length
at most one.

There is a constant \(C=C(B,d)\) such that, after possibly swapping
the words, reversing the list and replacing \((u,v)\) by
\((d-v,d-u)\), at least half the list minus C entries lie on one
pair of clock lines. For any two of these entries, write
\[
 I=i_2-i_1,\quad J=j_1-j_2,\quad
 L=A_{i_2}-A_{i_1},\quad T=A'_{j_1}-A'_{j_2}.
\]
Then
\[
              u I=(d-u)J,\qquad v L=(d-v)T .                     \tag{2}
\]
The two slopes use **opposite** extreme exponents.

In particular suppose on each word every clock increment on h letters
differs from \(\gamma h\) by at most E, with \(\gamma\ge1\) fixed.
If \(u<v\) then the whole list has bounded size depending only on
\(B,d,E\). Indeed (2) gives
\[
  \gamma(v-u)(I+J)=\gamma\big(vI-(d-v)J\big)\le dE.
\]
One also excludes \(d=3,u=1,v=2\) when \(B\le3\) without any
discrepancy assumption. Otherwise \(I=2J,\ 2L=T\) with
\(I\le L,\ T\le3J\), an impossibility for any two entries.

## Recovering small coefficients

Translations and independent nonzero scalings of the two coordinates
preserve (1) after a parameter change over an algebraic closure.
For scalings \(\alpha,\beta\), replace r by \(tr\) with
\(t^d=\beta/\alpha\) and replace \(c_\nu\) by
\(\alpha t^{d-\nu}c_\nu\). Swapping the words and reversing the list
uses \(r\mapsto1/r\) and \(c'_{d-\nu}=-c_\nu\).

Take a consecutive tuple of \(D=32d^2+4d\) entries minimizing its
span W in \(i-j\), defined as last minus first plus one. Shorter
lists are absorbed into C. Orient so that the longer remaining side
is on the right. Center at the first pair \((i_*,j_*)\) of the tuple,
using
\[
 z=(U_i-U_{i_*})3^{i_*}/2^{A_{i_*}},\qquad
 w=(U'_j-U'_{j_*})3^{j_*}/2^{A'_{j_*}} .
\]
The tuple has rational coordinates of logarithmic height
\(O_{B,d}(W)\) by the difference formula in CORNERS.md. Continue
to denote the changed parametrization by \(P,Q\).

We claim that **all** its coefficients are algebraic of bounded
degree and of height \(O_{B,d}(W)\). There is a nonzero total degree
at most \(4d\) polynomial H vanishing on \(P,Q\). Indeed the
monomials in this triangle outnumber the possible Laurent powers
from \(-4d^2\) to \(4d^2\). Conversely, for polynomials up to this
degree, vanishing on the tuple implies identical vanishing on
\(P,Q\), by the ordinary root bound after clearing powers of r.
The parameters are distinct since the first coordinates are.

Take H of minimal degree. Linear algebra on the rational tuple gives
such an H with rational coefficients of height \(O_{B,d}(W)\).
In detail, use the smallest triangular matrix of monomial evaluations
with a nontrivial kernel, normalize a nonzero kernel coordinate to
one and solve by minors. Neither variable can be absent. By minimality
\(H_w(P,Q)\) is nonzero as a rational function. Differentiation
and \(Q'(r)=r^d P'(r)\) yield
\[
                   r^d=-H_z(P,Q)/H_w(P,Q).
\]
This holds at every tuple point except at most \(8d^2\) where the
denominator vanishes, again by the Laurent root bound. Each remaining
r is therefore algebraic of degree at most d and of logarithmic
height \(O_{B,d}(W)\). Interpolate the polynomial
\(r^{d-1}P(r)\) of degree at most \(d-1\) at d such points.
The coefficients are in a field of degree at most \(d^d\), with
the same order of height by the fixed-size determinant formulas.
One further evaluation of Q gives e. This proves the claim.
Every other r is algebraic of bounded degree by clearing powers
in (1).

## Opposite valuations

Consider entries to the right with
\[
      l=i-i_*,\quad k=j_*-j,\qquad l+k>C_0 W
\]
for a sufficiently large constant \(C_0(B,d)\). Only \(O_{B,d}(1)\)
entries to the right are omitted, because disjoint D-tuples have
span at least W and occupy disjoint intervals in \(i-j\). Fix
extensions of the ordinary valuations \(\operatorname{ord}_p\) to
the algebraic closure, normalized by \(\operatorname{ord}_p(p)=1\).
The endpoint formula gives
\[
 \operatorname{ord}_3 z=-l,\qquad
 \operatorname{ord}_2 w=-(A'_{j_*}-A'_j).
\]
Both l and k can be made larger than any required fixed multiple
of W by the choice of \(C_0\). To check this, the heights of z,w
are respectively at least l,k and at most \(O_B(l),O_B(k)\)
in binary units. The equation for either coordinate bounds \(h(r)\)
by \(O_{B,d}(W+\min(l,k))\) via the height bound for polynomial
roots. Substitution then bounds the larger of l,k by this same order.

Every nonzero coefficient has valuation \(O_{B,d}(W)\) in absolute
value, by bounded degree and height. The displayed endpoint valuations
therefore force \(R_3=\operatorname{ord}_3 r\) large positive
and \(R_2=\operatorname{ord}_2 r\) large negative, on the scales
of l and k respectively. Thus at 3 the monomial of exponent \(u-d\)
in P dominates. At 2 the monomial of exponent v in Q dominates.
Writing constants independent of the far point as \(b_i\), we have
\[
      -l=b_1+(u-d)R_3,\qquad
      -(A'_{j_*}-A'_j)=b_2+vR_2 .
\]
Along this far list \(R_3\) strictly increases and \(R_2\) strictly
decreases.

Take any further point and subtract the coordinates. In the difference
of Q values at 3 the exponent u at the **earlier** point dominates,
because its valuation is strictly smaller than at the later point
and all higher exponents have higher valuation. In the difference
of P values at 2 the exponent \(v-d\) at the earlier point dominates
for the same reason. By the endpoint difference formula we get, at
all far points except the last,
\[
       k=b_3+uR_3,\qquad A_i-A_{i_*}=b_4+(v-d)R_2 .
\]
Subtract at two such points and cancel valuation increments to
obtain (2). The choice of orientation and the bounded losses give
the stated size.

## Relation to the radical argument

In the algebraically dependent alternative in POWERS.md, a large
list with one common algebraic dependence is considered in an
ultraproduct. This theorem is uniform in the coefficients. For
fixed d it applies directly to arbitrarily large finite sublists
after specialization. Independent affine changes in (1) cover the
two normalizations there. With bounded discrepancy, therefore,
the surviving polynomial has the form
\[
                        F(T)=c_0+c_u T^u+c_d T^d.
\]
This conclusion concerns the tangency step. It supplies no repeated
prime factors in the first place. The single-exponent case is
genuine, even in the bounded-discrepancy regime.

With Lean 4.36.0, run
~~~sh
lean -DwarningAsError=true TwoClocks.lean
~~~
The Lean file verifies the elimination of valuation increments, the
discrepancy inequality and the cubic test. The height and valuation
arguments are written proofs.
