# The covariance at all moving positive slopes

**Explore · PROPOSED, source-qualified.** Use the ordinary
shortcut $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers.
For an outcome such as visiting 5, consider the correlation
between its indicators at $x$ and $\lfloor\lambda x\rfloor$
as $N\le x<2N$. We give one asymptotic formula, uniform on
compact positive slope intervals. In particular it applies
to every individual Liouville number. It distinguishes
ordinary rational approximation from approximation by the
group $G=2^{\mathbb Z}3^{\mathbb Z}$.

This continues [Slopes](../exclude-escape/Slopes.md) and
[Inverse](Inverse.md). The new parts after those inputs
are the analysis of a moving rational approximation,
a two-copy argument for the part of the motion before the
two arms can merge, and the transition across that time.
These arguments concern the ordinary determination of
bounded labels. They provide no proof of uniformity of
entire trajectories.

## 1. Statement

Use natural logs unless marked. Put
$$
 L=\log N,\qquad \nu=\log 2-\tfrac12\log3,\qquad
 \gamma=\log_2 3,\qquad \rho=\nu/\log2.
$$
Let f and g be bounded real functions of natural means
$p_f,p_g$, respectively, satisfying $f(Tx)=f(x)$ and
$g(Tx)=g(x)$ above a fixed cutoff. Assume $fg$ also has
a natural mean $p_{fg}$. For instance take two fixed visits
or memberships of components under the natural density
inputs of Slopes.

For each $s=2^p3^q\in G$ and $\lambda>0$ put
$$
  d=\left[\frac{-\log|\lambda-s|}L\right]_0^1,\qquad
  w_N(s,\lambda)=
    \mathbb E\operatorname{erfc}
     \left(\frac{|\rho q\sqrt{\nu/L}+\sqrt{(1-d)/2}\,Z|}
                       {\sqrt d}\right),                         \tag{1}
$$
where $Z$ is standard normal. Clip to $[0,1]$, setting $d=1$
on exact equality and $w_N=0$ at $d=0$. Define
$W_N(\lambda)=\sup_{s\in G} w_N(s,\lambda)$.

**Theorem.** Uniformly for $\lambda$ in any compact subinterval
of $(0,\infty)$,
$$
 \boxed{\quad
   \mathbb E_{N\le x<2N} f(x)g(\lfloor\lambda x\rfloor)
   = p_f p_g + W_N(\lambda)(p_{fg}-p_f p_g)+o(1).
        \quad}                                                    \tag{2}
$$
The formula allows arbitrary bounded changes of either
argument. A slope with $d\to0$ has weight $o(1)$ uniformly
by the bounded Gaussian density and integrability of erfc.
For $|q|/\sqrt L\to\infty$ the weight again tends to zero
uniformly. Thus only
$$
   |\lambda-2^p3^q|\le N^{-\delta},\qquad |q|\le B\sqrt L         \tag{3}
$$
can contribute nonvanishing weight, with fixed $\delta>0$
and B. In particular $p+\gamma q=O(1)$ in (3).
Two distinct rationals with numerators and denominators
$N^{o(1)}$ cannot both approximate to such precision, by
cross multiplication.

The independence implication when (3) is absent also allows
arbitrary translations as in Inverse. For (2) itself we use
the displayed launches through the origin, up to bounded
errors. A large additive displacement may change the answer.

## 2. Inputs and proof plan

Use the hypotheses and written arguments of Slopes, including
[Curves §§1–6][curves], [Pair Kernel §§3–4][pk],
[Coalescence §§1–3][coal] and their stated inputs. In
particular we use the one-arm estimates on order, polynomial
offsets, tightness, and conditional convergence of the
projected maps. Inverse adds the moving approximation argument
to Slopes. None of these analytic inputs has been formalized
here.

Argue on subsequences, writing $\lambda=\lambda_N$. If no
further subsequence admits Inverse (1), apply Inverse and
the independent landing comparison of Slopes §5. Otherwise
take that approximation $s=P/Q$ in lowest terms,
$P+Q=N^{o(1)}$. Pass to further subsequences so that

$$
 \lambda=s+\epsilon_N,\quad
 |\epsilon_N|=N^{-D+o(1)},\qquad D\in(0,\infty],
