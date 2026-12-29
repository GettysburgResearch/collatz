# Optimal use of one edit chosen from low bits

**Explore · PROPOSED, SOURCE-QUALIFIED.** The prefix envelope here is a
finite-tape theorem with scalar input [PR 248, Pair][pair]. The mark
consequence uses the additional transfer in [Arcsine §3](Arcsine.md).
We give the clock argument explicitly to identify the dependence
between the two directions. The mark statement concerns selection
before the high bits are read.

## 1. Result

As in [Window](Window.md), use shortcut time, the actual multiplication
count as grade, and at most one replacement $T\to E\circ T$ with
$E(w)=9w+2$. For a fair $h$-bit input let $Q$ be the ordinary grade at
division $h$. Across **all** choices of the replacement date in $[1,h]$,
including also no replacement, let $Q+M^+$ and $Q-M^-$ be the maximum
and minimum grades at $h$. For $r,s\ge0$,
$$
 \boxed{\displaystyle
    \Pr\{ M^+\le r\sqrt h,\ M^-\le s\sqrt h\}
         \longrightarrow \operatorname{erf}(r)+\operatorname{erf}(s)
                                  -\operatorname{erf}(r+s) .}       \tag{1}
$$
Here $\operatorname{erf}(r)=(2/\sqrt\pi)\int_0^r e^{-v^2}\,dv$.
Two repeated-trial rules attain these extrema up to $o_{\Pr}(\sqrt h)$.
In particular their larger absolute gap has limiting distribution
function $2\operatorname{erf}(r)-\operatorname{erf}(2r)$ on this scale.

Take $x$ uniform in $[2^n,2^{n+1})$, $h/n\to\beta\in(0,1)$.
Let $f$ have values in $\{0,1\}$, ordinary natural mean $p$, and be
$T$-invariant above a fixed cutoff. Read $f$ at division $h$. Optimize
over rules choosing a replacement date, or none, using **only the low
$h$ bits**. Such a rule may simulate all candidate paths on that prefix.
Put $\alpha=1-\tfrac12\log_2 3$ and $c=\sqrt{\alpha\beta/(1-\alpha\beta)}$.
For either specified direction of a change of $f$,
$$
 \boxed{\displaystyle
  \sup_{\rm rules}\Pr\{\text{ordinary }0,\ \text{selected }1\}
   \longrightarrow
  p(1-p)\,\frac{2}{\pi}\big(2\arctan c-\arctan(c/2)\big).}          \tag{2}
$$
The same rule asymptotically maximizes both directions. It simply
takes the larger absolute grade gap of the two trials at the deadline.
The supremum of the probability of **either** change has twice the
displayed limit. For a rule required to finish at a grade at least $Q$,
the optimal factor in (2) is instead $2\arctan(c)/\pi$, the arcsine
law in [Arcsine §1](Arcsine.md). The same holds under the opposite
inequality. This concerns discrimination between arms. The selected
arm alone has limiting mark probability $p$ for every such rule.

## 2. Two repeated-trial arms

Simulate the base and two trial arms together. Use the positive trial
from [Arcsine §1](Arcsine.md). Starting from the base, make a comparison
by spending one edit at the next division, giving gap two. Continue
ordinarily while the gap is positive. On a grade tie discard the edit
and start again.

For the negative trial we need an edit that **reduces** the grade.
Starting at a date $t$ of inactivity, try the next division $i=t+1$.
Test whether the ordinary state $X_i$ is $14\bmod 16$ by time $i+4$.
If the test fails try again from $i+4$. On success use the edit at $i$,
starting the active comparison at $i+4$. Indeed, for every $z$,
$$
      T^4(16z+14)=27z+26,\qquad T^4(E(16z+14))=9z+8 .
$$
These use ordinary grade three, and adjusted grade two, respectively.
The negative comparison starts one grade below the base. Continue
ordinarily until the first tie and then restart this procedure.
Each five-step test succeeds with conditional probability $1/16$
given the entire past before that test. At the deadline, an inactive
arm including an unfinished test stands for the ordinary base.

Let $D^+$ be the trial excess and $D^-$ the other trial deficit at
each date, both nonnegative, using zero for inactivity. Each retained
arm has at most one edit. Let $U,V_+,V_-$ be discrete centered sums
starting at zero with increments

