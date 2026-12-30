# A nominal crossing at two and explicit first-visit moment bounds

**Explore · PROPOSED.** Use the positive integer shortcut
$T(2r)=r$, $T(2r+1)=3r+2$. The finite correction estimate of
[Packing](Packing.md) has a global consequence, including paths
that reach the small integers. In the application to visit densities
we use [PR 246, Diagonal §§2–4][diag] as input. The first part
does not require those density results.

## 1. Correction through the first visit

For a finite simple path $x_0,\ldots,x_t$ put
$$
 U_t=\prod_{i<t,\ x_i\text{ odd}}\frac{3x_i}{3x_i+1},
 \qquad Q_t=\sum_{i<t}(x_i\bmod2),\qquad
 R_t=x_0\frac{3^{Q_t}}{2^t}=x_t U_t .
$$
If $x_0\ge2$ and the path avoids 1, then
$$
          U_t>.52.
 \qquad\text{If every vertex is at least }2^{34},
                   \quad U_t>.83 .                              \tag{C57}
$$
For the second claim use (C51). For the first use the
calculation of (C56) with $B=2^{20}$, integrating the exit
bound from $H=16$ instead of 30. The same weight $L<1/2$
works, and the same terminal allowance $320/B$ is ample.
The check gives an upper below $.416$ on the high correction.
This applies to the segment of **sources** before the first
entry below $B$, including the last high source. If there
is no such entry we are done.

Every $2\le x<B$ reaches 2 with product greater than $.795$
up to that first visit. A small exact verification suffices.
Set $a(2)=2^{24}$ and process $i=3,\ldots,B-1$ in order.
At the first strict descent from $i$ to $x<i$ in $s$ steps
with $q$ odd departures put
$$
                     a(i)=\left\lfloor
                     \frac{a(x)\,i\,3^q}{x2^s}\right\rfloor .
$$
Here $x\ge2$ because a first hit of 1 from above must come
from 2. Induction gives a lower bound $a(i)/2^{24}$ including
the whole continuation to 2. A shorter simple suffix avoiding
1 has at least that product. It cannot continue past its
first 2 without hitting 1.

Run `python3 -B check_threshold.py`. This [check](check_threshold.py)
runs the upper integration, finds minimum low numerator
13,388,115, and checks
$.795 e^{-.416}>.52$ and $e^{-.186}>.83$ by rational Taylor
lower bounds. The longest strict descent in the low loop took
183 steps. These checks prove (C57) by multiplication with
no assumption on all-time convergence.

For $x_0>2$ define the first date $t$ with $R_t\le2$,
allowing an infinite date. **Every convergent launch crosses
exactly at its first visit to 2.** Indeed prior to this visit
the orbit is simple and avoids 1. When $x_i\ge4$ we have
$R_i>2$ by (C57). If $x_i=3$, every preceding step was a
halving since any odd departure and its subsequent orbit are
prime to three, so $R_i=3$. At 2 itself $R_t\le2$.

A divergent simple orbit stays above the verified floor and
never crosses. A nonstandard cycle basin crosses eventually
because of the positive lap correction, but **only after a
repeated vertex** by (C57). The separation at 2 needs the
first-crossing condition together with ordinary realization.
A fair count crossing alone would not distinguish the basins.

## 2. Application to the density of the standard component

For positive integer $y$ use the finite trit fibre
$$
 M_n^y=3^n\Pr(Z_n\in\cdot,\ Z_n\equiv y\bmod 3^n),
 \qquad Z_n=\sum_{i=1}^n3^{i-1}2^{-s_i},
$$
where $s_i$ are the partial sums of independent gaps of
probability $2^{-g}$ at positive $g$. Denote its weak limit
by $\mathcal F^y$. This convergence is Diagonal §2. On every
atom the inverse word represents a positive odd launch
arriving at $y$, and $y-Z_n=yU_{s_n}$ by its affine formula.
For $y=4$ this visit is necessarily simple, from a launch
above 2, avoiding 1. Hence all these measures and their limit
are supported on $0\le Z\le .48y$.

Put $\nu=\log 2-(\log3)/2$. For integer $l\ge0$ define
$$
 b_l=\frac1{4\nu}\sum_{r=0}^l \int (Z/4)^r\,d\mathcal F^4(Z).
$$
Write $d_1$ for the natural density of reaching 1. Then
$$
                b_l\le d_1\le\frac{b_l}{1-.48^{l+1}}.          \tag{C58}
$$
This follows by summing the geometric series inside
Diagonal (4), $\int d\mathcal F^4(Z)/(4-Z)=\nu d_1$.
In particular each $b_l$ yields the independent lower
$(2b_l-1)_+$ on the component statistic $J(2)$ of
[Components (2)](../cutoff/Components.md), since its
largest component density is at least $d_1$.
The bound becomes sharp as $l$ increases **if** the standard
component is the largest. Each moment has a limit over
finite fibres by the common support restriction. No rate
in $n$ is obtained. A numerical value on just one finite
fibre does not certify the limiting lower bound.

## 3. High first visits

Take any $y$ outside the basin of 1. The floor replay in
[Review](REVIEW.md) places every ancestor above $2^{34}$.
For a nonperiodic $y$ use $G^y=\mathcal F^y$, and for a
periodic $y$ use the first-entry part $G^y=E_y$ in Diagonal
(11). In both cases $G^y$ is supported on $[0,.17y]$ by
(C57). Indeed, for a periodic target the first-entry measure
is the finite sum over off-cycle predecessors, each followed
by a segment through its **first** arrival at $y$. These
paths remain simple. With $p_y$ the natural density of
starts visiting $y$, Diagonal (7) and (12) give
$$
   b_l(y):=\frac1{\nu y}\sum_{r=0}^l\int(Z/y)^r\,dG^y(Z),
        \qquad b_l(y)\le p_y\le\frac{b_l(y)}{1-.17^{l+1}}.      \tag{C59}
$$
At order zero, writing $h(y)=\mathcal F^y(\mathbb R)$, the
mass of $G^y$ is $h(y)$ at nonperiodic $y$ and
$(1-e^{-P})h(y)$ at periodic $y$, where
$P=p\log2-q\log3$ is the log correction of one lap.
This is the total-mass equation of Diagonal (11). Thus for
one representative $y_C$ of each nonstandard cycle of basin
density $d_C$ we get the joint inequality
$$
   \sum_C\frac{\nu y_C d_C}{h(y_C)}
        \le\frac1{.83}\sum_C(1-e^{-P_C})
        \le\frac{.186}{.83}.
$$
Indeed all these densities are positive by the visit-density
input in Components, and (C52) applies to every finite
subcollection. This is compatible with the presence of
nonstandard cycles. It cannot by itself prove the missing
equality $d_1=1$.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
