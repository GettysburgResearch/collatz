# Arithmetic of ordinary Collatz trajectories

**Open.** We seek to prove that every positive integer reaches 1 under
\(T(2n)=n,\ T(2n+1)=3n+2\), or to exhibit a counterexample.
For the analysis on odd states we write \(2^{a_i}x_{i+1}=3x_i+1\)
with \(a_i\ge1\) and \(x_i\) odd. The initial commit on main is
`ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`.

[Moving marks](marks/MARKS.md) applies the new moving binary form
inequality to ordinary integer orbits. It gives a conditional bound
on the total logarithmic height of states with a large repeated
prime factor contribution. It also restricts the small multiplicative
relations between numbers in one piece of an orbit. The input is
a named preprint theorem. The proof here is written mathematics.

[Source checks](SOURCES.md) records the starting branches, interrupted
work located there and external manuscript versions. No new results
in this packet have undergone independent project review.

[The undirected graph](marks/BALL.md) extends the constraint to
all paths near one integer. A second argument gives strict
descent if a pair of states has sufficiently small combined
radical within any constant multiple of the starting bit length.
Lean checks the integer inequalities. The number theoretic inputs
and the requirement to find such a pair remain explicit.

[High differences on cycles](curvature/DIFFERENCE.md) gives a
small integer whose residues over time separate ranks up to
logarithmic ambiguity on a proposed cycle confined to a factor
of four. This uses the strict order argument in PR 229.

[Adaptive probes](adaptive/CAUSAL.md) proposes zero entropy of the
binary words read out from invariant colorings by arbitrary fixed
schedules of finite-state gates with affine floor probes. This
argument uses forward normality from PR 230, a counted fusion input
and Host's theorem. Two Lean files check the finite identities.

[Stationary peaks](law/PEAKS.md) proposes a single random process
that detects both cycles and unbounded counterexamples through
individual atoms of its stationary law. Ruling out those atoms is
open. The proof of the equivalence here is written.

[The full logarithmic scale](marks/GRID.md) uses the Vojta preprint
to handle any prescribed radius coefficient and a moving pool of
primes. Its grid argument treats coincident clocks. The other test
uses a binary cancellation condition for prescribed stretches. Lean
checks both algebraic steps.

[Reciprocal.lean](law/Reciprocal.lean) proves the uniform bound 134
on the sum of reciprocals on every finite nonrepeating orbit segment
whose start has an injective infinite orbit. [Peaks.lean](law/Peaks.lean)
proves the deterministic likelihood criterion in the stationary
argument. The probability and limit arguments for the law are written.

[Atom.lean](law/Atom.lean) proves the finite peak certificate,
including the comparison against other labels. [Proof notes](law/PROOFS.md)
give the exact scope of the three modules on the stationary law.

## Replaying this packet

Use Lean 4.36.0 with Mathlib at
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Put Lean on PATH
and Mathlib and its built dependencies on LEAN_PATH. From this
directory run `python -X utf8 -B replay.py`. The script compiles
the local modules in new temporary directories, with warnings as
errors. It reports the printed axiom dependencies and runs the
listed finite checks. The set permitted in the printed results
is `propext`, `Classical.choice`, `Quot.sound`. These tests do
not cover the written proofs or the cited manuscripts.

[Three-term identities](curvature/TRIPLE_ENERGY.md) proves a lower
bound for the number of representations of a sum of three folded
trajectories over a common logarithmic window. It allows sparse
departures from the fourfold range. The finite energy inequality
and exponent comparisons have Lean proofs. The written application
to cycles uses the cited logarithm estimate.

[Sliding affine numerators](marks/SLIDING.md) treats arbitrary
bounded words of odd-step exponents. Under the Vojta and moving
binary form results, only boundedly many blocks of any one
chosen length can have a repeated prime contribution exponential
in the length of the whole word. More generally both ends can
advance independently. The proof uses the elementary
[corner coefficient argument](marks/CORNERS.md). It allows
nested exceptional intervals and does not exclude cycles.

[Interpolation at fourteen sets of offsets](curvature/SPARSE_PACKETS.md)
uses residue classes of allowed pair differences. It strengthens the
entropy lower bound of PR 234 to log₂(3)/42 under the same
irrationality exponent input. The entropy proof is written, with
finite checks of the offsets and local residue obstruction.

[All long intervals](marks/POWERS.md) includes nested intervals
when the radical is at most the numerator to a power strictly below
two thirds. In particular at most O(N/M) intervals of length at least
M in a bounded word of length N have a perfect power as their affine
numerator. [The rational-point argument](marks/RATIONAL.md) reduces
the deep input for both moving-end results to Theorem A of the
Vojta preprint over the rationals. Lean verifies the last
divisibility and order implications.

