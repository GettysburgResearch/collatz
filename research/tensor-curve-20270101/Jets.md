# Exact differential independence from one Euler product per state

**Explore · PROPOSED, conditional on Paper XXIX.** This applies the
last paper of the arithmetic tensor curve series to the problem
of distinguishing entire escaping components. In contrast with
the one-pole test in [MovingPoles](MovingPoles.md), every added
variable here stays in a fixed disk of absolute convergence, and
the dependence on the integer in each local summand can be made
periodic modulo just one prime.

## 1. The function and the hypotheses

Take $T(2u)=u,\ T(2u+1)=3u+2$. Encode every positive integer $x$
by the elliptic curve $E_{3x+1}$ from [Curves §1](Curves.md).
The change $x\mapsto 3x+1$ gives a unit at three without identifying
any two states. Omit Euler factors at primes where that displayed
model has bad reduction and write the resulting finite-place
product as $L_x^*$. Put
$$
          J_x(s)=\frac{(L_x^*)'}{L_x^*}(2+s),\qquad
          W_x(t,s)=\sum_{n\ge0} t^n J_{T^n(x)}(s).
$$
The arrow of time is in $t$, not in the argument of the Euler
product. On $|s|\le1/4$ we have
$$
 J_x(s)=-\sum_{p\ {\rm retained}}\sum_{a\ge1}
       (\alpha_{x,p}^a+\beta_{x,p}^a)
             (\log p)p^{-a(2+s)},                                \tag{1}
$$
where the good Euler roots have modulus $\sqrt p$.
The double sum converges absolutely and uniformly in every $x$
by comparison with $\sum_{p,a}2(\log p)p^{-5a/4}$.
For a given $p$ assign zero when discarded. Then its summand
depends only on $x\bmod p$, including the discard rule.
In particular the $J_x$ are uniform limits of periodic functions
of $x$. The series $W_x$ is holomorphic for $|t|<1, |s|<1/4$.

Assume [XXIX, Theorem 9.2][systems] with its geometric
identifications and [Theorem 131.1 and Corollary 131.2][jets],
including the period field $M$ described there. The specific
consequence we need is
$$
        \{ [s^i]J_x(s):x\ge1,\ i\ge0\}
                  \quad\text{algebraically independent over }M. \tag{2}
$$
To check the labels, take
$U_x=H^1(E_{3x+1})(2)$ with geometric Frobenius.
These are pure simple systems, pairwise distinct even after
extending coefficients. Indeed the individual Galois images
contain the special linear group in their Zariski closure,
and for pairs the product contains both groups independently
as in Curves §2 by geometric nonisogeny. Realization therefore
rules out a proper subobject or a nonzero map between two of
them. Each has weight $-3$, whereas $U_x^\vee(1)$ has weight
one. Thus no two labels in the list are related by the
involution, and none is fixed. Degree $i+1$ of the logarithm
at zero for this twist, multiplied by $i+1$, gives the indicated
coefficient before finite deletions. This is the free list
allowed by Corollary 131.2. Deleting finitely many local factors
at each $x$ adds only algebraic combinations of powers of
$\log p$ by the algebraic Euler roots. The latter logs are
Kummer periods in $M$, as in [XXIX §9][systems]. This proves
(2) subject to the stated inputs. Neither the zero location nor
an assertion of randomness of parities is used at this step.

## 2. A classification of the algebraic differential relations

Let $\mathcal A$ consist of formal complex series in $t,s$ whose
coefficients through total degree $r$ generate a field of
transcendence degree $o(r^2)$ over $M$ as $r\to\infty$. It is
a ring, closed under both derivations by the finite shift of the
degree bound. Its fraction field contains the separated series
field of MovingPoles, arbitrary series with all coefficients in
$M$, and every constant in $\mathbb C$.

**J1.** For any finite list of positive starts escaping in pairwise
disjoint trajectories, all partial derivatives of their $W_x$,
including order zero, are algebraically independent over
$\operatorname{Frac}(\mathcal A)$. In general retain one launch
per escaping component. Every other $W_x$ of the original list
is a linear combination of the retained series and $1$ over
that field.

Indeed a repeated trajectory gives a finite sum of univariate
$J_y(s)$ times rational functions of $t$. Meeting trajectories
satisfy
$$
         W_x(t,s)=\sum_{j<a} t^j J_{T^j(x)}(s)
                         +t^a W_{T^a(x)}(t,s)
$$
with a common last series once the two hitting times are used.
For disjoint escaping trajectories the full coefficient arrays
are jointly algebraically independent over $M$ by (2). We give
the argument that this suffices even with the stated large
coefficient field.

### A formal observation

Suppose $l$ series with jointly independent arrays obey a
polynomial partial differential relation with coefficients
in $\mathcal A$, after clearing denominators. Choose a relation
of minimal total degree in its finitely many derivative variables.
Pick a participating series $Y$. For each derivative of $Y$
used in the polynomial, denote by $B_{ij}$ its evaluated formal
partial derivative with respect to the variable for
$\partial_t^i\partial_s^j Y$. These series are nonzero by
minimality. Let
$$
           D=\min_{i,j}(\operatorname{ord} B_{ij}-i-j),
$$
where order means least total degree. Let $B^*_{ij}$ be the
homogeneous part of degree $D+i+j$, taking zero if absent.

For large $r$ write $Y_r$ for the degree-$r$ part of $Y$.
The equation in degree $r+D$ has linear part in the as yet
unknown $Y_r$ equal to
$$
             L Y_r=\sum_{i,j} B^*_{ij}
                                  \partial_t^i\partial_s^j Y_r . \tag{3}
$$
All other terms are determined by lower degrees of $Y$, by the
other series, and by the coefficient series. Indeed Taylor
expand in the tails beginning at $r$ of the derivatives of $Y$
(obtained by differentiating the tail of $Y$). Two such tails
give degree at least $2(r-\max(i+j))>r+D$. This also justifies
using the true $B_{ij}$ for the linear term. Higher degrees than
$r$ in $Y$ cannot contribute by the definition of $D$.

The rank in (3) is at least $r+1-O(1)$. Take the largest shift
$v$ in the $t$-degree from a nonzero monomial of (3), so a
monomial $t^a s^{D+i+j-a}$ in $B^*_{ij}$ contributes shift
$a-i$. On $t^b s^{r-b}$ the coefficient of the top shift is
$$
       \sum_{i,j} [t^{v+i}s^{D+j-v}]B^*_{ij}\,
                            b^{\underline i}(r-b)^{\underline j}.
$$
This is a nonzero polynomial in $(b,r)$ by independence of the
falling-factorial products in the two variables $b,r-b$.
For all sufficiently large $r$ only boundedly many integer $b$
are roots. The other columns have distinct nonzero top terms.
This proves the rank estimate.

Up to degree $R$ we can thus recover the array of $Y$ by linear
algebra using $O(R)$ freely specified entries of it, the other
$l-1$ arrays up to degree $R+O(1)$, and the finitely many
coefficient series up to that same degree. The total transcendence
degree is at most
$$
           (l-1)R^2/2+o(R^2).
$$
Joint independence gives $l R^2/2+O(R)$, a contradiction.
This proves J1.

## 3. Why local truncation cannot complete this route

For any fixed finite set of primes the truncated $J_x$ depend
on finitely many residue classes; even more directly, they have
all Taylor coefficients in $M$. Thus **every** such truncated
$W_x$ is in $\mathcal A$, even on an escaping trajectory.
The limits in (1) are uniform on smaller closed bidisks for
$W_x$ and every fixed derivative by the Cauchy estimates.
Passing from those truncated relations to an algebraic relation
for the limit would require an independent uniform restriction.
The independence calculation shows the cost of this passage.
It does not provide that restriction or settle escape.

[systems]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIX/paper.tex#L3072-L3128
[jets]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIX/paper.tex#L61888-L61937
