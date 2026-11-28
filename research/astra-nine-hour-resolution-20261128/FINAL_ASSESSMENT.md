# Assessment of the nine-hour complete-resolution attempt

**Completed nine-hour research pass.** The full authorized interval was
28 November 2026, **12:33:06–21:33:06 UTC** (14:33:06–23:33:06 Jerusalem).
All three Astra 6.2 Ultra research lanes worked through the deadline and
reported their final committed results. Collatz remains unresolved.

## Mathematical status

No complete proof of Collatz and no counterexample has been obtained.
In particular, this branch does not exclude every escaping positive orbit
and does not exclude every additional positive cycle. The strongest
positive results below are written deductions whose proofs the coordinator
reconstructed, with outside inputs identified in the individual notes.
The exact finite checkers test their stated formulas and controls; they do
not certify the infinite arguments.

The attempt did change direction repeatedly. It investigated ordinary
source transport, critical trace mass, true orbit defects, cycle surgery,
rational-base carry systems, real dynamics, simultaneous local charts,
complementary parity, and full termination certificates. Searches in
natural-weight classes were stopped when general exclusions became
available. Nonlinear experiments were retained at their actual finite
scope. Outside operator claims were checked against their actual formulas
and did not supply a valid completion.

The [research index](README.md) links the full derivations. The numbered
[checkpoint reviews](../../reports/astra-nine-hour-resolution-20261128/)
record what was independently reconstructed and what was only reported by
outside authors. The following five directions are a judgment about
remaining proof mechanisms, not a claim that one of their missing steps
is now routine.

## 1. Use exact ordinary invariance to control the complete basin boundary

This remains the most direct route in this packet that simultaneously
handles escape and additional cycles. Let `f(n)` indicate that the positive
orbit of `n` reaches one. It is a genuine invariant of every ordinary
Collatz edge. Let `B(n)=|f(n+1)-f(n)|`. The previously established
harmonic-boundary consumer says that

`sum_(n>=1) B(n)/n < infinity`

would force `f` to be constant and hence prove the whole conjecture.
The prior result is credited to Paper 212 and PR217; this pass reconstructed
it and pursued its required estimate. See
[HARMONIC_BOUNDARY_CLOSURE](HARMONIC_BOUNDARY_CLOSURE.md).

Several improvements in structural understanding do not yet give that
estimate. Counted coupling makes adjacent failures uniformly sparse in
long physical intervals. The block-variance calculation identifies an
exact positive scale flux if two ordinary colors survive. The
6-solenoid argument classifies every simultaneous affine limit with the
stated finite-variation hypothesis: a genuine interface must be the
ordinary signed origin. Consequently a nonconstant positive invariant
label must have unbounded finite clusters of adjacent boundaries at
infinity. These are actual ordinary consequences, with their external
density inputs stated separately.

The next inference cannot be that unbounded clusters must have positive
boundary density. The explicit signed rational field satisfies every
local dyadic and odd edge, has ordered interfaces in arbitrarily many
upper grades, and has unbounded refined variation in a lower grade.
Its boundary density nevertheless tends uniformly to zero across **all**
grades. At a fixed grade, its count is even bounded by a power of a
logarithm. Its full positive-basin realization is unproved. This control
locates a substantive distinction between a compatible local field and
one invariant of the actual positive integer graph.

The exact dyadic birth identity is also informative. Writing
`C(n)=1_{f(n)=f(n+1) != f(3n+2)}`, one has

`B(2n)+B(2n+1)=B(n)+2 C(n)`.

An integrable harmonic bound on these births would give the boundary
consumer. A proposed three-trajectory noncollision improvement must still
handle channels where the two outer trajectories have already merged and
the remaining comparison is between two different clusters. Signed
negative cycles provide exact controls for such channels. A proof must
therefore use the positive ordinary condition after the finite signed
shadow, not merely add another Haar survival exponent.

**What would complete this route:** an actual ordinary energy, birth, or
global boundary concentration bound strong enough to give finite harmonic
variation; alternatively, a global rigidity argument for positive basin
limits that supplies pointwise constancy without that summability.
The existing sparse-boundary estimate is not that bound.

Relevant notes:
[variance flux](analysis/BLOCK_VARIANCE_FLUX.md),
[recurrent current](analysis/RECURRENT_COMPONENT_CURRENT.md),
[solenoid interfaces](wild/ORDINARY_SOLENOID_INTERFACES.md),
[signed chart control](wild/SIGNED_RATIONAL_CHART_CONTROL.md).

## 2. Prove regularity of the canonical trace on the ordinary diagonal

