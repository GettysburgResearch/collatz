# Construction of the deformations used in All

This is the reduction for [All](All.md). We use the written
formal-parameter lemmas of [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALL_DILATIONS.md).
Here $\sigma z=z^2$, rotations have dyadic order and the
characteristic is three. Every occurrence of a Frobenius power
in those lemmas becomes a power of three, while every degree of
argument substitution becomes a power of two. Below we specify
the label input, changes of sign and other modifications.

## 1. The odd generator

Keep k, G, a, b from All. Write $L=k((z))$, A for the relative
algebraic closure of $k(z)$ in L, $G_i=\sigma^i G$ and
$$
 M=A(\rho_\zeta G_i:i\ge0,\ \zeta\text{ dyadic}).
$$
The assumed finite transcendence degree of the pure dilations
is some $d>0$. As in [Algebraic slopes §1](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALGEBRAIC_SLOPES.md)
take the shortest dependent initial segment $G_0,\ldots,G_d$.
Its irreducible relation uses both endpoints and gives
algebraicity in both directions also after shifting or rotating.
Indeed any d consecutive terms are independent since A is
algebraic over $\sigma A$. This also proves that d is the
transcendence degree. Each fixed rotation eventually fixes the
pure dilations, so M has the same transcendence degree.

For fields J between A and M write
$$
 J[j]=A J^{3^j}=\bigoplus_{r=0}^{3^j-1} z^r J^{3^j},\qquad
 w_J(x)=\sup\{j\ge0:x\in J[j]\}.
$$
Use the relative p-basis and formal expansion of
[Algebraic slopes §§1–2](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALGEBRAIC_SLOPES.md) in characteristic
three. An independent list consists of elements whose monomials
of individual degrees below three are independent over $J[1]$.
A maximal list generates J over $J[1]$ and has length at most d
by splitting a smallest-degree algebraic relation into exponent
classes modulo three and then on $1,z,z^2$. Iterating the
basis expansion gives a formal homomorphism fixing A and replacing
the basis elements by themselves plus independent variables.
The displacement of x has total order $3^{w_J(x)}$, with zero
displacement for infinite height. The proof is the basis
argument of [Pair §3](Pair.md) with more than one variable.
If all partials of the basis expression vanish, every nonconstant
basis coefficient vanishes.

Three properties of G replace the label inputs in PR 238.

* $G_2$ belongs to the span of the rotations of G over A, up to
  an error in A. Indeed the class 5 modulo 8 gives $z G_2$
  by [Pair (2)](Pair.md). Consequently every $G_i$ is a linear
  combination over A of rotations of $G_0,G_1$ plus a scalar,
  by induction and lifting dyadic roots through substitutions.
* $G_{11}\in M[1]$. Split the odd inputs into
  $x=6n+2r+1$ with $0\le r<3$. The odd rule reads
  $f_x=b f_{9n+3r+2}$. From that ternary unit take the two
  inverse blocks of [Pair §2](Pair.md), of total length $u\le12$.
  Their final address is $2^u n+c$ with c odd and $0<c<2^u$.
  Thus $f_x$ is a fixed nonzero scalar times $f_{2^u n+c}$ off
  a finite set. Writing $H_r(z)=\sum_n f_{6n+2r+1}z^n$,
  we have $\sigma^{12}H_r\in M$ by rotation projection on G.
  Now $G_{11}$ is the sum of
  $z^{2^{11}(2r+1)}(\sigma^{12}H_r)^3$.
* For each $B\ge1$ project G onto odd x with
  $v_2(3x+1)=B$, one binary class modulo $2^{B+1}$.
  Denote this projection by $Q_B$. Then
  $$
       (Q_B G)^3=b a^{B-1} z^{-1}\sigma^B P_{2^{-B}}G+E_B,         \tag{3}
  $$
  where P projects onto the indicated residue modulo three
  and $E_B\in A$. Indeed the address $y=(3x+1)/2^B$ ranges
  over the positive odd terms in that trit class. The B steps
  give the scalar by the label rules outside finitely many x.

In particular $G\notin M[1]$. Otherwise the same would hold
for $G_1$ in the sense that $G_1\in M[1]$, by stability
under $\sigma$. Take finite witnesses for both expressions over
the rotations of $G_0,G_1$, possible by the first property.
Include the entire finite rotation group used by the witnesses.
The finitely generated field J on this list would have $J=J[1]$,
impossible since $[J:J[1]]=3^d$ by the tower law applied to a
transcendence basis and its cubes.

