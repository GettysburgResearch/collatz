# Choosing a single edit by repeated trials

**Explore · PROPOSED, SOURCE-QUALIFIED.** This gives an explicit probability
for one selection rule. We extend the two-arm comparison in [PR 252,
Slabs §2][slabs] to a common initial grade of linear size and **small
relative displacement**. Inputs for this step are [PR 248, Reference
§§2–6][ref], [Pair (P)][pair], [Single §§2–4][single] and [PR 252,
Separated §§2–4][sep], [Rotation §§2–4][rot], with their dependencies.
The gap analysis below adapts [Collisions §3][coll] to many restarts.
This is a written argument, including the uniformity claims, for review.

## 1. Policy and result

Take $x$ uniform on $[2^n,2^{n+1})$, use $T(2r)=r$, $T(2r+1)=3r+2$,
and count time by divisions. Fix $h/n\to\beta$ with $0<\beta<1$.
Keep the ordinary arm $X_t=T^t x$, with grade the number of $3x+1$
multiplications, and a trial arm with its actual grade. Initially the
arms coincide. Through division $h$ do the following:

* If no trial is active at $t-1$, start a trial by replacing division
  at $2X_t$ by two multiplications and a division. The trial state at
  $t$ is $9X_t+2$, its grade two above the ordinary grade.
* If active, advance both arms ordinarily. Discard the trial at the
  first grade tie, whether or not the states agree. Set the trial arm
  back to the ordinary one then.

Retain only the active trial at $h$, if any, and follow it ordinarily.
Thus the selected path uses **at most one** violation. All trials can be
simulated and the choice made from the low $h$ bits. This is a prefix
selection rule with hindsight over that prefix.

For a fixed Boolean $f$ invariant above a fixed height and of ordinary
mean $p$, report $f$ on the two states at $h$. Put
$\alpha=1-\tfrac12\log_2 3$. Then for **either specified direction**
of change,
$$
 \boxed{\displaystyle
     \Pr\{\text{ordinary mark }0,\ \text{selected mark }1\}
          \longrightarrow p(1-p)\frac{2}{\pi}\arcsin\sqrt{\alpha\beta}.}
                                                                    \tag{1}
$$
For a fixed visit label this compares actual visits since all inputs
through division $h$ exceed any fixed cutoff for large $n$. The policy
can be applied independently of the desired mark. It is not claimed
optimal. In [Destinations](Destinations.md) it gives an alternative
lower bound in the positive linear window.

## 2. A reflected gap on the prefix

Let $D_t$ be the current trial grade minus the ordinary one, using
zero when inactive. Fresh low bits are fair on this prefix. At $D_t=0$
the next value is 2. Otherwise both arms have odd slope in the unread
quotient and their slope ratio is $3^{D_t}$. They have unequal parity
or equal parity according to a bit known already. At unequal parities
the next increment of $D$ is a fresh fair sign, and at equal parities
it is zero. Write
$$
            D_t=Z_t+2N_t ,
$$
where $Z$ sums only the fair signed increments and $N$ counts restarts.
It follows directly by induction that
$$
          0\le 2N_t+\min_{0\le j\le t} Z_j\le2 .                 \tag{2}
$$
A restart is only made at zero, and unit increments never overshoot a
first zero. In particular $\mathbb E N_h=O(\sqrt h)$ by the maximal
inequality.

We justify the clock
$$
           \#\{\text{signed increments through }t\}
                       =t/2+o_{\Pr}(h) \quad(0\le t\le h) .        \tag{3}
$$
The issue is that holding times can depend on the whole past.
Here are details of the change to the line-incidence proof in
[Collisions §3][coll].

From any prefix, given initial gap $g_0$, the maximum change of the
gap over the remaining steps has a tail
$C\exp(-c u^2/h)$ at distance $u$, by the martingale maximum bound
and reflection as in (2), now reflecting the path started at $g_0$.
The expected number of signed departures from a level $g>0$ is at
most $C\sqrt h$. Indeed the conditional change in $|D-g|$ on a signed
step has expectation one at $D=g$ and zero elsewhere. A restart costs
at most two in absolute value. Sum and use the maximum bound and
expected number of restarts also from this prefix. Conditioning at first
visit gives the stronger bound
$C\sqrt h\exp(-c(g-g_0)^2/h)$ for the expected number of such departures.
A visit may end at the deadline without a departure. Including it costs
at most the probability of a visit in the bound for the number of visits.
Each visit costs in conditional expectation at most $2+v_2(3^g-1)$
dates through its signed departure, by the equal-parity congruence
in [Window §5](Window.md). This estimate is applied at visit starts.

