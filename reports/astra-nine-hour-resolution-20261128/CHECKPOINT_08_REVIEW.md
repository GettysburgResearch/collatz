# Eighth checkpoint: finite carry codes, ordinary strata and entropy

**28 November 2026. The nine-hour pass remains active until 21:33:06 UTC.**
Collatz has not been proved. This checkpoint saves the following reviewed
arguments and the retired scalar-polynomial experiment. The three Astra
6.2 Ultra agents continue pursuing global closure.

## A finite code for the entire outgoing carry stream

Source `a0d7045b49b2711a80c9bf68acde5403a83df40a`,
`arithmetic/DUAL_FINITE_CARRY_CODE.md` and its checker.

At a fixed rational-base orbit cut, the complete stream of outgoing carries
at future even dates is a finite redundant binary expansion of the original
ordinary integer. Its length differs by at most one from binary bitlength.
The first m carries depend on only the first m(m+1)/2 binary source digits.
The coordinator reconstructed the shielding argument: h newly appended
ones fix the incoming carry for the next h even rows, so a capped parity
inspection suffices even when the next actual even date is far away.

This gives a continuous embedding of the binary integers into ternary digit
streams, with the digit sum as left inverse. Exactly the ordinary
nonnegative integers have eventually zero codes. Exactly the ordinary
negative integers have codes eventually one or eventually two. The latter
classification follows from normalization to the eventually-one ordinary
binary expansion; it is not a statistical assertion about random codes.

The coordinator recomputed the vertical column identity
`d_j+3*c_j=2*u_j+2*d_(j+1)`. At the finite end, the only odd-step transitions
are top 1 to top 2 at the same length, top 2 to top 1 with one extra digit,
and top 1 to top 1 with one extra digit and a forced zero immediately below
it. In particular length-preserving odd events are isolated among odd
dates. The exact leading-event count is valid along the actual orbit.
Its asymptotic escape frequency does not bound the total event budget.

The exact checker was replayed locally on all 8,193 stated starting values.
Finite precision, full columns and top transitions passed. The enumerated
prefix counts through length eight are 2, 4, 10, 24, 57, 131, 300 and 673.
These finite checks support the implementation; the all-time statement
rests on the written identities. No Lean result is claimed.

## Every local fibre over a fixed ordinary rank

Source `906f4be95a551eba2f3822d2926d421c7b167b42`,
`wild/SCATTERED_RANK_FIBRES.md`.

The real Cantor--Bendixson classification was already present in the
repository's pointed-spectrum and graded-correction packets. The corrected
note credits those sources explicitly. The additional statement identifies
the joint binary and ternary source fibres over each real stratum, including
isolated nonunit leaves at the starting rank.

At an isolated rank-b real point, the local fibre is its actual source.
Above a unit at rank b+k, it is `D_(<=k) x Z_3`, where D_j is the negative
rational binary set first reaching zero after j odd departures. Above the
limiting real coordinate one, it is all `Z_2^units x Z_3`.

For the upper inclusion the coordinator checked the first divergent odd
valuation in a fixed-length path to a constant ordinary endpoint. It forces
the binary source to have a finite itinerary to zero. For the lower
inclusion a large inverse exponent can simultaneously approach that binary
itinerary and realize any prescribed ternary cylinder: two generates the
units modulo every power of three. Positivity follows by taking the
exponent large. The required intermediate divisibilities follow by reducing
the full inverse numerator at successive powers of three. A diagonal
argument supplies the full terminal fibre.

These are restrictions on a hypothetical escaping component. Fixed-rank
countable scattered sets can have nonatomic limits as the starting rank
tends to negative infinity. No contradiction with the earlier singular
correction laws is claimed.

## A physical-source reconstruction of the closed null sets

Source `57f667fd7f863e74dc75e2b15990c0e4d6dc1318`,
`arithmetic/CLOSED_NULL_CORRECTION_SETS.md`.

Closed nullity at a fixed target, on a whole escaping component, and for all
simple finite segments are prior repository conclusions. The packet now
attributes them to the exact retained sources. Its distinct proof choice
uses actual bounded-intercept predecessor floors and sums of translated
natural first-minimum laws. It avoids a separate fixed-target inverse-path
disintegration in this reconstruction.

The coordinator checked the finite translated mixture at a fixed target.
Partition sources by their eventual minimum and whether it occurs before
the target; only finitely many translations are needed. Closed-set weak
convergence then dominates the source density. At each high ordinary edge,
nearby source mass is bounded below on the scale of the edge length. A
nonunit edge uses its unit sibling 4x+1. Lebesgue differentiation of the
singular dominating measure makes the number of crossings finite at almost
every real level. Such a level in the closed support would then be an
endpoint of a complementary interval, apart from a null set.

