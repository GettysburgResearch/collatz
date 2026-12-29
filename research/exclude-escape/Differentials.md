# Derivative rigidity of ordinary Collatz corrections

**Explore · PROPOSED, source-qualified written proof.** We use the
shortcut $T(2u)=u,T(2u+1)=3u+2$ and the notation of
[Shape](Shape.md). For fixed positive odd targets b,c prime
to three, use the **positive residual** as real coordinate:
$$
       R_b(x)=2^{z_b(x)}=\frac{3^{q_b(x)}x}{2^{\ell_b(x)}} .
$$
It is defined on first visits, with time zero allowed.
Write $K_b^+=\overline{\{R_b(x):x\to b\}}$ and use
$\xi_b=(z\mapsto 2^z)_*\lambda_b$ for the unnormalized law
in ordinary natural density. Put
$G=2^\mathbb Z3^\mathbb Z$.

**Theorem.** Let F be real $C^{1,\alpha}$ on an open interval
of the positive half-line, $0<\alpha\le1$. It suffices that
the derivative be locally Hölder of exponent $\alpha$.
Then
$$
 \boxed{\displaystyle
    \xi_b\{u:F(u)\in K_c^+,\quad F'(u)\notin G\cup\{0\}\}=0 .}       \tag{1}
$$
More generally, on the part where $F'(u)\notin G$, the
image of $\xi_b$ under F is mutually singular to $\xi_c$,
including critical points. For instance if F has at most
countably many points of each prescribed slope in G, the
image and $\xi_c$ are mutually singular. The theorem does
not require any curvature or a second derivative.

On every interval on which F has positive image and nonzero
derivative, the exact common part is described as follows.
The pullback $\beta=(F^{-1})_*\xi_c$ (using the image
restriction) has density
$$
                   \frac{d\beta}{d\xi_b}(u)
                      =\frac{|F'(u)|u}{F(u)}                       \tag{2}
$$
on their common part. In particular the meet there is
obtained by taking the smaller of this factor and one.
Equation (1) gives a necessary condition on that part,
not sufficiency.

For context, [Curvature][curve] gives separation at fixed
affine slopes outside G and on regions with nonvanishing
second derivative, at nonperiodic targets. [Shifts][shift]
studies the remaining affine displacements, including
a packing-dimension-zero restriction. [Order][order] and
[Mutual](Mutual.md) describe fixed log translations.
The proof here is for a variable derivative, which could
be singularly distributed or have no regularity beyond
the stated Hölder condition. Even if every individual
slope fails to be resonant infinitely often, the mass
of nonresonant locations at any one scale could tend to
zero. We use different scales on disjoint pieces. The
argument also works for arbitrary first visits, including
on periodic orbits.

We use the written inputs of [Localized](Localized.md),
[Slopes](Slopes.md), [Inverse](../adversarial/Inverse.md)
and [Resonance](../adversarial/Resonance.md). Their named
dependencies also apply. In particular we use the
conditional projected-map calculations, not a uniform
comparison of the full trajectories.

## 1. A local two-source comparison

Here is the grade estimate needed below. Set
$m=2^j,\ N=2^m,\ L=\log N,\ \nu=\mu\log2$,
with $\mu=1-\tfrac12\log_2 3$. Use any fixed
$0<\delta<1/10$, a compact interval where F and $|F'|$
are bounded above and away from zero, and a subinterval
J of length $N^{-\delta+o(1)}$. Suppose throughout J
$$
    |F'(u)-2^p3^q|>2^{-m^{.57}}
           \qquad(p,q\in\mathbb Z,\ |q|\le m^{.53}).               \tag{3}
$$
Let $A_1,A_2$ be moving positive coefficients bounded above
and away from zero with ratio $A_2/A_1$ in G of
three-exponent $O(\sqrt m)$.
For u uniform on J put
$$
       x_1=\lfloor N A_1 u\rfloor,\qquad
       x_2=\lfloor N A_2 F(u)\rfloor .
$$
For $t=\lfloor(1-2\delta)m/\mu\rfloor$ we claim
$$
       \left(\frac{Q_t(x_i)-t/2}{\sqrt m}\right)_{i=1,2}
        \Longrightarrow
                   {\cal N}\left(0,\frac{1-2\delta}{4\mu}I_2\right).
                                                                       \tag{4}
$$
This holds along **every** such sequence, including with
bounded changes to the launches. Recall $Q_t$ counts odd
departures in the first t shortcut steps.

### 1.1 Interior linear comparisons of arbitrary absolute size

Use calendar $n_s=\lfloor sL\rfloor$. A projected call on
$[s,v]$, $s>0$, at a fixed normalized grade z, on launch X,
runs $n_v-n_s$ steps from
$\lfloor 3^k2^{-n_s} X\rfloor$,
$k=\lfloor n_s/2+z\sqrt L\rfloor$. Add those odd departures
to k, subtract $n_v/2$ and divide by $\sqrt L$.

We record precisely the linear input we use. Take a
source interval of length $H=N^{\nu v+\eta+o(1)}$
for fixed $\eta>0$, and two real affine launches of its
parameter y, the first y, the second $ay+b'$ with
$|a|\asymp1$. Use uniform y and allow bounded rounding.
Assume the launches are positive of size comparable with N
and $\nu v<1$, and assume no subsequence with
$$
            |a-2^p3^q|\le N^{-\zeta},\quad |q|\le B\sqrt L
                      \quad(\zeta>0,\ B<\infty\text{ fixed}).      \tag{5}
$$
Then **one** projected call per arm, at fixed possibly
different inputs, gives independent limiting normal increments
of variance $(v-s)/4$.

Here are details verifying scope, since $H$ may be much
smaller than N. Use the arguments of Slopes §§2–5, Inverse
and Resonance case 1 on the scale H, **only on the interior
time interval**.

* Translate the sampling interval to start at zero,
  retaining the translations in the two affine launches.
  With $L'=\log H$, our dates have limiting fractions
  $s/(\nu v+\eta),v/(\nu v+\eta)$ of $L'$. The latter
  is strictly below $1/\nu$, so one can also choose the
  outer conditioning parameter of Slopes positive with
  strict room. One may take H exactly
  $\lfloor N^{\nu v+\eta}\rfloor$ throughout the application.
  For such H date rounding changes these expressions by
  $O(1)$ in integer dates, immaterial to the estimates.
  More generally the same strict margins on the projected
  intervals work for moving dates with these limits, as in
  [Flow §4][flow]. Normalization changes by the constant
  $\sqrt{L'/L}$ in the limit.
* Only the translated source **length** matters in this
  interior calculation. For Slopes §2 the scalar grid proof
  by geometric sums is unchanged by translations. For each
  sufficiently short piece at a positive starting time the
  order and carry events in [Flow (6)–(7)][flow] transfer
  directly by that grid: use the binary tape and fractional
  digits at the least grade, through the spread
  $O(\sqrt{L'})$. Both estimates are proved on those
  variables, allowing every polynomial initial offset,
  with the two endpoint bounds for the real residual.
  Thus one need not dominate by a sample of height H at
  the same location. The same uniform grids handle the small
  projected rounding changes. In Slopes §§3–4 the frequency
  test uses absolute phase increments and interval lengths
  alone. Hence the arithmetic proof, with Inverse, gives
  independent limiting outputs unless a further subsequence
  admits a rational approximation to a with height
  $H^{o(1)}$ and error at most $H^{-\zeta'}$ for some
  $\zeta'>0$. For a negative slope apply the arithmetic to
  $|a|$, reversing the signs of all Fourier coefficients on
  that arm. The centered thresholds and positive marginal
  launches have not changed.

* With such a rational approximation use Resonance
  §§3–4, case 1. If approximants lie in G their
  three-exponents divided in absolute value by $\sqrt L$
  must tend to infinity by (5). Otherwise use the
  nonaligned rational rows. Negative approximants are in
  this latter case, covered by signed rows in
  [Pair Kernel §§2–3][pk] and [Curves §3][curves].
  In particular a ratio $-3^k$ cannot give a true equality
  of slopes on later bits. The grid comparisons on finer
  cells of Resonance use their lengths and affine
  translations; their one-arm order and carry inputs
  are available in mean on those cells by the marginal
  grids just discussed. The resulting independence thus
  applies at our interior dates with arbitrary intercepts.
* To pass from compositions to the actual projected
  trajectory started at s use the first paragraph of
  Slopes §5. Subdivide into short pieces allowed by
  the strict margin for H. At the cuts the marginal
  order and carry comparisons bracket the trajectory by
  evaluations at prescribed grades. On each arm the next
  limiting map is independent of the preceding maps on
  that arm. Hence the shrinking brackets identify the
  same terminal output almost surely. This needs no
  direct single grid for the whole $[s,v]$ even if
  $\eta$ is tiny. In case 1 of Resonance, its successive
  separated-piece comparison and mesh bracketing is the
  corresponding construction. No time-zero assertion at
  height H or eventual label assertion enters. Uniform
  continuous sampling can use integer sampling with the
  fractional part absorbed into bounded rounding errors:
  at strictly positive dates this changes a fixed projected
  floor only with vanishing probability by the scalar grid.

This proves the indicated interior assertion by the
subsequence criterion. All time caps internal to this step
can depend on $\eta$ and on any positive approximation
exponent arising on the chosen subsequence.

### 1.2 Linearization, one interval at a time

Use the whole source in (4), in coordinate $y=NA_1 u$.
Each launch marginal gives at most a bounded multiple of
uniform mass on an integer interval of length
$\asymp N^{1-\delta+o(1)}$. For finitely many separated
calendar intervals $[s,v]$ strictly inside
$(0,(1-2\delta)/\nu)$ take one projected call per arm
per interval. Take the intervals short enough that
$\nu(v-s)<\alpha\delta/4$.

For the first interval choose $\eta>0$ so small that
$$
          \nu v+\eta<1-\delta,\qquad
          \nu(v-s)+(1+\alpha)\eta<\alpha(1-\nu v),
$$
and $\nu v+\eta$ is strictly less than $\nu$ times the
start of the next interval, if any. Subdivide y into
cells of length $H=\lfloor N^{\nu v+\eta}\rfloor$,
discarding a negligible remainder. In each cell replace
the second launch by its first-order Taylor polynomial
at the midpoint $y_0$, with slope
$$
                a=(A_2/A_1)F'(y_0/(NA_1)).
$$
Condition (3) rules out (5)'s approximation on any
sequence of these cells, since the ratio of the A's
is in G with three-exponent $O(\sqrt m)$. After
projection at s, the error before taking the floor is
$$
        O\left(N^{-\nu s+o(1)}
                     (1+H^{1+\alpha}N^{-\alpha})\right)=o(1).
$$
The linear projected expression varies monotonically over
a growing number of periods of length one, so the floor
agrees with probability $1-o(1)$ uniformly on each cell.
This transfers the **whole call**, since once its input
integer is fixed the trajectory is deterministic.
Section 1.1 gives the independent normal limit there.

All the later fixed projected inputs vary before floors by
$o(1)$ on the cell. Their unrounded continuous functions
on the full source interval have monotone values with
absolute derivative bounded above and below by comparable
multiples of their respective projection factors. They cross
a growing number of periods. Thus cells with a possible
rounding ambiguity cost $o(1)$ in total probability,
also allowing bounded errors in the original launches.
Consequently we can factor the first pair of outputs
from every later one. Repeating gives the joint product
of normal laws for the finite list.

### 1.3 Returning to the full dates

We give the marginal justification for closing gaps in
this calculation. On the whole source interval, for
either launch separately the arguments of §1.1 for the
scalar grid, order, carry and composition apply up to
and including time $(1-2\delta)/\nu$ by the strict size
margin. The unrounded one-arm image of the source is an
interval with density ratio to uniform $1+o(1)$ by
Hölder continuity and the lower derivative bound.
Thus each arm has inward continuity of its projected
calls as in [Curves §4][curves], with a duration cap
chosen sufficiently small in terms of the margin.
One may fix this cap as the lower time decreases,
taking the auxiliary arithmetic smoothing exponent
smaller for each positive lower time as in Slopes §5.
The original bounded perturbations have no effect at
a fixed positive starting time. This proves the comparison
for touching short intervals as well, by inward shrinking.
For time zero the first short piece on each marginal has
a fair binary tape up to a bounded density factor by
complete periods and interval domination. In particular
the centered grade divided by $\sqrt L$ is small in
probability at a small positive time, in the successive
limits. The carry is polynomially bounded by the marginal
half-moment recurrence of Flow. These conclusions hold
also for bounded changes of the launches by a finite
union bound.

Now bracket the actual grades on a fixed short partition
as in Resonance §4. At a given lower rounded history
use only one deterministic call per arm and interval,
so the joint normal comparison proved above suffices to
give its limiting probability. Upper and lower histories
can be compared **marginally**, using the independent
successive maps of each arm and preservation of the
expected bracket width.

Rounding outwards on mesh $\zeta$ and adding one more
mesh step at each boundary to retain strict separation
increases expected width by at most $4\zeta$ per piece.
The mesh can be used on a fixed large box first, enlarging
it using the Gaussian tails on the fixed partition.
Let the mesh and then the initial time and initial width
tend to zero. This proves (4) with the stated normalization.

## 2. Comparing the two singular laws

Use log coordinates $z=\log_2 u$ and
$g(z)=\log_2 F(2^z)$. Work on a compact interval interior
to the domain on which F has positive image and nonzero
derivative, with the same properties on a slightly larger
one. All buffers below can be taken inside the latter.
In particular g and its inverse are Lipschitz. Set
$\beta_0=(g^{-1})_*\lambda_c$ on this chart,
$\omega=\lambda_b\wedge\beta_0$.
We will prove
$$
                  F'(2^z)\in G\quad\omega\text{-a.e.}              \tag{6}
$$
Constants can depend on this fixed chart and the targets.

Fix $m=2^j$ and $b_j=2^{-m^{.66}}$. For the moment take
any family $A_j$ of Borel sets in the chart with
$V_{b_j}(A_j)$ pairwise disjoint, such that (3) holds
on these enlarged pieces in positive coordinates.
We use enlargements by successive small fixed fractions
of $b_j$ below. Their images under g likewise have
disjoint buffers of size a fixed multiple of $b_j$
by the lower Lipschitz bound; [Localized](Localized.md)
applies unchanged to that fixed multiple since all
internal error distances are $o(b_j)$.
Use
$$
              P_j=(\lambda_b+\beta_0)(V_{b_j}(A_j)).
$$
These numbers have bounded sum independent of the family.

Write $D_{b,m}$ and $D_{b,m}^+=D_{b,m}+D_{b,m+1}$ as in
Localized, likewise at c. For a fixed sufficiently small
buffer fraction $t_0>0$ and $A'_j=V_{t_0 b_j}(A_j)$,
$$
  \omega(A_j)
       \le C\int_{A'_j}\min\{D_{b,m}(z),D_{c,m}(g(z))\}\,dz
                                  +O(m^{-1/5}).                  \tag{7}
$$
Indeed smooth the common measure restricted to $A_j$
by a probability box of radius $r_m=2^{-m+m^{1/4}}$.
Its density is at most both $\lambda_b*B_{r_m}$ and
a constant times $(\lambda_c*B_{C r_m})(g(z))$ by
the Lipschitz bound, writing $B_r$ for the normalized
symmetric box. Apply Localized (4), changing variables
in one error by g.

Take a large fixed B, a small fixed $\epsilon>0$ and a
small fixed $0<\delta<1/10$. In the integrand of (7)
discard locations at which, for **either** target, there
are fewer than $\epsilon\sqrt m/2$ preimages among its
two octaves satisfying **neither** of (8) in Localized.
This costs at most
$$
                     C(\epsilon+B^{-2})P_j+e_j,\qquad
                         \sum_j e_j<\infty .                       \tag{8}
$$
Indeed a full count below $\epsilon\sqrt m$ is covered by
Localized (1); otherwise at least half the full count was
discarded, and integration uses Localized (9) for the
two octaves. Use the Lipschitz change of variables on
the second side. On the retained locations the integrand
is at most $C B\sqrt m$ **up to the same integrated
error**. Every retained preimage grade is within
$B\sqrt m$ of $m/(2\mu)$, and at each grade and octave
there is at most one preimage. The excess from discarded
preimages again costs (8).

Restrict the integral further to good grid cells of
Localized (6)–(7) for target b, with $w=\lfloor\delta m\rfloor$
and mesh $l_w=2^{-w+w^{1/4}}$. The additional error
is bounded by (8). To see this, the bad part of $A'_j$
enlarged by $o(l_w)$ has $\lambda_b$ mass bounded by
$C\epsilon P_j+O_\delta(m^{-1/5})$ using the two-neighbor
convention of Localized (7). To bound the integral of
$D_{b,m}$ there apply the first smooth upper comparison
of Localized §1 with neighborhood width $2^{-m/2}$,
using a cutoff of Lipschitz constant $O(2^{m/2})$.
Thus the error is summable besides the displayed
multiple of $\epsilon P_j$. The good cells meeting
$A'_j$ have total length bounded by
$$
                \frac{C P_j+O_\delta(m^{-4})}
                           {\epsilon \sqrt{\delta m}}.            \tag{9}
$$
In particular they lie inside the region of (3).

## 3. A saving on each good cell

On a whole good cell use uniform z and let $u=2^z$.
For a preimage of grade i at b the unrounded launch is
$2^{l}3^{-i}u$ where l is its first-visit time. At c
the corresponding launch for grade k and time h is
$2^h3^{-k}F(u)$. Only boundedly many times at either
grade can give an input in one of the two designated
octaves from anywhere on this cell. Write
$$
             A_1=2^{l-m}3^{-i},\qquad A_2=2^{h-m}3^{-k}.
$$
These satisfy the hypotheses of (4), since the difference
of their large three-exponents is $O_B(\sqrt m)$. The
interval of u has length $N^{-\delta+o(1)}$, and its
induced density ratio to uniform tends to one. The
second clock requirement for each retained preimage,
with $t$ as in (4), restricts
$(Q_t-t/2)/\sqrt m$ to an interval of length
$2\mu B\sqrt\delta$ centered at a prescribed number
depending only on its grade. Thus for a fixed pair of
grades and times the probability of both requirements
is at most
$$
                              C B^2\delta+o(1)
$$
on the full cell, by (4). This uses the bounded density
of the two-dimensional limiting normal, uniformly for
small $\delta$. The $o(1)$ is uniform among the chosen
cells, times and grades by applying (4) along arbitrary
sequences, at fixed B and $\delta$.

There are $O(B^2 m)$ pairs including the bounded time
choices. On every location remaining in the integral
at least $\epsilon^2m/4$ pairs qualify. The fraction
of the cell retained is at most
$C B^4\epsilon^{-2}\delta+o(1)$. Combined with (7)–(9)
and the $CB\sqrt m$ bound on the integrand, this proves
$$
       \omega(A_j)\le
           C(\epsilon+B^{-2}+B^5\epsilon^{-3}\sqrt\delta)P_j
               +o(1)P_j+e_j,\qquad \sum_j e_j<\infty.             \tag{10}
$$

At fixed B, $\epsilon,\delta$ the sum of the absolute
errors for $j\ge J$ tends to zero **uniformly over the
families**. For the clock estimate this is the last
paragraph of Localized §4, where the bound uses disjointness
but is otherwise independent of the sets. All other
errors are either absolutely summable with common bounds
or $o(1)$ times $P_j$ uniformly.

## 4. Finding the scale with a bad approximation

If $a\ne0$ and $a\notin G$, along infinitely many $m=2^j$ one has
$$
     |a-2^p3^q|> 2\cdot2^{-m^{.57}}
                    \qquad (p\in\mathbb Z,\ |q|\le m^{.53}).      \tag{11}
$$
For a nonpositive a bounded away from zero this is
immediate. For positive a, if an approximant exists to
this accuracy for every sufficiently large j, successive
approximants are identical: their rational heights are
$2^{O_a(m^{.53})}$, giving larger separation than their
combined errors by cross multiplication. Thus a itself
would belong to G. We use this only for nonzero a.

For every large J form disjoint buffered sets for
$j\ge J$ as follows. Partition the chart, away from
its ends, by a grid of mesh $l_j=2^{-m^{.62}}$,
using powers of two by rounding the exponent to an
integer if desired. Use a common translated grid origin
chosen so that almost every z for $\omega$ is eventually
at distance $>4b_j$ from every grid boundary at level j.
This is possible by integration of the boundary probabilities
$O(b_j/l_j)$ over a uniform translation and summability.
Truncate near the two ends of the fixed chart by keeping
only full interior cells. We are proving an assertion on
its interior.

Use all cells on which (3) holds throughout. By Hölder
continuity, any z with (11) for $a=F'(2^z)$ is in such
a cell for large j, since $l_j^\alpha=o(2^{-m^{.57}})$.
Use nested dyadic grids, retaining a qualifying cell
only if no earlier qualifying cell since J contains it.
Let $A_j$ be the union of the retained cells trimmed by
$2b_j$ at either end. Their $b_j$ neighborhoods are
disjoint over j and retain (3). As J grows the union
of the $A_j$ covers in lower limit almost every point
of the chart interior with $F'(2^z)\notin G$, by the
eventual boundary condition and (11).

Now sum (10) over $j\ge J$ and let J tend to infinity.
The sums of $P_j$ are bounded absolutely in terms of
the two laws. Let B grow and $\epsilon$ be small, then
take $\delta$ sufficiently small for these choices.
This proves (6). A countable collection of charts
suffices for the open region of interest.

## 5. From common mass to the entire compact set

On a fixed chart the image of $\lambda_b$ under g
restricted to $K_c$ is absolutely continuous with
respect to $\lambda_c$. Here we give the reason,
since singularity of two laws in general does not
imply avoidance of a closed support.

Let $\nu'$ denote that restriction. For
$r=2^{-n}$, by [Maxwell (1)][max] and the lower
Lipschitz bound on g we can discard arbitrarily
small mass so that the remaining measure $\nu'_n$
is supported on centers y with
$\nu'(B(y,2r))\le C r\sqrt n$. Indeed the source
ball needed is contained in one of radius $C' r$,
so C may be chosen by tightness. The smoothed
measure $\nu'_n*B_r$ has density at most $C\sqrt n$
and is supported in the r-neighborhood of $K_c$
up to endpoints. Here $B_r$ is the normalized
symmetric box. By [Content (1)][content] every weak
subsequential limit is bounded by a constant times
$\lambda_c$. It is also bounded by $\nu'$ and differs
from it by at most the discarded mass. Letting that
mass tend to zero proves the assertion. Thus (6)
implies (1).

For (2) sample z on the common part, also allowing
any fixed probability weighting absolutely continuous
there. Differentiation gives, almost surely,
$$
      \frac{\beta_0(B(z,r))}{\lambda_b(B(z,r))}
                       \longrightarrow D(z)
                         =\frac{d\beta_0}{d\lambda_b}(z)
                           \in(0,\infty).
$$
By Maxwell (1), under every such weighting the two
variables
$$
     \frac{\lambda_b(B(z,r))}{2r\sqrt n},\qquad
     \frac{\beta_0(B(z,r))}{2r\sqrt n\,|g'(z)|}
$$
have the same strictly positive limiting distribution.
For the second use the result at $g(z)$ and sandwich the
varying radii by a finite mesh on the compact derivative
range, then refine the mesh, using the joint assertion for
the same Maxwell variable at finitely many widths. Hence
$D=|g'|$ almost surely there. Indeed on any positive-mass
set where the ratio differs from one in a fixed direction
by a fixed amount, weight on that set alone. The two
normalized variables would be ordered with a factor
strictly separated from one with probability tending to
one, impossible for their common positive finite limit
law. This gives (2). Together with absolute continuity
on the compact set it also identifies the density on
$\xi_b$-almost every point mapped to $K_c^+$ in the
chart.

Finally, on a compact interval the image of the critical
set $F'=0$ has Hausdorff dimension at most $1/(1+\alpha)$:
cover it using intervals of length $l$ meeting this set
whose images have diameter $O(l^{1+\alpha})$. The
target measure vanishes there, for example by
[Gauge §1][gauge] or the grid law of Maxwell. Nonpositive
outputs are outside the positive residual support, which
is bounded away from zero by simple-path packing. This
proves the remaining singularity assertion, using also
nonatomicity for the countable-level example.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[pk]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/PAIR_KERNEL.md
[curves]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/CURVES.md
[content]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/CONTENT.md
[max]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[curve]: https://github.com/GettysburgResearch/collatz/blob/5da085bc4e16c7541ffc8adb5929cce5f893b2e6/research/ordinary-rigidity-20261212/noether/CURVATURE.md
[shift]: https://github.com/GettysburgResearch/collatz/blob/5da085bc4e16c7541ffc8adb5929cce5f893b2e6/research/ordinary-rigidity-20261212/noether/SHIFTS.md
[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