For $l\ge1$, the positive gaps with one specified slope $3^g\bmod 2^l$
form a progression of step comparable to $2^l$, by the order of 3.
On any interval of length $B$ up to gap $h+2$ the sum of the visit
costs along the progression is
$O((1+l)B2^{-l}+\log(2+h))$ for fixed $l$ and sufficiently large $h$,
with absolute constants. Count multiples of $2^i$ on it and use
$v_2(3^g-1)\le2+v_2(g)$. Summing the preceding Gaussian bounds
on bands of width $\sqrt h$ gives, conditionally after any prefix,
an expected occupancy of this slope bounded by
$$
              C\big((1+l)h2^{-l}+\sqrt h\log(2+h)\big).           \tag{4}
$$

At active dates before $t$ predict the next $b$ letters of each arm
by continuing it **ordinarily**, without any future reset. Use a
fixed $b$ and the joint law conditional on the revealed prefix.
Before the coordinatewise parity bijection this is a uniform line
modulo $2^b$ of the current slope. Average these line laws with weight
$1/h$ per active date to get $A$. For two lines of slopes $a,a'$
the inner product of the laws multiplied by $4^b$ is at most
$1+\sum_{l=1}^b2^l1_{\{a\equiv a'\bmod2^l\}}$ by counting
intersections. Use (4) after the earlier date and sum to obtain
$\limsup_h\mathbb E[4^b\|A\|_2^2]\ll (1+b)^2$. The same bound holds
in the limit after permuting to parity words and sampling the predicted
ordinary words on the actual digits. For each cell the centered error has
variance $O(b/h)$ since predictions are made on the prefix and centered
errors are orthogonal when the date gap is at least $b$.
One may extend the fair tape past $h$ for this comparison.

Uniform word pairs with mismatch frequency outside $1/2\pm\delta$
have fraction at most $2e^{-2\delta^2 b}$. Cauchy–Schwarz bounds
their limiting expected empirical mass by $O((1+b)e^{-\delta^2 b})$.
Replacing predicted ordinary letters by the actual comparisons only
costs $O(b(N_h+1)/h)$ for blocks intersecting a reset or endpoint.
The same error allows averaging the mismatch indicator over $b$
dates in each active run. First let $h$ tend to infinity, then
$b$ grow and $\delta$ decrease. This gives (3) for each fixed time
fraction, and a finite grid and monotonicity give uniformity.

On the moving clock the signs are independent fair signs, extended
if necessary. The functional central limit theorem, (3), and reflection
(2) now yield
$$
             D_h/\sqrt h\ \Longrightarrow\ |N(0,1/2)|.            \tag{5}
$$
Only the low prefix has been used.

## 3. Two labels on a shared large slope

We give the needed variant of [Slabs (2)][slabs]. Let $W$ be a
uniform integer in $[2^m,2^{m+1})$. Take integers
$$
    Y=3^aW+b,\qquad Z=3^{a+d}W+c,\qquad
    a/m\to A\ge0,\quad d/\sqrt m\to u\ge0,\quad a,d\ge0,
$$
with $0\le b\le C3^a,\ 0\le c\le C3^{a+d}$ and
$\log(2+|c-3^d b|)=o(m)$. Write $\gamma=\log_2 3$ and
$S=(1+\gamma A)/\alpha$. Then
$$
         \Pr\{f(Y)=0,f(Z)=1\}
              \ \longrightarrow\ p(1-p)\operatorname{erf}(u/\sqrt S).
                                                                    \tag{6}
$$
The reverse direction is identical. Applying the separated-arm
theorem directly would be invalid since the limiting initial slopes
on the log scale agree.

**Trajectory comparison.** For a sample of $2^{\omega m+o(m)}$
consecutive high words and fixed horizon $s<S$ with
$\omega+\gamma A-\alpha s>0$, the two centered paths
$$
   \big(Q_j(Y)-j/2,\ d+Q_j(Z)-j/2\big)/\sqrt m,\qquad j\le sm,
$$
have the coalescing Brownian limit started at $0,u$ with variance
rate $1/4$ in each coordinate. Use the same octave or a subinterval
of it. Here are the details needed for a linear common slope.

1. At positive cut times $t=j/m$, the common predictor at grade $g$
   is $3^g2^{-j}Y$, including **all of $b$**. For the second arm's
   adjusted grade $d+Q_j(Z)$ the extra term is
   $3^{Q_j(Z)}2^{-j}(c-3^d b)$. This tends to zero exponentially at
   each fixed positive cut outside arbitrarily small limiting error,
   by the sublinear log assumption and marginal tightness.
   Marginal tightness and polynomial residuals throughout the
   pre-arrival horizon are the one-arm assertion of [Separated
   §§2–3][sep] applied separately, including its local version
   under the displayed slack. Thus both trajectories can be read
   from **one** prospective grade family on each short piece,
   with polynomial errors.
2. The elementary record for starting date $j$, piece length $l$
   and least grade $g=j/2+O(\sqrt m)$ has frequency
   $3^{a+g}2^{-j-l}$ in $W$, with a fixed phase from $b$.
   The total grade spread is $O(\sqrt m)$ on compact scaled ranges.
   This is exactly the one-strip record of Separated §2,
   with the two arms as **evaluations**, not two independent records.
   The uniform records, near-order and removal of the total-length
   budget in [Reference §§3–5][ref] and Separated §3 therefore
   apply without requiring any lower bound on $d/m$.
   On each short piece the limiting map at two fixed input grades
   is the ordinary common-tape map. Indeed the upper integer is a
   power of three times the lower plus an offset bounded by that
   power, due to the common fractional coordinate. The marginal
   parity walks are fair. Their unequal-parity clock is half time up
   to the first tie by [Collisions (6)][coll]. The two fair-sign
   queues on matches and mismatches in [Rotation §2][rot] yield
   independent Brownian coordinates until meeting. At a tie the two
   states have displacement with log size $o(m)$ on the good
   residual event. Pair (P) gives merger within any further fixed
   positive time fraction with probability tending to one.
   This identifies the two-point law, including on the diagonal.
3. Compose the limiting maps on positive-time strips as in Separated
   §3. Independent successive maps give the same coalescing law at
   arbitrary initial grades independent of the next map, by rational
   brackets and continuity at each fixed input. The initial strip
   $[0,s_0]$ can be removed as there: each marginal has fresh digits
   through $s_0m$ for $s_0<\omega/2$ by oddness of both slopes.
   The inputs at that cut are within $O_{\Pr}(\sqrt{s_0})$ of
   $0,u$. Bracket separately at width $2s_0^{1/4}$ and propagate
   by the independent monotone maps, which preserve expected
   bracket width. Let $s_0\downarrow0$. This gives the asserted
   joint limit. Path tightness needs only the marginal bounds.

**Marks.** At $B=\lfloor\kappa m\rfloor$ for fixed small $\kappa>0$
use the predicted crossing of the log height below $B+1$ on each arm,
as in [Rotation §3][rot]. The common time center is
$t_*=(m+\gamma a-B)/\alpha$. In a neighborhood of this time the
contribution of $b$ to the prediction is $O(2^{B-m+O_{\Pr}(\sqrt m)})$
since $b/3^a$ is bounded. The same holds for $c$ on its own arm.
Their **crossing** phase therefore uses $W$, with grade
$k=a+Q_j(Y)$ or $a+d+Q_j(Z)$. Writing $v=\log_2(W/2^m)$, at either
crossing one can use the representative
$\lfloor2^{B+\{v+\gamma k\}}\rfloor$ up to the polynomial errors
of the cell comparison. The scaled grades
$(k-a-t_*/2)/\sqrt m$ have limiting joint law given by the two
Brownian positions at $(1+\gamma A-\kappa)/\alpha$, divided by
$\alpha$. This follows by substituting
$j=m+\gamma k-B+O(1)$ and using path tightness.

This joint limit also holds in mean conditional law over cells of
$2^{m-B-m^{2/3}}$ consecutive $W$, rounded to integers. Indeed freeze
the comparison at a fixed fraction just before the time center,
where each cell has strict slack, and use full-sample tightness to
remove freezing in mean as in Reference §6. Both arms have exponential
minimum size until the crossing by the lower linear prediction.
Apply the bin rounding of Rotation §3 to the two crossings at the
common phase. Its costs add over the two arms and are
$O(\xi/\sqrt\kappa)+o(1)$ for scaled bin width $\xi$ after
weighting by the bin probabilities, as in [Resistance §1](Resistance.md).
This replaces the marks by the rotated octave labels of the rounded
joint limiting grades. Equal limiting positions give identical marks.
Off the diagonal, the joint law has a density approaching its time-$S$
density in $L^1$ as $\kappa\downarrow0$ by reflection. Rectangular
approximation and [Single (3)][single] give independent mark
probabilities there, since each fixed interval in scaled grades uses
a number of rotations of order $\sqrt m$, much greater than $\sqrt B$
in the successive limits. The off-diagonal mass is
$\operatorname{erf}(u/\sqrt S)$ by reflection of a difference of
variance rate $1/2$. This proves (6).

## 4. Putting the clocks together

Condition on the first $h$ bits of $x$. Then $m=n-h$, the quotient
$W$ is uniform on its octave, $a=Q_h(x)$ and $d=D_h$. The two
outputs have the forms in §3. The offsets are nonnegative and
bounded by a constant times their respective powers of three:
in the affine representation the additive residual divided by the
power of three is at most the sum of $3^{-j}$ over multiplications,
and the input low part contributes less than one. For the relative
displacement, subtract $3^d$ times the base output. Its linear term
cancels, leaving the difference of the two residuals with that
factor on the base. With probability tending to one both residuals
are polynomial in $n$, by the first-moment and union argument of
[Timing §4][time] over every possible retained date. Thus
$\log(2+|c-3^d b|)=o_{\Pr}(m)$ by (5).

We have $a=h/2+O_{\Pr}(\sqrt n)$. Formula (6) applies uniformly
on compact ranges of the scaled gaps under the indicated asymptotic
restrictions, by taking subsequences. Its error-function argument is
$$
     \frac{\sqrt\alpha D_h}{\sqrt{m+\gamma a}}
      \ \Longrightarrow\
     \sqrt{\frac{\alpha\beta}{2(1-\alpha\beta)}}\,|N(0,1)|.
$$
For independent standard normals $U,V$, the mean of
$\operatorname{erf}(c|U|/\sqrt2)$ is
$\Pr(|V|\le c|U|)=2\arctan(c)/\pi$ by angular uniformity.
Substitute $c=\sqrt{\alpha\beta/(1-\alpha\beta)}$ to obtain (1).

## 5. A finite observation for ordinary Collatz

Take $f$ to mean eventual ordinary arrival at 1. The quantity on the
left of (1) has the same limit if measured with the following finite
proxy. Run both selected paths to division $t=\lfloor n/\alpha+n^{3/4}\rfloor$
and flag a path as failing if its total multiplication count exceeds
$t/2+n^{3/4}/20$. Measure a failure on the ordinary path and no failure
on the edited one.

Indeed, conditional on the first $h$ bits as in §4, the one-arm
clock estimate of [Separated §1][sep] gives entry to a fixed finite
set, outside arbitrarily small error, at division
$n/\alpha+O_{\Pr}(\sqrt n)$ and grade $n/(2\alpha)+O_{\Pr}(\sqrt n)$.
For each arm this follows by adding its incoming grade $a$ or $a+d$
to the subsequent prediction, and using
$h+(m+\gamma a)/\alpha=n/\alpha+O_{\Pr}(\sqrt n)$.
A successful state in that fixed set eventually alternates between
1 and 2, accumulating half the remaining time in grade up to bounded
error. A failing one stays at least 3. Over $j$ subsequent divisions
from such a state $z$ the endpoint is at most
$z(10/3)^{Q_j(z)}2^{-j}$, so
$Q_j(z)\ge(j-\log_2 z)/\log_2(10/3)$. The surplus rate is strictly
above $1/20$. This proves the proxy assertion as in [Order §4][order].

By the positive-basin input in [Renewal §7][renew], $p>0$ and a
counterexample would imply $p<1$. Thus even a zero lower limit of
the finite proxy fractions implies ordinary Collatz. Neither (1)
nor the ordinary pre-arrival path comparison shows this vanishing.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md
[rot]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/ROTATION.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
[slabs]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SLABS.md
[order]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/ORDER.md
[time]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Timing.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md

