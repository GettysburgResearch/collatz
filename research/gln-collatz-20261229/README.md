# Geometric codes, parity and integer returns

**PROPOSED and OPEN · 29 December 2026.** Exploration on the shortcut map
$T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. The conjecture for
all positive integers remains open. No theorem announced by
[constantterm/gln](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451)
is assumed here. The source reading uses that exact revision. Our
starting Collatz revision is `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`.

## Continuation · 30 December 2026

**Open.** No proof of convergence for all integers and no
counterexample. All new asymptotic arguments are proposed
paper proofs. Where they use earlier written results, those
dependencies remain to be reviewed. The external source
inspired the search for measurements separating invariant
objects, including [signed laws](cutoff/Signed.md) and
[component covariance](analytic/Labels.md). None of its
claimed GL theorems is an input.

### A test using one low bit

Pick a uniform integer V with n free binary digits and a
leading one. Flip a single uniformly chosen digit among the
lowest ⌈n^0.999⌉ positions to get V′. Run the two ordinary
squares V² and (V′)² for 10n shortcut steps. Record whether
exactly one has visited 1 by then. Under the density and
comparison inputs in [One bit (E1)](cutoff/OneBit.md),
**the probability of this disagreement has lower limit zero
if and only if Collatz holds**. The proof uses the conditional
Walsh spectrum within the low digits. The needed upper
bound on disagreement remains open. The exponent is
asymptotic and gives no practical threshold.

### Where to enter the arguments

| Index | Main results and the missing step |
|---|---|
| [Ordinary integers and powers](cutoff/README.md) | [Annulus](cutoff/Annulus.md) isolates a signed middle-frequency sum with limit minus the failure density times ln(2/√3). No lower estimate forcing zero is known. [Vector powers](cutoff/VectorPowers.md) compares entire families of ordinary powers. [Probes](cutoff/Probes.md) gives classical and quantum bit-query lower bounds for a bounded first-hit problem. |
| [Analytic work](analytic/README.md) | [Sparse projection](analytic/Sparse.md) supplies the comparison on thin samples. [Flat](analytic/Flat.md) and [Labels](analytic/Labels.md) compute the spectral mass of invariant labels. An independent estimate forcing zero variance is missing. |
| [Affine patterns](algebra/README.md) | [Complexity §5](algebra/Complexity.md) characterizes nonconstant success words under failure by rational translates that land at zero. The lower and upper bounds on the number of words do not contradict each other. |
| [Independent checks and further results](critique/README.md) | [Gap](critique/Gap.md) supplies an explicit correction bound. [Central](critique/Central.md) separates extra cycles from escape. [Normal](critique/Normal.md) proves binary normality for ergodic positive-entropy laws. An individual escaping integer need not have been sampled from such a law. |

Before restarting a route see [obstructions](cutoff/Attempts.md),
[analytic directions](analytic/Directions.md), [affine routes](algebra/Routes.md)
and [alternative arguments](critique/Routes.md).
The source guide and the older checks remain below.

### Replays

Run `sh replay-continuation.sh quick` in this directory for
the Python checks and two shorter C++ programs. Use
`sh replay-continuation.sh full` to add the long middle-range
certificate for [Gap (C78)](critique/Gap.md). The latter needs
OpenMP. Use Python 3.11+ and GNU C++17. See the
[replay guide](critique/README.md) for scope. The checks
can take substantial CPU time.

The continuation replays passed, including a separate repeat
of the long program with six OpenMP threads covering
465,444,452 retained residues and 376,958,290,115 retained
launches. These are counts in a compressed descent certificate,
not a new exhaustive Collatz verification record. The earlier
Python and C++ replays also ran. The earlier Lean files were
not recompiled during this continuation. No finite run verifies
the limiting estimates.


## Start here for the direct attack

[One cutoff path](counts/Path.md) and [Binary](counts/Binary.md)
give the shortest route from a single possible failure to a
signed estimate on finite binary words. Positive input x has
weight $(3\mathbf1_{x\equiv2\pmod3}-1)/x$. At date t use the
first $2^t$ inputs and include the ones with at least $h_t$
odd departures among the first t shortcut steps. Start the
cutoff at zero, increase by zero or one per step and keep
$h_t\ge.63t$. Maximize the **time average** of these signed
sums over cutoff paths. If M is the least failure, the limit
inferior of the maxima exceeds $.018/M$. The proof is elementary
with explicit bounded checks. A vanishing subsequence would
suffice to finish. We have no proof of that upper bound.

