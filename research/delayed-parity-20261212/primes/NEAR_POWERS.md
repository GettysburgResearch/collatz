# Consecutive squares have a half-common component law

**PROPOSED written theorem.** Use the positive shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. Let $C(x)$ be the component
of starts whose trajectories meet the one from x, allowing
different dates, and d the ordinary component distribution.
This uses [COARSE](COARSE.md) and [POLYNOMIALS](POLYNOMIALS.md)
with their inputs, and the common-tape and landing arguments
in [PR230, COALESCENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
(including [PR212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)).
A consequence is a criterion involving **almost every arbitrarily
slowly growing window of squares**.

## 1. The result

Take v uniform up to X in the integers or among primes.
For any components B,C,
$$
  \boxed{\displaystyle
   \Pr\{C(v^2)=B,\ C((v+1)^2)=C\}
     \longrightarrow
        \tfrac12 d(B)d(C)+\tfrac12\mathbf1_{B=C}d(B).}            \tag{1}
$$
The same formula holds for every pair of distinct fixed
shifts in place of 0 and 1. One can also use any finite
coloring invariant above a fixed bound, with a natural
density for each color. All the statements hold also for
v restricted to any fixed proportional interval in the
positive real axis.

Here is the joint law. Let $D>E\ge1$ be integers and
let $P_i(v)$ be a fixed finite list of integer polynomials
of degree D with common positive leading coefficient.
Assume $\deg(P_i-P_j)=E$ for every distinct pair.
Use only positive values, omitting any finite initial
exceptions. Set $\nu=\log 2-\tfrac12\log 3$.

1. Start one particle per i at zero and run independent
   Brownian motions of variance rate $1/4$ for time
   $E/\nu$.
2. From those positions run coalescing Brownian motions
   of variance rate $1/4$ for another $(D-E)/\nu$.
   Distinct particles run independently until meeting,
   then as one.
3. Give the distinct final positions independent component
   labels of law d, using the same label on each cluster.

Then the labels $C(P_i(v))$ tend jointly in total variation
to this law. The probability that a specified pair shares
a **particle** at the end is
$$
                  q_{D,E}=\frac2\pi\arccos\sqrt{E/D}.               \tag{2}
$$
In fact the difference is Brownian of variance rate
$1/2$ up to its first zero after $E/\nu$. The chance
of such a zero before $D/\nu$ is (2), by the Brownian
last-zero arcsine law, or reflection followed by
Gaussian integration. Independent final particles can
also receive the same component. In particular
$P_i(v)=(v+h_i)^D$ at distinct fixed integer shifts
has $E=D-1$, giving (1) when $D=2$.

### Every word in almost every growing window

For any $D\ge2$, any prescribed finite word of components
$B_1,\ldots,B_b$, and **any** integer function $R(X)\to\infty$,
$$
 \Pr\!\left\{\begin{array}{l}
   \text{there exists }0\le j\le R(X)-b\text{ with}\\
   C((v+j+i-1)^D)=B_i\quad(1\le i\le b)
 \end{array}\right\}\longrightarrow1.                             \tag{3}
$$
In particular the starting index v itself can be prime.
No primality is imposed on $v+j$.

If one integer fails to reach 1, every fixed growing
window length therefore gives failures at Dth powers
in almost every such window. So it suffices for Collatz
to show a **positive upper proportion**, along any
unbounded sequence, of starting indices with **all**
squares in a window of diverging length reaching 1.
One may impose any common finite deadline on those
visits, or choose deadlines depending on X, for this
sufficient direction. This note does not prove such a
positive proportion.

To prove (3) from the joint law, take all nonnegative
shifts. Their finite limits are consistent by the
original sampling and exchangeable by the particle
description, which does not depend on the distinct
shifts. The probability a component B is absent in
the first r labels tends to zero as $r\to\infty$.
Indeed its density is strictly positive by
[APPLICATIONS](../slopes/APPLICATIONS.md). For the first
r particles the number of final positions tends to
infinity in probability. To see this fix M. With
probability approaching one the r initial independent
Gaussian draws contain M points with any specified
large minimum spacing. One can select them in M fixed
disjoint intervals of positive Gaussian mass. In the
coalescing continuation the chance that any two
selected points meet is at most the sum of their
two-point reflection bounds, arbitrarily small when
the spacing is large. This uses consistency under
deleting other particles, or the construction giving
the selected particles priority. Now use independent
labels on those final positions.

By the exchangeable sequence theorem the limit sequence
is conditionally independent and identically distributed
given a random distribution on the components. Its mass
on B is positive almost surely by the absence estimate.
The same is true simultaneously for every component
since there are countably many. Hence every fixed word
appears with probability tending to one in the first r
positions, by testing disjoint blocks conditionally.
Pass to the original inputs for fixed r and then let r
grow, using $R(X)\ge r$ eventually. This proves (3).

## 2. Why two different time regimes occur

We prove the joint law on $v\in XI$, I a fixed compact
positive interval of positive length, using weights w
equal to 1 or $\log X$ on primes and zero off the
chosen sample. More precisely the integer version is
one on all of $XI$, and the prime version is $\log X$
on the primes therein. Write $L=\log X$,
$n_s=\lfloor sL\rfloor$. Use COARSE §§2–4 with the
grid columns $v^j$, $1\le j\le D$, and all signed
frequencies on them. Its hypotheses hold by
POLYNOMIALS §3. For the unconditional tightness, order
and residual comparisons of each $P_i$ use COARSE §2
on that one polynomial. Write
$$
                 P_i(v)=P_*(v)+R_i(v)
$$
where $P_*$ contains just the common terms of degrees
$>E$, and $R_i$ has degree at most E. The coefficients
at E of the $R_i$ are distinct. We can also apply the
one-arm comparisons to $P_*$ itself.

Fix a small $\kappa$ from the sequence of cell scales
in COARSE §3, with $0<\kappa<1/10$. Use its H-cells
and its two laws with densities $w^\circ$ and 1 on
complete cells. Under these laws the comparisons just
listed still hold by unconditional domination. Their
probabilities of any family of exceptional events are
bounded by a fixed constant times the sum of the raw
and uniform probabilities, independently of $\kappa$.
Use the landing time parameter
$$
                       t_\kappa=(D-\kappa)/\nu .
$$

Delete the initial interval of length $\kappa$ and
the finitely many intervals
$$
          ((j-2\kappa)/\nu,\ (j+\kappa)/\nu),\qquad 1\le j\le E .
                                                                    \tag{4}
$$
For the moment also stop a little before $t_\kappa$.
There are two kinds of retained pieces.

* On a piece before the last deletion, use every active
  column $v^j$ with $j>\nu s$ at its starting time s,
  up to the common top degree D. The active set is
  constant on the piece and includes E. At every date t
  on it, $j-\nu t\ge2\kappa$ for active columns (taking
  the stop slightly earlier as needed). All discarded
  positive degrees have $j-\nu s\le-\kappa$.
* After the last deletion use the single column $P_*$.
  On this part its top degree D is active. Every
  $R_i$ contributes $O(X^{-\kappa+o(1)})$ after
  multiplication by $3^g2^{-n_s}$ at prospective
  grades $g=n_s/2+O(\sqrt L)$.

For the joint grids on both kinds of pieces use
**one fixed polynomial per degree** as in COARSE §4.
For degree D choose $P_*$ throughout. For the other
columns it suffices to use $v^j$, $1\le j\le E$.
Thus the first description above may simply group
all the common higher terms as the single active
column $P_*$. There is no switch of basis in the
frequency argument. Deleted intervals (4) are important.
The conditional grid for a column of degree j is
available only strictly before $(j-\kappa)/\nu$.
Its value need not yet be negligible at that time.

At one early prospective date the row of $P_i$
on the active columns has first entry 1, that of
$P_*$, and distinct coefficients at E. Each pair
of rows is nonproportional. The discarded terms
are uniformly $O(X^{-\kappa+o(1)})$ at the projected
scale, with the same conclusion for constant terms
since $s\ge\kappa$. Thus the conditional ideal grids
in [COARSE (7)](COARSE.md) supply exactly the one-date
argument [CURVES §3](../slopes/CURVES.md) for those
rows. The phase-floor errors vanish by the uniform
continuous phase and a diverging margin in the
recorded fractional trits. Equivalently, at a common
least prospective grade multiply the integral rows
by $3^e$ for their nonnegative grade differences e.
For two different rows the minor on the first and E
columns has bounded valuation at two. Hence after
boundedly many bits each pair has independent fair
higher tapes under the comparison, and
[PAIR_KERNEL §3](../slopes/PAIR_KERNEL.md) gives
**independent normal increments** for one evaluation
per row in the vector limit.

At a late prospective date use **one common map**
of the entering grade on $P_*$, with the same
polynomial offset allowance as in COARSE (4).
The actual incoming states from all arms lie in
this family with high probability by the residual
bounds and the estimate on $R_i$. For any finite
list of deterministic grades in a short piece,
conditional on the ideal fractional trits the starts
are $3^e w_0+\lfloor3^e\theta\rfloor+c$ with common
uniform binary $w_0$ and offsets c of polynomial
size. Here $e=O(\sqrt L)$ and the fractional part
is taken at the common least grade. This is exactly
the common-tape input of COALESCENCE §1, also described
in [ROW §1](../neighbors/ROW.md). Its limiting transition
on the centered grades is **coalescing Brownian motion**
of variance rate $1/4$. In particular the limiting
map is nondecreasing and preserves each deterministic
input in mean.

On disjoint short intervals of sufficiently small total
duration, the limiting maps are independent across
intervals, including across the last deletion. Indeed
use the joint grid of COARSE §4 on the indicated
columns and pieces. The total duration is multiplied
by at most D, so the small-duration bound can be
reduced accordingly. Then the inward cuts, composition
and product-space projection in COARSE §5 apply, using
the vector of row maps on each early piece and the
one common map on each late piece. They give
independence across all the pieces of any fixed
sufficiently short partition. On each compact
retained portion the order and residual comparisons
needed for this are exactly those tested above.
As in COARSE, convergence of the conditional laws
of the finitely many evaluations is in mean over cells
by extraction on the countable collection of tests.
No independence across pieces inside the deleted
intervals has been used.

## 3. Restoring the missing times without a bin-width loss

Use the ideal law that **freezes** the grades during
the deleted pieces. It runs independent motions for
the total retained early duration $a_\kappa$, then
coalescing motions for the retained late duration
$b_\kappa$. These tend respectively to $E/\nu$ and
$(D-E)/\nu$, and $b_\kappa$ is bounded below by a
positive constant. Write $W_\kappa$ for the terminal
vector in this law.

We need a stronger comparison than weak convergence
with an error tending to zero as $\kappa$ shrinks.
The grade bins at landing can be arbitrarily narrow
for each fixed $\kappa$. On any fixed finite grid of
bins, the actual centered grades
$$
      (Q_{n_{t_\kappa}}(P_i(v))-n_{t_\kappa}/2)/\sqrt L
$$
have joint conditional bin probabilities within
$o_\kappa(1)$ in mean total variation of those of
$W_\kappa$, after taking upper limits in X. Here
$o_\kappa(1)\to0$ as $\kappa\downarrow0$ and the bound
is independent of the chosen finite grid. This means
the grid is held fixed while X grows, and the resulting
upper bound does not deteriorate as its width decreases.

Indeed by tightness on a fixed compact time range
through $(E+1/2)/\nu$, there is $\rho_\kappa\to0$
such that each actual centered displacement on the
deleted intervals has magnitude at most $\rho_\kappa$
except with probability $o_\kappa(1)$ in the same
order of limits. This uses the uniform domination in
§2. The possible displacement over the final short
interval reaching $t_\kappa$ can be sent to zero
separately, for each fixed $\kappa$, by tightness
through a slightly later date as in COARSE §5.

Start lower and upper comparison evaluations at
$-\rho_\kappa,+\rho_\kappa$ on all arms, and shift
them outward by $\rho_\kappa$ at each deleted gap.
Use the independent maps of §2 elsewhere, the same
ones for the ideal process from zero and for both
bounding processes. These evaluations require no
knowledge of the actual displacements on the gaps.
To use the convergence on fixed lists of evaluations,
round the bounding grades outward at each cut on a
mesh $\Delta$ and add one further step outward.
First use a large bounded window with exits discarded.
These are the rational brackets of CURVES §4, so
the simultaneous order estimates trap the actual
grades up to vanishing normalized errors. The failure
costs are averaged over cells. The bracket process
uses finite lists at each cut, and the normal
marginals of the limiting maps give continuity at
the mesh boundaries. Equivalently one can include
the ideal evaluations in the limiting maps using
continuity at independent inputs. Exits have vanishing
cost as the window grows. For a fixed partition
rounding adds at most $4\Delta$ per cut to the
expected width by monotonicity and mean preservation.
Take the mesh to zero for that partition.

At the start of the late stage the expected width
per arm is now $O_D(\rho_\kappa)$. Conditional on the
entering grades of the two brackets, their late
transition uses the **same coalescing** motion.
For entering difference u the chance that the two
are distinct at the end is
$$
                  1-\operatorname{erfc}(u/\sqrt{b_\kappa})
                               \ll_D u .
$$
This also follows by taking the limit of the mesh
bounds through the late-stage partition, since the
unrounded transition is continuous at independent
entering grades and the expected accumulated mesh
error tends to zero. Thus in the ideal coupling both
bounds coincide with the ideal grade except on
a set of probability $O_D(\rho_\kappa)$. The bin
comparison follows, since a common grade misses
all fixed bin boundaries almost surely. More explicitly
one can test whether every bounding pair belongs to
the same respective bin. Its failure in the limiting
coupling is bounded by the probability that any pair
is still distinct. The conditional laws of the
bounding bins converge in mean for each fixed finite
grid before this bound is applied. Stopping a little
before $t_\kappa$ first makes no difference, by the
terminal tightness just noted and the continuity of
the ideal motions. This establishes the required
bound without summing a separate error over bins.

## 4. From grades to colors

Use $n=\lfloor\kappa L/\log 2\rfloor$ and the landing
of COARSE §5. At the first linear crossing below
$2^n$ the odd counts are centered at
$q_*=(D L-n\log 2)/(2\nu)$. After division of the
centered counts by $\sqrt L$, the comparison law
of §3 is multiplied by $\log 2/\nu$, just as in
COARSE §5. This uses the same marginal tightness
and therefore has the same uniform limiting bin
comparison. The common nominal input $P_*(v)$
can be used at the crossing on every arm, since
after scaling the lower terms are
$O(X^{E-D+\kappa})=o(1)$. Include either adjacent
crossing date at a phase seam. The mixed families
of COARSE §5 or COALESCENCE §2 then cover every arm
in the whole cell for a given grade bin. In
particular every member of a common bin has a common
mark except on a bad cell of probability
$O(\eta/\sqrt\kappa)+o(1)$ for bin width $\eta$.
As in COARSE this is a cost **per bin multiplied by
its ideal probability**, with the conditional
total variation error of §3 paid once for the
whole grid. One can thus replace the actual marks
by the profiles at integer grades obtained by
rounding
$$
                 q_*+\sqrt L\,(\log 2/\nu) W_\kappa ,
$$
independently of the sampled cell. First take X large
with fixed bins, then send the bin width to zero
and the bounded window to infinity. The remaining
error vanishes as $\kappa\downarrow0$.

For details on the diagonals, in each fixed partition
of the labels into terminal clusters, the sublaw on
the distinct representative positions has a density.
For instance drive the particles by independent paths,
always retaining the least index on a collision.
The final representatives are a subset of the
independent endpoints with an additional event imposed.
These sublaws are continuous in total variation as
$(a_\kappa,b_\kappa)$ tends to $(E/\nu,(D-E)/\nu)$.
Rescale by $\sqrt{b_\kappa}$ so the coalescing stage
has duration one. The input Gaussian densities vary
in sum norm, and applying a fixed transition kernel
preserves that convergence. Undoing the dilation
preserves convergence too, by continuity of dilation
on integrable densities. Repeated coordinates in a
cluster are retained exactly under this comparison.

Now use the mark-reading argument of COALESCENCE §4.
In each sublaw approximate the limiting density of
distinct positions in sum norm by a finite mixture
of products of Gaussian densities with fixed positive
widths. This is possible by Gaussian smoothing and
finite approximation of its translations on compact
sets. In each product the distinct grades are sampled
independently after rounding, and each cluster uses
one grade. Each resulting one-dimensional mark profile
tends in mean to its ordinary probability in the
iterated limit, by the same spectral bound and H-cell
variation argument as COARSE §5. The ratio of every
fixed positive Gaussian width times $\sqrt L$ to
$\sqrt n$ tends to infinity with $\kappa\downarrow0$.
Changing a center by an integer is a rotation of the
phase, and bounded rounding shifts of the center cost
vanishing sum norm. Multiplying the bounded profiles
and taking the mixture gives the independent ordinary
colors on distinct clusters. The approximation error
can be arbitrarily small.

This proves the asserted marked law for the two cell
densities separately in the iterated limit. Subtract
the background and remove the cell correction by
[COARSE (6)](COARSE.md). Normalizing the original
weights gives the claim on proportional intervals,
hence also up to X by omitting and restoring a small
initial fraction. For component labels use finite
truncation as in POLYNOMIALS. The proof of (3) in
§1 now applies.
