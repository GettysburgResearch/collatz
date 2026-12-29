# Finite algebraic contact on every arithmetic slice

This is a quantitative version of the **single series** statement
of [Progressions](Progressions.md). It only uses the elementary
routing there and the algebraic arguments of [Contact](Contact.md)
and [Pair §1](Pair.md). In particular it does not depend on the
longer deformation construction.

Suppose $f_n\in\mathbb F_3$ satisfies
$f_{2n}=a f_n$ and $f_{2n+1}=b f_{3n+2}$ at left indices above B,
where $a,b\in\{1,-1\}$. Define $v(n)=f_{2n+1}$ and
$V(z)=\sum v(n)z^n$. Assume that $v$ takes at least two values
on $B<n\le r$. For every $Q\ge1$ and $0\le c<Q$ put
$S(z)=\sum_{n\ge0} f_{Qn+c}z^n$. For $k=\overline{\mathbb F}_3$
and $0\ne P(z,Y)\in k[z,Y]$ of respective degrees h and d,
we obtain
$$
        \operatorname{ord}_0 P(z,S)
                \le C_{Q,c,B,r}(1+h)(1+d)^{A_{Q,c}}.              \tag{1}
$$
The exponents provided here are very large. The result says that
a fixed slice cannot admit contact orders growing faster than
every polynomial in the degrees. We give separately the useful
smaller estimate for V.

## 1. A polynomial elimination bound

Let $X_i\in k[[z]]$ be roots of polynomial relations with
respective degrees $h_i,d_i$ in z and the root variable,
$d_i\ge1$. If $A(z,X)$ is a polynomial with degree bounds
$H,e_i$ in z and in its individual variables, its value satisfies
a nonzero polynomial relation of degrees at most
$$
      H\prod_i d_i+\sum_i e_i h_i\prod_{j\ne i}d_j
           \quad\text{in z},\qquad \prod_i d_i
           \quad\text{in the value variable}.                     \tag{2}
$$
Take successive resultants starting with $Y-A(z,X)$. Over
$k(z)$ the resulting polynomial is a nonzero factor in $k(z)$
times the product over tuples of roots of $Y-A$ evaluated on
them, with multiplicity. This follows by root evaluation of
one resultant at a time. The degree estimates follow by the
Sylvester determinant. If the value is nonzero, its order is
at most the first bound of (2). Divide away any overall power
of Y and compare the constant term with the terms divisible
by that value. No independence of the roots is required.

## 2. Odd labels

For V we claim
$$
      \operatorname{ord}_0 P(z,V)
              \le h+rd+100d^3(h+B+1).                             \tag{3}
$$
By [Pair §1](Pair.md), with $\sigma z=z^2$ and $P_j$ the
trit projections,
$$
      V^3=ab\,\sigma^2 P_0 V+z^6(\sigma^2 V)^3
               + b z^{-1}\sigma P_2 V + E .
$$
One can take $\deg E\le12B+6$. Indeed in (2) of Pair each
identity holds for $n>B$, so in the uncubed label splitting
the possibly exceptional left indices are at most $4B+2$.

For irreducible P of positive Y-degree put $w=\operatorname{ord}_0
P(z,V)$. If $w>4dh+1$, the resultant and Newton argument of
[Contact §4](Contact.md) gives a separable root U of P in
$k[[z]]$ with order of $U-V$ at least $l=w-2dh$.
For an exact relation take $U=V$, already impossible by Pair.
It suffices to treat $l>r$. Define
$$
    R= U^3-ab\,\sigma^2 P_0 U-z^6(\sigma^2 U)^3
                            - b z^{-1}\sigma P_2 U-E .
$$
Its order is at least $2l-1$ by the projection formulas.
It cannot vanish identically. Indeed the field argument in
Pair §1 gives rationality of U just as there. For the resulting
eventually periodic coefficients $u_n$ we have
$$
   u_{4n}^3=ab u_{3n},\qquad
   u_{4n+2}=u_n,\qquad
   u_{2n+1}^3=b u_{3n+2}
$$
at $n>B$ since the corresponding error coefficients vanish.
In particular the middle identity holds for every $n>B$ by
the specific error support above. As in Pair, an even eventual
period can be halved by the middle identity. A factor of three
can then be removed by injectivity of cubing using the first.
On the final cyclic residues the maps $x\mapsto4x+2$ and
$x\mapsto4x/3$ act on the colors by the identity and by the
fixed function $u\mapsto(ab u)^{1/3}$, respectively. Their
compositions therefore give the same color and imply constancy
by the unit translation. The middle rule propagates constancy
to all $n>B$, contradicting $l>r$.

For precision, on an arbitrary root U one has
$P_2 U=-z^2 U''$ and $P_0 U=U-zU'+P_2 U$.
Write $U'=-P_z/P_Y$ and
$$
          U''=-(P_{zz}P_Y^2-2P_{zY}P_z P_Y+P_{YY}P_z^2)/P_Y^3 .
$$
Multiply R by $z P_Y(z^2,\sigma U)^3 P_Y(z^4,\sigma^2 U)^3$.
The result is a polynomial value in $U,\sigma U,\sigma^2 U$,
nonzero since P is separable and R nonzero. Its respective
variable degrees are at most $3,3d,3d+3$, and its z-degree is
at most $18h+12B+16$. By (2), with all $d_i=d$ and
$h_i=h,2h,4h$, its order is at most
$$
        (18h+12B+16)d^3+
                    (3h+6dh+4(3d+3)h)d^2 .
