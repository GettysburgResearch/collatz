# Coordinator reconstruction of the full atomic control

Source: explorer-C commit
`ed0af1d95ab3eaf45f2883a9df263dde8946bd39`,
[atomic mixed components](../../research/astra-unbounded-20261130/explorer_c/ATOMIC_MIXED_COMPONENTS.md).

This is a control against an insufficient proof strategy. It is not a
positive ordinary counterexample or an ordinary convergence theorem.
The construction and partition calculation were independently
reconstructed by the coordinator; their status is written mathematics.

## Reconstruction

The binary coordinate is eventually the signed fixed point `-1`, while
the ternary coordinate of the all-odd spine continues to change.
Consequently the spine is nonperiodic in the full profinite space.
Extending two descriptions to a common spine endpoint gives the same
path length and grade; otherwise that endpoint would be periodic.
This establishes that the stated height is well-defined on the entire
component and has the exact branch multiplier.

The rational signed reference at any inverse vertex has a denominator
which is a power of three. Ternary integrality and the fact that the
parameter is a ternary unit force precisely the claimed denominator
when the grade is negative. At nonnegative grade the reference is an
ordinary negative integer, but its odd-coordinate correction is nonzero.
Thus no atom is a diagonal signed integer. This distinction is retained
throughout the argument.

The positive-grade enumeration uses the unique signed path to the first
visit to `-1`. Its magnitude cannot exceed `2^k`, where `k` counts its
even steps, because odd signed steps do not decrease the magnitude.
That bound implies the displayed zeta majorant without a density claim
about the signed basin.

A negative-grade point has one first entrance into grade zero. The last
letter of that entrance word is odd. For any such word with `q` odd
letters, legality specifies one ternary parameter class modulo `3^q`.
Its reduction is a unit exactly when the indexed signed magnitude is
not `1 mod 3`, and its normalized unit-Haar mass is `3^(1-q)/2`.
Multiplying by its exact height weight and summing the other free
letters gives the partition identity and the ratio
`(1+3^(p-1))/2^p`. No negative-grade points are omitted or counted twice.

Finiteness of the averaged partition for `1<p<2` gives almost-sure
finiteness for a countable sequence tending to one. A fixed finite
partition bounds the height away from zero and makes all its sublevel
sets finite. It therefore controls every higher exponent on that same
component. This correctly permits almost-sure finiteness at `p>=2`
despite an infinite average over components at those exponents.

The final first-power Haar limit remains **source-qualified**. It imports
the earlier full-conductor uniqueness theorem, whose exact source is
linked in the research note. The local construction does not prove
that uniqueness. Given it, compactness and the clopen branch identities
give the limit, divergence of the first-power partition, and counting
abscissa one.

## Finite checks and limits

The coordinator freshly compiled the five finite identities with
Lean 4.36.0 and independently imported the resulting module. The printed
axiom lists contain only standard Lean axioms. The ordinary Python replay
checked 1,905 root-word rows and 1,397 eligible unit classes through
word length seven. It was not claimed to be safe under optimized Python.
[Exact transcript and source hashes](COORDINATOR_MIXED_REPLAY.json).

Prior PR224 already supplied whole atomic mixed components. The new
calculation here is their explicit signed-grade disintegration and moment
phase distinction; the updated research note links that earlier work.

These finite identities cover affine differences and finite word sums.
They do not formalize the infinite component, Tonelli calculation,
almost-sure summability, or Haar endpoint. The control confirms that
proper height, countable atomic support, all moments above one, and a
full-Haar critical endpoint do not alone isolate the ordinary positive
diagonal. Work on an ordinary positive mechanism continues separately.
