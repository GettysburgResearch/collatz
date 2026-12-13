# The ordinary phase at several resolutions on one rotation orbit

**PROPOSED written theorem, source-qualified.** We use
[SOURCE](SOURCE.md), [PR 230, COALESCENCE][C] and their inputs.
Our observation uses Haar phase rather than sampling the hit
measure itself. The size-biased process at the hit is treated in
[PALM](PALM.md). The one-point size-biased distribution in the
unwrapped coordinate is already [PR 230, MAXWELL][M].

## 1. Setup and result

Use the shortcut map T and a fixed positive odd target b coprime to
three. Let $l(x),q(x)$ be the raw first visit time and preceding
odd count on visits. Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$ and
$\sigma^2=1/(4\mu^3)$. Let $\eta$ be the **unnormalized** ordinary
limiting measure on the unit circle of
$$
            \{\log_2 x+\gamma q(x)-l(x)\}
$$
on these visits. Its mass is the hit density $d>0$. For integer n
let $I_n(v)$ denote the half-open dyadic interval of length $2^{-n}$
containing v, with any deterministic origin, and let
$D_n(v)=2^n\eta(I_n(v))$. The origins may vary with n.
One may instead use $D_n(v)=2^n\eta(v+2^{-n}I)/|I|$ for any
fixed nondegenerate bounded interval I.

Take N tending to infinity, $n_i/N\to s_i$ for finitely many
$0<s_1<\cdots<s_r$, and the **same** uniform v on the circle.
Form the random measures
$$
             M_i^N=\frac1{\sqrt N}\sum_{j\in\mathbb Z}
                        D_{n_i}(v+j\gamma)\,\delta_{j/\sqrt N}.
                                                                    \tag{1}
$$
Use the following limiting system.

* Put $s_0=0$. Independently for each i, let $A_i$ be the map from
  initial position to final position of coalescing Brownian motions
  run for time $s_i-s_{i-1}$ at variance rate $\sigma^2$.
  For any finite list of starting points these run independently
  until they meet, then together.
* Write $B_i=A_1\circ\cdots\circ A_i$. Give each distinct image
  point y of $A_1$ an independent Bernoulli-d mark $H_y$,
  independently of all the motions. Define
  $w_i(y)=|B_i^{-1}\{y\}|$, using Lebesgue length, zero on an
  empty preimage. Set
  $$
               M_i=\sum_y H_y w_i(y)\delta_y .
  $$

**Theorem.** Jointly $M_i^N\Rightarrow M_i$. More precisely, on
any fixed bounded output interval retain the atoms of the vector
measure with the **same j** across all observations, padding their
mass vectors by zeros for missing coordinates. At the limit the
positive vector atoms are finite in number almost surely. They
can be matched in law at distances tending to zero, with their
mass vectors converging, and the unmatched mass tending to zero.
This holds jointly for any fixed number of permitted versions of D,
with identical limiting coordinates at the same resolution.

For precision, the matching assertion uses the metric given by the
infimum over partial one-to-one matches of the sum of the following
costs. An unmatched atom costs the $\ell^1$ norm of its vector.
A pair $(x,a),(y,b)$ costs
$\|a-b\|_1+\sum_i\min(a_i,b_i)\min(1,|x-y|)$.
It is a metric on finite unordered lists of nonzero atoms, allowing
repetitions. The triangle inequality follows by composing partial
matches, since in each coordinate any decrease below the smaller endpoint
mass at an intermediate point is paid for twice in the two
absolute discrepancies.
For our purposes convergence against bounded Lipschitz functions
of these lists suffices. In particular coalescence into *nearby*
indices would not be enough for the assertion.

Use a countable dense set of starting points and extend by right
limits in the Brownian construction. Each map has finitely many
steps on compacts a.s. by the adjacent nonmeeting bound, and tends
to the corresponding infinity at each end by the Gaussian marginals.
The expected number of images of an interval J is bounded by
$1+C|J|/\sqrt{s_i-s_{i-1}}$. Both one-sided versions agree a.s.
at each deterministic point. The independent composition has the
time-$s_i$ law by the finite transition property, with no boundary
ambiguity since each later countable image is independent of the
previous maps. These facts also show that any fixed output interval
endpoint is missed a.s. The expected limiting measure is $d\,dy$
by the one-point Gaussian law, equal to the limit of the expected
measures in (1).

