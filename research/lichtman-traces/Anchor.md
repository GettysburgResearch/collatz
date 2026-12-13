# Detecting a return to a small integer in much smaller fields

**PROPOSED written theorem.** Write $b_k(x)$ for the entire binary
function $z\mapsto \operatorname{Tr}_{2^k/2}(z^x)$ on the field of
$2^k$ elements. Its argument x is a positive integer. All logarithms
in this note are binary. We prove the following nearly sharp bound.

* For $y<2^L$ and $x=1$, if $b_k(y)=b_k(x)$ for every
  $k\le C\sqrt{L\log(2L)}$, then y is a power of two.
* A bound $o(\sqrt L)$ cannot work. In fact there is an odd
  $1<y<2^L$ agreeing at every $k\le\lfloor\sqrt L\rfloor$
  for all sufficiently large L.

The first assertion works for a small anchor x in place of 1,
concluding equality of odd parts. It suffices to test even a
fixed positive proportion of an explicit list of degrees.
This is an improvement in the **largest extension degree for
the two-point problem with a small anchor** over [Separation](Separation.md).
That note instead treats arbitrary supports. In the argument
below an integer congruence is compared with a characteristic-zero
identity on a torsion set. This is a second application of the
two-descriptions idea from [Lichtman §2][L].

## 1. A finite statement

Let I be any nonempty finite set of odd positive integers. Let E
be the union of all the sets of complex m-th roots of unity for
$m\in I$, and let $D=|E|$. Thus D is the sum of Euler's totients
over the distinct divisors of members of I. Suppose
$$
 D\ge80,\qquad d\ge40\log(3D),\qquad B=2^d,\qquad
 0<x<\sqrt{B},\qquad 0<y<B^{D/20}.
$$
Here d, x, y are integers. Assume that for every $m\in I$
there exists an integer $i_m\ge0$ with
$$
                y\equiv 2^{i_m}x\pmod{B^m-1}.                  \tag{1}
$$
Then x and y have the same odd part.

For $k=dm$, equality $b_k(y)=b_k(x)$ gives (1). Indeed reduce the
trace polynomials on the nonzero elements modulo $Z^{2^k-1}-1$.
The result has degree below the size of the group, so equality of
functions implies equality of polynomials there. The k rotations
of x are distinct. Otherwise the period would be a proper divisor
of k, at most $k/2$, making x a nonzero multiple of at least
$(2^k-1)/(2^{k/2}-1)>x$. Thus the y orbit must include x.
Conversely (1) gives equality by Frobenius invariance.

## 2. Aligning rotations and changing the field

