# Keep the exact clock, remove the size restriction on every fixed offset

**Explore · PROPOSED · source-qualified.** This observation
uses [Products](Products.md) and its sources. The same
modification applies to [Alternating](../cutoff/Alternating.md),
using that proof and its inputs. Its purpose is to allow
critical-size integer perturbations in a search for the
ordinary obstruction.

Use $Q=3^d$, a unit p represented in $(0,Q)$, and the
shortcut $T(x)=(3^e x+e)/2$ on positive rationals of
odd denominator with $e=x\bmod2$. Start at $p/Q+j$
for an integer $j\ge0$.

## 1. A uniform extension

The conclusion of [Products (D2)](Products.md) holds
**uniformly for all nonnegative integer offsets j**.
There is no upper bound needed on j in this comparison.
Likewise the conclusion of
[Alternating (A4)](../cutoff/Alternating.md) holds for
all such j. The errors and hypotheses on the measures
and variation weights are unchanged. The comparison is
still for a fixed j common to both experiments, with
constants independent of j. This makes no assertion of
equality of landings for different offsets, or of convergence
to a fixed limiting law independent of j.

For clarity the observation is the exact law, in sum norm,
of the lower m trits of p, its parity, the date $t_h$ of
the $(h+1)$-st odd digit from the initial point, and the
rational state at that date. Here $h=d-m$ and m is as
specified in the respective theorem. This includes the
clock through clearance of the displayed denominator in
the odd-to-odd convention and every subsequent observation
of the integer trajectory.

## 2. Centering the real part

At any prescribed date t and grade $g\le h$ define
$$
     L(t,g)=3^g2^{-t}j,\qquad
     R(t,g)=[2^{-t}p]_{d-g}/3^{d-g}
$$
with the same representatives as in Products.
Prescribe a nonnegative integer z at each cut as before,
but use the actual test input
$$
                X=\lfloor L(t,g)\rfloor+z+R(t,g).
$$
Thus the initial value of z is **zero**. On an actual
path z is always nonnegative since the real value is the
sum of L and a positive remainder, with fractional part R.

The centered remainder $V=X-L(t,g)$ evolves through each
branch according to $V\mapsto(3^e V+e)/2$, using the
actual branch bit e of X. This holds because the multiplier
on L gives the next exact L. On a specified test not yet
known to belong to a path we still have $|V|\le z+1$.
In particular an upper calculation from $z+1$ using the
same branches dominates **absolute** remainder size at
every date. For the next prescribed offset the necessary
real upper bound is just this quantity plus one. All the
height cap estimates in Products §5 and Alternating §2
therefore hold, replacing the thresholds by one less
in the moment estimates. The capacities and lists of
offsets count only the centered integers z.

For a block of length n and prescribed grade increment q
the exact integer-part test uses the output value
$\lfloor L(t+n,g+q)\rfloor+z'$ for the next prescribed
offset $z'$. For the approximate test in Products §3 and
Alternating §3, take the floor of
$$
     L(t+n,g+q)+\text{the intercept from the final u branches}.
$$
Use this only on the prescribed grade. This is still a
table on the same binary data. The absolute error before
flooring the real expression is bounded by running the
first $n-u$ branches on $z+1$ and multiplying by the last
u linear factors. The same square-root estimate applies.
Since a synthetic remainder can have either sign, discard
a small neighborhood of **both zero and one** for the
ending $R(t+n,g+q)$. Both have the same grid bounds as
before, prior to imposing the grade event.

Neither the cost of a binary Fourier mode nor the exact
interval bound (A6) changes, as the extra integral
translation is fixed at the prescribed state. In
particular no count of possible L values occurs after
fixing the dates and grades. The arguments for products
and lower trits are unchanged. Reconstruction adds back
the known integral part of L at the last cut. This proves
the extension.

## 3. The critical and supercritical sizes

For either comparison let $t=t_d(p/Q+j)$ be the full
landing time, and $Y=A_d(p/Q+j)$ the odd integer landing.
One may in particular observe jointly
$$
                 t,\quad Y,\quad Y-3^d 2^{-t} j .
$$
The last value is the exact positive remainder, including
the initial fraction. When $j$ is on the scale $(4/3)^d$,
the linear term is of order one at $t=2d$ and can change
by exponential factors on the clock fluctuation scale.
This is the region of the transition experiment in
[PR 248, Invariant §1][transition], with different sampling
of the integer part. Even if j grows far beyond this scale
the same finite comparison is valid.

For $j\ge 2^{4d}$ a universal compact landing approximation
fails. Indeed $T(x)\ge x/2$ for positive x, so $Y\ge 2^d$
whenever $t\le3d$. For example, for each d take j additionally
divisible by $2^{3d}$. Until date $3d$ the parities are
those at $p/Q$ with no offset. Under the full unit law
$t\le3d$ has probability tending to one.

First consider $p/Q$ with p
odd, an event of probability exactly one half. These
points are dominated up to a constant by the weighted
odd grid of [PR 239, Triadic §2][triadic], since f there is bounded below on
$(0,1)$ by [PR 229, Density (1)][density]. Its second
moment bound in (5) gives $t\le3d$ except on a set of
vanishing probability. For p even, split by any fixed
initial number i of twos. The stripped numerator is
a positive odd unit below Q. Each has at most one initial
p for that i and the same domination works, absorbing
the fixed i in the deadline. The remaining tail of initial
twos has mass $O(2^{-i}+1/Q)$ after a cutoff at i.
This proves the claim. This example also explains why
the extension is a comparison to the full unit experiment
with the **same** j.

[transition]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/invariant/TRANSITION.md
[triadic]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TRIADIC.md
[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
