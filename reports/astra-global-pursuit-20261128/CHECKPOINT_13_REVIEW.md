# Checkpoint 13: ordinary path limits and nearly linear gain fibres

**28 November 2026. Research continues through 21:31:15 UTC. No complete
proof is claimed.** The coordinator read and independently reconstructed
the eight written notes below, including their stated prior inputs.
The new finite replay concerns the tilted ladder algebra only.

## Escape requires almost linear fibres at a common actual clock

Author `f0f0cce7`, `wild/NEAR_LINEAR_UPPER_EXIT_FIBRES.md`, supplies the
most direct new escape consumer. At the first forward homogeneous-gain
crossing of a fixed `H>1`, let `M_H(y)` be the largest number of sources
arriving at y with the same raw date and odd count. If escape exists,
then every sufficiently large source octave `[X,2X]` produces a target
`HX <= y <= C H X` with

    M_H(y) >= c X/sqrt(log X).

Moreover the entire excess harmonic gain mass `(1-p_H)b` remains
after removing every target with `M_H(y)<=D(y)`, for any growing cap
`D(y)=o(y/sqrt(log y))`. This is a necessary consequence of escape,
not an established contradiction: the needed uniform upper bound is
still open.

The coordinator checked the full fixed-root clock-tail argument.
For a fixed nonperiodic root r, PR195's exact row law is a convolution
of the geometric sum kernel with an absolutely summable signed
forcing. Its weighted rows in an octave lie in a fixed-width strip
`s-n log_2 3=log_2(X/r)+O(1)`. For any fixed forcing site, binomial
estimates put all but an arbitrarily small strip mass in
`n=log_2(X/r)/(2-log_2 3)+O(sqrt(log X))`.

Passing from one forcing to the entire signed series needs a bound
uniform in the forcing's location. The positive-drift walk with
increments `e-log_2 3` has uniformly bounded expected occupation of
any strip of this fixed width: at a visit, a sufficiently large next
gap has fixed positive probability of jumping above the strip by a
fixed distance and never returning. This geometric escape bound
permits finite approximation of the forcing series before taking
the octave and central-window limits. A pointwise local limit alone
would not justify the summation. Multiplication by the corrected
height, comparable to the source height, yields an actual ordinary
count rather than only a conditional probability statement.

The earlier first-upward law allows the initial valuation, a finite
set of low global minima, and the initial raw cutoff to be fixed
before X tends to infinity. All but an arbitrarily small part of
the late escaping mass then visits one of those fixed roots. There
are only `O(sqrt(log X))` retained exact first-hit rows. For every
row the gain at its root, its elapsed raw date and odd grade are
identical. The subsequent crossing along that one root's actual
future is therefore identical for every retained member. Pigeonhole
gives the displayed lower bound.

For the full tail identity, low-multiplicity rows contain `o(X)`
sources in each octave. Their harmonic weights are at most `1/v`.
The source and target heights differ by a bounded factor for fixed
H. Conversely the set with `M_H>D` has vanishing target density,
using `sum_(y<=Y) N_H(y)<=Y/H`; bounded-date gains contribute zero
logarithmic mean there. The earlier law makes the remaining late
periodic and pre-minimum terms arbitrarily small. This checks both
directions of the exact excess identity.

Large fixed-root rows also occur on a tree entering one. The new
consumer additionally uses the continuing low-root-to-high future
of an escaping component. Neither that future nor its common clock
is replaced by a random fresh target.

## A functional clock law on the actual inverse tree

Author `b34f2196`, `dynamics/INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md`,
proves a Brownian functional limit at every fixed positive odd unit,
under the canonical inverse law and, at a nonperiodic root, the
natural precursor law. With outward gaps e and their total S, the
normalization is `(S_[Nt]-2[Nt])/sqrt(2N)`. The limit has independent
Brownian increments; it is stronger than the prior scalar total-law
limit.

The coordinator reconstructed the marked one-step recursion. Weight
each actual depth-n inverse word by its gain and a characteristic
phase with finitely many macroscopic coefficient cuts. Apart from
the starting trit discrepancy, adding the next gap multiplies the
marked row by the geometric characteristic function. At a fixed
nonperiodic root each source has one depth. Physical-source mixing
may therefore retain its true future depth and older cut clocks in
one summed variation norm, rather than pay once for every depth.

