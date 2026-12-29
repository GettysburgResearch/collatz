# Fixed budgets and the two extremal grades

**Explore · PROPOSED.** This extends [Optimal §§2–3](Optimal.md) to any
fixed budget. The finite prefix argument uses [Window §§2–3](Window.md)
and the clock and order estimates in [Optimal](Optimal.md). Its scalar
merger input is [PR 248, Pair][pair]. The last section on marks is
source-qualified separately. A part of the result has a direct
interpretation as Brownian last-passage percolation.

## 1. Limit

Use $h$ fair bits, shortcut time and the grade convention of
[Window (1)](Window.md). At date $t$ let $P_k^+(t)$ and $P_k^-(t)$ be
the largest and smallest grades reachable through $t$ spending at most
$k$ violations. Allow multiple violations at any one division. In fact
the limit is unchanged if at most one is allowed per division, as
explained below. The ordinary grade is $P_0$.

Fix $K$. Take $2K+1$ independent Brownian motions
$B_0,B_k^+,B_k^-$, $1\le k\le K$, each of variance rate $1/4$.
Set $Y_0^+=Y_0^-=B_0$ and recursively
$$
 \begin{aligned}
 Y_k^+(t)&=B_k^+(t)+\sup_{0\le s\le t}(Y_{k-1}^+(s)-B_k^+(s)),\\
 Y_k^-(t)&=B_k^-(t)-\sup_{0\le s\le t}(B_k^-(s)-Y_{k-1}^-(s)).
 \end{aligned}                                                     \tag{1}
$$
Thus the upper path takes the maximum over handoffs in time order
from $B_0$ to $B_1^+$ through $B_k^+$, adding the increment of the
current path between handoffs. The lower path takes the minimum
with the minus family. The base is shared.

**Claim.** Jointly over the two signs and all levels,
$$
     \frac{P_k^\pm(\lfloor th\rfloor)-\lfloor th\rfloor/2}{\sqrt h}
                         \ \Longrightarrow\ Y_k^\pm(t)
                  \qquad (0\le t\le1) .                            \tag{2}
$$
Use linear interpolation and the uniform topology. Endpoint moments
of every fixed order converge as well. The bounding trajectories in
the proof can be important even when one cares only about the end
of the window.

## 2. Attaining the limiting grades

We run hypothetical comparisons at each level. A trajectory chosen at
a date is a path to **that** date. It may replace its whole history
at the next date, using only the new low prefix. At level zero keep
the ordinary path. Initially every path is the base.

### Updating the upper and lower comparisons

At a new division compute first the ordinary next state and grade of
each old choice, called its candidate. In increasing order of $k$,
take as parent the **updated** comparison of the same sign at $k-1$.

* Upper level. Keep the candidate if its grade is strictly above
  the parent grade. Otherwise take the parent with one extra $E$
  at this division. This puts the comparison two grades above the
  parent.
* Lower level. Start inactive. While active keep the candidate if
  strictly below the parent and otherwise take the parent, becoming
  inactive. While inactive follow the parent and try five-division
  blocks as in [Optimal §2](Optimal.md). A test starting at $t$
  requires that the parent's path continues ordinarily **without
  replacement** through $t+5$, and that its state at $t+1$ is
  $14\bmod16$. At the end of a successful block take that parent
  with an edit at $t+1$ instead, using the edited state continued
  ordinarily through $t+5$. It is one grade below the parent.
  Become active then. After any failure begin a fresh block.
  A test unfinished at the deadline makes no change.

All chosen histories have cost at most their level. A parent followed
passively through an interval counts as uninterrupted if the actual
history it uses has extended ordinarily throughout it. The modulo test
can be evaluated using the candidate ordinary continuation from the
start of the block even when interrupted. It then passes with conditional
probability $1/16$ before imposing the no-interruption requirement.

