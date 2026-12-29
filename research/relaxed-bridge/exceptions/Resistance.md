# Resistance up to any fixed fraction of nominal arrival

**Explore · PROPOSED, SOURCE-QUALIFIED.** This extends the middle
regime of [Destinations](Destinations.md) past the binary horizon.
The key extra point is simultaneous control over every possible
intervention time. We use the proposed long-trajectory comparison
from [PR 248, Reference §§2–6][ref] and its named inputs, including
[Flow][flow], as well as [Pair (2)][pair], [PR 252, Collisions §3][coll],
[Rotation §§3–4][rot] and [Single §3][single]. The transfer argument
and the uniformity over intervention times especially need review.

Let $T(2v)=v,T(2v+1)=3v+2$, $\gamma=\log_2 3$,
$\alpha=1-\gamma/2$ and $s_*=1/\alpha$. Use the intervention convention
of [Window (1)](Window.md), counting divisions. Use a fixed integer
$K\ge1$, a fixed $0<H<s_*$, and $x$ uniform in the octave at $2^n$.

**Claim.** Fix $H<S<s_*$. With probability bounded away from zero
**every** path using at most $K$ violations by division $\lfloor Hn\rfloor$
and none later has merged in state and grade with the ordinary path by
$\lfloor Sn\rfloor$, with no path having encountered any given fixed
floor by then. This remains true jointly with $f(x)=1$ for **each**
fixed positive-mean Boolean label $f$ invariant above a fixed cutoff.

For example if ordinary visits to a unit $y$ have density strictly below
one, choose $f$ to be their complement. On these resistant launches
the allowed budget cannot reach $y$. Together with [Arrival](Arrival.md)
this gives the following threshold for any fixed positive budget:
the fraction able to reach $y$ tends to one **if and only if**
$\liminf h_n/n\ge s_*$, where $h_n$ is the last division allowing
violations. Density strictly between zero and one is required here.
Under the cited inputs this applies to 5, and to 1 if there is any
ordinary counterexample.

## 1. The earlier comparison and two auxiliary uses

At a positive time $s$ write $u=\lfloor sn\rfloor$ and use centered
grade $z=(p-u/2)/\sqrt n$. An ordinary prospective trajectory from a
fixed real input $a$ starts at grade $g=\lfloor u/2+a\sqrt n\rfloor$
and state $\lfloor3^g2^{-u}x\rfloor$. Record its later centered grades.
At time zero use only the ordinary start at grade zero. The following
are the parts of [Reference][ref] used here.

1. Fix an upper time $S<s_*$. On any sufficiently short fixed
   positive-time interval of length $l$, the family of **all** starting
   grades $|p-u/2|\le C\sqrt n$ and states
   $\lfloor3^p2^{-u}x\rfloor+c$, $|c|\le n^B$, has its parity evolution
   on the interval read from one record as in Reference (6)–(7).
   Here $C,B$ are arbitrary fixed constants. With $p_0$ the least grade,
   write $3^{p_0}2^{-u}x=w+\theta$, $\theta\in[0,1)$. One uses the low
   bits of $w$ through the length of the interval in divisions and a
   fine grid for $\theta$ resolving every required floor. The record
   law is within $o(1)$ in total variation of uniform. On a uniform
   record the bits are fresh, and the residuals relative to the real
   prediction start bounded by $n^B+1$. At zero the ordinary integer
   already has a fresh prefix. No independence of the record and the
   actual incoming path is asserted. A consequence of Reference §3 is
   simultaneous **near-order**: within this whole family, any two
   ordinary paths initially separated by at least $a\sqrt n$ in grade,
   for fixed $a>0$, cannot reverse by more than $o_{\Pr}(\sqrt n)$ at
   any date of the interval.
2. On taking subsequential limits, the ordinary prospective maps on
   disjoint intervals are independent, nondecreasing, continuous at each
   deterministic input almost surely, and compose on deterministic
   inputs. A single centered path has Brownian increments of variance
   rate $1/4$. Maps at common observation times in a fixed list can
   be represented by subdividing at the list's endpoints and composing.
   This uses the rational brackets of Reference §§4–5. Inputs to a
   subsequent map that depend on earlier maps are independent of it.
   Events used below ultimately concern finitely many path evaluations,
   with boundaries of limiting probability zero. The comparison is
   subsequential throughout, so uniqueness of an entire limiting flow
   is unnecessary.

We need two extensions of the second use.

### A last short test

