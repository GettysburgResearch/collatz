# A quadratic-length test directly on the integer heights

**PROPOSED written theorem.** Let \(x_t=T^t x_0\) for a positive
integer \(x_0\), with \(T(2v)=v,\ T(2v+1)=3v+2\). Suppose a
polynomial p of degree \(r\ge1\) over the rationals satisfies
\[
      (p(E)x)_t=0\quad (0\le t\le N-r),\qquad E x_t=x_{t+1}.
\]
Suppose also that
\[
         \boxed{\qquad N\ge(r+1)(r+2)/2,\qquad
                       2^N>(x_0+1)10^r.\qquad}                    \tag{1}
\]
If j is the order of p at zero then \(j<r\), and the **actual**
integer trajectory is periodic from \(x_j\) with primitive period
\(h\le 2^{r-j}\). In particular every escaping orbit has rational
linear complexity at least \((1-o(1))\sqrt{2N}\) on its first N
steps, read directly from the unscaled heights.

In addition, if distinct primes \(u,v\) divide h, the recurrence
after shifting by j must contain a cyclotomic factor whose order
is divisible by **both** full prime powers \(u^{\nu_u(h)}\)
and \(v^{\nu_v(h)}\). When h has one or two distinct prime factors
the primitive h-th factor is compulsory.

