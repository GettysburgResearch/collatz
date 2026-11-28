# Seventh checkpoint: carry fronts, whole-component flow, and retired searches

**28 November 2026. The nine-hour pass remains active through 21:33:06 UTC.**
No proof of Collatz has been obtained. This checkpoint saves the reviewed
mathematical packets and the final statuses of the finite matrix searches,
then redirects the time to other global mechanisms. All three Astra 6.2
Ultra agents remain active.

## Rational-base carries at every ordinary orbit cut

Source `24fdd37eae04a2f9b110e3886ba27f0b3f0e0f27`,
`arithmetic/RATIONAL_BASE_CARRY_FRONT.md` and its exact checker.

In canonical base 3/2, an odd shortcut step appends the low digit one.
This is a prior observation of Eliahou and Verger-Gaugry. The new packet
gives an explicit three-state least-significant-first transducer for an
even step. It follows from the integer-prefix identity
`3 c_next = 2 c + 2 output - input`, with carries zero, one or two.
The coordinator recomputed all nine transitions and checked the prefix
interpretation. Every input digit one resets the outgoing carry to one;
between successive ones, a carry in {0,2} is preserved.

Fix an actual orbit state a and discard every position subsequently created
by an odd append. After h later even steps the surviving old prefix m obeys
`a = 2^h m + sum_(j<h) 2^j c_j`. The carry bound makes m one of
`floor(a/2^h)` and `floor(a/2^h)-1`. Thus the prefix disappears precisely
at one of the two even counts `floor(log2 a)` and `floor(log2 a)+1`.
Thereafter all carries across that fixed cut vanish. The argument concerns
the full future of each actual cut, not an arbitrarily chosen finite word.

The coordinator also checked the maximal-word recurrence and its bounded
rounding error. Along a hypothetical escape, the corrected-height identity
then determines the one- and two-digit losses at even dates by an irrational
rotation outside a density-zero set. The proof discards small neighborhoods
of integer phase and sends their width to zero; it does not claim exact
coding at every date. Every fixed block consequently has the corresponding
rotation frequency.

The exact checker was replayed locally: 10,000 even updates, 10,000 odd
updates and 2,048 complete carry/extinction streams passed. The two possible
extinction offsets occurred 1,059 and 989 times. These finite controls do
not establish the all-time theorem; the displayed prefix identity does.
The packet's final ordinary moving-front bound remains unproved. The
equivalence to full convergence includes both escapes and nonstandard cycles.

## Two conserved rank laws and their different ends

Source `c23d6dd8125ac02561159d3e5462e3cd0c932f60`,
`wild/TWO_ENDED_RANK_FLOW.md`.

At each odd grade of an escaping component, the first-hit predecessor
density d and the canonical profile divided by corrected height, h/H,
give two positive finite measures. Their total masses D and J are
independent of the grade. The coordinator reconstructed both countable
parent recursions, the disjoint-cone bound D<=1 and the finiteness of J.
The h here is the canonical ternary profile, not the real corrected height.
The profile comparison, its transfer eigenrelation and its Cesàro limit
are explicit external inputs from Weaver Paper12.

Every fixed starting-grade vertex coalesces at a finite later date with
any specified ray of its component. Exhausting this finite measure proves
total-variation concentration of both rank laws on that ray in the positive
direction. On the negative end, every ordinary state in those grades tends
uniformly to infinity. The external empty-cone density estimate therefore
makes the largest density atom tend to zero.

The reciprocal-height mass m_b is uniformly bounded. Unit roots use the
predecessor floor; nonunits inject into the same-grade unit 4x+1 with
four times the corrected height. The concentration argument gives m_b->0
on the positive end. The exact identity
`m_(b-k) = sum_(y in C_b) rho_k(y)/H(y)` and dominated Cesàro convergence
give backward mean J>0. The coordinator checked the inclusion of initial
nonunit sources in this identity.

A unitary matrix coefficient between two Hilbert-space vectors has equal
one-sided Cesàro means, so this particular bounded sequence is not such a
coefficient. No theorem supplies that realization for the actual component.
In the obvious infinite-rank invariant measure, the candidate observable
need not be square-integrable. The argument is not an escape exclusion.

## Almost-everywhere coupling on every ordinary tripling tower

Source `d1193f6cd07bdca1d34f65d8051126662902ebb3`,
`wild/TRIPLING_TOWER_MERGERS.md`.