$$
where infinity allows zero or superpolynomial accuracy.
There are two cases.

1. $s\notin G$, or $s=2^p3^q$ with $|q|/\sqrt L\to\infty$.
   We prove independent terminal grades even with the
   translations of Inverse. Use Slopes §5 to obtain
   independence of the marks. Here $W_N=o(1)$ by uniqueness
   of accurate approximants.
2. $s=2^p3^q$ with $q/\sqrt L\to b$ finite. We work without
   translations, except bounded rounding. Up to time
   $t_a=(1-D)_+/\nu$ the two motions are independent. After
   that time they use the same coalescing maps, in coordinates
   shifted by $\rho b$ on the second arm.

Here time t means $\lfloor t L\rfloor$ shortcut departures.
In both cases the conditional grade law is proved on the
outer cells of Slopes, of length $N^{1-\kappa+o(1)}$, up to
$t_0=(1-\kappa)/\nu$, with $\kappa>0$ small enough that
$t_a<t_0$ in case 2. We first stay strictly inside $(0,t_0)$,
then use the endpoint comparison of Slopes. The last step is
the same landing argument with a possible common grade bin.
We give the details that produce the two different motions.

## 3. A short time interval with a rational approximation

Write $n_t=\lfloor tL\rfloor$. On a short interval $[u,v]$
with $0<u<v<t_0$ use the projected maps of Slopes §2.
At any fixed input z start with grade
$k=\lfloor n_u/2+z\sqrt L\rfloor$, and from
$\lfloor3^k2^{-n_u}x_i\rfloor$ run $n_v-n_u$ steps, adding
the odd count to k. Return the difference from $n_v/2$
divided by $\sqrt L$. In case 1 use intervals satisfying
$\nu(v-u)<D/3$. In case 2 this section applies only for
$v<t_a$, also with $\nu(v-u)<D/3$.


**Local assertion.** For fixed inputs, one per arm, the pair
of maps at those inputs has the law of the input pair plus
independent normals of variance $(v-u)/4$ in the limit,
conditionally in mean on **finer** cells of consecutive x of
length $\lfloor N^{\nu v+\eta}\rfloor$, with
$$
           0<\eta<\min\{D/3,\,1-\kappa-\nu v\}.
$$
Take cells inside the outer cells and discard incomplete
remainders of negligible total probability. For the conditional
law of a bounded continuous test it suffices to prove
convergence in mean square of its conditional expectation to
the specified constant. The same conditional conclusion on an
interval will also be used for the composition of the short
projected maps on its subdivisions.

### 3.1. Grids on the finer cells

In each cell J freeze $\epsilon_N x$ at $\epsilon_N x_J$
for a representative $x_J$. In the projections throughout
$[u,v]$ the maximum perturbation before taking floors, at
bounded normalized grades, is
$$
                    N^{\nu(v-u)+\eta-D+o(1)}=o(1),               \tag{4}
$$
with arbitrarily large D usable at infinite accuracy.
The fixed translations can be included exactly.

We record the grid justification. For a variable y and a list
of strictly separated subintervals $[l_j,r_j]$ of $[u,v]$
form
$$
 Z_j(y)=3^{k_j}2^{-n_{l_j}}y,\quad k_j=n_{l_j}/2+O(\sqrt L),
 \qquad h_j=n_{r_j}-n_{l_j}.
$$
Use the grid of $\lfloor Z_j\rfloor\bmod2^{h_j}$ and fractional
part quantized into $3^{E_j}$ equal pieces with $E_j=o(L)$.
For $y=x/Q$ these joint grids are asymptotically uniform
in total variation on every fine cell, for sufficiently
small total subinterval duration. In case 2 with $v<t_a$,
the same is true **globally** for $y=\epsilon_N x/Q$.