* base departure parity minus $1/2$ for $U$,
* the corresponding trial parity minus $1/2$ for $V_\pm$ while its
  comparison is active, and the base increment otherwise.

Activity is decided **before** the increment. All three sums are
martingales on the input filtration, since any arm used has odd
slope in the unread quotient. The two gaps obey
$$
   D^\pm=Z^\pm+L^\pm,\qquad Z^+=V_+-U,\quad Z^-=U-V_- .
$$
Here $L^\pm$ adds $2$ or $1$ respectively at each successful start,
with no other increments. The summand $Z^\pm$ is unchanged on that
step. Since $L^\pm$ increases only from zero gap,
$$
               0\le L^\pm_t+\min_{j\le t} Z^\pm_j\le2 .           \tag{3}
$$
From any prefix with current gap $d$, the same bound holds on the
remaining segment with $d$ added to the new $Z$ and the minimum
truncated above at zero. In particular the maximum absolute gap
change on that segment has subgaussian tails at scale $\sqrt h$.
The expected remaining number of starts is $O(\sqrt h)$, uniformly
over prefixes, by the martingale maximal inequality. The expected
inactive duration is also $O(\sqrt h)$, by the bounded conditional
mean cost of each wait, including an unfinished one.

### The three clocks

For each pair the number of different parity increments by date $t$
is $t/2+o_{\Pr}(h)$ uniformly through $h$. For the trial against the
base this is [Arcsine §2](Arcsine.md), unchanged for the negative arm
because inactive waits cost $O(\sqrt h)$ in expectation and starts
now add one. For clarity we verify the only additional point for
the two trials against one another.

Use only dates where **both** trials are active. Then their grade
gap $G=D^++D^-$ is positive and changes by a predictable hold or
a fair sign. The expected number of signed departures from any given
level $g>0$ on such dates is $O(\sqrt h)$ conditionally after any
prefix. Sum the change of $|G-g|$. On the tested dates its conditional
expectation is the indicator of a signed departure from $g$. All
untested dates together cost $O(\sqrt h)$ in expected absolute change
by inactivity, and the endpoint difference costs $O(\sqrt h)$ by (3).
From a prefix with gap $g_0$ the conditional bound improves to
$C\sqrt h\exp(-c_0(g-g_0)^2/h)$ for an absolute $c_0>0$, by first
hitting $g$ and using the maximal bound. The number of active visits
to $g$, counting successive holds as part of one visit, satisfies
the same bound. Indeed a visit lacking a signed departure can be
charged to an interruption or deadline, using the same conditional
bounds after the first hit.

During a visit, the conditional mean duration is at most
$2+v_2(3^g-1)$ by the parity congruence, since interruption can only
shorten it. Thus the conditional expected occupancy of a specified
slope modulo $2^\ell$ is
$O((1+\ell)h2^{-\ell}+\sqrt h\log(2+h))$ by summing over the
progression of gaps as in Arcsine (4). The line-incidence argument
there applies to the tests of both trials being active, predicting
both as ordinary for the next $b$ steps. At every reset or active
endpoint only $O(b)$ predictions are lost. Their expected total
fraction is $O(b/\sqrt h)$ at fixed $b$. This proves the clock
assertion, including full time since the omitted fraction vanishes.

Consequently the predictable covariance matrix of $(U,V_+,V_-)$
through $\lfloor th\rfloor$, divided by $h$, tends to $tI/4$ in
probability, uniformly on $[0,1]$. Each diagonal increment is $1/4$
and the off-diagonal increments are $1/4$ on matches and $-1/4$
on mismatches, known before the fresh bit. The bounded-increment
martingale functional central limit theorem gives independent Brownian
limits $(B,B_+,B_-)$ of variance rate $1/4$ on the $\sqrt h$ scale.
By (3) and reversal of Brownian increments, the joint law of the
two scaled final gaps tends to
$$
  \left(\sup_{0\le t\le1}(B_+(t)-B(t)),\
        \sup_{0\le t\le1}(B(t)-B_-(t))\right).                     \tag{4}