[Split](counts/Split.md) separates cycles and escapes with the
same trit weight on opposite sides of the exact line $3^k=2^t$.
[Persistent](counts/Persistent.md) shows one infinite cutoff path
works for all sufficiently long horizons. For a given nonstandard
cycle slope the path may have eventually periodic increments.
These refinements use the joint estimate in PR 237.
[Routes](Routes.md) records approaches set aside and the elementary
dynamic program for the remaining maximum. The three independent
indices are [geometry](geometry/README.md),
[arithmetic intersections](intersections/README.md) and
[digit methods](independent/README.md).

[Arcs](counts/Arcs.md) transforms the problem into a question
about intervals of limit values of real trigonometric sums.
It also uses the progression estimate in PR 237.
[Peak](winners/Peak.md) offers a different approach through
actual collisions. [Coherent paths](intersections/Coherent.md)
bounds the size of one exceptional family, and
[Extensions](winners/Extensions.md) shows why merely checking
the other case to large fixed depth does not work.

For the other explorations see the [arithmetic and lattice index](intersections/README.md),
[characteristic-three index](independent/README.md),
[two gap values](intersections/TwoGaps.md),
[cycle columns](geometry/Phases.md), [separate clock bands](geometry/Bands.md)
and [geometric approaches tried](geometry/Attempts.md).
Run `sh replay.sh` for the bounded replays including the earlier
two Lean files, using Lean 4.24.0, Python 3.10+ with NumPy,
GNU C++17 and GMP. This does not build the external GL project
or verify written proofs. Source inspection is separate.

## First pass

The [source map](first-pass/Source.md) traces the exported Riemann hypothesis,
the role of faithful codes and the geometric hypotheses that would need
replacements. The [proof and replay index](first-pass/README.md) covers
the entire first pass. The main mathematical questions are as follows.

* **All starts.** [Signed parity forms](first-pass/Inertia.md) gives a
  spectral consequence of a single failing orbit. Even two translates of
  a fixed window suffice for the sign test there. The signed Fourier
  estimate is open. Averaging across launches loses the quantifier.
* **Prescribed gaps.** [Pairs](first-pass/Pairs.md) gives a difference
  interval at fixed length and fixed odd count. For example the same
  two consecutive integer launches can have gaps 1, −2, 3, 1, −1, 0
  after successive blocks of 493 steps with 311 odd steps in each arm.
  This chooses the launch. [Itineraries](first-pass/Itineraries.md) realizes
  nonzero gap schedules on opposite halves of a single rational cycle.
* **Integrality.** [Five phases](first-pass/Five.md) produces rational
  returns with full recurrence degree and asymptotically four fifths of
  the determinant bits canceled. One replay has period 39,315, a 39,307-bit
  determinant and a 7,853-bit denominator. [Pairs §7](first-pass/Pairs.md)
  asks about two complementary congruences on the same pair.
* **What a trace forgets.** [Local changes](first-pass/Centers.md) and
  [affine traces](first-pass/Rank.md) give a dimension lower bound for
  an exact test with one linear observation of the full affine product.
  They leave open the use of intermediate path data and nonlinear decoding.

The Lean files cover transport and one carry lemma under explicit hypotheses.
The computational tables and asymptotic proofs have separate evidence levels.
All parts remain exploratory. No registry or reviewed result is changed.

## Independent source routes

* [Codes, orbits and positivity](geometry/SourceRoutes.md) traces the
  separation and simultaneous power estimates behind the Weil bound.
* [Arithmetic intersections](intersections/SourceMap.md) compares the
  shtuka constructions and isolates the inequivalence requirement for
  charging separate crossings.
* [Compact digit machines](independent/CompactMachines.md) applies a
  p-adic automata construction to finite-valued observables and records
  the representation problem left open.

## A finite-time spectral test

