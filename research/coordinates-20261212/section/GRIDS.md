# Common grades on a smooth progression

**PROPOSED written extension of PR 230, with all its indicated
inputs.** This note supplies a conditional limit used on each
surviving binary prefix in [NEIGHBORS](NEIGHBORS.md). The input
population can have a large **odd spacing**, while the arms can
have a large **relative grade**. Both are needed at once.

## 1. Precise claim and inputs

Write $T(2x)=x,\ T(2x+1)=3x+2$, $Q_t$ for the number of odd
departures, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Let f be a
finite coloring, invariant on every T-edge above a fixed height,
with natural color probabilities p. Use uniform v on a consecutive
interval of integers. Put
$$
 z=a v+b,\qquad a=3^j,\qquad
 z\asymp 2^M,\quad a\,\#\{v\}\asymp 2^M,\qquad
 \log_2\#\{v\}/M\to\rho>0 .
$$
Here $j\ge0$, b is integral, $M\to\infty$. Take a fixed finite
family
$$
             x_i=3^{s_i} z+b_i,\qquad
    0=\min_i s_i,\quad 0\le s_i\le C\sqrt M\log M,\quad
              \log(2+|b_i|)=o(M).
$$
The shifts and nonnegative integral grades can vary with M. If
$s_i/\sqrt M\to u_i$ finite, then the limiting colors at $x_i$
are given by coalescing Brownian motions of variance rate $1/4$
started at $u_i$, run to time $1/\mu$. Give each distinct
terminal particle an independent p-color. For two arms the
probability of a pair of distinct colors $A,B$, in that order,
is uniformly
$$
              p_Ap_B\,\operatorname{erf}
                     \left(\sqrt{\mu/M}\,|s_1-s_2|\right)+o(1).
                                                                    \tag{1}
$$
This includes the case $|s_1-s_2|/\sqrt M\to\infty$.
Throughout, uniformity means validity along every sequence in
the indicated ranges. For a countable coloring of total natural
mass one, truncate to finitely many colors including a residual
one. Marginal tightness and finite products give the same
statement in total variation for that fixed number of arms.

We use the arguments in these files at the indicated revisions,
taking their stated inputs, including the number-theoretic and
synchronization estimates, with their existing review status.

