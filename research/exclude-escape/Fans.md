# Two families of aligned grades at a moving separation

**Explore · PROPOSED, source-qualified written proof.** Use
$T(2u)=u,T(2u+1)=3u+2$ on positive integers, $Q_j$ the number of
odd departures in j steps,
$\gamma=\log_2 3,\ \mu=1-\gamma/2$. This is the finite-list
extension of [Resonance §§3–5](../adversarial/Resonance.md)
needed for [Shape](Shape.md), with the inputs used there.
Write $\sigma=1/(2\mu^{3/2})$. Our time in the Brownian
description is normalized to the contraction date.

## 1. Statement

As the real octave parameter m grows, suppose $\epsilon_m$ is
real with
$$
       \min(1,-m^{-1}\log_2|\epsilon_m|)\longrightarrow d
                           \quad(0<d\le1),
$$
using $+\infty$ at exact zero. Draw v uniformly from $[0,1)$.
For two lists of integer indices k with $k/\sqrt m\to u$,
of fixed finite lengths, take $\epsilon=0$ in list one,
$\epsilon=\epsilon_m$ in list two, and start
$$
   x_{k,\epsilon}=\lfloor 2^{m+\{v+\gamma k+\epsilon\}}\rfloor
   \quad\text{at date }j_{k,\epsilon}=\lfloor v+\gamma k+\epsilon\rfloor
   \quad\text{with grade }k .                                      \tag{1}
$$
Include in list one the origin $k=0$. At absolute date t the
effective grade is $k+Q_{t-j_{k,\epsilon}}(x_{k,\epsilon})$.
A counted meeting requires equal states and effective grades at
a common absolute date.

In the limiting system take a coalescing Brownian motion
of variance rate $\sigma^2$ in each list, starting at u for
the corresponding particle. These two systems are independent
up to time $1-d$. From then to time one use **one** fresh
coalescing system for all particles, starting at their
current positions. Coalescence means independent increments
of distinct particles until they meet and identical motion
thereafter. Use $W_i$ for the final positions and $W_0$
for the origin's final position.

Here are the assertions we will use.

* For fixed $0<\kappa<\min(d,1/4)$ take the first landing
  of the linear part of each arm strictly below
  $2^h,\ h=\lfloor\kappa m\rfloor$. If G denotes its effective
  grade there, center at $(m-h)/(2\mu)$ and divide by $\sqrt m$.
  These positions have limiting law the indicated system at
  time $1-\kappa$. This convergence holds conditionally in mean
  on the outer cells of Resonance §5.
* Take any fixed positive cutoff R. As m grows the indicators
  of counted meetings with the origin **before** either arm
  has visited $[1,R]$, **on the event that the origin hits a fixed
  odd unit target** $b\le R$, converge jointly in law to
  $\mathbf1_{W_i=W_0}$. This includes the root mark on
  $x_{0,0}$ independently of the limiting indicators, for any
  finite mark invariant under T above some fixed bound with
  natural probabilities jointly with that hit. Precisely, use
  the unnormalized laws. For any mark value A the limit is
  the meeting law times the natural density of starts with
  that mark value and a hit of b. A unit here means prime to
  three.
* Suppose two arms hit prescribed odd targets prime to three
  at their respective first visits. Subtract their effective
  first-hit grades. For any specified integers $b_m$ with
  $b_m/\sqrt m$ tending to a nonzero real, the probability of
  both hits and difference $b_m$ tends to zero. If the limit
  is zero, the same conclusion holds for the event imposing
  **also** absence of a counted meeting before either arm has
  visited $[1,R]$. These statements are unconditional
  probabilities and do not condition on the hits.

We detail the extension since pairwise independent motions
across lists would not alone determine these assertions.

## 2. Several evaluations per row

Use [Resonance](../adversarial/Resonance.md) case 2 with
$N=2^m$, reference real inputs $X=2^{m+v}$ and
$2^{\epsilon_m}X$ and approximation $s=1$. When $d=1$ we
can work directly after activation, passing to subsequences
with a limit of the unclipped exponent in $[1,\infty]$ if
necessary. For $d<1$ its positive exponent D is d.
First consider a short interval strictly before the activation
time $t_a=(1-d)/\nu$ in the notation of Resonance, with
$\nu=\mu\log 2$. We need the assertion of §3 there with
a finite list of prescribed normalized grades on **each** arm.

In the two-copy argument there, on one elementary short
subinterval, the ideal common input consists of independent
binary Haar coordinates W and an independent grid phase.
Use the four rows r of Resonance (5), here with $P=Q=1$,
so explicitly
$$
              (1,0,0),\quad (1,0,1),\quad
              (0,1,0),\quad (0,1,1).