* [Deadline](spectrum/Deadline.md) gives a linear rank lower bound at a
  finite time t at least the binary logarithm of N. It takes only **one**
  launch through N with a nonzero terminal label. The label must vanish on
  1 and 2. No assumption on the limiting basin density enters.
* [Inertia](spectrum/Inertia.md) pairs the two signs using a rank-four
  displacement. With the binary miss label the smaller of the two
  eigenvalue counts above magnitude $1/(2N)$ is at least
  $(1/384-o(1))N$ whenever there is such a witness. The conclusion
  can be triggered by a long transient. The required upper remains open.
* [Characters](spectrum/Characters.md) proves a related estimate inside
  any fixed phase interval. Its minor bound is independent of the size
  of the terminal integers.
* [Check](spectrum/check_spectrum.py) uses Python 3.10+ and NumPy.
  Run with OPENBLAS_NUM_THREADS=1. [Replay](spectrum/replay.txt) gives
  the exact binary ranks and floating-point eigenvalue diagnostics.
  For N = 256, at t = 79 two inputs through 256 still miss. The
  matrix through input 511 has binary rank 253. All these starts
  eventually reach the usual cycle.

## Further independent explorations

* [Power windows](geometry/PowerWindows.md) and
  [two-sided sampling](geometry/TwoSides.md) use conditional Fourier
  norms for powers of two and three and distinguish the two clocks.
* [Other GL techniques](independent/GLSources.md) includes the digit
  matrices and p-curvature route. [Stopping discounts](independent/Discount.md)
  tests genuine compactness against a precision-dependent automatic
  approximation.
* [Small doubling](intersections/SmallDoubling.md) gives an entropy
  cost of a biased parity count on a structured set of starts. Its
  constructions are finite and do not assert occurrence on one orbit.

## A simultaneous test for escape and cycles

