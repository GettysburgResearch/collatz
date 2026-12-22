# Extra divisibility away from two and three

**PROPOSED written argument.** This strengthens the criterion in
[RAMPS](RAMPS.md), with the same shortcut map, binary blocks and
notation. The idea of using additional valuations arose from
[Anthropic note 191](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000191-matrix-mortality-undecidable).
Here the extra primes come from the determinant as a polynomial.
The cyclotomic method for Hankel determinants is classical. See
[Krattenthaler, Rochev, Väänänen and Zudilin, §4](https://arxiv.org/abs/0812.2921),
and the broader subject in
[Rochev, Izvestiya 75 (2011)](https://doi.org/10.1070/IM2011v075n01ABEH002531).
We do not claim priority for the general series method. The
comparison here is to the Collatz threshold of
[rStation 70](https://rstation.ai/problems/collatz/papers/70).
The proof below derives the multiplicities directly.

## 1. A stronger range

Suppose $A>0$, $d\ge1$. Put $g=\max(S,A\gamma)$ and
$$
 c_d=\frac1{\pi^2}\sum_{k\ge1}
         \frac1{(k+d\lceil k/2\rceil)^2}.
$$
For the same cut $N$ as (3) of RAMPS, the claim is
$$
  h(x)\ \ge\ (\Delta+g c_d)N^2-O\big(L N\log^3(2N)\big).          \tag{1}
$$
All constants in the error are absolute. Thus, for a fixed pattern,
$\Delta+g c_d>0$ rules out even a rational with odd denominator
realizing its infinite continuation. This also applies after a
finite prefix change, since the forward and inverse branches preserve
odd-denominator rationals with their specified parities. The estimate
holds for changing words as well. For instance for fixed $d$ it gives
a positive multiple of $S K^2$ at large $K$ if
$\Delta+g c_d\ge\epsilon S$ and $L\log^3(2K)=o(SK)$, on choosing
the largest cut below $K/(2+1/d)$.

For $d=3$ and $A\gamma\ge S$ the threshold on $S/A$ changes from
about $1.14034$ to $1.10852$. A concrete case gained is
$$
   \prod_{k\ge1} (111111)^k (111110)^k (011111)^k .
$$
All three periodic words differ, $S=18$, $A=16$ and there are
no connectors. In this case $\Delta<0<\Delta+g c_3$. Just the
first two summands of $c_3$ give a sufficient bound for the second
sign. Indeed $c_3>(1/16+1/25)/10$ by $\pi^2<10$. Substitution
with $19/12<\log_2 3<27/17$ proves the two signs by rational
arithmetic. A rotation of the pattern or an ordinary trajectory
entering this tail is excluded as well.

For $d=3$ nearer the all-ones density the new sign can still fail.
Nothing here excludes arbitrary parity words.

## 2. A polynomial divisor

Introduce indeterminates $X,Y,a_i,z_i$ for $1\le i\le d$ and define
$$
 W_0=Y,\qquad W_n=X^n\left(W_{n-1}-\sum_i a_i z_i^n\right)
                 \quad(n\ge1),\qquad
 H=\det(W_{1+i+j})_{0\le i,j<N}.
$$
These are polynomials over the integers. The substitution
$X=Q$, $Y=x-p_1$, $a_i=\alpha_i$ and the actual $z_i$ gives
$H_N(x)$ by RAMPS (4). For every $l\ge1$ write
$$
 e_l=\sum_{k\ge1}\big(N-l(k+d\lceil k/2\rceil)\big)_+ .
$$
Only finitely many $e_l$ are positive. We claim
$$
                \prod_{l\ge1}\Phi_l(X)^{e_l}\quad\mid\quad H      \tag{2}
$$
over the integer polynomial ring, where $\Phi_l$ is the cyclotomic
polynomial of order $l$.

### Expansions at a root of unity

Fix a primitive $l$th root $\zeta$ and set $X=\zeta\exp(t)$ formally.
Work over the field of rational functions of the other indeterminates
over $\mathbb C$. The homogeneous recurrence has solution
$$
 X^{b(n+1)}=\zeta^{b(n+1)}\exp(b(n+1)t).
$$
The factor $\zeta^{b(n+1)}$ is a sum of at most $l$ geometric
sequences $\rho^n$. Indeed its shift by $l$ multiplies it by
$\zeta^{b(l+1)}$, independent of $n$. Divide by any geometric
sequence with that shift, and use the finite Fourier expansion
of a periodic sequence. The $t^j$ coefficient is therefore a sum
of these exponentials times polynomials in $n$ of degree at most $2j$.

For the $i$th forcing term there is a particular solution of the
form $z_i^n\sum_{j\ge0}t^j P_{j,n\bmod l}(n)$ with each polynomial
of degree at most $j$. To see this, omit the subscript $i$ on $z,a$.
In degree $j$ the left-hand operator on the $l$ polynomials is
$$
 (\mathcal L P)_r(n)=P_r(n)-z^{-1}\zeta^r P_{r-1}(n-1).
$$
All indices $r$ are cyclic. The right side has degree at most $j$
by induction, since multiplication by the $t^h$ coefficient of
$\exp(nt)$ costs degree $h$. The operator is invertible on
polynomials of degree at most $j$. A kernel vector would satisfy
$P_r(n)=z^{-l}\zeta^{b(l+1)}P_r(n-l)$, impossible by its leading
coefficient unless zero. This uses **generic** $z$. No such
nonresonance hypothesis is imposed on the physical words because
we prove a polynomial identity before specializing. Fourier expansion
in $r$ uses at most $l$ bases $\rho=z\zeta^u$ for this forcing.

Adding the $d$ particular solutions and an appropriate scalar formal
series times the homogeneous solution matches $W_0$. Consequently
$W_n$ is a sum of contributions from $l$ homogeneous bases and $dl$
forcing bases. In degree $j$ each base contributes $\rho^n$ times
a polynomial of degree at most $2j$ or $j$, respectively.

### Counting on both sides of the determinant

Replace $t$ by $u^2$ and work modulo an arbitrarily high power of
$u$ so all expansions are finite. For a given base, a monomial in
the matrix entries of order $t^j$ is proportional to
$\rho^{i+k} i^a k^b$ in row $i$, column $k$, with
$a+b\le 2j$ for a homogeneous base and $a+b\le j$ for a forcing
base. Thus the matrix factors as $V D C D V^{\mathsf T}$, where

* the columns of $V$ are $(\rho^i i^a)_{i<N}$, indexed by base and
  nonnegative degree $a$, up to the truncation,
* $D$ is diagonal with $u^a$ for homogeneous columns, $u^{2a}$
  for forcing columns,
* $C$ has power series entries with no negative exponents.
  The monomial just described leaves $u^{2j-a-b}$ or
  $u^{2j-2a-2b}$ after the two diagonal factors are removed.

Each side of a nonzero Cauchy–Binet term uses $N$ distinct column
indices. The sum of the $N$ least available exponents on either
diagonal is at least $e_l$. Indeed fewer than $k$ powers of $u$
occur in $lk+dl\lceil k/2\rceil$ columns in the untruncated list.
Summing the number selected with exponent at least $k$ gives
exactly the displayed lower bound. The determinant has order at
least $2e_l$ in $u$, hence at least $e_l$ in $t$. The change of
variable from $X-\zeta$ to $t$ has nonzero derivative. This proves
the multiplicity at each root. Division by the product of monic
polynomials in (2) leaves an integer polynomial by long division.
The quotient remains homogeneous of degree $N$ in $Y,a_1,\ldots,a_d$.

## 3. Evaluating the divisor

For positive coprime integers $P=3^A$, $B=2^S$ let
$\Phi_l(P,B)=B^{\varphi(l)}\Phi_l(P/B)$. This integer is prime
to six, since $A,S$ are positive and the constant coefficient of
$\Phi_l$ is $\pm1$. Hence at primes other than 2 and 3 the product
$$
                   D_N=\prod_l|\Phi_l(P,B)|^{e_l}
$$
contributes its **entire** logarithm to the lower bound of RAMPS §3
with exactly the same denominator allowance. In detail $Q,z_i$ have
no denominators at those primes and all of $Y,a_i$ have a common
denominator there given by the source denominator times the product
of pin denominators. The quotient in (2) needs at most the $N$th
power of that allowance, by homogeneity. This argument needs no
coprimality between different cyclotomic values.

Write $r=\min(P,B)/\max(P,B)$, which lies strictly between zero and
one. For $l>1$, Möbius inversion gives
$$
 \log_2|\Phi_l(P,B)|-g\varphi(l)=
       \sum_{b\mid l}\mu(l/b)\log_2\frac{1-r^b}{1-r}.
$$
The absolute error is at most $\tau(l)\log_2 l$, using the number
$\tau(l)$ of positive divisors. For $l=1$ the error is at most $g$,
since $|P-B|\ge1$. As $e_l\le N^2/l$, summing costs
$O(gN^2+N^2\log^3(2N))$, using
$\sum_{l\le N}\tau(l)/l\le(\sum_{j\le N}1/j)^2$.

Finally
$$
       \sum_{l\ge1}\varphi(l)e_l
              =c_dN^3+O(N^2\log^2(2N)).
$$
Indeed $\sum_{l\le T}\varphi(l)=3T^2/\pi^2+O(T\log(2T))$
by inserting $\varphi(l)=l\sum_{b\mid l}\mu(b)/b$ and summing
the first integers, using $\sum \mu(b)/b^2=6/\pi^2$.
For $a=k+d\lceil k/2\rceil\le N$, integrate this estimate
from $0$ to $N/a$ and multiply by $a$ to evaluate
$\sum_l\varphi(l)(N-la)_+$ as
$N^3/(\pi^2 a^2)+O(N^2\log(2N)/a)$. The distinct increasing $a$
give the stated error including $a>N$. It follows that
$\log_2 D_N=g c_d N^3+O(LN^2\log^3(2N))$.
Add this to RAMPS §4 before dividing by $N$ to obtain (1).

[Exact replay](check_cyclotomic.py) tests specialized polynomial
division and the numerical sign change. The truncations used for
finite checking are independent of the all-orders proof above.

