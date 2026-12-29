# Stabilization, quadratic algebraic contact and a linear dimension bound

**PROPOSED.** This strengthens [Ramification](Ramification.md).
The finite-state hypothesis in that note was useful for discovering
the limiting equation. In fact one can take the limit without that
hypothesis, by adding a single term. The resulting power series has a
quadratic upper bound on every polynomial contact. This controls
machines even when the maximum input length N is fixed in advance.

Continue to write $t=z-1$ and $k=\overline{\mathbb F}_3$. Use
$S_n(z)$ and the trit arrays $B_n(u)$ of Ramification §§1–3.
For a series $A\in k[[t]]$ let $v(A)$ be its order at $t=0$.

## 1. Statements

There is a unique $S\in\mathbb F_3[[t]]$ solving
$$
 S(z^2)=S(z)-z S(z)^3+B(z),\qquad
 B(z)=(z^{-1}+z^{-2})(1-X_0(z)),                                 \tag{1}
$$
where $X_0$ is the limit in Ramification §3 along $3\mid n$.
At every $m\ge1$ and $n\ge2m$,
$$
             S_n(z)+n z^{-1}\equiv S(z)\pmod{t^{3^m}}.            \tag{2}
$$
For every nonzero polynomial $P\in k[z,Y]$ with z-degree h and
Y-degree d one has
$$
             \boxed{\quad v(P(z,S))\le h+9d^2+15dh.\quad}        \tag{3}
$$
In total degree D the exponent two in this bound is sharp up to
constants by the count of monomials.

Suppose the arrays $B_n(u)$ through length N admit an r-dimensional
linear representation over $\mathbb F_3$, meaning
$$
       B_n(u)=v_0 M_{u_0}\cdots M_{u_{n-1}} w_0,\qquad
           u=\sum_{j=0}^{n-1}3^j u_j,\quad 1\le n\le N,
$$
with fixed matrices and endpoints at these lengths. Then
$$
             \boxed{\quad N\le4r+5+2\log_3(9+32(r+1)).\quad}      \tag{4}
$$
Every deterministic machine with r states gives such a representation,
even in reverse reading order by transposing all matrices and reversing
the endpoints. Thus even finite replays to growing length require
unbounded dimension. These results are about the trit derivative of
the incoming density, a finite observable at each depth. They do not
imply that every positive integer reaches 1.

## 2. Stabilization without an automaton

Set $A_n=S_n+n z^{-1}$. For $m\ge1$ we can identify the reduction
modulo $t^{3^m}$ with the cyclic coefficient array modulo $3^m$,
since $z^{3^m}-1=t^{3^m}$. Projection of such arrays sums over
lifts. Substitution $z\mapsto z^2$ permutes the entries by
doubling, and cubing an $\mathbb F_3$ series is substitution of
$z^3$. For $n\ge m+1$, $n\ge2$, Ramification (5) gives
$$
           A_n(z^2)=A_n(z)-z A_{n-1}(z)^3+B(z)
                              \pmod{t^{3^m}}.                    \tag{5}
$$
Indeed $R_n$ equals
$z^{-2}-z^{-1}+(z^{-1}+z^{-2})(X_0-n)$ at this precision. The
unweighted cylinders of level below n have already vanished, and
each remaining high summand $T^{3^l}$ at $l\ge m$ is the constant
$T(1)=-1$. This also verifies (5) directly by substitution of
$A_n$. At $z=1$ the same equation holds for $n\ge2$.

At any level $1\le m\le n$, the array of $A_n$ vanishes off the
units. This follows from $H=0$ on nonunits and the extra term being
at $-1$. Also $A_n(1)=B(1)$ for $n\ge1$ by (5) at 1 applied one
step later. Write $D_n=A_{n+1}-A_n$. At level one for $n\ge2$,
$D_n$ is invariant under doubling by subtracting (5) and using its
previous total zero. It is supported on the two units and has total
zero, hence vanishes.

Inductively assume stabilization modulo $3^{m-1}$ in the array
sense for $n\ge2(m-1)$, with $m\ge2$. Then for $n\ge2m-1$ the
level-m array $D_n$ is invariant under doubling and hence constant
on the units by transitivity. For $n\ge2m$ use the equation at
level $m+1$. Its difference gives
$$
         D_n(z)-D_n(z^2)=z D_{n-1}(z)^3
                                   \pmod{t^{3^{m+1}}}.
$$
The right array has period nine since $D_{n-1}$ at level m
is constant on the units and zero elsewhere. This period divides
$3^m$. Consequently on iterating the difference equation through
$2\cdot3^{m-1}$ doublings, the change in the array value at any
unit is the same over each of the next two such blocks. Indeed
all arguments in corresponding positions coincide modulo $3^m$.
These blocks successively visit the three lifts of the starting
unit, since two generates the units. The three values are an
arithmetic progression in characteristic three and sum to zero.
Thus the projection of $D_n$ to level m vanishes, proving (2).

The compatible projections define S and (5) gives (1). For uniqueness
let R be a difference of two solutions in $\mathbb F_3[[t]]$.
Its value at 1 is zero. The level arrays of R satisfy
$R(z)-R(z^2)=zR(z)^3$. On nonunits the right array is zero.
At each nonzero nonunit the three lifts are in one orbit under
doubling at the next level, so their sum is zero. The coordinate
at zero might a priori be present. At level one all unit values
are equal, and the right array at level two then has period three,
since its nonzero entries use level-one values of R. The preceding
three-lift argument at level one forces the unit values there to
be zero, and the total gives zero at zero. At every successive
level the coordinate at zero now vanishes by projection, the unit
values are constant, and the next-level argument of period nine
forces them to vanish. Hence all projections are zero.