* [FLOW](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
  gives the grid, comparison and independent-map arguments for
  individual smooth progressions. It uses the rational S-adic
  Subspace Theorem. [JOINT](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
  gives path tightness, residual and localization estimates.
* [COALESCENCE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
  gives the common-grade Brownian argument, the landing menu and
  the coloring argument using [SPECTRUM](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/SPECTRUM.md).
* [Short binary tape](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
  identifies the joint transition on an interval of fresh
  binary digits, including the stopped bracket calculation. We
  use its proof also for two more widely separated initial grades.

Here are the changes. It would not suffice to invoke the coloring
theorem on a full real interval and divide the error by the
density $1/a$.

## 2. The prospective maps

At raw date n use the absolute grade $G_i(n)=s_i+Q_n(x_i)$.
For normalized time $t=n/M$ keep the paths
$(G_i(n)-n/2)/\sqrt M$. We claim convergence to the coalescing
system on every fixed precritical horizon $t_*<1/\mu$. For two
grades separated by $\omega(\sqrt M)$ subtract each deterministic
$s_i$ as well and use independent Brownian motions from zero.

To verify this use the proof in COALESCENCE §1 with base z and
all initial dates zero. The short initial binary tape is uniform
up to exponentially small error for any fixed fractional length
less than $\rho$ in units of M, since a is odd. The short-tape
result allows all $b_i$ above. For residuals, the initial error
from the common linear prediction is $b_i$, possibly larger
than any polynomial. But at every fixed positive time on this
short tape the multiplier on that error is exponentially small
with high probability by the fair-bit bound. The remaining
errors are polynomial simultaneously by the square-root moment
argument of FLOW §3. The same gives this control throughout
the part of the initial tape after any fixed positive time.
Alternatively apply JOINT separately to each progression
$3^{s_i}a v+3^{s_i}b+b_i$ for its path tightness and its
polynomial affine carry. Its log spacing differs from that of
a by $o(M)$ and its slope uses only the same prime. Tightness
makes $3^{Q_n}2^{-n}$ exponentially small from every fixed
positive time onwards, up to $t_*$.

At positive starting dates use FLOW §2 on z. Its length
parameter is $\log\#\{v\}$, and the strict precritical inequality
is exactly $\mu t_*<1$. For a family of short disjoint time
intervals whose summed duration is sufficiently small, take at
each initial date n a lowest grade g and an additional range
of D grades. The record is the next binary block of
$\lfloor3^g2^{-n}z\rfloor$ and the integer
$\lfloor3^D\{3^g2^{-n}z\}\rfloor$. The joint total variation
comparison in FLOW (3) applies even for
$|g-n/2|+D=O(\sqrt M\log M)$. In its frequency separation proof
the change in the archimedean size is $\exp(o(M))$, the 2-orders
are unchanged, and $3^D$ in the cell-boundary loss is still
subexponential. All three margins in that argument are
exponential. Thus one uses **one** record per date even when
the centers of the two grade windows separate.

On such a record write the lowest linear prediction as $w+\theta$,
with w integral. At relative grade e the predicted input is
$3^e w+\lfloor3^e\theta\rfloor$. Conditional on the fractional
record, w supplies the common binary tape. For grades within a fixed
diffusive window the simultaneous comparisons of FLOW (6),(7)
are unchanged, including every allowed polynomial perturbation.
For the separated pair apply these comparisons within each of the
two fixed-width windows independently of any requirement on their
mutual order. The two events have joint probability tending to one
by a union bound. Each window alone uses the same record estimate
at its own center. In particular no enlarged union over starting
perturbations is needed.

For the separated pair the evaluations on the same time block
in *different* windows are asymptotically independent. Indeed,
for any fixed pair of input parameters in the windows the count
difference has initial size $\omega(\sqrt M)$ and stays nonzero
throughout with probability tending to one by the maximal
martingale bound on each arm. The stopped off-diagonal bracket
proof in the short-tape reference then gives $o_{\Pr}(M)$.
In that proof the levels are still $O(M)$, so the maximum
2-valuation of a hold parameter is $O(\log M)$. The count
of jumps at levels of any specified high valuation is bounded
using a periodic majorant for a translated simple walk, uniform
in the initial level. The stopped line-entropy step requires only
this occupation estimate. The same reasoning works for a fixed
finite list of evaluations in each window, with the ordinary
coalescing brackets inside each list. Consequently the limit
has independent systems in different windows. One can use the
usual martingale characterization before each collision and
then restart, just as for distinct bases in the short-tape
proof. This verification also works on the initial tape.

The independence argument of FLOW §§1,4 now applies to the
limiting maps on every fixed positive-time partition. In the
two-window case regard the maps as an ordered pair of maps. A
bounded Lipschitz terminal test of finitely many evaluations
changes in mean square by at most a constant times the square
root of the mesh duration when resampling one pair of submaps.
Indeed at that substep each expected absolute gap is bounded
by this amount by the variance estimate. Subsequent maps
preserve the expected absolute gaps within each window by
monotonicity and their mean identity. Sum over the fixed list
and use boundedness for the mean square as in FLOW (2). Independence on a sufficiently short
*total* of times holds jointly, and on one such time the
limiting pair has independent windows, so the same low-degree
projection argument gives independent increments on the full
partition. For identifying the initial positions use the
deterministic brackets at a small positive time as in
COALESCENCE §1. The polynomial error bound at that time was
just verified. Send the time to zero using the short-tape
estimate and the mean bracket width. This gives the claimed
joint paths, with tightness already checked.

## 3. The landing step

Take $0<\kappa<\rho/4$ small, $N=\lfloor\kappa M\rfloor$.
Stop on the first crossing $3^{G_i(n)}2^{-n}z<2^N$.
It occurs near time $(1-\kappa)/\mu$ in units of M. There is
no premature small state at a vanishing normalized time, since
the initial states have log size $M+o(M)$ to base two and each
step retains at least half. Write $g_i$ for the grade at entry.
The last step is even, and at a prescribed crossing grade g the
date and predicted height are
$$
 n(g)=\lfloor\log_2 z+\gamma g-N\rfloor+1,\qquad
 Y(g)=2^{N-1+\{\log_2 z+\gamma g\}} .
$$
The actual landing differs by a polynomial in M with high
probability. This follows from §2 since all landings occur
inside a slightly larger precritical horizon. The normalized
landing grades
$$
                 \frac{g_i-(M-N)/(2\mu)}{\sqrt M}
$$
therefore have the joint coalescing limit at $(1-\kappa)/\mu$,
divided by $\mu$, by the same substitution as COALESCENCE (5).
For separated windows additionally subtract $s_i/\mu$ in
the numerator. The correction to the time is $o(M)$, so
tightness gives the independent centered limits.

We specify why the joint binning in COALESCENCE §§2,4 remains
valid. Use cells of z-width $2^{M-N-\sqrt M}$, equivalently
cells of quotient length asymptotic to $2^{M-N-\sqrt M}/a$.
This length is exponentially large, by the choice of $\kappa$.
On such cells the argument of §2 still applies through every
strictly smaller horizon than $(1-\kappa)/\mu$. Indeed the
available log length including the spacing is now
$M-N-o(M)$ in base two. The initial tape still has length
a positive fraction of M. As in JOINT §4, extend paths
constantly on the small omitted terminal time interval, then
bound the mean conditional cost by unconditional tightness.
This proves mean conditional convergence for the joint bins.

For one landing bin of width $\epsilon$ the anchor in the
menu proof is
$\lfloor 3^{g_0}2^{-n_0}z\rfloor$ with $g_0$ the first
grade in the bin and $n_0$ the latest date. Subdivide at the
boundedly many changes of this latter date for the maximal
grade of the bin. Before flooring, the step of the anchor
along the progression is at most $O(2^{N-M}a)$, exponentially
small. Its size is $2^{N-O(\epsilon\sqrt M+1)}$ up to bounded
factors. Thus the probability of any set of anchor integers is
bounded by a constant times its fraction in a comparable
interval, with exponentially small endpoint errors. This
follows by counting progression points per unit interval.
The cell variation is $O(2^{-\sqrt M})$. Consequently the same
mixed-family merger bound in COALESCENCE (6) gives error
$O(\epsilon/\sqrt\kappa)+o(1)$ per specified bin, with the
same common grades and common raw dates when the bin is shared.
As in that proof the costs are averaged with the probabilities
of selecting the bins, using the conditional convergence first.
For separated windows use one menu per window. The bin centers
can be at distance $O(\sqrt M\log M)$ since only the
**within-bin** widths enter the estimate.

Finally the angular coloring test at height $2^N$ can use
continuous z: round a uniform real coordinate to a progression
point. The variation in an individual predicted landing is
$O(2^{N-M}a)$ away from the wrap, with vanishing cost for
integer and wrap boundaries even after polynomially many
grades. The continuous angular density is bounded. Apply the
box approximation and rotation averaging of COALESCENCE §4,
sending $\epsilon$ to zero at fixed $\kappa$, then $\kappa$
to zero. A deterministic shift of a grade window leaves the
$L^2$ bound in SPECTRUM unchanged. Hence each final cluster
gets a single p-color, independently of the others. For the
separated pair the two independent normal coordinates already
have a joint density and the same argument gives independent
p-colors.

For the pair with finite limiting separation the reflection
principle gives the survival probability in (1), since the
variance rate of the difference is $1/2$. These cases exhaust
all subsequential limits. This proves (1) and the finite-family
claim with the declared inputs.
