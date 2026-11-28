# Sixth checkpoint: global arithmetic and a complete termination search

**28 November 2026. The pass is still active through 21:33:06 UTC.**
No proof of Collatz has been obtained. The new termination architecture has
a checked full-proof consumer, but no satisfying matrices. The arithmetic
and cycle arguments below are written deductions with their remaining global
steps explicitly retained. All three Astra 6.2 Ultra agents continue working.

## Additive defect across all homogeneous grades

Source `a49f0a8ef545714c4e7ea4e2789ee9936fe3658c`,
`arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md`.

Write `d(n)=H(n)-n` for the additive defect of an escaping ordinary component.
This d is a real-valued corrected-height defect, not a predecessor density.
The note proves that the number of actual odd sites with `d(n)<=B`, in every
fixed ternary class, grows faster than every fixed multiple of B as B tends
to infinity. The count is allowed to be infinite at a finite B. This is a
statement about actual ordinary sites across the whole component, not just
about formal grades or a completed-space model.

The coordinator reconstructed the proof as follows.

1. Along an odd edge of valuation e, `d(U n)=(3d(n)-1)/2^e`. The exact forward
   affine sum gives `d(n)>1`. Equality in the lower bound would require an
   eventual all-one valuation sequence, impossible for a positive integer.
2. The multiplicative ratio `d/H` tends to zero along an escaping ray. Its
   one-edge ratio is exactly `1-1/(3d)`. Therefore the sum of the reciprocal
   defects on the ray diverges, although the sum of the reciprocals of the
   ordinary sites converges by the external packing input.
3. Each spine site has a unit side parent among the two specified ordinary
   siblings. The full predecessor sets of these side parents are pairwise
   disjoint. Each supplies the bounded-intercept predecessor floor with the
   source's prescribed extra ternary digits retained.
4. The exact transport identity bounds a source defect by a constant times
   its ordinary size multiplied by the spine defect-to-height ratio. Choosing
   the physical cutoff proportional to `B n/d(n)` supplies at least a constant
   times `B/d(n)` distinct sources. The moving extra-precision condition costs
   the stated exponential factor in the fixed ternary precision.
5. Finite sums of disjoint source sets give the quantitative bound. Exhausting
   the reciprocal-defect series proves superlinear growth. No interchange of
   an infinite sum with natural density is needed in this counting statement.

The same siblings place ordinary source mass in fixed interior portions of
the successive loss intervals `[-log F(U n),-log F(n)]`. The coordinator checked
the numerical constants in this localization and the partition argument for
every sufficiently small fixed-ratio annulus. If the defects tend to infinity,
the scaled partition mesh tends to zero and its lower Riemann sums dominate
Lebesgue mass on every compact positive interval. If they do not, infinitely
many actual sites have bounded defect, and the count implies infinite defect
sublevels in every fixed ternary class after enlarging the bound.

These alternatives do not yet contradict known arithmetic. Within one full
homogeneous grade, distinct defects have integer spacing. Across grades the
unknown real factor in `H=alpha 2^a 3^b` must be retained. No algebraicity of
alpha, cross-grade spacing theorem, or upper sublevel count is assumed.
Singular limiting correction laws can also have sufficiently large endpoint
mass; the note does not infer absolute continuity of the original law.

The external count is Freelan Paper200/v1, Input3.3, equation(3.4), which
derives the Weaver–Wren fixed-total floor. The new note's initial author label
and input numbering were corrected against that primary source. The local
written reconstruction does not constitute a new Lean replay of this input.

## Cyclic cokernels and adjoint integer staircases

Source `a2dc80c`, `wild/ADJOINT_CYCLIC_STAIRCASES.md`.

For a shortcut parity word with `D=2^s-3^q>0`, form the cyclic integer matrix
whose columns are `2e_i-a_i e_(i+1)`, where `a_i` is one or three. Its cokernel
is cyclic of order D. The note compares the numbers of representations of
each cokernel class by binary digits and by the corresponding variable-radix
digits. The first number exceeds the second by exactly one, separately in
every class.

The coordinator checked both the linear algebra and the integer adjunction.
The determinant follows from the two cyclic permutation terms. Coprimality
of D with two and three makes every column generator a unit multiple of the
next. The ceiling maps and floor maps in the note are adjoints on the integer
line. Their full cyclic compositions have affine contraction at infinity.
For the increasing ceiling composition F, the integer difference `F(k)-k`
can drop by at most one at a step, is positive far to the left and negative
far to the right, and has finitely many zeros. The adjoint's fixed cuts occur
exactly once between consecutive fixed points of F. This proves the exact
one-count difference, including its endpoint convention.