Write the centered grades of these choices as $C_0=M_0$ and
$C_k^\pm=M_k^\pm\pm L_k^\pm$. The $M$ are martingales summing the
candidate ordinary parities minus $1/2$, with no replacements in a
summand. The fresh parity uses the selected state just before the
step, of odd slope in the unread input. The processes $L$ are
nondecreasing, counting the sizes of the grade adjustments at
replacements. For an inactive lower comparison the candidate is
the parent's candidate and the parent can only adjust downward,
so this sign holds there too. In either direction the adjustment
increases only when the resulting gap to the parent is at most two.
Since the chosen grades are ordered, for the upper sign we have
$$
        0\le L_k^+(t)-\max_{0\le j\le t}
                           (C_{k-1}^+(j)-M_k^+(j))\le2 .           \tag{3}
$$
The lower sign uses $M_k^--C_{k-1}^-$. This follows by checking the
last increase. At any starting prefix the **further** growth is
bounded by two plus the maximal absolute changes of the parent
and the new candidate sum on the remaining interval, by subtracting
the starting ordered grades. Induction over the fixed number of
levels and the martingale maximal inequality give Gaussian tails at
scale $\sqrt h$ for both the growth and the largest absolute grade
change after centering. These estimates are uniform over starting
prefixes. In particular every additional expected adjustment total is
$O_K(\sqrt h)$.

From any prefix, the expected remaining number of interrupted steps
and of inactive lower dates are also $O_K(\sqrt h)$. For the upper
choices an interruption costs a positive adjustment. For the lower
choices argue by induction over levels. A successful test costs at
least one in adjustment. A return to inactivity, even at equal grade
with a change of state, costs at most one occurrence per success
plus one. An inactive step following the parent can be interrupted
only if the parent is. Thus each level has the stated bound on
interruptions. Count tests started with time to complete. The
expected number passing the ordinary modulo test is $1/16$ of their
expected number, by conditioning at their starts. Such a pass is
either a success or a block with a parent interruption. The blocks
at one level are disjoint. The two possibly partial blocks at the
ends cost at most ten dates. This gives the inactive-date bound.

### Joint clocks

For all pairs of distinct candidate sums the mismatch clock through
$t$ is $t/2+o_{\Pr}(h)$ uniformly in $t\le h$. We spell out the
extension to many comparisons of the line argument in
[Arcsine §2](Arcsine.md). Test dates after the initial one with
all lower comparisons active just before the step. On these dates
all chosen grades are strictly ordered. The omitted dates have
expected count $O_K(\sqrt h)$ even on a suffix conditional on
the prefix.

For a pair let $G$ be the ordered grade difference before a step.
The candidate change is a predictable hold or a fair sign. At
a test date the expected candidate change of $|G-g|$ is one just
when $G=g$ and a sign is to be used, and zero otherwise. Updating
afterwards alters this by at most the two adjustment amounts.
Summation, the maximal bounds and the omitted-date estimate show
$O_K(\sqrt h)$ expected signed departures from each $g>0$. The same
bound holds for visits to $g$, grouping consecutive holds up to their
signed departure, with a new visit after each interruption. Extra
visits are charged to interruptions, omissions or the deadline.
From any prefix of gap $g_0$ the estimate sharpens to
$C_K\sqrt h\exp(-c_K(g-g_0)^2/h)$ by the first hit and the conditional
maximal bounds.

On a visit the mean duration including departure is bounded by
$2+v_2(3^g-1)$, since interruption only shortens the ordinary
agreement test. All gaps are $O_K(h)$, so the progression summation
of Arcsine (4) bounds conditional expected occupancy of any specified
slope modulo $2^\ell$ by
$C_K((1+\ell)h2^{-\ell}+\sqrt h\log(2+h))$. As there, predict
ordinary $b$-letter continuations at test dates. The line intersection
bound and conditional occupancy give a limiting second moment
$O_K((1+b)^2)$ for their empirical density relative to uniform word
pairs. Replacing the predictions by actual ordinary words costs
vanishing mean square at fixed $b$ by the disjoint-block variance
bound. The subsequent replacements and omissions affect a fraction
$O_K(b/\sqrt h)$ in expectation. The uniform fraction of word pairs
whose mismatch frequency differs from half by more than $\epsilon$
is at most $2e^{-2\epsilon^2 b}$. Cauchy–Schwarz and then $b\to\infty$
give the clock, first at fixed fractions and then uniformly.

