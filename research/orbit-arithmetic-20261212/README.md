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