The Noetherian argument in the earlier
[finite-dimensional rational dynamics note](https://github.com/GettysburgResearch/collatz/blob/966ddadb86240ac3c2cecf551bb682738d11f03b/research/astra-full-proof-20261125/global/README.md)
rules out a fixed-order model on a whole escape. Here r can
grow, the test uses only a finite word, and the constant in (1)
is explicit. The closely related
[quadratic extension test](QUADRATIC_EXTENSION.md) uses a
different input consisting of cumulative powers of three. For the
raw heights the extended sequence initially need only be rational.
The exclusion of all nonperiodic rational modes is the extra step.

## 1. Extending the two affine branches

By positivity \(j<r\). Restart at \(y_0=x_j\) and remove \(X^j\)
from p. Write \(d=r-j\), \(L=N-j\). We have
\[
      L\ge (d+1)(d+2)/2,\qquad 2^L>(y_0+1)10^d,
\]
since \(y_0+1\le (3/2)^j(x_0+1)\). Continue \(y_0,\ldots,y_L\)
over the rationals using the remaining polynomial. Its nonzero
constant term makes the shift on the state vectors
\(s_t=(y_t,\ldots,y_{t+d-1})\) invertible.

The identity
\[
           (2y_{t+1}-y_t)(2y_{t+1}-3y_t-1)=0                     \tag{2}
\]
holds for \(0\le t<L\). Adjoin a constant 1 to the state vector.
Its pair products with repetition evolve by a fixed matrix of size
\((d+1)(d+2)/2\). The left side of (2) is a linear functional of
these products, so Cayley–Hamilton extends (2) to every \(t\ge0\).
The extension stays positive and hence the two alternatives are
disjoint.

### A finite branching argument

From each state \(s_t\) record its infinite future choices in (2).
There are at most \(2^d\) different records. Indeed, take any finite
set of states with pairwise different records. If its affine span
has dimension b, it has at most \(2^b\) members. For the induction,
a singleton is immediate. Otherwise split at the first choice where
the records differ. Each side lies on an affine hyperplane given
by the corresponding branch equation at that time. This is affine
in the original state vector because of the recurrence. Neither
hyperplane contains the whole set by positivity and disjointness.
The affine dimension therefore drops on each side, proving the bound.

A repetition of future choices now gives an eventually periodic
branch word of period \(H\le2^d\). In fact the same branches apply
from date zero. For a fixed residue modulo H the prescribed affine
branch equation is a linear functional on the state with a constant
adjoined. On that progression the state evolves by an invertible
matrix and the functional vanishes on a tail. Its characteristic
recurrence has nonzero constant coefficient, so the vanishing
propagates backwards. This works for every residue.

## 2. Excluding the nonperiodic rational modes

If the second branch occurs w times per H steps, then
\[
       y_{t+H}=(3^w/2^H)y_t+c_{t\bmod H}
\]
by affine composition. Thus the monic minimal annihilator P over
the rationals divides both the shifted recurrence and
\[
                      (X^H-1)(X^H-3^w/2^H).
\]
The displayed factors are coprime. Write \(P=P_0P_1\) with
\(P_0\mid X^H-1\), \(P_1\mid X^H-3^w/2^H\), both monic,
of degrees a and b. By Gauss's lemma \(P_0\) is integral and
\[
                      B(Z)=2^bP_1(Z/2)
\]
is an integral monic divisor of \(Z^H-3^w\), hence has odd
constant term.

Suppose \(b\ge1\). The sequence \(z=P_0(E)y\) is integral
up to and including date \(L-a\). It satisfies
\[
                B_0 z_t=-\sum_{i=1}^b B_i 2^i z_{t+i}.            \tag{3}
\]
For \(0\le t\le L-a\), backwards induction yields
\[
                     2^{\max(0,L-a-b+1-t)}\mid z_t .
\]
Indeed in every nontrivial case \(t+b\le L-a\), and each term
on the right of (3) has the claimed divisibility. Cancel the odd
constant. For \(0\le t<b\) we have
\[
       |z_t|\le(y_0+1)(3/2)^t(5/2)^a
               \le(y_0+1)(5/2)^d<2^{L-2d}.
\]
Here the roots of \(P_0\) all have modulus one, and the actual
known heights satisfy \(y_i+1\le(y_0+1)(3/2)^i\).
For these first b entries the exponent in the divisibility is
at least \(L-2d\). Hence they vanish, and the recurrence forces
all of z to vanish. This contradicts minimality.

Therefore \(P=P_0\), so \(y_{t+H}=y_t\). The entire extension
is integral by its monic integral recurrence, since its initial
entries are integers. In (2), integrality now forces the correct
parity at every step. Thus the original trajectory is periodic
from \(x_j\) as asserted.

## 3. A restriction on the period factors

Here is a two-date observation on the shortcut map. For positive
integers \(a,b,c,d\), suppose
\[
                  a+b=c+d,\qquad Ta+Tb=Tc+Td .
\]
Either the two unordered pairs agree, or all four entries have
the same parity. Indeed if the common sum is odd, twice the sum
of the images is the common sum plus twice the odd member plus
one, identifying both members. If the sum is even, the two
possibilities for twice the image sum are the common sum and
three times that sum plus two, so both pairs use the same branch.

On a primitive cycle of period h, the polynomial
\[
                      (X^i-1)(X^k-1)                              \tag{4}
\]
cannot annihilate the heights for \(0<i,k<h\). Otherwise the
pairs at dates \(t,t+i+k\) and \(t+i,t+k\) have the same sum
for every t. They are different by primitivity. The observation
forces the entries at \(t,t+i\) to have the same parity for all t.
The difference at those dates is then divisible by every power
of two, by iterating the common branch and using coprimality
with three. This contradicts distinctness.

The minimal annihilator divides \(X^h-1\), a product of distinct
cyclotomic polynomials. Taking \(i=h/u,\ k=h/v\), if every
cyclotomic order d present omitted the full power of u or of v,
then each d would divide at least one of i and k. This would
give (4), impossible. Use \(i=k=h/u\) for a single prime.
In particular, writing \(\varphi\) for Euler's totient, when
there are two or more primes one gets
\[
            r-j\ \ge\ \max_{u,v}
             \varphi(u^{\nu_u(h)})\varphi(v^{\nu_v(h)}),
\]
with the maximum over distinct prime divisors. The argument applies
to the minimal recurrence of any positive shortcut cycle even
without the finite test.

**First gap.** No bound making (1) applicable to every orbit is
known here. The pairwise restrictions in Section 3 permit periods
with many small prime divisors and do not exclude nontrivial cycles.

## Finite controls

Run `lean -DwarningAsError=true HeightRecurrence.lean` and
`python3 -B check_height_recurrence.py`. The Lean checks use
Lean 4.36.0 and Std. Linear algebra, affine dimension and the
cyclotomic argument above are written proofs.