The scaled predictable covariance matrix thus tends uniformly in
probability to $tI/4$ on $[0,1]$. The bounded-increment martingale
functional central limit theorem gives the independent Brownian
motions. The running supremum is Lipschitz in the uniform metric,
so (3) and the lower version give the joint limit (1) for the
attaining comparisons.

### At most one edit per division

If simultaneous edits are forbidden, the following change to the upper
choices works. On a step where the candidate does not beat the updated
parent, first use the parent's history through the **previous** date,
continued ordinarily this step and then with one $E$. Keep that choice
if it beats the updated parent, otherwise take the updated parent itself.
The grade is now at least the parent grade, and at each replacement
the gap is at most two. The adjustment is nonnegative. To ensure that
dates of equality are negligible one needs a little more: when the
parent updates ordinarily the extra $E$ always succeeds, giving strict
separation and a positive adjustment. In fact every replacement here
has positive adjustment except possibly on a parent interruption.
Thus by induction the expected number of interruptions and dates of
equality is $O_K(\sqrt h)$ also from any prefix. Omit equalities in the
clock test. The argument for (3) and everything else is unchanged.
For the lower rule the successful block has an ordinary parent
throughout, so the extra restriction already holds.

## 3. Bounding every schedule

This part uses comparison paths, which need not be attainable. Again
we give details since a union bound over all possible schedules would
lose the asserted constants.

Divide $[0,h]$ into $J$ intervals of equal length up to rounding,
with $J$ fixed until the prefix limit. Set $\delta=J^{-1/4}$ and
$\mu=J^{-2}$. With limiting upper error at most
$$
             C_K J^{3/2}\exp(-c_K\delta\sqrt J)                    \tag{4}
$$
every actual path has centered movement at most $\delta\sqrt h/4$
in each interval. Indeed at a left endpoint the family of **all**
reachable labels has expected grade span and expected total
square-root cost $M$ each $O_K(\sqrt h)$ by Window (6),(8) on
the prefix to that date. Split it into cells of width
$W=\lceil\sqrt{h/J}\rceil$ and allow a fresh $K$ edits in each cell.
The sum of the factors $1+M_{\rm cell}/W$ over occupied cells has
expectation $O_K(1+\sqrt J)$ since the cell count is at most two
plus the span divided by $W$. Window (6) on each interval and the
union bound give (4), absorbing the initial cell width.

Use the base path at level zero. At the first right endpoint initialize
artificial upper levels successively at a gap $\lceil\delta\sqrt h\rceil$
above the previous level. Initialize lower levels symmetrically.
Thereafter on each interval use the ordinary continuation of each
comparison. At its right endpoint reset the upper grades in increasing
order of level to
$$
   \max\{\text{incoming own grade}+\lceil\mu\sqrt h\rceil,\
            \text{updated parent grade}+\lceil\delta\sqrt h\rceil\}.
                                                                    \tag{5}
$$
Use the corresponding minimum and subtractions for the lower levels.
At any reset at date $u$ with new grade $p$, take the state
$\lfloor3^p2^{-u}x\rfloor$. Abandon on a negative proposed grade.
The reset only needs the low $u$ bits to specify the affine state.

The centered artificial grades are tight on the $\sqrt h$ scale over
the entire window, taking $h\to\infty$ before $J\to\infty$. To see
this sum the individual centered ordinary increments in martingales
$Z_k^\pm$, zero on the initial interval and frozen on abandonment.
Use the true centered base throughout. At each right endpoint the
accumulated upper adjustment above $Z_k^+$ is between the running
maximum there of
$\text{centered updated parent}-Z_k^+$ and that maximum plus
$\delta\sqrt h+J\mu\sqrt h+O(J)$, by (5). The maximum is over right
endpoints starting with the first. There is the analogous lower bound
for the opposite sign after negation. Martingale maximal estimates
and induction over $k$ prove tightness, including proposed resets,
so abandonment costs $o(1)$ for fixed $J$.