This route now has a simpler escape consumer than a full mixed-coordinate
factorization theorem. Let `g(n)` be the canonical positive stationary
envelope evaluated at the ordinary integer `n`, with the normalization in
[SPATIAL_ENVELOPE_EXCESS](analysis/SPATIAL_ENVELOPE_EXCESS.md). Form the
positive spatial measures

`sigma_R = (1/log R) sum_(odd n<=R) (g(n)/n) delta_n`.

Push them to the odd binary integers. **One finite weak subsequential
limit with an absolutely continuous binary marginal would exclude every
escaping positive component.** It need not have a prescribed total mass,
and binary/ternary independence is not assumed.

The reason is elementary once the source-qualified ordinary spike charge
is retained. For any fixed `log_2(3) < beta < 2`, the binary inputs whose
next `m` accelerated gaps have sum at most `beta m` have exponentially
small binary Haar mass. Every actual escaping ray spends a fixed positive
fraction of its time in that set, because its total gap cost has upper
average `log_2(3)`. A logarithmic prefix of the same ray lies below every
large spatial cutoff. Its canonical weight is bounded below at each ray
site by a fixed positive component charge. Thus every finite spatial weak
limit has a positive singular part. The exact lower coefficient is
recorded in [SINGULAR_SPATIAL_OCCUPATION](analysis/SINGULAR_SPATIAL_OCCUPATION.md).

The ternary version uses the outside inverse-cost rarity theorem and
gives another universal null set. The joint version keeps a two-sided
empirical gap history and applies the ergodic theorem to both directions
at one position. It does not infer a positive intersection from separate
marginal lower bounds.

Earlier in the pass, the same first-hit charge gave positive excess in
every large fixed-ratio spatial shell, critical `epsilon`-scale endpoint
mass, and a `1/R` lower tail for the ordinary future minimum. Heavy
precursor superlevels are globally supported on finitely many actual
forward rays. These results mean that a proposed upper estimate must
control genuine spikes carried by ordinary paths; fixed-conductor Haar
integrability does not do so automatically.

There is a particularly concrete control for invalid factorization. Long
positive Mersenne segments have all accelerated gaps equal to one and
converge, under logarithmic normalization, to a stationary singular marked
law at ternary `-1`. The control has moving finite starts and unit weights,
not the canonical weights. It shows why deterministic transport alone
cannot make gaps geometric and independent of the site.

**What would complete the escape part:** a uniform-integrability or
absolute-continuity theorem for this canonical ordinary sampling, or a
matching spatial upper bound that contradicts the forced excess. A
positive statement only for every fixed conductor, followed by an
unjustified interchange with the spatial limit, is insufficient.

**What else is required for full Collatz:** a separate exclusion of every
additional positive cycle. The binary regularity criterion by itself
does not supply that exclusion. The cycle lamination, denominator surgery,
and cyclic staircase work in this branch retain integrality constraints
but do not finish them.

Relevant notes:
[endpoint mass](analysis/ESCAPE_ENDPOINT_MASS.md),
[heavy roots](wild/HEAVY_ORDINARY_PRECURSOR_ROOTS.md),
[cycle lamination](wild/CYCLE_JUMP_LAMINATION.md),
[cycle surgery](wild/CYCLE_SURGERY_DENOMINATORS.md),
[cyclic staircases](wild/ADJOINT_CYCLIC_STAIRCASES.md).

The late [tilted Green-measure calculation](wild/ORDINARY_TILTED_GREEN_MEASURES.md)
keeps the entire real exponent family. For every `s>1`, a hypothetical
escaping component produces a finite ordinary atomic left eigenmeasure,
while the normalized Green spikes on its native ray converge to the
Dirichlet sum of its homogeneous heights. The corresponding right
harmonic functions are the real moments of one existing backward mark.
The pairings have the same positive mass at every grade and diverge over
the whole component. Thus the subcritical Haar multiplier does not
contradict these ordinary measures. Weaver's earlier exact critical
trace and quadratic fixed-root bound are explicitly credited.

One native moving endpoint also retains the entire fixed-grade profile
when the inverse horizon is shifted. The normalized single-horizon row
converges to the corresponding grade's reciprocal-height mass, including
at the critical exponent. Since those masses have different two-ended
limits, escape forces a linear signed horizon difference on some such
rows. A suitable ordinary cancellation bound would therefore suffice
even if unsigned linear spikes were allowed. That cancellation is open.

## 3. Force an ordinary rational companion or a global finite carry code

