# A single specified clock and the surviving ternary phase

**Proposed written theorem.** Let V and U be independent stationary
arms driven by fair bits, on $\mathbb R\times\mathbb Z_3$.
At each positive odd integer D set
$$
   J_{n,g}(D)=\operatorname{density}(V+2^{-n}3^g U)(D,D),
       \qquad W_j=J_{j,0}.
$$
Use the continuous versions of [LATE_ARRIVAL](LATE_ARRIVAL.md)
and its notation for the odd map S, elapsed shortcut length
$L_g(x)$ and $w=(3f-S_*f)/2$. Write $E$ for the density of
the stationary trit marginal relative to Haar measure and
$\rho_m$ for its conditional means at depth m. Use the
probabilities $\nu_x$ from [SINGULAR_ARRIVAL (5)](SINGULAR_ARRIVAL.md)
of $x-Z$ at real coordinate $R=x$, for $(R,Z)$ one stationary
arm. In an integral against $\nu_x$ below, use the conditional
means as specified explicitly in (1).

For $u\in\mathbb Z_3^\times$ define
$$
   w_u(x)=\lim_{m\to\infty} w_{u,m}(x),\qquad
   w_{u,m}(x)=f(x)\int_{\mathbb Z_3}\rho_m(u z)\,d\nu_x(z).
                                                                    \tag{1}
$$
This limit is uniform in u in sum norm, defining a continuous
map from the ternary units to the summable weights on positive
odd integers. One has for every $A>0$,
$$
 \boxed{\displaystyle
      \|W_j-w_{2^j}\|_1\ll_A (1+j)^{-A}\qquad(j\ge0).}              \tag{2}
$$
In particular the positive indices have a limit-periodic
description. The mean of $w_u$ over Haar units is w. The
phase **cannot** be omitted, even for one fixed positive odd
x prime to three. The two means conditional on $u\bmod3$ have
ratio two in one order or the other.

The phase control survives transport by the actual elapsed times.
Fix $\log_2(10/3)<a<b<2$, let $\mathcal B$ be the positive odd
starts never visiting 1, and let $\mathbf1_{D\ne1}$ restrict
the target measure to the complement of 1. Uniformly for all
integers $ag\le n\le bg$,
$$
 \boxed{\displaystyle
   \left\|\mathbf1_{D\ne1} J_{n,g}
       -S_*^g\big(\mathbf1_{\mathcal B}(x)\,
                  w_{2^{n-L_g(x)}}(x)\big)\right\|_1=o(1).}         \tag{3}
$$
All occurrences of x inside this pushforward use the same x.
There is **no averaging in n or g**. The restriction to
$D\ne1$ removes the large-source contribution from first hits.
For $2<a<b<\infty$ the conclusion holds with both indicators
deleted. In particular estimates at a prescribed target can
be compared with the whole moving distribution.

We also have an absolute $c>0$ such that $w_u(x)\ge c w(x)$
for all x,u. Consequently
$$
  \liminf_{g\to\infty}
       \sum_{\substack{D>1\\ D\ {\rm odd}}}J_{\lfloor1.9g\rfloor,g}(D)
           \ \ge\ c\sum_{x\in\mathcal B} f(x).                    \tag{4}
$$
Under convergence the left side is zero and in fact the limit
is zero. The independent upper bound needed in (4) is open.

The inputs are [RAPID_LAW](RAPID_LAW.md), SINGULAR_ARRIVAL,
LATE_ARRIVAL and the estimates cited below, with their stated
dependencies. In particular for each $1<p<2$ we use the uniform
$L^p$ bound on $\rho_m$ as in [STATIONARY_TRACE §2](STATIONARY_TRACE.md)
with its Weaver input. This bound is needed in §3.
All x sums in this note are on positive odd integers.

## 1. Uniform phase approximation

At depth m put $M=3^m$. For positive odd p start at $p/M$,
use numerator parity and stop after m odd departures with
the state again odd. Denote this clock and state by
$A_m(p),Y_m(p)$. Formula (5) of SINGULAR_ARRIVAL records
the mass $M^{-1}f(p/M)$ at
$$
                    (Y_m(p),\, 2^{-A_m(p)}p\bmod M).