Here is an explicit margin check using Separation (5) in
[the arithmetic note](../exclude-escape/Separation.md).
For a nonconstant Fourier test on $Z_j/2^{h_j}$ with
indices of size at most $2^{h_j} N^\xi$, the absolute
frequency before the common factor $1/Q$ or $\epsilon_N/Q$
lies between $N^{-\nu v-\omega}$ and $N^{-\nu u+o(1)+\xi}$,
for any prescribed small $\omega>0$, by taking the total
duration small enough and then $\xi>0$ small enough.
Indeed take the groups in that estimate enlarged by a fixed
small amount to absorb the index allowance, still with
positive gaps. For a single interval use the elementary
size bound there. Each active interval has one nonzero
integer coefficient, and two-adic orders separate different
intervals. Choose $\omega$ smaller than half of $\eta$ and,
for the global grid in case 2, half of $1-D-\nu v$. Choose
$\xi<\nu u/4$. Geometric summation over the fine cell, or
over the full range for the global grid, gives a power saving
with exponent larger than the log count of Fourier tests
divided by L, shrinking the total duration and then $\xi$
if needed. The Fejér coupling of Curves §2 gives the claimed
grid comparisons. This explains why conditioning on the
finer cells works even if $1-\nu v-\eta$ exceeds $1/4$.
The duration cap for these **internal** grids can be much
smaller than $v-u$.

Use the least grade for each subinterval and reconstruct
the other projections with integer coefficients times powers
of three as in Curves (7). Choose the subpower phase
precision sufficiently fine relative to those coefficients.
Each unrounded projected input has fractional part
asymptotically uniform because its row has a nonzero integer
entry. This also allows (4) and the initial bounded rounding
errors at negligible cost for fixed lists of evaluations.
The computation reads only $h_j$ bits of each projected
integer to obtain its grade increment.


### 3.2. Two replicas when the rational part is aligned

In case 1 the ordinary rational-row argument of Curves §3
applies on each small grid with rows Q and P in one common
variable. The translations, now including the frozen term,
can vary arbitrarily. For the second conditional moment take
two independent choices of x in J, giving separate common
variables with the same fixed translations. The rows in the
two copies are on separate coordinates. In each copy use
Curves §6 when the exponent of three separates on the
$\sqrt L$ scale.

In case 2 these rational rows alone could retain dependence.
Draw J with its original probability and draw $x,x',x''$
independently in J. Use $x''$ as the freezing point for
both replicas. Thus all small grids in the first two scalar
variables below are asymptotically uniform given $J,x''$,
independently of one another. The last scalar grid is
asymptotically uniform after averaging J by the global
estimate of §3.1. Together they are independent uniform
grids up to $o(1)$ in total variation. The variables and
integer rows are
$$
 \begin{gathered}
            x/Q,\quad x'/Q,\quad\epsilon_N x''/Q,\\
         (Q,0,0),\quad(P,0,Q),\quad(0,Q,0),\quad(0,P,Q).
 \end{gathered}                                                   \tag{5}
$$
The third grid is used by **both** copies. All four rows are
pairwise nonproportional. In particular the covariance due
to conditioning on J has not been silently dropped.

There is a distinction in where we take limits. In case 1
take the map limits **conditionally on J**, along good cell
sequences as in Slopes §2. Indeed all the marginal order and
carry failures have vanishing probability on average over J.
Extract simultaneously almost surely good cell sequences for
the countably many evaluations and subdivisions. The frozen
translations can vary on those sequences, but are deterministic
at each N. Independence of the grids of separate pieces is
used before mixing over J, since a mixture of product laws
need not be a product. The resulting one-evaluation-per-row
limit is independent of the good cell sequence. In case 2 take
the two-copy map limits **unconditionally**. The third grid
in (5) supplies the joint law over the conditioning cells.
In particular, all the small-grid comparisons of the four rows
include the same displacement variable.

For either case, Curves §§3–4 now give independent Gaussian
increments across the two arms and both replicas on the
interval, for one deterministic input per arm per replica.
Here are the implementation details.


* On one subinterval each row sees an affine form in ideal
  fair binary inputs, with fixed offsets given the fractional
  phases. Peel the common two-power of each row separately.
  Each such number of peeled digits is $o(L)$ with centered
  count $o_{\Pr}(\sqrt L)$ by marginal uniformity before
  phase conditioning. The odd rows remain nonproportional
  in (5). In case 1 they either stay outside the same
  power-of-three class or have exponent separation divided
  by $\sqrt L$ tending to infinity in probability by Curves
  §6. Apply Pair Kernel §§3–4 as in Curves §3 on the common
  remaining duration, dropping the last $o(L)$ letters as
  there. This gives the independent limit for one evaluation
  per row. For several evaluations per row we only need
  independence of the **arrays across subintervals**, which
  follows from the joint small grids.