Complementary parity offers a full-basin target rather than an escape-only
one. Let `Omega(n)` be the classical autoconjugate whose parity at every
date is the complement of that of `n`. The written argument in
[COMPLEMENTARY_RATIONAL_HEIGHT](arithmetic/COMPLEMENTARY_RATIONAL_HEIGHT.md)
gives

`n reaches 1  <=>  Omega(n) belongs to Z[1/3]`, for positive integral `n`.

The backward direction is finite denominator clearing followed by an
integer product argument. Once both complementary states are integers,
their product is nonincreasing; away from the standard pair it has enough
strict contractions to give a finite deadline. A negative integer
companion cannot persist with a positive integer indefinitely, and zero
would require an impossible infinite ordinary odd run. The only positive
integer pair complementary forever is the standard pair `(1,2)` or `(2,1)`.

The same proof identifies an exact clock: in the standard basin, the
power of three in the reduced denominator of `Omega(n)` counts the
original even departures before its first entry into `{1,2}`.
Finite complementary rationals receive explicit height-dependent
deadlines. At late strict corrected-height records of an escape, every
matching signed companion whose denominator exponent is no larger than
the observed even count has exponentially large real magnitude. The
positive case has a stronger corrected-height factor. These statements
are quantitatively checked but do not construct the needed rational.

The final [odd-denominator companion estimate](arithmetic/ODD_DENOMINATOR_COMPANIONS.md)
also allows every odd denominator `b`, with either sign of numerator.
Unless the ordinary source repeats by time `t`, a complementary match
through that time must satisfy
`t <= 60 (1+b+log_2((n+1)(1+|a|)))`.
The proof combines a distinct signed numerator product with the first
periodic shadow. Separating a denominator `3^k D` replaces its large
power-of-three cost by a quadratic cost in `k`, plus the stated `D`
terms. This is an explicit irrationality-style obstruction for an
escaping source, not the missing small rational reconstruction.

The rational-base work is complementary to this target. An exact
three-state halving transducer retains the complete carry stream at every
earlier ordinary cut. A dual finite code identifies eventually-zero
codes with ordinary nonnegative sources. Positive carrier rectangles
are exactly legal finite ordinary parity prefixes. Their simultaneous
infinite capacity or event-budget bound has not been proved.

**What would complete this route:** a rational-preservation or ordinary
reconstruction theorem strong enough to put every positive `Omega(n)` in
`Z[1/3]`, or a global finite-code argument that proves termination of the
actual positive source. Finite congruence representatives can have size
up to an exponential in the prefix length and still obey every present
lower bound. Their existence alone is not the required reconstruction.

This route is worth retaining because it has an exact ordinary integer
consumer covering both bad fates. It currently lacks the decisive upper
or preservation theorem. Monks and Yazinski's earlier autoconjugacy and
rational-preservation results are explicitly credited; their classical
framework is not presented as new here.

Relevant notes:
[carry front](arithmetic/RATIONAL_BASE_CARRY_FRONT.md),
[dual code](arithmetic/DUAL_FINITE_CARRY_CODE.md),
[carrier synchronization](arithmetic/CARRIER_TILE_SYNCHRONIZATION.md),
[physical rectangles](arithmetic/PHYSICAL_TILE_RECTANGLES.md).

## 4. Establish actual absorption for the real extension

The real extension investigated here agrees with the shortcut map at
integers:

`F(x)=x+1/4-(x/2+1/4) cos(pi x)`.

The [real-cell entrance argument](analysis/REAL_CELL_ENTRANCE.md) shows
that every completely invariant measurable event has a common limiting
density in high unit cells, with the stated power error. Positive measure
in one eligible cell propagates to all sufficiently high cells. Its
actual hitting version retains the target event.

The outside integer-shadow intervals make the consumer pointwise. If a
positive integer failed to reach one, a positive interval beside it
would avoid the standard shadow interval forever. The invariant event of
avoiding that interval would then have a positive common high-cell
density. Therefore a density-one absorption result for the actual real
dynamics would imply the complete integer conjecture, including cycles.

The missing result is actual absorption. A negative drift for a cell
comparison chain does not prove it: the real trajectory can enter a low
shadow channel, and the corresponding integer itinerary remains the
original arithmetic problem. The microscopic intervals have width on
the order of `1/n`; a fixed-width cell estimate need not control the mass
they retain. No outside conjecture excluding wandering or escaping real
intervals is used as if it were a theorem.

