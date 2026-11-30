# Fifth coordinator reconstruction: finite boundary obstructions and wider physical fusion

This is an intermediate checkpoint of the active nine-hour pass. The
results below constrain an ordinary counterexample but do not exclude
every possible counterexample. No additional infinite theorem is claimed
as Lean verified at this checkpoint.

## Provenance and verification

| Explorer development commit | Contribution | Coordinator review |
|---|---|---|
| C, `b73846159f940a99e0f5d6952ad0a8566e480e28`, link repair `6b55195822497b3d98ac5a27289b0aafe4714079` | First-minimum phase decodes an unknown integer clock; exact variation separation of clock profiles | Full written reconstruction, including the common full-measure carrier and the signed derivative formula |
| C, `06d0ece36c573848a98408ebb3afc3427b486e9d` | Nonexceptional rational persistent cut forces positive rational escape; complete finite period exclusions | Full written reconstruction; independent exhaustive Fraction verifier rerun on all 745 classes and 1,490 controls |
| C, `efaed23ece81a517aa33d31fc8f58b1095dde709` | Uniform finite forbidden repetition after every ordinary prefix | Full written reconstruction; all sixteen concrete fusion cylinders and the resulting repetition bound rerun |
| A, `a26af4f13110cc72076ab544874ed0532af2f3b9` | Central grade ties fuse throughout a linear initial grade range | Full written reconstruction; exact rational-center and pruning checks rerun in normal and optimized Python |

These are local provenance identifiers; the delivered files identify the
published content. The [execution receipt](COORDINATOR_CHECKPOINT_05_REPLAY.json)
records source hashes, actual commands, results, and comparison with the
stored finite reports. The cumulative formal count remains 35 freshly
compiled finite roots with their printed standard axiom lists, plus the
separate finite corner cover with its previously disclosed native
evaluation axiom.

## An arbitrary integer clock remains recoverable

The [wandering phase note](../../research/astra-unbounded-20261130/explorer_c/WANDERING_CLOCK_PHASE_AND_PROFILE_INVERSION.md)
strengthens the preceding ordinary-ray decoding theorem. It uses the
natural law of a first visit to the global minimum, with the actual
deterministic future attached. On that full path the root is the unique
first occurrence of the global minimum, even when the future is cyclic.

Suppose two residuals differ by a factor `2^u 3^v`. The earlier calibrated
joining theorem aligns the two paths after passing to nonperiodic outward
entrances. Restoring their finite suffixes aligns their complete paths.
Their global minima must agree, and their first occurrences must agree.
Thus the raw shift is zero; the aligned odd count at that root then makes
the ternary shift zero as well. This checks the point at which mere
eventual coalescence would have been insufficient.

Equality of two phases after unknown integer rotations gives just such
a calibration. Consequently the countable family of rotated minimum-cell
phase laws is pairwise mutually singular. A disintegration of a product
law assigning positive mass to every integer clock gives one Borel
inverse outside one null set; intersecting over the countably many
rotations makes the inverse valid for a clock that depends on the ray.
The required marginal absolute continuity is retained explicitly.

The proof also constructs a carrier whose integer rotations are genuinely
disjoint. Its rotation saturation is Haar null, but carries an invariant
sigma-finite measure assigning infinite mass to every nonempty open arc.
This is a concrete reason that a singular, full-dimensional phase law
and an irrational rotation need not contradict each other.

For the observable clock profiles, the preexisting distributional
derivative formula has an absolutely continuous term and a phase-measure
term. The latter measures are now mutually singular across all clocks
and minimum cells. Therefore the variation of the derivative of an
arbitrary absolutely summable linear combination is exactly

`log(2) * L1_norm(profile) + P*log(2) * sum(abs(coefficients))`.

The coordinator checked that the two terms are mutually singular and
that uniform convergence of the profile series justifies the signed
formula. A near-return of the irrational clock rotation keeps the exact
phase probabilities at total variation distance one, while the usual
profile probabilities approach one another at first order
`log(2) * distance_to_period`. The standard bounded-variation translation
argument supplies both the upper and lower asymptotic estimates.

This theorem remains conditional on the explicitly named written inputs
of the earlier calibrated-ray theorem, including the external clock
limit law. It is compatible with every positive integer converging to
one and does not itself eliminate a nonstandard minimum cell.

## A rational boundary creates two actual integer towers

