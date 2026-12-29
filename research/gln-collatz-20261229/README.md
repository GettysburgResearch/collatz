# Geometric codes, parity and integer returns

**PROPOSED and OPEN · 29 December 2026.** Exploration on the shortcut map
$T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. The conjecture for
all positive integers remains open. No theorem announced by
[constantterm/gln](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451)
is assumed here. The source reading uses that exact revision. Our
starting Collatz revision is `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`.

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