Through each interval after initialization the artificial paths have
centered movement at most $\delta\sqrt h/4$ outside error
$C_K J\exp(-c_K\delta^2J)$ by the martingale bound. This also holds
for the base in the initial interval. At each right endpoint the reset
upper grade of level $k\ge1$ is above **every** actual grade of cost
at most $k$ by at least $\mu\sqrt h/2$ outside these errors, (4)
and a vanishing error for fixed $J$. To verify this, a path using
a violation in that interval had cost at most $k-1$ at entrance.
The actual movement bound and the artificial parent movement bound
place it at most $\delta\sqrt h/2$ above the incoming artificial
parent, which only increases at reset. At the initial interval use
the same comparison directly with the base, including the unedited
path. For a path spending nothing in a subsequent interval use
simultaneous approximate order in [Optimal §3](Optimal.md) against
the artificial path at its level from the separation established
at entrance. It can reverse by at most $o_{\Pr}(\sqrt h)$ before
the new reset, which restores the required separation. All entering
grades are within a tight centered range by Window (6) and the
preceding bound. All residuals are polynomial simultaneously by
the moment union bound over the polynomially many fixed schedules,
since $K$ is fixed. This proves the induction. The lower argument
reverses the comparisons.

In the iterated limit the artificial levels have law (1) at the grid
points, interpolated across the grid. Indeed all pairs start each
ordinary interval separated by at least $\delta\sqrt h$, so with
limiting upper exception $C_KJ\exp(-c_K\delta^2J)$ there are no
ties within these intervals. Up to a first tie on each interval
the mismatch clock is half the elapsed time up to $o_{\Pr}(h)$ by
[Collisions (6)][coll], uniformly for tight scaled entering gaps
and arbitrary integer shifts, as in Optimal §3. Use the union bound
at fixed $J$. Thus the scaled predictable covariance of the $Z$ and
base converges to $tI/4$ in the iterated limit, since the ignored
first interval has duration $1/J$ on that scale. Apply the martingale
functional central limit theorem and the running-maximum bounds
following (5). The omitted initial duration, the grid spacing and
the scaled inflation $\delta+J\mu$ all vanish. Formally one can
take any sequence $J\to\infty$ and then $h$ sufficiently large for
each $J$ to make the fixed-grid errors vanish, including all clock
errors at tolerance $1/J$. This proves the iterated assertion by
diagonal selection.

At any fixed time the attainable and comparison bounds therefore have
the same limiting marginal law at each level. The actual extrema are
sandwiched up to vanishing errors. Their difference from the attaining
grades, scaled, goes to zero in probability at that time, since every
ordered subsequential pair with identical marginal laws agrees almost
surely. To pass to paths, the actual extrema have modulus of continuity
controlled by (4): an earlier maximizing or minimizing choice has an
ordinary extension, and every later choice has an eligible prefix.
Thus the movement bound applies to the extrema as well. This proves
(2). The exponential estimate Window (6) gives uniform integrability
for fixed moments.

## 4. Low-prefix selection

Under the additional inputs of [Arcsine §3](Arcsine.md), let $x$ be
uniform in $[2^n,2^{n+1})$, $h/n\to\beta\in(0,1)$ and use the Boolean
mark and $\alpha$ of [Optimal §1](Optimal.md). Put
$$
   W_K=\max(Y_K^+(1)-B_0(1), B_0(1)-Y_K^-(1)),\qquad
   c=\sqrt{\alpha\beta/(1-\alpha\beta)}.
$$
For either specified direction of a change the supremum probability,
over all choices from the low $h$ bits using at most $K$ violations,
converges to
$$
                     p(1-p)\mathbb E\operatorname{erf}(cW_K).
$$
Apply Optimal §4 verbatim with (2) and the polynomial residual bound
over fixed-budget schedules. The two attaining comparisons suffice,
choosing the larger absolute gap at the deadline. This does not
address selection after reading the remaining bits.

Run `python -B check_layers.py` for exact finite checks of the
attaining rules under both caps. For instance at launch 1,154,953
the lower choices through division 20 attain grades
15, 13, 11, 10 and 9 over levels zero through four. The script
checks admissibility and the reflection inequalities, independently
of any asymptotic law.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