For any genuine binary coloring of positive integers invariant under
the shortcut map, an unlike edge has exactly one unlike dyadic child
with the same orientation. Following those children gives a real
address. The [rational-cut theorem](../../research/astra-unbounded-20261130/explorer_c/RATIONAL_PERSISTENT_CUTS_FORCE_RATIONAL_ESCAPE.md)
starts with a rational address `p/q`, with its binary denominator removed.
It does not assign an ordinary color to a signed rational control.

At each admissible binary depth, both bracket endpoints are positive
integers. Each has a rational control `c` at binary distance divisible
by `2^n`, so the first `n` genuine branches agree and its actual endpoint
is exactly `3^Q p/q + T^n(c)`. If a control on each side reaches a
nonzero rational cycle, two residue-preserving time strides can be
multiplied by the opposite cycle's odd count. The resulting two towers
advance by exactly the same positive number of odd steps per index.
Their terminal states are therefore `X_k` and `3^d X_k + D`, where
`d >= 0` and `D` is an integer. The two physical states have opposite
colors. The different raw clocks and possibly different signed cycles
have not been silently identified.

On even tower indices, the power of three traverses every finite binary
cylinder inside one fixed open binary coset. The elementary valuation
identity for successive squarings gives both this assertion and the
finite period at each binary depth. Every such coset contains a finite
counted merger cylinder for the fixed integral pair. This contradicts
the opposite colors at two actual positive integers.

