# The maximal slope from separable closures

**Proposed written theorem.** Assume the setting of
[algebraic slopes](ALGEBRAIC_SLOPES.md). Suppose the ternary dilations of a transcendental series F
of a binary label, with finite errors allowed, have a first dependent
initial segment $F_0,\ldots,F_d$. There
is then a second rational slope
$$
           \beta=p/h>\log_2 3,\qquad (p,h)=1,\qquad 1\le h\le d.
$$
It comes from the least binary power making F separable over the
later dilations and their rotations. This gives the **reverse**
inclusion of fields in (5), the invertible-up-to-powers pair of
formal maps in (6), and nonvanishing of every product in (7).
We use the strict lower bound on the slope from
[CROSSING](CROSSING.md). The construction of the inverse arc from
these data is separate.

## 1. Dilation on subfields of the Laurent field

Keep $k=\overline{\mathbb F}_2$, $L=k((X))$, A the relative
algebraic closure of $k(X)$ in L, $\sigma X=X^3$, $\rho_\zeta X=\zeta X$
for all roots of unity of 3-power order, and $D=X\,d/dX$. Write
$J[a]=A J^{2^a}$ for any A-subfield J of L and integer $a\ge0$.
For $n\ge0$ put
$$
     E_n J=A\sigma^n J
        =\bigoplus_{0\le i<3^n} X^i\sigma^n J.                    \tag{1}
$$
The direct sum follows from Laurent exponents and $X^{3^n}=\sigma^n X$.
It is a field since it is a finite-dimensional domain over
$\sigma^n J$. It contains A since the projection of any element
of A to each exponent class uses only rotations and scalars in k.
After division by $X^i$, its preimage under $\sigma^n$ belongs to A
by algebraicity over $k(X^{3^n})$ before undoing that substitution.

On the lattice of A-subfields stable under all rotations, $E_n$
is an order automorphism. Its inverse is
$$
               E_{-n}J=\{y\in L:\sigma^n y\in J\}.
$$
Indeed projection to the same exponent classes proves
$E_n E_{-n}J=J$, and (1) gives the other direction. Both operators
preserve rotation stability by lifting roots, and preserve D-stability
when present. Composition adds the indices. They commute with the
operation $J\mapsto J[a]$ by the field definitions in the positive
direction, and thus also in the negative direction.

Write $\operatorname{Sep}_L(J)$ for all elements of L separable
algebraic over J. For rotation-stable J we have
$$
            E_n\operatorname{Sep}_L(J)=\operatorname{Sep}_L(E_nJ)
                         \quad(n\ge0).                            \tag{2}
$$
The forward inclusion follows by substitution and extending
scalars. For the other one, project an element of the right side
to exponent classes as above. The right side is stable under
rotations. Divide by the indicated monomial. Each result is still
separable over $\sigma^n J$, since $E_nJ/\sigma^n J$ is separable
by the odd degree Kummer description (1). Undoing $\sigma^n$
proves (2).

## 2. A finite inseparable exponent and its asymptotic slope

Let
$$
 M=A(\rho_\zeta F_i:i\ge0,\ \zeta\text{ of 3-power order}),\qquad
 N=\operatorname{Sep}_L(M),\qquad H_n=E_n N\quad(n\ge0).
$$
These are rotation-stable. M is stable under $\sigma$ and D
by [algebraic slopes §1](ALGEBRAIC_SLOPES.md). The same is true
of N, by applying substitution and by differentiating separable
polynomials, and then of $H_n$ by (1). The fields $H_n$ decrease.
By (2) and the algebraicity in algebraic slopes §1, for every n
the least integer
$$
     b_n=\min\{b\ge0:F^{2^b}\in H_n\}
          =\min\{b\ge0:N[b]\subset H_n\}                          \tag{3}
$$
exists. For the equality, membership of the power of F puts
$M[b]$ in $H_n$ by the rotations and dilations. Powers of members
of N of the same order are separable over $M[b]$, hence belong
to $H_n$, which is relatively separably closed in L. The converse
is immediate. In particular $N/H_n$ is purely inseparable. It is
finite since N has finite relative p-rank at most d by the
product-basis argument of algebraic slopes §1.

The exponents are nondecreasing and subadditive,
$b_{i+j}\le b_i+b_j$, by applying $E_j$ to $N[b_i]\subset H_i$.
Consequently
$$
                  \beta=\lim b_n/n=\inf_{n\ge1} b_n/n
                              \ge\log_2 3
$$
by [CROSSING](CROSSING.md) and (2). In particular $b_n$ grows at
least linearly. We show
$$
          n\beta\le b_n\le n\beta+C,\qquad
          \beta=p/h\ \text{in lowest terms with } h\le d.          \tag{4}
$$