Whenever two indices have $g=\gcd(m,m')$, reduction modulo
$2^{dg}-1$ gives $i_m\equiv i_{m'}\pmod{dg}$ by the same
full-period argument. In particular there is a single $0\le a<d$
such that $i_m+a=d j_m$ for all m. The integers $j_m$ agree
modulo the corresponding g. By the generalized Chinese remainder
theorem choose $j\ge0$ agreeing with each $j_m$ modulo m and write
$Y=2^a y$. With
$$
     \Psi(t)=\prod_{u\in E}(t-u)
$$
we have $Y\equiv B^j x\pmod{\Psi(B)}$. To see this, $\Psi$
is the monic polynomial least common multiple of $t^m-1$
for $m\in I$, and has integer coefficients by its cyclotomic
factorization. Its evaluation at B is the integer least common
multiple of $B^m-1$. Indeed in both settings each subfamily has
gcd given by the gcd of its indices, by the Euclidean algorithm.
Inclusion-exclusion of the gcds computes the least common multiple,
as is seen separately on each prime valuation or root multiplicity.
Finally
$$
                  \Psi(B)\ge(B-1)^D>B^D/2.                    \tag{2}
$$

## 3. Many short relations

Set $n=\lfloor 9D/10\rfloor$ and $H=(3D)^{16}$. Seek integer
polynomial pairs R, S of degrees below n with coefficients of
absolute value at most H satisfying
$$
                 R(t)\equiv t^{j_m} S(t)\pmod{t^m-1}
                          \quad(m\in I).                       \tag{3}
$$
Taking remainders gives linear equations with entries in
$\{0,1,-1\}$. They have rank at most D over the rationals,
since over the complex numbers they just require
$R(u)=u^j S(u)$ for $u\in E$. Choose independent rows spanning
these equations.

Send the entire integer box $[0,H]^{2n}$ to its vector of row
values. Each row has at most $2nH+1$ possible values. Some fiber
contains at least
$$
          (H+1)^{2n}/(2nH+1)^D\ge (H+1)^{2n-17D/16}
$$
points, since $2nH+1\le 3D(H+1)$. Subtract one fixed point
in this fiber. The resulting pairs obey (3), have the required
coefficient bound and span a rational space of dimension
$$
                     k\ge 2n-17D/16 .                          \tag{4}
$$
Indeed projection to some k coordinates is injective on that
space and on each coordinate the translated box admits at most
$H+1$ values.

For every such pair $xR(B)-YS(B)$ is divisible by $\Psi(B)$,
by (3) and §2. Its absolute value is at most
$4H B^{n-1}B^{1+D/20}<B^D/2$. It vanishes by (2).
Consequently the determinant $R S'-R'S$ of any two such pairs
vanishes at B. Its coefficients have absolute value at most
$2nH^2<B$. Reducing successively modulo B forces **every**
coefficient to vanish. The bound H on each individual polynomial
also precludes vanishing at B except for the zero polynomial.

## 4. Why the resulting rational function is a power

Take a nonzero pair, cancel its polynomial gcd over the rationals
and write the result as $(A,C)$. Both entries are nonzero.
The determinant calculation shows that every pair in §3 has the
form $(P A,P C)$ for a polynomial P over the rationals, by
coprimality. Put $r=\max(\deg A,\deg C)$ and let G be the gcd of
all nonzero such multipliers P, of degree g. Then
$$
                r+g\le n-k\le 17D/16-n<D/4 .                  \tag{5}
$$
This follows by counting the dimension of the multiples of G
of degree below $n-r$.

For each $u\in E$ with $G(u)\ne0$, (3) now implies
$A(u)=u^j C(u)$. Since E consists of odd-order roots, squaring
permutes E. At least $D-2g$ distinct u therefore annihilate
$$
                  A(t^2)C(t)^2 - A(t)^2C(t^2).
$$
By (5) their number exceeds the degree bound $4r$. Thus
$F=A/C$ satisfies $F(t^2)=F(t)^2$ identically. If F had any
nonzero finite zero or pole then every iterated square root of it
would be another, impossible. Hence $F=c t^v$ with v integral,
and $c=c^2\ne0$ forces $c=1$. Evaluating the original nonzero pair
gives $2^a y/x=F(B)=B^v$, proving the claim.

## 5. Scale, sharpness and the ordinary orbit

Take $I$ to be any subset of the odd numbers through M with
$|I|\ge\delta M$ for fixed $\delta>0$. Then
$D\asymp_\delta M^2$. Here is an elementary lower bound.
The average of $m/\varphi(m)$ through M is bounded absolutely
by $\prod_p(1+1/(p(p-1)))$ by expanding the product over primes
dividing m and counting multiples. At least half of I therefore
have $m\gg_\delta M$ and $\varphi(m)\gg_\delta m$, on choosing
the constants small enough. Their primitive roots are disjoint.
The upper bound follows by adding the m.

Choose $d=\lceil80\log(3M)\rceil$. Taking
$M=\lceil C_\delta\sqrt{L/\log(2L)}\rceil$ for a large enough
constant gives $D\ge80$, $dD>20L$ and $d\ge40\log(3D)$,
adjusting for bounded L. The largest degree $dM$ has the stated
order. For a fixed x and sufficiently large L, $x<2^{d/2}$ too.
For the converse take $K=\lfloor\sqrt L\rfloor$ and
$$
                    y=1+2\prod_{k=1}^K (2^k-1).
$$
This is an odd nonpower of two of fewer than L bits for large L.
It passes all the indicated tests by reduction of exponents.

For the shortcut map T and a fixed positive start w, one can take
$L=1+\lfloor\log w\rfloor+n$ for the endpoint $y=T^n w$ since
$Tz\le2z$. With $x=1$ and I selected as above, agreement at the
tested degrees has a finite consequence. In fact,
agreement means $T^n w$ is a power of two, so at most $L-1$
additional steps suffice. If w reaches 1 by date n then agreement
is automatic. Moreover every counterexample has a discrepancy at
a proportion tending to one of the degrees $dm$ with odd m, $m\le M$,
if $M^2\log M/L\to\infty$. These comparisons use just the
cyclic congruences in (1), without enumerating field elements.

**What is missing.** A proof of convergence needs some date giving
the simultaneous agreement. A power of two at one date persists as
a power of two, but agreement at a single small degree need not
persist. The size theorem gives no distribution statement along an
infinite trajectory. In particular it does not prove the needed date.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
