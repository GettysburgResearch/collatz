# Two independent dilation families for any nontrivial component label

**Proposed written theorem.** [Pole orders](POLES.md) replace
the source-qualified inverse-word input of §4, and [automatic
kernels](AUTOMATIC.md) replace the density and merger inputs of §6
for exact component labels. These give a proof using only classical
external results for that application. Both earlier arguments are
retained below. This applies to any binary label with finitely many
defects. The application to an exact Collatz component is in §6.
The theorem is a restriction on possible labels. It does not imply
that a nontrivial component exists or exclude every such component.

Let $f(n)\in\mathbb F_2$ for $n\ge1$ satisfy $f(n)=f(Tn)$
outside a finite set, with
$$
                 T(2n)=n,\qquad T(2n+1)=3n+2 .
$$
Write $F=\sum_{n\ge1} f(n)X^n$, $k=\overline{\mathbb F}_2$,
$K=k(X)$. Suppose F is transcendental over K. Then the two
families taken together
$$
       \boxed{\qquad F(X^{2^j}),\quad F(X^{3\cdot2^j})
                    \qquad (j\ge0) \qquad}                         \tag{1}
$$
are linearly independent over K, **even modulo series algebraic
over K**. In particular no identity with finitely many rational
coefficients and an algebraic inhomogeneous term can couple
these two dilation families.

The mechanism for (1) uses the square map twice. Assuming dependence,
we first change variables in a formal series ring for that operator
([rotation descent](DESCENT.md)). The transformed coefficients
satisfy the signed integer Collatz rule with two different index
shifts. In one case arbitrarily biased inverse words give a
contradiction. In the other case, starting from the variable of a
positive label, we recover the entire first-visit tree of **−1**.
A [rotation independence argument](ROTATIONS.md) rules out the original dependence
on that tree.

## 1. Operator conventions

Use $\tau$ for squaring and $\sigma$ for substitution of $X^3$.
Use $\rho_\zeta$ for substitution of $\zeta X$ for each $\zeta$
of 3-power order, and $D=X\,d/dX$. Identify two Laurent series
in $k((X))$ when their difference is algebraic over K. This
quotient is a K-vector space. All the operations just listed
descend to additive maps on it. For D, one elementary verification
is that any algebraic Laurent series satisfies a nonzero additive
polynomial over K with nonzero linear coefficient. Take a linear
dependence of its successive squares including power one, then
remove any common squaring by splitting rational coefficients on
the basis $1,X$ over $K^2$ and taking square roots. Differentiation
of this relation expresses the derivative algebraically.
The nonzero operators in $K[\tau]$ act injectively on the quotient:
a solution of an additive polynomial equation with algebraic right
side is algebraic.

Here are details on the use of fractions. Two nonzero skew
polynomials A and B have a nonzero common left multiple. Solve
$C A=D' B$ with $\deg C\le\deg B,\ \deg D'\le\deg A$ by linear
algebra over K, since there is one more unknown than coefficient
equations and degrees add on nonzero products. This permits
successive eliminations. If $A G=B F$ in the quotient with
$A\ne0$, assign G the coordinate $A^{-1}B$ in the skew Laurent
series division ring using the perfect closure of K for
coefficients. Negative powers of $\tau$ act on coefficients by
inverse Frobenius in that ring. A nonzero series is invertible
by factoring its lowest term and using a geometric series. No
inverse Frobenius on the original vector space is required.
A common left multiple and the injectivity above show that the
coordinate is well defined and additive. It intertwines the left
action of $K[\tau]$ with left multiplication, by the same
elimination. We assign zero the coordinate zero. Coordinates
relative to a different nonzero generator combine by multiplication
in the indicated order: if $A G=B H$ and H has coordinate W then
G has coordinate $A^{-1}B W$, as one sees by clearing H via a
common left multiple.

For any coordinate of nonnegative order its coefficients are in
K itself. In fact, if the two sides of $A G=B F$ have a common
initial power of $\tau$ in their operators, separate the coefficients
into squares plus X times squares. The two pieces of an algebraic
Laurent series are again algebraic: D gives the odd piece, and
square roots preserve algebraicity. Hence a nonzero relation still
holds in the quotient after lowering by one power. Repeat until
one operator has nonzero constant coefficient. At nonnegative
order the denominator A then has nonzero constant coefficient,
so its power series inverse uses only K.

