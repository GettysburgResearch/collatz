# First entrance from arbitrarily large scales

**Explore · PROPOSED · source-qualified.** Use ordinary shortcut
$T(2u)=u$, $T(2u+1)=3u+2$ and $Q_j$ for the odd grade through
j steps. For $R\ge2$ let $L_R(x)$ be the first shortcut state
strictly below R, including date zero, with value $\infty$
if there is none. Put
$$
  a=.09110,\qquad \omega=1-a=.90890,\qquad
  W(p)=p(1+\log(1/p))^{1+\omega}\quad(0<p\le1),\quad W(0)=0 .
$$
Fix $0<\epsilon\le1$, take $Z\ge R$, and sample x uniformly
in $[Z,(1+\epsilon)Z)$, assuming a nonempty population.
Every finite landing is a unit modulo three in $[R/2,R)$
unless the input is a multiple of three and uses only even
departures before landing. For **any** subset $A\subset[R/2,R)$
of positive integers,
$$
   \boxed{\displaystyle
    \Pr\{L_R(x)\in A\cup\{\infty\}\}
      \ll_{\epsilon} W(|A|/R)+R^{-a}.}                          \tag{C87}
$$
The additive failure bound has no logarithmic loss. The
other loss uses only the relative size of A. Also for
**each** unit $y\in[R/2,R)$, once $Z/R\ge C_\epsilon$,
$$
   \boxed{\displaystyle
    \Pr\{x\text{ odd},\ L_R(x)=y\}\gg_\epsilon 1/R.}            \tag{C88}
$$
In (C87) the upper also holds for odd launches alone in a
nonempty population, changing the constant. For first arrival
at an odd state below R, project the finite landings to their
odd parts. Each positive odd integer below R has exactly one
lift to $[R/2,R)$, so the same bounds result.

This strengthens [PR 266, Landing §1][landing] by combining
[PR 246, Floor (3)][floor] and [PR 266, Sixteen (1)][six].
In particular we do not use the additional external rStation 102
input in that landing estimate. Floor uses a fixed-cone upper
from [PR 231, Record cones (3)][cone]. The lower uses
[PR 246, Transfer (8)][tr]. We take all stated inputs of
these sources, including their non-elementary inputs. The
estimates do not come with numerical implied constants.

## 1. Stopping the record before landing

Write $\gamma=\log_2 3$, $\beta=1/\gamma-10^{-11}$,
$\delta=1-\beta\gamma$. We use two consequences of the
inputs.

* For sufficiently large z, paths from $x\le X$ to z such
  that **every** nonempty suffix has odd fraction strictly
  below $\beta$ cost $O(X/z)$ starts. The zero-step path is
  included. This is Floor (3) with the fixed positive
  parameter $\delta\log 2$. In particular $22/35<\beta<1/\gamma$.
* An interval of $2^m$ consecutive positive integers has at
  most $O(2^{\omega m})$ starts z with $Q_j(z)\ge\beta j$ for
  every $j\le180m$. Indeed $\gamma Q_j-j\ge-\delta j$ and
  $180\delta<10^{-7}$, so Sixteen (1) applies.

We prove the upper by counting all inputs $R\le x\le X$
with $X\ge R$, normalized by X. Take R sufficiently large.
Up to and **including** first landing, choose the first
maximum of $\beta j-Q_j(x)$. For an infinite path staying
above the floor such a maximum exists since
$$
        Q_j(x)\log(3+1/R)\ge j\log 2+\log(R/x),
           \qquad \beta<\log 2/\log(3+1/R).
$$
Write z for the state at the chosen date and k for the
remaining time to landing, possibly infinite. The initial
segment meets the strict suffix condition, and
$$
                        Q_j(z)\ge\beta j\qquad(0\le j\le k).
$$
Each possible z costs $O(1/z)$ in the normalized count.
For k zero we pay $O(|A|/R)$.

For $k>0$ group z into $[2^m,2^{m+1})$, so $2^m>R/2$.
Those with $k\ge180m$, including infinity, cost
$O(2^{-am})$ by the second input. Summing gives $O(R^{-a})$.

## 2. The short remaining segment

It remains to count $1\le k<180m$. At time k take
$y=T^k z\in A$, $q=Q_k(z)$ and $D=2^k3^{-q}$. Since the
trajectory stays at least R until y,
$$
       D y\exp(-k/(3R))\le z\le D y,
           \qquad 1<D\le 2^{\delta k}.                         \tag{C89}
$$
In particular $m\le\log_2 R+180\delta m$ so
$k=O(\log R)$, $z\asymp DR$, and for fixed $k,q,y$ the
candidate interval in (C89) has length at most $Dk/3$.
Cover its integer points by an interval of $2^l$ consecutive
integers with $2^l\asymp Dk$. For all sufficiently large k,
$180l\le k$ by $l\le\delta k+\log_2 k+O(1)$. The second
input gives $O((Dk)^\omega)$ choices, a bound that also
covers bounded k. Thus at fixed $k,y$ the cost is
$$
         \ll \frac{k^\omega}{R}\sum_{q:\,D>1}D^{-a}
             \ll k^\omega/R
$$
by geometric summation.

For a competing estimate at fixed k, ignore A. Now
$R\le z\le R2^{\delta k}$, so only $O(1+k)$ octaves occur.
Tile each one with intervals of length $2^{\lfloor k/180\rfloor}$
using $k<180m$. The second input on each tile bounds the
total cost by $O((1+k)2^{-ak/180})$.

For $p=|A|/R>0$ use the first bound through
$K=\lceil(180/a)\log_2(1/p)\rceil$, and the second afterward.
The costs sum to $O(p(1+K)^{1+\omega})$. If $p=0$ only the
earlier infinite-path bound is needed. This proves (C87) by
taking $X=(1+\epsilon)Z$ and allowing bounded populations
through the constant.

## 3. Uniform lower on individual unit landings

For a unit y in the indicated half-open interval target
**twice y** in Transfer (8). That statement gives
$\gg_{D_0,\eta} Y/\sqrt n$ distinct odd starts satisfying
$$
     Y(2y-\eta)<x<2yY,\qquad Y=2^s3^{-n},\qquad Q_s(x)=n,
          \quad T^s x=2y,\qquad T^i x>2y\quad(i<s)
$$
for $0<\eta<1/4$, all large n and $|s-2n|\le D_0\sqrt n$.
Thus first landing is at y one step later. In particular
all sets of starts for different n are disjoint.

Choose $\eta=\epsilon/8$ and
$\tau=\log_2(Z/R)/(2-\gamma)$. For
$|n-\tau|\le\sqrt\tau$, require an integer s with
$$
               (1+\epsilon/3)Z<2yY<(1+2\epsilon/3)Z .
$$
The allowed interval for s has fixed positive length
depending only on $\epsilon$, and translates by $\gamma$
on increasing n by one. Irrational rotation gives
$\gg_\epsilon\sqrt\tau$ such n for all sufficiently large
$\tau$, uniformly in the initial angle. For example use a
continuous periodic minorant of the interval with positive
mean and uniform approximation by trigonometric polynomials.
The chosen s satisfy $|s-2n|\ll\sqrt n$, $Y\asymp Z/R$.
All the resulting odd starts lie in the required input
interval since $(1+\epsilon/3)(1-\eta)>1$. Summing over n
proves (C88).

[tr]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/FLOOR.md
[cone]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[six]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Sixteen.md
[landing]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/excursions/Landing.md
