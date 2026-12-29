# A finite contact bound for labels of actual Collatz components

**PROPOSED, self-contained algebraic argument.** Use the shortcut
$T(2m)=m$, $T(2m+1)=3m+2$. The exact automaticity obstruction
has extensive prior work. In particular see
[PR 178, §3.2](https://github.com/GettysburgResearch/collatz/blob/398b3a04da071e96362005792417bd5cf8cc6497/research/deep-machinery-20261122/mahler/MIXED_DILATION_ATTEMPT.md)
and the earlier manuscript linked there, and
[PR 238, Labels](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/LABELS.md)
in characteristic two. Here the emphasis is a **finite** bound on
polynomial relations to high precision in characteristic three.
The dilation lemma arose from the local limit in
[Dyadic](Dyadic.md), as explained in §6. No global GL theorem or
analytic mixing result is used.

## 1. Result

Take labels $f_n\in\mathbb F_3$ for $n\ge0$, with $f_0=0$.
The principal case is $f_n=f_{T(n)}$ for every positive n. For
example take the indicator of eventual arrival at 1. More generally
fix $a,b\in\mathbb F_3^\times$ and allow
$$
                f_{2m}=a f_m,\qquad f_{2m+1}=b f_{3m+2}           \tag{1}
$$
to fail at input indices at most $J\ge0$, where an input index
means the subscript on the left. Let $r>J$ be such that the labels
among $J<n\le r$ are not constant. Set
$$
        F(z)=\sum_{n\ge0} f_n z^n,\qquad
        k=\overline{\mathbb F}_3,\qquad v=\operatorname{ord}_{z=0}.
$$
For every nonzero polynomial $P(z,Y)\in k[z,Y]$ of degrees
$h=\deg_z P$, $d=\deg_Y P$ one has
$$
 \boxed{\displaystyle v(P(z,F))\le
             h+rd+15d^2(h+J+1).}                                  \tag{2}
$$
The proof in fact only needs (1) through the precision in question.
Thus one may use a finite prefix through index $N-1$ and check (1)
on left indices below N, supplying the right labels also when needed.
Then the same upper bound applies to $\min(N,v(P(z,F)))$.

For $J=0$ a relation of total degree $D\ge1$ vanishing modulo $z^N$
requires
$$
                         N\le rD+31D^3.                            \tag{3}
$$
In particular, to prove Collatz it would suffice to construct,
at unbounded precisions N, nonzero polynomials of total degree
$o(N^{1/3})$ annihilating the series of eventual arrival at 1 modulo
$z^N$. If the conjecture fails, one can fix r once, at the first
failure. If it holds, the series is simply $z/(1-z)$.
This criterion does not provide the polynomials. For comparison,
dimension counting for an arbitrary series gives total degree
$O(\sqrt N)$ by using more than N monomials.

## 2. A dilation lemma

Let $G\in k[[z]]$ be algebraic over $k(z)$ and put
$K=k(z,G)$ of degree m over $k(z)$. We will use
$$
         G(z)^3\in k(z,G(z^2))\quad\Longrightarrow\quad
                           G\in k(z).                             \tag{4}
$$
Write $L=k(z,G(z^2))$. It has degree m over $k(z)$.
Indeed $k(z^2,G(z^2))$ has degree m over $k(z^2)$ by substitution,
and adjoining z to it has degree two by separation of even and odd
Laurent exponents. Also $[L:L^3]=3$ by applying the same degree m
after cubing over $k(z^3)$, since k is perfect. The elements
$1,z,z^2$ form a basis over $L^3$ by their Laurent supports.
Consequently any element of L supported on multiples of three lies
in $L^3$. In particular $G\in L$ by (4)'s hypothesis and injectivity
of cubing. Thus $K=L$ by equality of degrees.

Here are details of why $G(z^2)\in K$ suffices. For $q=2^j$ put
$K_q=k(z^q,G(z^q))$. By iteration $K_q\subset K$ and
$[K:K_q]=q$. The q powers $1,z,\ldots,z^{q-1}$ are independent
over $K_q$ by Laurent support. Hence $K=K_q(z)$. For every q-th
root of unity $\zeta$, substitution $z\mapsto\zeta z$ is an
automorphism of K fixing $K_q$, by its action on this basis.

Choose a nonzero polynomial B so that $U=B G$ is integral over
$k[z]$, for instance the leading coefficient of a defining polynomial.
Choose M so large that $z^{-M}U$ is integral over $k[z^{-1}]$,
by substituting into a monic equation for U. Both integrality bounds
then hold for every $U(\zeta z)$ and every k-linear combination W
of those translates. If $W\ne0$, its norm from K to $k(z)$ is a
nonzero polynomial in z of degree at most $mM$ by the two bounds.
Moreover its order is at least $v(W)$, by the characteristic
polynomial of W, whose coefficients lie in $k[z]$. For clarity,
these coefficients are integral over $k[z]$ as symmetric functions
of integral roots, and rational integral elements belong to $k[z]$
by cancellation of denominators. The same reasoning applies to
$k[z^{-1}]$ for the degree bound.

Thus the first $mM+1$ coefficients distinguish all linear combinations
and their span is finite dimensional. If U had infinitely many
nonzero coefficients, choose arbitrarily many such exponents.
The projected translates span the entire space of these coordinates,
since a polynomial supported on the chosen exponents that vanished at
all dyadic roots of unity would have infinitely many roots in k.
This contradiction proves that U is polynomial and G is rational.

## 3. The exact differential identity and rational case

Write $F''$ for the second formal derivative, taken **before** any
substitution. In characteristic three
$$
             -F''(z)=\sum_{m\ge0} f_{3m+2}z^{3m} .
$$
Separate the even and odd coefficients in (1) and cube. For some
polynomial E of degree at most J,
$$
       F(z)^3=a^3 F(z^2)^3-b^3 z^3 F''(z^2)+E(z)^3.              \tag{5}
$$
The only reason for the coefficient field on the original labels
is $f_n^3=f_n$. In the finite-prefix case (5) holds modulo $z^{3N}$.
No composition of potentially truncated derivatives is being made
there. The coefficients on the right of (1) are supplied as needed.

Suppose a separable algebraic $G\in k[[z]]$ solves (5) exactly
with the same E. Its derivatives belong to $k(z,G)$ by implicit
differentiation. Thus (4) gives rationality. Its coefficients $g_n$
are ultimately periodic, since the coefficients of a rational
description lie in a finite field and the linear recurrence has
finitely many states. At left indices greater than J we have
$$
            g_{2m}=a g_m,\qquad g_{2m+1}^3=b^3 g_{3m+2}.
$$
An eventual even period can be halved by the even rule. After
removing the factors of two let $u$ be the periodic function on
residues of the remaining odd period M. On these residues
$$
           u(2x)=a u(x),\qquad u(3x+1)=a b^{-3}u(x)^3 .
$$
For the second relation first take an odd representative of x,
then double its odd successor. A factor of three in M can be removed
by the second relation and injectivity of cubing. We may thus assume
$\gcd(M,6)=1$. The two orders of composition give
$u(6x+2)=u(6x+1)$ since $a^3=a$. Hence u is constant. Iterating
the even rule shows that the coefficients were constant already
at every positive index greater than J. Indeed a nonzero eventual
constant requires $a=1$ and a zero constant pulls back to zero.
This proof also works when the hypothetical algebraic root is
defined only over k.

## 4. Quantitative separation of the residual

First take an irreducible P with $d\ge1$. Put $w=v(P(z,F))$,
replacing w by $\min(w,N)$ in the finite case. We use the
elementary resultant bound for polynomials A, B of Y-degrees
$u,v'$ and z-degrees $h_A,h_B$,
$$
          \deg_z\operatorname{Res}_Y(A,B)\le v'h_A+u h_B .
$$
This follows from the Sylvester matrix, whose adjugate also expresses
a nonzero resultant as $A R+B S$ with polynomial multipliers.

If $P_Y=0$ then $P_z\ne0$ by perfection of k and irreducibility.
Differentiating gives $v(P_z(z,F))\ge w-1$, so the resultant of
$P,P_z$ yields $w\le2dh+1$. Otherwise the resultant of $P,P_Y$
is nonzero. When $w>4dh+1$ this gives $v(P_Y(z,F))\le2dh$ and
a root $G\in k[[z]]$ of P with
$$
                        v(G-F)\ge w-2dh=:l.
$$
Indeed start Newton iteration at F. With derivative order e and
residual order $>2e$ each correction has order $>e$, preserving
the derivative order, and the next residual has order at least
twice the order of the correction. Completeness gives the bound.
The root is separable by $P_Y\ne0$.

Set $Y_*=G(z^2)$ and
$$
 V=a^3 Y_*^3-b^3 z^3G''(z^2)+E^3.
$$
Equation (5) for F and the contact estimate give
$$
                         v(G^3-V)\ge 2l-1.                       \tag{6}
$$
Indeed differentiating the error twice loses at most two orders
before the doubling substitution. In the finite case $3N\ge2l-1$.

Let $M(z,W)$ be the primitive irreducible polynomial of V. We claim
$$
          \deg_W M\le d,\qquad \deg_z M\le H=12d(h+J+1).
$$
Write
$D=P_{zz}P_Y^2-2P_{zY}P_zP_Y+P_{YY}P_z^2$,
so $G''=-D/P_Y^3$ along the root. Take the resultant in Y of
$P(z^2,Y)$ and
$$
 P_Y(z^2,Y)^3(W-a^3Y^3-E^3)-b^3 z^3 D(z^2,Y).
$$
The latter has Y-degree at most $3d$ and z-degree at most
$6h+3(J+1)$. The resultant is nonzero since $P,P_Y$ remain
coprime after substitution over $k(z)$. It vanishes at $W=V$.
Its W-degree is at most d and its z-degree at most
$3d\cdot2h+d(6h+3(J+1))\le H$. The primitive factor M has the
claimed bounds.

If $M(z,G^3)\ne0$, use the resultant of P with $M(z,Y^3)$.
Its order is at least $2l-1$ by (6) and $M(z,V)=0$,
and its degree at most $dH+3dh$.
If $M(z,G^3)=0$ but $G^3\ne V$, use instead the resultant of
$M,M_W$. It is nonzero since V belongs to the separable extension
$k(z,Y_*)$. Both power series roots $G^3,V$ divide M as monic
linear factors in W over $k[[z]]$. Thus $M_W(z,G^3)$ is divisible
by $G^3-V$, and the resultant has order at least $2l-1$ and degree
at most $2dH$. In either case
$$
             2(w-2dh)-1\le 24d^2(h+J+1).
$$
Finally if $G^3=V$, §3 gives constancy after J, impossible if
$l>r$. All cases give $w\le r+15d^2(h+J+1)$.

## 5. Passing to arbitrary polynomials

Factor P over $k[z,Y]$, retaining multiplicities. The orders of
the factors add, with an upper bound by the sum of the individually
capped orders if the final order is capped at N. The factors
independent of Y cost at most h. The sum of the other Y-degrees
is d, the sum of their squares at most $d^2$, and every individual
height is at most h. This proves (2).

## 6. An application to the dyadic local limit itself

For the negative integer $-m$ in Dyadic §2 let $C_m$ be its finite
sum of $2^b$ in (3) of that note, before multiplication by K.
Every code there begins at $m=1$ with weight 2 and appends letters
$m\mapsto2m$ of weight 2 or $m\mapsto3m-1$ of weight one.
Consequently $C(z)=\sum_{m\ge1} C_m z^m$ satisfies
$$
              C(z)=2z+2C(z^2)+z^{-1}C(z^3).
$$
The coefficients of $D(z)=(C(z)-2z)/6$ are integers since
$$
              D(z)=z^2+2D(z^2)+z^{-1}D(z^3)
$$
recursively defines them, starting at degree two. Reduce D modulo
three. If this series were algebraic, $D(z^2)\in k(z,D)$ by
the equation, since $D(z^3)=D(z)^3$. The second part of §2
would imply rationality.

To see that rationality is impossible, a nonzero finite pole away
from zero forces every square root of it to be a pole by the equation
for $D(z^2)$. Iterating gives infinitely many poles since the
characteristic is odd. Zero is regular. A polynomial of degree
$s\ge2$ is impossible because $3s-1>2s$. Thus the normalized
support series reduced modulo three is transcendental over $k(z)$.
This conclusion concerns the auxiliary series on negative integers.
No property of it was assumed of a component label in §§1–5.

## 7. An unconditional example and finite replay

Let $f_n=(-1)^{\tau(n)}\bmod 3$ for first hitting time $\tau(n)$
of 1, with zero for a nonhit. Take $f_0=0$. This satisfies (1)
with $a=b=-1$ everywhere, including at 1 by the two-step standard
cycle. Since $f_1=1$ and $f_2=-1$, (2) and (3) apply with $J=0$
and $r=2$ unconditionally. In particular even the parity of the
hitting time with a separate nonhit symbol prevents a uniformly
small relation.

[Replay](contact_check.py) computes these concrete signs on a
bounded interval and performs elimination over $\mathbb F_3$ on
the coefficient vectors of $z^iF(z)^j$. The highest pivot order
is the maximum possible contact for a nonzero coefficient vector
when the columns are independent. A dependence is reported at the
precision cap. Selected results at cap 2,048 follow.

| Total degree | Monomials | Maximum order |
|---:|---:|---:|
| 3 | 10 | 9 |
| 5 | 21 | 21 |
| 12 | 91 | 92 |
| 24 | 325 | 325 |
| 48 | 1,225 | 1,224 |
| 62 | 2,016 | 2,016 |

The observed orders here are close to the elementary dimension
lower bound. This is a bounded observation only.
