# No synchronized parity cancellation between distinct affine inputs

**Explore · PROPOSED.** The argument is elementary and independent of
the analytic laws for ordinary component labels. The positive shortcut
is $T(2u)=u$, $T(2u+1)=3u+2$. Extend the same formulas to integer
arguments when computing finite residue tables. Write
$$
 d_t(x)=(-1)^{T^t(x)},\qquad x_i(n)=3^{a_i}n+b_i
$$
with $a_i\ge0$ integers and $b_i$ arbitrary integers. Distinct inputs
mean distinct pairs $(a_i,b_i)$. For every finite set of distinct
inputs, the functions
$$
                          (t,n)\longmapsto d_t(x_i(n))              \tag{1}
$$
are linearly independent over the reals. One can discard any finite
set of dates. Equivalently, no fixed nonzero real filter kills **all**
the late parity tables. For each date the functions have period
$2^{t+1}$, so the test can also use arbitrarily large ordinary
positive n.

This is a joint statement in t and n. It would be false at a fixed t
without a bound on the addresses. [Labels](Labels.md) gives a
consequence for true component labels with an extra input.

## 1. A difference-module lemma

Let $K=\bigcup_{r\ge0}\mathbb Q(z^{1/3^r})$ with its two substitutions
$\sigma z=z^2$, $\tau z=z^{1/3}$, using compatible roots.
Suppose a K-vector space has commuting semilinear operators
$\sigma,\tau$ for these substitutions. Assume $\tau$ bijective and
$\sigma$ takes independent families to independent families over K.
If $U\ne0$ and
$$
                   U=\sigma U+z^{-1/3}\sigma\tau U,               \tag{2}
$$
then $U,\tau U,\tau^2 U,\ldots$ are linearly independent over K.

Indeed, otherwise take the least d with a relation
$\sum_{j=0}^d c_j\tau^j U=0$. We have $d\ge1$ and can normalize
$c_0=1$, since $\tau$ is bijective. Also $c_d\ne0$.
Substituting (2) gives a relation of length $d+2$ on
$\sigma\tau^j U$ whose first coefficient is 1 and last is
$z^{-1/3^{d+1}} c_d$. The first d vectors are independent. The
two relations obtained by applying $\sigma$ and $\sigma\tau$ to
the original relation are independent and therefore span the
relation space. Comparing both ends and then the middle gives
$$
 A=z^{-1/3^{d+1}}\frac{c_d}{\sigma\tau c_d},\qquad
 c_j-\sigma c_j=A\sigma\tau c_{j-1}-z^{-1/3^j}c_{j-1}
                          \quad(1\le j\le d).                    \tag{3}
$$

Write $m(h)$ for the pole order at zero, possibly negative, with
$m(z)=-1$ and $m(0)=-\infty$. Thus every finite value lies in
$\mathbb Z[1/3]$. Put $m_j=m(c_j)$ and $M=m(A)$. We have
$$
 M=3^{-d-1}+m_d/3,\qquad
 2m_j\le\max(M+2m_{j-1}/3,\ 3^{-j}+m_{j-1})\quad(m_j>0).
$$
The second estimate uses the unique leading pole on the left of
(3). Induction gives $m_j\le\max(M,1/3)$ for all j, starting at
$m_0=0$. Hence $M\ge1/3$ is impossible, since it would imply
$M\le1/9+M/3$. But $A=c_1-\sigma c_1+z^{-1/3}$ then requires
$m_1=1/6$ to cancel the pole of order $1/3$. That value is absent
from $\mathbb Z[1/3]$. This proves the lemma.

## 2. The finite Fourier rows

Take $\zeta_t=\exp(2\pi i/2^{t+1})$ and put
$$
                  U_t=\sum_{0\le r<2^{t+1}}d_t(r)\zeta_t^r.
$$
For $r\mapsto r+2^t$ the first t parities agree, and the t-th
iterates differ by $3^q$ for the common number q of odd departures.
Thus $d_t$ changes sign under this translation. In particular $U_t$
is twice its first half sum and is nonzero, since the minimal
polynomial of $\zeta_t$ over the rationals is $X^{2^t}+1$.

Use the product of $\mathbb Q(\zeta_t)$ modulo eventual equality
as a K-vector space. Evaluate z at $\zeta_t$, taking fractional
exponents with denominators powers of three by modular inversion
modulo $2^{t+1}$. This embeds K because a fixed nonzero polynomial
has only finitely many roots, and these primitive roots have orders
tending to infinity. The operator $\tau$ acts componentwise by
$\zeta_t\mapsto\zeta_t^{1/3}$, a field automorphism. Let $\sigma$
send a sequence at date $t-1$ to its inclusion at date t, disregarding
the initial term. These commute and induce the stated substitutions.