## 2. Assuming dependence

A relation within either family alone gives algebraicity, also
for $F(X^3)$ since $k(X)/k(X^3)$ is algebraic. Thus a failure of
(1) gives
$$
                  A\sigma F=B F,\qquad A,B\in K[\tau]\setminus\{0\}.
                                                                    \tag{2}
$$
All equations between Laurent series in this section are in the
quotient. Set $U=A^{-1}B$. Every $\rho_\zeta F$ has a coordinate
$V_\zeta$: apply $\rho_\zeta$ to (2) and induct on the order of
$\zeta$ using $\rho_\zeta\sigma=\sigma\rho_{\zeta^3}$, starting
at $V_1=1$. Substitution in the coefficient equations gives
$$
   V_{\eta\zeta}=(\rho_\eta V_\zeta)V_\eta,\qquad
   (\sigma V_{\zeta^3}) U=(\rho_\zeta U)V_\zeta .                   \tag{3}
$$
The first equality and finite order imply
$\operatorname{ord} V_\zeta=0$.

Let $P_2$ project onto exponents equal to two modulo three,
so $P_2=\sum_{\zeta^3=1}\zeta^{-2}\rho_\zeta$. The normalizing
factor $1/3$ equals 1 in k. The component equations give
$$
            D F=(1+\tau) F,\qquad
            \tau P_2 F=X(1+\tau)\sigma F .                         \tag{4}
$$
Indeed the even part of F is $F^2$ up to a polynomial, and the
odd part uses $f(2n+1)=f(3n+2)$. In coordinates the second
equation reads
$$
       \tau\Big(\sum_{\zeta^3=1}\zeta^{-2} V_\zeta\Big)=X(1+\tau)U. \tag{5}
$$
Thus $c=\operatorname{ord} U\ge1$. All entries of (3) now lie
in $K[[\tau]]$.

For power series of operators apply D to their coefficients.
The product rule is $D(MN)=(DM)N+M_0 DN$ where $M_0$ is the
constant coefficient, since derivatives of squares vanish.
We have
$$
                        D U=(1+\tau)U.                              \tag{6}
$$
To check it, choose the denominator A in (2) with $A_0\ne0$,
hence $B_0=0$. Differentiate (2). Since $D\sigma F=(1+\tau)
\sigma F$ by (4) and $3=1$ in k, the coordinates give
$(D A)U+A_0(1+\tau)U=D B$. Compare with $A U=B$.

## 3. The coefficient system

Apply [rotation descent](DESCENT.md) to (3) and obtain R there
with coefficients in $k((X^{1/m}))$, $m=|3-2^c|$. Its constant
coefficient is nonzero. From
$U R=(\sigma R)\tau^c$ and (6) we get
$$
                          D R=(1+\tau)R .
$$
Indeed differentiate the product, use $U_0=0$, cancel the
right factor $\tau^c$ and use injectivity of $\sigma$. The
derivative is still the parity projection on this odd-denominator
lattice. Multiplication of (5) on the right by R gives
$$
                 \tau P_2 R=X(1+\tau)(\sigma R)\tau^c,              \tag{7}
$$
where $P_2$ now acts on each coefficient using the residue of
the exponent in $\mathbb Z/3$. These identities of operators
are exact. The change by R only uses multiplication of formal
operators. We do not evaluate an infinite operator on F.

Write $g_j(x)=[X^x\tau^j]R$ for $x\in m^{-1}\mathbb Z$ and
put $g_j=0$ for negative j. Comparing coefficients gives
$$
 \begin{aligned}
  g_j(2x)&=g_{j-1}(x)^2,\\
  g_j(3x+2)^2&=g_{j+1-c}(2x+1).                                   \tag{8}
 \end{aligned}
$$
For the second equation use $(1+\tau)\sigma R=D\sigma R$.
The exponent at left in (7) is $2(3x+2)=1+3(2x+1)$.
Thus (8) holds for all integer j, including negative indices
where it is vacuous.

