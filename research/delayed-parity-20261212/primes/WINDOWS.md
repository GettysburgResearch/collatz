# Independent windows of consecutive powers at the same index

**PROPOSED written extension.** Use [NEAR_POWERS](NEAR_POWERS.md)
and its inputs, and [COARSE](COARSE.md). Let $v$ run through
a fixed positive proportional interval $XI$. For nonnegative
weights w satisfying COARSE §§1–2 with columns
$v,v^2,\ldots,v^r$ and $\sum w\gg X$, sample v proportionally
to w. Here r is fixed and the three hypotheses in COARSE §1
are meant, including the translated polynomial bound. In
particular v may be uniform over integers or over primes.

For each $1\le d\le r$ choose a fixed finite list of distinct
integer shifts $h_{d,i}$. Then the array
$$
                 C((v+h_{d,i})^d)                                   \tag{1}
$$
tends jointly to the following system in total variation.

* At degree one there is a single sample of the ordinary
  component distribution repeated for all shifts.
* At each degree $d\ge2$ use the exchangeable law in
  NEAR_POWERS with $D=d,\ E=d-1$.
* These r systems are mutually independent.

One may use any fixed finite coloring as there. Omitting
some of the d lists is allowed. Equivalently for an event
of probability P in this limiting law we have
$$
          \sum_v w(v)(\mathbf1_{\rm event}-P)=o(X).                 \tag{2}
$$
The latter form needs no mass lower bound, by subsequences.
For each fixed degree above one **every** finite list of
component assignments has positive probability. Indeed the
independent Gaussian particles can all be far apart when
the coalescing stage begins, and all can avoid one another
up to its end. Each specified component has positive density.
A compatible degree-one assignment can therefore be included
at the same time.

It follows that almost every growing window of indices
contains any given finite word of **vectors** of labels
across the degrees $2,\dots,r$. Apply the absence and
exchangeability argument of NEAR_POWERS §1 to the
independent limiting sequences. Conditional on their
separate random directing distributions the vector sequence
is independent and identically distributed with full support.
This statement also holds when the first index v is prime.

## 1. The joint short-piece kernel

We give details of the added independence argument. At the
cell parameter $\kappa$ in COARSE put
$$
      T_d=(d-\kappa)/\nu,\qquad S_1=\kappa,\qquad
      S_d=(d-1+\kappa)/\nu\quad(d\ge2).
$$
Retain the intervals $[S_d,T_d-\xi]$ for every d, with
$\xi>0$ sufficiently small at fixed $\kappa$. This
leaves gaps of duration $O(\kappa+\xi)$, and we will
first send $\xi$ to zero. Degree d lands at $T_d$.
Only degrees $\ge d$ are active on the indicated dth
interval. For the grade maps on its short pieces, use
the grid columns $v^j,\ j\ge d$. Indeed $s\le T_d-\xi$
lies strictly in the available interval for each of
these grids. Terms of lower degree contribute
$O(X^{-\kappa+o(1)})$ after scaling to a prospective
start at positive s there, with $O(X^{-\nu\kappa+o(1)})$
sufficient on the first interval. Thus the ideal comparison
is obtained as in NEAR_POWERS §2.

* At degree d itself all prospective evaluations share one
  common map, using column $v^d$ alone. Its joint transition
  for any fixed finite list of grades is that of coalescing
  Brownian motion by COALESCENCE §1 as used there.
* For **all** higher degrees the rows of coefficients on
  the active columns are pairwise nonproportional. Different
  degrees have different largest nonzero index. At equal
  degree $e>d$ the leading coefficient is one and the next
  coefficient $e h_{e,i}$ distinguishes the shifts. A row
  has an odd entry even with column d removed.

For one deterministic prospective grade per higher arm,
the vector of its normalized increments has independent
normal limits **independent of the entire common d map**
on the piece. Here is the conditional argument for this
additional assertion. Under the ideal comparison, condition
on all fractional phases and on the binary input of column
d through the whole piece. The d map is then fixed. In the
remaining binary filtration each higher arm has a fresh
fair bit at each date, since its row has an odd entry on
a remaining column. The update of the unread row multiplies
it by an odd power-of-three factor, preserving this property.
Thus its centered increments are martingale differences
with variance $1/4$ even after that conditioning.

