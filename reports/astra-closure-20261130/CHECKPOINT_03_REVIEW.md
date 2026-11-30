# Third continuation checkpoint: the full cycle denominator

**Outcome: no complete proof of Collatz.** This checkpoint proves arithmetic exclusions for two classes of cyclic words, constructs positive rational cycles meeting several strong necessary conditions, and proves why an entire constructed family still fails integer realization. The remaining denominator is explicit. Neither arbitrary positive cycles nor escaping integer orbits are excluded.

## Reviewed arithmetic

The coordinator reconstructed the [convex block theorem](../../research/astra-closure-20261130/explorer_c/CONVEX_DIGITS_FOR_CYCLE_BLOCKS.md). For an equal-time, equal-grade partition, write \(A=2^s>B=3^n\), \(H=A-B\), \(G=(A^d-B^d)/H\). Let \(h\) be the denominator left after multiplying a rational state by \(H\), so it is a divisor of the original reduced denominator. The normalized block numerators give integer levels and increments. Entry to and exit from a maximal level force the digit diameter times \(h\) to be at least \(A+B\).

This proves the projected valuation-window exclusion with its explicit lower bound for \(h\). It also proves mixed binary/ternary divisibility of boundary differences, using a common forward prefix and a common backward suffix. One repeated block anywhere in an equal-grade partition forces \(h>1\), with an exponential lower bound as the block grade grows. The coordinator retrieved Lagarias's Lemma 2.2(1), confirmed the constants 1200 and 13.3, and checked their conversion to the uniform height bound. The 254 finite exponents, onset and monotonicity inequalities were replayed exactly. This is a written proof with a classical external logarithmic estimate, not a Lean formalization.

The coordinator reconstructed both of B's simultaneous surviving-family results:

- [Fixed local integrality and all rotations](../../research/astra-closure-20261130/explorer_b/LOCAL_INTEGRALITY_AND_ALL_ROTATIONS_AT_THE_CRITICAL_SLOPE.md): the unimodular continued-fraction construction fixes the requested local determinant valuations; two-bit prefix switches cover the prescribed finite modulus without changing the weight; fixed-weight concentration handles all shifts and window sizes simultaneously. The full primary part at each prescribed prime cancels, while one chosen additional prime remains in the denominator. The real minimum tends to infinity. The modulus remains fixed as the row length grows.
- [Cancellation of the whole half-period plus factor](../../research/astra-closure-20261130/explorer_b/CONSECUTIVE_PHASES_CANCEL_THE_WHOLE_PLUS_FACTOR.md): two exact ordinary affine cells produce positive rational cycles with half-period states \(x,x+1\), cancelling the entire growing factor \(2^s+3^u\). The count rows give primitive period, any prescribed finite local integrality, arbitrarily large real minimum and exponentially large denominators. The coordinator checked the unique decoding, the disjoint-variable matching for large shifts, the 28-bit fixed strings for small shifts and the remaining dividing-scale window. These properties are simultaneous, not properties of separate examples.

For the comparison with outside cycle tests, the coordinator retrieved the primary statements of Papers 217 and 218 and the full search-indexed manuscript of Paper 252. The last paper's dividing-scale count condition differs from a Hamming-mismatch condition and has no nontrivial scale when the total clocks are coprime. Its reported proof and verification do not become local Lean checks here.

The coordinator then reconstructed C's [remaining minus-factor exclusion for the guarded ensemble](../../research/astra-closure-20261130/explorer_c/GUARDED_SWAP_MINIMUM.md), also reconstructed independently by B. The coordinate \(v=(z-1)/15459\) turns the cells into a pure contraction and an affine expansion. The long expansion begins at the least effective boundary. The true logarithmic gap bounds that same boundary by \(O_S(s^2)\), and an integer divisibility there forces
\[
 \log_2 q\ge12r-O_S(\log s)>0.74s
\]
for every order in the displayed ensemble on sufficiently late rows. Thus every such order is nonintegral, including the orders for which B's adjacent-swap argument alone only selected one member of a pair. The arbitrary-common-suffix swap argument retains a distinct scope. General short-run orders remain untreated.

## Local formal and finite evidence

Six additional Lean roots were compiled by the coordinator with the official Lean 4.36.0 executable, warnings treated as errors:

- `SwapCells.word_lift`, `stay_cell` and `exchange_cell` use only `propext` and `Quot.sound`.
- The two ordinary root-pair computations in `SwapCells` are axiom-free kernel evaluations.
- `BoundedClockCounterexample.bounded_clock_axiom_is_false` formally refutes the full quantified statement of the false outside bounded-clock axiom, using \(2^{100}-1\); it uses only `propext` and `Quot.sound`.

This brings the continuation to **25 audited Lean roots in six Std-only modules**. The first nineteen retain their earlier observed receipts and unchanged source files. The external Mathlib project containing the false custom axiom was not compiled or imported. The new cycle constructions, asymptotic counts and denominator bounds remain written proofs.

The coordinator ran each of the four new Python checkers in normal and optimized mode. The pairs agreed exactly. They replayed the 5,820-step rational example, the 41,824-step plus-factor example, 3,787 primitive rational necklaces and 14,419 mixed-divisibility comparisons, and 1,532 short guarded orders plus two larger guarded rows. All displayed denominator, phase, grade, parity, shift and finite-base checks passed. The complete observed outputs are in [the replay record](CHECKPOINT_03_REPLAY.json); these are bounded exact checks, not an exhaustive check of integer cycles.

## Remaining universal obligation

The positive rational families show why cancelling one macroscopic determinant factor, passing every fixed finite list of prime tests, exceeding a fixed verification floor and satisfying the quoted complexity tests do not certify an integer cycle or exclude all of them. The guarded ensemble has now been excluded at the remaining factor, but no argument covers arbitrary native words. Even a proof for all orders of those two particular cells would leave general cycles and escape outside its scope.

The ordinary edit-cover, fixed-source descent, postminimum parity and positive-spine trace attempts have likewise not supplied their universal implication. The team has continued to change direction rather than treating these gaps as missing finite computations. Source-qualified written arguments, local kernel checks and repository integrity retain their separate evidence levels.
