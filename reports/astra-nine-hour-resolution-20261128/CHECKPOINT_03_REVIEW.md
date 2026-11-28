# Third checkpoint: global minima, certified replacements, and boundary energy

**28 November 2026. The nine-hour pass remains active until 21:33:06 UTC.**
This checkpoint preserves additional written deductions and their review. It
does not assert that the Collatz conjecture has been resolved. Paths below are
relative to `research/astra-nine-hour-resolution-20261128/`.

## Complete inverse comparisons and rank minima

Sources `9a9079e5e6bd5b8882c79aa04171ea9e05935979` and
`1c5f897e906278151bef5e25918f94d3a4d893ac`,
`wild/MIXED_GAIN_RAYS.md` and `wild/RANKWISE_MINIMA.md`.

The coordinator reconstructed attainment of the complete inverse gain: a
candidate of gain at least one starts at an integer no larger than the target;
each nonperiodic source has at most one visit, and extra positive-cycle laps
only lower the gain. A minimum corrected-height source attains this maximum
at every forward date. Conversely, an all-date maximizing ray cannot repeat
a positive cycle. The finite half-source switch at the first even block keeps
the common endpoint, clock difference, odd counts, and multiplier one half.

The compact examples `(-1,0)` and `(-1,1)` were checked in their stated
binary/ternary product, rather than identified with ordinary sources. Clearing
the binary denominators in the first reversed prefix produces a nonnegative
ordinary ternary coordinate. The two special ordinary terminal values then
exclude a contracting mixed walk. Their finite CRT copies establish the
claimed limitation of independent local covers, not an ordinary escape.

For rank minima, unique powers of two and three give well-defined signed
coordinates on an escaping component. Odd sources have same-rank siblings
`4n+1`; an odd source with valuation at least three has the smaller same-rank
sibling `(n-1)/4`. Taking the least admissible inverse exponent in each unit
residue gives the exact three-residue recursion and increments between one
and four. Finiteness of ordinary integers below a fixed height makes the
minimum heights tend to infinity in both rank directions under escape.

The fixed-rank residue construction retains both the full ternary congruence
and the exact division total. An integral inverse word at a positive odd
target has positive odd intermediate sources, so positivity does not require
the target to exceed the external intercept cutoff. The central-row input
therefore gives actual sources, the stated common grade, and a linear cost in
ternary precision. These facts do not force a contradictory average rank
increment.

**Verdict:** reconstructed written statements, with the stated outside
fixed-total and orbit-packing inputs. The global contracting-walk construction
and incompatible-tail estimate are still being pursued.

## Certified smaller-neighbor dynamics

Source `a823963239108802dbd5ba4a7ae255b1cc19a70c`,
`analysis/CERTIFIED_HALVING.md`, H1–H2 and the final quotient description.

The exact identity `T^(t-1) S_t = T^t` holds on every branch. Counted fusion,
not merely endpoint coincidence, proves the identity for odd replacements.
Deleting its first bit or comparing affine slopes gives the branch-count
telescope. Its discrepancy from the original odd count is at most `t-1`.
Finite fibers of `T^(t-1)` give the boundedness equivalence on positive
integers; one remains exceptional, so replacement never creates zero.

The invariant binary laws exist by compactness and Cesaro averaging. Since
each exceptional set is clopen, their limiting concentration on the decreasing
intersection follows with the displayed direction of inequality. Haar's
one-half visit frequency and the exceptional set's small Haar size are
different measures. No invariant-law refresh is inferred from the latter.

The all-lookahead quotient uses genuine counted-equivalent sources. Its
columns are precisely upward dyadic rays of corrected heights, with a finite
minimum at each grade. This agrees with the independent rankwise minimum
description above. Neither description establishes bounded successive minima.

**Verdict:** reconstructed exact recoding and measure statements. The team
continues with variable choices and the ordinary spatial renormalization law.

## Harmonic boundary criterion

Coordinator source `6aacc728324a942f1d9e580c7280e3fd73b40f59`,
`HARMONIC_BOUNDARY_CLOSURE.md`.

The analytic agent independently checked the complete argument: finite
harmonic adjacent variation gives summable local L1 differences of dyadic
rescalings; exact doubling and the three-cell calculation give both dilation
invariances of the limit. Irrational-rotation ergodicity makes that Boolean
limit constant. Partial-shell control gives a natural mean zero or one, and
positive predecessor density gives pointwise constancy. The further reduction
to the even adjacent edges follows from a directly checked variation
recurrence.

**Priority correction:** Paper 212 v1, “Density from dyadic siblings,” already
proves this criterion (also with finitely many exceptional edges). PR217 at
`3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf`,
`research/astra-collision-factor-bridge-20261128/collision/DYADIC_BOUNDARY_ZERO_ONE.md`,
already gives the harmonic form and even-edge equivalence. This checkpoint
independently reconstructed a prior theorem; it did not produce a new closure
criterion. The exact links are in the mathematical note.

**Verdict:** a reviewed prior sufficient criterion for full closure, with the
outside positive-density input explicitly named. No finite-energy estimate
for the actual basin, and no improvement of generic merger tails, is claimed.

## Real scaling retained in the conformal model

Source `00017612c6bf843a90b3c04564b5157bd8ae1f22`,
`arithmetic/REAL_SCALED_CONFORMAL_COMPONENT.md` and its exact checker.

The coordinator reconstructed the branch toll, conditional Haar tree sum,
and summability of the side trees. The latter uses disjoint ordinary ancestor
trees for the reflected minus map and reciprocal packing on distinct states.
For `1 < kappa < 2` the averaged generation factor is strictly below one.
The same finite graph supports the stated nonnegative exponential tilts.

The simultaneous integer copies use one common CRT-compatible scale. Its
binary valuation and chosen exponent make the distinguished source rise for
the prescribed number of steps and then reach one. Every fixed copied edge
is exact, and positivity holds eventually on each finite collection. The
stopped corrected-height formula yields the displayed weight limit. It is
not the infinite escaping product on the terminating copies.

The exact checker was independently run and exited zero: **480 positive
vertex copies, 468 exact odd edges, twelve configurations**, with a largest
integer of **230,128 bits**. These checks support finite identities; the
almost-everywhere measure assertion is the written summation proof.

**Verdict:** reconstructed completed-space theorem and finite ordinary-copy
construction. It explains why the active work must retain a global ordinary
constraint. No new variants of this local model are a current research goal.

## Outside-work attribution and formal status

The spatial-envelope paper now cites Sultanow's *Same Shadows, Different
Forests*, v3, for the pre-existing raw spatial-potential lower bounds and the
implication from a matching global upper bound to boundedness. The present
shell statement has a different canonical weight and adds individual escaping
components; it is not presented as the first spatial-upper-bound criterion.
The documentation source is `1d5c658444460d28be2c67639b8ecbcbed3decdf`.

No new Lean compilation is claimed in this checkpoint. Outside formal inputs
remain outsider-reported where stated; the new arguments here are written
proofs and exact finite replays. Repository validation checks the complete
tracked checkout and frozen record, not these mathematical conclusions.