Integrality of `L^-1 1` is exactly the ordinary positive-cycle condition for
a word containing an odd step. The parity of the integral solution and the
strict positivity of the resulting `(y-1)/2` were checked directly. In the
integral case the ceiling maps transport reflection about the odd centers,
and their full composition has the four displayed fixed points and the
central adjoint cut. Finite ordinary words also transport such reflection
centers, so that property alone does not force a periodic ordinary source.

The exact Python checker was replayed by the coordinator on **787 words**.
It verifies the full residue count and the fixed-point interlacing; this is
a finite control for the written general argument, not a search bound for
all cycles. The packet gives an explicit rational example with many fixed
points but no integral cycle, retaining the crucial integrality requirement.
No graph or chip-firing classification is imported under unverified lattice
or directedness hypotheses.

## A finite certificate that would resolve the complete problem

New coordinator packet `termination/CANONICAL_SELECTOR.md`, accompanied by
two synthesis programs and two independent exact algebraic checkers.

The published Yolcu–Aaronson–Heule mixed-radix rewriting system has six carry
rules, three left-boundary normalization rules, and two right-boundary
Collatz rules. The root read the pinned source and the primary v3 paper.
The custom search keeps a persistent three-state core tracking the represented
integer modulo three, and allows an arbitrary finite block of interacting
additional natural-matrix states. This core and the open multi-state direction
are credited to the repository's earlier termination-frontier packet.

The new certificate requires every administrative and boundary comparison
to be weakly decreasing, and one chosen boundary difference to be positive
in all three persistent coordinates. The corresponding integer valuation of
every canonical word never increases. Its persistent core is always a unit
row, so every chosen boundary step decreases it by at least one, regardless
of the prefix. Every infinite positive nonterminal orbit would use both
boundary rules infinitely often. A nonnegative integer cannot decrease
strictly infinitely many times. Thus **a solution of the displayed finite
inequalities proves that every positive ordinary orbit reaches one**; it
also excludes additional cycles.

The coordinator and analytic agent independently reconstructed this consumer.
No solution has been obtained. The custom consumer does not assume that the
usual distinguished-coordinate strict monotonicity condition holds. Its
changing persistent core supplies the needed strict visibility directly.

There is also a separate search using the standard full-system natural
interpretations, and a reversed dependency-pair arctic search using all eleven
weak rules. Removing easy dependency pairs is preprocessing; it is not an
advance toward the conjecture on its own. Two controls were completed: a
published three-rule example, and a proper Collatz subsystem omitting one
carry rule. Neither control proves the full Collatz system.

Every accepted model was checked against the generated CNF before its decoded
matrices were recomposed using arbitrary-precision Python integers in a
checker that imports no encoder. The control certificates and accepted
preprocessing stages were rechecked once more while building the accompanying
JSON snapshot. A deliberately corrupted natural certificate was rejected.

### Reproducibility and failure handling

The encoder pin is
`emreyolcu/rewriting-collatz@8a4dfda60f97a6d33ff0a24fdfa7a172d4bec340`.
The initial solver was locally built from CaDiCaL development commit
`e4d9bd93af444c6575a908a24da2c4130cb2a1c7`. At one arctic stage it reported SAT
but its emitted witness omitted variables and did not pass independent CNF
checking. That stage was rejected. The receipt records rejection, not a
successful proof or a mathematical obstruction. Stable CaDiCaL 2.1.3 at
`f13d74439a5b5c963ac5b02d05ce93a8098018b8` was then built, the earlier accepted
stages were independently replayed, and the search continued successfully
through those preliminary removals. The exact cause inside the development
solver has not been established.

Early arctic attempts also exhausted space while writing a regenerable CNF;
those interruptions are labelled. Subsequent large CNFs use shared memory.
Their hashes, source pins and search parameters are retained. Fresh runs fix
and record the Python hash seed; early accepted matrices remain independently
checkable, without a claim that an unrecorded randomized encoder order can
be regenerated identically. No unrelated workspace data was removed.

`TERMINATION_SEARCH_CHECKPOINT_06.json` is a timestamped snapshot, not the final
outcome of running jobs. It includes accepted matrices for independent replay,
explicit interruption and rejection statuses, and the bounded-UNSAT response
for one specific selector configuration. No UNSAT proof was locally replayed,
and bounded UNSAT does not rule out larger coefficients, more states, or the
architecture itself. No new Lean theorem is claimed in this checkpoint.

## Continuing work

The agents remain free to choose and replace global routes. The next work is
directed at actual cross-grade arithmetic, ordinary rank flows, and analytic
mechanisms strong enough to close a complete implication. The solver lanes
continue in parallel. This checkpoint preserves work against interruption;
it is not the end of the requested nine-hour pass.