Use a primitive irreducible relation from algebraic slopes §3,
and denote by $2^{c_i}$ the largest powers of two dividing all
exponents of the used variable i. As proved there, after expressing
the relation in the separate powers $Z_i=F_i^{2^{c_i}}$, every
corresponding partial derivative is nonzero on the tuple.
At all sufficiently large n the maximum of $b_{n-i}-c_i$ over
used indices i is attained at least twice. Indeed for $n\ge d$ the
least exponent putting $F_i$ into $H_n$ by powering is $b_{n-i}$
by (1) and $H_n=E_i H_{n-i}$. Suppose a positive maximum a
occurred only at i. Raise the relation to the power $2^{a-1}$,
regarding it as a polynomial in the correspondingly powered
variables. All but $Z_i^{2^{a-1}}$ are already in $H_n$, and the
nonzero derivative makes this last one separable over $H_n$.
Relative separable closure contradicts minimality. Positivity of
the maximum holds for all sufficiently large n by the linear
lower bound.

For $s>\beta$ tending to $\beta$ choose s such that $c_i+is$
has a unique minimum at some k. The global maximum of
$b_j-js$ exists since these differences tend to minus infinity.
It cannot be attained at large j, uniformly in s. Otherwise
taking $n=j+k$ gives a unique maximum at k by
$$
          b_{n-i}-c_i=ns+(b_{n-i}-(n-i)s)-(c_i+is).
$$
Thus the first finitely many differences suffice, proving the
upper bound in (4) on taking the limit. Finally if $c_i+i\beta$
had a unique minimum at k, take $n\to\infty$ along a subsequence
with $b_{n-k}-(n-k)\beta$ tending to the finite limsup. The same
display with $s=\beta$ gives a unique maximum for large n on this
subsequence, a contradiction. Two distinct tied indices give
(4). Irrationality of $\log_2 3$ makes the lower bound strict.

## 3. The adapted field

Take an integer $C\ge0$ as in (4). Write $P=2^p$, $\ell=3^h$ and
$\delta=\sigma^h$. Form the compositum in L
$$
                  J^\# = \bigvee_{n\ge0}
                         E_{-n}\big(N[\lceil n\beta\rceil+C]\big).
$$
It is between $N[C]$ and N by (3)–(4). Every field in this
compositum is stable under rotations and D. We have
$E_1 J^\#\subset J^\#$ since a term with $n>0$ maps into
the term for $n-1$, and the term for zero maps into itself.
The choice of the ceiling gives
$$
                J^\#[p]\subset E_h J^\#\subset J^\#.             \tag{5}
$$
Indeed $E_{-h}(J^\#[p])\subset J^\#$ termwise, by
$\lceil n\beta\rceil+p=\lceil(n+h)\beta\rceil$.
This is the direction opposite to that in algebraic slopes §4.

## 4. A pair of formal maps

Write $J=J^\#$ in this section. It admits a relative p-basis G,
a column of length $s\le d$. This basis is nonempty since
$J=J[1]$ would give $J=J[p]=E_h J$ by (5), hence
$N[C]\subset E_{nh} J\subset H_{nh}$ for all n, contrary
to (4). By (1) and the commutation with binary powers,
$\delta^n G$ is a relative p-basis of $E_{nh} J$. Indeed a
relation among the basis products splits into relations in
$\delta^n J$ by the direct sum, and generation also follows by
(1). Use the expansion of [algebraic slopes §2](ALGEBRAIC_SLOPES.md)
with $\Theta_n(\delta^n G)=\delta^n G+T$ on $E_{nh}J$. Here
T is a column of s formal variables. All the expansions fix A.

Write $[P]$ for entrywise P-th power, and $(P)$ for raising
**only coefficients** of a series to that power. Set
$$
 \begin{aligned}
       V_\zeta&=\Theta_0(\rho_\zeta G)-\rho_\zeta G,\\
       U&=\Theta_0(\delta G)-\delta G,\\
       B&=\Theta_1(G^{[P]})-G^{[P]} .
 \end{aligned}
$$
All have zero constant term. We have
$$
 \begin{aligned}
         V_{\eta\zeta}&=(\rho_\eta V_\zeta)\circ V_\eta,\\
         V_\zeta^{(P)}\circ B&=(\rho_\zeta B)\circ(\delta V_{\zeta^\ell}),\\
                 B\circ U&=T^{[P]}=U^{(P)}\circ B.                 \tag{6}
 \end{aligned}
$$
In particular the linear parts of the rotation maps are
invertible. To verify the identities, uniqueness on a relative
p-basis gives for $y\in J$
$$
 \begin{aligned}
     \Theta_0(\rho_\zeta y)&=(\rho_\zeta\Theta_0 y)\circ V_\zeta,\\
     \Theta_n(\delta^n y)&=\delta^n\Theta_0 y,\\
     \Theta_1(y^P)&=(\Theta_0 y)^{(P)}\circ B,\\
     \Theta_0(\delta y)&=(\delta\Theta_0 y)\circ U .
 \end{aligned}
$$
For the third line these are two maps on J restricting on A
to the power map and with this same reduction at $T=0$.
For $z\in E_h J$ also
$\Theta_1(\rho_\zeta z)=(\rho_\zeta\Theta_1 z)\circ
 (\delta V_{\zeta^\ell})$ by checking on $\delta G$.
Evaluating $\Theta_1(\rho_\zeta G^{[P]})$ in two ways gives
the second line of (6). Apply $\Theta_0$ to $G^{[P]}$ in
$E_h J$, and $\Theta_1$ to $(\delta G)^{[P]}$, for the two
power identities.

## 5. No leading product vanishes

Let $B_n=\Theta_n(G^{[P^n]})-G^{[P^n]}$ and let $b_n'$ be its
ordinary linear coefficient matrix. These series exist by
iterating (5). To avoid confusion with the integer exponents
$b_n$, put $b=b_1'$. Then
$$
          b_{n+1}'=(b_n')^{[P]}\,\delta^n b
                  =b^{[P^n]}\,\delta b_n',\qquad
                           b_n'\ne0.                             \tag{7}
