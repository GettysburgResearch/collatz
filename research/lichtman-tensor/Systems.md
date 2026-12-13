# Simultaneous linear and polynomial systems of rotations

**PROPOSED written theorem, building on [Many](Many.md).**
The rotations can be shared by as many equations as desired.
For the polynomial version one must track denominators. This leads
to [a comparison of ordinary Collatz paths](Synchronization.md)
using traces of odd powers.

## 1. Statements and an obstruction

Fix the positive number of variables r and an integer degree
bound $D_0\ge1$. There are positive integers $P,C,W$ depending
only on these parameters with the following property. Take $M\ge2$
integral and any integer d with
$$
                 C\log(3M)\le d\le 2C\log(3M)
$$
in binary logarithms. The constants will allow a multiple of W
in this interval as well as an odd integer. Write $B=2^d$.
Take any finite system of polynomial equations
$$
          F_j(X_1,\ldots,X_r)=0\qquad(j\in J)
$$
of total degrees at most $D_0$ with integer coefficients of
absolute value below $2^L$, $L>0$. Include in I all integers
$1\le m\le M$ prime to P for which there is a **common** choice
of integer exponents $p_{i,m}\ge0$ satisfying
$$
    F_j(2^{p_{1,m}},\ldots,2^{p_{r,m}})\equiv0\pmod{B^m-1}
                       \qquad(j\in J).                             \tag{1}
$$
Then either
$$
                    \sum_{m\in I}\varphi(m)\ll_{r,D_0}1+L/d         \tag{2}
$$
or there is an integer $w\mid W$, $w>0$, with
$$
  F_j(2^{h_1},\ldots,2^{h_r})=0\quad(j\in J),\qquad
                h_i\in\mathbb Z+\frac d w\mathbb Z .              \tag{3}
$$
The powers in (3) are the positive real values. Thus $W\mid d$
gives a solution in integral powers of two, possibly negative
powers. For a system of **affine linear** equations one can
always take integral powers regardless of d.

For polynomial equations the distinction is genuine. At every odd
dm, $X^2=2$ has the modular solution $X=2^{(dm+1)/2}$ and has no
solution in integral powers. One can also impose multiplicative
constraints among rotations, for instance $X_1 X_2=X_3$.
A constant column lets the method keep nonhomogeneous coefficients
fixed. The bounds are independent of $|J|$.

## 2. The common denominator in the geometric argument

