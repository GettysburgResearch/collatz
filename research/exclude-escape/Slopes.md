# Independence at every slope of finite irrationality exponent

**Explore · PROPOSED, source-qualified written proof.** Let $T$ be
the positive integer shortcut
$$
              T(2x)=x,\qquad T(2x+1)=3x+2 .
$$
Use $Q_j$ for the number of odd departures in the first $j$
steps. Logs are natural unless indicated. Set
$\nu=\log2-\tfrac12\log3$. A mark $f$ is bounded, has a natural
mean $p_f$ on positive integers and satisfies $f(Tx)=f(x)$
above some fixed height. It can record a component or a visit
to a fixed target under the ordinary density inputs of
[Independence §5][ind].

### The result

Fix any positive irrational $\lambda$ of finite irrationality
exponent, i.e. satisfying (1) of [Separation](Separation.md).
In a fixed bounded interval $I$ of positive length take v
uniform on the integers of $NI$. Use two **actual** integer
launches
$$
 \begin{aligned}
 x_1&=v+b_1+O(1),\\
 x_2&=\lambda R_N v+b_2+O(1),
    & R_N&=p_N/q_N>0,\quad p_N,q_N\in\mathbb N,\quad
                         p_N+q_N=N^{o(1)} .
 \end{aligned}
$$
The translations are arbitrary real numbers, possibly varying
with N. Assume $R_N\asymp1$, $x_i\asymp N$ uniformly and
allow the rounding errors to depend on v. Then
$$
       \boxed{\displaystyle
           \mathbb E_v f(x_1)g(x_2)\longrightarrow p_f p_g.}       \tag{1}
$$
For instance this applies to the ordinary marks of $v$ and
$\lfloor\lambda v\rfloor$ on $[N,2N)$.
For **every** positive irrational $\lambda$ there is at least
a subsequence of dyadic N, depending on the slope alone,
on which (1) holds for $R_N=1$ and the other choices as above.
More generally the subsequence works for
$\log(p_N+q_N)=O(\sqrt{\log N})$.

The key conclusion will be (2), independence of two centered
grade observations conditional on a common short source cell.
It also holds on the indicated subsequence for arbitrary
irrationals. A consequence for real correction laws on individual
components is given in [Mutual](Mutual.md).

### Scope and inputs

We use the proposed results [Curves][curves] §§2–6, in
particular the **single** launch part of its conditional grade
proof, and [Flow][flow] §§1–4, [Coalescence][coal] §1,
[short binary paths][short] and [Independence][ind] with
their inputs. This includes the rational finite-place Subspace
Theorem in [Separation](Separation.md). [Exceptional][exc]
already covers slopes outside a set of Hausdorff dimension
zero and covers all algebraic irrationals. The result here deals also with any
transcendental of finite irrationality exponent, even on
the exceptional frequency grids of that approach. It
retains the obstruction at extremely well approximable
slopes in [Exceptional §2][exc]. We make no priority claim.

The earlier proof supplied fully uniform grids on collections
of sufficiently short total time at algebraic slopes. We do
not assert such a grid result at the slopes here. The idea
is to rule out dependence of the **actual limiting tests**
by using which intervals supply their orthogonal expansions.
In particular a lack of independence of some observations of
the binary tapes would not be sufficient for dependence in (1).

## 1. Conditional law

Write $L=\log N$, $n_t=\lfloor t L\rfloor$. Fix
$0<\kappa<1/4$ and partition the sample into consecutive
cells of a common integer length $N^{1-\kappa+o(1)}$,
discarding a last incomplete cell of negligible probability.
Use
$$
   Z_i(t)=\frac{Q_{n_t}(x_i)-n_t/2}{\sqrt L},\qquad
            t_0=(1-\kappa)/\nu .
$$

We claim convergence in mean bounded-Lipschitz distance
over the cells in the following form.
$$
 \boxed{\displaystyle
   {\cal L}((Z_1(t_0),Z_2(t_0))\mid\text{cell})
                  \longrightarrow {\cal N}(0,t_0 I_2/4).}         \tag{2}
$$
For now use (1) of Separation on $\lambda$.
Take fixed $0<s<t_*<t_0$, $\rho=1-\kappa-\nu t_*>0$.
We first work strictly between time zero and $t_0$.

## 2. The two limiting collections of random maps