For fixed positive n, compare 3^i n and 3^j n at the same clock, requiring
equal endpoints and equal odd counts after adding the initial labels i,j.
The packet proves that every equivalence class of indices is finite, while
the exceptional adjacent pairs form an infinite set of upper Banach density
zero. This applies even in the known component of one.

The full-Haar-measure affine coupling input is prior machinery from
Paper13, and the fixed-offset counted absorption input is credited there.
The coordinator checked the affine exponent/offset update and the need for
the initial labels. Its witnessing set is open. Multiplication by three is
a uniquely ergodic rotation on each of two open binary unit cosets: modulo
2^r its order is 2^(r-2). A compact null exceptional set has finite-cylinder
covers of arbitrarily small measure, and their periodic residue orbits give
the upper Banach bound uniformly in the starting phase. Initial powers of
two cause only a common delay.

For escape, an unbounded adjusted class would keep the ratio n/H(n) fixed
below one while its grades tend to positive infinity, contradicting the
uniform approach to one on those grades. For a cyclic component, the exact
positive logarithmic correction and the externally bounded correction of a
simple pre-entry path force the entry times of one adjusted class to stay
within a fixed interval. The elementary bound n<=2^entry_time times the
cycle maximum then makes the class finite. If only finitely many adjacent
exceptions existed, transitivity would give an infinite final class.

These facts explain precisely why dense open coupling alone cannot be
chained across every successive index. They do not show that an ordinary
positive orbit escapes or enters an additional cycle.

## Finite matrix searches: exact retirement and preserved receipts

Source `57287b6c02ad210d5470caeaf1f7d5caffabd492`, plus the signed
criterion file at `33d827e` and the coordinator's driver/checker updates.

The coordinator and analytic agent independently reconstructed reductions
of both weak recurrent residue selectors to a fully strict natural-weight
binary automaton. For the even class-two selector, the explicit next-mark
counter K is natural-rational. The hypothetical selector's termination
implication gives `2 V(n)>=log2(n)-1` on units. At a marked step this bounds
the refill of K by `2 V(n)+3`; the natural-rational value `(V+4)^2+K`
therefore drops on every nonterminal step. Its next-mark formula and
one-step countdown were checked independently on 100,000 positive starts.

For the odd class-two selector, a small logarithmic correction and a
three-residue offset give a uniform strict gap. Binary length and a finite
leading-prefix lookup approximate the logarithm closely enough to preserve
the gap. For the searched signed-growth matrix variant, a nonnegative
accumulator realizes the required subtraction of a multiple of binary
length exactly. A finite mantissa correction completes the same reduction.
The abstract sufficient signed inequalities remain mathematically valid;
the particular finite positive realizations searched here are impossible
under the external theorem.

Nashida's pinned theorem `Rank.noRankAuto` excludes every such natural
automaton in every dimension. The coordinator directly read the actual Lean
statement and its proof path at
`harappa/collatz-arctic-interpretation-barriers@de961be6671b2084ae0189a3572b674c60788456`.
The same repository directly covers the standard natural search and the
last two reversed arctic dependency pairs with the encoder's exact
nonnegativity hypothesis. **Its Lean compilation is reported by the outside
author and was not rebuilt locally in this pass.** The new scalarizations
are written proofs, not new Lean files.

All corresponding solver jobs have finished or were deliberately stopped.
The new snapshot contains 14 run records and 16 exact accepted stage
certificates, all recomposed again with the independent checker. A bounded
UNSAT response, an exit-137 resource interruption, a rejected incomplete SAT
witness and deliberate theorem-based retirement are recorded separately.
No outcome from one category is used as evidence for another. The streaming
CNF verifier was controlled by replaying the published small natural example;
its two emitted CNF hashes agree with the earlier run.

The development solver's top-level source pin in the sixth JSON snapshot
contained a transcription error. The seventh snapshot corrects it to the
actual reread HEAD `e4d9bd93af444c6575a908a24da2c4130cb2a1c7`; the binary
hash and the sixth checkpoint's prose were already correct. A separate
author label for Paper168 is corrected to its displayed author u/tame_orbits.

## Continuing work

The rational-base lane is examining the complete moving carry front; the
analytic lane has switched to a recurrent conductance network on the actual
ordinary graph; the independent lane continues global component and cycle
mechanisms. None is confined to a prescribed lemma. A promising route may
draw the whole team. The pass continues until the requested deadline.
