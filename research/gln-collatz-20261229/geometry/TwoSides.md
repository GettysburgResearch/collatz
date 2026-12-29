# Two-sided conditional uniformity on a single orbit

**Explore · PROPOSED.** This uses only [PowerWindows](PowerWindows.md)
and the elementary entropy argument below. Binary logarithms are used.
The numbers of distinct states, the height range and the lag window all
matter. We do not assert that every escape or cycle has the prescribed
height profile. In particular these are conditions on actual trajectories,
not on independently generated words.

Related work in [PR 264, moving binary windows](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/cycle-pressure/Windows.md)
uses the rigidity of multiplication by 2 and 3 to extract a Lebesgue
part from an unconditional weak limit. Here both bases are included,
the *same selected dates* can work on both sides, and the estimate on
those dates is conditional on whole revealed words and adversarial labels.
This proof uses no ergodic rigidity theorem. It samples by number of
odd departures on one side and number of shortcuts on the other.

## 1. Claim and experiment

Take $K$ consecutive distinct odd Collatz states in $[M,FM]$ with a fixed
$F>1$, $M\to\infty$, and $\log K/N\to h>0$ where $N=\log M$. A lap
of a primitive cycle is allowed. Put
$$
 \gamma=\log 3,\qquad \theta=H_2(1/\gamma)=0.94995\ldots .
$$
Write $x_i$ for the odd states and $2^{g_i}x_{i+1}=3x_i+1$.
The shortcut sends $2u$ to $u$ and $2u+1$ to $3u+2$.
Keep dates $i$ a distance at least $10\lceil N\rceil$ from both ends,
or use all dates cyclically. Denote this set by $J$.

Fix $0\le a<h/\theta$ and put
$$
                 H_*=(h-\theta a)/(1-a).
$$
Choose integer offsets $D_2,D_3\ge0$ and two intervals of consecutive
positive lags $\mathcal L_2,\mathcal L_3$ of common length $L\to\infty$.
Write $m_p=\max\mathcal L_p$. Assume
$$
           D_2+\gamma m_2\le aN+o(N),\qquad
           \gamma D_3+m_3\le aN+o(N).                           \tag{7}
$$
Fix $0<\beta<H_*$, $0<\delta<\beta$. Let
$r_p=\lfloor\log_p(L/2)\rfloor$.

* On the binary side at lag $t\in\mathcal L_2$, reveal the $t$ preceding
  gaps of $i$ and the first $D_2+1$ shortcut parities from $x_i$.
  Put $S_t=\sum_{u=i-t}^{i-1}g_u$. Observe
  $$
       V_{2,t}=x_{i-t}/2^{S_t+1+D_2+r_2}\pmod1.
  $$
* On the ternary side at lag $t\in\mathcal L_3$, reveal the $D_3$
  preceding gaps of $i$ and the first $t$ shortcut parities from $x_i$.
  Let $Q_t$ be their odd count and observe
  $$
       V_{3,t}=T^t(x_i)/3^{Q_t+D_3+r_3}\pmod1 .
  $$

Write $W_{p,t}$ for the specified revelations. They determine the whole
lower suffix under the $r_p$ tested digits. Add any label $Z_p$ of
$i$ taking at most $L^{\beta-\delta}$ values. It can depend on the
whole trajectory and the selection below, but the assignment must be
fixed as $t$ varies.

For either side separately there exists a set $G_p\subset J$ with
$$
             |G_p|/|J|\ge (H_*-\beta)/(\theta-\beta)-o(1) .     \tag{8}
$$
For **every** $G\subseteq G_p$ of relative size $w=|G|/|J|>0$,
sample $i$ uniformly on $G$. With $e(v)=\exp(2\pi i v)$, for every
integer $0<|u|\le L^{\delta/2}$ we have
$$
 \frac1L\sum_{t\in\mathcal L_p}
   \mathbb E\left|\mathbb E(e(u V_{p,t})\mid W_{p,t},Z_p)\right|^2
                         \ll w^{-1} L^{-\delta/2}.               \tag{9}
$$
The selection $G_p$ does not depend on the additional labels or modes.
Therefore, if $2H_*>\theta+\beta$, we may use the *same*
$G=G_2\cap G_3$ on both sides, of relative size at least
$$
                    (2H_*-\theta-\beta)/(\theta-\beta)-o(1).    \tag{10}
$$
In particular if $h\ge1/2$, for offsets and lags $o(N)$ and
$\beta=0.02$ there is a common set of relative size at least $0.032$
for all sufficiently large inputs. The same phenomenon holds for
a sufficiently small positive linear budget $a$. No external
irrationality assumption is needed for the conditional result at $h\ge1/2$.

For any limiting positive $w$, equation (9) implies conditional
equidistribution in mean over the lag and the data. For example,
each fixed continuous function on the circle has conditional average
converging in $L^2$ to its integral, by finite trigonometric approximation.
The same holds for interval indicators by continuous majorants and
minorants. This conclusion is for two tests on the same rows, not a
claim of independence of the two simultaneous observations.

## 2. Entropy at a central date

Temporarily sample uniformly over all odd dates, pad the final missing gap
by 1, and take words cyclically. Write $A_j$ for the entropy of $j$
successive gaps. These entropies have nonincreasing increments by
stationarity and conditioning. For real windows of length $O(N)$,
telescoping gives
$$
 \sum g_i=\gamma j+O_F(1)
$$
over $j$ gaps, because all heights stay in the stated strip and the total
log correction is $O(j/M)$. The same estimate with a different constant
holds across a padded boundary. The individual gaps are bounded in
terms of $F$. Hence
$$
 A_j\le\theta\gamma j+O_F(\log(2+j)),\qquad
 A_{\lceil N/\gamma\rceil+C_F}\ge\log K-o(1)
