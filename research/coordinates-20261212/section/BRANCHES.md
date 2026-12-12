# The joint law of orbit labels when leading terms agree

**Proposed written theorem.** This extends
[PR230, polynomial inputs](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md)
(P230 below). We use its proof, including the Subspace Theorem,
the coalescing path and product projection arguments, mixed family
synchronization and the logarithmic profile estimate. We address
the case excluded by its condition (1). [Our parity block
result](POLYNOMIAL.md) concerns different observations and is
not a prerequisite here.

Use $T(2x)=x,\ T(2x+1)=3x+2$. Give each positive integer x
a color $f(x)$ with $f(Tx)=f(x)$ above a fixed bound. Suppose
the color alphabet is finite or countable with natural densities
$p_c$ summing to one. This includes the component of x, with
the mean and positivity inputs in
[PR230, Independence §5](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
We also allow the binary color of reaching one.

Take any fixed list of rational polynomials $P_i$ of positive
degrees $d_i$ with positive leading coefficients $a_i$. Use integer
inputs $x_i(v)=P_i(v)+O(1)$ with arbitrary uniformly bounded
rounding, for uniform integer $v\in[V,2V)$. Write
$\nu=\log 2-\tfrac12\log3$ and $D=\max_i d_i$.

## 1. A finite sampling rule

The joint colors converge in total variation to this law.

1. Group polynomials by degree and then by leading coefficient
   modulo $2^{\mathbb Z}3^{\mathbb Z}$. In each group multiply
   each polynomial by a suitable $2^a3^b$ with nonnegative
   integer a,b, so that the leading coefficients agree. Call
   the resulting polynomials $R_i$.
2. Start all particles at zero. For $j=1,\ldots,D$ take the
   particles with $d_i\ge j$. Separate them by equality of
   the lists of coefficients in $R_i$ of powers **at least j**.
   Evolve each class for time $1/\nu$ by coalescing Brownian
   motions of variance rate $1/4$. They move independently up
   to meeting, then move together, with equal starts identified
   immediately. Use independent randomness across classes and
   stages.
3. At each degree's last stage give each distinct surviving
   particle an independent color with probabilities $p_c$.
   Everyone joined to that particle receives its color.

The coefficient equivalences only coarsen among active particles.
A common further multiplier within one group has no effect.
The same assertion holds for $[cV,CV)$ with $0<c<C$ fixed,
for initial segments, and on fixed progressions of v. Indeed
an affine change of the parameter preserves all the indicated
degrees of differences after alignment. Initial segments follow
by a dyadic partition.

For example take two inputs in the same leading group of degree d.
Let $r=\max(0,\deg(R_i-R_l))$ with $r=0$ also for equality. Then
$$
 \boxed{\quad
 \lim_{V\to\infty}\Pr(f(x_i)\ne f(x_l))=
   (1-\textstyle\sum_c p_c^2)\,\frac2\pi\arcsin\sqrt{r/d}.
 \quad}                                                         \tag{1}
$$
Indeed after independent time $r/\nu$ their difference has
variance $r/(2\nu)$, followed by an independent Brownian
difference of variance rate $1/2$ killed at zero. By reflection,
the survival probability is
$\Pr(\sqrt r\,|G|>\sqrt{d-r}\,|G'|)$ for independent standard
normals. This gives (1). Different leading groups have independent
colors.

For consecutive squares with binary success probability p
the limiting mismatch density is **$p(1-p)$**. In contrast,
bounded perturbations of the same square have limiting mismatch
zero. The density p itself is not evaluated by this argument.

## 2. Maps away from the coefficient changes

First treat families in which leading coefficients of the same
degree are either equal or have ratio outside
$2^{\mathbb Z}3^{\mathbb Z}$. No scaling is then needed.
Use $L=\log V$ and fix $0<\kappa<1/(8D)$.
Put $N=\lfloor\kappa L/\log2\rfloor$ and take the cells of
P230 §5, of length $\lfloor V2^{-N}e^{-\sqrt L}\rfloor$,
ignoring a final incomplete cell. With $Q_t$ counting odd
departures, set
$$
 Z_i(t/L)=(Q_t(x_i)-t/2)/\sqrt L
$$
and interpolate. All one-coordinate tightness and residual
bounds of P230 apply, by taking one polynomial at a time.

Keep the following time intervals in scaled units, up to and
including the last one for each particle.
$$
  I_j=\left[\frac{j-1+2\kappa}{\nu},\frac{j-\kappa}{\nu}\right].
                                                                    \tag{2}
$$
On $I_j$ the prospective grade maps in P230 §3 converge to
one common Brownian map per coefficient class of stage j.
These maps for disjoint time pieces and different classes
are independent in the limit. Here convergence means joint
laws at finite lists of deterministic starting grades, in
expected conditional bounded-Lipschitz distance given the
cell. The simultaneous order comparison for inputs with
polynomial residuals holds unconditionally with probability
tending to one as in P230. We give the changes to its proof.

* First shorten the right ends in (2) by $\rho/\nu$ for a
  fixed small $\rho>0$. In the grid estimate use
  $\kappa'=\kappa+\rho/2$ as the retention threshold and
  $\delta=\rho/4$ as the extra cell exponent. This leaves
  the required margin even on our cells. On each short piece
  starting at s in this interval, precisely the powers of
  degree at least j are retained. The omitted powers give
  a total displacement in the projected start bounded by
  $V^{j-1-\nu s+o(1)}\le V^{-2\kappa+o(1)}$, uniformly
  for grades $g=\lfloor sL\rfloor/2+O(\sqrt L)$. They can
  be discarded in P230 (9) along with the rounding terms,
  using the same continuous uniform comparison and union
  bound over the grade menu. Thus equal coefficient lists
  actually use **the same** projected integer at each common
  test grade with probability tending to one.
* Distinct retained rows are either linearly independent in
  pairs or have proportionality outside the indicated group
  of ratios. In fact proportionality forces the same highest
  degree, and if the leading terms are equal it forces equal
  rows. Hence P230 (10)–(11) and the vanishing cross-bracket
  argument apply unchanged, after collecting all test grades
  for equal rows into a single list. Only pairwise rank two
  is required among nonproportional rows.
* As in P230 §§1,4 take two conditionally independent samples
  from a random cell. The short-total estimate applies across
  all stages, using the minimum positive left endpoint in (2).
  Extend to touching pieces inside each stage by inward
  deletion. Compose and use the low-degree product projections
  on the finitely many pieces with their respective active
  lists. This gives independent maps on the two samples and
  on all disjoint pieces, proving the mean conditional claim
  for the shortened intervals. We never compose through an
  omitted interval in this step.
* To recover full right ends, the cost of shortening an
  interval in an evaluated output goes to zero in probability
  as $\rho\downarrow0$, uniformly in the limit superior in V.
  This follows from the **unconditional** one-map argument
  of P230 §§3–4 with one cell and, for example, retention
  threshold $\kappa/2$. The deterministic-start trajectories
  through the full and shortened intervals converge jointly
  at both endpoints to the same Brownian path evaluated
  there. This suffices since the expected conditional error
  for bounded Lipschitz tests is bounded by the unconditional
  expected truncated displacement in this coupling.

## 3. Crossing the omitted intervals

Let $U^\kappa$ be the vector of final particle positions in
the rule of §1 with the duration of each stage changed to
$(1-3\kappa)/\nu$. Put $t_i^*=(d_i-\kappa)/\nu$. For any
fixed finite rectangular binning of the vector we have
$$
 \limsup_{V\to\infty}
 \left\|\mathcal L(\text{cell},\operatorname{bin}(Z_i(t_i^*))_i)
    -\mathcal L(\text{cell})\otimes
                  \mathcal L(\operatorname{bin}(U^\kappa))\right\|_{\rm TV}
       \le e(\kappa),\qquad e(\kappa)\longrightarrow0.               \tag{3}
$$
Importantly, the error bound is independent of the fineness
of the fixed bins. Parentheses in (3) indicate binning the
whole vector.

To see this, set $\epsilon=\kappa^{1/4}$. The probability
of any actual normalized displacement greater than $\epsilon$
over the gaps before the kept intervals has limit superior
$o_{\kappa\to0}(1)$ by the marginal path limit in P230.
There are at most D gaps on any arm. We need no independence
of those displacements from the subsequent maps.

Couple the prospective evaluations on a countable dense grade
set to independent limiting maps, with these ideal maps
independent of the cell. For instance use §2 on each finite
initial list, coupling conditionally on the cell by the
Prokhorov criterion and extending by conditional laws to
all remaining variables. Finite-dimensional mean bounded-
Lipschitz convergence implies convergence of the mean
Prokhorov distance to the fixed target law, since both
metrize weak convergence. A diagonal list increasing slowly
gives convergence in probability on every fixed coordinate.
Along any subsequence we may then take a further joint weak
limit including the tight actual cut grades. The marginal
law of the ideal maps is still as specified. To estimate
the probability that the actual and ideal bins differ it
suffices to use this joint limit, without the cell, since
the ideal vector was independent of the cell at every V.

In this limit an actual starting grade at a kept interval
is bracketed by the images of deterministic rational lower
and upper tests, in the following sense. Whenever the
starting grade lies strictly between the tests, the actual
**ending** grade lies between their outputs. This is the
simultaneous order and polynomial residual comparison of
P230 §§3–4. Use countably many rational tests and strictly
positive rational inner margins, first on a bounded grade
range and then increasing it. In particular at an incoming
**ideal** grade z, random but independent of the next ideal
map, we may use comparisons from $z\pm 2\epsilon$ by taking
rational limits. Monotone maps are almost surely continuous
there, by preservation of expected gaps and independence.

For each particle the two ideal comparisons meet by the
end of this interval except with probability $O(\epsilon)$,
by the Brownian reflection principle and the positive
lower bound on the duration. Union bound over the list
and stages. On this event of successful comparisons and
small omitted displacements, induction from zero shows
that the actual and ideal endpoints are **equal in the
joint limit** on every kept interval. Indeed after each
omitted gap the actual input is within $\epsilon$ of the
ideal one. This proves (3), since the marginal ideal
endpoints are normal and give zero mass to the finitely
many bin boundaries. We used equality of scaled limiting
grades. No claim of exact equality of prelimit integer
grades is required.

## 4. Reading the colors

Use first strict crossings as in P230 §5, with the single
change that the predicted input is
$y_i=a_i v^{d_i}$ throughout. Up to the crossing the ratio
$x_i/y_i$ is $1+O(1/V)$, so all earlier actual states remain
above $(1-o(1))2^N$. At the crossing the change from using
$x_i$ in the multiplicative term is $O(2^N/V)=o(1)$.
By the individual path limit and residual bound applied
slightly past $t_i^*$, the landing grade $q_i$ and the
predicted landing state $Y_i$ obey
$$
 q_{*,i}=\frac{d_i L-N\log2}{2\nu},\qquad
 \frac{q_i-q_{*,i}}{\sqrt L}=\frac{\log2}{\nu}Z_i(t_i^*)+o_{\Pr}(1),
 \qquad Y_i(q,v)=2^{N-1+\{\log_2 y_i+q\log_2 3\}} .
$$
The actual state differs from $Y_i(q_i,v)$ by at most a
fixed polynomial in L outside probability $o(1)$.
Consequently (3) holds for the normalized landing grades
with ideal vector $W^\kappa=(\log2/\nu)U^\kappa$ and the
same error. Use its rounded grades
$$
          \widehat q_i=\lfloor q_{*,i}+\sqrt L\,W^\kappa_i\rfloor
$$
independently of v. Rounding costs $o(1)$ for any fixed bins.

Here are details of the replacement in the presence of
atoms on equalities. Take a bounded normalized window and
bins of width at most $\eta$. For a fixed bin and coordinate,
the values of $\lfloor Y_i(q,v)\rfloor$ for all grades in
that bin and all v in the cell, even with polynomial offsets,
have the same color except on cells of total probability
$O(\eta/\sqrt\kappa)+o(1)$. This is precisely the anchor and
mixed family estimate in P230 §5, whose size and derivative
conditions (13) hold for $y_i$. In making a single anchor
for the cell one can use its leftmost v. The unfloored
quantity varies by $o(1)$, so the possible unit carry is
absorbed into the offsets. We charge bad cells for the
**selected** bin using (3) once on the entire partition.
In the independent product law their cost is bounded by the
sum of the individual costs weighted by the marginal normal
bin probabilities. This costs $O(\eta/\sqrt\kappa)+o(1)$
for the fixed family, with no joint density assumption.

Thus, for $V\to\infty$ first, then finer bins and a growing
normalized window at fixed $\kappa$, the limit superior of
the total variation error on replacing the actual colors by
$$
                f(\lfloor Y_i(\widehat q_i,v)\rfloor)
                                                                    \tag{4}
$$
is $O(e(\kappa))$. To see this directly, on good cells a
function of the cell and the vector of bins determines the
colors. Give that function arbitrary values on bad selections,
then use (3) for its distribution and for the bad event.
The tails are controlled by the one-dimensional normals.

There is an exact scaling
$W^\kappa\overset d=\sqrt{1-3\kappa}\,W^0$, by Brownian
scaling from the common origin. In particular the terminal
partition by ties is independent of the choice of duration
in distribution. On each such partition the subprobability
in the distinct coordinates has an $L^1$ density. Indeed
preassign each particle independent Brownian drivers, keeping
the smaller index on a collision. Each final representative
has followed its own driver from time zero, since it never
lost a collision. The restricted distribution of these
representatives is dominated by the unrestricted joint
Gaussian. Equalities across different final groups have
probability zero. Dilation is continuous in $L^1$, so we
can replace $W^\kappa$ by $W^0$ in (4) at cost $o(1)$ as
$\kappa\downarrow0$, uniformly in V.

For tied coordinates the degree, the leading term, the
grade center and the sampled grade in (4) are identical.
Test now any fixed tuple of colors, assigning probability
zero on a partition incompatible with it. On a compatible
partition use one test per representative. Approximate the
subprobability density in $L^1$ by finite sums of constants
times products of uniform densities on fixed bounded
nondegenerate intervals. For a product, average each
representative separately in its grade. Its normalized
interval corresponds to a grade interval of length
asymptotic to a fixed positive constant times $\sqrt L$,
with two possible partial endpoint weights. The ratio of
this length to $\sqrt{N-1}$ tends to a constant times
$\kappa^{-1/2}$. Thus
[PR230, Spectrum](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/SPECTRUM.md#consequences)
gives convergence in mean square to the required color
probability in the successive limits. As in P230 §5 the
bounded-density continuous phase and discrepancy $O(1/V)$
for discrete v justify using the phase estimate. Bounded
variation $O(2^N)$ of the squared error suffices.

Telescope each bounded product, then send the approximation
error to zero. This gives one independent draw per surviving
particle, as claimed. Pointwise convergence on the countable
tuple space implies total variation convergence since the
stated limit has mass one.

## 5. Removing the normalization restriction

Apply what is already proved to a pair with the same polynomial
and bounded rounding differences. Their colors agree with
probability tending to one. In particular for any polynomial
input x as in the statement,
$$
       f(3x)=f(3x+2)=f(2x+1)=f(2x)=f(x)
$$
outside probability $o(1)$. The second and last equalities
are exact for sufficiently large V. Iterate this observation
a fixed number of times and use a union bound to replace
each original input by the chosen multiple. This proves
the rule in full generality.
