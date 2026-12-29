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