For the whole component, the summable mixture is formed from entire
minimum cells first. The argument does not interchange a moving target
with a natural-density limit. For all simple segments, split at one of
finitely many low sites; uniform packing makes segments staying high have
small total correction. This recovers the prior universal compact null
set. A singular measure on a compact null set can have Lebesgue-containing
tangents at an exceptional endpoint, so the endpoint lower bounds in the
earlier packet do not contradict it.

The outside singular-law, predecessor-floor and packing inputs remain
explicit dependencies. They were not formally rebuilt here.

## A quantitative ordinary height--entropy restriction

Source `e63f333`, `analysis/SPARSE_ORBIT_ENTROPY.md`.

For an empirical parity limit mu of a simple ordinary orbit and every C>0,
its metric entropy is at least `(log 2)/C` times the upper time fraction of
states at most `N^C`, along the same averaging subsequence. The coordinator
reconstructed both limit steps. A parity word of length just above
`C log_2 N` distinguishes all selected ordinary states by their binary
residues. Conditioning gives the entropy lower bound. Partitioning into
fixed-length blocks, with their shifted empirical distributions differing
by `O(log N/N)`, passes that bound to the entropy of the limiting measure.

In particular a polynomially bounded escaping orbit would have only
positive-entropy empirical limits. A zero-entropy limit would put a
density-one fraction of visited states above every fixed polynomial height
range along that subsequence. Polynomial height of the last state also
forces the critical odd bias `log_3 2` by the ordinary affine identity.
These statements do not force fair parity. The cited outside binary-window
rigidity paper explicitly allows Lebesgue window laws at other parity
biases. The positive-entropy consequence is a written counting argument,
not a complete escape exclusion.

## Recurrent component networks and the scope of correctors

Source `1bcc0be`, `analysis/RECURRENT_COMPONENT_CURRENT.md`.

The conductance `w(n)/H(n)` on an escaping component is recurrent whenever
the weights are positive and bounded above. The coordinator checked the
disjoint cuts at ordinary thresholds `4^j`: crossing edges have sources
between approximately `2R/3` and `2R`, hence uniformly bounded total cut
conductance. The energy lower bound on these cuts diverges.

A sublinear corrector c makes `(n+c(n))/H(n)` bounded and nonconstant.
A global one-sided arithmetic current inequality would make it subharmonic
or superharmonic, contradicting recurrence. The exact current is
`J(n)=w(n)*((c(Tn)+b_n)/r_n-c(n))`; subharmonicity has the sign
`J>=L_2 J`, with weights 1/4 and 9/4 in L_2.

The same packet rules out a family of global correctors, rather than
claiming to construct one. For weights bounded above and away from zero,
growth `O(n^beta)` with `beta<1-log_3 2` cannot satisfy either inequality,
even away from a finite set with finite forward saturation. The coordinator
checked the absolutely summable first-hit Green argument forcing a
one-sign current, the separate cycle argument, and the telescoping test on
`2^t*(2^k-1)` with `t=floor(k log_2(3/2))`. This scope leaves near-linear
corrections and nonuniform weights open. No full certificate is supplied.

## The scalar nonlinear experiment is closed

The coordinator's new scalar polynomial checker and search driver are in
`nonlinear/`. Two bounded nonlinear searches reported UNSAT. Neither UNSAT
response was independently certified or used to infer an unrestricted
theorem. A third run omitting the odd boundary produced an exact affine
control; both the retained DIMACS assignment and the independent polynomial
comparisons passed. On replay the checker rejected that artifact by default
and rejected an altered coefficient. The receipt contains the complete
accepted control, parameters and hashes.

Source `509240c`, `analysis/UNIVARIATE_POLYNOMIAL_SELECTORS.md`, explains why
this whole scalar architecture cannot be a full certificate. Constant digit
updates would reset an unbounded recurring-selector score. Once all binary
degrees are at least one and some degree exceeds one, two logarithms turn
composition growth into an additive degree statistic. The coordinator
checked the positive ordinary lift of Wren's outside normal positive-drift
point, including the exact uniform low endpoint block and the vanishing
total-variation error for its high block. The endpoint degree sum then
exceeds the source sum on actual positive integer pairs, contradicting weak
descent. The affine case reduces to the already cited natural-automaton
theorem. The argument does not address interacting multivariate maps.

Outside normality and the earlier outsider-reported Lean automaton theorem
remain dependencies. No new Lean compilation occurred in this checkpoint.
Repository validation checks structure and receipts, not these infinite
mathematical arguments.