On physical octave `2^J`, use `t=min(cJ,N^eta)` recent gaps for
`J<=C_0N`, with `0<eta<1/4`; on larger octaves use `t=cJ` after
discarding shallow rows by a geometric exponential moment. Away
from a cut, the entire phase is determined by the intermediate
ordinary endpoint and the recent total. Within `N^eta` after a cut,
moving that coefficient across the recent block costs
`O(t/sqrt N)` on the retained total `s<=4t`. There are only
`O(N^eta)` such depths, each of bounded unsigned gain, so the total
near-cut error is `O(N^(2eta-1/2))`. The large physical octaves have
all coefficient cuts in their retained older future.

All remaining mixing errors sum to zero because the least source
height at depths tending to infinity tends to infinity. The bounds
are `O(J_*^(1-A)+N^(1-eta A)+N^(1-A))`, with A chosen large, plus
exponential and incomplete-period terms. The terminal conversion
to the canonical law uses the genuine domination `W_m(z)<=C h(z)`
for `m>=1`, obtained from the unit floor and harmonicity. This pays
the infinite terminal sum without assuming a moving-root limit.

For tightness, the previously proved physical shell comparison
transfers maximal subblock estimates from an iid geometric array.
Only finitely many shells meet any macroscopic interval away from
zero. Near zero, split off the first `O(sqrt N)` indices using the
upper iterated-logarithm order, and distribute the remaining allowed
fluctuation geometrically over the smaller shells. The exponential
maximal bounds and polynomial comparison errors are summable. This
supplies tightness in the uniform path topology. Conditioning on a
fixed prefix leaves the same limit, which also transfers through
the bounded change to the natural law. At a periodic root the
canonical path leaves its cycle after finitely many steps almost
surely because the full-lap gain is strictly below one.

At a moving endpoint `a_j=U^j a_0` of one actual escape, almost all
canonical mass copies its reversed native path back to a sufficiently
late fixed root `a_b`. The copying probability is the exact charge
ratio. Thus the discrepancy from the deterministic trunk clock is
jointly tight at all its dates. Beyond the complete trunk,

    (S^(j)_(j+[Nt])-E_j-2[Nt])/sqrt(2N)

has the Brownian limit for arbitrary relative rates of `j,N -> infinity`.
The order is fixed b, then j and N, then b increasing. This is not
a fresh Brownian law on the initial moving-root segment.

## A moving first-ascent law that retains that trunk

Author `1322ce85`, `dynamics/MOVING_FIRST_ASCENT.md`, selects first
forward odd attainments of imbalance i on an escaping orbit. At the
corresponding root `r_i`, the native reverse segment never rises
above its initial raw level. The corrected-height identity gives
its odd length `O(i)` and `r_i<=C(3/2)^i`.

After copying to a fixed early root, the first reverse ascent by m
must cross an imbalance distance asymptotic to `i+m`. The functional
limit therefore gives a joint Levy hitting-time law: for `m/i -> u`,
both the inverse odd count divided by `i^2` and the logarithm of
the physical arrival divided by `i^2 log(4/3)` converge to the
first time `sqrt(2) B` reaches `1+u`. The one-level difference
between raw maxima and odd-endpoint maxima changes the count by
at most one. The actual `O(i)` trunk vanishes on the quadratic scale.

At a first reverse ascent, the exact physical identity is
`xi(Z)=xi(r_i) 2^m (4/3)^q`, so the height statement uses the same
ordinary path. For ascent by one, every threshold whose logarithm
is `o(i^2)` has vanishing arrival probability. In particular no
fixed polynomial in `r_i` captures a positive limiting share.
This is the upward reverse passage; the last-exit Catalan
construction uses the opposite passage. No upper-tail contradiction
is inferred by confusing these directions.

## Positive Catalan rows and the tilted operator

Author `be293935`, `dynamics/ORDINARY_CATALAN_ROWS.md`, establishes
`K_h 1(y)=O(h^(-1/2))` uniformly at positive odd targets. The exact
ceiling map places all source integers in an interval of length
`1/A_h`. Exposing a small linear fraction of h raw source bits
forces a positive meander. Its fair probability is `O(h^(-1/2))`;
the incomplete binary period is exponentially smaller. This also
gives a uniform one-level tilted bound `O((s-1)^(-1/2))` for
`1<s<=2`.

At a fixed nonperiodic unit, the stronger result is `h K_h1(y)->0`.
The coordinator checked the finite signed cylinder expansion for
the reverse event of not descending by a fixed date t. An unfinished
even run is a completed cylinder minus finitely many next-gap
alternatives. PR195's exact fixed-root row law then gives its
canonical mass times the central geometric row. The actual prefix
comparison retains this true later tag, while its source meander
costs another inverse square root. The leading bound is
`C h_tr(y) P_(h,y)(no descent through t)`. First let h increase,
then t increase; fixed-root inverse oscillation sends it to zero.
No uniform onset in the moving target is claimed.