$$
Indeed $B_{n+1}=B_n^{(P)}\circ(\delta^n B)
=B^{(P^n)}\circ(\delta B_n)$ by the same basis calculation
as in (6). If $b_n'=0$ for $n\ge1$, each entry of $G^{[P^n]}$
belongs to $(E_{nh}J)[1]$ by the leading-term criterion of
algebraic slopes §2. Then $J[np]\subset (E_{nh}J)[1]$ since G
generates J over $J[1]$ and $J[np+1]\subset(E_{nh}J)[1]$.
This implies $J[np-1]\subset E_{nh}J$. In fact a square in
$(E_{nh}J)[1]=(E_{nh}J)^2+X(E_{nh}J)^2$ has its square root
in $E_{nh}J$ by the parity of the Laurent exponents. Iterating
would yield
$$
           N[C+k(np-1)]\subset J[k(np-1)]\subset H_{knh},
$$
contradicting $b_{knh}\ge kp n$ for large k. For $n=0$ the
matrix is the identity.

## 6. What an inverse arc supplies

Apply [INVERSE_ARC](INVERSE_ARC.md). Its semilinear map on columns
has n-th iterate $x\mapsto (b_n'\delta^n x)^{1/P^n}$, nonzero
by (7). Thus a column H of series in t exists over
$L_{m2^a}=k((X^{1/(m2^a)}))$ for fixed $a\ge0$ and m prime to six.
It has zero constant term, nonzero linear term, and satisfies
$$
       V_\zeta(H)=\rho_\zeta H,\qquad
       H^{(P)}=B(\delta H).
$$
Applying $U^{(P)}$ and using (6) gives
$U(H)^{(P)}=(\delta H)^{[P]}$, whence
$U(H)=(\delta H)(t^P)$. Consequently
$\Phi y=(\Theta_0 y)\circ H$ on J reduces to the original inclusion
at zero, is nonconstant on at least one basis element and satisfies
$$
             \Phi(\rho_\zeta y)=\rho_\zeta\Phi y,\qquad
             \Phi(\delta y)=(\delta\Phi y)(t^P).                  \tag{8}
$$

Set $i_0=C+a+1$. For $i\ge i_0$ we have
$$
 F_i\in M[C+a+1]\subset N[C+a+1]\subset J[a+1]
$$
by [algebraic slopes §3](ALGEBRAIC_SLOPES.md) and $N[C]\subset J$.
On this last field $\Phi$ takes values in $L_m[[t]]$ and intertwines D
with the parity derivation on the exponents in $m^{-1}\mathbb Z$.
Indeed write a member as $\sum_{r<2^{a+1}} X^r y_r^{2^{a+1}}$
with $y_r\in J$. After applying $\Phi$ all the indicated powers
have X-exponents in $(2/m)\mathbb Z$, so the parity derivation
kills them and acts on $X^r$ exactly as in the source. This
argument does not require extending D itself to binary roots of X.

It follows as in [algebraic slopes §5](ALGEBRAIC_SLOPES.md) that
$\Phi F_i=F_i+\sigma^i R_i$ with $R_i\in t L_m[[t]]$ and
$$
      R_{i+h}(t)=R_i(t^P),\qquad
      DR_i=R_i+R_i^2,\qquad
      (P_2 R_i)^2=X\,\sigma(R_{i+1}+R_{i+1}^2).                    \tag{9}
$$
Here $P_2$ projects to exponents congruent to two modulo three
on the indicated lattice. Indeed rotations of order dividing
$3^i$ fix the displacement in (8), giving the $\sigma^i$ factor.
Apply (8) to the label equations and subtract their original
values, cancelling the algebraic errors fixed by $\Phi$.
If one $R_i$ were zero the third identity would force all later
ones to vanish, since their constant terms in t vanish. Then
$\Phi$ would be constant in t on d consecutive dilations and on A.
Every member of J is algebraic over these values by construction.
A series in $L_{m2^a}[[t]]$ algebraic over $L_{m2^a}$ is constant,
contradicting the nonzero linear term of H. Thus every $R_i$
is nonzero. The algebraic relations for the late dilations and
their rotations over A pass through $\Phi$ as in the forward
construction, with $i_0$ as starting index and $\beta$ as slope.