$$
This is also an upper bound for $2l-1$ since the clearing factor
has nonnegative order. It implies (3) for irreducibles, including
the cases of small w or $l\le r$. Summing over factors as in
Contact proves the general case.

## 3. Passing to any progression

Use the finite list (4) of [Progressions](Progressions.md).
Thus there are fixed J, integers $u_s,e_s\ge0$ and nonzero
signs $\alpha_s$ for $0\le s<J$ such that, off a finite set,
$$
                  v(Jn+s)=\alpha_s [z^{u_s+2^{e_s}n}]S .
$$
Here s is the index of a class, independent of the dyadic
valuation of Q. The exceptional n may all be confined to
$0\le n\le B$ because the intermediate constant terms are
positive and their integral slopes are at least one.
Put $E_0=\max_s e_s$ and $M_0=\sum_s 2^{e_s}$.

Take P irreducible of positive Y-degree and
$w=\operatorname{ord}_0 P(z,S)>4dh+1$.
As in §2, a separable root U agrees with S through indices
below $l=w-2dh$. Algebraicity of S itself was excluded in
Progressions. Use the same section recipes on U and add the
fixed exceptions from V to form an approximation C to V.
Then
$$
        \operatorname{ord}_0(C-V)\ge
                (l-\max_s u_s)/2^{E_0}
$$
whenever the right side is nonnegative. We bound the degree of
a relation on C. Write $D=2^{E_0}$. The exact section for class
s in $C(z^D)$ is obtained using
$$
 \frac{\alpha_s}{2^{e_s}} z^{Ds-u_s DJ/2^{e_s}}
         \sum_{\xi^{2^{e_s}}=1}\xi^{-u_s}
              U(\xi z^{DJ/2^{e_s}}),
$$
discarding the finitely many unwanted initial terms before
interlacing. The discarded terms are a Laurent polynomial
of bounded support independent of U. This identity follows by
root-of-unity projection onto the residue of $u_s$ and shifting
the new origin to that subscript. Together with the fixed
exceptions it expresses $C(z^D)$ as a linear combination of
$M_0$ roots with monomial coefficients, plus a Laurent polynomial.
All coefficient exponents are bounded in terms of $Q,c,B$ and
the chosen finite list only. The roots satisfy equations of
Y-degree d and z-degree at most $DJh$ by substitution into P.

Clear a single fixed z power to make this a polynomial expression.
By (2), then undoing that clearing power in the value variable,
$C(z^D)$ has a nonzero relation of Y-degree at most $d^{M_0}$
and z-degree at most $C_1(1+h)d^{M_0}$ with $C_1$ independent
of P. Splitting the relation on the powers $1,z,\ldots,z^{D-1}$
over $k(z^D)$ gives a nonzero relation for C with the same
bounds. Its contact order at V is at least the order of $C-V$.
Using (3) now gives
$$
                       w\le C_2(1+h)d^{4M_0}.
$$
The same bound after adjusting $C_2$ handles small w or l.
For a reducible polynomial the orders add and for any positive
integer A the sum of A-th powers of the factor Y-degrees is
at most the A-th power of their sum. Pure z factors cost at
most h. This proves (1) with $A_{Q,c}=4M_0$.

The bound is designed for the single-series question. It gives
no effective multidilation analogue of the independence proof
in [All](All.md).

## 4. Consequence for finite digit representations of actual labels

Suppose a single r-dimensional linear representation over
$\mathbb F_3$ reads low trits first and gives $[z^n]S$ on
all padded words of lengths 1 through N. Then
$$
                   N\le(A_{Q,c}+1)r+\log_3(r+1)+O_{Q,c,B,r_0}(1),
$$
where $r_0$ denotes the early witness of nonconstancy called r
in the introduction, distinct from the machine dimension here.
For the full sequence F of [Contact](Contact.md) one gets
$N\le3r+\log_3(r+1)+O_{B,r_0}(1)$ directly by its sharper bound.
For V, (3) gives the corresponding coefficient four instead of
three. These assertions apply to the actual signed hitting-time
example unconditionally, and to a nonconstant exact component
label if one exists.

Indeed suppose $N>r$ and write the digit polynomial matrix as
$M(z)=M_0+zM_1+z^2 M_2$ with row and column endpoints. Modulo
$z^{3^N}$ each $S(z)^{3^i}$, $0\le i\le r$, is obtained by
multiplying between these endpoints the matrices
$M(z^{3^i}),\ldots,M(z^{3^{N-1}})$ in order, by padding and
Frobenius. The prefix rows up to but excluding $M(z^{3^r})$ have
length r and degrees at most $3^r-1$.
The suffix from that factor onwards is common to every row.
Taking minors of a maximal independent set of rows gives a
nonzero relation over $\mathbb F_3[z]$ between the rows of
coefficient degrees at most $r3^r$. Hence there is a nonzero P
of degrees $h\le r3^r,d\le3^r$ with
$\operatorname{ord}_0 P(z,S)\ge3^N$. Substitution into (1),
or the corresponding sharper bounds, proves the claims. The
same conclusion holds for reversed reading by transposition.