For two higher arms, the empirical mean of the products
of centered bits tends to zero in probability **before**
conditioning, by the nonproportional-row argument in
[PAIR_KERNEL §3](../slopes/PAIR_KERNEL.md). In detail a
nonzero two-column minor has bounded valuation at two
because the original integer rows are fixed and their
prospective multipliers are odd powers of three or one.
After boundedly many initial bits the two parity tapes
are independent under the joint ideal law conditional on
those low input bits and the phases. The difference between
the empirical mean and the mean conditional covariance in
the remaining filtration is a normalized sum of bounded
martingale differences, hence tends to zero as well.
So the mean conditional covariance vanishes in probability.
By subsequence extraction the bracket convergence holds in
conditional probability along a further subsequence for
almost every choice of the conditioning data. One can
couple the data arbitrarily along that subsequence and
take summable conditional error expectations for countably
many tolerances. The bounded martingale central limit
theorem then gives the indicated independent normals in
conditional law, in mean bounded-Lipschitz distance from
the fixed normal law. This proves independence from the
d map. No conditional joint independence of the original
higher tapes is required.

## 2. Composition and the missing intervals

All maps on separated pieces of small total duration are
independent in the limit, by [COARSE §4](COARSE.md).
Their complete vectors of evaluations are used, with
no assertion of independence between evaluations at
different grades of a single arm in a piece. The order
and carry comparisons hold by COARSE §2 on each fixed
polynomial. To use it for a single polynomial its phase
test follows by taking the linear combination of the
monomial columns. Its leading coefficient is one and
the lower coefficients are fixed, so one may decrease
the small-frequency exponent slightly. For the d map
the comparisons can simply use $v^d$, the actual
states of all its shifts having polynomial residuals
relative to this same projected input. Thus the map
extension by inward cuts, composition and low-degree
projection in COARSE §5 and NEAR_POWERS §2 applies to
each full vector of active maps.

In particular one can run the ideal process freezing on
the gaps. At each new piece the entering grades are
independent of its maps. Part 1 therefore shows that
the ideal d system at that time makes its coalescing
transition independently of the higher arms' independent
normal increments. This proves independence of the ideal
systems across all degrees, by iteration, with each using
the appropriate retained durations.

At each gap bracket every **continuing** arm with the
outward error of NEAR_POWERS §3. For small $\kappa$
the internal gaps for any such arm of degree e are
all within a fixed precritical horizon below $e/\nu$.
Tightness permits a common $\rho_\kappa\downarrow0$
in the iterated limits, since there are finitely many
arms. On $[S_d,T_d-\xi]$ the d brackets use the same
coalescing map, so by the reflection inequality there
they still differ at the end with probability at most
$O_r(\rho_\kappa)$ after removing the auxiliary mesh.
This holds also for $d=1$, which has just the initial
deleted time. There is a positive lower bound on every
such coalescing duration. The final piece from
$T_d-\xi$ to $T_d$ for the landing arms costs a
vanishing error by letting $\xi\downarrow0$ at fixed
$\kappa$, before refining the landing bins. Thus the
joint conditional bin estimate of NEAR_POWERS §3 holds
on every fixed grid for **all** the degree systems,
with error vanishing as $\kappa\downarrow0$ independently
of the grid. This uses only a finite union over the
brackets that do not coincide, never a sum of errors
over the number of bins.

Finally use the landing comparisons of NEAR_POWERS §4
at each degree, all at height $2^n$ for the same
$n=\lfloor\kappa\log_2 X\rfloor$. They use the same
H-cells and separate nominal inputs $v^d$. Each bin
failure is still a whole-cell event, and the conditional
bin law pays it times the corresponding marginal
probability. The ideal systems are independent and
their distinct position sublaws can be approximated
by the product Gaussian mixtures there. For degree one
the ideal system started at zero consists of one
particle. All its shifts have a common grade and
mark in the comparison. The one-dimensional profiles
each converge in mean to their ordinary mark means
under either of the cell laws, so their finite products
give exactly the stated independent labels on distinct
positions. Remove the correction and background as in
COARSE §5 to get (2).