## 3. Transporting an algebraic approximation

Set $A=z^{-1}+z^{-2}$ and $T=z/(1+z)$. Since
$X_0-X_0^3=T^3-T(1)$, the forcing in (1) satisfies
$$
  L(z,B)=0,\quad L(z,U)=z^6 U^3-z^2(1+z)^2U-
                                   (z^3-T(1)(1+z)^3).
$$
All three roots have the same local feature at $-1$. They are
regular power series plus a term of valuation exactly $2/3$.
They are regular at every other nonzero finite point. This follows
from [Ramification §5](Ramification.md), since the roots differ
by multiples of A and the same calculation applies to
$A(1-X_0)$.

First let P be irreducible with $d\ge1$. Form
$$
             Q(z,Y)=\operatorname{Res}_U
                \big(L(z,U),P(z^2,Y-zY^3+U)\big).
$$
This nonzero polynomial has degrees
$\deg_Y Q\le9d$, $\deg_z Q\le9d+6h$. All factors in its root
product are regular at $z=1$. For the root B one factor is
$P(z^2,S(z^2))$ when evaluated at $Y=S(z)$. As $z^2-1$ has
a simple zero at one, $v(Q(z,S))\ge v(P(z,S))$. If P does not
divide Q, the Sylvester resultant in Y has degree at most
$d(9d+6h)+9dh$ and order at least $v(P(z,S))$. This gives (3).

Suppose P divides Q and $v(P(z,S))>9d^2+15dh$. By the resultant
and Newton argument of [Contact §4](Contact.md), now at $z=1$,
P is separable in Y and has a root $G_0\in k[[t]]$. Since P divides Q,
a root $G_i$ of $P(z^{2^i},Y)$ can be continued by
$$
        G_{i+1}=G_i-z^{2^i} G_i^3+U_i,\qquad
           L(z^{2^i},U_i)=0,\qquad P(z^{2^{i+1}},G_{i+1})=0 .
$$
Indeed substitution in the resultant supplies one of the three
roots $U_i$, whose expansions at 1 are all regular. Thus every
$G_i$ is a power series in t.

This is impossible by the same root-of-unity argument as in
Ramification §6. For completeness, after m steps let $q=2^m$
and take $K_q=k(z^q,G_m)$. Its degree over $k(z^q)$ is at most d.
The extension by z is Galois of degree at least $q/d$. An
automorphism fixing $K_q$ sends z to $\zeta z$ with $\zeta$ of
order at least $q/d$. Extend the embedding over the intermediate
algebraic functions into an algebraic closure of $k((t))$.
For sufficiently large m the image of $G_0$ is regular since
$\zeta$ avoids the finitely many exceptional points of P.
There is exactly one index $0\le i<m$ at which the new argument
$\zeta^{2^i}z^{2^i}$ is centered at $-1$. The root $U_i$ introduces
a term of valuation $2/3$ beyond a regular series. This valuation
persists in all subsequent $G_i$ since the cubing term only adds
errors of order at least two. The image of $G_m$ should have been
fixed and regular. This contradiction handles $P\mid Q$.
Summing orders over irreducible factors and allowing the
z-only factors proves (3).

## 4. A common suffix forces a polynomial approximation

Write $M(z)=M_0+zM_1+z^2 M_2$ and $m=\lfloor N/2\rfloor$.
We may suppose $m\ge r+1$, since the other case is immediate.
For $0\le i\le r+1$, (2) at length $N-i$ gives
$$
 S(z)^{3^i}\equiv S_{N-i}(z^{3^i})+(N-i)z^{-3^i}
                                      \pmod{t^{3^m}}.
$$
For $i=m$ use the stated constant term at 1. In the matrix formula
for $S_{N-i}(z^{3^i})$ the factors are precisely
$M(z^{3^i}),\ldots,M(z^{3^{N-1}})$ in that order. Thus every
right side is a linear combination of the r entries of the common
suffix column starting with factor $r+1$, together with 1.
Multiply the combinations by $z^D$, $D=3^{r+1}$. Their coefficients
are now polynomials of degree at most $2D$, since the products before
the common suffix have degree at most $2\sum_{i=0}^r 3^i=D-1$.

The $r+2$ coefficient rows of length $r+1$ are dependent over
$\mathbb F_3(z)$. Using minors of a maximal independent set gives
a nonzero relation with polynomial coefficients of degree at most
$2(r+1)D$. As $z^D$ is a unit at 1 and the powers $Y^{3^i}$ are
distinct, this yields a nonzero P of degrees
$h\le2(r+1)D$ and $d\le D$ with $v(P(z,S))\ge3^m$.
Equation (3) yields
$$
            3^m\le (9+32(r+1))3^{2r+2}.
$$
This proves (4).

[Replay](order_check.py) checks the stabilization through depth nine
of the original arrays, the resulting cubic forcing modulo
$t^{3^m}$ through $m=4$, and contact orders up to degree seven
there. It uses the eliminator of [Contact](Contact.md).