## 2. Reading the phase mass by integer trials

For each n put $m=n+\lceil n^{1/4}\rceil$,
$Q=\lfloor m/(2\mu)\rfloor$. For integer a define
$$
 \begin{split}
 X_m(a,v)&=\left\lfloor 2^{m+\{v+(a-Q)\gamma\}}\right\rfloor,\\
 J_m(a,v)&=a-Q+q(X_m(a,v))\quad\text{on a hit,}
 \end{split}                                                       \tag{2}
$$
using a cemetery value on a miss. The integer m makes the phase
of this continuous input exactly $v+J_m(a,v)\gamma$ on a hit,
where the clock is that of its rounded integer.
Let $C_m$ be the density of the image of uniform u on hits by
$u\mapsto\{u+\gamma q(\lfloor2^{m+u}\rfloor)\}$. The image
uses the hit **subprobability**. Each cell is translated, whence
for almost every v
$$
         C_m(v+j\gamma)=\#\{a\in\mathbb Z:J_m(a,v)=j\}.
                                                                    \tag{3}
$$
For each permitted observation,
$$
                        \|D_n-C_m\|_1=o(1).                        \tag{4}
$$
Indeed [SOURCE §2](SOURCE.md) for $h=0$ and the ordinary hit
probability give this for the one-sided box. Any fixed bounded
interval of positive length works by the same Lipschitz bound with
changed constants and the translation estimate there. For cell
averages one can test the measures by a function constant on each
cell. A short smoothing of width $\epsilon 2^{-n}$ gives an admissible
Lipschitz test for each fixed $\epsilon>0$. Its error is bounded by
twice the mass within $\epsilon 2^{-n}$ of a cell boundary. This
mass for $C_m$ is at most $2\epsilon+o(1)$ by averaging shifts
through one cell and using its uniform translation estimate in SOURCE.
For $\eta$ majorize the boundary strips by a Lipschitz test equal to
zero outside the doubled strips and apply the same comparison.
Finally the cell average of $C_m$ differs from $C_m$ in $L^1$ by
$o(1)$, again by the translation estimate. This proves (4) by
letting $\epsilon$ decrease.

Summing (4) over the relevant j in (1) costs $o(1)$ in expected
matching distance. We can further take only $|a|\le K\sqrt N$
in (3), at a cost tending to zero as K tends to infinity. For a
fixed j the omitted indices on hits satisfy
$|q-Q|>K\sqrt N-|j|$. Integrating in v and using
$a=j+Q-q$ gives exactly the corresponding omitted probability
under uniform u. This tends to zero uniformly on bounded output
intervals in the successive limits, by COALESCENCE (1).
The analogous truncation of the limiting input costs vanishing
expected mass by Gaussian tails.

## 3. Joint trials at several scales

We claim that for any fixed finite list of inputs $a/\sqrt N\to x$,
possibly at several scales, the non-cemetery positions
$J_m(a,v)/\sqrt N$, the hit statuses, and the partition of hits
by **exact equality of J** converge jointly. At scale i use
$B_i(x)$, its mark and the equality partition. This claim includes
arbitrary deterministic ties and labels that vary with N.