[Two Poisson limits](law/ANGLES.md) separates positive divergence
from failures of convergence using random dyadic angles at two radii.
The negative inputs contribute a known constant in both cases. The
remaining expectation is unknown. The finite replay compares
residue enumeration to direct signed trajectories.

[Distinct affine endpoints](adaptive/RANK.md) counts binary words
whose prefixes yield many different maps of a common unknown seed.
Its proposed sharp exponent uses the inputs in Adaptive probes.
The concatenation and the matching lower bound are verified in Lean.

[Sharpness at two thirds](marks/SHARP.md) exhibits arbitrarily many
nested intervals at the boundary exponent on finite positive odd
trajectories of spread below eight. The launch is allowed to grow.
The proof of the construction does not use the Vojta hypothesis.

## Counting all exceptional intervals under bounded discrepancy

[Two clocks](marks/TWO_CLOCKS.md) eliminates mixed powers from a
family of nested tangencies. [Shadows](marks/SHADOWS.md) then gives
two rational orbits with one fixed integer product. [Products](marks/PRODUCTS.md)
bounds the number of products of their numerators using a common
denominator in the marked product argument. [Missing binary residues](marks/POROSITY.md)
gives a power saving for **any** fixed fractional loss in the radical
of a long affine numerator. This last count assumes the rational-point
case of Theorem A of the Vojta manuscript. The product set lower bound
for rational odd trajectories with bounded valuations is unconditional.

[Linear synchronization](linear/LINEAR.md) proves the proposed
linear-length bound on the number of **chosen** bits needed to merge
a whole finite rectangle of affine starts, simultaneously for every
completion. [Rational translations](linear/TRANSLATIONS.md) then
allows a single perturbation of all starts in an exponential interval
to send them to a prescribed target. The perturbation has a growing
power of three as denominator.

[Prescribed lags](law/ROTATION.md) requires a ninefold ascent within
a short relative time window on any subquadratic escape.
[Cubic returns](marks/CUBIC_BAND.md) excludes repeated pairs
satisfying the cubic tangency equation under a fourfold bound on
the multipliers. Both use ordinary odd departures. Lean checks
the threshold argument and the final cubic inequalities respectively.

[Ordinary intervals](linear/ORDINARY.md) combines the linear
synchronization with three inputs from PR 231. It gives a proposed
power-width interval of **ordinary integer** predecessors of every
small target prime to three, with a common first visit time and
number of odd steps. In fact it supplies many disjoint such
intervals. Any failure of convergence would therefore persist over
whole intervals of this width. It remains open here how to rule
out those intervals.

[Growth on the ternary tree](marks/TRIT_GROWTH.md) sharpens the
count when the ratio of the largest to smallest linear multiplier
is at most four. If rad(C) ≤ C^(3/4−ε), the proposed bound is
O(N^0.730423) for intervals occupying a fixed fraction of the word.
It uses the same rational Vojta hypothesis and the cubic return
obstruction, with no sharp irrationality exponent assumption.

[Exact finite controls](linear/CHECKS.md) gives a Lean proof of
one common translation for an arbitrary finite list of signed
integer inputs, a prescribed initial length and any sufficiently
large denominator exponent. The linear upper bound for the
whole growing rectangle of inputs remains a written result.

[Almost disjoint prime factors](marks/SEPARATION.md) bounds the
number of pairs with large gcd on an ordinary odd segment of
logarithmic length. The square-root threshold holds by the
classical Subspace Theorem. With the Vojta input the threshold
on bounded-spread segments is any positive power of the minimum.
After bounded deletion, every selection of a fixed number of
states then has private primes of exponent one for each member.

[Unconditional interpolation](marks/INTERPOLATION.md) removes
the Vojta hypothesis from the large-gcd count and gives a lower
bound for the logarithmic height of every multiplicative
combination of a fixed number of surviving states. The argument
works for arbitrarily large signed exponents. The stronger
private-prime assertion still uses the preprint.

[Curves](marks/CURVES.md) combines binary residue counting on
an orbit with two p-adic parametrization theorems. A nonlinear
plane curve of degree d has exponent at most \(0.52225/d\)
up to an arbitrarily small margin for the stated restricted
first coordinates. [Remote pairs](marks/REMOTE.md) combines
this with PR 237's Wedge estimate and integer interpolation.
Outside a common exceptional set of dates, every two logarithmic
windows of a cycle, arbitrarily far apart, have boundedly many
pairs of distinct states with gcd at least any prescribed power
of the minimum. The deletion cost includes all large visits
and an \(X^{1/3-0.0001}\) term. See the precise quantifiers
and inputs there.

[The order on an escaping component](law/COMPONENT.md) assigns
a real coordinate to every odd trit unit in the component. The
successive derived sets of the resulting compact ordered set
correspond to successive integer grades. [Ordered](law/Ordered.lean)
checks the topology under explicit assumptions and the arithmetic
at changes of minimizing states.