## 2. The lower and upper slopes

Put $a_i=w_M(G_i)$. Then $a_0=0$, $a_{11}\ge1$ and
$\sigma^i M\subset M[a_i]$ whenever finite. Indeed these
heights are nondecreasing by $\sigma$-stability and rotations
preserve the filtration. Thus $a_{i+j}\ge a_i+a_j$.
For the primitive irreducible relation in §1 write $3^{b_j}$
for the largest common power of three dividing its exponents
in variable j, omitting unused indices. The evaluated first
partials in those separate powers are nonzero by minimality.
Applying a formal basis expansion to each shifted relation yields
$$
            \min_j(b_j+a_{n+j})\quad\text{attained twice}           \tag{4}
$$
when finite. In particular a first infinite height is impossible
by taking n immediately before it. By [Algebraic slopes §3](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALGEBRAIC_SLOPES.md)
$$
           n\lambda_--C\le a_n\le n\lambda_-,\qquad
                  \lambda_-\in\mathbb Q,\quad\lambda_-\ge1/11 .
$$
The proof of that step only uses (4), superadditivity and the
resulting linear upper bound. For example the bound from below
comes from minimizing $a_i-si$ with $s\uparrow\lambda_-$
avoiding ties among $b_j+sj$. A minimum at $i\ge d$ would
contradict (4) at n equal to i minus the unique minimizing j.
At $s=\lambda_-$ a unique minimizer would contradict (4) along
a subsequence realizing the finite liminf of $a_i-i\lambda_-$.

If $\lambda_-<\gamma=\log_3 2$, take $\lambda=\lambda_-$.
Otherwise $\lambda_->\gamma$ and use the upper slope instead.
In this latter case put $N=\operatorname{Sep}_L(M)$ and
$E_n J=A\sigma^n J$. On rotation-stable fields the latter
operations are order automorphisms with inverses
$E_{-n}J=\{y\in L:\sigma^n y\in J\}$, by projection to classes
modulo $2^n$. They commute with relative powers and separable
closure, as proved in [Maximal §1](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/MAXIMAL.md). The Kummer
extensions there now have degree $2^n$, still prime to the
characteristic. Put
$$
     c_n=\min\{c:G^{3^c}\in E_n N\}
         =\min\{c:N[c]\subset E_n N\}.
$$
These numbers are finite by algebraicity, and the equality
follows by rotation and substitution stability then separable
closure. They satisfy $c_n\ge a_n$. Indeed
$E_n M\subset M[a_n]$, so the indicated power of G is separable
over $M[a_n]$ and belongs to M. The extension $M/M[a_n]$
is purely inseparable, giving $G^{3^{c_n}}\in M[a_n]$.
Since $w_M(G)=0$ this proves the claim.

Now use [Maximal §2](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/MAXIMAL.md), with this lower bound
in place of the crossing theorem used there. Subadditivity,
monotonicity and the tie for $\max_j(c_{n-j}-b_j)$ at large n
give
$$
                 n\lambda\le c_n\le n\lambda+C,\qquad
                   \lambda\in\mathbb Q,\quad\lambda\ge\lambda_- .
$$
Indeed a positive unique maximum would make the offending
element at one power below its required exponent separable
over $E_n N$ by the powered relation, contradicting relative
separable closure. The same extremum proof as for (4), now
maximizing $c_i-si$ with $s\downarrow\lambda$, applies.

## 3. Formal-parameter inputs used

Write $\lambda=p/h$, $P=3^p$, $\ell=2^h$ and $\delta=\sigma^h$.
We detail the use of the two parameter lemmas to make the
reliance on PR 238 explicit. No stability under an ordinary
derivative is needed in this construction.

In the lower case use the field
$$
    J=\{y\in M:\sigma^n y\in M[\lfloor n\lambda\rfloor]
                                  \text{ for every }n\ge0\}.
$$
As in [Algebraic slopes §4](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ALGEBRAIC_SLOPES.md) it contains
$M[C]$ and $\delta J\subset J[p]$ by decomposing on z powers
modulo P, which remain distinct after multiplication by $2^n$.
The relative p-basis of J is nonempty since $[M:J]$ is finite
and $M\ne M[1]$. In the formal basis expansion $\Theta$ with
parameter column T, write $V_\zeta,U$ for the changes of the
rotated and $\delta$-substituted basis respectively. Then U
uses only $T_i^P$. Its iterated leading products are all
nonzero. A zero product at step n would yield
$\delta^n J\subset J[np+1]$ by the basis order criterion.
Iteration on $G^{3^C}\in J$ contradicts $a_{knh}\le knp$.