$$
For thresholds $r,s>0$ the joint distribution function is the
probability that three Brownian paths started at $-r,0,s$ stay in
order until time one. To compute it, let $S_{ij}$ be the sign of
the endpoint of path $j$ minus that of $i$. The expectation of
$S_{12}S_{13}S_{23}$ equals the probability of no collision, by
exchanging the future of a touching pair at the first collision.
But $S_{12}S_{13}S_{23}=S_{12}+S_{23}-S_{13}$ by the six possible
orders. Taking expectations gives exactly the right hand side of
(1), also at zero by continuity.

## 3. No other trial materially enlarges either extreme

We prove the matching upper bound separately in each direction.
The issue is to control **all** dates of birth with one common
event. Having a typical law for each fixed pair would not suffice.

We use simultaneous approximate order from [Reference §3][ref]
on an ordinary interval of length proportional to $h$, with fresh
digits. At its left endpoint $u$ consider prefixes $x$ with a given
low $u$-bit residue, and states
$$
             \lfloor 3^p2^{-u}x\rfloor+e,\quad
     p\ge0,\quad |p-u/2|\le K\sqrt h,\quad |e|\le h^A .            \tag{5}
$$
Here $K,A$ are fixed. With probability tending to one, every
ordered pair initially separated by at least $\epsilon\sqrt h$
in grade has reversed gap at most $o(\sqrt h)$ throughout the
interval. This is uniform in the entering residue. Indeed the
unread quotient is fair, so (5) is exactly the common-tape family
in that proof, with the fractional coordinate fixed. To recall
the estimates: square-root residual contraction reduces expected
weight to $O_K(\sqrt h)$ after $O_A(\log h)$ ordinary divisions,
since at each grade bounded residuals account for boundedly many
labels. Neighbor summation with [Pair (2)][pair] leaves
$O_K(\log h)$ expected distinct labels at
$\lfloor h/(\log h)^2\rfloor$. By the binomial bound and a polynomial
union, every initial centered change by then is $o_{\Pr}(\sqrt h)$
simultaneously. With probability tending to one there are at most
$\log^2 h$ labels left, and all residuals are polynomial by their
square-root moments. At a first tie between two survivors apply
[Pair (P)][pair] at the observed polynomial displacement. The chance
to remain separate $h^{1/3}$ later is $O(\sqrt{\log h}\,h^{-1/6})$,
summable over the $\log^4 h$ pairs in the sense of a vanishing union
bound. Within that delay a reversal is $o(\sqrt h)$.

Fix an integer $J$ and divide the prefix into $J$ equal intervals,
rounding endpoints. Put $\delta=J^{-1/4}$, $\mu=J^{-2}$ and take
$J$ large. For the desired direction construct a comparison path
as follows. At the first **right** endpoint give it a gap of
$\lceil\delta\sqrt h\rceil$ above the base, or below for the other
direction. Let it evolve ordinarily on each subsequent interval.
At each next right endpoint, including the last, reset the gap
measured in the chosen direction to
$$
          \max\{\lceil\delta\sqrt h\rceil,\
                        \text{incoming gap}+\lceil\mu\sqrt h\rceil\}.
                                                                    \tag{6}
$$
At every reset use (5) with the new grade and $e=0$. This is only a
comparison path. For the lower comparison abandon the construction
on a negative proposed grade and charge this as an error.

On ordinary pieces let $Z$ sum the signed changes of gap, excluding
resets. Use $Z=0$ on the first piece, then constant if abandoned.
It is a bounded-increment martingale. After dividing by $\sqrt h$,
the reset contribution is nonnegative and nondecreasing, and at
grid endpoints after the first it lies between
$$
   \max_{j\le i}\{-Z_{u_j}/\sqrt h\}
   \quad\text{and}\quad
   \max_{j\le i}\{-Z_{u_j}/\sqrt h\}+\delta+J\mu+O(J/\sqrt h),
                                                                    \tag{7}
$$
where $u_j$ run over the right endpoints through the current one.
This follows immediately by induction in (6), also at a proposed
last reset. Thus all gaps are $O_{\Pr}(\sqrt h)$ for fixed $J$ and
abandonment has probability $o(1)$ since the base grade at each
reset is $u_j/2+O_{\Pr}(\sqrt h)$.