For fixed $S<s_*$ take a final interval $[s,t]\subset (0,S]$
of length less than a quarter of the small-total-length budget in
Reference §2. An arbitrary Boolean test $B_n$ on its **whole record**
in part 1 is asymptotically independent of any fixed finite collection
of earlier map evaluations through $s$. More precisely this holds in
each joint subsequential limit. The tests may vary with $n$.

To check this, keep the indicator as one extra coordinate in
Reference §4. For earlier subpieces of total duration less than half
the budget, strict separation gives the independence directly from
the record comparison, and inward approximation of the earlier pieces
alone removes touching endpoints. This uses the unconditional errors
for inward approximation against the bounded indicator, including at
the left boundary of the final interval. To remove the budget, subdivide
the earlier pieces into $M$ subpieces each and make the interaction
projection of Reference §4 on at most $M^{3/4}$ coordinates per piece.
No projection of the last test is taken. Each term in the product of
the projections involves total earlier duration $O(M^{-1/4})$, so
factors from the last test. The same holds for squared norms of the
earlier projected products. The telescoping error tends to zero by
the $L^2$ approximation there, since the indicator is bounded by one.
Composition gives the claimed independence. This proof needs positive
budget only for this fixed horizon $S$.

### An ordinary mark

For a fixed event $A_n$ on finitely many earlier ordinary prospective
path evaluations through $S<s_*$, with continuity boundaries as above,
$$
      \Pr(A_n,\ f(x)=1)=p\Pr(A_n)+o(1),\qquad p=\operatorname{mean}f .
                                                                    \tag{1}
$$
This assertion is for evaluations, **not** for arbitrary whole-record
tests. Here are the localization details giving (1).

* For small fixed $\kappa>0$ put $B=\lfloor\kappa n\rfloor$ and
  $s_\kappa=(1-\kappa)/\alpha>S$. The ordinary centered grade at
  $s_\kappa$ jointly with the specified earlier evaluations has the
  same limiting law in mean over cells of
  $\lfloor2^{n-B-n^{2/3}}\rfloor$ consecutive launches as on the
  whole octave. To see this, first freeze the ordinary grade at
  $s_\kappa-\eta>S$. The intervals forming the cells have exponent
  $1-\kappa$ and hence strict comparison slack $\alpha\eta$. Apply
  Reference §§2–5 on each such interval with the earlier evaluations
  included among its prospective coordinates. Subdivide the earlier
  trajectories as well, since the total-length budget can now be much
  smaller. Each deterministic prospective launch has initial residual
  at most one. Polynomial residual propagation and independent
  rational brackets at subdivisions give its evaluations just as for
  an incoming ordinary arm. Thus for every sequence of cells the
  conditional comparison to the **same** long tape holds by the joint
  array construction of Reference §4, also used on the full octave.
  Remove the freezing in mean by full-sample tightness as in Reference
  §6. This proves the mean conditional assertion for joint continuity
  tests. No rate in $\kappa$ is used.
* At the first predicted log crossing below $B+1$, put $k$ equal to
  the actual odd count. With $v=\log_2(x/2^n)$, the predictor at
  division $j$ is $n+v+\gamma Q_j-j$. By [Rotation §3][rot],
  $(k-(n-B)/(2\alpha))/\sqrt n$ equals the centered grade at
  $s_\kappa$ divided by $\alpha$, up to $o_{\Pr}(1)$.
  The mark there may be read at $f_B(R^k v)$, where
  $f_B(v)=f(\lfloor2^{B+v}\rfloor)$ and $Rv=\{v+\gamma\}$.
  Specifically use the cell and bin comparison in Rotation §3:
  within a compact range, a bin of scaled width $\xi$ has bad-cell
  fraction $O(\xi/\sqrt\kappa)+o(1)$ by [Single §3][single].
  The mean conditional convergence above weights the errors by
  the bin probabilities, including the event $A_n$. Thus for this
  expectation one may replace the count by the rounded limiting
  count independent of $v$, using its joint subprobability law with
  the event. First remove the rounding errors at fixed $\kappa$ by
  taking $\xi\downarrow0$. The bounded phase density $(\log 2)2^v$
  is harmless, and replacing discrete $x$ by its uniform real unit
  cell for each fixed rotation costs $O(2^{B-n})$.
