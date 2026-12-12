# Simultaneous crossings on all escaping components

**PROPOSED.** Use the positive shortcut map $T(2k)=k$,
$T(2k+1)=3k+2$. A start escapes when its forward trajectory is infinite
and nonrepeating. All sums below run over such starts only. The bounds
allow the set of escaping starts to be empty.

A fixed level of the normalized real limit selects a sparse set of
integers **even after taking the union over all escaping components**.
The associated reciprocal mass vanishes at the upper endpoint. The
predecessor probability flowing through these crossings need not vanish
by the same argument. This distinction is the unresolved step.

## Labels on a translated interval

Put $Q_k(x)=\#\{0\le i<k:T^ix\text{ odd}\}$. Use the following property
of a label $L$ on a set of starts. At every common time k,

$$
(T^k x,Q_k(x))=(T^k y,Q_k(y))\quad\Longrightarrow\quad L(x)=L(y).
\tag{1}
$$

The [labelled interval estimate](../arithmetic/FREE.md) gives, for an
interval I of m positive integers,

$$
\# L(I)\ll m^\rho,\qquad \rho=0.939 . \tag{2}
$$

Here and below restrict I to starts in the domain of L. For (2) one only
needs (1) at the time of that estimate. The stated exponent uses the
written proof and its external inputs.

There is also a completely elementary version with an explicit exponent.
[Symbolic63Crossings.lean](Symbolic63Crossings.lean) imports
[Occupation.lean](../arithmetic/Occupation.lean). It allows the signed
map on numerators $x\mapsto x/2$ or $(3x+D)/2$, D a fixed positive odd
integer. In **any translated interval** of $2^k$ integers, a list with
distinct k-step pairs has length N satisfying

$$
 2^q N \le 2^q\,2(D+2)3^q+3^k\qquad (q\ge0). \tag{3}
$$

Indeed the list is distinct modulo $2^k$, so the moment bound
$\sum_x2^{Q_k(x)}\le3^k$ pays for the part above q. For the rest, write
the left endpoint as $b=2^k c+r$, $0\le r<2^k$. At odd count a, subtract
$3^a c$ from the k-step image. The affine identity and
$0\le C\le2^k3^a$ for the carry give a nonnegative integer below
$(D+2)3^a$. Adding $(D+2)3^a$ puts these integers for different a into
disjoint intervals, all below $2(D+2)3^q$.

Taking $k=13t,q=8t$ gives $N\le(2D+5)6561^t$, since
$3^{13}\le 2^8 3^8$. Thus (2) and all the estimates below also work with
$\rho=(8\log_2 3)/13<1$ using just this elementary count. The theorem
`selected` checks the case in which a function of the label recovers the
chosen integer. The other formal statements are `count` and
`representatives`. All limit and measure arguments below are written.

## Real normalization

For an escaping x define

$$
 H_x=\lim_{k\to\infty}2^k3^{-Q_k(x)}T^k x,\qquad
 R_x=H_x-x,\qquad u_x=x/H_x .
$$

These are the heights in [Pointwise63Cuts](../pointwise/Pointwise63Cuts.md).
The product of $1+1/(3T^i x)$ over odd sites converges by the uniform
[occupation estimate](../arithmetic/OCCUPATION.md), so
$x<H_x\le Kx$ with absolute K. In fact $H_x>x+1$. To see this, normalize
$T^k x+1$ by the same clock multiplier. It is unchanged at odd steps
and increases strictly at even steps. There must be an even step since
an infinite odd run would require all powers of two to divide $x+1$.
The normalized extra one tends to zero since $T^kx\to\infty$ and the
normalized value stays bounded. Equivalently, $-R_x$ is the real
parity-series sum.

The label $H$ satisfies (1), including for starts in different components,
by the defining limit. So does the label consisting of the component
and the two integer clocks of [Pointwise63Cuts](../pointwise/Pointwise63Cuts.md).
On a single component, $H_x=h2^{p(x)}3^{g(x)}$ with fixed $h>0$.
Here p drops by one per shortcut and g increases by one per odd step.
Two starts **in the same component** have equal H exactly when they
merge at equal time with equal odd count. The forward implication follows
by comparing their two paths to any common state and using independence
of the powers of two and three. Across distinct components we only need
the implication in (1).

In particular, the set $\mathcal H$ of distinct numerical heights over
all escaping starts satisfies

$$
  \#\{A\in\mathcal H:A\le X\}\ll X^\rho,
  \qquad
  \sum_{A\in\mathcal H,\ A\ge X} A^{-s}\ll_s X^{\rho-s}
     \quad (s>\rho,\ X\ge1).                                      \tag{4}
$$

Choose one representative per height. The first estimate follows from
$x<H_x$ and (2), and summing dyadic shells gives the second. The same
argument with one least odd start per attained component and grade gives
a summable reciprocal family of minima, even across components.

## A threshold on all orbits at once

Write S for the next odd state, when the input is odd. Then
$H_{Sx}=3H_x/2^a$ with $a=v_2(3x+1)\ge1$. At such a departure,

$$
      u_{Sx}=u_x+\frac1{3H_x}.
$$

Given $u<1$, let $X(u)$ be the odd escaping starts with
$u_x\le u<u_{Sx}$. Two observations hold simultaneously.

* For every $x\in X(u)$, $x\le uH_x<x+1/3$. Thus $x=\lfloor uH_x\rfloor$
  and each numerical height occurs at most once.
* Since $H_{Sx}>Sx+1$, we have
  $1-u>1-u_{Sx}>1/H_{Sx}\ge 2/(3H_x)$.

Consequently (2) applies to $X(u)$ in every interval with constants
independent of u. By (4), for $s>\rho$ and $0\le u<1$,

