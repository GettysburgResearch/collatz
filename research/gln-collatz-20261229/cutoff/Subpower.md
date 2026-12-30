# Shorter than every fixed power of the ternary modulus

**Explore · PROPOSED · source-qualified.** We use
[Alternating (A4)](Alternating.md), hence [Code](Code.md),
[Sparse §2](../analytic/Sparse.md) and their inputs. The only
additional exponential-sum input is Korobov's estimate as
stated in [Fuchs, Lemma 7 (10)][fuchs]. All logarithms here
are natural.

## 1. A deterministic orbit of a unit

Let $Q=3^d$ and $3\nmid A$. Sample a uniform exponent s in
any interval of H consecutive integers and put $p=[2^s A]_d$.
For every
$$
                       H\ge\exp(d^{.94})                         \tag{S1}
$$
the conclusion (A4) holds, comparing this p to a uniform
unit in $(0,Q)$. This is shorter than $Q^\delta$ for
every fixed $\delta>0$ at sufficiently large depth.

Indeed a nonconstant character reduces to a unit numerator
at a conductor $3^k$ for $1\le k\le d$. The powers of two
run over all units in a period of length $2\cdot3^{k-1}$.
Remove complete periods. If the remainder length N is
below $\exp(d^{.94}/2)$ its contribution to the difference
of means is negligible. Otherwise the complete-period
mean is zero since $k\ge2$, and the cited estimate gives
for a unit a absorbing the initial time,
$$
 \left|N^{-1}\sum_{j=1}^N e(a2^j/3^k)\right|
       \ll \exp(-c(\log N)^3/(k\log3)^2)
       \le \exp(-c'd^{.82}).
$$
As $.82>.81$, this proves (A3) for all sufficiently large d.

In particular, (P1) of [Powers](Powers.md) holds for (S1),
including all the offset choices there. For offset zero use
(A4) followed by exact evolution down to an integer, then
[Rotation §2](Rotation.md) for the uniform unit. To obtain
simultaneous agreement of every offset up to a fixed power
of d use [Lifts (L2)](Lifts.md) on the first
$\lceil(\log d)^4\rceil$ bits, as in Powers §2.
These bits are uniform up to exponentially small error in
$D=d^{.81}$ under both laws by (A3) and the single-mode
bound of Alternating §3. Thus even choosing the offset
after observing the input is allowed in (P1).

## 2. Consequence for the pointwise density

In [Uniform (U1)](Uniform.md) one may take
$$
         b=o(J),\qquad d=O((\log J)^{1.06}).                    \tag{S2}
$$
In particular a lower bound arbitrarily close to one in
upper limit for $B_{a_J}(J)/J$ **on just one sequence**
of these rational shifts would prove ordinary Collatz.
The denominators $2^b3^d$ are in reduced form. The new
range allows the trit part alone to exceed every polynomial
in J. There is no lower bound of the required strength here.

Indeed with $d\to\infty$ any $H\asymp J$ satisfies (S1)
under (S2), since $.94\cdot1.06<1$. The proof in Powers §3
now applies unchanged. In particular $d^2=o(J)$ and the
bounded-variation arguments for the terminal deadlines
retain a margin. The bounded d case is already in Uniform.
For the rate in the pure trit sampling comparison one may
also use [Averages](../analytic/Averages.md) directly,
replacing Products (D2) by (A4). The mesh approximation
there has variation at most $\exp(\sqrt d)$ for large d,
and each polynomial offset fits. In estimating the small
cells for the digit test one uses (A3) with discrepancy
$O((1+d)e^{-D}+3^{-d})$ on each interval, by Fourier
inversion and counting units. This covers the extra
$2^{O(d^{1/4})}$ cells. For $d>(\log_3 J)/2$ all inverse
powers of d still suffice, and even $H\asymp J/(\log J)^K$
satisfies (S1) for each fixed K.

## 3. A limitation

One cannot simply extend (P1) to all initial intervals
of length d by adjusting the estimates. For $A=1$ and
$0\le s<d$ there is no reduction of $2^s$ at all.
The initial stripping of powers of two sends every
$p/Q$ to the same rational $1/Q$. Thus the landing law
is a point mass, separated in total variation from the
nondegenerate law $\pi_*$. This example concerns (P1).
It gives no converse about (S2) and does not settle the
intermediate interval lengths.

[fuchs]: https://jtnb.centre-mersenne.org/item/10.5802/jtnb.369.pdf