Apply the [forward arc lemma](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/FROBENIUS_ARC.md).
The needed conclusion is a column $H(t)$ with nonzero linear
coefficient, over $k((z^{1/m}))$ for m prime to six, satisfying
$$
               V_\zeta(H)=\rho_\zeta H,\qquad
                       U(H)=(\delta H)(t^P).
$$
The changes to that proof are as follows. The finite groups
have order $2^{hn}$ so the eigenrow projections are valid.
The rational lattice denominators divide products of
$|2^{hj}-3^{pj}|$, prime to six, and the leading pole bound
$O(1+(\ell/P)^n)=o(\ell^n)$ is unchanged. The finite-field
fixed-vector construction uses P-Frobenius. In the affine lift
take the defects as right side minus left in the equations
$\rho_\zeta H=V_\zeta(H)$ and $(\delta H)(t^P)=U(H)$.
For the normalized top block the required equations are
$\rho_\zeta x=x+a_\zeta$, $\delta x=x^{[P]}+b$.
Here $[P]$ means entrywise P-th power. Consequently the
coefficient identity is $x_{q/\ell}-x_{q/P}^{[P]}=b_q$,
as in [Pair §3](Pair.md). Constant additive rotation terms
vanish by coprime torsion. The lower quotient still has a
constant affine iterate because its linear part is nilpotent.

In the upper case use the compositum
$$
     J=\bigvee_{n\ge0} E_{-n}(N[\lceil n\lambda\rceil+C]).
$$
It lies between $N[C]$ and N, with
$J[p]\subset E_h J\subset J$ by [Maximal §§3–5](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/MAXIMAL.md).
As proved there, expand the p-basis of J and its $\delta$-image
in $E_h J$. Write B for the change in the P-th powers of the
basis in the second expansion. The composition identities are
$B\circ U=T^{[P]}=U^{(P)}\circ B$, with $(P)$ denoting coefficient
powers. The corresponding inverse leading products are all
nonzero. Indeed a zero product after n steps would imply
$J[np]\subset(E_{nh}J)[1]$, hence $J[np-1]\subset E_{nh}J$
by cube decomposition. Iterating contradicts $c_{knh}\ge knp$.
The same bound excludes an empty p-basis.