$$
       F_s(u):=\sum_{x\in X(u)} H_x^{-s}
         \ll_s (1-u)^{s-\rho}.                                     \tag{5}
$$

In particular $\sum_{x\in X(u)}1/x\le K F_1(u)\ll(1-u)^{0.061}$
using the stronger exponent. Every escaping path beginning at an odd a
with $u_a\le u$ visits exactly one member of $X(u)$. Indeed $u_x$
increases strictly on odd steps, is fixed under halving, and tends to 1
along an escape by the reciprocal tail bound. There are infinitely many
odd departures.

A related consequence of (4) is the global estimate

$$
      \sum_{x\ \mathrm{escaping}}\frac1{H_x^s R_x}<\infty
            \qquad(s>\rho).                                        \tag{6}
$$

At a fixed numerical height A the positive numbers $A-x>1$ are spaced
by at least one, giving a reciprocal sum at most $1+\log A$.
In contrast, along **any one escape** the series $\sum_{x\ \mathrm{odd}}
1/R_x$ over its successive odd sites diverges. At each such step
$1-u_x$ is multiplied by $1-1/(3R_x)$, and this product tends to zero.
All factors exceed $2/3$. The factor $H_x^{-s}$ in (6) matters.

## Jumps and superposition of all predecessors

For $s>\rho$, extend $F_s$ by zero outside $[0,1)$. It is right continuous
with left limits. Indeed for a fixed height A, finitely many odd starts
contribute disjoint half-open intervals of the same weight $A^{-s}$.
The sum over heights converges uniformly by (4). These properties hold
also if the sum is restricted to any one component $\mathcal C$.

At $s=1$ the jump at $v<1$ within $\mathcal C$ is

$$
 F_1^{\mathcal C}(v)-F_1^{\mathcal C}(v-)
  = \sum_{\substack{y\in\mathcal C\ \mathrm{odd}\\u_y=v}}
   \frac{\mathbf1_{3\mid y}-\mathbf1_{y\equiv2\pmod3}}{H_y}.        \tag{7}
$$

To verify it, sum the starting and ending weights of the intervals at v.
Both sums converge by (4), since at a given height at most one interval
can start there and at most one can end there. The complete odd
predecessors of y are $x=(2^a y-1)/3$ for $a\ge1$ with
$2^a y\equiv1\pmod3$. Their weights are $3\cdot2^{-a}/H_y$. Their total,
in units of $1/H_y$, is zero, one, or two as $y\equiv0,1,2\pmod3$,
respectively. Subtracting it from one gives (7).

If y is an odd unit with $y\equiv2\pmod3$, the jump at $u_y$ in that
component is at most $-1/(2H_y)$. Any other odd z in the component at
the same normalized value has $z/y=H_z/H_y$, a product of powers of
two and three. Oddness removes the two, and the ternary unit condition
on y forces $z=3^d y$ with $d\ge1$. Their total possible positive
weight is at most $\sum_{d\ge1}3^{-d}/H_y=1/(2H_y)$.

## Closure at each grade

Fix an escaping component and let $U_j$ be 1 together with the normalized
values at odd units in grades $g\ge j$. For every integer j,

$$
       U_j\text{ is compact},\qquad U_j'=U_{j+1},                      \tag{8}
$$

where the prime denotes the set of accumulation points. Every accumulation
is from the left. Thus each $U_j$ is well ordered in the real line.
Iterating the derivative a finite number d of times gives $U_{j+d}$,
and their intersection over all d is $\{1\}$.

Here are the details. Uniformly as $g(x)\to+\infty$ in the component,
$u_x\to1$. Every future state has grade at least $g(x)$, so no future
state can stay in any fixed finite interval as that grade tends to
infinity. Apply the uniform reciprocal tail bound. Along any one
escape, odd states eventually are units, proving that 1 is a limit.
Each odd unit y of grade at least $j+1$ has infinitely many odd unit
parents of grade at least j. Indeed among the three allowed exponent
classes modulo six, exactly one gives $2^a y\equiv1\pmod9$ and can be
avoided. The resulting normalized values $u_y-2^{-a}/H_y$ approach
$u_y$ from below.

Conversely take distinct values tending to $v<1$. Pass to one fixed
grade at least j, by uniform convergence at high grades. The heights
must tend to infinity, since bounded heights permit only finitely many
integers. Passing to the next odd state changes these values by
$1/(3H_x)\to0$. If a fixed successor occurs infinitely often, v is its
normalized value, approached from below. Otherwise the successor
heights also tend to infinity and the argument repeats. It can repeat
only a bounded number of times because sufficiently high grades are
uniformly separated from v. This proves the claims about limit points,
including the exclusion of a decreasing sequence tending to a point
from above. The intersection assertion follows from uniform convergence
at high grades.

## What a proof still needs

None of (4)–(8) bounds the sizes of the full predecessor basins by the
reciprocals of their crossings. For example, if a fixed escaping a has a
predecessor set of lower density d, then at **every** $u\ge u_a$, $u<1$,
the particular crossing on the a-path has a predecessor set of lower
density at least d. All its predecessors through a remain predecessors.
Thus a uniform positive d is logically compatible with (5) unless one
uses an additional argument relating the two weights on the actual
arithmetic graph. No positive escape or nontrivial cycle has been excluded.

## Checking the finite part

Use Lean 4.36.0 and the packet's [replay script](../replay.py), or build
`Pointwise63Window.lean`, `Occupation.lean`, and
`Symbolic63Crossings.lean` in that order with the common output directory
on `LEAN_PATH`. No real or 2-adic limit theorem is imported into Lean.