For one scale rotate v by $-Q\gamma$ and apply COALESCENCE (1)
including the equality conclusion, adjusting the space normalization
from $\sqrt m$ to $\sqrt N$. To induct, write $m'>m$ for the
top two sizes and $Q',Q$ for the corresponding centerings.
For the top trials put $u=\{v-Q'\gamma\}$ and use the absolute
dates and grades of COALESCENCE §§1–2 with initial real number
$2^{m'+u}$, arm index a and initial absolute grade a. Stop at the
first date for the arm when its linear part is below $2^{m+1}$.
If the minimum arm index is negative one can first rotate u and
subtract the minimum index as in COALESCENCE, then restore the
offsets. This gives the very same crossing, since changing the
baseline by $3^k2^{-\lfloor u+\gamma k\rfloor}$ changes every
absolute grade and date by the corresponding common offsets.

Write g for the crossing grade. The ideal landing point is exactly
$$
           2^{m+\{v+(g-Q')\gamma\}} .
$$
The real state is within a fixed polynomial in N with probability
tending to one, and there has been no previous visit to b. The
input at the m scale is thus indexed by $a'=g-Q'+Q$.
The joint law of the $a'/\sqrt N$ converges to that of the
coalescing map $A_r$ applied to the initial list. This convergence
holds in mean conditional bounded-Lipschitz distance over
v-cells of length $2^{-m-\lceil\sqrt N\rceil}$.
These assertions use COALESCENCE (3),(5) and its conditional
argument at the end of §1. In that application the lower log level
$m+1$ is a fixed limiting fraction in $(0,1)$ of $m'$.
The restriction to fractions below $1/4$ used there for a later
limit is immaterial here. The precritical horizon
$(1-\lim m/m')/\mu$ is strictly inside $(0,1/\mu)$.
The lengths in the real coordinate are
$2^{m'-m-o(N)}$, exactly as required for the mean conditional
argument. The rotation seam may cost a bounded number of cells.

On a fixed large compact range partition the possible scaled
$a'$ into bins of width at most $\epsilon$. For each bin choose
one deterministic integer representative, approximating its
midpoint in scaled coordinates. Except on a set of cells of
probability $O(\epsilon)+o(1)$ **per bin**, all its possible
landings at the m scale, allowing the stated polynomial errors
and variation throughout the cell, give the same hit status and
on hits the same J as the representative. Here J uses the true
input index $a'$ for each landing. This is COALESCENCE (6),
using a crossing level $m+1$ comparable with N. Explicitly the
earliest grade and latest crossing date give an anchor z. The
other candidates are $2^e3^k z+c$ with
$0\le e,k\ll\epsilon\sqrt N+1$ and
$\log(2+|c|)\ll\epsilon\sqrt N+\log N$.
After e steps on each the mixed affine joining estimate gives
common states and equal effective grades, before a visit to b.
This is a property of the full bin and cell. The conditional
probabilities of choosing each bin converge in mean absolute
error to their deterministic Brownian probabilities, as all
marginals are continuous. Multiplying the bad-cell estimate by
these probabilities and summing costs only
$O(\epsilon)+o(1)$ per selected arm.

For the finitely many lower trials and fixed representatives the
outputs are constant on the v-cell except on vanishing probability.
Indeed each rounded input has $O(2^m)$ boundaries on the circle as a whole, so crossing any of them costs
$O(2^{-\lceil\sqrt N\rceil})$ per trial. Hence the joint bin
selection can now be replaced by that of $A_r$ **independent** of
all these trials. On hits the top J is exactly the lower J because
$g-Q'=a'-Q$. Apply the induction claim at the lower levels.
Finally send $\epsilon$ to zero and then enlarge the compact range.
An independent Brownian bin position and its representative give
the same output under $B_{r-1}$ with probability
$1-O(\epsilon/\sqrt{s_{r-1}})$ by reflection. Thus the removal
of the bins preserves all equality flags in the limit. This proves
the claim.

## 4. From trials to atoms

Keep the compact input and output truncations of §2.
At each scale take l independent uniform samples of the input
indices in the truncation, independently over scales.
Give each weight equal to the total input mass divided by l,
then retain only their successful outputs in the fixed output
interval, grouping exact ties. For fixed l the resulting lists
converge by §3, allowing random uniform indices by a coupling
with their continuum limits and bounded convergence.
Boundary tests have no limiting atoms at a fixed endpoint.

Here is why the sampling can be removed even in the matching metric.
For one row of total input mass T, write $p_j$ for the probability
of output j given v, including the truncation in the event.
The expected mass missed by an independent pilot sample of k
indices is $T\sum_j p_j(1-p_j)^k$ conditionally. Its unconditional
mean converges for each k by §3 on $k+1$ trials. In the limit the
row is purely atomic, so this expectation tends to zero as k grows.
On the at most k pilot atoms the expected sum of absolute weight
errors in an independent l-sample is at most $T\sqrt{k/l}$ by
the individual binomial variances. Off the pilot list both the
true and expected empirical mass are bounded in expectation by
the missed-mass expression. The same proof works for the limiting
rows. Choose k large and then l large. Summing these errors across
rows also controls matching by the same j, including trials seen
in only some rows. This proves the result after the truncations
are removed.

[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
