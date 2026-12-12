# An all-interval bound beyond one third of repeated prime content

**PROPOSED, conditional on the same preprints as [Sliding](SLIDING.md).**
The two ends of the interval may now move in any order. In particular
this includes intervals nested one inside the next.

Fix \(B,\sigma,\epsilon>0\) with \(B\ge 1\). For every word
\(a_0,\ldots,a_{N-1}\) of integers in \([1,B]\), **only boundedly many**
intervals \([i,j)\subset[0,N)\) with \(j-i\ge\sigma N\) satisfy
\[
       R(C_{i,j})\le C_{i,j}^{\,2/3-\epsilon},
       \qquad C_{i,j}=\sum_{k=i}^{j-1}3^{j-k-1}2^{A_k-A_i},
       \quad A_i=\sum_{k<i}a_k .                                  \tag{1}
\]
Here \(R\) is the product of the distinct prime divisors. The bound
depends only on \(B,\sigma,\epsilon\).

For instance, there are \(O_{B,\sigma}(1)\) such long intervals with
\(C_{i,j}\) a perfect power of exponent at least two. At arbitrary
lengths, the number of intervals of length at least M whose numerator
is a perfect power is \(O_B(N/M)\), for \(1\le M\le N\).
Indeed for lengths in \([m,2m)\), group the starts into blocks of m
consecutive positions. Each group is covered by a subword of length at
most \(3m\), giving \(O_B(1)\) per group by (1) with
\(\sigma=1/3,\epsilon=1/6\). Sum over dyadic m starting with M.
One may include the value 1 at one-letter windows.

Another consequence of (1) concerns proximity to a square. Uniformly
outside a bounded number of long intervals the squarefree part
\(u=C/v^2\) in the unique squarefree decomposition obeys
\(u>C^{1/3-2\epsilon}\), since \(R(C)\le uv=\sqrt{Cu}\).
In particular the result tests more than literal perfect powers.

## 1. Extracting an ordered family

Assume we have examples with unboundedly many exceptional intervals.
Pass to a family in which either one endpoint is fixed, or both are
distinct across the family. Indeed if the maximum multiplicity of
one endpoint is unbounded use that star. Otherwise greedy deletion
of intervals meeting either of two chosen endpoint positions gives
unboundedly many with all starts and all ends distinct. Sort the
latter by start and use the monotone subsequence theorem on the ends.
We can take an arbitrarily long increasing or decreasing subsequence
along a subsequence of examples. The increasing case is excluded by
[Sliding, §1](SLIDING.md), taking a fixed positive \(\delta\) smaller
than \((1/3+\epsilon)\sigma\log_2 3\).

We use the proof of that theorem for the two remaining cases.
Localize to a cell of side \(o(N)\) containing unboundedly many
of these intervals, as in its §2. Normalize at the first pair u,v.
Its identity (2) is unchanged even for \(j<v\), by the definition
using \(U_i,U_j\). Negative shifts use the other formula in
[Corners, (1)](CORNERS.md) for the height of b. The relation
\[
           f_l=w-a_l z+b_l=3^{v-j_l}2^{A_{i_l}-A_v} C_{i_l,j_l}
\]
still holds. Both coefficients of any difference \(f_l-f_n\)
are nonzero in the nested case. With a fixed endpoint, one is zero.
The difference is then a nonzero small coefficient times either
1 or z and its total positive valuation outside 2 and 3 is \(o(N)\).
This is sufficient in place of the abc step of §3 there.
Thus the independent case is impossible in both settings.

Sections 4 and 5 there now give a **fixed** polynomial
\[
     w=F(t)=\sum_{\nu=0}^d c_\nu t^\nu,\quad
     t^d=z,\quad c_0 c_d\ne0,\quad H=h(z)\asymp N ,
\]
over algebraic sequences of bounded degree and height \(o(N)\).
Moreover \(\log_2 C_{i_l,j_l}\le H+o(N)\). We may and do arrange
that t is the positive real root, multiplying it by a fixed d-th
root of unity and adjusting the coefficients. The coefficients are
then real. In fact conjugating the equation for w gives another
polynomial for w at the same t. Their difference must be identically
zero since t is transcendental over the algebraic closure of the
small field, by \(h(t)=H/d\). The word data and z,w are rational.

