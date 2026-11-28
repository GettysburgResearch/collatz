# Ninth checkpoint: native windows and exact carrier synchronization

**28 November 2026. The nine-hour pass remains active until 21:33:06 UTC.**
No complete proof has been obtained. This checkpoint preserves the latest
reviewed mathematics while all three agents continue global proof work.

## Native phase windows and the location of macroscopic trace

Sources `864dd89`, `ceb1c58`, and corrected `e773a45`,
`wild/NATIVE_HEIGHT_PHASE_WINDOWS.md`.

The earlier repository already contains bounded-gap simultaneous phase
windows and finite source-cylinder lifting. The new note applies that
topological argument to the actual unshortened ordinary forward path and
to a specified backward path with infinitely many odd inverses, where
gaps need not be bounded. It supplies an explicit logarithmic forward
or backward horizon and retains the limiting correction on the chosen
end. The restriction to infinitely many odd inverses is necessary:
a pure backward doubling ray keeps its odd core fixed.

The coordinator reconstructed the compactness argument on the product of
the additive and leading-bit circles. Avoidance of a fixed open rectangle
under commuting doubling and tripling maps forces the first-coordinate
projection to be finite. This uses Furstenberg's outside closed-set
theorem, bounded entrance times for an irrational rotation, Baire's
theorem, and doubling invariance. Finite projections have a common
rational denominator. Compactness then turns persistent finite-window
avoidance into closeness to a fixed rational grid.

On an actual full-clock path, rounding at every individual multiplication
or halving date forces exact divisibilities of the initial nearest
integer. Sufficiently many halvings or inverse odd steps contradict its
size. A whole accelerated division cannot be rounded as a single step.
The coordinator checked these different clocks, the resulting horizons,
the prescribed binary/ternary source lifting, and bounded relative sizes
of the ordinary positive witnesses. The exact checker was replayed:
508 finite native windows and 5,952 compatible prefix transports passed.
These finite checks are not a formal proof of the compactness theorem.

The note also gives a precise ordinary trace cutoff. If `y_i` are the odd
states of an escaping ray, `E_i` their preceding valuations, and
`M_i=h(y_i)/H(y_i)` their increasing macroscopic trace, then the full-clock
profile along the entire dyadic tower differs from
`M_(i-1) * 1_(a <= E_i)` by between zero and `M_i-M_(i-1)`.
The shortcut version has the strict cutoff `a<E_i`. The coordinator
rederived this from the exact accelerated predecessor formula: the
actual predecessor carries `M_(i-1)`, and all other incoming branches
together carry the increment. The increments are summable.

Consequently every actual full-clock state retains the limiting positive
trace. General bounded phase padding need not retain it: two successive
native tripling inflations place a point above the genuine dyadic tower,
where the normalized trace tends to zero. This distinction prevents
transporting a macroscopic bound to an arbitrary phase witness. No
uniform trace estimate or escape contradiction is claimed.

## What the carrier tiles retain

Source `d56e36ee0d6711d3e537641ca203491babc3e0e4`,
`arithmetic/CARRIER_TILE_SYNCHRONIZATION.md`.

The coordinator checked the nine local tile identities and the positive
normal forms. Orienting each vertical-horizontal pair to a
horizontal-vertical pair terminates by inversion count and has no
overlapping critical pairs. At a fixed vertical length, the resulting
ternary residue uniquely specifies the vertical word. Two words have
the same affine action precisely when their horizontal and vertical
lengths, vertical word, and redundant horizontal integer agree.

Repeated multiplication by the designated vertical letter synchronizes
the horizontal word to all ones. The exact first synchronization time
for width L and integer value N is `max(0,L-v_2(N+1))`. Equality of affine
actions is equivalent to equality after a sufficiently long common
positive left multiplier. The positive monoid is right cancellative but
not left cancellative; the displayed finite example checks the latter.
Any representation in which the synchronizing letter is left cancellative
therefore forgets the additional positive-word information.

For the universal group, the coordinator reconstructed the generator
changes and both conjugation relations, yielding
`Z[1/6] semidirect Z^2`. Finite collections of translation conjugates
are powers of a common conjugate, so commute. The standard affine
representation is faithful. Thus a group-valued local tile invariant does
not furnish a hidden independent constraint here. This does not rule out
a positive-word or global-boundary argument. The exact checker was
replayed on 29,524 horizontal words of lengths zero through nine,
including reset times, vertical residues and the cancellation example.

## Same-date companions for specified cycle patterns

Sources `09af6268` and priority clarification `808e127c`,
`analysis/SYNCHRONIZED_CYCLE_COMPANIONS.md`.

The note checks sufficient conditions for a possible nontrivial cycle
to have a smaller ordinary source meeting it at the same shortcut date.
They include any valuation at least three, a run of 23 valuations two,
and one displayed mixed word. The long-run comparison lifts the exact
167-to-1 path to the target's ternary residue class; it has 23 odd steps
and 44 shortcut dates, matching 22 valuation-two steps. The mixed-word
comparison has the exact affine relation `x'=(x+4)/3`.

The coordinator checked both the legal residue-class argument and the
strict size inequalities, and replayed the exact companion checker.
These examples meet one phase hypothesis in Weaver's outside
paradoxical-date theorem. They do not exclude a positive cycle, and no
exhaustive cycle coverage or priority for inverse-word comparisons is
claimed. The note names the earlier Weaver and Mahler treatments.

## One experiment outside the scalar polynomial family

The coordinator added exact two-coordinate polynomial composition and a
bounded SAT search. The scalar normal-lift exclusion does not presently
cover all interacting polynomial registers. One quadratic, three-core-state
search reported bounded UNSAT; the result is not independently certified
and has no all-bound consequence. A retained proper-system control passes
the independent checker only with the omitted odd boundary explicitly
allowed. Its nonlinear coordinate is dormant, which is recorded without
claiming mathematical progress from that control. Full data and hashes
are in `VECTOR_POLYNOMIAL_CHECKPOINT_09.json`.

## Verification boundary

All infinite results above are written arguments reviewed by the
coordinator, with named outside dependencies where applicable. The
finite arithmetic programs were run locally. No new Lean proof was
compiled. Earlier outside Lean claims retain their existing
outsider-reported status. Repository validation checks file structure
and receipts rather than certifying these mathematical arguments.
