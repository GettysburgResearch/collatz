# Comparison of the two arrival weights on distant components

**Proposed written corollary.** Let A be any nonempty union of
positive Collatz components disjoint from the basin of 1. Use
the shortcut map T of [EARLY_ARRIVAL](EARLY_ARRIVAL.md). Let
$d(A)$ be its ordinary natural density, $Y=\min A$, and let
$$
                  m(A)=\sum_{x\in A,\ x\ {\rm odd}} f(x)
$$
be its [late arrival](LATE_ARRIVAL.md) mass, with the positive
real stationary density f. Then
$$
         0<m(A)\le \frac{C}{Y}\,d(A)                               \tag{1}
$$
for a common absolute constant C. In particular there can be
only finitely many individual nonstandard components with
$d(A)\le 2m(A)$. This is a comparison with an unspecified
constant. It does **not** imply a strict inequality at the
smallest possible nonstandard component using any currently
verified finite range.

We use
[PR 231, RECORD_CONES (1), (3), (5) and §6](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and [PR 229, DENSITY (1)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
including their stated inputs. We record the role of initial
states divisible by three.

## 1. Disjoint cones

Write $Q_s(x)$ for the number of odd departures in s steps,
$D_s(x)=22s-35Q_s(x)$, and let
$$
   E=\{y\ge3:D_s(y)\le0\text{ for all }s\ge1\}.
$$
For $y\ge3$, the set $A_y$ of starts reaching y at a strict
record of D (including time zero) has
$$
 \#\{x\le X:x\in A_y\}\le C_0 X/y,\qquad
                  d(A_y)\ge c_0/y\quad(3\nmid y)                   \tag{2}
$$
for absolute constants $C_0,c_0>0$, with the first inequality
also for multiples of three. By RECORD_CONES,
$$
                A=\bigsqcup_{y\in E\cap A} A_y.
$$
In particular $d(A)$ exists. To see why a uniform estimate
of the reciprocal sum includes ternary nonunits, put $u=Ty$
for $y\in E\cap A$. Each y is odd since $D_1(y)\le0$, so
$u=(3y+1)/2\in A$ is a ternary unit, these u are distinct,
and $u\le2y$. For every $s\ge0$ one has $D_s(u)\le13$.
Hence the family $A_u$ has overlap at most 14. On a shared
trajectory, from the first of the selected record dates onward
the scores at those dates increase strictly through integers
at most 13 above the first score. Thus (2) and $A_u\subset A$
give
$$
       \sum_{y\in E\cap A}\frac1y
             \le 2\sum_u \frac1u
             \le \frac{28}{c_0}d(A),                              \tag{3}
$$
first over finite subfamilies, then by exhaustion. This is
the argument of RECORD_CONES §6.

By DENSITY, $f(x)\le C_1 x^{-2}$ on positive integers. For
$y\in E\cap A$, use $A_y\subset A$ and the lower cutoff Y
when summing (2). In fact
$$
    \sum_{x\in A_y} x^{-2}
      =2\int_Y^\infty \#(A_y\cap[1,X])\,\frac{dX}{X^3}
      \le\frac{2C_0}{Yy}.
$$
Summing and applying (3) proves (1), with
$C=56 C_0 C_1/c_0$. Positivity follows from positivity of f
and the existence of an odd member. Different components have
different minima, proving the finiteness assertion. The
uniform lower constant $c_0$ in (2) uses a positive cylinder
and a bounded exponent in RECORD_CONES §4. Its numerical size
matters if one tries to remove the remaining finite exception.

## 2. Tightness of first landings

Let $d_H$ be the density of starts which ever enter $[1,H]$,
including a possible visit at time zero. Then
$$
                        \lim_{H\to\infty}d_H=1.                    \tag{4}
$$
The density exists by [EARLY_ARRIVAL §1](EARLY_ARRIVAL.md)
with the target set replaced by $[1,H]$. In the even and odd
recursions the only additional exceptions are starts already
in the set, of normalized mass $O_H(2^{-u})$. No argument
in the trit comparison changes, since the intermediate states
used there all exceed H. The same proof therefore gives the
clock concentration for the first hit on this set, also on
odd starts by removing even starts with this same bounded
exception. The launch-weight conclusion of §2 there carries
over too, since counted mergers used on fixed proportional
intervals occur before any of these targets can be reached.

For (4) every start visiting 1 counts, as does every start
in $A_y$ for $y\in E$, $y\le H$. These are disjoint and
the density of all misses of 1 is exactly
$\sum_{y\in E}d(A_y)$ by RECORD_CONES (5). This proves (4).
Equivalently, in launch weights $\beta_r$ from EARLY_ARRIVAL
the iterated limit of the odd mass visiting $[1,H]$, first
$r\to\infty$ then $H\to\infty$, is $1/2$.