## 4. Excluding $c\ge2$

For the elementary alternative see [POLES](POLES.md).

From any nonzero entry with address y a reverse even step $2y$
gives a nonzero entry one level higher. A legal reverse odd step
$(2y-1)/3$ gives one $c-1$ levels lower. Its legality here is
just $y\equiv2\bmod3$. Starting at any nonzero entry of level
zero, y is odd by (8). A forward odd step gives a nonzero
entry one reaches at level $c-1$ with address $(3y+1)/2$,
a ternary unit. There is no sign restriction.

We use the following **source-qualified** consequence of
[PR 237, VARIATION (5)–(6)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/VARIATION.md)
with its analytic and positivity inputs. At every ternary unit
there are legal reverse paths with arbitrarily large excess
of odd over even steps. Here are details. For a fixed unit z,
write $L_t(q)=L^*(t,q;z)$ there, the nonnegative weights of strict
legal words by odd count. With P convolution by a fair bit, the
two cited bounds give
$$
      \sum_t\|L_{t+1}-P L_t\|_1<\infty,\qquad
                        \inf_t\|L_t\|_1>0.
$$
Start at a large fixed s so the error tail is less than a quarter
of the infimum. Then $L_t$ differs from $P^{t-s}L_s$ by less
than that amount in sum norm. For every fixed H the latter has
mass tending to $\|L_s\|_1/2$ on $2q-t>H$, by binomial symmetry
and the vanishing central mass. Hence a legal path exists.
On our lattice every such path stays on that lattice, since m
is prime to three and the inverse division by three is legal.
For $c\ge2$ this takes a nonzero entry to negative index, a
contradiction.

## 5. Excluding $c=1$

Now $m=1$. At $y=-1$ equation (8) shows $g_j(-1)\in\mathbb F_2$.
At level zero only odd integers are possible. For any nonzero
entry there, arbitrarily many successive T steps must be odd.
The identity $T(y)+1=3(y+1)/2$ at an odd y implies $y=-1$.
In particular $g_0(-1)=1$.

Right-multiply R by the inverse of
$\sum_{j\ge0}g_j(-1)\tau^j$. This series has coefficients in
$\mathbb F_2$ and commutes with $\tau$. The equations for R still
hold, and the coefficients at $-1$ are now zero except in level
zero. Any nonzero entry follows T at the same level on odd
steps and one level lower on even steps. Therefore it must reach
$-1$, since an eventual all-odd path can only be there.
It must use exactly j even steps to its first visit. Conversely
every such path gives value 1 by (8), reading backwards from the
unique nonzero entry at $-1$. No nonnegative integer reaches $-1$.
We have proved that the normalized R is exactly the operator
$R(X^{-1})$ of [NEGATIVE](NEGATIVE.md) in that note's notation.


Now take a primitive cube root $\zeta$ and write $V_\zeta=C^{-1}E$
with nonzero $C,E\in K[\tau]$. The first equation of the
descent lemma survives normalization on the right, since the
normalizing coefficients are constants. It gives
$$
                            C \rho_\zeta R=E R.
$$
Put $Y=X^{-1}$ and apply [rotation independence](ROTATIONS.md)
to the two distinct rotations $1,\zeta^{-1}$. This contradiction
finishes (1). The index shift in $U R=(\sigma R)\tau$ is why we
use the rotation comparison at this last step.

## 6. Applications to actual components