* The order and polynomial carry comparisons of Curves §4
  hold on the original arms, including the replicas,
  by unconditional marginal domination by $O(1/N)$ per
  integer. Map convergence is for the original projected
  arrays. Freezing is used to compare finite grid laws only.
  Continuity under shrinking the intervals from within and
  composition are therefore as in Curves §4. In particular
  this takes the strict separation hypothesis to touching
  pieces of small total duration.
* For clarity on larger total durations, take limits on the
  countable rational evaluations and subdivisions as in
  Slopes §2. Divide the interval into a fixed number of pieces
  of length less than the small-grid cap. Within each piece
  the vectors of submaps on disjoint subdivisions are
  independent. For a bounded Lipschitz function of finitely
  many evaluations of its composed vector, the sum of
  mean-square resampling costs on m equal subpieces is
  $O(\sqrt m)$ by the monotone-map argument of Curves §4.
  Replacing a submap changes a single evaluation in expected
  absolute distance by $O(m^{-1/2})$ since later independent
  monotone maps preserve mean distances. Truncate the product
  expansion of each piece test at degree $m^{3/4}$, losing
  $o(1)$ in $L^2$.

  Products of truncated tests over the fixed
  pieces, including their squares, use in each term submaps
  of total time $O(m^{-1/4})$. Their expectations factor
  across pieces for large m. This bounds the intermediate
  products in $L^2$, so telescoping from truncated back
  to bounded tests proves independence across pieces.
  Composing the vector maps now gives the claimed independent
  normal increments for one deterministic input per row,
  since inputs at each new piece depend only on previous
  pieces. For composition over many pieces use the marginal
  brackets of Slopes §5, or use the composition of short
  maps as the definition of the interval output.

Thus the unconditional first and two-copy moments of any
bounded continuous test of the pair tend to the Gaussian
expectation and its square respectively. Here the test
is applied to both copies for the second moment. This
proves the conditional assertion of §3. For any fixed
short $[u,v]$ within the marginal order and composition
range the output can be taken to be the original projected
map on it by that single-arm comparison. We have obtained
conditional independence of **the outputs** for fixed inputs,
without assuming independence of the full maps across arms.

## 4. Putting disjoint time intervals together

Use a fixed finite list of separated short intervals
in $(0,t_0)$ in case 1, or in $(0,t_a)$ in case 2, as in
§3. On each interval use one fixed input per arm. The joint
law of all these outputs, conditionally in mean on the outer
cells, tends to the independent normal law with the corresponding
means and variances.

To see this, take $\eta$ for the first interval $[u,v]$
small enough that $\nu v+\eta$ is strictly less than $\nu$
times the start of the next interval. Each later projected
input then varies before rounding by $o(1)$ on a fine cell J,
including the possible errors in the original x. The probability
of a boundary ambiguity is $o(1)$ by marginal uniformity of
the fractional phase. For example over the full sample the
underlying unrounded linear function has step tending to zero
and traverses a growing number of periods. Thus all the later
fixed evaluations are constant on J outside negligible mass.

This works also for any fixed later list of projected
evaluations on arm one alone, even outside the time range
of §3. Factor the conditional expectation of the first test
by §3, then repeat with the next interval. The same proof
works in mean absolute conditional error by including any
bounded multiplier constant on each outer cell.

In case 2 include also intervals strictly after $t_a$.
Here use the common absolute clock j, giving arm two local
date $j+p$ and adding q to its grade. At a normalized grade
for arm one represented by k, use local grade $k-q$ for
arm two. For a projected call at $j=n_u$ with $u>t_a$,
$$
 3^{k-q}2^{-j-p}x_2
              =3^k2^{-j}x_1+O(N^{1-D-\nu u+o(1)}
                                      +N^{-\nu u+o(1)}).
$$
Thus any fixed such calls can use precisely the same
projected integers as arm one except with vanishing
probability, again by the fractional phase estimate.
They form one menu of evaluations on arm one. The second
normalized grade on this clock is shifted by
$$
                  (q+p/2)/\sqrt L\ \longrightarrow\ \rho b .
