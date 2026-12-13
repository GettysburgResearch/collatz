# Arbitrarily large sign reversals for higher differences

**PROPOSED.** A written obstruction to a local proof for narrow cycles,
with a small [finite arithmetic check](check.py). The intended comparison
is [the rank argument in PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
No theorem from that argument is needed here. Collatz remains open.

## Claim

Set $\lambda=\log_2 3$. Fix any $n\ge 4$, any $\theta\in[0,1)$,
and put
$$
 b_t=\lfloor\theta+(t+1)\lambda\rfloor-\lfloor\theta+t\lambda\rfloor,
 \qquad 0\le t<n .
$$
For every $k\ge3$, and every sufficiently large integer $M$
depending on these parameters, there exist $k+1$ positive odd starts
with the following properties.

* Run each under $x\mapsto(3x+1)/2^{v_2(3x+1)}$. At every date
  $0\le t\le n$ all the odd values $x_{t,i}$ lie in the **same**
  interval $[M,4M)$ and are prime to three.
* Fold each into $[2M,4M)$ by $Y_{t,i}=c_{t,i}x_{t,i}$ with
  $c_{t,i}\in\{1,2\}$. Each row of folded labels is strictly
  increasing and strictly convex in $i=0,\ldots,k$. All columns obey
  $2^{b_t}Y_{t+1,i}=3Y_{t,i}+c_{t,i}$.
* The $k$th forward difference $U_t=\Delta^k Y_{t,0}$ satisfies
  $$
  U_0\ge \lfloor n/2\rfloor/36,\qquad
  U_n\le -\big((2-\lambda)(n/2-1)-2\big)/16 .
  $$
  One can also reverse the signs in the construction, obtaining
  the same bounds for $-U$.

Thus even a bounded additive perturbation of a higher difference cannot
make positive sign persist on all such packets. The starts can change
with $n$. These are separate ordinary paths. There is no requirement
that the labels exhaust an ordered cycle, or even belong to one cycle.
An argument using such global compatibility remains open.

## A more general integer test

Write $P(Y)=\sum_{i=0}^k p_iY_i$, with integer coefficients annihilating
$1,i,i^2$. For the ordinary difference $p_i=(-1)^{k-i}\binom{k}{i}$.
For a digit set $D$ write $P(D)=\{\sum_i p_id_i:d_i\in D\}$.

Use the following sufficient conditions.

| Digits | Modulus | Required representatives for every residue |
|---|---|---|
| $0,1$ | 3 | strictly positive and strictly negative |
| $0,1$ | 4 | nonnegative and nonpositive |
| $0,2,5$ | 8 and 9 separately | strictly positive and strictly negative |

For modulus 8 also require, for each residue, choices of digits $3d+2d'$
from $(d,d')=(0,0),(0,1),(1,1)$ in the columns that give $P(d)\le0$
and choices giving $P(d)\ge0$. These choices need not satisfy the
strict sign test on the full two-step sum.

The conditions apply to the primitive coefficient vector, after dividing
out its gcd. The conclusion holds for this more general $U=P(Y)$.
Multiplying the primitive vector by a positive integer multiplies the
bounds by that integer.

## Steering the difference

Write $c=1+d$. For an update with $b=1$ forbid $d_t=1,d_{t+1}=0$
in each column. There is no further tag restriction. The ordinary
realization below will justify this assertion for a finite packet.

There are no successive ones in the calendar since $2\lambda>3$.
Append one auxiliary $b_n=2$ and partition from the left into blocks $2$ and $12$. For a block of length $\ell$ with sum $a$,
$$
 2^a U'=3^\ell U+Q .
$$
For a singleton, $Q$ can be any member of $P(\{0,1\})$.
For $12$ it can be any member of $P(\{0,2,5\})$ since
$3d_t+2d_{t+1}$ on the three legal pairs $00,01,11$ gives exactly
these digits. Distinct blocks have independent tag choices.

Put $U_m=0$ at the first block boundary $m\ge\lfloor n/2\rfloor$.
To its left, construct backwards, choosing $Q\le -1$ in the required
class modulo $3^\ell$. To the right, construct forwards with $Q\le0$
in the required class modulo $2^a$, strictly negative on each $12$
ending at or before date $n$. If the last block straddles date $n$,
use instead the extra modulus 8 test to get $P(d_{n-1})\le0$.
The divisibility at the end of $12$
implies divisibility at the middle date by reduction modulo 2.

Any consecutive product of the factors $3/2^{b_t}$ lies between
$1/2$ and 2, by telescoping the floors. Every left block thus adds
at least $1/(2\cdot9)$ to $U_0$ after transport, and there are at
least $m/2$ such blocks. On the right each fully included $12$ supplies
at least $1/(2\cdot8)$ to $-U_n$. There are at least
$(2-\lambda)(n-m)-2$ such blocks after allowing for a final straddling block and $m\le n/2+1$. This gives the
bounds. Interchanging positive and negative representatives gives
the reverse direction.

## Simultaneous ordinary realization

Prepend an auxiliary $b=2$ at date $-1$, selecting $Q$ modulo 3
to give integral $U_{-1}$. This ensures all the displayed states
are units modulo 3. Put $S=2+\sum_{t=0}^{n} b_t$.
With tags fixed, each column has exactly one residue of $Y_{-1,i}$
modulo $2^S$ making all updates integral. Indeed the full numerator
is affine with odd slope, and final divisibility forces every prefix
divisibility by reducing modulo its denominator. Choose
any representatives $R_i$. Then $P(R)\equiv U_{-1}\pmod{2^S}$
by the very same numerator identity applied to the constructed
integer path of $U$. As the coefficients have gcd one, adding appropriate
multiples of $2^S$ to individual $R_i$ achieves equality.

Add to the representatives a sufficiently large multiple of
$2^S(i+i^2)$. This leaves $P(R)$ fixed and makes all displayed rows
strictly increasing and strictly convex, since at each date the
coefficient of this new quadratic is strictly positive. All these
choices precede the choice of $M$.

Choose $\theta'$ interior to $(0,1)$ giving the same calendar, with
$\theta'+t\lambda$ nonintegral for $0\le t\le n$. A sufficiently
small positive displacement from $\theta$ works by right continuity.
Add one common multiple of $2^S$ to every $R_i$ so that
$Y_{0,0}=2M 2^{\theta'}+O(1)$, with constant independent of $M$.
This is possible because the slope of the auxiliary first update is
$3/4$. Telescoping then gives
$$
 Y_{t,i}=2M 2^{\{\theta'+t\lambda\}}+O(1)
 \qquad(0\le t\le n),
$$
with fractional part braces. The finite set of leading factors lies
strictly inside $(1,2)$, so every sufficiently large integer $M$ works.

Each displayed folded label is a unit modulo 3 by its incoming
equation. The outgoing one forces $Y$ odd for $c=1$ and $Y\equiv2\bmod4$
for $c=2,b=2$. With $c=2,b=1$ the next tag is also 2, so
$3Y+2$ is divisible by 4, giving the same conclusion. Hence $x=Y/c$
is odd and in $[M,4M)$. On each displayed transition
$$
  3x+1=2^{b+v_2(c')-v_2(c)}x'
$$
with $x'$ odd. This proves the asserted exact ordinary realization.

## Why all ordinary higher differences qualify

The [finite check](check.py) handles $3\le k\le8$ and the small
residue tables used next. Run it with Python 3 in this directory.

For $k\ge9$ the sum of positive coefficients is $2^{k-1}$, greater
than $2\binom{k}{\lfloor k/2\rfloor}+2$. This holds at 9 and the
central binomial coefficient at most doubles at each increment.
For each modulus reserve the two endpoint coefficients and two
interior ones. They have combined absolute weight less than the
positive mass. Thus setting all unreserved digits to maximize or
minimize the sum guarantees strict sign regardless of the reserved
digits. For the extra modulus 8 test the same choice works for
$P(d)$ by setting unreserved pairs to $00$ or $11$.

For moduli 4 and 8 choose the two interior coefficients at
$j=2^{a-2},2^{a-1}$, where $2^a\le k<2^{a+1}$. Their valuations
at 2 are respectively at most 2 and 1, by counting borrows in
subtracting $j$ from $k$ in base 2 (Kummer's formula). Hence at
least one is nonzero modulo 4 and both are nonzero modulo 8.
For moduli 3 and 9 use $j=3^{a-1},2\cdot3^{a-1}$ where
$3^a\le k<3^{a+1}$. Each subtraction needs at most one borrow,
giving two nonzero coefficients modulo 9.

After multiplying by the sign of the first endpoint the reserved
coefficients have the form $1,\pm1,u,v$. For modulus 3 the two
endpoints already cover the group. For 4 one further nonzero
coefficient suffices. For 8 or 9 the two further nonzero coefficients
suffice, as checked by enumeration for every possible residue pair.

## Other stencils

Every primitive stencil annihilating the first three monomials with
positive coefficient mass 3 has partitions $(1,2)$ or $(1,1,1)$ on
each side. A singleton on either side would identify a point mass with
a distribution of the same mean and zero variance, impossible at
disjoint indices. These partitions pass the test, including the
comparison $Y_0+2Y_3-2Y_1-Y_4$.

In fact any primitive such stencil with positive mass at least 3
and coefficients of magnitude at most 2 passes. When each side has
a unit, reserve a mass-3 subpartition on each and set other digits to
zero. If one side has only twos, the other has at least two units.
Reserve $2+2$ against $1+1+2$ or $1+1+1+1$. The same finite check
covers both cases. General integer stencils may fail this test, and
the argument makes no claim of necessity.