For the proof using Cobham’s theorem see [AUTOMATIC](AUTOMATIC.md).
Here we use two additional **source-qualified** inputs. First,
the [merger estimate used in DIGITAL](../twins/DIGITAL.md#1-matching-dilations-and-ordinary-harmonics)
gives $f(n+d)=f(n)$ outside a set of density zero for every
fixed positive d. This also holds along each fixed arithmetic
progression, by domination. Second, we use the ordinary density
and positivity statement of
[PR 237, TERMINALS §5](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/TERMINALS.md)
with its dependencies for entire components. If one takes f
to be the indicator of a nonempty proper union of components,
it has an ordinary mean strictly between 0 and 1. This last
conclusion also follows by approximating with finite unions
since their densities add to one.

For any such f, or indeed for any finite-defect label with
ordinary mean strictly between 0 and 1, **both F and the series
of $f(3n)$ are transcendental**. The subsequence has the same
mean, by comparing consecutive triples using the merger estimate.
Either sequence u satisfies $u(2n)=u(n)$ for large n and is
invariant in density under fixed shifts.

To verify the transcendence assertion, an algebraic binary
sequence would have only finitely many distinct subsequences
$u(2^j n+r)$ for $0\le r<2^j$, using any value at zero. Here
is a direct proof. As in §1 its power series W satisfies
$W=\sum_{i=1}^d a_i W^{2^i}/q$ for polynomial $a_i,q$ with
$q\ne0$ (the zero series is immediate). The space of
$$
            q^{-1}\sum_{j=0}^{d-1} b_j W^{2^j}
$$
over a fixed finite field containing the coefficients, with
polynomial $b_j$ of degree at most a fixed bound at least all
degrees of q and the $a_i$, is finite and contains W. Both
binary sections with square roots of coefficients preserve
this set: pass to denominator $q^2$, replace the one unsquared
W using the relation and then take sections. The numerator
polynomial degrees at most double before the section, and
the denominator returns to q. On binary inputs these are
ordinary sections.

All the finitely many subsequences agree in density with
$u(n)$ by the two properties above. Choose any large n outside
their combined exceptional sets. Then **every** interval
$[2^j n,2^j(n+1))$ is monochromatic, contradicting the
ordinary mean by subtracting prefix sums as j tends to infinity
at this fixed n.

## 7. Independence of the three trit rows

Whenever F and Z are transcendental, the three series of $f(3n+i)$ for
$i=0,1,2$ are linearly independent over K modulo algebraic
series. This includes identities with arbitrary **finite
translates** of each sequence, since polynomial shifts of
the series affect at most finitely many boundary coefficients.

Put
$$
 Z=\sum f(3n)X^n,\quad H=\sum f(3n+1)X^n,\quad G=\sum f(3n+2)X^n
$$
using $f(0)=0$. Work in the quotient. The even and odd parts
give
$$
   D Z=Z+Z^2,\qquad D G=G+H^2,\qquad D H=XG^2.
$$
Indeed $G$ also represents $f(2n+1)$, whose even subsequence
is $f(4n+1)=f(3n+1)$ for large n. The odd subsequence of H is
$f(6n+4)=f(3n+2)$ for large n. Also $X G^2=F+F^2$, so G is
transcendental. A relation $H=bG$ with $b\in K$ would give
$(X+b^3)G^2=(Db+b)G$, impossible since X has no rational
cube root. This eliminates relations missing Z.

Suppose now that $Z=aG+bH$ for $a,b\in K$. The case $a=b=0$
was ruled out in §6. Differentiation gives
$$
           (a^2+Xb)G^2+(b^2+a)H^2+(D a)G+(D b+b)H=0.
$$
The first two coefficients cannot both vanish since that
would give $a=b^2$ and $b(b^3+X)=0$. Thus H and G belong to
a single line over the skew fractions of §1, and Z belongs
to it too. That line also contains F by $XG^2=F+F^2$.
Applying $\sigma$ gives one line containing $\sigma F$ and
$\sigma Z,\sigma H,\sigma G$. The latter three have the
linear combination $\sigma Z+X\sigma H+X^2\sigma G=F$.
This contradicts (1).

No family of translated ternary rows with such an identity
has been obtained for a hypothetical second component.
The theorem proves that finding even **one** identity would
suffice for the complement of the component containing 1:
if that complement were nonempty its indicator would satisfy
all of §6. Finite-defect labels share the obstruction, so the
remaining problem must use some further feature of the exact
invariance.

## Checked implications

[FirstVisit.lean](FirstVisit.lean) in Lean 4.36.0 with Std
proves the signed support characterization in §5 from the
normalized support recurrences. It also checks the reverse
step budget and contradiction in §4 given the support rules
and existence of inverse paths. It does not prove their analytic
existence, the formal descent, or (1) in Lean.