On a short interval $[u,v']\subset[s,t_*]$ the prospective
grade map for arm i at rational input z is
$$
   \mathcal G_{i;u,v'}(z)=
    \frac{k+ Q_{n_{v'}-n_u}
         (\lfloor3^k2^{-n_u}x_i\rfloor)-n_{v'}/2}{\sqrt L},
        \qquad k=\lfloor n_u/2+z\sqrt L\rfloor .
$$
Use all rational subdivisions of $[s,t_*]$, including strict
inward deletions with rational relative endpoints. Use short
durations below a fixed cap from Curves §§3–4, taking that cap
sufficiently small compared with $\rho$ and $\kappa$.

We specify the marginal limiting input that we use. Along
each sequence of N pass to a subsequence of conditional
experiments on cells as in [Curves §4][curves]. Concretely,
sample a cell at each N. By further extraction, for almost
every sequence of cells the single-arm grid errors and
conditional order and carry failure probabilities used
there tend to zero on all these fixed intervals. It suffices
to use a countable family of integer bounds, rational
grades and cutoffs and take a diagonal sequence with
summable mean errors. Now fix such a sequence of cells.
Subsequential joint weak limits exist for both countable
arrays by marginal tightness.

In each limiting law **separately in either arm**, the maps
on disjoint time intervals are independent. They have
nondecreasing right-limit versions, are continuous almost
surely at every fixed input and compose on subdivisions.
On one interval any finite list of evaluations has the
coalescing Brownian law of variance rate $1/4$.
Here are the input checks for this assertion.

* For one arm, every Fourier frequency in Curves §1 is
  multiplied by the same real factor bounded above and
  away from zero. Thus the scalar bounds there apply before
  this multiplication with the same exponents. Translations
  do not change the exponential sum bound. The scalar grids
  of Curves §2 are uniform in total variation on intervals
  of sufficiently short total duration, conditionally in
  mean. The order and carry estimates are simultaneous
  over all grades in any fixed normalized range, by the
  bounded density comparison in Curves §4. In fact
  $\Pr(x_i=j)=O(1/N)$ uniformly in j from the assumptions
  on the slopes and rounding errors.
* On a single prospective interval, with the least listed
  grade $k_0$ as baseline, use the integer and fractional
  parts of the rescaled smooth launch $3^{k_0}2^{-n_u}y_i$,
  where $y_i=x_i-O(1)$ denotes the corresponding unrounded
  linear function. The ideal comparison launches are
  $3^{k-k_0}W+\lfloor3^{k-k_0}\theta\rfloor$ with common
  uniform binary W independent of uniform $\theta\in[0,1)$.
  This is Curves (7) for a scalar grid. The phase resolution
  and the negligible initial rounding error are as there,
  since $s>0$. Conditional on $\theta$ the offsets have
  log size $O(\sqrt L)$ and all exponents are $O(\sqrt L)$.
  Thus [short binary paths][short] gives exactly the stated
  finite-dimensional law, after centering and dividing the
  Brownian normalization by two. This is the single-base
  use of that result in [Coalescence §1][coal].
* Inward continuity, composition and independence on all
  disjoint intervals then follow from Curves §4 and
  Flow §§1,4 in the single-arm case. In particular the
  map of a whole interval is obtained by composing
  independent maps on equal small subdivisions. The
  Brownian law extends to the full duration in this way.

No cross-arm independence is used in §2. Write $F_i$ for
the composed limiting maps from s to $t_*$. In particular
for fixed starting inputs their endpoints are the same
random variables on any sufficiently fine equal subdivision.
This follows by the composition argument with rational
brackets of Flow §4, or by using common refinements.

## 3. A nonzero paired projection supplies a full set of frequencies

Use an equal subdivision of $[s,t_*]$ into short cells I,
writing its time locations as in Separation by subtracting s.
Let $Y_i$ denote a centered threshold test on $F_i(z_i)$
for deterministic real inputs $z_i$. Take its orthogonal
components $Y_{i,D}$ as in Spectral over the maps of that
arm on the subdivision. Suppose the total
of the durations of the selected cells, **counting both
arms**, is less than $\rho/(8\log2)$. If
$$
                      \mathbb E\,Y_{1,D_1}Y_{2,D_2}\ne0,         \tag{3}
$$
then $D_1,D_2$ admit (2)–(3) of Separation with duration
$t_*-s$ and $\eta=\rho/2$.

**Approximating the limiting tests.** In each arm approximate
$Y_{i,D_i}$ in $L^2$ by a finite sum of products of centered
bounded continuous functions of finite rational evaluations,
one factor for **each** cell of $D_i$. This follows from
density of product functions on the finite product of map
spaces, then applying the bounded orthogonal projection.
Equivalently use cylinder functions on countably many
rational evaluations, which determine the right-limit maps.
Choose accuracies giving a nonzero mixed expectation by
Cauchy–Schwarz. Some pair of products still has nonzero
expectation. Replace the map in each cell by the map on
a strict inward subinterval $[c_I,d_I]$ and recenter each
factor under its new marginal. By inward continuity in
Curves §4 we may do so while retaining nonzero expectation.
The required approximations use only the conditional
subsequential limit just fixed.

**Finite realization of a factor.** Along the common
subsequence the products of these bounded continuous
tests on the finite maps converge in expectation to this
nonzero number. In one selected cell of one arm take
$k_I$ the least listed grade, $n_I=n_{d_I}$,
$h=n_{d_I}-n_{c_I}$. Use the scalar phase
$$
                         \{3^{k_I}2^{-n_I} y_i(v)\}.
$$
Ignoring initial rounding, the prospective inputs are
the floors of $2^h3^{k-k_I}$ times this phase, modulo
$2^h$. That residue suffices for all h departures.
Thus the factor is a bounded step function of one circle
coordinate, with at most $2^h N^{o(1)}$ jumps. Its Haar
mean tends to zero by the single-cell ideal comparison.
Initial rounding changes the factor only within
$2^{-h}N^{-\nu s+o(1)}$ of a jump, since the unrounded
launch error is bounded before the rescaling.

Here and below the probability of such exceptional sets
may be bounded directly on the chosen conditioning cell.
The real phase advances by a step of absolute value
$N^{-\nu c_I-(h/L)\log2+o(1)}$. A union of at most
$2^h N^{o(1)}$ phase intervals has probability at most its
length plus $o(1)$ by counting on complete turns with error at
most the number of intervals times the step per unit
length and allowing two incomplete turns. The step times the
number of intervals vanishes and the conditioning cell
contains a growing number of turns by the small cap on
duration and the margin $\rho$. This also proves the
rounding assertion. All estimates hold with the fixed
finite lists used here.

By Fejér smoothing we can replace the step function by
a uniformly bounded trigonometric polynomial of degree
$\le2^h N^{o(1)}$, subtracting its mean so that it has
**no constant term**, with $o(1)$ conditional $L^1$
error. For example use a factor $N^\xi$ above $2^h$
with $\xi\to0$ so slowly that $N^{\xi/2}$ dominates
the subpower jump factor. Within distance $2^{-h}N^{-\xi/2}$
of any jump use the probability estimate just proved,
and elsewhere the Fejér tail bound $O(N^{-\xi/2})$.
We have not claimed uniform distribution of the joint grids.

**Finding the frequency.** Expand the resulting product
of polynomials over both arms. Each signed frequency on
the integer variable v has the form
$$
      \frac{1}{q_N}(B_1+\lambda B_2).
$$
Indeed multiply the nonzero Fourier indices on the two
arms by respectively $q_N,p_N$, both $N^{o(1)}$.
These are exactly the sums in Separation (2). Translations
give only constant phases. The absolute frequencies tend
to zero uniformly by $s>0$. Unless (3) of Separation holds
for at least one choice of indices, each exponential
average on the conditioning cell has size at most
$N^{-\rho/2+o(1)}$ by the geometric sum bound. There are
at most $N^{\rho/8+o(1)}$ terms by the duration restriction,
and all coefficients are bounded at fixed subdivision.
This contradicts the nonzero limit. It gives a witness
at every sufficiently large N of the chosen subsequence,
so the witnesses exist simultaneously over any set of
edges of this finite subdivision.

## 4. From covariance to a dominated measure on edges

Suppose two such tests have covariance of absolute value
$\delta>0$ in our limiting law. On the equal subdivision
of mesh w delete in either arm all projections with
$w\,\#D_i\ge\rho/(16\log2)$. Their total squared norm
is $o(1)$ by the first moment in Spectral §4 away from
the endpoints of the lift, followed by taking the
endpoint allowance to zero. Thus the mixed expectation of the
two remaining sums has absolute value at least $\delta/2$
for small w.

Use the bipartite graph joining the remaining subsets
when (3) holds. Any vertex cover has weight at least
$\delta^2/8$ using weights $\pi_i(D)=\mathbb E Y_{i,D}^2$.
In fact split the expectation according as the first
vertex is covered or not. The first sum is bounded by the
square root of the weight of the covered first vertices
by Cauchy–Schwarz and marginal orthogonality.
In the second sum only covered second vertices contribute,
so use their square root weight in the same way. Sum and
square. By finite max-flow/min-cut there is a measure on
edges with the indicated vertex capacities and total mass
at least $\delta^2/8$ by using a source to first vertices and
second vertices to a sink with the given capacities, and
edge capacities larger than the total vertex weight.
This contradicts Separation §1 by §3.

We conclude that $F_1(z_1),F_2(z_2)$ have the independent
Gaussian terminal law for every fixed pair of inputs.
This argument concerns **one terminal evaluation per
arm**. It does not require independence of the full two
collections of random maps.

## 5. Returning to the actual grades and marks

Here are details of how this conclusion enters the previous
conditional proof. For fixed rational inputs at s, realize
the map compositions up to $t_*$ on finite trajectories
started with those prospective grades and their projected
integers at s. They converge jointly to the limiting
compositions by the order and carry comparisons in §2.
At a cut, bracket any incoming grade by separated rational
inputs, using the single-arm independence from the next
map to pass to its value at that grade. This gives the
squeeze **separately in each arm**, so it gives the joint
assertion as well. In a coupling with almost sure convergence
of all the finite rational map tests, both squeezes hold
almost surely. Iteration uses only finitely many cuts.
Equivalently use the outward finite-mesh brackets of
Curves §4, whose error estimate uses only marginal order,
mean preservation and independence of successive maps in
each arm. Thus the conditional terminal law of the two
prospective trajectories is the independent normal law
in the limit. Every further limit on the good cell sequences
has this same law, so this yields convergence in mean over
cells by the subsequence argument in §2.

For putting back the initial segment one may use the
brackets at $-\epsilon,+\epsilon$ in Curves §4. More
explicitly, compare the actual terminal grade of each
arm with the composition from zero at s. The expected
conditional bounded-Lipschitz error is bounded by their
unconditional expected truncated difference.
The probability that a true centered grade at s is outside
$[-\epsilon/2,\epsilon/2]$ vanishes as $s\downarrow0$
after N tends to infinity, by single-arm tightness.
The corresponding carry is polynomially bounded in L
with high probability. On the remaining event, propagate
both bracketing trajectories over a common fixed short
partition. Rounding the outputs outward on a mesh of size
$\Delta$ and then shifting one more mesh step outward
ensures the comparison at every cut with high probability.
In the marginal limit the mean bracket width is at most
$2\epsilon+4\Delta$ times the number of pieces as an upper
bound, by the one-arm Gaussian means. One may first restrict
the bracketing grades to a large fixed box, with exits
controlled by these normal increments. The number of pieces
stays bounded as $s\downarrow0$ at fixed $t_*$, using the
single-arm comparisons, whose duration cap can be fixed
when $t_*<t_0$. For example in the scalar frequency proof
of Curves §1 the auxiliary smoothing margin can decrease
with $s$ while the duration cap is fixed in terms of $\rho$.
Take $\Delta\downarrow0$ and then $s,\epsilon$ to zero in
the stated order of the tightness bound. Finally take
$t_*\uparrow t_0$ by marginal path tightness. This proves
(2) without an independence assertion on the starting
grades at s.

Now apply [Curves §5][curves] and
[Independence §§2–4][ind] with two arms. In that step
the only joint grade input required is (2). Indeed the
landing cells have length
$\lfloor N2^{-n}e^{-\sqrt L}\rfloor$ with
$n=\lfloor\kappa L/\log2\rfloor$, as allowed in (2).
For the grade at which the linear part first drops below
$2^n$, the normalized deviation from
$(L-n\log2)/(2\nu)$ differs from
$(\log2/\nu)Z_i(t_0)$ by $o_{\Pr}(1)$, using only single-arm
tightness. The uniform bin estimate for reading a mark
uses just $|y_i'|\asymp1$, $y_i\asymp N$ and the bounded
rounding here.
It costs $O(\zeta/\sqrt\kappa)+o(1)$
for normalized bin width $\zeta$, weighted by the bin's
Gaussian probability when summing by (2). Thus the two
grades can be replaced by independent discretized Gaussians
for this calculation. The final angular smoothing in
Curves §5 uses just the single-profile bound and bounded
phase densities, so is unchanged. This proves (1).

## 6. A subsequence even for Liouville slopes

If a positive irrational $\lambda$ fails (1) of Separation,
take positive rational approximations $a/b$ of heights
$H=\max(a,b)\to\infty$ in lowest terms with
$|\lambda-a/b|\le H^{-d}$, $d\to\infty$.
Take dyadic N with
$$
        L=\log N\ \sim\ (\log H)\min(\sqrt d,\sqrt{\log H}).
$$
Then $H=N^{o(1)}$, $\sqrt L=o(\log H)$, and replacing
$\lambda$ by $a/b$ is within the allowed integer rounding
error on the entire source. Use the rational-slope case
of Curves §§1–5 with second slope $a p_N/(b q_N)$.
If this ratio belongs to $2^{\mathbb Z}3^{\mathbb Z}$,
its height is still at least $H\exp(-O(\sqrt L))$ since
$\log(p_N+q_N)=O(\sqrt L)$. As the ratio is bounded
above and below, the absolute exponent of 3 is then
$\gg\log H$ with quotient by $\sqrt L$ tending
to infinity. Thus Curves §6 supplies the same independent
conditional grade law. This proves the subsequence claims.

For a fixed **rational** slope outside $2^{\mathbb Z}3^{\mathbb Z}$
the direct rational version of Curves already applies, for
example also after multiplying by a varying $2^u3^v\asymp1$
with $v=O(\sqrt L)$. Matched rational ratios generally retain
dependence.

[curves]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/CURVES.md
[exc]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/EXCEPTIONAL.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[coal]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[short]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[ind]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