* Along a common subsequence for a sequence $\kappa\downarrow0$,
  the limiting centered grade at $s_\kappa$ is its value at $S$
  plus an independent normal variable of variance $(s_\kappa-S)/4$.
  This follows from part 2 and includes independence of the increment
  from the earlier event. The scaled crossing sublaws consequently
  have densities converging in $L^1$ as $\kappa\downarrow0$, by
  convolution with these normal densities and fixed rescaling.
  Approximate the limiting density by a finite sum of interval
  functions. The corresponding rotations average $f_B$ over intervals
  of length comparable to $\sqrt n$. By [Single (3)][single] these
  averages converge in circle $L^2$ to $p$ in the successive limits
  $n\to\infty$ and $\kappa\downarrow0$, uniformly in interval origins
  since $\sqrt{n/B}\to\infty$ in this order. This proves (1).

## 2. Controlling movement between observation dates

Fix a grade bound $C$ and a fixed polynomial tolerance for incoming
residuals. On a sufficiently short interval of duration $d$ take the
entire prospective family of §1 and allow at most $K$ edits within it.
For any fixed $e>0$ the limiting upper probability that **any**
trajectory changes its centered grade by more than $e$ from its
entering value anywhere on that interval is at most
$$
          C_{K,C}(1+d^{-1/2})\exp(-c_K e/\sqrt d)                  \tag{2}
$$
for small $d$ depending on $e$. All residuals stay polynomial with
probability tending to one, with a possibly larger fixed exponent.
The constants in (2) do not depend on the polynomial tolerance.

Here is a verification. Use the uniform record of §1. The family
starts with polynomially many labels, and there are only polynomially
many schedules for fixed $K$. The residual recurrence in Window §2,
allowing absolute residuals for initial signed offsets, and a union
bound over deterministic schedules and dates give the polynomial
assertion. Rounding the fractional record affects no floor outside
the errors described in Reference §3. For a uniform bound over a
fractional cell, use both endpoints when their floors agree, or the
corresponding one-sided limits, and linearity of each residual there.

For movement, separate the incoming grades into cells of width
$W=\lceil\sqrt{dn}\rceil$, at most $O_C(1+d^{-1/2})$ cells.
Within each cell run $r=\lceil C'\log n\rceil$ divisions. The span
cannot increase by more than $r+2K$, and (5) of Window with
$\theta=0$ and least-cost weights gives expected unweighted $M$ at
most $O_K(W)$ on choosing $C'$ large enough for the initial polynomial.
This holds also for the signed residuals with $\sqrt{|B|}$. The
exponential estimate of Window §3 for the rest of the interval
therefore costs only a constant depending on $K$, after splitting
the possible grades into boundedly many nearby cells, averaging over
the first $r$ steps, and generously allowing $K$ new edits.
Movement in the first $r$ steps is $o(\sqrt n)$ in unscaled counts.
Markov's inequality and the union bound give (2).
At time zero the same estimate holds with the single actual launch.

## 3. Bounding all editable trajectories by finitely many barriers

We will use an arbitrarily fine **fixed** mesh, with fineness chosen
after the later positive probability is known. The grade bound in this
step must be independent of that fineness.

Partition $[0,H]$ into $J$ equal coarse intervals of length
$d=H/J$ within the single-interval budget of §1. Set
$C=10(J+K+1)$. Subdivide each into $m$ equal fine intervals.
For every coarse interval start ordinary prospective paths at every
half integer in $[-C,C]$ at its left endpoint, except that in the
first interval they start one fine step from zero. Take $m\ge2$.
Require each such barrier to stay within $1/4$ of its starting level
at all subsequent fine grid points in that coarse interval.
Call the event $A_n$. It is a finite set of ordinary evaluations.
For $J$ sufficiently large, **uniformly in fixed $m$**, its limiting
lower probability is at least $3/4$. Indeed each barrier's marginal
failure probability is at most $2\exp(-c/d)+o(1)$ by the uniform
record and maximal Hoeffding. Sum over $O(J C)$ barriers.

Apart from an error of limiting upper probability tending to zero as
$m\to\infty$ after $n\to\infty$, $A_n$ implies that every allowed path
stays inside the grade band $[-C,C]$ on the centered scale through $H$.
To check this, require centered movement at most $1/8$ on every fine
interval for every allowed path entering the band, with polynomial
residuals throughout. This costs $o_{m\to\infty}(1)$ by (2) and a union
bound. Propagate the polynomial tolerances from the initial state,
increasing the exponent at each of the finitely many cuts. Also
require simultaneous near-order on every fine-grid subinterval of one
coarse interval, between every eligible ordinary path and a barrier
at initial separation at least $1/8$. All these tests cost $o(1)$ for
fixed mesh by §1. Barrier residuals are polynomial by the same argument.