Apply the [inverse arc lemma](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/INVERSE_ARC.md) to give
the same equations for H, now over $k((z^{1/(m3^r)}))$ with a
fixed $r\ge0$. In the affine lift take
$a_\zeta=[t^n](V_\zeta(H)-\rho_\zeta H)$ and
$c=[t^n](B(\delta H)-H^{(P)})$ on the truncation. For the
linear matrices $v_\zeta,b'$ this gives
$\rho_\zeta x=v_\zeta x+a_\zeta$ and
$x^{[P]}=b'\delta x+c$. The affine maps are
$v_\zeta^{-1}(\rho_\zeta x-a_\zeta)$ and
$(b'\delta x+c)^{1/P}$. They satisfy the same covariance
by linearizing the composition identities. In the normalized
top block
$x_{q/P}^{[P]}-x_{q/\ell}=c_q$. The temporary increasing
denominators are powers of three. The homogeneous solutions
of $\rho_\zeta y=v_\zeta y$ in their union still have dimension
at most the column length over k, since scalar invariants under
all these rotations are k. Thus the same denominator argument
in §3 of the inverse lemma gives one fixed r.

In both cases $\Phi=(\Theta\,\cdot\,)\circ H$ is a homomorphism
on J reducing to inclusion and fixing A, nonconstant on a basis
element, commuting with rotations and satisfying
$\Phi(\delta y)=(\delta\Phi y)(t^P)$.

## 4. The Laurent bound

Use r from §3, zero in the lower case. Extend $\Phi$ to M by
$\Psi(y)=\Phi(y^{3^C})^{1/3^C}$ with the new parameter
$s=t^{1/3^C}$. The uniform Laurent denominator is enlarged by
the same factor, and the two substitution laws still hold.
For $y\in M$ let
$$
 D_n(y)=\max_{1\le j\le3^n}
           \frac{\max(0,-\operatorname{ord}_z [s^j]\Psi(y))}{j},
              \qquad D_n=\max(D_n(G),D_n(G_1)).
$$
Read an empty maximum as zero. Rational expressions in finitely
many elements over A cost at most the maximum of the D values
plus a fixed constant. Expand reciprocals about their nonzero
constant term to see this. Hence
$D_n(y)\le D_n+O_y(1)$ by the first property of §1. Also
$$
 D_n(y^3)=D_{n-1}(y),\qquad
 D_{n+p}(\delta y)=\alpha D_n(y),\qquad \alpha=\ell/P\ne1 .
$$

Here is a summary of the growth steps of
[Arc growth §§2–3](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ARC_GROWTH.md) and
[Maximal poles §1](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/MAXIMAL_POLES.md).
If a finite list has a polynomial relation with a nonzero
first partial at an entry, then its D value at any cutoff is
at most the largest D of the remaining entries plus a constant.
This follows by applying $\Psi$, translating the tuple, and
solving formally for the change of the specified entry. After
normalization by the nonzero partial, if the fixed coefficients
have pole orders at most c, degree j of that implicit solution
has poles at most $(2j-1)c$ by induction on j.

For each $y=G,G_1$ take the shortest dependent initial segment
of $y,\delta y,\ldots$ with separate powers $3^{b_j}$ as in §2.
Put $d_j=b_j+pj$. Choose k minimizing $d_j$ and, in a tie,
maximizing $\alpha^j$. The implicit bound at cutoff $n+d_k$ gives
$$
      \alpha^k D_n(y)\le
         \max_{j\ne k}\alpha^j D_{n+d_k-d_j}(y)+O(1).
$$
Tied terms have strictly smaller factor, and other terms use at
most $n-1$. Thus $D_{n+C}\le K(D_n+1)$ with K independent of n.

If $\alpha>1$, then $\delta^u y\in M[pu-C]$ for each of
the two y and large u. Decomposing in the powers of z and using
the displacement bounds gives
$\alpha^u D_n\le D_{n+C}+O_u(1)$.
If $\alpha<1$, each $y^{3^{c_{hu}}}$ is separable over
$A\delta^u M$ by §2. Use finitely many elements of $\delta^u M$
in a polynomial witness with nonzero partial at the indicated
power. At cutoff $n+c_{hu}$ the implicit bound gives
$D_n\le\alpha^u D_{n+C}+O_u(1)$ because $c_{hu}\le pu+C$.
In either case fix u so that the larger scaling beats K. This
bounds all $D_n$ uniformly.

## 5. Reading the odd phases

Since $a_i\to\infty$, for sufficiently large i we have
$G_i\in M[C+r+1]\subset J[r+1]$. On $J[r+1]$ the map $\Phi$
takes values over $k((z^{1/m}))$ and commutes with trit projection.
Indeed its $3^{r+1}$-th powers have spatial exponents in
$(3/m)\mathbb Z$, so projection acts on the ordinary z powers
in the basis decomposition exactly as before deformation. Write
$$
                 \Phi G_i=G_i+\sigma^i R_i,\qquad
                           R_i\in t k((z^{1/m}))[[t]] .
$$
Rotation covariance gives the factor $\sigma^i$ since $G_i$ is
fixed by all rotations of order $2^i$. The resulting $R_i$ has
only odd exponents in units of $1/m$ since G is odd. We have
$R_{i+h}=R_i(t^P)$. The bound of §4 gives the stated linear
pole estimate for each phase. Some late $R_i$ is nonzero, since
otherwise $\Phi$ would be constant in t on J by algebraicity
over consecutive late dilations and A.

Apply $\Phi$ to (3) after $\sigma^i$, using lifted roots for the
binary projection and the trit observation for the right side.
Cancel the errors and original terms. At a lattice address x
with $v_2(3x+1)=B$ the result is
$$
      \Xi_{i,x}^3=b a^{B-1}\Xi_{i+B,(3x+1)/2^B}.
$$
There is no exceptional odd x with $3x+1=0$ because m is prime
to three. Extending to even x as in All yields its (2). These
equations continue to hold at every integer phase by extending
backwards using $\Xi_{i+h,x}=(\theta\Xi_{i,x})^P$ in the
perfect closure of $k((t))$. At late phases the coefficients
still have integral exponents and positive t-order when nonzero.

Finally all rotations of the displacements $\sigma^i R_i$ have
transcendence degree at most d over $k((W))$. Indeed the
corresponding images under $\Phi$ satisfy every polynomial
relation over A of the original entries. Subtracting the original
entries is translation by elements of the base field.
This proves the inputs used in [All](All.md).