$$
This shift in the grade includes the time lag. Both positive
and negative p are allowed since we apply it at positive
macroscopic times. Single-arm map convergence of Slopes §2
gives independent successive maps on these later intervals,
each giving coalescing Brownian motions of variance rate
$1/4$. The preceding factorization applies to their whole
finite menu along with the earlier tests. The initial addition
of a time lag of order $\sqrt L$ does not change an
unshifted normalized centered count by more than $o_{\Pr}(1)$
by marginal path tightness.

For either case we may close the gaps between intervals
by the single-arm continuity under inward deletion of
Curves §4. This applies also from either side of $t_a$,
using the shift when changing clocks. Apply the outward
mesh brackets of Slopes §5 and Curves §4 to the actual
trajectories. For precision, a given rounded history uses
only **one** deterministic evaluation per arm and interval.

Thus all its probabilities have the joint limits just
proved, by continuity at mesh boundaries from the normal
marginals. We can sum these probabilities on any fixed
bounded mesh. To transfer back from a lower rounded process,
compare it with an upper one **marginally on each arm**.
Initializing at a small fixed time with a narrow bracket,
the expected terminal width in the limit is bounded by
the initial width plus four mesh units per piece. This
uses the order and carry comparison at actual states and
the one-arm Gaussian means, as in those references. At a
clock change the true centered grades differ by just the
deterministic shift plus $o_{\Pr}(1)$, so allow an extra mesh
unit in each direction. For the order comparison on arm two
one can use its own projected starting integers at the
shifted dates, which agree with those used here with high
probability. The order estimates there apply unchanged with
dates displaced by $O(\sqrt L)$, since interval lengths
are unchanged and the initial dates are strictly interior.
Enlarge the mesh box, then decrease its spacing at a fixed
number of pieces. Finally use marginal tightness to put
back time zero and pass to $t_0$ from below as in Slopes §5.

This proves the claimed conditional law. In case 1 the
limit is independent centered Brownian motion on the two
arms. In case 2 use independent motions starting at
$0,\rho b$ up to $t_a$, then coalescing motions from their
locations at $t_a$, still at variance rate $1/4$ in each
coordinate. We use these assertions at the terminal date,
conditionally in mean bounded-Lipschitz distance over the
outer cells. In particular they hold for every fixed finite
grid of continuity bins. In case 2 the second terminal
coordinate includes the shift.

## 5. Reading the marks in case 2

We detail how the atom of common grades enters. Retain
$\kappa<\min(D,1/4)$, and use the crossing of the linear
part below $2^n$ with $n=\lfloor\kappa\log_2 N\rfloor$
as in Curves §5. Take the outer cell length there,
$N2^{-n}\exp(-\sqrt L)$ rounded down.

For the second arm we can use $s x$ as the unrounded
reference launch in this last comparison. To see this,
first use the actual unrounded $\lambda x$. At the
landing, changing it to $s x$ changes the linear projection
by $N^{\kappa-D+o(1)}=o(1)$, for grades within any fixed
multiple of $\sqrt L$ of the predicted landing grade.
The possible change of dyadic octave at a boundary costs
$o(1)$ in probability. Indeed there are $O(\sqrt L+1)$
grades under consideration, each with a bounded log-phase
density up to the $O(1/N)$ discretization error, and the
phase shift is $O(N^{-D+o(1)})$. First truncate the grade
range by marginal tightness. Thus the comparison to
projected landing integers with polynomial offsets used in
Curves still applies. For $D=\infty$ use any large finite
lower bound instead.

For a local landing grade j on arm two, its representative
phase on the common octave is now
$$
       \{\log_2(sx)+\gamma j\}
                         =\{\log_2 x+\gamma(j+q)\}.
$$
Accordingly add q to its landing grade. Subtract the common
leading center $(1-\kappa)L/(2\nu)$ up to bounded rounding
and divide by $\sqrt L$. By the crossing calculation in
Curves §5 the limiting landing pair is the terminal pair
of §4 **divided by $\rho$**, since adding q after normalization
corresponds precisely to adding $\rho b$ before division.
Before the comparison ends both arms are above the fixed
cutoff with probability tending to one.

