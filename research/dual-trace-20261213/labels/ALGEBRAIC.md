# Algebraic independence of a component series and its ternary dilation

**PROPOSED written theorem.** The argument excluding inseparability
height $c\ge2$ in §4 uses the inverse path input identified there.
The argument for $c=1$ has no analytic dependency. No part of the
claim here assumes the truth or falsity of the Collatz conjecture.

Let $k=\overline{\mathbb F}_2$, $K=k(X)$ and let f take values
in $\mathbb F_2$ on the positive integers. Suppose
$$
              f(Tn)=f(n)\quad\text{for all sufficiently large n},
        \qquad T(2n)=n,\qquad T(2n+1)=3n+2.
$$
Set $F=\sum_{n\ge1} f(n)X^n$. We claim
$$
  \boxed{\quad F\text{ transcendental over }K
   \quad\Longrightarrow\quad F(X),F(X^3)
                   \text{ algebraically independent over }K.\quad} \tag{1}
$$
In particular, a nonempty proper union of ordinary components
would have an indicator satisfying this conclusion, by
[the automatic case](AUTOMATIC.md).

Here is the main idea. An algebraic correspondence between F
and its next dilation would give local formal expansions in
a parameter measuring the change in F. We can choose this parameter
so that the rotations act on X alone, and the dilation sends
the parameter to a power of two. The resulting formal change
in F obeys the homogeneous Collatz equations even when the
original f has defects. At height one the change is then forced
to come from the negative first-visit tree. Its rotations violate
the algebraicity of the initial correspondence.

This distinguishes two notions of independence. The
[finite-rank theorem](FINITE_RANK.md) treats arbitrarily many
dilations but only additive relations. Here there are two
dilations and arbitrary polynomial relations. For a separate
low-degree argument, see [the ninth root](QUADRATIC.md).

## 1. Passing to one function field

Write $\sigma h=h(X^3)$, $\rho_\zeta h=h(\zeta X)$ for roots of
unity of 3-power order, $D=X\,d/dX$, $Y=\sigma F$ and
$P_2=\sum_{\omega^3=1}\omega^{-2}\rho_\omega$.
The even and odd rules give
$$
          DF=F+F^2+E,\qquad (P_2 F)^2=X(Y+Y^2)+E'                 \tag{2}
