# Exact poles of the ancestor counts

**Explore · PROPOSED written proof.** This is about ordinary positive
integers, with no analytic mixing hypothesis. The transfer equation and
the use of a difference of adjacent trit depths are suggested by
[POLES §1][prior], which concerns a rational specialization.
Here the time variable remains indeterminate. We determine the
**reduced** denominator at every depth, including when the source
is restricted to one prescribed ternary class. This does not give
the reduced denominator after substituting a rational value.

## 1. The result

On odd $x>0$ use
$$
       g(x)=v_2(3x+1),\qquad Sx=(3x+1)/2^{g(x)},\qquad
       B_d(x)=\sum_{j=0}^{d-1}g(S^j x).
$$
For the shortcut map, which halves evens and sends odd $x$ to
$(3x+1)/2$, this is a path with $d$ odd departures and $B_d(x)$
total steps ending at the next odd integer. Take any odd $y>0$,
$3\nmid y$, and integers $d\ge1$, $r\ge0$, $a\bmod 3^r$. Put
$$
  c_d^{r,a}(n,y)
    =\#\{x>0\text{ odd}: S^d x=y,\ B_d(x)=n,\ x\equiv a\bmod3^r\}.
$$
We do not require a first visit. Set $q_j=2\cdot3^{j-1}$ for $j\ge1$.
Then the generating function is
$$
 \boxed{\displaystyle
  F_d^{r,a}(y;z)=\sum_{n\ge0}c_d^{r,a}(n,y)z^n
       =\frac{P_d^{r,a}(y;z)}{(1-z)^{d-1}(1-z^{q_{d+r}})} ,}     \tag{1}
$$
with a polynomial in $\mathbb Z[z]$, of degree at most the denominator
degree, having **no common factor** with the denominator. More precisely
$$
 P_d^{r,a}(y;1)=1,\qquad
 P_d^{r,a}(y;-1)\equiv
 \begin{cases}y&d=1,\\ (-1)^d y&d\ge2\end{cases}\pmod3.           \tag{2}
$$

Consequently for all $n\ge1$ the count is a polynomial of degree $d-1$
in $n$ plus a bounded periodic function. The leading coefficient of
the polynomial, when the periodic part has mean zero, is
$1/(q_{d+r}(d-1)!)$. The least period of the fluctuation is exactly
$q_{d+r}$. Every nonconstant Fourier mode on that period occurs.
Moreover
$$
   c_d^{r,a}(n,y)-3^{-r}c_d^{0,0}(n,y)
       \quad\text{is purely periodic in }n\ge1 .                \tag{3}
$$
Its period divides $q_{d+r}$ and is equal to this when $r>0$.
In particular the absolute discrepancy in equidistribution among
the $3^r$ source classes is bounded independently of $n$ and $y$
at fixed $d,r$. No uniform bound in the depths is claimed.

The same full denominator and exact period in (1) hold for the union
of any set of source classes of cardinality prime to three. One can
in particular require the original odd $x$ to be a ternary unit.
All the statements are about arbitrary fixed targets, whether on
cycles, escaping or eventually reaching 1.

## 2. Transfer and projection

A backward odd step of gap $g\ge1$ must have predecessor
$(2^g y-1)/3$. Whenever integral, this is positive and odd and the
forward valuation is exactly $g$. Thus there is one start per
admissible word of gaps. For $G_i=g_1+\cdots+g_i$ in backward order,
admissibility including the source restriction is equivalent to
$$
            y\equiv\sum_{i=1}^d3^{i-1}2^{-G_i}
                     +3^d 2^{-G_d} a\pmod{3^{d+r}} .             \tag{4}
$$
Inverting the first gap reduces the congruence by one trit,
which proves sufficiency as well as necessity. Different words
give different starts by the deterministic forward valuations.
Interpret $F$ on all classes modulo $3^{d+r}$, using a positive odd
representative, with value zero on nonunits at $d\ge1$.
Allow $F_0^{r,a}(y;z)=\mathbf1_{y\equiv a\bmod3^r}$.

Define $U f(y)=f(2y)$ and
$J f(y)=\mathbf1_{2y\equiv1\bmod3}f((2y-1)/3)$, with the argument
of $f$ in $J$ taken one trit lower. Removing one power of two from
the first gap gives
$$
       (1-zU)F_d^{r,a}=z J F_{d-1}^{r,a}.                         \tag{5}
$$
This gives rational functions bounded at infinity by induction,
since $U$ is invertible. For the sum $\mathcal L$ over the three
lifts of a class one trit lower, (4) gives
$$
 \begin{aligned}
 \mathcal L F_d^{0,0}&=\frac{z}{1-z}F_{d-1}^{0,0} &&(d\ge1),\\
 \mathcal L F_d^{r,a}&=F_d^{r-1,\bar a} &&(r\ge1),
 \end{aligned}                                                   \tag{6}
$$
where $\bar a$ is the projected source. In the first line, dropping
one trit leaves the final gap free. In the second, it drops one
source trit instead.

On units at depth $j\ge2$ the permutation $U^{q_{j-1}}$ cycles the
three lifts of each class. This follows from
$v_3(4^{3^i}-1)=i+1$, by binomial induction. For unit-supported
tables of zero lift sum this gives
$$
            (1+U^{q_{j-1}}+U^{2q_{j-1}})f=0 .