The final comparison dominates the actual maximum gap in this
direction except on an event of limiting upper probability
$O(J\exp(-c_1\delta\sqrt J))$. To see this, at each right endpoint
all edits **born in that interval** have gaps in absolute value at
most $\delta\sqrt h/2$, outside this error. Apply [Window (6)](Window.md)
starting with just the base label and budget one, also including the
unedited path, to bound the displacement of both from a common center.
Its initial square-root residual has bounded expectation by ordinary
contraction. The first reset therefore dominates every earlier edit
by at least $\mu\sqrt h/2$. If this separation holds at a reset,
approximate order on the next ordinary piece gives domination of
all previous edits up to $o_{\Pr}(\sqrt h)$ before the next reset.
The inflation in (6) restores the required separation. Here all
entering grades are tight on the centered $\sqrt h$ scale by
Window (6) on the full prefix and (7), so one may let $K$ in (5)
increase after taking the limit. The actual residuals are polynomial
simultaneously by the first-moment union bound of [Arcsine §4](Arcsine.md).
This proves the induction at fixed $J$.

Finally on each ordinary piece the probability of a gap tie before
the next reset is at most $C\exp(-c_2\delta^2 J)$ by the martingale
maximum inequality. Up to first tie the signed-step clock is half
the elapsed time plus $o_{\Pr}(h)$ by [PR 252, Collisions (6)][coll].
This assertion is uniform for bounded scaled starting gaps and
arbitrary entering integer displacements. The clock proof there
uses only the slope in the holding congruence and line intersection
bound. At fixed $J$ the starting gaps are tight on the required
scale and the future tape is fair. Thus, outside limiting upper
probability $CJ\exp(-c_2\delta^2 J)$, the clock through the whole
path differs by $o_{\Pr}(h)$ from half the elapsed time after the
first piece. Equivalently for each fixed tolerance on that scale
the probability of exceeding it has at most this limiting upper
bound. The signed increments in order are fresh fair signs, which
can be extended by independent signs. The functional central limit
theorem and its modulus of continuity therefore identify the
scaled $Z$ at the grid with Brownian motion of variance rate $1/2$
starting after the first piece, up to the indicated error. No
conditioning on the no-tie event is needed. In (7) send $h$ to
infinity first and then $J$ to infinity. The grid becomes dense,
the errors vanish and the final gap has the reflected Brownian
law with distribution function $\operatorname{erf}$ on $[0,\infty)$.

This gives a matching one-dimensional upper bound on each $M^\pm$.
The corresponding trial $D^\pm_h$ is always at most $M^\pm$ and
has just this same marginal limit by (4). Hence
$(M^\pm-D^\pm_h)/\sqrt h\to0$ in probability, since every joint
subsequential limit is ordered with identical marginal laws.
This proves (1).

## 4. Why absolute grade is the correct score

Conditional on the low $h$ bits, formula (6) in [Arcsine §3](Arcsine.md)
applies with the smaller grade as common initial exponent and the
absolute difference $d$ as gap. This is **uniform** over all
candidates outside vanishing errors in mean. Indeed all differences
are simultaneously tight at scale $\sqrt n$ by (1), their residuals
are simultaneously polynomial with high probability, and the lower
exponent equals $h/2+O_{\Pr}(\sqrt n)$. Thus all relative
displacements have logarithm $o_{\Pr}(n-h)$ after adding 2 to
their absolute value. On compact scaled ranges uniformity follows
by subsequences. For either direction the conditional probability
is consequently
$$
             p(1-p)\operatorname{erf}(c\,d/\sqrt h)+o_{L^1}(1),
$$
with the error still vanishing after any prefix-based selection.
The one-arm limit $p$ follows likewise from [Separated §1][sep].
The main term increases with $d$. Taking the larger trial gap
achieves the limiting optimum by §3. For a variable $R$ with
distribution function $\operatorname{erf}$ on the positive half-line,
$\mathbb E\operatorname{erf}(cR)=2\arctan(c)/\pi$ by rotational
symmetry of two independent normals. For the larger gap the
distribution function is twice that of $R$ minus that of $R/2$.
Linearity gives (2).

This proof makes no optimality claim for an observer of the full
input. The conversion to marks requires a positive fraction of
unread digits. The prefix law (1) needs no such restriction.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md

