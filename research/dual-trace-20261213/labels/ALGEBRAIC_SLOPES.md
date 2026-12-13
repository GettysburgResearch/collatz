# A rational slope and a formal deformation from finite transcendence degree

**Proposed written reduction.** Suppose a binary sequence f satisfies
$f(Tn)=f(n)$ outside a finite set, where $T(2n)=n$ and
$T(2n+1)=3n+2$. Write $k=\overline{\mathbb F}_2$,
$K=k(X)$, $L=k((X))$ and A for the relative algebraic closure
of K in L. Write $\sigma X=X^3$, $\rho_\zeta X=\zeta X$ for roots
of unity of 3-power order, $D=X\,d/dX$, and
$P_2=\sum_{\omega^3=1}\omega^{-2}\rho_\omega$. Put
$$
 F=\sum_{n\ge1} f(n)X^n,\qquad F_i=\sigma^i F.
$$
Assume F is transcendental over K but the family $(F_i)_{i\ge0}$
is algebraically dependent. Let d be least with
$F_0,\ldots,F_d$ dependent. Then we construct a reduced rational
slope $\lambda=p/h$ with
$$
                          1<\lambda<2,\qquad h\le d.               \tag{1}
$$
The main output is the compatible family of nonzero deformations
in §5. In particular the reduction recovers the exclusion of
$d=1$ proved in [the scalar result](ALGEBRAIC.md). It does not,
by itself, rule out the open interval in (1).

## 1. A finite set of parameters in a possibly inseparable tower

Consider
$$
    M=A(\rho_\zeta F_i:\ \zeta\text{ of 3-power order},\ i\ge0).
$$
The field A is algebraic over $\sigma A$ since it is algebraic over
$k(X^3)$. Thus any d consecutive dilations are algebraically
independent over A. An irreducible relation between
$F_0,\ldots,F_d$ uses both end variables and gives algebraicity
in both directions, also after dilation or rotation. Because a
fixed rotation fixes the sufficiently late dilations, M has
transcendence degree d over A, and is algebraic over any d
consecutive dilations together with A.