$$
Hence on these tables $(1-zU)^{-1}$ needs only the denominator
$$
      D_j(z)=1+z^{q_{j-1}}+z^{2q_{j-1}}
             =\frac{1-z^{q_j}}{1-z^{q_{j-1}}}.                    \tag{7}
$$
For example, expand the first $q_{j-1}$ powers of $zU$ and then
invert $1-z^{q_{j-1}}U^{q_{j-1}}$ using the displayed quadratic.
This subspace is $U$-invariant, so if the left side of (5) comes
from a table in it, the right side also lies in it.

### No source restriction

Suppress the superscript $0,0$. At $d=1$ the numerator in (1) is
$z^2$ for $y\equiv1\bmod3$ and $z$ for $y\equiv2\bmod3$.
Subtract the lift mean, writing
$$
          H_d=F_d-\frac{z}{3(1-z)} F_{d-1}.
$$
For $d\ge2$, $H_d$ is supported on units, has zero lift sum and
satisfies $(1-zU)H_d=zJH_{d-1}$. The base $H_1$ has denominator
dividing $1-z^2$. By (7), $H_d$ has denominator dividing
$1-z^{q_d}$ at every depth. Iterating the subtraction proves the
denominator upper bound in (1). The normalized numerator is integral
because the series has integral coefficients and the multiplier is
an integer polynomial. Its degree bound follows from boundedness at
infinity. Since $H_d$ has at most a simple pole at 1, for $d\ge2$
the normalized numerator at 1 is
$D_d(1)P_{d-1}(y;1)/3=P_{d-1}(y;1)$. Thus the value is 1 at every
depth.

### One source class

For $r\ge1$ take
$$
            H_d^{r,a}=F_d^{r,a}-\tfrac13 F_d^{r-1,\bar a}.
$$
Starting at $d=0$ with a constant polynomial in $z$, (5)–(7)
give the denominator bound
$$
          \prod_{j=r+1}^{r+d}D_j(z)
                   =\frac{1-z^{q_{r+d}}}{1-z^{q_r}}              \tag{8}
$$
for this difference. At each application of (7) the depth is at
least two and $d\ge1$, so the unit support condition holds.
The right side of (8) is nonzero at both $1$ and $-1$. This proves
the upper bound and integrality in (1) also at $r>0$. At either
sign the normalized numerator is exactly the one at the previous
source depth, since the factor $D_{d+r}(\pm1)=3$ cancels the
one third in the lift mean. Iterating (8) also proves (3) by
partial fractions. A possible constant polynomial at infinity
contributes only at $n=0$.

## 3. The sign at minus one

It remains to take $r=0$. Put $b_d(y)=P_d(y;-1)$, including value
zero on nonunits. For $d\ge2$, multiplying (5) and (6) by the
denominators gives
$$
 \begin{split}
 b_d(y)+b_d(2y)&=-6\,J b_{d-1}(y),\\
 \mathcal L b_d(y)&=-3 b_{d-1}(y).
 \end{split}                                                    \tag{9}
$$
The first identity makes $b_d(y)\equiv c_d y\bmod3$ on every
class for some $c_d$, since $2$ generates the units. The assertion
holds at $d=1$ too. At $d=2$, $F_2(1;z)$ has numerator
$z^4+z^5$ over $(1-z^2)(1-z^6)$ by direct inversion. Thus
$P_2(1;z)=z^4$ and $c_2=1$.

For $d\ge3$ we have
$$
                    b_d(2^{q_{d-1}}y)\equiv b_d(y)\pmod9.        \tag{10}
$$
Iterate the first equation of (9) for $q_{d-1}$ steps. This is a
multiple of six. In each six consecutive powers of two times a
unit, three arguments are active for $J$ and have the same sign
in the alternating sum. Their reduced arguments after applying
$(2y-1)/3$ run through $0,1,2\bmod3$, because doubling cycles the
six units modulo nine. The sum of the three $b_{d-1}$ is zero
modulo three. With the factor six this proves (10).
Consequently each lift triple is constant modulo nine. The second
line of (9) now gives $b_d(y)\equiv-b_{d-1}(y)\bmod3$, as required.

## 4. No canceled frequencies

Any root of $1-z^{q_{d+r}}$ is $1,-1$, or has order $3^j$ or
$2\cdot3^j$ with $1\le j<d+r$. In the latter cases the minimal
polynomial is $1+z^{3^{j-1}}+z^{2\cdot3^{j-1}}$ or that polynomial
at $-z$. Its value at the appropriate sign is 3. If it divided
the integer numerator, (2) would fail. This proves coprimality
and proves the same assertion for a union of source classes when
their number is prime to three, by adding (2).
Partial fractions now give the assertions in §1. The polynomial
part in $n$ comes from the order-$d$ pole at 1. The other poles
are simple and all their residues are nonzero. In (3), the lower
source-depth term cannot cancel a primitive $q_{d+r}$ pole when
$r>0$.

## Replay and boundary

Run `python -X utf8 -B research/escape-dec29/check_period.py`.
The script generates (5) through $d+r=5$ for all unit targets and
all source classes. It checks the polynomial cutoff on lengths
through 332, the two signs and the periodicity of each source
difference. For $d+r\le3$, it also enumerates the gap compositions
through length 10 and applies the actual forward odd steps to
each reconstructed start.

The proof places no small bound on the periodic term as $d$ or $r$
increases. In particular, it does not supply a good discrepancy
estimate in a moving length range comparable with the depth.
It gives no unconditional exclusion of an escaping component.

[prior]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/POLES.md
