# Checkpoint 2: independent reconstruction and verification

The pass remains active. This review concerns three new written arguments, not a complete Collatz proof.

## Actual positive row spikes

The coordinator opened Wren's [version 3 primary text](https://rstation.ai/problems/collatz/papers/10/v3), including Theorem 2 and Lemma 3.1. The atom floor is uniform in every ternary unit on a fixed central valuation slice. Its exact inverse count therefore permits the growing target used here; the nonperiodicity condition enters only when different depths are summed.

In [the new row argument](../../research/astra-open-horizon-20261129/explorer_a/POSITIVE_CENTRAL_ROW_SPIKES.md), the prefix bank ends at the actual odd unit \(z=2^{k+1}-1\), with even \(k\). Appending its \(k\) actual odd departures gives \(y=2\cdot3^k-1\). The ratio of the two binomial counts is
\[
\frac{q-k}{h-k}\frac{(q)_k}{(h)_k},
\]
and with \(q=h/2+k+1\) each displayed falling-factor ratio is at least one half. This supplies the factor \((3/2)^k\). Moreover \(y<3^{k+1}\) places **every** resulting positive source below \(2^h3^{-h/2}\). Thus the earlier unqualified polynomial row bound fails even inside this original-source cutoff. The arbitrary actual-suffix version has the appropriate mixed falling factorials and a bounded central-window loss.

The analytic floor and its external joint-mixing hypothesis are imported; no local formal proof of them is claimed. This obstruction does not decide the negative critical-grade quantile or a first-passage row with additional barriers.

## Common odd and shortcut clocks

The coordinator reconstructed [the congruence proof](../../research/astra-open-horizon-20261129/explorer_b/COMMON_CLOCK_CONGRUENCE.md), including the composite-modulus Fourier estimate and the lift preserving the total valuation.

The two inverse tiles have equal slope \(8/9\), with a unit translation difference. A nonzero centered Fourier residue cannot remain in \((-m/18,m/18)\) for the specified logarithmic block: the recurrence would force divisibility by an impossible power of nine. This gives the claimed pointwise mass lower bound after \(O(\log^2 m)\) tiles.

For the integral lift, \(H=6\operatorname{ord}_m(2)\) has \(v_3(2^H-1)=2+v_3(\operatorname{ord}_m(2))=k\). The independent prefix alterations \(Hj_i\) affect distinct successive ternary digits, while their differences telescope to zero in the total clock. The genuine first \(k\) letters establish the initial divisibility. The final numerator congruence implies integral intermediate states; positivity and oddness then prove literal forward replay. Although individual adjusted gaps can be smaller than \(2H+1\), the **prefix sums** satisfy the lower bound used in the height estimate. Distinct tile choices remain distinguishable modulo \(H\).

This is an elementary existence theorem with no imported analytic input. Its own construction raises height. The note properly credits prior source-qualified modular coverage and does not turn a divisible predecessor into a smaller cofactor without a dynamical link.

## Two-speed signed patterns

The coordinator read [Weaver 124/v1](https://rstation.ai/problems/collatz/papers/124/v1), Lemma 2, and [Lean Assurance Lab 225/v1](https://rstation.ai/problems/collatz/papers/225), its general prescribed-binary-class directed separation statement. These are the two external inputs used in [the signed-pattern proof](../../research/astra-open-horizon-20261129/explorer_c/SIGNED_PATTERN_TRANSFER.md).

Along the common periodic phase subsequence, equal-speed grade differences and endpoint offsets are fixed. The offset between a pair of normalized arms is integral, as can be checked on any sufficiently large ordinary representative. The scalar fusion estimate permits one fixed extra depth for all within-group mergers. Choosing the initial prefix still deeper leaves distinct-speed grades separated by more than this added depth, so different groups cannot accidentally acquire the same affine slope. The directed theorem then supplies both color orders on the one already chosen cylinder. The chronology matters: within-group identities are imposed before a separating completion is selected.

The negative-integer census is a finite source of prescribed patterns. Its transition count is not an all-width positive-density lower bound. The visit-5 example, whose only defective edge is \(5\to8\), is an actual ordinary control admitting both colors and both orders. It prevents these high-state constraints alone from being mistaken for a contradiction to nonconstant labels.

## Local replay

The [coordinator receipt](CHECKPOINT_02_COORDINATOR_REPLAY.json) records fresh compilation and a separate fresh import of **nine** named Lean roots under Lean 4.36.0, warnings treated as errors. The only reported axioms are the standard \(\texttt{propext}\), \(\texttt{Classical.choice}\), and \(\texttt{Quot.sound}\), with smaller subsets for individual roots; the concrete five-site identity uses none. There is no \(\texttt{sorryAx}\).

Both Python checkers were independently rerun normally and with optimization; their complete JSON outputs equal the committed references. This includes 22,932 congruence routes and the 262,144-site signed census, alongside the specific high-part lifts and visit-5 controls. The Lean kernels certify the listed finite/algebraic statements. They do not formalize the analytic floor, scalar tail estimate, directed frequency theorem, or the complete new all-depth arguments. Outside-reported Lean for the cited sources was not rebuilt in this pass.

