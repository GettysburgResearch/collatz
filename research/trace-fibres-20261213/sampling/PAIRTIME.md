# Angular correlations with the two exact clocks

**PROPOSED written theorem.** For two angular inputs separated
by a diffusive shift, we compute the probability that their
elapsed times differ by *exactly* that shift. The result uses
[LAW](../angle/LAW.md), [DETAIL](../angle/DETAIL.md) and
[SIGNED](../angle/SIGNED.md), with their stated inputs. The
extra phase changes the angular center but leaves the
conductor calculation unchanged.

For a unit $u\bmod 3^n$ take its odd representative a in
$(0,2\cdot3^n]$. From $x=a/3^n$, run the next-odd map
$S(x)=(3x+1)/2^{v_2(3x+1)}$ exactly n times. Denote by
$Y_n(u)=S^n x$ the positive odd integer obtained and by
$T_n(u)$ the total of these n valuations. Use u uniform on
the unit group and write $u'=2^j u$ for an integral shift j.
For any $j/\sqrt n\to v$, positive or negative, put
$$
        \Delta=T_n(u')-T_n(u)-j,\qquad P(v)=
                             \operatorname{erfc}(|v|/\sqrt8).
$$
Then, in total variation of finite measures on odd pairs,
$$
 \boxed{\displaystyle
   \Pr\{(Y_n(u),Y_n(u'))\in\,\cdot\,,\ \Delta=0\}
                   \longrightarrow P(v)\,\operatorname{diag}_*\pi_* .}     \tag{1}
$$
Here $\pi_*$ is the unit landing law from LAW. For any
**fixed nonzero** integer d the corresponding mass with
$\Delta=d$ tends to zero. In fact, on deleting $\Delta=0$
the residual pair law tends to
$(1-P(v))\pi_*\otimes\pi_*$ by LAW (2).

## 1. Twisting the transport

Fix a real $\theta\bmod2\pi$ that does not equal the angle
of 2 in any multiplicative character of any trit unit group,
including the trivial character. The excluded set is countable.
For any bounded odd-integer mark f define
$$
       H_n(u)=e^{i\theta T_n(u)}f(Y_n(u)),\qquad
       K_\theta=\sum_{g\ge1}2^{-g} e^{i\theta g} R^g,
                    \qquad R h(u)=h(u/2).
$$
We claim
$$
       e^{i\theta j}\mathbb E H_n(u)\overline{H_n(2^j u)}
                  \longrightarrow P(v)\,\pi_*(|f|^2).               \tag{2}
$$
We give the changes needed in the estimates of LAW.

In SIGNED §3 include the phase of the entire elapsed time
with the terminal mark at each starting point. The replacement
using SIGNED (1) still works because that estimate retains the
exact elapsed time to the cut and the exact value there.
In the one-step recurrence the exponential of the peeled gap
contributes precisely $e^{i\theta g}$. Absolute errors and the
passage to the squared norm are unchanged. Thus SIGNED (6)–(7)
apply with $K_\theta$, including the version at physical density
$\frac12 1_{(0,2]}$ used in LAW. This holds even for projection
onto constants, by taking expectations of the estimates on the
first unit group. Each fixed finite projection tends to zero
as $n\to\infty$, by first keeping a large buffer fixed then
increasing it. Indeed all the multipliers of $K_\theta$ there
have modulus strictly below one.

Use $D_r=E_r-E_{r-1}$ for differences of low-trit conditional
expectations, $G_r=D_r H_{r+h}$ and $c_j$ as in DETAIL,
using the same buffer $h=\lceil r^{1/512}\rceil$. The estimates
DETAIL (1)–(2) hold unchanged. In each list a joined pair
at a common raw date has equal states and equal counts.
Consequently both its terminal values and its *entire elapsed
times* agree, as the endpoint still lies ahead. The phases
therefore preserve constancy on every tested class and all
the bounds after subtracting the reference mark. The proof
uses no measurability of this mark from the integer endpoint
alone.

## 2. Twisting the correlation

For $n=r+h+t$ approximate $D_r H_n$ by $K_\theta^t G_r$
at the same cost as LAW (3). Let $p_t$ be the law of the
difference of two independent totals of t geometric gaps.
After multiplying the correlation at shift l by
$e^{i\theta l}$, the resulting expression is
$$
                \sum_j p_t(j-l)\widetilde c_j,\qquad
                     \widetilde c_j=e^{i\theta j}c_j .
$$
Indeed the two shifts g and $g'$ in the operators produce
a correlation at $j=l+g-g'$ with factor
$e^{i\theta(g-g')}$. The new coefficients have identical
absolute values to the old and the same conjugation symmetry.

It follows that LAW (4) holds for the phased correlation,
with $a_r=(8\pi)^{-1/2}\sum_{|j|\le r^{1/8}}\widetilde c_j$.
At zero shift the correlations are again squared energies.
Their total over $r\ge1$ tends to $\pi_*(|f|^2)$, since the
mean tends to zero and the marginal landing law converges.
Thus the bounds at both ends of the conductor range in LAW §2,
and the inversion in LAW §3, apply with this new total.
In LAW (9) take the conductor weight identically one, with
the same outside phase $e^{i\theta j}$ as above. The integral
there gives (2). If the total is zero (2) follows directly
by Cauchy–Schwarz.

## 3. Extracting an atom

Polarization of (2) gives the corresponding two different
marks f and g, with $\pi_*(f\overline g)$ on the right.
Integrate over $0\le\theta<2\pi$ with normalized Lebesgue
measure, multiplying by $e^{i\theta d}$. The left side selects
$\Delta=d$ and dominated convergence applies to the right
side for every fixed d. The limit vanishes for nonzero d.
For $d=0$, testing individual locations and using tightness
from the marginal laws gives (1). This computes the
contribution of equality of the two **adjusted** clocks.
It does not identify a first joining date.

## Relation to FLOW

This is an alternative proof of the two-point, same-depth
clock comparison of [FLOW (2)](../flow/FLOW.md) using the
twisted Fourier argument instead of the conditional Brownian
block comparison. The statement for fixed nonzero differences
also follows from FLOW by localizing about the continuous
diagonal and subtracting its exact ties.