The field M is stable under all the substitutions and D. In fact
A is stable under D and $A=A^2+XA^2$ by
[LABELS §1](LABELS.md#1-operator-conventions). The two label
identities are
$$
              DF=F+F^2+E,\qquad
       (P_2F)^2=X(F_1+F_1^2)+E'                                  \tag{2}
$$
with errors $E,E'\in K$. They follow by separating the even and
odd coefficients. D commutes with both substitutions.

For any intermediate field $A\subset J\subset M$ put
$$
      J[j]=A J^{2^j}
             =\bigoplus_{r=0}^{2^j-1} X^r J^{2^j}.
$$
The direct sum follows by the binary splitting of A and distinct
residues of Laurent exponents, and is a field since each nonzero
element has its $2^j$-th power in $J^{2^j}$. Call
$G_1,\ldots,G_s$ a relative p-basis of J here if the products
$\prod G_i^{e_i}$, $e_i\in\{0,1\}$, are a basis over $J[1]$.
In this term p denotes the characteristic, which is two.
Such lists exist with $s\le d$. Indeed enlarge a list while the
products remain independent. Any element outside the generated
field can be adjoined, since its square is in $J[1]$. Also an
independent list of products forces algebraic independence of
the listed elements over A. Otherwise split a polynomial relation
of smallest total degree by the parity of each monomial exponent,
then split coefficients on $1,X$ over $A^2$. Independence gives
a nonzero relation of lower degree by taking square roots.

We will need at least one parameter. In fact
$$
                              F\notin M[1].                        \tag{3}
$$
Otherwise a finite witness would already give $F\in B_N[1]$ for
some $N\ge d$, with
$$
   B_N=A(\rho_\zeta F_i: 0\le i\le N,\ \zeta^{3^N}=1).
$$
This field is stable under the displayed finite rotation group,
so all its generators for $i=0$ would lie in $B_N[1]$.
Every generator with $i\ge1$ is in $B_N[1]$ in any case.
Indeed apply $\rho_\zeta\sigma^{i-1}$ to the second equation
of (2). Each term $\sigma^{i-1}\rho_\omega F$ on the left is
a rotation of $F_{i-1}$ by a root of order dividing $3^i$,
so all the needed squares belong to $B_N^2$. On the right
we can subtract the square of the generator itself. This would
give $B_N=B_N[1]$, impossible in positive finite transcendence
degree for this finitely generated field. To verify the last
point, a rational function field in d independent variables over
A has degree $2^{d+1}$ over its squares, using X and the d
variables. A finite extension preserves this degree by comparing
the field and its square by the tower law. Thus $[B_N:B_N[1]]=2^d$.
This also explains why the argument uses a finite rectangle of
rotations and dilations.

## 2. The formal expansion and its order

For a relative p-basis G of J there is a unique homomorphism
$$
       \Theta:J\to J[[T_1,\ldots,T_s]],\qquad
       \Theta|_A=\mathrm{id},\quad \Theta G_i=G_i+T_i ,
$$
reducing to the identity at zero. No separability over $A(G)$
is required. Indeed X and G together are a basis in the same
product sense over squares. Iterating the expansion gives
unique expressions
$$
       y=\sum_{0\le r,e_i<2^j} X^r G^e\, y_{r,e}^{2^j}
                          \qquad(y_{r,e}\in J).
$$
Modulo terms of total degree at least $2^j$ replace G by $G+T$
and keep all the $2^j$-th powers unchanged. This is multiplicative
because the powers of $G+T$ at $2^j$ are unchanged in that
quotient. The formulas are compatible as j increases and fix A.
The same calculation shows uniqueness even for maps into a formal
series ring over an extension field, given their reduction at zero,
their restriction to A, and the specified images of G.

Put $w_J(y)=\sup\{j\ge0:y\in J[j]\}$, allowing infinity.
For finite $w_J(y)=j$ the order of $\Theta y-y$ in the parameters
is exactly $2^j$, and the leading term is linear in $T_i^{2^j}$.
For $j=0$ this is the derivative of the multilinear basis
expression, nonzero for $y\notin J[1]$ by independence of the
products. For general j write $y=\sum_r X^r y_r^{2^j}$.
At least one $y_r$ has order zero in the sense of $w_J$.
The leading contributions cannot cancel by the distinct residues
of r. If $w_J(y)=\infty$ its expansion is constant.
More generally for $y\in J[j]$ its expansion involves only
$T_1^{2^j},\ldots,T_s^{2^j}$.

## 3. A slope from the first polynomial relation

Set $a_n=w_M(F_n)$, with $a_0=0$ by (3).
Then $a_{n+1}\ge a_n+1$. In fact apply $\sigma^n$ to (2),
expressing $\sigma^n P_2 F$ as a combination of rotations of
$F_n$. If $F_n\in M[j]$, then $F_{n+1}+F_{n+1}^2$ is in
$M[j+1]$, so $F_{n+1}$ is too, by successively adding squares
until the remaining power lies there automatically. Thus also
$\sigma^n M\subset M[a_n]$ when $a_n$ is finite, by the generators
and the commutation of rotations with substitution up to taking
roots. This gives superadditivity $a_{n+i}\ge a_n+a_i$.

Choose a primitive irreducible polynomial relation
$Q(F_0,\ldots,F_d)=0$ over A. For every variable actually used,
let $2^{b_i}$ be the greatest power of two dividing all exponents
of that variable in Q. Ignore unused indices throughout. The
polynomial in the variables $Z_i^{2^{b_i}}$ has nonzero partial
derivative in each of these new variables, and this partial
derivative does not vanish on the tuple. Indeed after substitution
of the powers it is a nonzero polynomial of smaller degree in
the i-th variable. The ideal of relations is generated by Q, by
independence of the first d variables and clearing denominators
in the minimal polynomial over their function field.

For each $n\ge0$ we have
$$
           \min_i\{b_i+a_{n+i}\}\quad\text{attained at least twice}
                                                                    \tag{4}
$$
whenever finite. Apply $\Theta$ for J=M to the relation shifted
by $\sigma^n$ and subtract its value at zero. The pure linear
term in each new power has the nonzero coefficient just discussed,
shifted by $\sigma^n$. A unique minimum would give a nonzero
leading homogeneous part by §2. In particular $a_n$ is always
finite. Otherwise take n just before the first infinite value
and the minimum would occur only at zero. Also
$a_{n+1}\le a_n+b_0$ by (4).

By superadditivity and this upper bound
$\lambda=\lim_n a_n/n=\sup_{n\ge1}a_n/n$ exists, with $\lambda\ge1$.
Moreover
$$
                    n\lambda-C\le a_n\le n\lambda                 \tag{5}
$$
for a fixed nonnegative integer C. To prove the lower estimate,
take real $\theta<\lambda$ tending to $\lambda$ such that
$b_i+i\theta$ has a unique minimum, at index k say.
The global minimum of $a_j-j\theta$ exists since this sequence
tends to infinity. If attained at $j\ge d$, put $n=j-k$.
Then
$$
       b_i+a_{n+i}=n\theta+(b_i+i\theta)
                           +(a_{n+i}-(n+i)\theta)
$$
has a unique minimum at k, contradicting (4). The minimum is thus
controlled by the first d terms uniformly as $\theta$ increases
to $\lambda$. This proves (5).

Finally $\min_i(b_i+i\lambda)$ is attained twice as well.
If k were the unique minimizer, take $n\to\infty$ along a
subsequence with $a_{n+k}-(n+k)\lambda$ tending to the finite
liminf of all these differences. Every other difference at
$n+i$ is bounded below by that liminf minus a quantity tending
to zero, again contradicting (4). Write $\lambda=p/h$ in
lowest terms. This tie gives $h\le d$.

## 4. Changing the field to realize the slope

Use the intermediate field
$$
       J=\{y\in M:\ \sigma^n y\in M[\lfloor n\lambda\rfloor]
                       \text{ for every }n\ge0\}.
$$
It contains $M[C]$ by (5) and $\sigma^n M\subset M[a_n]$.
In particular $M/J$ is finite by the iterated basis expansion
in §2. Hence J has a nonempty relative p-basis by (3) and the
finite extension degree argument of §1. The field J is stable
under $\sigma$, D and rotations, using the defining condition
and stability of all $M[j]$ under D and rotations.

Put $\delta=\sigma^h$, $\ell=3^h$, $P=2^p$. Then
$$
                               \delta J\subset J[p].               \tag{6}
$$
Indeed for $y\in J$ write $\delta y=\sum_{r<P}X^r y_r^P$
with $y_r\in M$. Apply $\sigma^n$. This sum belongs to
$M[p+\lfloor n\lambda\rfloor]$. Since $3^n r$ are distinct
modulo P, uniqueness of the expansion on the powers $X^r$ over
$M^P$ gives $\sigma^n y_r\in M[\lfloor n\lambda\rfloor]$ for
each r, after removing the monomial coming from the quotient of
$3^n r$ by P. Thus $y_r\in J$, as required.

Choose a relative p-basis G of J and take its expansion $\Theta$.
Use
$$
        V_\zeta=\Theta(\rho_\zeta G)-\rho_\zeta G,\qquad
        U=\Theta(\delta G)-\delta G .
$$
For $\phi=\rho_\zeta,\delta$ and $W=\Theta(\phi G)-\phi G$,
uniqueness in §2 gives
$$
                    \Theta(\phi y)=(\phi\Theta y)\circ W .         \tag{7}
$$
Indeed these maps coincide at zero, on A, and on the chosen basis.
Consequently (1) of [the arc lemma](FROBENIUS_ARC.md) holds,
with invertible linear parts for the rotations by taking inverses
in the group. By (6) U is a series in $T^{[P]}$.

Its leading products $u_n$ in that lemma never vanish. Otherwise
for some n the expansion of every $\delta^n G_i$ would have zero
part of degree $P^n$ and be constant through that degree.
The same would hold for $\delta^n y$ for all $y\in J$, by (7).
By §2 this gives $\delta^n J\subset J[np+1]$. Iterating k times
and applying to $F^{2^C}\in J$ would yield
$a_{hnk}\ge k(np+1)-C$, contradicting (5). Here
$w_M(y^{2^C})=w_M(y)+C$ follows directly from the expansions.
Thus the arc lemma gives an $H(t)$ with nonzero first coefficient,
over $L_m=k((X^{1/m}))$ for some m prime to six.

## 5. The resulting family of series

Put $\Phi y=(\Theta y)\circ H$ for $y\in J$. This is a
homomorphism into $L_m[[t]]$ reducing to the given inclusion at
zero. It is nonconstant on at least one basis element, and
$$
       \Phi(\rho_\zeta y)=\rho_\zeta\Phi y,\qquad
       \Phi(\sigma^h y)=(\sigma^h\Phi y)(t^P).                      \tag{8}
$$
Take $N=C+1$. For $i\ge N$ we have $F_i\in M[C+1]\subset J[1]$.
Define
$$
              \Phi F_i=F_i+\sigma^i R_i,\qquad
                         R_i\in t L_m[[t]] .
$$
Indeed the displacement is fixed by rotations of order dividing
$3^i$, so each coefficient belongs to $\sigma^i L_m$. The
$R_i$ obey
$$
 \begin{aligned}
     R_{i+h}(t)&=R_i(t^P),\\
     D R_i&=R_i+R_i^2,\\
     (P_2R_i)^2&=X\,\sigma(R_{i+1}+R_{i+1}^2).                      \tag{9}
 \end{aligned}
$$
For the first equation use (8). For the second, D commutes with
$\Phi$ on $J[1]$ since $\Phi$ fixes A and D kills squares.
Apply this to $DF_i$ using (2) and cancel the original identity.
For the third, apply $\Phi$ after $\sigma^i$ to the second
equation of (2), expressing all rotated terms by lifted roots as
in §1. Cancel the original equation and undo $\sigma^i$.
Every $R_i$ is nonzero. If one vanished, the third identity
would make every subsequent one vanish by the zero constant in t.
Then $\Phi$ would fix d consecutive dilations, so would be
constant in t on J by algebraicity over those and A. Indeed a
series algebraic over the constant coefficient field in a formal
series ring must be constant.

Two forms of algebraic dependence are retained.

* Any $d+1$ rotations of $R_i$ satisfy some nonzero polynomial
  relation over $L_m$. Choose $d+1$ lifts of the desired rotations
  through $\sigma^i$ and apply $\Phi$ to a relation over A between
  the corresponding rotations of $F_i$. Translation by the original
  values keeps a nonzero polynomial. To remove $\sigma^i$, split
  coefficients over $\sigma^i L_m$ and use a nonzero component.
* The same holds for $R_i(t),\,(\sigma^h R_i)(t^P),\ldots,
  (\sigma^{dh}R_i)(t^{P^d})$ by using
  $F_i,F_{i+h},\ldots,F_{i+dh}$. For an irreducible relation on a
  shortest initial segment, the first nonzero partials in the
  separate powers $2^{b_j}$ as in §3 remain nonzero at the translated
  origin, before splitting coefficients. Equivalently one can work
  with the entire relation over the finite extension
  $L_m/\sigma^i L_m$.

For each odd positive b let
$g_{i,j}(x)=[X^x t^{b2^j}]R_i$ on $m^{-1}\mathbb Z$, with negative
indices j read as zero. Equations (9) give
$$
 \begin{aligned}
 g_{i,j}(2x)&=g_{i,j-1}(x)^2,\\
 g_{i+1,j+1}(2x+1)&=g_{i,j}(3x+2)^2,\\
 g_{i+h,j}(x)&=g_{i,j-p}(x).                                       \tag{10}
 \end{aligned}
$$
The quantity $j-\lambda(i-N)$ is bounded below by $-p$ on the
support, by reducing i to the first h phases.
It changes by $-1$ on a forward even step and $\lambda-1$ on
a forward odd step. For the latter decrease i by one as well
as j by one, first replacing $(i,j)$ by $(i+h,j+p)$ if needed.
In reverse, both legal steps preserve nonzero support and change
the quantity by the opposite increments.

## 6. The two extremes

If $\lambda\ge2$, start from any nonzero entry. Its address is
nonzero by the doubling rule. After finitely many forward halvings
and one odd step its address is a ternary unit. The
[inverse excess theorem](INVERSE_EXCESS.md) now gives a path
contradicting the lower bound in §5.

If $\lambda=1$, then $p=h=1$. At a fixed i the rules (10) are
exactly the scalar height-one rules. At each nonzero coefficient a
forward path lowers the index at every even step and leaves it
unchanged at odd steps. Thus it must reach $-1$, since
$T(x)+1=3(x+1)/2$ on an all-odd tail and the exponent denominator
m is odd. In inverse from $-1$ every legal predecessor remains
an integer, because m is prime to three. The same argument as
[ALGEBRAIC §4](ALGEBRAIC.md#4-two-possible-heights) gives
$$
         R_i(t)=R_*(\psi(t)),\qquad
         R_*(t)=\sum_{j\ge0}p_j(X^{-1})t^{2^j},\qquad
         0\ne\psi\in t\mathbb F_2[[t]],
$$
where the $p_j$ are the negative first-visit polynomials there.
A nonzero linear coefficient of $\psi$ is unnecessary.
Composition with any nonzero such series is injective.

Use the first algebraic dependence from §5 for $d+1$ distinct
rotations, and remove the common composition by $\psi$. Since
$R_*$ and its rotations have coefficients in K the relation
descends to K by linear splitting of its finitely many coefficients.
The additive-series argument in
[ALGEBRAIC §5](ALGEBRAIC.md#5-returning-to-algebraicity) works
unchanged for any finite list. For a polynomial relation of least
total degree the difference under addition of two independent
tuples has lower degree in each tuple separately and must vanish
identically. The relation is therefore a sum of single-variable
powers of two. This contradicts
[rotation independence](ROTATIONS.md), proving (1).
