# All mixed dilation families of a transcendental binary label

**Proposed written theorem.** Let $k=\overline{\mathbb F}_2$,
$K=k(X)$, and $T(2n)=n$, $T(2n+1)=3n+2$. Suppose a binary
sequence on the positive integers satisfies $f(n)=f(Tn)$ outside
a finite set. Set $F(X)=\sum_{n\ge1}f(n)X^n$. If F is
transcendental over K, then
$$
 \boxed{\quad\big\{ F(X^{2^j 3^i}):\ i,j\ge0\big\}
                 \text{ is linearly independent over K
                 modulo algebraic series.}\quad}                 \tag{1}
$$
In other words no nonzero finite sum with rational-function
coefficients in these distinct dilations is algebraic. The proof
does not use a density statement, a classification of signed
cycles or an inverse-path bias estimate. In particular this gives
a separate route to the two-dilation conclusion of
[LABELS](LABELS.md). For the application to actual component
labels, the transcendence input in [LABELS §6](LABELS.md#6-applications-to-actual-components)
follows already from [the automatic case](AUTOMATIC.md) using Cobham’s theorem.

The following proof is written mathematics. Its auxiliary notes are
[the rotation lattice](ROTATION_LATTICE.md),
[matrix descent](MATRIX_DESCENT.md),
[degree growth](DEGREE_SLOPES.md), and
[the vector rotation test](VECTOR_ROTATIONS.md).
The last note uses the independence of the first powers of a
[Cartier series](ROTATIONS.md#3-independence-of-the-first-r-squares).
The proposed theorem is a restriction on possible labels. It
does not show that all components agree.

## 1. Consequences of a finite relation

Use the quotient and skew fraction conventions of
[LABELS §1](LABELS.md#1-operator-conventions). The operator $\tau$
is squaring, $\sigma$ substitutes $X^3$, and $\rho_\zeta$ substitutes
$\zeta X$ for each root of unity of 3-power order. They all act on
the Laurent quotient modulo algebraic series. The rule on labels
gives
$$
       \tau P_2 F=X(1+\tau)\sigma F,\qquad
       P_2=\sum_{\zeta^3=1}\zeta^{-2}\rho_\zeta                      \tag{2}
$$
in the quotient. Indeed $F+F^2$ is the odd part of F up to a
polynomial, and $f(2n+1)=f(3n+2)$ for large n. Since F is binary,
a failure of (1) gives a finite dependence between
$F_i=\sigma^i F$ over the skew fractions $\mathcal F=K(\tau)$.
These are left fractions, realized in
$\mathcal D=K_*((\tau))$ with $K_*=\bigcup_D k(X^{1/2^D})$,
where $\tau b=b^2\tau$. The least $\tau$-index is denoted by o.

Apply [the rotation lattice](ROTATION_LATTICE.md). We have an
$\mathcal F$-space M of finite dimension d, spanned by the
$F_i$ and equally by all rotations of F. In particular some
nontrivial relation
$$
                       \sum_i A_i F_i=0,\qquad A_i\in\mathcal F     \tag{3}
$$
holds. Fix one such relation, omitting zero coefficients.
There is a nonzero complete lattice with a basis G of rotations
starting at F over $\mathcal O=K[[\tau]]$, with
$$
       \rho_\zeta G=V_\zeta G,\qquad \sigma G=U G,\qquad
       V_\zeta\in\mathrm{GL}_s(\mathcal O),\quad o(U)\ge1.           \tag{4}
$$
Here G is a column, and coordinates of vectors are rows multiplying
G on the left. Dilation has spanning image over $\mathcal D$.
After extending to $\mathcal D$, the lattice receives a semilinear
operator-compatible $\mathcal F$-linear map from M with spanning
image. This map need not be injective.

In what follows use either this lattice or any quotient rotation
lattice constructed in [degree growth §4](DEGREE_SLOPES.md#4-returning-to-an-integral-lattice).
Each has (4) and the same compatibility. Let $\lambda=p/h\ge1$
be its smallest slope from
[§4 of the lattice construction](ROTATION_LATTICE.md#4-the-smallest-slope)
with p and h positive integers. We recall three conclusions.

1. With $U^{(n)}=(\sigma^{n-1}U)\cdots(\sigma U)U$ one has
   $o(U^{(n)})\ge n\lambda-O(1)$.
2. There is a nonzero quotient over $\mathcal D$ on which F has
   finite order for an order function $\nu$, satisfying the minimum
   inequality and
   $$
         \nu(c v)=o(c)+\nu(v),\qquad
         \nu(\sigma v)=\nu(v)+\lambda .
   $$
   Thus $\min_i(o(A_i)+i\lambda)$ in (3) is attained at least
   twice. If it were unique, the term there would have strictly
   smaller order than the sum of all the others. Consequently
   **only finitely many slopes are possible**, all among pairwise
   intersections of fixed distinct affine functions.
3. In an adapted basis e of the quotient, the rotation matrices
   $\widetilde V_\zeta$ and dilation matrix $\widetilde U$ are
   integral over $K_*[[\tau]]$ with invertible leading rotations
   and $o(\widetilde U)\ge1$. The matrix
   $\widetilde U^{(h)}$ starts at order p with invertible leading
   coefficient. At every fixed order the coefficients of the
   $\widetilde V_\zeta$ have a common bound on powers of two in
   the exponent denominators.

## 2. The rational coefficient model

The semilinear actions obey
$$
 V_{\eta\zeta}=(\rho_\eta V_\zeta)V_\eta,\qquad
 (\sigma V_{\zeta^3})U=(\rho_\zeta U)V_\zeta.
$$
The same equations hold in the adapted basis. Iterating the
second equation h times gives (1) of
[matrix descent](MATRIX_DESCENT.md) with
$A=\widetilde U^{(h)}$. Obtain its change matrix H with coefficients
rational in fractional powers $X^{1/(m2^D)}$, for a fixed m prime
to six and D allowed to depend on the order. Then
$$
 \widetilde V_\zeta H=\rho_\zeta H,\qquad
 \widetilde U H=(\sigma H)C,\qquad C\in\mathrm{Mat}_r(k[[\tau]]) .
$$
The leading order of $C^h$ is p with invertible coefficient there,
by the invertible integral change and the fact that $\sigma$ fixes C.

Take the row coordinates of the image of $v\in M$ in e and multiply
by H on the right. This gives rows $R_v$ over the skew Laurent
series with the indicated rational coefficients. In particular
$$
 R_{\rho_\zeta v}=\rho_\zeta R_v,\qquad R_{\sigma v}=(\sigma R_v)C .
                                                                    \tag{5}
$$
The assignment is $\mathcal F$-linear, so all original skew
relations are preserved. Write $\mathcal R$ for the matrix whose
rows are the images of the original G in (4), and $R=R_F$ for
its first row. Since F has nonzero image, R is nonzero. All rows
have the same order, being rotations of R. Right multiplication
of all rows by a common power of $\tau$ changes C by conjugation
over the constant skew Laurent field. We can therefore arrange
$o(R)=0$ without changing the order or leading invertibility of
$C^h$. We have
$$
                    U\mathcal R=(\sigma\mathcal R)C.                \tag{6}
$$

We now remove **all** powers of two from the exponent denominators
of $\mathcal R$. Iterate (6) to obtain
$$
              U^{(nh)}\mathcal R=(\sigma^{nh}\mathcal R)C^{nh}.
                                                                    \tag{7}
$$
Fix $j\ge0$ and suppose all lower coefficients of $\mathcal R$
are rational in $X^{1/m}$. At order $np+j$ on the left of (7)
only coefficients of $\mathcal R$ of indices at most $j+C_0$ can
appear, because $o(U^{(nh)})\ge np-C_0$ with $C_0$ fixed.
Each is raised to a power of two of exponent at least $np-C_0$,
and the entries of $U^{(nh)}$ have coefficients in K. Taking n
sufficiently large therefore puts the entire left coefficient in
$k(X^{1/m})$. On the right, apart from lower indices already in
this field, the coefficient is
$$
             \sigma^{nh}([\tau^j]\mathcal R)\,
                    \big([\tau^{np}]C^{nh}\big)^{[2^j]} ,
$$
where the second factor is an invertible constant matrix, with
entrywise power indicated. Since $3^{nh}$ is odd, substitution by
$X^{3^{nh}}$ cannot remove a power of two from a reduced exponent
denominator. More explicitly, split the original rational function
on the basis $X^{b/(m2^D)}$, $0\le b<2^D$, over $k(X^{1/m})$.
After substitution the residues $3^{nh} b\bmod 2^D$ remain distinct.
This proves the induction from $j=0$ onwards.

## 3. A signed coefficient system with finite support at each order

Use $D=X\,d/dX$ on coefficients in $k(X^{1/m})$.
On this odd-denominator lattice it is parity projection.
For integral skew series
$$
                      D(AB)=(DA)B+A_0 DB
$$
where $A_0$ is the coefficient of $\tau^0$. We claim
$D U=(1+\tau)U$. Each row of $(1+\tau)U$ is, by
[the rotated form of (2)](ROTATION_LATTICE.md#1-finite-dimension-before-completion),
$(\alpha X)^{-1}\tau$ times a row of integral coordinates of
a combination of rotations. Thus D fixes it. Also
$D((1+\tau)U)=DU$, proving the claim. This verification works
for all the quotient lattices without having to descend a
derivation through a quotient.

Differentiate (6). Since $U_0=0$ and C is constant in X, we obtain
$$
             (\sigma D\mathcal R) C
                   =(1+\tau)(\sigma\mathcal R) C .
$$
Cancel C, invertible over the skew Laurent series, and use
injectivity of $\sigma$. Thus $D R=(1+\tau)R$.
Applying the row assignment to (2) gives the second identity
$$
                  \tau P_2 R=X(1+\tau)(\sigma R) C .                \tag{8}
$$
Projection $P_2$ now uses residues in $m^{-1}\mathbb Z$ modulo
three, which is valid by coprimality.

Expand the entries of R at zero and let
$g_j(x)=[X^x\tau^j]R$ for $x\in m^{-1}\mathbb Z$. Put
$g(x)=\sum_{j\ge0}g_j(x)\tau^j$. Comparing coefficients gives
$$
                  g(2x)=\tau g(x),\qquad
                  \tau g(3x+2)=g(2x+1) C .                        \tag{9}
$$
For the latter use $(1+\tau)\sigma R=\sigma D R$ in (8) and
$2(3x+2)=1+3(2x+1)$. Left multiplication by $\tau$ includes
squaring of coefficients. Right multiplication by C shifts only
the operator index and combines entries at the same spatial
exponent.

For nonzero $g(x)$ write
$$
       w(x)=\min_{0\le a<h}\big(o(g(x)C^a)-a\lambda\big).
$$
We have $-p\le o(g(x))-p\le w(x)\le o(g(x))$ and
$$
             w(T^t x)=w(x)+\lambda Q_t(x)-t,                       \tag{10}
$$
where $Q_t$ counts odd steps and T uses numerator parity on this
lattice. Indeed multiplication by $C^h$ raises order exactly by p.
Thus the order function on rows used here is shifted by $\lambda$
under right multiplication by C and by one under left multiplication
by $\tau$. Equations (9) preserve nonzero support along forward and
legal reverse steps.

For every j the support of $g_j$ is **finite**. Otherwise some
entry of this rational coefficient of R has an infinite eventually
periodic positive tail in $X^{1/m}$, by working over a common finite
field of constants. The support then contains an entire progression
$(a+b n)/m$, $n\ge0$, with $b>0$. Let $t_0=v_2(b)$. The first
$t_0$ choices on this progression agree. Their image is an affine
progression with step $3^{Q_{t_0}} b/(2^{t_0}m)$, a 2-adic unit.
We may therefore choose n giving arbitrarily many consecutive
even departures after these $t_0$ steps. This contradicts (10)
because $w(x)\le j$ on the progression and w is bounded below.
This proves the assertion for every finite $\lambda$.

## 4. Excluding all slopes

No rational slope equals $\gamma=\log_2 3$. For $\lambda>\gamma$,
[degree growth](DEGREE_SLOPES.md) gives a new quotient rotation
lattice with strictly larger slope. Its construction uses (5),
(9) and finite support, all just proved. The same steps would
continue, contrary to the finite list from (3).

For $\lambda<\gamma$, if the support bound $|x|\le M_0 2^j$
fails for every constant $M_0$, the same degree argument gives a
strictly smaller slope. Thus either the finite list is again
contradicted or we arrive at a slope below $\gamma$ with that
support bound. Apply [the vector rotation test](VECTOR_ROTATIONS.md)
using (9). It gives independence of all $R_{\rho_\zeta F}$
over $k(X^{1/m})[\tau]$. Yet any $d+1$ rotations have a nonzero
relation over $K[\tau]$ in M by finite dimension and clearing
denominators. That relation survives under our row assignment.
This contradiction completes the proof of (1).

The coefficient model is obtained solely by changing coordinates
and taking products of formal operators. The argument does not
evaluate an infinite skew series on the original F.