The late [microscopic-return argument](analysis/REAL_ESCAPE_REQUIRES_MICROSCOPIC_RETURNS.md)
and [full-history anchor argument](analysis/REAL_ESCAPE_FULL_BRANCH_ANCHORS.md)
do account for the distortion of the actual trajectory. Almost every
escaping real orbit either eventually stays within distance one of one
escaping positive integer orbit forever, or returns infinitely often to
the discarded collar just left of an even integer, at a critical minimum.
The opposite collar at an odd integer maps wholly into an existing
right-sided integer-shadow interval. A nested-cylinder proof covers
both shrinking cylinders and persistent intervals; anchor switches
reset distortion using the inverse Schwarzian and the square-root
endpoint law. No argument yet removes the remaining positive integer
shadow or the even-critical returns.

**What would complete this route:** a rigorous transfer or induced-return
argument proving that the actual real dynamics is absorbed with the
required density, while accounting for every microscopic integer-shadow
source. A successful argument would have to explain why a putative
positive escaping shadow cannot retain positive mass. An estimate only
away from those tubes does not yet do that.

This direction changes the mathematical setting substantially and has a
full ordinary consumer, but it has not bypassed the integer channels.

### A late result for the classical entire extension

The final real argument changes from Chamberland's map to the already
published Letherman--Schleicher--Wood map

`G(x)=F(x)+(1/2-cos(pi x)) sin(pi x)/pi`.

Here every integer is a quadratic critical point and every positive unit
cell is a full monotone branch. The written
[almost-everywhere capture theorem](analysis/LSW_REAL_INTEGER_CAPTURE.md)
shows that almost every `x>=1` eventually tracks one actual positive
integer orbit, with doubly exponential normalized error. Its proof
combines a uniformly positive capture probability per cell, inverse
Schwarzian control after interior transitions or anchor switches, and
strict endpoint elasticity on persistently aligned histories. The
remaining compact cell `[1,2]` is handled by an independently replayed
exact interval certificate.

Consequently the real Julia slice in `[1,infinity)` has one-dimensional
Lebesgue measure zero. A complex wandering component meeting that
interval would force an escaping positive integer; the converse direction
is credited to the original authors. Full almost-everywhere absorption
there into `{1,2}` is equivalent to full Collatz. Neither absence of
wandering nor that final absorption is proved.

The [bounded perturbation control](REAL_ABSORPTION_PERTURBATION_CONTROL.md)
is a useful safeguard for attempts to finish this route. Adding one
explicit bounded entire function retains full monotone integer cells,
quadratic trapping disks, the limiting negative log drift, and negative
high Schwarzian, while changing the integer map so that every positive
integer escapes. The original binary parity-cylinder property is lost
by that modification. A closure argument must use the exact original
arithmetic in addition to the shared real geometry.

The exact arithmetic is visible in the
[ordinary shadow-radius formula](analysis/LSW_SHADOW_RADIUS_PARITY.md).
For the specified one-sided quarter-unit shadow event,
`m r_m = (8/pi^2) 3^(-P(m)) (1+O(log(m)/m))`, where `P(m)` is the
binary real number whose digits are the actual future parity bits of
`m`. This is a genuine ordinary geometric observable, with a uniform-site
loguniform distribution. It does not provide that distribution under
the weighted occupation of one escaping orbit, or force its address to
be eventually periodic.

A [stronger entire perturbation](arithmetic/EXACT_CYLINDER_PERTURBATION_CONTROL.md)
retains every binary parity cylinder, any prescribed finite set of
checked edges and the standard cycle, yet inserts arbitrary finitely
many sufficiently long positive cycles. This rules out a full-basin
conclusion from that collection of shared conditions. It still changes
the original odd affine rule and does not claim modified escape.

The [piecewise linear collar model](wild/REAL_EXPANDING_CYCLE_COLLARS.md)
keeps the exact original integer map and makes periodic collar returns
expanding. Its gap-to-collar entrance is exactly geometric. For shrinking
collar width, it gives an explicit crossover between the standard-basin
color and an arbitrary existing basin's natural density. Recurrence of
the surviving gap chain therefore does not identify the captured basin.
The construction also shows why a globally conservative full-support
probability cannot be assumed: the gaps and noncycle collars are transient.

There is also an unconditional
[dimension-one escaping real Julia set](wild/REAL_ESCAPING_JULIA_DIMENSION.md)
in every sufficiently high unit cell of the LSW map, obtained by growing
interior branches. It is Lebesgue null by the capture theorem. Thus
the size of the exceptional set in Hausdorff dimension does not answer
the positive-measure integer-wandering question.

The final refinement places a dimension-one compact escaping Julia set
on **both sides of every sufficiently large integer**, within distance
`C/n`. Together with the trapping disks, this gives matching upper and
lower bounds for the one-sided real Julia distances `d_+(n), d_-(n)`.
Complete invariance and the exact quadratic germ then give

