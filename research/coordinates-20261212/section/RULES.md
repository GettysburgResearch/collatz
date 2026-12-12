# A binary section with a single erasing rule

Use the odd representative $2x+1$ of the nonnegative integer $x$.
Write $E(x)=4x+2$. The map of interest is
$$
 F(4x)=3x,\qquad F(2x+1)=3x+2,\qquad F(E(x))=x.
$$
Call the three rules A, B and C. The first two take the trailing
binary digits 00 and 1 respectively to the trailing ternary digits
0 and 2. Rule C simply erases a trailing binary 10. The first two
rules are the string map in [Wensink, §2](https://arxiv.org/abs/1908.01509)
after subtracting 1 from the positive index. We use **no** conjecture
about partition into finite strings.

## Ordinary meaning

In [Section.lean](Section.lean), `ordinary_iff` verifies that every
positive integer reaches 1 under the shortcut map $T$ if and only if
every nonnegative integer reaches 0 under F. A and B take two and
one shortcut steps respectively. C requires care. It is a merger,
$$
 T^3(2E(x)+1)=3x+2=T(2x+1).
$$
The skipped states on the left before the merger are all greater
than 1. Thus at a C move we save two steps in an existing certificate
of reaching 1, and we can also go back from a certificate for $2x+1$.
The Lean proof includes the base point $x=0$ and the reduction from
even positive starts.

Delete C and call the remaining partial map P. Its image misses
exactly $1\bmod 3$. Its inverse is the partial function
$$
 Q(3x)=4x,\qquad Q(3x+2)=2x+1.
$$
See `partial_bijection` and `prev` in the Lean file. A first C move
with output y therefore has **at most one** source for each given
number k of preceding P moves. This source is $Q^k(E(y))$ whenever
defined. Different k give distinct sources, since the first erasure
date is unique. Arbitrarily long backward strings are allowed here.

## Coordinates at two places

The real height $H(x)=3x+2$ satisfies
$$
 H(Fx)=
 \begin{cases}
 (3/4)H(x)+1/2 & \mathrm{A},\\
 (3/2)H(x)+1/2 & \mathrm{B},\\
 H(x)/4 & \mathrm{C}.
 \end{cases}
$$
Thus $H$ is proportional to $3n+1$ at the represented odd integer n.
The same height identifies E with multiplication by four. At the
ternary place E acts as an adding machine. Indeed
$3(E^d x-x)=(4^d-1)(3x+2)$, so $v_3(E^d x-x)=v_3(d)$ for
$d>0$ by lifting the exponent. Each orbit visits each class modulo
$3^s$ once every $3^s$ steps. See also the
[earlier sibling calculation](https://github.com/GettysburgResearch/collatz/blob/98d56bd87db75bf98c8f59abf3973101dd056d27/research/astra-diagonal-20261127/global/CRITICAL_SIBLING_SCENERY.md).
The real clock and ternary coordinate concern the **same** integer.
The question is whether rapid growth on an exceptional ordinary
trajectory can persist despite this exact recurrence for its siblings.

The branch identities and convergence equivalence above were
checked using Lean 4.36.0 with Std. Run
`lean -DwarningAsError=true Section.lean` here. The height calculation
and consequences for the partial inverse are written arguments. The
equivalence leaves the full conjecture open.
