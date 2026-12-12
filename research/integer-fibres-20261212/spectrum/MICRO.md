# Counting the individual bit positions in the Walsh sample

**PROPOSED, source-qualified written theorem.** Retain the assumptions
and notation of [WALSH](WALSH.md), including $V>0$. In particular
the shortcut is $T(2u)=u,\ T(2u+1)=3u+2$, the input has n fair
bits below a leading one, and $f$ has modulus at most one and is
invariant above a fixed cutoff. The distribution on nonempty
index sets J is proportional to squared Walsh energy.

There is a joint limit for the support and the **number** of sampled
bits, with Hausdorff and weak measure topologies respectively:
$$
 \boxed{\quad
 \left(\{j/n:j\in J\},\ \frac1n\sum_{j\in J}\delta_{j/n}\right)
       \ \Longrightarrow\
       \left(\mathcal S,\ \tfrac12\,1_{\mathcal S}(a)\,da\right).
       \quad}                                                      \tag{1}
$$
As before, $\gamma=\log_2 3$, $\mu=1-\gamma/2$, B is standard Brownian
motion and
$$
   \mathcal S=\bigcup_{\{z\in[0,1]:B(1-z)=0\}}
                           [z,\min(1,z/\mu)] .
$$
In particular the mean degree divided by n has limit
$$
 \frac{1}{\pi}\int_0^1
    \arcsin\sqrt{\frac{(1-\mu)a}{1-\mu a}}\,da
                   =\frac{\sqrt{1-\mu}}{2(1+\sqrt{1-\mu})}.        \tag{2}
$$
This is a linear lower bound on the number of individual
bits needed in a low-degree approximation of nonconstant
ordinary orbit labels. With least-squares error measured on
the cube, the error of any approximation of degree $o(n)$
is at least $V-o(1)$, by (1) since $\mathcal S$ has positive
length almost surely. For a binary label the total of all n
bit-flip probabilities divided by n tends to **four times V
times (2)**.

There is a more precise assertion for any fixed number s of
distinct individual positions $k_i\in\{0,\ldots,n-1\}$. Outside
an exceptional set of $o(n^s)$ ordered tuples, their membership
indicators in J have joint law, up to $o(1)$ in total variation,
given by
$$
         1_{\{k_i/n\in\mathcal S\}}\xi_i,\qquad i=1,\ldots,s,       \tag{3}
$$
where the $\xi_i$ are independent fair bits independent of B.
In particular the half-density in (1) cannot be obtained just
by weak convergence of the supports in WALSH. An arbitrarily
thin subset could have the same limiting support. We do not
assert (3) for an adversarial choice of the positions.

## Proof strategy and source dependencies

For $x\in[2^n,2^{n+1})$ integral let $x'$ be obtained by flipping
the prescribed positions. Partition by the original bits in those
positions, so that on a part
$$
              x'=x+h,\qquad h=\sum_i \epsilon_i 2^{k_i},
                       \quad\epsilon_i\in\{-1,1\}.                 \tag{4}
$$
The Walsh covariance tests the **parity** of the intersection
of J with this list, without resampling a whole interval.