$$
The sum over x of the measures $f(x)\nu_x$ has density at
most $C(1+m)^2$ on the m-trit grid. To prove this, at any
specified clock and any specified second residue, p lies in
one class modulo M. On the interval $iM<p\le(i+1)M$ there
is at most one such p for those two data and
$$
                    A_m(p)\ll (1+m)^2+\log(2+i).
$$
Indeed at an odd departure the numerator with denominator
$3^r$, using the unreduced representation with $1\le r\le m$,
is replaced before halvings by $3p'+3^r\le(3+3^m)p'$.
The denominator drops by a factor three. Thus
$2^{A_m(p)}\le p(3+3^m)^m$ by positivity of the final numerator.
Use $f(p/M)\ll(1+i)^{-2}$ and sum over i. This proves the
density bound, which is preserved by a **common** unit rotation.

By [LAUNCH_PROFILE (4)](LAUNCH_PROFILE.md) the $L^1$ norm of
$\rho_{m+1}-\rho_m$ is smaller than every inverse power of m.
Apply the density bound at depth $m+1$ and telescope. This gives
$$
            \sup_u\|w_{u,m}-w_u\|_1\ll_A (1+m)^{-A}.               \tag{5}
$$
Local constancy at finite m gives continuity of the limit.
The mean calculation is LATE_ARRIVAL (9). In detail,
$\rho_m$ vanishes off the units and has mean $3/2$ there,
while $f(x)\nu_x(3\mathbb Z_3)=(S_*f)(x)/3$. For $3\nmid x$,
on the unit part of $\nu_x$ the residue of z is forced to
be $-x\bmod3$, since $x-z$ is a unit. The averages of
$\rho_m$ on the two unit classes are 1 and 2 by the parity
of the first geometric gap. This proves the ratio assertion.