To verify the independence hypothesis on $\sigma$, every element
of K has the form $\sigma a+z\sigma b$ with $a,b\in K$. This follows
at each finite trit depth by separating the quadratic extension,
since $3^r$ is odd. At each $t\ge1$ the elements $1,\zeta_t$ are
independent over $\mathbb Q(\zeta_{t-1})$. A putative dependence
on $\sigma V_i$ therefore splits into two dependences on $V_i$,
one for the a coefficients and one for the b coefficients.

The even inputs to $U_t$ give $U_{t-1}$. For odd inputs $r=2v+1$
let $y=3v+2\bmod 2^t$. The change $v\mapsto y$ is a permutation,
and $r=(2y-1)/3\bmod 2^{t+1}$. This proves (2) for $U=(U_t)$.

A rational dependence among (1) on all late rows would yield
$$
                  \sum_i c_i z^{-b_i/3^{a_i}}\tau^{a_i}U=0
$$
by changing variables modulo $2^{t+1}$ in each Fourier sum.
This contradicts §1, since the monomials at each fixed $a_i$ have
distinct exponents. Rational independence suffices for real
independence. The integral row vectors of values on the finite
input list have full span over $\mathbb Q$, witnessed by a finite
minor with nonzero integer determinant.

## 3. What this method can and cannot change

The pole calculation works with any constant field. The Fourier
argument here uses characteristic zero, including the splitting
of a cyclotomic field extension. Also the parity process on the
complete binary residue tables has an exact odd-branch substitution
because multiplication by three there is invertible. Applying (2)
directly to $\sum_{n\ge1}f(n)z^n$ for an ordinary component label
would drop a trit restriction. The odd preimage $(2y-1)/3$ of an
ordinary y exists only on $y\equiv2\bmod3$. This step needs separate
work to obtain an ordinary theorem.

## 4. An explicit window of dates

There is a finite version. Take $D\ge\max_i a_i$, and take $H\ge0$
with $|b_i|/3^{a_i}\le H$ on the input list. Every integer $L$ with
$$
                    2^L> 2\cdot 3^D 6^D(H+1)                     \tag{4}
$$
suffices for full column rank on **just the dates**
$L,L+1,\ldots,L+D$, using complete periods at these dates.

Here are details avoiding any asymptotic specialization of a
variable-coefficient relation. Start with a nonzero rational relation
on those rows, Fourier transform as in §2, and remove a common
$\tau^k$ if necessary. We obtain a relation on
$U,\ldots,\tau^d U$ with both end coefficients nonzero as Laurent
polynomials $P_j$ in $z^{1/3^D}$. The exponents in z have absolute
value at most $H$ before removing any common $\tau^k$, and at most
$3^k H$ after removal. This costs k of the D possible reductions
in order. Likewise one may discard missing high indices without
any cost in exponent size.

For a current order $d>0$ and exponent bound B, substitute (2)
and subtract the two shifted relations, clearing denominators.
Writing $P_{-1}=P_{d+1}=0$, the resulting polynomial coefficients
on $\sigma\tau^j U$ for $1\le j\le d$ are
$$
 \begin{split}
 R_j={}&(P_j+z^{-1/3^j}P_{j-1})(\sigma P_0)(\sigma\tau P_d)\\
       &-P_0(\sigma\tau P_d)(\sigma P_j)
        -z^{-1/3^{d+1}}P_d(\sigma P_0)(\sigma\tau P_{j-1}).
 \end{split}
$$
Both end coefficients vanish. These relations hold from one date
later through the previous last date. If all $R_j$ vanished
identically as polynomials, dividing in K would give (3) for
$c_j=P_j/P_0$ and the same contradiction by pole orders.
No nonvanishing of a divisor at an individual date is required.

All exponents are in $3^{-D-1}\mathbb Z$, of absolute value at most
$11B/3+1$. Split each $R_j=\sigma A_j+z\sigma B_j$ by the parity
of its exponent numerator. This halves exponents after possibly
subtracting 1. Both rows give relations on $\tau^j U$ from the
original first date through one date before the original last date.
At least one is nonzero as a polynomial row. Apply $\tau^{-1}$ to it.
The new order is at most $d-1$, the exponent lattice is back inside
$3^{-D}\mathbb Z$, and the new exponent bound is $11B/2+3$.
The bound plus one increases by a factor of at most six per reduction,
also allowing any extra removals of initial zero coefficients as
above, each charged to an additional unit of order.

By date L we therefore obtain $P U_L=0$ after evaluation, for a
nonzero Laurent polynomial in $z^{1/3^D}$ with exponent span in that
variable at most $2\cdot 3^D 6^D(H+1)$. Multiplying by a monomial
gives a polynomial of degree below $2^L$. This contradicts the
minimal polynomial and $U_L\ne0$. As before the argument for rational
relations suffices for real rank.