These are variants of [PR 237](https://github.com/GettysburgResearch/collatz/pull/237),
which already separates cycle slopes, proves independence and
recovers densities. See Clocks for the precise comparison.

* [Clocks](diagonal/Clocks.md) weights the diagonal slopes from PR 246
  by the actual log increments. On sampling once per standard lap,
  escape lowers the mean. Every different cycle ratio has independent
  phase in the limiting law. The nonconstant frequencies recover the
  total basin density at **each** such ratio, even if multiple cycles
  share it. This uses the singularity in the earlier Gauge argument.
* [Finite](diagonal/Finite.md) proves a simultaneous limit with rational
  weights and a strict per-input gap on every different cycle.
  The remaining lower bound is open. [Check](diagonal/check_finite.py)
  uses small caps to compare the two enumerations with exact fractions.
* [Shifts](diagonal/Shifts.md) and [integer checks](diagonal/shifts.py)
  disprove two local minimum tests for a scalar trit comparison.
* [Ternary](independent/Ternary.md) computes the first varying trit of
  the rational incoming tables in the 3-adic metric on **values**.
  [Check](independent/ternary_check.py) covers depths through 10.
* [Products](intersections/Products.md) and [odd products](intersections/OddProducts.md)
  give lower bounds on binary entropy after taking products of states.
  The degree is an obstacle to a height contradiction.

## Recovering exact endpoints and clocks

* [Individual columns](individual/Columns.md) and [exact checks](individual/check_columns.py)
  give an ordinary-integer transfer estimate uniform in time. The
  finite matrix keeps both the terminal value and elapsed steps.
  Its Gram matrix converges in trace norm to a sum of rank-one blocks
  on the failing inputs, in any relative growth of odd modulus and
  time. The time-uniform improvement uses PR 237, Progressions.
* [Boundary](geometry/TritBoundary.md) and [Mixing](geometry/TritMix.md)
  classify unit eigenfunctionals under critical bounds on individual
  residue classes. [Clock mass](geometry/ClockMass.md) treats exact
  histograms on hypothetical escapes. [Same point](geometry/SamePoint.md)
  deals with simultaneous digit observations along one strip.
* [Collisions](independent/Collision.md) and [Tails](independent/Tail.md)
  separate the earlier scalar results of PR 237 from finite-depth
  and distributional refinements. These are Haar laws. The ordinary
  weighted trace above has a different normalization.
* [Reflections](intersections/Reflections.md) and [Trit supply](intersections/TritSupply.md)
  treat mixed-prime readings. [Pressure](intersections/Pressure.md)
  records a separate refinement of the balanced strip exponent.

## Fixed probes and polynomial relations

* [One trit](individual/OneTrit.md) gives a fixed source test for
  both cycles and escape. The probes sum to zero on uniform trits
  and geometric gaps separately. Exact pairing and a signed
  reindexing prove a lower bound of one quarter of the inverse
  cube mass of all odd failures. The required upper bound is open.
  [Exact check](individual/check_trit.py) compares two enumerations.
* [Contact](independent/Contact.md) bounds the precision of a
  polynomial relation over characteristic three for a nonconstant
  invariant label, including a version allowing finitely many defects.
* [Quarter](geometry/Quarter.md) studies minimizers of shifted prices
  and their switching. [Independent rows](intersections/IndependentRows.md)
  and [any modulus](intersections/AnyModulus.md) discuss when
  additional congruence data give independent information.

## Results at the two finite primes

* [Cubing](spectrum/Cubing.md) uses Frobenius and a bound on repeated
  cancellations to get linear deadline rank over the field of three
  elements. Together with Deadline this forces a linear number of
  Smith factors prime to six. [Example](spectrum/check_cubing.py)
  checks a genuine double cancellation by finite-field arithmetic.
* [Ramification](independent/Ramification.md) and
  [Order](independent/Order.md) use the stable last trit to obstruct
  a compact digit representation of the 3-adic incoming limit itself.
* [Reverse gaps](geometry/ReverseGaps.md) and [Forecast](geometry/Forecast.md)
  bound prediction of a previous gap on a narrow cycle of specified
  length. [Escape potentials](intersections/EscapePotentials.md)
  records a barrier to comparison by a supremum over negative centers.

## Sections and long stretches

* [Sections](independent/Sections.md) proves linear independence of the
  unit sections over algebraic functions in the series model of Order.
  [Calendar](intersections/Calendar.md) and [Excursions](intersections/Excursions.md)
  bound the length of distinct segments near a minimum M when almost
  every odd height is at most 5.64 M. The latter applies even with
  unbounded outliers. The cycle application needs a separate period
  lower bound. Each note specifies its arithmetic hypotheses.

## Synchronized comparisons

* [Peak](winners/Peak.md) shows that either the permanent winners
  follow one another under the odd map or a largest loss forces
  two edges reversing order. The halving counts can differ by only
  0, 1 or 2 at such a maximum. [Envelope](winners/Envelope.md)
  interpolates the prices. [Extensions](winners/Extensions.md)
  realizes all three possibilities past any finite test depth,
  changing the launch. [Floor](winners/check_floor.py) adapts
  PR 228 and checks ordinary descent through $2^{22}$.
* [Green](geometry/Green.md) and [Scalar](geometry/Scalar.md) answer
  the unmarked question of OneTrit §5. One signed trit suffices,
  retaining the clocks. The positive discrepancy exceeds .07/M
  for any failing component with minimum M. This is a lower bound
  under failure. The matching upper is open.
* [Pair](independent/Pair.md) and [All](independent/All.md)
  study algebraic independence of generating series under binary
  dilations in characteristic three. The latter works with any
  finite number of distinct dilation indices.

## Counting odd departures without keeping the endpoint

* **[Binary](counts/Binary.md)**. In a single binary period retain
  just the number of odd departures and one ternary test on the
  source. One failing input forces a positive Cesàro lower bound.
  [First descent](counts/floor.cpp) through $2^{34}$ and
  [rational estimates](counts/check_binary.py) supply the constants.
  The converse and Fourier version use PR 237.
* [Records](counts/Records.md) and [Raw](geometry/Raw.md) give two
  proofs on the other clock. [Average](geometry/Average.md) uses a
  smoothed label with a lower bound on the limit inferior before
  averaging over depths. All three estimates include cycles.
* [Progressions](independent/Progressions.md) transfers the
  characteristic-three independence result to arithmetic slices,
  subject to the written inputs there. [Lattice](intersections/Lattice.md)
  and [Determinants](intersections/Determinants.md) bound affine
  constraints and low rank at separated dates, conditional on the
  stated prior arguments. A forced constraint is still missing.
