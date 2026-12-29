# Many rational Collatz cycles with control of their basins

**Explore · PROPOSED.** Consider the ordinary shortcut on positive
rationals with odd denominator. On the grid with denominator $b$,
in numerator coordinates this is
$$
 T_b(n)=\frac{3^e n+be}{2},\qquad e=n\bmod2,\qquad n=1,2,\ldots .
$$
Assume $\gcd(b,6)=1$. A cycle on unit numerators has exact reduced
denominator $b$ and is called primitive for $b$.

The main result below uses the elementary parity permutation and,
for the example of primorials, the prime number theorem in fixed
progressions. An additional logarithmic density bound in §4 uses
[PR #246, Transfer §1 (2)][transfer], a proposed estimate based on
Tao's character bound. For prior work see [Lagarias, Theorem 3.3][lag].
It already gives $b^{1-o(1)}$ primitive cycles with a logarithmic
period bound along a sequence of denominators. We use a different
criterion on $b$. It controls whole sets of launches and gives
cycles in almost every multiplicative coset for **every** sufficiently
large denominator in the family below. The period bound here can be
larger than logarithmic.

## 1. A family with almost all residue classes controlled

Write
$$
 \eta=\log_2 3,\qquad \theta=H_2(1/\eta)=0.9499555\ldots,\qquad
 L=|\langle 2,3\rangle\bmod b|,
$$
where $H_2$ is binary entropy in bits. Along any sequence with
$b\to\infty$ and $L=b^{o(1)}$, take a fixed
$1<\alpha<1/\theta$. The following hold.

* Outside at most $b^{\alpha\theta+o(1)}$ exceptional residues modulo $b$,
  **every** positive $n\le b^\alpha$ in the class reaches a cycle.
  Both preperiod and period are $b^{o(1)}$. The exceptional set
  can be taken to be a union of orbits of $\langle2,3\rangle$.
* All but a vanishing fraction of the unit cosets contain a
  primitive cycle of period $b^{o(1)}$. In particular there are at
  least $(1-o(1))\varphi(b)/L=b^{1-o(1)}$ distinct such cycles.
* With the additional estimate in §4, the upper logarithmic
  density of **all** escaping positive numerators, without a
  launch cutoff, is at most $b^{\theta-1+o(1)}$. This takes the
  upper density at fixed $b$ first.

Examples are the denominators $b=\prod_{5\le p\le z}p$ over primes,
for **all** large $z$. In fact the same results hold for every
divisor $b$ of this product with $\log b\ge c z$ for a fixed $c>0$.

## 2. Removing a short list of residue classes

We first allow arbitrary $b$ coprime to six. Set
$C=\lceil\log_2 b\rceil$ and $R=Cb$, taking $b$ large enough.
Take $2R\le X\le b^2$. For each $n\in[R,X]$ with
$k=\lfloor\log_2 n\rfloor$ call it bad if
$$
      T_b^i(n)\ge R\quad(0\le i\le k),\qquad T_b^k(n)\ge n/2 .
$$
A bad start has at least $(k-1)/\log_2(3+1/C)$ odd departures
in its first $k$ steps, by multiplying the step ratios.
The first $k$ parities are a permutation on each full $k$-bit
octave. Indeed the two lifts differing by $2^i$ have the
same first $i$ departures and their outputs differ by $3^j$,
where $j$ counts the odd departures among those $i$. This
is odd for every $j$, and the proof works for every odd $b$.
Thus a binomial tail bounds the number of bad starts on the
octave by $O(2^{\theta k})$. Here $1/C=O(1/k)$ on this range
and the entropy function has bounded derivative near $1/\eta$.
Sum over the octaves and discard the entire multiplicative orbit
of each bad residue. This costs at most
$$
                              O(L X^\theta)                       \tag{1}
$$
residues, including possible nonunits.

Modulo $b$ the shortcut step multiplies by $2^{-1}$ or $3/2$.
For a remaining class every launch up to $X$ reaches $[1,R)$
within $O((\log X)^2)$ steps. Indeed while the current value is
in $[R,X]$, either there is such an entry in the next $k$ steps
or after $k$ steps the value is strictly below half its old value.
The path need not stay below $X$ *inside* a block.

From $[1,R)$ the next state is less than $2R$. Hence the next
visit to $[1,R)$ takes at most $1+\lfloor\log_2(2R)\rfloor$ steps.
Only $CL$ states below $R$ are possible in the given orbit of
residues. A repetition follows, with the time to the first repeat
from the original launch bounded by
$$
                    O\big((\log X)^2+CL\log b\big).              \tag{2}
$$
In particular all such launches are eventually periodic.

Set $X=b^\alpha$. Every unit coset has $L$ elements and contains
a launch below $b$. The resulting cycles in distinct cosets are
disjoint and primitive. Now use $\varphi(b)=b^{1-o(1)}$, which
also follows by bounding $b/\varphi(b)$ by $2^{\omega(b)}$ and
using $\omega(b)=o(\log b)$ for the number of distinct prime
factors. This proves the first two claims. For a lower bound on
the period $p$ of a primitive cycle, if it has $d$ odd departures,
iteration modulo $b$ requires $b\mid 2^p-3^d$. Positivity of
the affine offset gives $2^p>3^d$, hence $p>\log_2 b$.

## 3. Why the examples work

Write $D(z)=\operatorname{lcm}_{5\le p\le z}(p-1)$ over primes.
We give the elementary consequence of the [prime number theorem
in fixed progressions][pnt] needed here,
$$
                          \log D(z)=o(z).                         \tag{3}
$$
Prime powers of exponent at least two contribute $O(\sqrt z\log z)$
to the logarithm even if one takes the largest power of every
prime up to $\sqrt z$. For fixed $\epsilon>0$ the first powers
of primes up to $\epsilon z$ cost $O(\epsilon z)$ by the prime
number theorem. A larger prime $q$ dividing $p-1$ must have
$p=kq+1$ for some $k\le1/\epsilon$.

For each fixed $k$, primes $q\le z$ with $kq+1$ also prime are
$o(z/\log z)$ in number. Indeed take any finite set of odd primes
$r$ not dividing $k$. Apart from finitely many exceptions, the
primes $q$ must avoid the residue $-1/k$ modulo each $r$.
Equidistribution in the reduced classes of their fixed product
gives an upper relative density of
$\prod_r (1-1/(r-1))$. Let the finite sets increase, using
divergence of the reciprocal prime sum. This proves the count.
Summing over the fixed list of $k$ and then taking $\epsilon$
arbitrarily small proves (3).

Both $2$ and $3$ have orders dividing $D(z)$ at every indicated
denominator by Fermat's theorem and squarefreeness. Thus
$L\le D(z)^2=\exp(o(z))$, as needed. The full product has
logarithm asymptotic to $z$ by the prime number theorem.

## 4. All launch heights, at the price of a density statement

For any $b$ as in §2 and any $\epsilon>0$ we claim
$$
 \limsup_{Y\to\infty}\frac1{\log Y}
       \sum_{\substack{1\le n\le Y\\ T_b^t(n)\to\infty}}\frac1n
  \ll_\epsilon L b^{\theta-1}(\log b)^\theta
                        + b^{\theta-1+\epsilon}.                  \tag{4}
$$
Use (1) with $X=2R$. The first term covers **all** launches
whose residues were discarded. In the remaining residue classes,
an escape never visits $[1,R)$.

Choose a fixed $\eta<\sigma<2$ so close to $\eta$ that
$H_2(1/\sigma)<\theta+\epsilon$. For large $b$ we have
$\log_2(3+1/C)<\sigma$. On any path confined to $[R,\infty)$,
start from its first odd state $y$. For the dates $B_i$ of
successive returns to an odd state,
$$
       B_i\le\log_2(y/R)+i\log_2(3+1/C).
$$
Take the last maximum of $B_i-\sigma i$ at $i=d$ and call the
state there $x$. Its own returns satisfy $B_i(x)<\sigma i$
for all $i\ge1$. Call these states origins. Their reciprocal
sum above $R$ is $O_\epsilon(R^{H_2(1/\sigma)-1})$. Indeed the
first $k$ departure bits contain at least $k/\sigma$ ones,
so this follows by counting on the $k$-bit octave as in §2.

The reversed $d$ gaps obey $A_i\ge\sigma i$, where
$A_i$ are their prefix sums. As in [Sides §2](Sides.md) we have
$$
 Z_d=\sum_{i=1}^d3^{i-1}2^{-A_i},\qquad
 Z_d\equiv x/b\pmod {3^d},\qquad y=2^{A_d}3^{-d}(x-bZ_d).
$$
On this barrier $Z_d$ is bounded by a constant depending on
$\sigma$, so $x-bZ_d\ge x/2$ for large $b$. Thus $y\le Y$
restricts $d$ to $O_\epsilon(1+\log Y)$, and for fixed $x,d$
the harmonic cost of all these odd launches is at most
$$
 \frac2x H_d(x/b),\qquad
 H_d(z)=3^d\Pr\big(Z_d\equiv z\pmod {3^d},\
                   A_i\ge\sigma i\ (1\le i\le d)\big),
$$
where the gaps now have independent probabilities $2^{-g}$,
$g\ge1$. The uniform bound $H_d(z)\ll_\sigma1$ proved below
finishes (4) after summing over $d$ and origins. Initial powers
of two multiply the harmonic cost by at most two.

### Uniform barrier estimate at the chosen slope

We give the slope adjustment to [Transfer §2][transfer].
For $h_n(z)=3^n\Pr(Z_n\equiv z\pmod{3^n})$ we use
$$
        \|h_n-h_{n-1}\|_{L^1(\mathbb Z_3)}\ll_A n^{-A}              \tag{5}
$$
for normalized Haar measure. This follows from [Transfer (2)][transfer]
by summing over the total and averaging the last trit.
Here $h_0=1$. This is the only analytic input for the barrier.

Choose $\eta/\sigma<\alpha'<\alpha''<1$ and let
$d'=\lfloor\alpha'n\rfloor$, $d=\lfloor\alpha''n\rfloor$.
For either $p=d',d$ and $m=n,n-1$, fix a prefix total $u=A_p$
on the barrier. An arbitrary nonnegative tail test $f$ on
$3^{m-p}$ residues, evaluated at $2^u(z-Z_p)/3^p$ on legal
prefixes, satisfies
$$
 \sum_{\text{such prefixes}} 3^p2^{-u}
           f\left(\frac{2^u(z-Z_p)}{3^p}\right)
      \le (C_\sigma+3^m2^{-u})\int f.                             \tag{6}
$$
Indeed each tail residue fixes $2^u Z_p$ modulo $3^m$,
in an interval of length $C_\sigma 2^u$. The numerators are
distinct at fixed total. In their sums of powers $2^{u-A_i}$
with odd coefficients $3^{i-1}$, compare the first differing
position from the low end. This proves (6), and its factor is
bounded by the choice of $\alpha'$.

In $H_m$ first relax the barrier after $d$. An extra path has
$A_j-A_{d'}<\sigma(j-d')$ for some $j>d$. Apply (6) at $d'$,
with the tail test the normalized trit probabilities restricted
to this latter event. Its mean is exponentially small by a
geometric lower tail. There are only $O(n)$ possible totals
since $A_{d'}<\sigma n$ on these paths.
For the relaxed difference $H_n-H_{n-1}$ apply (6) at $d$ to
$|h_{n-d}-h_{n-1-d}|$. The $O(n)$ totals up to $8n$ are paid
for by (5). Larger totals cost exponentially little even after
multiplying their probabilities by $3^n$, using
$\mathbb E(3/2)^{A_n}=3^n$. This gives summable sup norms for
the differences, proving the asserted uniform bound.

## 5. Scope for ordinary integers

The discarded classes in (1) are actual residue classes, with
no equidistribution assumption on the visits of a single orbit.
This is precisely why the result cannot be specialized to an
integer proof by taking a large denominator. Ordinary integers on
the grid have numerator zero modulo $b$, a singleton orbit of
residues. The bounds allow that entire class to be exceptional.
A further argument controlling this particular class is missing.

## 6. Finite return certificates

Run `python -X utf8 -B research/escape-dec29/check_denominators.py`.
It checks the return of **every** unit numerator below $4b$ to
that same range within 500 steps. It counts the resulting cycles
by the finite return map and replays one lap of each by ordinary
steps. These finite tests use the return argument of §2 directly,
with a different floor and cap than in the asymptotic proof.

| $b$ | $L$ | Unit cosets | Primitive cycles seen | Longest period seen | Longest first return |
|---:|---:|---:|---:|---:|---:|
| 5005 | 720 | 4 | 7 | 240 | 86 |
| 63973 | 648 | 72 | 242 | 288 | 197 |
| 85085 | 2880 | 16 | 23 | 492 | 123 |

The counts include exactly the primitive cycles meeting the
tested range. The computation places no restriction on cycles
wholly outside it and does not test the density assertion.

[lag]: https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf
[pnt]: https://www.math.tau.ac.il/~rudnick/courses/sieves2015/fixed%20progressions.pdf
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