The main issue is to prove a joint grade limit for two such
translated inputs all the way up to contraction, even when this
goes beyond the available n independent bits. On a short interval,
use prospective starting states at deterministic grades, as in
[PR 230, FLOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md).
We use its §§1–4, including its hypotheses and the independence
argument for monotone maps. Within one family the short transitions
are coalescing as in
[PR 230, COALESCENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
§1. Across the two families there are intervals of independent
evolution. To prove independence we adapt the restart argument of
[PR 232, TOWERS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md).
The following uses its two local estimates, with the named inputs
there, and
[SPECTRUM §2](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/SPECTRUM.md).
We also use the same arithmetic geometry inputs as TOWERS, in
particular [QUADRATIC §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md)
and its cited Subspace Theorem. For the last step we use
COALESCENCE §§2,4 with the sources there for marking the terminal
clusters. These are written inputs. The changes for sparse signed
sums, different initial slopes, observation of the flipped bits
and the transition between the two regimes are given below.

It suffices to work on ordered position lists with all consecutive
gaps, the first position and the last position's
distance from the top bounded below by $\eta n$ for fixed $\eta>0$
(that is, $k_1\ge\eta n,\ k_s\le(1-\eta)n$ and
$k_{i+1}-k_i\ge\eta n$). The other tuples cost $O_s(\eta n^s)$.
In this range we will allow further exceptional sets of $o(n^s)$
tuples. After extraction take $k_i/n\to a_i$.
Scaled **raw** time will be the shortcut date divided by n.
The two families evolve independently precisely on the interiors
of the active ranges
$$
                     \bigcup_i [a_i,a_i/\mu] .                    \tag{5}
$$
In the complement they use a shared coalescing flow. Only
intervals away from the finitely many endpoints will be used
in the local arguments.

## 1. Small tiles for a sparse dyadic input

For a nonempty initial segment of (4), let H be the absolute
value of its sum and write $H=2^d X$ with integer d and $1\le X<2$.
Thus d differs by at most one from the last position in the
segment for large n. Under translation of all bit positions by
the same integer, X stays fixed. On the board of QUADRATIC for
X with $100n$ rows, the largest complete tile side is $o(n)$,
uniformly for these lists.

In fact write $X=\sum_{j=1}^l \sigma_j2^{e_j}$ with signed unit
coefficients and exponents $e_j=k_j-d$, with maximum 0 or 1.
For a tile use its center Z and parameters $h_*,a_*,b_*$ from
QUADRATIC (2)–(3). Its side is $s_*=h_*+a_*-b_*$, with
$b_*\ge h_*>0$. If $s_*\gg n$, then $a_*\ge s_*$ so $Z$ tends
to X in difference. In particular Z is nonzero. Use coordinates
$$
           A=3^{b_*} Z,\qquad B_j=3^{b_*}2^{e_j}.
$$
Multiply all by a common power of two to clear denominators.
Their height is at most $2^{O(n)}$. At two and three use
the coordinate forms, and at infinity take the $B_j$ and
$A-\sum_j\sigma_j B_j$. The product is unchanged by clearing
denominators, and is at most
$$
       3^{b_*-a_*} 2^{-c_*}3^{-h_*}\le 3^{-s_*}.
$$
Indeed each $B_j$ is an S-unit for $S=\{2,3\}$, A is
3-integral, and $c_*=1$ if $X=1$ and 2 otherwise. Passing to
primitive coordinates does not increase this product. By the
rational Subspace Theorem this would give a fixed rational
relation along a subsequence. The $B_j$ alone admit none by
their separated valuations. A relation involving A would give
$Z=\sum_j c_j2^{e_j}$ for fixed rational $c_j$. At infinity
the coefficient of the leading term must be its original one
since $Z-X\to0$ and the other powers tend to zero. All other
coefficients must vanish since $v_2(Z)=c_*+\gamma h_*>1$
but every lower exponent tends to $-\infty$, and they are
separated. This leaves $Z=2^{\max e_j}$, again impossible by
that valuation. This proves the small-tile assertion.

## 2. One active short interval

Fix a raw date $t=\lfloor un\rfloor$ and a length
$m=\lfloor vn\rfloor-t$ with $0<u<v\le1/\mu$. Work at fixed positive
distance from the switch points $a_i,a_i/\mu$, throughout
$[u,v]$. Suppose the interval is active. The terms with
$k_j>vn$ in (4) are irrelevant through this end date. In fact
they add multiples of $2^m$ to every prospective state at t.
For the lower terms choose the orientation giving positive
displacement H as above. There is a fixed $\delta>0$ with
$$
             t-d>\delta n,\qquad d-\mu(t+m)>\delta n .            \tag{6}
$$
The constants in the following argument can be chosen uniformly
for lists satisfying these margins.

The prospective states have grades $g=t/2+O(\sqrt n)$ and
are floors of $3^g 2^{-t}$ times the corresponding base point,
with polynomially bounded changes allowed. In the short-interval
record of FLOW and COALESCENCE one uses a common uniform binary
integer W and a common fractional part, to the necessary finite
precision. For the pair consider any initial grades $g_1,g_2$
in this range, $g_0=\min(g_1,g_2)$. With real $0\le\theta<1$
and errors bounded by a fixed polynomial, the model inputs are
$$
  3^{g_i-g_0}W+c_i,\qquad
  c_i=3^{g_i-g_0}\theta+
               1_{i=2}3^{g_i}2^{-t}H+O(n^C)\quad (i=1,2),         \tag{7}
$$
where the $c_i$ are integers. These formulas only concern the
first m binary places of the inputs. The unshifted base can
be either original arm. The conclusion below is uniform over
all these offsets and grades within any fixed such constants.

Let $G_i(r)$ be the initial grade plus the additional count on
the first r steps from (7). With W Haar, for all but $o(n^s)$
lists under consideration,
$$
                 \sum_{r<m}\Pr(G_1(r)=G_2(r))=o(n).              \tag{8}
$$
The exceptional lists can be chosen independently of the offsets
and grades in (7). We prove this in detail.

### The restart estimate

We use two conclusions of TOWERS §§1–2. Given a positive
integer displacement D, a scale T and a probability on integer
pairs $(l,q)$ with
$$
 \begin{split}
 l&\asymp T,\quad |q-l/2|\ll\sqrt T,\quad
           \operatorname{dist}(3^qD/2^l,2\mathbb Z)\ge1/4,\\
 \Pr(l\in I,\ q-l/2\in J)&\ll
        \min(1,|I|/T)^{3/4}\min(1,|J|/\sqrt T)
                  \qquad(|I|,|J|\ge1),
 \end{split}                                                       \tag{9}
$$
the expected absolute count difference on a fresh common Haar
input and its translate by D is at least $c\sqrt T$ after
$C_0 T$ steps. The constants depend only on those of (9).
The second conclusion concerns an admissible rectangular patch
of the board in coordinates $u'=p/\gamma,\ w=i-p/2$ for changed
bit p on row i. In a rectangle of width T and height $T/32$,
off a set of w of at most a prescribed fraction $\epsilon$ of
its height, there is a probability on changed bits within
bounded error of that w and the horizontal range, giving
horizontal mass $O_\epsilon((|I|/T)^{3/4})$ to intervals of
length at least one. We only need rectangles with fixed positive
margins of order n inside the board, at $T=\lfloor\tau n\rfloor$
for fixed small $\tau>0$. They are admissible by §1.

At a tie $G_1(r)=G_2(r)=G$ the two states have identical slopes on
the fresh binary tail, and the difference is the ordinary integer
$$
               D=3^G2^{-t-r}H+\text{error}.                      \tag{10}
$$
The initial common real offset cancels. For any fixed tolerance
$\epsilon>0$, outside probability at most $\epsilon$ at each r
one has $|G-(t+r)/2|\le C_\epsilon\sqrt n$ on ties, and the
error is at most $2^{O_\epsilon(\sqrt n)}$ in magnitude. Indeed
the marginal added grade has the binomial law. The starting
rounding errors scale by factors at most $2^{O_\epsilon(\sqrt n)}$,
and each affine intercept on the r steps has expectation $r/4$
by the fair single-arm tape. Increase the constants and use
Markov's inequality. These are prefix events. Equation (6)
implies D is positive there for large n.

For this r take a horizontal interval of width T starting near
$(t+r-d+2T)/\gamma$ and a vertical band of length $\sqrt T$
centered at
$$
                         w_0=G-(t+r-d)/2 .
$$
For changed bits $(p,i)$ there put
$$
                  l=p-(t+r-d),\qquad q=i-G .
$$
Thus $q-l/2=i-p/2-w_0$. For a horizontal displacement of the
initial point by at most $T/4$ we still have $T<l<5T$.
From a changed bit of $\lfloor X3^i\rfloor$ we obtain
$\operatorname{dist}(3^i X/2^p,2\mathbb Z)\ge1/2$.
By (10) the error on replacing this last number by $3^qD/2^l$
is $2^{-\mu l+O_\epsilon(\sqrt n)}$, negligible on the band.
When at least half the band is good for the rectangular
estimate, mix the horizontal probabilities with w uniform over
that good portion. This gives (9), including the second factor
there by the bounded error in w. All constants in (9) are
independent of $\tau$ and of the particular tied prefix.

### Counting missed restarts uniformly over the starting states

Choose the loss fraction in the rectangle conclusion to be
$\delta'>0$ (independent of the preceding tolerance $\epsilon$).
Take any fixed $r\ge\eta'n$ for $\eta'>0$, with
$r+C_0T\le m$. Fix all the consecutive gaps of the s positions,
their signs and which initial segment we are using. As the list
is shifted, d moves by the same integer and X is unchanged. One
can use $O(n/T)$ rectangles **in total**. Round the horizontal
start to the nearest multiple of $T/2$, and within each such
group use the vertical grid of mesh $T/32$ retaining all
rectangles intersecting the bands under consideration. Indeed
$w_0=d/2+O_\epsilon(\sqrt n)$, and in one group d ranges over
an interval of length $O(T)$. Each rectangle has the required
margins. Up to $O(T)+O_\epsilon(\sqrt n)$, its two board
coordinates are
$$
                 u'=(t+r-d)/\gamma,\qquad
                 w-\mu u'=(d-\mu(t+r))/\gamma .
$$
Use (6) and take $\tau$ small. The row index is well below
$100n$, since the raw horizon here is at most $1/\mu$.

The cost of bands crossing vertical grid cuts, summed over d,
is $o(n)$ since at most $O_\epsilon((1+n/T)\sqrt n)$ possible
d are affected. For bands within a rectangle the total bad
vertical length, with multiplicities over rectangles, is
$O(\delta' n)$. We need a uniform bound even if a different
choice of (7) is made at each d. At each point w of that bad
set at most $O_\epsilon(\sqrt n)$ different d can contribute.
For any of them, before conditioning on a tie, the probability
of the first arm placing its band over w is at most
$O_{\eta'}(\sqrt{T/n})$ by the maximum atom of
$g_1+\operatorname{Bin}(r,1/2)$. Integrate this bound over the
bad set and divide by $\sqrt T/2$. The resulting bound on the
sum over d of the probabilities of ties missing the half-good
test is
$$
                        O_{\eta',\epsilon}(\delta'n)+o(n).
$$
The constant is independent of $\tau$. This use of the binomial
law prevents a loss as $\tau$ decreases, without assuming a
common first grade for all the shifts.

The gap $G_2-G_1$ is a martingale, by predictability of mixed
steps and the fair next bit. On a tie with all the tests passed,
its absolute value has expected increase at least
$c_{\delta'}\sqrt T$ over the next $C_0T$ dates by (9)–(10).
On the other prefixes it has nonnegative conditional increase.
Summed over r the expected increase for one list and one
fixed starting pair is at most $O(C_0 T\sqrt n)$: use the
nonnegativity of the individual expected increments and
the marginal variances to bound the total increase through m by
$O(\sqrt n)$. The number of gap patterns is $O(n^{s-1})$.
Consequently even with a maximizing starting pair for each
list, the sum in (8) added over all lists and divided by
$n^{s+1}$ is bounded by
$$
 O(\eta'+\epsilon+C_0\tau)+O_{\eta',\epsilon}(\delta')
        + O_{\delta'}(C_0\sqrt\tau)+o(1).
$$
First take n to infinity, then send $\tau$ to zero, then
$\delta'$ to zero, then $\eta',\epsilon$ to zero. Markov's
inequality with a sufficiently slowly decreasing tolerance
gives (8).

### The joint short transition

Apply SPECTRUM §2 to the mixed-step clock on this tape.
The difference used in that proof is now $G_2-G_1$, with
initial value $g_2-g_1=O(\sqrt n)$. The conditional slopes
have exactly this ratio in powers of three at every date.
Thus the waiting estimate at any nonzero difference, and the
walk at mixed dates, are unchanged. The excursion-start count
costs $O(\sqrt n)$ by the absolute martingale estimate above.
In the occupation bound the translated walk starts within
$O(\sqrt n)$ of zero, and all nonzero gaps have modulus at
most $2m$ for large n. The modular rectangle and direction
estimates there allow arbitrary intercepts. Hence the
number of mixed steps is half the number of non-tie dates up
to $o_{\Pr}(n)$. This conclusion applies also to any fixed
positive fraction of the tape and then uniformly over the
ending date by monotonicity. By (8) the predictable cross
covariation of the centered grade processes, after scaling
each by $1/\sqrt n$, tends uniformly to zero: its unscaled
increment is $1/4$ at identical departures and $-1/4$ at
mixed ones.

For finitely many starting grades use the least grade as
baseline in the record. In a two-arm comparison one may always
pass to the lesser of its two grades as in (7), absorbing
the common odd factor and the integer part of the new common
offset into W. Even reversing the orientation merely translates
this Haar integer. Within each family, after incorporating
that family's common translation, the coalescing grade theorem
of PR 212 applies as in COALESCENCE §1. The separate slopes are
powers of three with exponents differing by $O(\sqrt n)$ and
the intercepts then have log size $o(n)$. Across families,
(8) applies simultaneously by a finite union.

For precision on independence, take any continuous subsequential
limit (tightness is marginal). The coordinate martingales,
their squares minus the deterministic variances, and the
cross-family products are martingales for the full joint
filtration in the limit, by the preceding covariations,
bounded increments after scaling and uniform fourth moment
bounds from the single tapes. Within each family the quadratic
covariations are already determined by its coalescing path law,
since they are path functionals. Thus up to the first new
in-family collision all distinct coordinates, one per
in-family cluster, are independent Brownian motions stopped at
that collision. This follows by extending with fresh independent
Brownian motions there and using the vector martingale
characterization. Repeat with one representative per remaining
cluster, using the same argument conditionally after the stop.
The two families therefore have the independent coalescing
transition on an active short interval.

On an inactive interval all lower displacements are exponentially
small after multiplication by $3^g2^{-t}$ and the higher ones are
invisible modulo $2^m$. Thus (7) with bounded extra error and
zero displacement describes **both** families together, and
PR 212 gives the single shared coalescing transition.

## 3. From the short tapes to the two physical paths

We spell out the transfer, in particular because individual
flips give no linearly long interval of fresh bits in (4).

Take x uniform in the octave, or in any subinterval of length
$2^{\rho n+o(n)}$ there, with $\rho>\max_i a_i$. Condition
on the prescribed s digits so (4) holds. On every fixed raw
horizon $u_*<\rho/\mu$ the centered count paths
$$
             (Q_{\lfloor un\rfloor}-\lfloor un\rfloor/2)/\sqrt n
$$
converge jointly to the two paths in (5), each of variance rate
$1/4$ and starting at zero. All needed intervals in §2 can
be taken with rational endpoints and rational lower margins.
One may first discard a single exceptional set of size $o(n^s)$
for that countable collection, all positive integer bounds in
(7), all initial segments and all signs, by a slow diagonal.
Limits are asserted along every remaining sequence having the
prescribed scaled-position limits.

Here are details adapting FLOW.

* Fix a sufficiently small upper bound on the **total** length
  of the first collection of short intervals. The bound can
  depend on the strict margins $\rho-\max a_i$ and
  $\rho-\mu u_*$. Use disjoint, strictly separated positive
  intervals, each strictly away from every switch point.
  In FLOW (3) use the least prospective grade at each start.
  Add s torus coordinates $x/2^{k_j+1}$ with their two-cell
  partitions. In the proof of FLOW (4) these are slopes
  $2^{-k_j-1}$ with test frequencies bounded by $2^{\xi n}$.
  Their absolute values are at least
  $2^{-n\max a_i-o(n)}$. The other slopes have absolute
  values at least
  $2^{-(\mu u_*+\lambda)n-o(n)}$ for short lengths bounded
  in total by $\lambda$. Thus in the nearest-integer-zero
  case there is still exponential slack, using a threshold
  $2^{(-\rho+c)n}$ for sufficiently small $c>0$ and taking
  $\lambda,\xi$ small enough that the product of frequency
  bounds is $\le 2^{cn/2}$. In the nonzero case the same
  product bound suffices. The extra valuation ranges are
  separated since the short intervals avoid the $a_i$ and
  the $a_i$ are distinct. Choose $\xi$ also sufficiently
  small for the fixed gaps. The Subspace Theorem and Fejér
  argument is otherwise unchanged. The extra cells therefore
  have asymptotic probability $2^{-s}$ for each specification
  and conditioning retains the product record law.
* In one record the second arm adds the **known** real
  translation $3^g2^{-t}h$ before each floor. The record
  fractional resolution $3^{-E}$ can be chosen with E larger
  than the spread of the finitely many prospective grades by
  $\lceil\sqrt n\rceil$. Under its uniform law, replacing the
  fractional part by the recorded lower endpoint then changes
  none of the desired floors except with probability
  $O(3^{-\sqrt n})$ per grade and arm. This follows by
  summing over the translated floor cuts. Thus the joint law
  of the two maps evaluated on any fixed finite list has
  precisely the limit of §2, and these pairs of maps are
  independent on the intervals under consideration.
* Use countably many rational evaluations and intervals in the
  interior of each regime. The simultaneous polynomial
  residual and asymptotic order comparisons in FLOW §3 apply
  to each family separately. Each marginal before imposing
  the bits can be taken on an ordinary interval, translated
  by h for the second family, with the same strict margins.
  Imposing the bits costs a bounded factor on any failure
  probability. FLOW §4 now gives monotone limiting maps in
  each coordinate. Its inward approximations give independence
  even at touching endpoints within a regime. The same
  rational bracket argument proves the subdivision identity
  separately for each coordinate in the two maps. In both
  steps one needs only the separate marginal order and mean
  identities plus the small-total-duration independence.
* Apply FLOW §1 with a **pair** of maps as each random element
  in its product decomposition. Resampling one piece has
  expected effect $O(m_0^{-1/2})$ on any fixed Lipschitz test
  of finitely many evaluations when there are $m_0$ pieces:
  after the resampling each coordinate uses only its own
  monotone maps with identity mean. Sum the marginal bounds.
  The projection and product-norm argument there thus gives
  independence on any fixed partition into sufficiently
  short intervals, including across distinct regimes, with
  no total-length condition.
* To bridge switches, delete small neighborhoods of total
  length at most b around the finitely many switch points,
  and a small initial interval, keeping rational endpoints.
  The actual paths are marginally tight with continuous
  limits before conditioning by COALESCENCE §1 (its JOINT
  input), so also tight after conditioning. At the finitely
  many resulting gaps the centered grades change by at most
  $\alpha$ except with probability tending to zero as first n
  increases and then b decreases, for any fixed $\alpha>0$.
  The actual states have polynomial offsets at all cuts with
  probability tending to one, by the marginal residual bounds
  on a fixed partition, including gap pieces. For each arm
  start deterministic upper and lower brackets at distance
  $2\alpha$ from zero after the initial gap. Propagate through
  all retained maps and at every gap expand each bracket
  outwards by $2\alpha$. As in COALESCENCE §1, on the stated
  good events the actual limiting grades are squeezed between
  these brackets. Formally use the joint subsequential coupling
  of the actual paths, good-event indicators and countably
  many prospective evaluations. At each retained cut compare
  with rational inputs strictly outside the brackets, pass to
  one-sided limits using the order comparison, and then use
  continuity of the next map at the bracket values, which
  depend only on earlier retained maps. Expected width at
  each cut is at most $4\alpha$ times the number of gaps by
  identity means and order. The reference path starting at
  zero with the gaps simply omitted is between the brackets.
  Its laws converge to the asserted transitions as $b\to0$,
  by continuity in initial data and duration for independent
  and coalescing Brownian kernels. The latter continuity
  follows also by coupling starting brackets and taking their
  expected widths. Send $\alpha$ to zero. Observation dates
  within gaps follow by tightness.

This proves the path assertion without regarding the two
physical inputs as independent at an active time. For uniformly
sampled x from the octave it gives the same convergence in
**mean conditional bounded-Lipschitz distance** given cells
of length $2^{\mu u_*n-o(n)}$ whenever
$\max a_i<\mu u_*<1$. In each cell first use the assertion
on the shorter horizon $u_*-b$, uniformly along arbitrary
sequences of cells. Extend paths constantly for b more time,
then use the unconditional modulus in probability to remove
this truncation on average. This is the argument at the end
of COALESCENCE §1. The last incomplete cell has negligible mass.

## 4. Landing and reading the parity of the spectral intersection

Use a small fixed $\kappa>0$ with $1-\kappa>\max a_i$.
Stop each path when its linear part first falls below $2^N$
for $N=\lfloor\kappa n\rfloor$. Put $u_*=(1-\kappa)/\mu$.
As in COALESCENCE §2, the crossing times divided by n
tend in probability to $u_*$, the actual states before
crossing stay above the cutoff, and, for crossing grades g,
$$
                \frac{g-(n-N)/(2\mu)}{\sqrt n}
                    =\frac{Z_i(u_*)}{\mu}+o_{\Pr}(1),              \tag{11}
$$
where $Z_i$ denotes the centered prelimit path. This uses §3
on a slightly longer horizon in the full octave. By §3 the
left hand vector converges also in mean conditional distance
on cells of length $2^{n-N-\sqrt n}$. For each arm write its
input as $2^{n+v_i}$. The actual landing state has polynomial
error relative to
$$
                     2^{N-1+\{n+v_i+\gamma g\}} .                \tag{12}
$$
Indeed a downward crossing requires an even step, so its raw
date is $\lfloor n+v_i+\gamma g-N\rfloor+1$.

Partition the scaled grades in a fixed large box into common
bins of width at most $\beta$. Use the cell and bin comparison
of COALESCENCE §2. The output mark throughout one bin is the
same, except on cells of probability $O(\beta/\sqrt\kappa)+o(1)$
for that bin. For our two arms **enlarge each cell** at both
ends by $|h|+1$, so the comparison covers both inputs.
This preserves the estimate since the enlargement is negligible
compared with the cell length. The candidate time range, the
$O(\beta\sqrt n+1)$ number of aligning steps and the $o(1)$
variation of the corresponding anchor are unchanged. As in
that proof one may take the anchor using every sampled member
of a bad cell, with bounded density relative to uniform. The
finite conditioning on bits costs at most a bounded factor.
The bad-cell estimate applies to a selected bin by replacing
its conditional probability by its marginal limiting mass
in mean absolute distance, then summing the fixed finite
partition. Both marginals are continuous at all bin endpoints.

Consequently in bounded tests one can use the limiting
positions in (11), independently of x, round them to grades,
and read both marks at (12) with one common $v=\log_2 x-n$.
The comparison errors vanish as n grows, then $\beta$ decreases
and the box increases. For the new marks one can integrate
over continuous uniform x on the octave: each cell has
asymptotically uniform relative weight even under the digit
conditioning since its length dominates $2^{k_s+1}$. The
cell comparison covers this change to any v in the cell
without further regularity of f. On the circle of v the
resulting density $(\log 2)2^v$ is bounded.

On the event of equal limiting positions there is just one
rounded grade. The mean product of the mark and its conjugate
then tends to q, uniformly in that grade. Indeed the ordinary
mean for $|f|^2$ gives by partial summation the mean on every
fixed angular interval with uniform errors in its endpoints.
The shifted density has bounded variation uniformly in the
grade. For distinct positions use COALESCENCE §4: their
subprobability density exists and converges in total variation
as $\kappa\downarrow0$ since the final time interval has shared
coalescing motion of strictly positive duration. Approximate
the limiting density by linear combinations of fixed boxes.
Within each box the two grade averages separate and tend in
$L^2(dv)$ to the individual means in the successive limits
by the angular spectral window bound used there. For complex f
one can apply the bound to the real and imaginary parts, or
use the spectral estimate directly. In particular the product
integrated against our bounded density tends to $|p|^2$.
There is no need to postulate a rate for the ordinary means.

We have obtained, on each piece of the bit conditioning and
hence also without that conditioning,
$$
        \mathbb E[f(x)\overline{f(x')}]\ \longrightarrow\
             |p|^2+V\,\Pr\{\text{equal terminal positions}\}.
$$
Under the time change $u\mapsto\mu u$ the limiting grade
difference is free Brownian motion of variance rate $1/(2\mu)$
on $\bigcup_i[\mu a_i,a_i]$, stopped at zero off that union.
WALSH §4 gives its terminal mass at zero as
$\Pr(\mathcal S\cap\{a_i\}=\varnothing)$.

On the other hand the centered, variance-normalized Walsh
identity for the flip is exactly
$$
 \mathbb E_J(-1)^{|J\cap\{k_i\}|}
   =\frac{\mathbb E[f(x)\overline{f(x')}]-|\mathbb E f(x)|^2}
           {\mathbb E |f(x)|^2-|\mathbb E f(x)|^2}.
$$
The limiting answer is the same as for the parity of the sum
of the variables in (3), by the fair independent signs.
Taking all sublists and using finite Walsh inversion proves (3)
on the retained sequences. A bad sublist of length l costs
$o(n^l)n^{s-l}$ lists, and the target probabilities are
continuous in the positions in the interior, since the
endpoints of the zero-test intervals have no zeros almost
surely. Thus the subsequence criterion followed by a slow
diagonal in $\eta\downarrow0$ gives the asserted exceptional
set and uniform vanishing error.

## 5. From individual positions to a random measure

For any s continuous test functions, expand the expected
product of their integrals against the empirical measure in
(1). Repeated indices and exceptional tuples have total weight
$o(1)$. By (3) the remaining sum tends to the product moment
of the displayed limiting measure, by bounded convergence
of the Riemann sums for almost every realization of
$\mathcal S$. The joint law of integrals on continuous tests
is determined by these moments since the masses are bounded
by one. This proves marginal convergence of the measures.

Take any joint subsequential limit, possible by compactness.
The support of the measure is contained in the limiting compact
set, by integrating distance to the set. But each has the law
of $\mathcal S$ by WALSH and by the measure limit: every
component of $\mathcal S$ has positive length almost surely,
including the one containing 1 by recurrence of Brownian
zeros arbitrarily close to the starting time. Inclusion with
equal laws implies equality almost surely, for instance by
testing distances at a countable dense set. This proves (1).

Finally the one-point avoidance probability follows by
shrinking the block in WALSH (2) to a point at a. Taking
the complementary probability and dividing by two yields the
integrand of (2). Substitute
$u^2=(1-\mu)a/(1-\mu a)$ and integrate by parts, using
$\int_0^{\pi/2} (1-\mu+\mu\sin^2 t)^{-1}dt
=\pi/(2\sqrt{1-\mu})$ by the tangent substitution.
The bit-flip identity for a binary label follows from the
squared difference or the parity formula with one position.
Parseval gives the least-squares statement.

The distribution is compatible with positive variance for
a label whose failures of invariance occur only at finitely
many small states. Whether a nonconstant global component
label actually occurs remains open.

[Walsh.lean](Walsh.lean) checks the finite flip covariance,
inversion formula and character average of fair bits on a
mask. As in WALSH the sums are unnormalized and one may use
a function and its conjugate. The path, arithmetic and limiting
steps above are written mathematics.