Use [Many §3](Many.md#3-periodic-varieties-with-fixed-extra-coordinates)
with $N=2r+1$, $A_0=2D_0$ and the same recursions for $A_i,J_i,K,P$.
It gives the identical conclusion with the initial other-coordinate
degree bound $2D_0$, since that bound only sets the initial $A_0$.
The subgroup in (6) there can be taken with
$$
                     1\le w\le J_{N-1}.                          \tag{4}
$$
To see this, consider the periodic component $V=T\times Y$ of
$Z_i$ with $i<N$ found in that proof. On T write t as a monomial
in torus coordinates, and take w to be the positive gcd of its
exponents. By a unimodular change of coordinates it is the w-th
power of the first torus coordinate. This gives the desired
one-parameter subgroup, setting the other coordinates to one.
Every nonzero t fiber in V has w irreducible components of
dimension $\dim V-1$, the products of these w cosets with Y.

For generic t none of these components is contained in a different
component of $Z_i$. Indeed V meets each of the other components
in a set of dimension at most $\dim V-1$, whose generic fiber
over t has dimension at most $\dim V-2$ or is empty by the
fiber dimension theorem. Each of the w components is consequently
a component of the entire generic fiber of $Z_i$. At a fixed
generic t the equations in $N-1$ variables have total degrees
bounded by $A_i$. The slicing argument in
[Many §2](Many.md#2-counting-components-with-a-single-high-degree-variable)
bounds the number of components by $(1+A_i)^{N-1}=J_i$.
This proves (4). Take $W=\operatorname{lcm}(1,\ldots,J_{N-1})$.

## 3. Lifting the monomials together

We give the changes to [Many §§4–6](Many.md). Use the full set
of multi-indices $\alpha\in\mathbb Z_{\ge0}^r$ with
$|\alpha|\le D_0$, of size $a=\binom{r+D_0}{D_0}$, including
$\alpha=0$. Write $z_{j,\alpha}$ for the coefficients. We can
assume some row is nonzero. Use
$$
 \tau=\frac1{1000(a+1)(K+1)},\qquad
 A\ge\frac{10(D_0+5)}{\tau},\qquad
 C\ge W+\frac{100(a+1)^2(A+D_0+1)}{\tau}
$$
with integer $A,C$. Partition **each** $p_{i,m}\bmod d$ into
bins of width $1+\lfloor\log(3M)\rfloor$, retaining the notation
$$
                 p_{i,m}=b_i+c_{i,m}+d l_{i,m}.
$$
The number of classes is at most $(2C+2)^r$. For one class
write D for its totient weight. It suffices as before to obtain
(3) when
$$
                  D\ge10(D_0+1)/\tau,\qquad L\le\tau dD/4 .              \tag{5}
$$

Use index $\alpha=0$ as the last coordinate and put
$$
 \begin{aligned}
  U_{\alpha,m}(t)&=2^{\alpha\cdot c_m}t^{\alpha\cdot l_m},\\
  V_{j,\alpha}&=2^{\alpha\cdot b}z_{j,\alpha}.
 \end{aligned}
$$
Then $U_{0,m}=1$ and every row of V annihilates $U_m(B)$
modulo $B^m-1$. Use the same polynomial vectors as in Many (8),
here denoted by R to distinguish them from the integer W. Put
$n=\lfloor(1-\tau)D\rfloor$, $H=(3M)^A$.
Each of the $(a-1)D$ integer rows for
$R_\alpha\equiv U_{\alpha,m}R_0\bmod\Phi_m$ has entries bounded
by $M(3M)^{D_0}$ and uses at most $2n$ coordinates. Its values
on the box number at most $(H+1)^{1+(D_0+5)/A}$. The rational
dimension k of the short family thus satisfies
$$
               k\ge an-(a-1)(1+(D_0+5)/A)D>.9D .
$$
For **each** j the number $V_j\cdot R(B)$ is divisible by
the lcm from Many and has absolute value at most
$$
          anH B^{n-1+D_0+\tau D/4}< B^{(1-\tau/2)D}
$$
by (5). Consequently the whole family at B lies in the simultaneous
kernel of V. As before $a!n^aH^a<B$, so the evaluated rank agrees
with the polynomial rank, which lies between one and $a-1$.

The echelon and minor argument of Many §5 applies verbatim with
$(D_0+5)/A$ in place of $5/A$. It gives a polynomial alternating
vector Q, of degree at most $3a\tau D$, for which
$U_m(t)\wedge Q(t)=0$ at more than $.9D$ used roots in whole
primitive sets. At B every vector in the kernel of wedging with
$Q(B)$ is in the simultaneous kernel of V.

Use as the selected points
$$
          (t,u,y),\qquad u_i=t^{l_{i,m}},\quad y_i=2^{c_{i,m}}
$$
with t ranging over those used roots. Define $Z_0$ by the equations
$$
                  \big((uy)^\alpha\big)_\alpha\wedge Q(t)=0
$$
where $uy$ means coordinatewise products. The other-coordinate
degrees are at most $2D_0$, the t degrees at most
$q=\lceil3a\tau D\rceil$. Since $Kq<.9D$, §2 and Many §3 apply.
Keep $y_*=2^{c_*}$ from one selected point. At $t=B$ on the
one-parameter subgroup we have $u_i=2^{d w_i/w}$ with integers
$w_i$ and $w\mid W$. The monomial vector therefore belongs to
the simultaneous kernel of V, giving (3) with
$$
                       h_i=b_i+c_{*,i}+d w_i/w .
$$

In the affine linear case, express all the powers in the basis
$1,2^{1/w},\ldots,2^{(w-1)/w}$ over the rationals using
Eisenstein. In every row each coefficient sum vanishes. Adding
the sums replaces each $h_i$ by $\lfloor h_i\rfloor$ and keeps
the original constant term. The replacements work simultaneously
in every row. This finishes the proof.