Outside at most two discarded indices the polynomial
\[
                 G_l(T)=F(T)-a_l T^d+b_l
\]
has degree d, nonzero constant and a multiple root in the punctured
line. For a fixed start the parameter a is zero throughout, so its
leading coefficient cannot vanish. For a fixed end the parameter b
is zero throughout, so its constant coefficient cannot vanish.
As in Sliding there must be at least one internal exponent with
\(c_\nu\ne0,\ 0<\nu<d\). The equations for a repeated root r are
\[
 a_l=A(r):=F'(r)/(d r^{d-1}),\qquad
 b_l=B(r):=rF'(r)/d-F(r).
                                                                    \tag{2}
\]
Both rational functions are nonconstant. Each therefore takes any
prescribed value at only finitely many r. This rules out an unbounded
star of distinct pairs. Only nested pairs remain.

## 2. Generic root count

Work in the algebraically closed field containing the coefficients.
Put
\[
      g=\gcd\left(\{d\}\cup\{\nu:0<\nu<d,\ c_\nu\ne0\}\right).
\]
Apart from finitely many points \((a,b)\) of the parametrized curve
(2), exactly g distinct nonzero roots of \(F(T)-aT^d+b\) are
multiple, each with multiplicity two. We give details to handle
parametrizations that are several-to-one.

First, in the rational function field in the indeterminate r we have
\(B'(r)=r^d A'(r)\), with \(A'\ne0\). Let P be an irreducible
equation of the plane curve parametrized by A,B. The partial
derivative \(P_b(A,B)\ne0\) as a rational function, by characteristic
zero, dependence on b and the strict decrease of degree in b.
Differentiating the equation gives
\[
                  r^d=-P_a(A(r),B(r))/P_b(A(r),B(r)).
\]
Discard images of the finitely many zeros of the denominator or
of \(A'\) on the punctured line. If r and s have the same image
then \(s=\zeta r\) with \(\zeta^d=1\). For each such root of unity,
\(A(\zeta r)=A(r)\) holds identically precisely if \(\zeta^g=1\),
by the internal monomials of A. Otherwise it holds at only finitely
many r, whose images we discard. For \(\zeta^g=1\) the function B
is also unchanged. This gives exactly g preimages, precisely the
multiple roots. Each is double since
\[
  G'_l(T)=dT^{d-1}(A(T)-a_l)
\]
has a simple zero there.

Every remaining index l gives a distinct pair (2), so the finite
exceptional set loses only finitely many indices. All statements about
roots and degrees pass to the numerical sequence on a set in the
ultrafilter, either by the polynomial identities or by specializing
a fixed factorization over the algebraic closure. In particular the
squarefree part of \(G_l\) as a polynomial has degree \(d-g\).

## 3. The arithmetic loss

Write \(Q_l\) for that monic squarefree polynomial. Its coefficients
have bounded degree and height \(o(N)\), since roots of \(G_l\) do.
Apply the moving binary forms estimate to \(XY\) times the
homogenization of \(Q_l\) at \((t:1)\). The discriminant and
coefficient estimates from Sliding §5 apply also after adjoining
these finitely many roots. Up to primes of total normalized log
size \(o(N)\), a contact of \(Q_l\) gives one of \(G_l\), since
\(Q_l\) divides \(G_l\) with quotient of small coefficient height.
It follows that
\[
       \log_2 R(C_{i_l,j_l})\ \ge\
           (d-g)h(t)-o(N)=(1-g/d)H-o(N).
\]
By (1) we need \(1-g/d<2/3\). Since g is a proper divisor of d,
this forces \(d=2g\). The only possible internal exponent is g.

Now (2) reduces to
\[
        (a_l-c_d)(b_l+c_0)=-c_g^2/4<0.
\]
On each of the two sides of \(a=c_d\), the function
\(b=-c_0-c_g^2/(4(a-c_d))\) is strictly increasing. But a increases
strictly and b decreases strictly on nested pairs, by positivity of
the \(U_i\) increments and of both normalizing slopes. There can
be at most two such pairs. This final contradiction proves (1).

The strict error margin in (1) matters. A cubic with a repeated
root has a squarefree part of degree two. The preceding calculation
does not eliminate that loss in the nested configuration. The
integer consequences concern the affine numerator of a block,
which need not itself be a visited odd state. No mechanism forcing
such exceptional numerators in a nonconverging orbit is assumed.