Along any one path mark the first fine step and each fine step
containing a violation. There are at most $K+1$ marked steps.
On a maximal string of unmarked steps in one coarse interval, bracket
the initial value by two half-integer levels at distances between
$1/2$ and $3/2$. The barriers there are still separated from the
initial value by at least $1/4$. Near-order bounds movement throughout
the string by at most two on the centered scale, up to vanishing
rounding errors. There are at most $J+K+1$ such strings. On a marked
step movement is at most $1/8$. These bounds, applied until any
putative first exit, leave room for all the chosen levels inside the
band and rule out exit. At fixed $m$ all the residuals used through
$H$ are bounded by a fixed polynomial. Since $H<s_*$, the linear
predictions are exponentially large and no path reaches a fixed floor.

## 4. Compressing the band, then merging exactly

Choose $H<H'<H''<S$ so each of $[H,H']$, $[H',H'']$ has length
less than one quarter of the small-total-length budget at $S$. Run
two ordinary prospective trajectories on $[H,H']$ from centered
grades $-C-1,C+1$. With positive probability their limiting grades
at $H'$ coincide. Indeed under the single uniform record their
initial slope difference in exponents is
$2(C+1)\sqrt n+O(1)$ with relative shift bounded by $3^{2(C+1)\sqrt n+O(1)}$.
Equation (5) of [Collisions][coll] gives a fixed positive lower
bound for exact merger, independent of the fractional coordinate.
In any weak limit this gives at least that mass on the closed diagonal.
The two individual limits are normal. Choose a fixed large $D$ so the
diagonal mass inside $(-D,D)$ is at least some $q>0$ uniformly in
subsequential limits.

Partition $[-D,D)$ into finitely many bins of length at most $\zeta$.
Let $B_{n,j}$ require both endpoints in bin $j$. These events have
continuity boundaries. By independence of the map on $[H,H']$ from
the earlier barrier maps, and (1), the limiting lower probability of
$$
                A_n,\qquad \bigcup_j B_{n,j},\qquad f(x)=1
$$
is at least $3pq/4$. Choose the fine mesh in §3 so its error costs
less than $pq/8$. On this event, up to that error and vanishing
exceptions, every allowed trajectory at $H'$ lies within the selected
bin enlarged by $\zeta$ on either side. This follows by near-order
against the two exterior trajectories on $[H,H']$, since all paths
are now ordinary. Polynomial residuals persist. The uniform record
and marginal maximal bounds on the two exterior trajectories give a
fixed compact centered range throughout this interval outside an
arbitrarily small extra error, so no intervening low value is needed.

For each enlarged bin run the entire prospective family at $H'$,
including all polynomial offsets just obtained, through $[H',H'']$.
The probability that it fails to merge completely in state and grade
is at most $C_*\zeta+o(1)$, with $C_*$ independent of the bin,
the mesh and the polynomial exponent. Indeed after a logarithmic
burn-in as in §2 the expected $M$ is $O(\zeta\sqrt n+\log n)$ and
the span is bounded by $3\zeta\sqrt n+O(\log n)$. Apply Window (4)
on the remaining fixed positive fraction of $n$ fresh digits in
the record. Equality of labels on this record transfers to the
actual inputs, since with equal final grades the unread quotient
cancels. The residuals are polynomial and centered movement tight
by §2, taking an arbitrarily large fixed movement threshold if needed.
Hence low values before merger can be discarded with arbitrarily small
limiting cost for each fixed finite grid.

It is important that a union bound over the bins alone would lose
the small factor $\zeta$. Instead each such failure is a Boolean
test on the **last** record, apart from vanishing grid errors.
By the last-short-test comparison of §1, it is asymptotically
independent of $A_n,B_{n,j}$. Drop the mark when bounding these
errors. Summing with the selection probabilities shows that the
total lost mass is at most $C_*\zeta+o(1)$. Choose $\zeta$ small
compared with $pq$, and take the compact-range errors sufficiently
small. This proves the claim. Once the common path has formed it
stays above the floor through $S$ outside vanishing error by the
ordinary estimate (5) of [Arrival](Arrival.md).

The budget $K$ was fixed in this argument. The proof does not assert
fresh unrestricted parity tapes after the binary horizon, nor a
universal intervention bound for individual integers.

[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
[rot]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/ROTATION.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md