Author `31fa3b78`, `wild/TILTED_LADDER_SPECTRUM.md`, treats powers
of the induced first-descending ladder. At m levels and excess h,
the slope is `(3/2)^m(3/4)^h` and the full intercept is below
`2(3/2)^m`. At a fixed ternary endpoint residue, the inverse sources
lie in an interval of length `2(4/3)^h`; distinct words at the fixed
raw date have distinct integer sources. This gives a summable
operator-norm bound for s>1 and exact spectral radius `(3/2)^s`.

The normalized powers have pointwise limits. A positive limiting
value forces a reverse itinerary with only finitely many even bits,
hence an eventual all-odd suffix at minus one. Conversely every
finite affine image of minus one supplies such an itinerary. On
the exceptional dyadic points, removing the finite denominator by
raw reverse branching reduces convergence to integer endpoints;
minus one is the only integer extremizer. Positive integer targets
also have a summable unnormalized Green series, by `A<=y/x` and
the unique visit to a nonperiodic target, or a geometric lap factor
at a periodic one.

On the entire integer cone `y<=C(3/2)^m`, each legal source is at
most `C(4/3)^h`. Every odd run of a positive integer consumes
divisibility of `n+1` by a power of two. Successive runs grow its
logarithm by at most `log_2 3`, forcing a logarithmic lower bound
on h. Removing smaller h from the geometric operator tail gives
a uniform polynomial loss after the signed maximal exponential
normalization. It does not yet control the smaller exponential
growth rates available to an escaping spine.

Haar normalization gives the exact Catalan moment M(s), with
`M(1)=M(2)=1` and `M(s)<1` between them. The normalized words are
a biased Bernoulli first-passage law. A real sign-compatible event
has an exponential Chernoff bound in the positive-drift range,
but conditioning on a specified ternary endpoint introduces the
full conductor factor `3^(m+h)`. The note preserves that factor.
The spatial Dirichlet tail above `3^m` decays for `s>log_2 3`;
the relevant moving positive roots can lie below that range.

The exact checker passed in normal and optimized Python with the
same output: 2,870 positive ballot words and 30 fixed-grade occupancy
bounds. It verifies finite affine, critical-tilt, sign and residue
counting identities, not the infinite analytic statements.

## A target-uniform heat estimate on the nonnegative side

Author `a978b2cc`, `dynamics/TRANSLATED_MEANDER_HEAT.md`, considers
actual inverse paths with `S_j-2j>=0` at every date. Their real
intercept is at most one, so the exact row of final surplus z has
all sources in a translated interval of length `2^z(4/3)^n`.
The row is uniformly bounded. An initial physical parity test also
gives `O((1+z)/sqrt(n))` by the fair meander bound.

The coordinator checked the interior mixing step in detail. Expose
t forward gaps at the source, discarding their total above 4t.
When `z>=3t`, the remaining genuine inverse path ends at surplus
at least t; every appended t-gap continuation can lose at most t.
Thus the wall condition is entirely a true future label of the
intermediate integer. Replacing the affine source interval by its
homogeneous translate changes only `O(2^(4t))` source integers at
the boundaries. A separate neighborhood of zero pays positivity
at root one. The fine-trit joint sum norm has no number-of-targets
loss: in each coarse residue the number of intermediate integers
times their constant row weight is uniformly bounded.

The resulting one-step recursion is the zero-drift geometric heat
operator plus an error `O_B((1+min(n,z))^(-B))`. For its backwards
walk with increments `2-e`, the first-entrance atom into the
nonpositive half-line is `O(1/k)` uniformly in the starting site.
To verify that estimate, sum over all positive starting sites:
the sum is the expected strict new-minimum depth at date k.
Geometric memorylessness bounds its conditional overshoot, while
reflection bounds the new-minimum probability by `O(k^(-1/2))`.
Splitting the path at half its duration and using the unrestricted
point-kernel bound supplies the second inverse square root.