$$
for a sufficiently large fixed $C_F$. For the first bound count the
positive compositions of the total gap by the binomial estimate. For
the second bound the word fixes the low bits of the initial state through
one more than its total number of halvings, by iterating the affine
recurrence to the terminal odd state. Take enough bits to exceed the
diameter. The $O_F(N)$ boundary starts cost $o(1)$ entropy by revealing
a flag and, when necessary, the initial index. Since $K$ grows
exponentially in $N$, changing to $J$ or dropping end positions has this
same negligible effect on entropies of the words we use.

Thus whenever $j+d\le aN/\gamma+o(N)$, $d\to\infty$, concavity gives
$$
                    A_{j+d}-A_j\ge (H_*-o(1))\gamma d .        \tag{11}
$$
In detail take the secant slope from $j$ to
$\lceil N/\gamma\rceil+C_F$, use the upper bound at $j$, and note that
$(h-\theta v)/(1-v)$ is nonincreasing since $h\le\theta$. All indices
below are in this range. Describing a length-$b$ future shortcut word
from an odd start is equivalent, up to $O_F(1)$ boundary bits, to giving
$\lfloor b/\gamma\rfloor$ complete gaps, by the total-gap estimate.
The shortcut word is equivalent to $x_i\bmod2^b$. Two inputs differing
by an odd multiple of $2^j$ have the same first $j$ shortcut parities
and opposite next parities. This proves the equivalence.

For binary let
$$
 Y_2=\lfloor x_i/2^{D_2+1}\rfloor\bmod 2^{r_2}.
$$
Under uniform sampling on $J$, (11) and the last equivalence give
$$
 H(Y_2\mid W_{2,m_2})\ge(H_*-o(1))r_2 .
$$
Given each value of $W_{2,m_2}$, the number of possible $Y_2$ is at
most $2^{(\theta+o(1))r_2}$. Indeed the extra $r_2$ shortcut parities
have $r_2/\gamma+O_F(1)$ ones, also for an incomplete initial gap.

For ternary set
$$
 Y_3=\lfloor x_i/3^{D_3}\rfloor\bmod 3^{r_3}.
$$
The $D_3$ preceding gaps already fix $x_i\bmod3^{D_3}$.
Thus giving $Y_3$ is equivalent to giving $x_{i-D_3}\bmod3^{r_3}$,
since the gaps give the exact affine equation and 2 is a unit.
The preceding extra $r_3$ gaps determine this residue. Conversely
they have only $O_F(1+r_3)$ possibilities for that residue. To check
this for a block of $b=r_3$ gaps with start $x$, end $y$, total $A$
and partial sums $A_j$ before the $j$th odd departure, write
$$
   2^A y=3^b x+C,\qquad C=\sum_{j=0}^{b-1}2^{A_j}3^{b-1-j}.
$$
There are $O_F(1)$ possible totals $A$. Each summand is $O_F(3^b)$,
so $C\bmod3^b$, given by $A$ and the known residue of $y$, leaves
$O_F(1+b)$ possibilities for $C$. Each fixes $x\bmod2^A$ and thus
all $A$ parities of that block. The entropy lost is $O_F(\log(2+b))$.
Applying (11) to extend a window on its **left** now gives
$$
 H(Y_3\mid W_{3,m_3})\ge(H_*-o(1))\gamma r_3 .
$$
The composition count gives at most $3^{(\theta+o(1))r_3}$ possible
values per condition. In particular the prefix cost here is governed by
the growth of the added block, even for a large offset $D_3$.

## 3. Selecting dates and retaining the conditioning

Use the original uniform law on $J$ to define $G_p$ by
$$
   \Pr(Y_p=Y_p(i)\mid W_{p,m_p}=W_{p,m_p}(i))\le p^{-\beta r_p}.
$$
In each fibre the complementary set uses at most $p^{\beta r_p}$
symbols. Give the membership flag, then encode $Y_p$ within the
appropriate support. The entropy bounds in §2 imply (8).

On any $G\subseteq G_p$ and with any allowed label, the probability
of guessing $Y_p$ given $W_{p,m_p},Z_p$ is at most
$w^{-1}L^{\beta-\delta}p^{-\beta r_p}$. In each original fibre one
uses a list of at most the number of labels, and every included
symbol has original conditional probability at most $p^{-\beta r_p}$.
After reducing $Y_p$ modulo $p^{r_p-v}$ this bound increases by at most
$p^v$. Each collision probability is bounded by the corresponding
optimal guess probability.

For a binary test, each pair in a common revealed fibre has difference
of observed phases
$3^{-t}(Y_2-Y'_2)/2^{r_2}$ modulo one by the affine equation.
The ternary difference is $2^{-t}(Y_3-Y'_3)/3^{r_3}$ modulo one.
Thus the proof of [PowerWindows (5)](PowerWindows.md) applies, including
the fixed offsets. Remove $v=v_p(u)$ powers from the conductor.
Now $p^v\le L^{\delta/2}$ and $p^{r_p}\asymp L$, so the period is
at most $L$. The last guess bound proves (9). Finally (10) follows
by inclusion-exclusion.

## 4. What does not follow

A threshold event chosen *after the lag* can be a new label for each
lag. It is not one fixed assignment as required by (9). The centre
distribution can also become deterministic after a long enough word.
In particular the estimate does not prove fairness of a departure
parity, and does not preclude an integer cycle. In the regime $h<1/2$
the separate tests can still have positive selected mass even when the
guaranteed intersection in (10) is empty.
