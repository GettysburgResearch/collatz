# A norm bound on the missing modes of a cycle

**Explore · PROPOSED, unconditional.** Use the primitive positive
odd cycle and the notion of a frequency from
[Dilation](../Dilation.md), rotating the start so $x_0=M$ is the
minimum. Write
$$
 2^{a_i}x_{i+1}=3x_i+1,\quad A_i=\sum_{j<i}a_j,\quad
 B=A_n,\quad \Delta=B-n\log 3,\quad R=\max x_i/M.
$$
Logs are binary. Put $g=\gcd(n,B)$, $m=n/g$, $b=B/g$.
Use unnormalized cyclic Fourier coefficients
$\widehat y(k)=\sum_{i=0}^{n-1} y_i\zeta_n^{ki}$,
$\zeta_n=\exp(2\pi\mathrm{i}/n)$. We count frequencies of
the sequence of prime valuation vectors $v_i=(v_p(x_i))_{p>3}$,
equivalently the dimension of the span of its cyclic translates
as **vector sequences**. This need not be the rank of the
individual vectors.

## 1. Result

Assume $M>1$ and $0<\Delta<1$. The latter holds on all sufficiently
large primitive cycles by Dilation (5). Define a normalized clock
and the size of its Fourier support by
$$
         u_i=2^{A_i-Bi/n},\qquad
         s=\#\{k:\widehat u(k)\ne0\}.
$$
Let $r$ count those $s$ frequencies missing from $v$. Then
$$
      \boxed{\quad
        \frac{r}{s}\le
        \frac{\log(4R\sqrt8\, n/\sqrt s)}{\log(1/\Delta)} .
        \quad}                                                   \tag{1}
$$
In particular $v$ has at least $s-r$ frequencies. For $g=1$
we have $s=n$. For any $g$, with $c=\gcd(m,2)$,
$$
 s\ge m,\qquad
 s\ge\frac{m}{c}\left(1+\sum_{p^a\parallel g,\ p^a>2}\varphi(p^a)\right).
                                                                    \tag{2}
$$
The sum uses the full prime powers dividing $g$, omitting two itself. For a
prime power $g>1$ the stronger bound $s\ge m+(m/c)\varphi(g)$
holds, in particular $s\ge n/4$.

For example suppose a family has
$n=M^{1/2+o(1)}$, $R=M^{o(1)}$ and $M\to\infty$. Then
$\Delta\le n/(3M\ln2)$. For $g=1$ the valuation sequence
has at least $(1/2-o(1))n$ frequencies, and for prime-power
$g$ at least $(1/8-o(1))n$. No bound on the number of prime
divisors of $n$ is needed. More generally with $s=n^{1-o(1)}$
and $n=M^{\beta+o(1)}$, $0<\beta<2/3$, the same subpower
spread gives $r/s\le\beta/(2(1-\beta))+o(1)$.
These are restrictions in the stated regimes. Large spread or
longer periods can make (1) vacuous.

## 2. An exact zero of the correction

Put $e_i=\log(1+1/(3x_i))$. Then
$$
    a_i=\log 3+\log x_i-\log x_{i+1}+e_i,\qquad
    \sum_i e_i=\Delta.
$$
If $v$ misses $k$, it misses every conjugate frequency, since
the valuations are integers. Also $k\ne0$, since the states are
odd units at three greater than one. The scalar sequence
$\log x_i$ is a real linear combination of the valuation
coordinates, so it too vanishes at all these frequencies. Thus
$\widehat a(k)=\widehat e(k)$, and **every conjugate** of the
algebraic integer $\widehat a(k)$ has modulus at most
$\Delta<1$. A nonzero algebraic integer has nonzero integer
norm. Consequently both $\widehat a(k)$ and $\widehat e(k)$
are zero.

Writing $E_i=\sum_{j<i}e_j$ gives
$$
        u_i=(M/x_i)2^{E_i-i\Delta/n}.
$$
Thus $1/(2R)<u_i<2$, and $|u_i-M/x_i|\le\Delta$ by convexity
of $2^z$ on $[0,1]$. The elementary logarithm bounds give
$$
   0\le M/x_i-3M(\ln 2)e_i\le 1/(6M)\le\Delta,
