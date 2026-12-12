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