$$
for polynomials $E,E'\in K$, as in
[QUADRATIC §1](QUADRATIC.md#1-fields-and-inseparability).
Only these equations and transcendence are used below.

Assume that F and Y are algebraically dependent. Let A be
the relative algebraic closure of K in $k((X))$, and B an
algebraic closure of K in an algebraically closed overfield.
As in QUADRATIC §1, B and $k((X))$ are linearly disjoint
over A. Use the field
$$
     M=A(\rho_\zeta\,\sigma^i F:
                        \zeta\text{ of 3-power order},\ i\ge0).
$$
Every generator displayed is algebraic over $A(F)$. For pure
dilations, apply $\sigma$ successively to the assumed relation.
For any rotation, sufficiently late dilations are fixed by that
rotation, so work backwards along the rotated relation. All the
generators are transcendental over A, so each such algebraic
relation works in both directions. The field M is stable under
rotations, $\sigma$, and D, the last assertion following from
the first equation of (2).

For any two elements u,v transcendental over A in M, define
$h(u)-h(v)$ as the difference between their Frobenius heights
in any common finite one-variable function field over B. Here
the height of u in L is the largest j with $u\in L^{2^j}$.
Equivalently $2^j$ is the inseparable degree of $L/B(u)$, so
these differences are independent of L. They are preserved
by every simultaneous rotation and by dilation of both elements,
since the corresponding substitutions induce automorphisms
on the algebraic constant field B. For rotation of a single
element the height difference is zero, by iterating up to its
finite order on the Laurent field.

Normalize $h(F)=0$ and put $c=h(Y)$. By (2), $c\ge1$.
Indeed in a common field the three rotations of F have the
same height as F, and taking their sum with constant coefficients
cannot decrease it. The height of $Y+Y^2$ equals that of Y by
differentiation over B after extracting the largest common square
power. It follows that
$$
                       h(\rho_\zeta \sigma^i F)=ic.
$$
Consequently **M is separable algebraic over $A(F)$**. For a
finite list of generators including F, work first over B. If F
were a square in the field they generate, all the listed generators
would be squares by the height differences. This is impossible in
a one-variable function field over perfect constants. So F is a
separating variable. Descend separability to A by linear disjointness.

Put $p=2^c$. The element Y is separable algebraic over $A(F^p)$.
Indeed in $B(F,Y)$ the height of F is zero as just shown, so
the height of Y is c. The inseparable degree of $B(F,Y)/B(Y)$
is therefore p. The irreducible polynomial in F over $B(Y)$
involves only powers divisible by p. By taking a primitive
relation over A, which stays irreducible over B, the same holds
over A. That relation is separable in Y over $A(F)$ and hence
also separable in Y over $A(F^p)$.

## 2. Local expansions and the parameter

There is a homomorphism
$$
              \Theta:M\longrightarrow M[[t]],\qquad
              \Theta|_A=\mathrm{id},\qquad \Theta F=F+t,
$$
reducing to the identity at $t=0$. On $A(F)$ this is ordinary
substitution. For any finite separable extension lift each simple
root at $t=0$ recursively, using the nonzero derivative at the
root to solve for the next coefficient. Uniqueness gives
compatibility on the union. Each $\Theta u$ is algebraic over
$M(t)$ by its defining polynomial.

Define the changes in the values by
$$
       V_\zeta=\Theta(\rho_\zeta F)-\rho_\zeta F,\qquad
       U=\Theta Y-Y .
$$
Each $V_\zeta$ has t-order one. Indeed F and $\rho_\zeta F$
are both separating variables in their common field, so the
derivative with respect to F over A on the latter is nonzero.
We have $U\in t^p M[[t^p]]$ by the separability over $A(F^p)$
and $\Theta(F^p)=F^p+t^p$. Its order is exactly p. Over B,
$Y^{1/p}\in B(F,Y)$ is separating, so its expansion has nonzero
linear term. Raising that expansion to the p-th power gives
$\Theta Y$ by uniqueness on extension of constants.

For $\phi=\rho_\zeta$ or $\sigma$ and $W=\Theta(\phi F)-\phi F$,
$$
                    \Theta(\phi u)=(\phi\Theta u)\circ W           \tag{3}
$$
for $u\in M$. Here $\phi$ on a t-series acts on coefficients,
and composition means substitution in t. The two sides agree
on $A(F)$ and have the same value at $t=0$, hence agree by
uniqueness of the lifted roots. Apply (3) to the identities
$\rho_\eta\rho_\zeta=\rho_{\eta\zeta}$ and
$\rho_\zeta\sigma=\sigma\rho_{\zeta^3}$. This gives exactly
the hypotheses (1) of [formal parameter descent](GERM_DESCENT.md).

That lemma gives $R\in t k((X^{1/m}))[[t]]$ with nonzero
linear term, where $m=|3-p|$. Define $\Phi u=(\Theta u)\circ R$.
We have
$$
   \Phi F=F+R,\qquad
   \Phi(\rho_\zeta F)=\rho_\zeta F+\rho_\zeta R,\qquad
   \Phi Y=Y+(\sigma R)(t^p).                                      \tag{4}
$$
Unlike the original expansions $V_\zeta$ and U, the new R need
not be algebraic in t.

## 3. The equations survive the change of parameter

We use D on the coefficients, treating t as constant and taking
parity of the exponent on $m^{-1}\mathbb Z$. This is valid since
m is odd. Although we have not assumed that D intertwines with
$\Phi$ on F, it does so on $A(F^p)$: it agrees on A and kills
both $F^p$ and $(F+R)^p$. It then intertwines on Y by separability
over $A(F^p)$. More explicitly, applying the two derivations
$D\Phi$ and $\Phi D$ to its polynomial gives the same result on
the coefficients, and its derivative in Y maps to a unit of
the formal series ring. Now $DY=Y+Y^2+\sigma E$, so (4) gives
$$
                      DR=R+R^2 .
$$
Here we canceled the identical errors and used commutation of
D with $\sigma$, which is injective. Applying $\Phi$ to the
other identity of (2) gives
$$
           (P_2 R)^2=X\big((\sigma R)(t^p)+(\sigma R)(t^p)^2\big). \tag{5}
$$
These are identities in formal t-series, so comparing Laurent
coefficients separately at each t-degree is legitimate. The
operator $P_2$ now acts on exponents in $m^{-1}\mathbb Z$ by
reduction modulo three.

For each odd positive integer b set
$$
               g_j(x)=[X^x t^{b2^j}]R,\qquad x\in m^{-1}\mathbb Z
$$
with $g_j=0$ for negative j. The b dependence is suppressed.
For every such chain the two equations give
$$
             g_j(2x)=g_{j-1}(x)^2,\qquad
             g_j(3x+2)^2=g_{j+1-c}(2x+1).                        \tag{6}
$$
Indeed in (5) use $DR=R+R^2$ on the right and
$2(3x+2)=1+3(2x+1)$. The equations cover negative j as well
with both sides zero. At $b=1$ the coefficient at $j=0$
is nonzero as a Laurent series.

## 4. Two possible heights

If $c\ge2$, (6) for $b=1$ is impossible by
[LABELS §4](LABELS.md#4-excluding-cge2). For clarity, the only
external input needed here is the existence, at every ternary
unit, of legal reverse paths with arbitrarily large excess of
odd over even steps. [PR 237, VARIATION (5)–(6)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/VARIATION.md)
implies this as explained there, with its stated analytic inputs.
We take that result as **source-qualified**. A nonzero entry at
level zero has odd address by the even identity. One forward odd
step supplies a nonzero entry at a ternary unit on the same
lattice. Under a reverse odd step the index decreases by $c-1$,
while a reverse even step increases it by one. A sufficiently
large excess thus forces a nonzero coefficient at negative index.
The rational pole argument in [POLES](POLES.md) cannot simply
be used here, since the coefficient functions are Laurent series.

We are left with $c=1$ and $m=1$. Define
$$
             \psi(t)=[X^{-1}]R .
$$
This coefficient extraction is performed separately in each
t-degree. At address $-1$ equation (6) implies
$\psi\in t\mathbb F_2[[t]]$. Its linear coefficient is one.
Indeed at level zero any nonzero address must always depart odd
under T, and the only signed integer with this property is
$-1$ by $T(x)+1=3(x+1)/2$ for odd x.

Let $p_j(W)$ be the negative first-visit polynomial of
[NEGATIVE](NEGATIVE.md): it lists $W^n$ for $n>0$ such that
$-n$ first hits $-1$ after exactly j even departures, with
arbitrary odd departures. This is a polynomial since $n\le2^j$
by the reverse construction. Put
$$
               R_*(t)=\sum_{j\ge0}p_j(X^{-1}) t^{2^j}.
$$
We obtain the full change of parameter, including all the odd b,
$$
                           R=R_*\circ\psi .                        \tag{7}
$$
In fact a nonzero entry on any fixed chain follows T at the
same level on odd steps and one lower on even steps. Thus its
path must hit $-1$ with some number $a\le j$ of even steps,
since an infinite all-odd tail can only be at $-1$. No
nonnegative start can hit $-1$. Conversely for such a first
visit, the coefficient at $b2^j$ of that starting address is
the coefficient at $b2^{j-a}$ of $\psi$. Reading (6) backwards
applies only squaring, which fixes these coefficients. This is
exactly the coefficient of $\psi(t)^{2^a}$, proving (7).

## 5. Returning to algebraicity

For any nonidentity rotation $\zeta$, parameter descent gives
$V_\zeta\circ R=\rho_\zeta R$. Since $\psi$ is invertible for
composition and fixed by rotations, we have
$$
                       V_\zeta\circ R_*=\rho_\zeta R_* .             \tag{8}
$$
But $V_\zeta$ is algebraic over $M(t)$. A nonzero polynomial
relation over M for $t,V_\zeta$ therefore gives a nonzero
polynomial relation for $R_*,\rho_\zeta R_*$. Both series
have coefficients in K, so the polynomial may be taken over K
by expanding its finitely many coefficients on a K-basis of
their span and using a nonzero component.

We spell out why an ordinary polynomial relation of this kind
already forces a linearized one. If $A_1(t),A_2(t)$ are two
additive series with zero constant coefficient, take a nonzero
relation $Q(A_1,A_2)=0$ of least total degree D. In two
independent pairs of variables u,v put
$$
                 L(u,v)=Q(u+v)-Q(u)-Q(v).
$$
The constant term of Q is zero. On substituting $A(t)$ for u
and $A(s)$ for v the result vanishes by additivity. Every
monomial of L has degree less than D in each pair separately.
The evaluated monomials of degree less than D in each variable
pair are linearly independent by minimality. Their products in
independent variables are independent as well, by taking
coefficients in s and then using independence in t. Thus
$L=0$. Splitting the coordinates and using the binomial
expansion in characteristic two gives
$$
               Q(u)=\sum_j a_j u_1^{2^j}+\sum_j b_j u_2^{2^j}.
$$
Indeed a non-power of two has a nontrivial odd binomial
coefficient by expanding in binary digits.

The two series in (8) are additive, so the last relation would
give a nontrivial left skew-polynomial relation over K between
the negative tree and its rotation. This contradicts
[rotation independence](ROTATIONS.md), with $W=X^{-1}$ and
rotation by $\zeta^{-1}$. This proves (1) with the input
identified in §4.

**Boundary.** The proof works for finite defects, including the
indicator of eventually visiting a given transient target. It
does not explain why an additional *exact* component would force
any algebraic relation. In particular the existence of two
algebraically independent power series in one formal variable
is entirely consistent.