$$
using $e_0\ge1/((3M+1)\ln2)$. For the Fourier coefficients
on the missing frequencies we can therefore replace $u$ by
$u-3M(\ln2)e$, bounded in magnitude by $2\Delta$.

## 3. All the nonzero evaluations together

Take $D=2^{1+\lceil\log R\rceil}\le4R$. Each $D u_i$ is an
algebraic integer since its $n$th power is a power of two with
nonnegative integer exponent. Now write
$$
      \widehat u(k)=P(\lambda_k),\quad
      P(z)=\sum_{i=0}^{n-1}2^{A_i}z^i,\qquad
      \lambda_k=2^{-B/n}\zeta_n^k .
$$
The $\lambda_k$ are the roots of $z^n-2^{-B}$. Thus the product
of $D P(\lambda_k)$ over all **nonzero** evaluations is
Galois invariant and integral. In particular
$$
                    \prod_{\widehat u(k)\ne0}|\widehat u(k)|
                         \ge D^{-s}.
$$
Conversely, divide $\widehat u(k)$ by $\Delta$ on the missing
frequencies only. The sum of squares of the modified magnitudes
is at most $8n^2$ by Parseval applied to $u$ and
$(u-3M(\ln2)e)/\Delta$. By the arithmetic and geometric mean
inequality the preceding product is at most
$(\sqrt8\,n/\sqrt s)^s\Delta^r$. This proves (1).

## 4. How many clock frequencies can vanish?

Let $d$ be the order of $\zeta_g^k$. The field
$K=\mathbb Q(\zeta_g^k)$ lies in $\mathbb Q(\lambda_k)$ since
$\lambda_k^m=2^{-b}\zeta_g^k$. Write
$j=[\mathbb Q(\lambda_k):K]$. Up to a root of unity the product
of the $j$ conjugates over $K$ is $2^{-bj/m}$. Hence this
positive radical belongs to a cyclotomic field, enlarging $K$
to include the root of unity if necessary.

A rational power $2^{a/h}$ in lowest terms with $h>0$ has
degree $h$, since Bézout gives $2^{1/h}\in\mathbb Q(2^{a/h})$
and $z^h-2$ is Eisenstein. For $h>2$ this real field misses a nonreal
conjugate and cannot be a subfield of an abelian Galois
extension of $\mathbb Q$. Thus $m\mid 2j$ by $\gcd(b,m)=1$.
A single active frequency with this $d$ gives at least
$(m/c)\varphi(d)$ active frequencies of the same order modulo
$g$, by conjugating $\lambda_k$. At $k=0$ the evaluation is
positive and the radical $2^{-b/m}$ already has degree $m$.
This gives all $m$ frequencies divisible by $g$.

The least period of $u$ is $n$. Any smaller period would give
a period of $a_i$ by taking the cyclic ratios. The corresponding
affine word has slope different from one, and its positive
integer power fixing $x_0$ forces the word itself to fix
$x_0$, contradicting primitivity. It follows that the active
orders $d$ modulo $g$ have least common multiple $g$.
Otherwise shifting by $m$ times that smaller common multiple
would be a period of $u$.

Assign each $p^a\parallel g$ with $p^a>2$ to one active
$d$ containing it. For each such $d$ the sum of the assigned
totients is at most their product, since each is at least two.
The product is at most $\varphi(d)$. Summing the degree bounds
and adding the $m$ frequencies of order one modulo $g$ proves
(2). For prime-power $g$ the active orders must include $g$
itself, giving the stronger bound in §1.

## 5. Finite controls

Run `python -B check_spectrum.py` here. The
[script](check_spectrum.py) checks the clock support,
integrality of the products in §3 and the order bounds in §4
by rational polynomial arithmetic. It uses 242 finite gap
words including 238 of least period. A further word of length
30 has least period 30 and exactly 20 active clock modes.
In successive five-step blocks use a pair $(1,2)$ or $(2,1)$
chosen with period two in the blocks, a second such pair
chosen with period three and a final gap two. This explains
how zeros can occur when $g=6$.

The finite controls use positive **rational** formal cycles
from affine closure. They neither produce additional ordinary
integer cycles nor verify the missing-mode estimate empirically.