$$
Write $h'$ for the number of dates of the elementary subinterval,
comparable with $\log N$. By the common grid and reconstruction
of Resonance §3.1 the evaluations belonging to row r have
inputs
$$
               3^e (rW)+\lfloor 3^e \theta_r\rfloor ,
             \qquad e=O(\sqrt{h'}),\quad e\ge0,                  \tag{2}
$$
where $\theta_r$ is the application of that row to the
fractional phases. Here e counts above the least required
starting grade, which may be taken common to the whole
subinterval. Thus these are genuine bounded-row formulas with
offsets of log size $O(\sqrt{h'})$. The two reference inputs have
no additive translation. The error from freezing the
displacement and the negligible rounding ambiguities are as
in Resonance §3.1. The finitely many e can all use the same
subpower grid refinement. The test uses only the first
$h'$ bits, so extending W by fresh bits is legitimate.

Within one row $rW$ is Haar. Apply the [short binary path
theorem][short] to all its evaluations at once, with base 1
and initial grades e. It gives the within-row coalescing path
law, after centering, with the common grade shift restored.
For this application the displacement parameter is fixed given
the phases, and the conclusion is uniform by the sequence
version of that theorem.

To see independence between rows at the level of whole
systems, reveal the binary digits of **all three coordinates**
of W simultaneously. In this common filtration each centered
departure is a martingale difference. Given the past and
phases the next parity bit is an affine form on the new bits
over the two-element field, with linear part r reduced modulo
two, since the initial power and every subsequent accumulated
power of three are odd. Distinct rows have different nonzero
linear parts. In particular all centered products across
different rows have conditional expectation zero.

In any joint path limit the coordinates are continuous
martingales in the joint filtration, and products between
distinct rows are martingales. Indeed each marginal is tight,
the martingale tests against bounded continuous functions of
the joint past pass to the limit by the bounded fourth moments
of individual normalized fair walks, and a monotone class
argument gives the filtration assertion. Thus the cross
brackets vanish. The within-row brackets, determined by
the marginal path law, are zero up to meeting and thereafter
grow at the common variance rate. For example take sums of
products of increments on refining deterministic partitions,
which converge in probability to the brackets also in the
joint filtration. The martingale uniqueness argument at
the end of [the short path proof][short] now gives independent
coalescing systems for the four rows. Up to a first new
within-row meeting, choose one representative from each
current cluster. The diagonal bracket and zero cross brackets
give independent Brownian motion up to that stopping time
by appending fresh independent continuations and using
Lévy's characterization. Combine meeting representatives
and repeat conditionally, a finite number of times. This
identification uses the common filtration, with no inference
of joint independence merely from independent pairs.

For a fixed finite list of separated elementary subintervals
of sufficiently small total duration the joint grid argument
of Resonance gives independent copies of these systems on
the subintervals. The rest of Resonance §3.2 already treats
finite lists in the small-total-duration and resampling steps.
In particular inside each piece one may resample a submap
and bound the mean change for **each** evaluation, summing
for a Lipschitz test of the whole list. Once the successive
pieces have independent random maps, composing for each row
preserves the coalescing transition by definition. The
two-copy limit used to obtain conditional convergence is
therefore independent across the two replicas for the
full finite menu. This proves §3 of Resonance in the stated
form for several evaluations per arm. The arguments allow
$X$ continuous and log-uniform. Indeed for the projected
maps at fixed strictly positive dates one can replace X
by its integer part with only an $o(1)$ ambiguity, by
the fractional phase estimate in that proof, then subdivide
the octave to approximate the bounded continuous macroscopic
weight. Equivalently use real uniform cells with their one
partial integer at each end at vanishing total cost.

## 3. The actual families and landings

Pass from separated intervals to arbitrary successive pieces
as in Resonance §4. The later menus are fixed outside
negligible error on the finer cells of the preceding interval.
Thus the conditional assertion of §2, testing **all** the
chosen evaluations on the preceding interval, gives the
required factorization. After activation there is just the
one common projected menu by Resonance §4. Inward deletion
and composition use the marginal comparisons there, with
only a finite union of errors.

At absolute date t and effective grade G the projected inputs
for (1) are obtained by taking the integer part of
$$
                    3^G 2^{-t}2^\epsilon X .
$$
Thus the two menus used above cover every particle in (1).
At an interior date the grade per arm to use on its own
local clock is $G-k$, and the local date is $t-j_{k,\epsilon}$.
The two quantities subtracted are $O(\sqrt m)$ on our finite
list. Each marginal phase in (1) is uniform on the octave.

Consequently the marginal polynomial offset and order bounds
apply, equivalently by [Coalescence §1][coal] separately to
each list, since changing the base phase by $\epsilon_m$
costs $o(1)$ at the seam. The actual path at a short positive
initial time is within a vanishing normalized error of
$(k-j_{k,\epsilon}/2)/\sqrt m\to\mu u$ as first m grows
and then this time tends to zero. Apply the outward brackets
of Resonance §4, now on a finite list, with the single-arm
bounds for the error of each bracket and §2 for their
compositions. Marginal tightness permits passage to the
terminal precritical time as there. These comparisons
condition in mean, so the marginal errors controlled
unconditionally suffice.

The calendar in physical steps at normalized Brownian time
$t'$ here is $\lfloor t'm/\mu\rfloor$. Center effective grades
at half the calendar date, divide by $\sqrt m$ and then by
$\mu$. This gives initial positions u and variance rate
$\sigma^2$. At the first linear landing the same normalization
gives the first assertion in §1 by [Coalescence (5)][coal],
since the date equals
$\lfloor m+v+\epsilon+\gamma G-h\rfloor+1$ and the marginal
error in using the precritical calendar tends to zero in
probability. As in Resonance §5 one can omit $\epsilon$ in
the representative landing phases for both the dates and the
projected states. Its size times $2^h$ tends to zero, and
the union of seam failures has probability $o(1)$ after a
union over $O(\sqrt m)$ grades in a fixed normalized box.

## 4. Meetings, exact clocks and one root mark

Use landing bins of mesh at most $\zeta$ on a large fixed
box at the time of §3. The common-bin comparison in
[Coalescence §2][coal] and Resonance §5 gives, for members
of each selected common bin, actual counted meeting above
the cutoff with failure probability
$O(\zeta/\sqrt\kappa)+o(1)$, with the implied constant
allowed to depend on the list.

This uses the candidate test on the whole bin and outer cell.
Each bin has that bound for bad cells by common-clock
synchronization. The conditional bin law weights the bad
sets by the limiting marginal bin probabilities, so no
factor for the number of bins occurs. If R needs enlarging
for the fixed mark, do the comparison with the larger bound.

On any event defined by these bins, the mark on the origin
can be read on a single representative of its bin, up to
the same error. Use an integral effective grade near its
center and the corresponding projected state in the outer
cell. The common-bin test makes that mark agree throughout
the bin. Its average is its natural mean plus $o(1)$:
at a fixed integral effective grade the representative
uses the phase $\{m+v+\gamma G\}$, uniform on $[0,1)$, on
the octave $[2^{h-1},2^h)$. Replacing v by a value fixed
in each outer cell costs $o(1)$ by counting the rounding
boundaries, since the phase variation there is
$O(2^{-h}\exp(-\sqrt{\log N}))$. The conditional law of the
whole list of bins allows this cell-dependent multiplication.
For a mark taking several values apply the argument to each
indicator. Thus the common-bin test includes the origin
mark independently, up to the stated errors.

Here are details of the reverse comparison to meeting, since
a meeting **after** the landings need not have landed in a
common bin. Fix one pair and write H for the event that they
meet with equal grades before either visits $[1,R]$.
If the origin hits b, on H both arms hit b with equal
effective first-hit grades. For any fixed odd unit target,
on hits, the effective first-hit grade centered at
$m/(2\mu)$ differs from the corresponding centered landing
grade by $o_{\Pr}(\sqrt m)$ as first m grows and then
$\kappa$ tends to zero, by [Coalescence (8)][coal].
This is a marginal estimate with the effective offsets
canceling in the subtraction.

For precision, let the small-distance event be that the
two normalized landing grades differ by at most
$\alpha>0$. On this event one must not count all pairs
as having met. However its excess probability over the
unconditional common-bin event can be made arbitrarily small.
Indeed first use the time-one limiting pair, making the
probability of distance in $(0,2\alpha]$ small. Then take
$\kappa$ small: the pair law converges weakly and its
equality mass converges too by continuity of Brownian
meeting probabilities at a strictly positive time after
activation. This applies also to pairs from one list and
coincident initial positions. Finally use a sufficiently
large box and a continuity partition with mesh below
$\alpha$. The equality mass in the box is all counted.
Thus on origin hits the meeting event differs from
common-bin membership by arbitrarily small probability,
using the upper comparison by small distance and the
lower comparison by the bin merger. For a fixed finite
list the union bound suffices. This proves the mark
and meeting assertion in §1.

For the last assertion use the same marginal estimates
on the two prescribed hits. If $b_m/\sqrt m$ tends to zero,
the small-distance comparison and bin meeting again apply,
without any condition on the origin. For nonzero limit,
the limiting difference at time one has no atom there.
Indeed for two particles in the same list this follows by
reflection. For particles in distinct lists first condition
on the positions at activation, then use reflection for
the remaining positive duration. Shrinking the tolerance
around the nonzero limit proves the assertion.

[short]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[coal]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