For the uniform lower bound use
[PR 231, RECORD_CONES §4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
Its row sum of L at time t is the density on the trits
of the sublaw obtained as follows. Take a fair word of t
letters, retain strict records, and apply the word to a fresh
Haar trit. A count-q word from this sublaw contributes
$2^{-t}3^q$ on its legal residue modulo $3^q$, exactly L
after summing over words. Its limit is bounded below on all
units by a common positive constant. The unrestricted law
converges at each fixed trit depth to the stationary law,
since counts tend to infinity in probability. Comparing on
each unit cylinder and using the uniform convergence of the
restricted rows shows $\rho_m\ge c_0>0$ on all unit classes
at every depth $m\ge1$. By (1) this proves $w_u\ge(2c_0/3)w$.

## 2. Removing the clock average at launch

From LATE_ARRIVAL (3),
$$
       W_j(x)=\sum_{|v|=j} h_{q(v)}(2^j x-C_v).
$$
Put $m=\lfloor j^{1/20}\rfloor$. We replace the summand at
$s=q(v),\ D=2^j x-C_v$ by
$$
                        3^{-s}f(D/3^s)\rho_m(D).                  \tag{6}
$$
For $s>j^{1/4}$ use RAPID_LAW (1) with $\epsilon=1/25$.
At fixed s each D is used at most once by the parity
bijection. Summing over s still gives error $O_A(j^{-A})$
in sum norm for every A.

For $s\le j^{1/4}$ every positive D that occurs satisfies
$D\ge2^{j-s^2-1}$ for large j. Indeed $C_v$ is a sum of s
shifted powers $3^i$, $0\le i<s$, so its binary weight is
at most $s^2$. Subtracting a positive integer smaller than
$2^{j-s^2-1}$ from a positive multiple of $2^j$ would produce
more than $s^2$ ones. Thus the part of $h_s$ used has
exponentially small total by the periodized tail bound of
[PHYSICAL_PAIR §2](PHYSICAL_PAIR.md) on the scale $3^s$.
For (6) simply use $\rho_m\le3^m$ and the decaying envelope
of f. Summing over these s is harmless. The summands at
$D\le0$ vanish in both formulas.

Now group (6) at the m-th outer one. The result on completed
prefixes is exactly the corresponding part of $w_{2^j,m}$
by the pointwise real density equation as in LATE_ARRIVAL (9).
For the incomplete prefixes $s<m$ the absolute contribution
of either expression is bounded by $3^m$ times the same
incomplete sum with only the real factor $3^{-s}f(D/3^s)$.
For the stopped expression this follows by completing the
remaining ones in the real equation. The bound just proved
for small s applies even with this factor $3^m$. This proves
(2) by (5).

## 3. Uniform tails under the true clocks

An arbitrary family of rotations indexed by x cannot simply
be pulled out of (5). For actual clocks we claim for some
$\eta>0$, uniformly over g and integers n,
$$
          \sum_{x\ge X}w_{2^{n-L_g(x)}}(x)\ll X^{-\eta}
                                  \qquad(X\ge2).                  \tag{7}
$$
First, for an octave $X\le x<2X$,
$$
       \#\{L_g(x):X\le x<2X,\ x\ {\rm odd}\}\ll X^{1-\delta}       \tag{8}
$$
for some absolute $\delta>0$. Put $h=\lfloor\log_2 X\rfloor$.
Clocks at most h cost at most $h+1$ choices. The inputs
with $Q_h(x)>.60h$ cost $O(X^{1-\delta_1})$ by counting
complete binary periods and a binomial tail. Otherwise
$$
     T^h x\le 2X(3^{.60}/2)^h+(3/2)^h\ll X^{.96}
$$
using $.60\log_2 3<.96$. For clocks larger than h the pair
$(Q_h(x),T^h x)$ determines all remaining time to the
specified next odd. There are $O((1+h)X^{.96})$ such
pairs. This proves (8), even if the target grade is much
larger than the octave.

Take $p\in(2-\delta,2)$ with $p>1$, and choose $\tau>0$
so that $2\tau<p-2+\delta$. At depth $m=\lceil X^\tau\rceil$
the trit density of the sum of the rotated measures
$f(x)\nu_x$ on the octave is at most $C X^{1-\delta}(1+m)^2$
by §1 applied separately to the clocks in (8).
Its total mass is $O(1/X)$. By Hölder and the uniform
$L^p$ bound on $\rho_m$, the sum of the weights in (1)
at this depth is at most
$$
          C_p (X^{1-\delta}(1+m)^2)^{1/p} X^{-1+1/p}
               \ll X^{(2-\delta+2\tau-p)/p}.
$$
For the error on passing to the limit, use (5) separately
for each clock again, giving $O_A(X m^{-A})$. Take A large
and sum over octaves. This proves (7).

## 4. Transport at an individual clock

Use LATE_ARRIVAL (4). At nonnegative $j=n-L_g(x)$ the
weights $W_j(x)$ may be replaced by $w_{2^j}(x)$ at vanishing
sum error provided every fixed x eventually has $j<0$ or
$j\to+\infty$ along the tested indices. Indeed for $j\ge J$
sum the errors in (2) over j, at cost $O(1/J)$ using power
two. At $0\le j<J$ a fixed finite sum of summable weights
suffices and every fixed x eventually drops out. Then let
J tend to infinity.

In the interval of (3), on the standard basin each fixed
x has $L_g(x)=2g+O_x(1)$. Otherwise
$L_g(x)\le g\log_2(10/3)+\log_2 x$ as in TOTAL_ARRIVAL §3.
This proves the needed alternatives uniformly in n.
By (7) the surviving nonnegative-index expression can be
restricted to $\mathcal B$ and the condition on j dropped
there, with error $o(1)$. The image never visits 1.

For negative indices $j=-r$, any x with $S^g x\ne1$ has
not visited 1 by the g-th odd step. The same inequality
implies
$$
          x\ge 2^r\,2^{(a-\log_2(10/3))g}.
$$
The sum over $1\le r\le3g$ is exponentially small by
LATE_ARRIVAL (10). The part $r>3g$ costs $o(1)$ by
[TOTAL_ARRIVAL (6)](TOTAL_ARRIVAL.md), since $Q_r(x)\le g$.
This proves (3). For $a>2$ use $L_g(x)\le2g+\log_2 x$
on every positive odd x instead. Finally the lower bound
of §1 and invariance of $\mathcal B$ under S give (4).

This argument leaves the phase at individual clocks in place.
It gives an asymptotic description of the distribution away
from 1 even for a single clock, without showing that this
distribution vanishes.