**Priority correction after checkpoint 6.** The entire two-control
application, including different cycle clocks and deterministic binary
subballs, already appears in [PR182, PERIODIC_BOUNDARIES](https://github.com/GettysburgResearch/collatz/blob/4f226f3b278ffe4559110a6ca952ff4a7c56ceba/research/high-variance-closure-20261124/ordinary-arithmetic/PERIODIC_BOUNDARIES.md).
The present proof is an independent reconstruction of that mechanism.
The merger-cylinder construction and its linear length bound also have
the external source [Weaver 81, Theorem 1](https://rstation.ai/problems/collatz/papers/81).
The coordinator opened that primary paper and reconstructed its
transition and finite residue realization argument. No outside Lean
verification is asserted for that input.

If `q` has a prime factor other than three, a control cannot reach zero:
only factors of three can disappear from its reduced odd denominator.
A bounded orbit in the fixed rational lattice must eventually cycle.
Hence failure of the two-cycle construction forces every control on
one entire side to be nonperiodic. Such a lattice orbit leaves each
bounded interval permanently. A negative initial control lies in
`(-1,0)` and remains in that interval while nonpositive; therefore it
must eventually become positive and tend to positive infinity. This
establishes an actual auxiliary rational escape, without assuming any
rational boundedness conjecture.

The prior forbidden-factor language excludes pure powers `3^a` in the
denominator when `a >= 2`: the binary residue orbit contains one and
would create a fractional part below one quarter. Denominators one and
three remain, because a control on one side reaches zero and supplies
no positive odd-count stride. An irrational address also remains
possible. Neither exception is suppressed in the statement.

The finite certificate independently avoids any rational boundedness
assumption. Its verifier regenerates all primitive pair necklaces by
brute-force binary words and checks the exact reduced fractions. It
then replays each claimed cycle using signed `Fraction` arithmetic,
including first cycle entry, first return, and odd count. All 745
primitive classes through raw period 24 passed. There are 1,490 rational
controls, with maximum first entry 1,589 and maximum cycle period 5,698.
The coverage is of the periodic words allowed by the previously proved
language, not of all infinite binary words. A later history audit found
[the earlier period-36 census](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md),
which reports 31,040 exclusions among 31,041 primitive paired necklaces,
leaving the denominator-three class. Its proof also gives the full-side
positive rational-escape alternative. The current two-cycle certificates
are independent checks inside that earlier exclusion range; they do not
extend the range. That earlier larger computation was not replayed in
this checkpoint.

## The exclusion is uniform after an arbitrary ordinary prefix

The [bounded repetition theorem](../../research/astra-unbounded-20261130/explorer_c/BOUNDED_PERIODIC_SHADOWS_ON_ACTUAL_ADDRESSES.md)
is stronger than exclusion of an exactly periodic address. This
strengthening, the mismatching-prefix device, and the shift-closure
consequence are also already in the cited PR182 proof. For a
bilaterally certified period `W`, it constructs a finite forbidden
factor `e W^K`, where `e` is opposite to the final bit of `W`.

After the bit `e`, the current lower integer endpoint `m` has parity
`e`. If `a/q` is the repeating fractional value of `W`, the continued
rational center is `p/q = m + a/q`. Its numerator is odd: reduction
uses an odd common divisor, so the parity of `a` is still the final
bit of `W`. This is the decisive uniformity fact. It removes the
otherwise unbounded `v_2(p)` from the depth of the tower's binary coset.

All remaining control data depend on `W`, not on the earlier digits.
Choose one merger cylinder in each of the finitely many cosets, and
let `H` be the maximum of their depths. The binary period of the tower
then bounds the index at which the required cylinder is reached,
uniformly over every ordinary prefix. Only the two bracket dates must
fall inside the repeated block. Their later merger suffix can be
arbitrarily far beyond the block, because invariance already carries
the two opposing colors along their actual trajectories.

For `W=1011`, the two calibrated towers are `X` and `9X+2`. The initial
coset depth is five; sixteen independently replayed cylinders cover
all even residues modulo 32, with depth at most 19. The largest required
power index is 16,383 and the largest bracket date is 1,179,580. Thus
294,895 complete repetitions suffice for this particular untuned
finite obstruction. PR182 already gives the stronger bound 9,209 for
this same word. The present sixteen-cylinder computation is an
alternative weaker certificate. The complete 745-necklace finite census
is separately retained with its exact checked coverage.

Extending a periodic match backwards either finds a mismatching bit,
where the uniform obstruction applies, or reaches the beginning of the
address. The latter initial match is finite unless the whole address
is eventually periodic, already excluded. Consequently the shift-orbit
closure of any one actual address omits every certified periodic orbit.
Uniformly recurrent aperiodic words still survive this conclusion.

## Localizing a whole linear range before a central grade tie

The [linear grade-tie theorem](../../research/astra-unbounded-20261130/explorer_a/LOCALIZED_LINEAR_GRADE_TIES.md)
allows all integral arms with initial grade `|g| <= h` and offset
`|d| <= exp(kappa*h)`, where `h=floor(10^-4 log B)` at an actual first
landing below `B` and `kappa` is a sufficiently small absolute constant.
Every arm tying the native grade in the middle third then joins by
date `h`, outside probability `O_epsilon(h^(-1/2+epsilon))`.

Conditioning on the required ternary residue gives integral affine
slopes in the fresh binary variable. A common rational translation
removes the large exposed residue from the real offsets. The resulting
recurrence retains odd slopes and unit spacing within each equal-grade
class. Burning `h/16` dates therefore reduces the expected combined
count and fractional offset energy to `O(h)`, even though the original
family has exponentially many possible offsets.

Conditional on that prefix, each surviving representative separately
has fair future parity words. A maximal binomial estimate, summed over
their expected number, shows that any possible later tie must originate
within `O(sqrt(h log h))` of the native grade at the pruning date.
Pruning by that already observed grade is measurable at the prefix.
All subsequent estimates are applied without conditioning on whether
the future binomial bound happened to hold; its failure is paid
separately. This avoids a hidden selection of fresh future bits.

A logarithmic reburn erases the retained family's old energy. Adjacent
pair absorption then leaves only `O(sqrt(log h))` representatives in
expectation by date `h/4`. The original energy bound controls every
later relevant offset by `h^12` outside a summable error. At each
representative's first central tie, its coefficient agrees exactly
with the native coefficient. The remaining scalar merger estimate,
using a sufficiently small fractional moment exponent, gives the
claimed probability after summing over delegates.

The coordinator checked the passage budgets explicitly. The exposed
binary and ternary moduli fit inside `B^0.16`; the physical positive
arms stay above the next cut during the tested suffix. Thus the
previous actual first-passage transport applies, including the
fixed-root density factor for natural inverse rays. Summing on a
geometric logarithmic tower gives the stated almost-sure eventual
conclusion. No independence between arms, ties, or tower levels is
assumed.

The finite replay checked 193,126 rational-center offset updates and
35,278 representatives with a later tie, across 927 prefix experiments.
Normal and optimized Python outputs agree. The probability theorem
still uses the earlier source-qualified scalar synchronization and
ordinary passage results. A specified high-grade comparison need not
ever tie, and the absolute inverse depth on an escaping component is
much larger than the short suffix budget. That remaining difference is
explicit in the new note.
