# Checkpoint 15 — ordinary square-gap incidence

**Verdict: accepted at the source-qualified written scopes below. Collatz remains open.** This checkpoint follows published commit 03585db93a838a5012a7206dae808795537b2844, tree 48b639533f125d7b5ccc6ee8a3abead48159333d.

## Signed pilots on one true inverse row

The coordinator independently reconstructed [SIGNED_PILOT_INVERSE_ROWS](../../research/astra-open-range-20261130/explorer_b/SIGNED_PILOT_INVERSE_ROWS.md).

The all-odd negative pilot and the one-odd-departure rational pilot have the displayed exact positive lifts. Their squares follow finite parity prefixes of 1 and 1/9 respectively. Evaluating the common affine word at those positive rational pilots bounds the initial physical carry. The root carry after composition with the fixed-total inverse row remains uniformly bounded.

After passing to each pilot's own cofactor interval, the true inverse row loses only a square-root logarithmic factor. The full cofactor interval therefore permits an exceptional fraction that is a sufficiently large negative power of the logarithm. The quadratic and monotone grid regimes have fixed positive margins; the polynomial's divided difference is odd, giving the native initial comparison.

The all-prefix carry estimate uses both ingredients that are needed here: the block multiplier is a nonnegative mean-one martingale, and the expected new additive carry at each prefix is proportional to its length. Doob's inequality and a Markov union bound control every prefix, after accounting for all possible inherited integer shifts. Successive carry exponents grow, but there are only a fixed number of blocks. Their constants can be chosen independently of the fixed pilot amplitude before that amplitude is made large. The resulting opposite grade signs are thus not circular choices of constants.

On the negative row, the actual square grade must hit the doubled root grade within the stated extra window. Multiplying the resulting true integer state by the matching power of two gives the exact unscaled quadratic identity. No component comparison is assumed in constructing these paths.

## The earlier dyadic-slice incidence

The coordinator reconstructed [GENUINE_INCIDENCES_IN_EVERY_SQUARE_GAP](../../research/astra-open-range-20261130/explorer_a/GENUINE_INCIDENCES_IN_EVERY_SQUARE_GAP.md).

A bounded final inverse edge places the root carry in a fixed interval \([c,1/2]\). Its associated unperturbed quadratic therefore lies a positive multiple of the root height from both ends of the preceding square gap. The pilot's full-window grade margin absorbs this bounded extra edge. The additional matching time is both bounded above and bounded below by fixed multiples of the square-root logarithmic scale.

After selecting that time and an integer carry bin, the smooth quadratic changes by at least a fixed multiple of the root height times the source spacing. This controls the number of source parameters that can give the same integer output. The proof retains the actual divisibility by the matching power of two. It gives an inverse-logarithmic fraction within that slice, or a subpower fraction of the full gap.

## Removing the divisibility loss with another actual inverse row

The coordinator independently reconstructed [ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP](../../research/astra-open-range-20261130/explorer_a/ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP.md).

This version does not need the signed pilot. The central root row, followed by a bounded final edge, again puts the root carry in \([c,1/2]\). The local square analysis is extended by up to twice the logarithm of the root height. At the end of that larger horizon, the full source interval still has at least the .05 power of its initial scale in projected variation. This is sufficient for the same small-modulus real grid. The all-prefix carry induction remains uniform on the enlarged interval.

A grade bound guarantees an actual odd square state near the selected extra date. It is a ternary unit, since the source square and all subsequent states are units. Select one common extra date, one excess odd grade and one integer carry bin. The same quadratic multiplicity argument then supplies many distinct actual endpoint states.

The coordinator read the exact pinned source d444e332d111115daa650c58a917dd46dacd4c1e, research/astra-nine-hour-20261128/machinery/phase4/SHARP_MODERATE_DEVIATIONS.md. Its central lower bound (2) and its sequential moderate-deviation limit (1) together give the required uniform inverse-polynomial loss when the deviation is at most a fixed multiple of the square root of depth times its logarithm. Bounded standardized deviations use (2); an unbounded contrary sequence uses (1). The root is allowed to move because the source lower bound takes the infimum over all positive odd unit targets. The absolute real-offset cutoff is retained.

Apply that true inverse row to each selected square endpoint, at the actual excess grade and the common extra raw time. The rows from different endpoints are disjoint, because the forward map at that fixed time is deterministic. Their sizes multiply with the distinct endpoint count, canceling the inverse scaling loss. The exact output identity is
\[
 W=(m-E)^2+A(E_{\rm square}-\beta).
\]
Here \(A=m^{\nu+o(1)}\), with \(\nu=\log2-\frac12\log3<1\), while the square carry is at most a fixed power of the logarithm and \(\beta\) has the source's fixed absolute bound. The perturbation is therefore \(o(m)\). Every output remains inside the preceding square gap, with uniform positive margins. The source row explicitly gives odd ternary units.

This proves the ordinary \(cm/(\log m)^C\) population and the common clock/grade identities. The moderate-deviation row is an explicitly cited written input, not a locally rebuilt Lean theorem. The conclusion does not assign the root's component to the square of its ancestor.

## Endpoint-list calibration

The coordinator independently reconstructed [OWN_GAP_ENDPOINT_LIST_CALIBRATION](../../research/astra-open-range-20261130/explorer_c/OWN_GAP_ENDPOINT_LIST_CALIBRATION.md).

Primitive odd nonsquare outputs in distinct preceding-square gaps do not conflict. Assigning their labels recursively from the smaller root is well founded. Extending labels by removing powers of two and repeated integer squaring gives exact doubling and squaring identities.

The selected primitive sites have count at most \(O(X/(\log X)^D)\). Their dyadic extensions have the same order, and integers with square odd part contribute only \(O(\sqrt X)\). Thus the artificial mark preserves the original visitation mark's density, positive-fraction local near-purity and rounded-root conclusions. The explicit logarithmic discrepancy is summable on the geometrically increasing logarithmic scales used in the latter theorem. The inverse image of a density-zero set under the shortcut map has density zero, so almost all edges still agree.

The construction intentionally does not preserve every interior physical edge. It therefore does not contradict the complete square criterion or constitute a Collatz counterexample. It shows precisely why a density-only treatment of subselected endpoint lists is insufficient; using the actual full path invariance has additional content.

## Verification and publication

No new Lean modules or finite scripts are introduced. The local count remains **46 selected roots**, plus **two separately counted PR224 roots**.

The complete-tree receipt for checkpoint 14 is included as [CHECKPOINT_14_INTEGRITY.json](CHECKPOINT_14_INTEGRITY.json). Eleven commands passed on local commit 3bf958c5bd440aea06973eafb2f106190409915f, whose tree exactly equals the published tree 48b639533f125d7b5ccc6ee8a3abead48159333d.

Checkpoint 15 is frozen before its complete-checkout gate. Publication requires equality of the locally validated tree and the API-created tree. Repository integrity is separate from the written mathematical review.