Stop the backwards recursion at spatial boundary `z=N^eta` or
temporal boundary `n=N^eta`, with `eta<1/4`. The near-wall estimate,
the uniform entrance atom, and the `O(N^eta)` total mass at the
temporal boundary each cost `O(N^(eta-1/2))`. The accumulated
interior error is made smaller by choosing B large. A maximal
exponential bound removes final surpluses above
`C sqrt(N log N)`; beyond a linear surplus the original geometric
tail is summable directly. This proves, for every epsilon>0,
uniform row mass `O(N^(-1/2+epsilon))` and total surviving mass
`O(N^epsilon)` at every positive odd target.

Finite ternary completion transfers these unnormalized bounds to
all ternary roots. They impose a nonnegative inverse wall. The
opposite wall can contain small ordinary ancestors and lacks the
same short translated interval; the new theorem does not remove
that distinction or insert a terminal harmonic weight for free.

## First-landing transport of a moving frequency profile

Authors `61fdbceb` and `13090b83`,
`arithmetic/LANDING_FREQUENCY_TRANSFER.md`, use the retained joint
floor in Weaver12, Lemma13 and Theorem14. The coordinator read
those primary statements and their complete first-landing proof.
For every unit y in one M-octave and every odd depth k in a common
central interval of length comparable to `sqrt(log(X/M))`, there
are at least `c X/(M |D|)` actual first-hit sources in `(X/4,X]`.
Their full forward intercept at y is absolutely bounded. Different
target/depth cells have disjoint sources.

Downweighting each cell to equal mass gives an exact product law
on `(y,k)`, with source marginal bounded by ordinary `1/X` counting
measure. A trigonometric polynomial of degree T transports with
rotation `-(k+1)log_2 3` and squared error `O((T/M)^2)`, by the
log-grid derivative inequality. Short source or target mesh changes
are also paid by this derivative bound. Replacing the nearby odd
unit target labels by all integer labels uses counted fusion at
an admissible short physical deadline.

The resulting comparison transfers Fourier tails between scales.
For `KJ=o(X)` and `log K=o(log J)`, its limiting tail above J is
bounded by an absolute multiple of its tail above KJ. The stronger
ratio range uses averaged individual offsets from Weaver124,
Lemma2, equation (5), rather than an unnecessary simultaneous
whole-block event. The coordinator read that primary scalar input
and PR221's variance use of it. A nonconstant profile concentrated
at one moving frequency scale is excluded; diffuse energy across
widely separated scales is not.

The actual visit-to-five observable obeys the same high-scale
comparison despite its one exceptional low edge. Its two colors
have positive mass, witnessed by the predecessor trees of 5 and
85. The note explicitly keeps this calibration and cites PR221's
earlier block-variance and current analyses. Exact low-root
invariance is still needed in a complete consumer.

## Congruences for isolated ordinary color interfaces

Author `aabe74e7`, `arithmetic/ISOLATED_BOUNDARY_CONGRUENCES.md`,
considers an interface with opposite constant H-blocks immediately
on both sides. The bounded-intercept inverse policy gives two
actual unit words to `y=53 mod 54`, with intercepts below `1/20`
and in `[5/4,5/4+9/80)`. Initial even padding matches their exact
clock and grade. For slopes at least `4/H`, a fixed open target
arc would put those two positive integer sources on opposite
constant shoulders, contradicting their common future.

The coordinator checked the two preliminary exponent-one inverses,
all unit and positivity requirements, and the common-clock padding.
Furstenberg's closed-set theorem turns avoidance under bounded
doubling/tripling padding into closeness to a fixed rational grid.
For rational policy cost `L=p/q`, successive central slopes have
ratio `3^q/2^p`. Choosing the rounding tolerance below
`1/(2^p+3^q)` forces the exact recurrence
`2^p m_(v+1)=3^q m_v`. Hence the first rounding has a large power
of two as a divisor.

It follows that every such interface lies in one of finitely many
bounded-error progressions `2^j | A_0 n-b`, with
`2^j` comparable to `H^(L/(L-log_2 3))`. The elementary unit policy
already gives an exponent above one; the source-qualified worst-root
policy gives the displayed exponent above 9.8. This concerns two
constant shoulders, not all adjacent disagreements or a transition
region containing many mixed runs. The visit-to-five calibration
again shows why a high-interface statement alone is insufficient.

## Verification and continuation

No new Lean compilation accompanies these infinite deductions.
The sixteen previously displayed local roots retain their exact
scope, including the outside-axiom refutation in checkpoint 12.
Outside analytic and policy inputs retain their written or
outsider-reported status. The three Astra 6.2 Ultra agents continue
on the synchronized-fibre upper bound, genuine moving passage
geometry, and exact low-state terms rather than assuming any of
these remaining inputs.