`n d_±(n) = (8/pi^2) 3^(-P(n)) (1+O(log(n)/n))`.

This is the actual nearest real Julia distance, in addition to the earlier
specified shadow radius. The empirical law over ordinary sites is
`(8/pi^2) 3^(-U)` for uniform `U` in `[0,1]`. Neither this uniform-site
law nor the full-dimensional exceptional set determines the fate of one
ordinary integer. A final companion consequence of capture is a countably
additive limiting distribution on actual integer components for high real
unit cells, with positive mass on every existing component. The argument
does not force this distribution to have just one component.

## 5. Find a well-founded certificate outside the excluded natural classes

A finite certificate with a verified full consumer could settle both
escape and cycles at once. This pass built exact independent checkers and
proper-subsystem controls for several such architectures. The controls
matter: a checker that accepts nothing cannot distinguish an inadequate
search from an encoding mistake.

The natural-matrix, arctic, scalarized-selector, and affine reset/swap
attempts were not left running indefinitely. The relevant outside
Nashida statements, with their exact Lean source pin, exclude the covered
classes. The new written unit-bound deduction also rules out a weak
natural-rational score that is unbounded on positive ternary units, and
the stated finite lexicographic extension. This is an architecture-level
conclusion, not a verdict inferred from a finite UNSAT search.

Scalar polynomial interpretations of the specific selector architecture
have a separate normal-lift exclusion. For genuinely multivariate
quadratic policies, only the stated bounded models were tested. The
solver reported UNSAT for those finite coefficient bounds. No refutation
proof was independently replayed, and no exclusion of all nonlinear
interpretations follows. A proper reset/swap subsystem was accepted by
the independent checker; restoring the full odd condition rejects it.

Nonpolyhedral positive cones, signed cancellation, suitably justified
ordinal orders, or genuinely nonlinear state updates are not all covered
by the natural-weight results. None yielded a full witness here. Merely
changing the syntax is not enough: the resulting ordinary rank must be
well founded, retain every real boundary rule, and decrease on a set of
departures that every nonstandard infinite orbit must meet.

**What would complete this route:** one explicit finite witness together
with its unconditional full consumer and exact verification. More
dimensions or larger coefficients inside an already excluded class would
not move toward that goal. A new search should first identify the specific
mechanism that escapes the existing scalarization or normal-lift proof.

Relevant notes:
[canonical selector](termination/CANONICAL_SELECTOR.md),
[search retirement](termination/SEARCH_RETIREMENT.md),
[weak unit bound](analysis/WEAK_RATIONAL_UNIT_BOUND.md),
[reset/swap policy](analysis/RESET_SWAP_SELECTOR.md),
[nonlinear experiments](nonlinear/README.md).

## What the pass establishes, and how to use it

The mathematical contributions are distributed across the notes rather
than one putative complete manuscript. The most substantial reviewed
deductions are the critical ordinary escape-mass bounds, the real-cell
entrance theorem, the native defect windows and reciprocal occupation
identities, the finite-union support of heavy ordinary roots, the
simultaneous solenoid classification and its signed control, the
complementary rational deadlines, and the stronger weak natural-rank
exclusions. Their exact statements and dependencies should be used,
rather than an informal slogan that one now has “mixing” or “descent.”

The last outside operator audit is a concrete illustration. For the
proposed multiplier-weight inverse operator on `ell^1(n^(-s))`, the exact
power norm is `(3/2)^(k(1-s))` for `0<=s<=1`, and the operator is unbounded
for `s>1`. The omitted positive additive correction also invalidates the
printed cycle exclusion. At the critical weight, strong stability is
equivalent to no escape; the spectral radius stays one. Changing a
function space therefore did not produce the advertised full proof.
See [THERMODYNAMIC_OPERATOR_REVIEW](THERMODYNAMIC_OPERATOR_REVIEW.md).

Outside material was used actively. Nashida's Lean development and
Valbuena's reported verification bundles are identified as
**outsider-reported compilation, not rebuilt here**. Other outside
analytic theorems are identified as written inputs. This branch has no
new locally compiled Lean theorem. Its independent Python replays,
solver reports, source inspection, and written proof reconstruction are
separate evidence categories. The concurrent PR222 work is source-pinned
and attributed in the checkpoint reviews and
[late source record](../../reports/astra-nine-hour-resolution-20261128/LATE_SOURCE_SCREEN.md).

A subsequent effort can begin from these full consumers without repeating
the covered finite searches or discarding the known controls. Its success
condition remains a valid argument excluding both bad ordinary fates, or
an actual counterexample. None of the present missing upper bounds or
global realization statements is being represented as already proved.