Use common grade bins of normalized width at most $\zeta$.
As in Curves §5 and [Mutual §4](../exclude-escape/Mutual.md),
the probability that the mark varies on candidate states for
one bin and cell is $O(\zeta/\sqrt\kappa)+o(1)$ over the
cells. This uses the short mixed-family joining bound and
the polynomial offset comparison. It applies to both marks
on one and the same representative, using the effective
grades and common octave above. Conditional bin convergence
weights each error by the corresponding marginal limiting
bin probability, up to $o(1)$ at fixed grid size.


Thus, with the usual successive limits in N, bin width and
window size, we may average over the limiting grade pair and
use common projected integers for a common bin, with grades
rounded on the underlying integer lattice. On the limiting
diagonal this gives $p_{fg}$ times its mass. For any common
integer grade the argument is a rotation of $\{\log_2 x\}$
on the octave. The starting phase has bounded variation
density in the continuous model, and the mean of the product
at the rounded representative tends uniformly under these
rotations to $p_{fg}$ by partial summation. Replacing x by
the continuous model in that comparison costs $O(2^n/N)$
per fixed grade by counting the step boundaries.

Off the diagonal the grade law has a density. As
$\kappa\downarrow0$ these subdensities converge in $L^1$:
condition on the positions at $t_a$ and use the difference
of the free and reflected Gaussian transition kernels on
the appropriate half-plane for the positive remaining time.
For equal starting positions this part vanishes. The density
convergence follows from continuity of Gaussian densities
in $L^1$ and dominated convergence. Approximate by fixed
finite sums of rectangle densities. On a rectangle the two
rounded grades are averaged independently, yielding the
product $p_fp_g$ in the iterated limit exactly as in
[Order §2][order] and Curves §5. In more detail, remove
the bins by the same variation estimate, and on each
positive-length interval average over the consecutive
grades there. The circle $L^2$ error of this average tends
to zero as N grows and then $\kappa$ decreases by the
interval form of [Spectrum][spectrum]. Averages have
length comparable to $\sqrt L$ while the log size of
the landing octave is $\kappa L$. The approximating
rectangle endpoints may be incorporated into the fixed
bins first. This uses no independence of the two phases
conditional on the grades.


Finally put $d_0=\min(D,1)$. As $\kappa$ decreases to zero,
the common mass is the probability of meeting within
$d_0/\nu$ time units, conditional on the initial difference
at $t_a$ of law $\rho b+\sqrt{t_a/2}\,Z$. Until first contact
the difference has variance rate $1/2$, so reflection gives
$$
             \mathbb E\operatorname{erfc}\!
                \left(\frac{|\rho b\sqrt\nu+\sqrt{(1-d_0)/2}\,Z|}
                                  {\sqrt{d_0}}\right).
$$
This is the limit of (1) for the unique accurate rational in
this case. All other terms in the supremum are uniformly
negligible by (3) and rational separation. This completes
the subsequence proof of (2).

## 6. Interpretation and scope

For $q=o(\sqrt L)$ and $d\to d_0>0$ the answer simplifies
to $2\arcsin(\sqrt{d_0})/\pi$ by the ratio of two independent
normals. Thus perturbing an exact fixed resonance by
$N^{-1/2}$ asymptotically retains half its covariance.
For moving slopes the exponent q also matters, even when
the error is zero. [Rates](Rates.md) gives the consequence
for individual real numbers.

All inputs are for ordinary launches, with no assumption
about convergence of Collatz. In fact the indicator of
visiting 5 has nonzero variance by the disjoint positive
basin of 85, as in [Exceptional][exc]. A contradiction
from applying (2) to the indicator of visiting one would
need some extra property particular to that event.
[check_resonance.py](check_resonance.py) checks the finite
changes of variables and elementary constants, not the
input limit theorems or this proof.

[curves]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/CURVES.md
[pk]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/PAIR_KERNEL.md

[coal]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[order]: https://github.com/GettysburgResearch/collatz/blob/d9626f4940b1f039e2216886c75605fd52ccb198/research/survival-mixing-20261220/ORDER.md
[spectrum]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[exc]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/EXCEPTIONAL.md
