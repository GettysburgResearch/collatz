# Global-closure investigations and retained obstructions

This is an active research worklog, not a list of new theorems. It records directions the coordinator investigated during the nine-hour pass so that rejected shortcuts and exact prior work remain visible. The mathematical goal remains to exclude every individual escaping orbit and every nonstandard positive cycle.

## Approximate multiplicative symmetry does not give component rigidity

Exact shortcut-invariant marks have small adjacent variation, and their means can be compared across multiplication by two and three. I investigated whether those facts could force a single component through logarithmic-circle rotations, a two-base functional equation, or finite-information rigidity.

The repository already contains a decisive calibration: [GENERIC_COLORING at 021fc652](https://github.com/GettysburgResearch/collatz/blob/021fc652becb89d1fe62ed3896ca320c7df83ae9/research/astra-reciprocal-rigidity-20261127/descent/postpeak/stopped/GENERIC_COLORING.md), blob 2f04847e7f5a43870a446cf131918daeb9c81998. It constructs a nonconstant coloring with both colors of density one half, exact multiplication invariance under two and three, and adjacent mismatch density tending to zero. The Collatz identity holds on density one but fails at actual individual edges. Thus the missing information is the complete ordinary edge constraint. Approximate multiplicative symmetry and small variation alone do not supply it.

The logarithmic-circle approach also pays for accumulating errors through many iterates. The presently available \(O(1/\sqrt{\log X})\) error only resolves polylogarithmic rotation scales. It does not justify passing to arbitrarily fine ordinary integers. Explorer A is pursuing multi-date physical constraints instead of assuming the orbit labels form a finite automaton.

Likewise, the ordinary component generating equation couples the two dilations in one relation. It is not a pair of independent Mahler equations to which a two-base rigidity theorem can automatically be applied. Finite-kernel or automaticity hypotheses would be additional substantive statements.

## A null real carrier is not a box-dimension gap

For a hypothetical escaping component, corrected heights at a fixed clock lie on only \(O((\log X)^2)\) relevant \(2,3\)-multiplicative levels on a typical physical source window. This makes a quantitative small-cover theorem for the residual set appear attractive.

The necessary distinction is already worked out in [FRACTIONAL_GRADE_CLASSIFICATION at 6758aa3e](https://github.com/GettysburgResearch/collatz/blob/6758aa3e72a27882c1ee41e75bf84b0b57b7c025/research/astra-nine-hour-20261128/machinery/phase3/FRACTIONAL_GRADE_CLASSIFICATION.md), blob 4f3c4aa6067adf620920b14879e5eefabf9dce5b. If \(H_v\) is the least positive unit at grade \(v\) and \(\gamma=\liminf \log H_v/v\), its fixed-grade counting exponent is below one exactly when \(\gamma>0\). When \(\gamma=0\), the relevant compact residual set can have box dimension one despite being countable and having Hausdorff dimension zero. The Assouad dimension is one in either regime.

The companion [EXTENDED_TILTED_INTERVAL at d444e332](https://github.com/GettysburgResearch/collatz/blob/d444e332d111115daa650c58a917dd46dacd4c1e/research/astra-nine-hour-20261128/machinery/phase4/EXTENDED_TILTED_INTERVAL.md), blob e1d364a062fee07f74883bf82e34783d79ad07ca, already extracts stronger lower counting exponents from tilted absolute continuity. Repeating that optimization would not settle the zero-\(\gamma\) case. A uniform power-saving cover for the actual exceptional component would be new; compact nullness alone gives no such rate.

The new [prime-square recurrent inverse rays](../explorer_b/INVERSE_RAYS_THROUGH_PRIME_SQUARES.md) sharpen the distinction in a different direction: there are actual half-dimensional exceptional rays at every eligible root, while the canonical law gives them mass zero. Their existence cannot identify which forward fate the root has.

## Ternary regularity still has a moving ordinary diagonal

The [Green-diagonal analysis](../explorer_a/ORDINARY_TERNARY_GREEN_DIAGONAL.md) and [incoming maximum analysis](../explorer_c/TERNARY_MAXIMUM_AND_RATIONAL_LEBESGUE_VALUES.md) retain the actual ordinary root. Their nonzero normalized large-root signal can encode a whole escaping component. Strong finite-quotient or Haar \(L^p\) bounds control the native ternary depth, while the putative escape contribution may arrive later.

I checked whether the bounded-real finite-\(L^p\) estimates in [Weaver 9/v2](https://rstation.ai/problems/collatz/papers/9/v2) could force a uniform sublinear bound on this ordinary diagonal. Their dependence on the real truncation and on the depth needed to resolve a narrow arithmetic spike prevents that inference. Differentiation at every fixed positive rational point also does not give a uniform estimate when the integer point moves.

This remains a real obstruction, rather than a reason to abandon exact ternary arithmetic. Any argument closing it must supply the missing ordinary rate or an additional structural relation among the large values.

## Relative mass at a future-minimal target

Suppose an actual orbit escapes. Every sufficiently late future minimum \(y_j\) is still reached by every predecessor of an earlier fixed point \(m\) on that orbit. Thus \(d(y_j)\ge d(m)>0\). A lower bound of the form
\[
 \text{mass of first-arrival sources at }y_j
                         \ge c\,d(y_j)
\]
would contradict tightness of the all-time minimum law if it were uniform along those future minima.

The present [uniform predecessor floor](../explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) is proportional to \(1/y_j\), even after the no-prior-dip condition is imposed. That lower bound tends to zero and is fully compatible with minimum tightness. Ancestors that first pass through a much smaller \(m\) before rising to \(y_j\) explain why full cone density does not automatically transfer to first arrival.

Explorer C then proved that the unrestricted normalized comparison is actually false: [FIRST_LANDING_VERSUS_FULL_CONE](../explorer_c/FIRST_LANDING_VERSUS_FULL_CONE.md) gives plentiful already-convergent roots with an arbitrarily large logarithmic loss in this ratio. A condition specific to future minima remains open. This calibration prevents using a universally false all-root statement as a route to a global theorem.

There is a related earlier bound for a different event. [ORDINARY_NO_RETURN_EXPONENT at de6384b4](https://github.com/GettysburgResearch/collatz/blob/de6384b4a232b996add4f5c620929d06a1982e90/research/astra-diagonal-frontier-20261127/mass/ORDINARY_NO_RETURN_EXPONENT.md) bounds the strict reverse \(S_i>7i/4\) gate mass by \(z^{-1+o(1)}\). Its conditional probability can therefore decay like \(z^{-1+o(1)}\) on an escaping ray whose full ancestor density stays bounded below. That result concerns a narrower event and does not answer the future-minimum first-arrival question.

## Branch increments and cycle totals

Another possible global argument would force a nonsummable increase in ancestor density along an escaping forward ray. The basic reciprocal floor only gives absolute side-branch increments of order \(1/y\); reciprocal heights on a simple escaping orbit can be summable. Replacing this by a suitable relative increment would require an additional theorem. No such estimate has been established in this pass.

There is an explicit prior obstruction even to a broad inverse-logarithmic relative increment claim: [Weaver 202, Theorem 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/202) constructs plentiful standard-basin roots with \(xd(x)\) of order \((\log x)^D\), while the relative gain at the first odd doubling is of order \((\log x)^{-D}\), for arbitrary fixed \(D\). The coordinator checked the primary statement and its normalization. This concerns additional side branches; Explorer C's own-height first-landing ratio is a different comparison. Both demonstrate why a successful relative estimate needs an extra feature of the hypothetical exceptional forward component.

For cycles I inspected [Weaver 217](https://rstation.ai/problems/collatz/papers/217). Under the stated verified range below \(2^{71}\), it bounds the sum of logarithmic cycle gaps over all nonstandard cycles by less than \(0.023835\), uniformly over finite subfamilies. This is a global budget, not an exclusion of each positive gap. Its advertised Lean proof has explicit premises for the verification range and a closed rational recurrence inequality. The author reports computational verification of the latter; the text says the kernel did not evaluate that numerical inequality because of its memory limit. No local replay was performed here. That precise verification status must accompany any use.

The already-published [cycle-to-tree edit lower bounds](../explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md) remain stronger than the initial November 29 criterion on the cycle side, but their universal upper covering premise is still open. New finite certificate searches alone would not close that premise.

## Current direction

The [large smooth-progression theorem](../explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) locates a sharp warning about extending physical parity comparisons. At a clock \(H\) beyond the cofactor's typical minimum date, the positive multiplier \(2^H+1\) copies that cofactor's own positive trajectory. Its weak upper grade law is equivalent to full Collatz. The coordinator observed that \(2^H-1\) instead copies the negative trajectory and violates the analogous upper law on every positive cofactor: the absolute signed state remains a positive integer, forcing \(3^{Q_H}v/2^H\ge1\). Thus removing the smoothness restriction for all multipliers would prove a false statement. The useful open case is the positive resonant family, not a blanket nonresonance estimate.

The [rounded-root transfer criterion](../explorer_c/ROUNDED_ROOT_COMPONENT_TRANSFER.md) uses an expanding logarithmic-circle map, whose variation estimate resolves a far smaller scale than rotation alone. It still requires an actual upper bound comparing the full interval between successive squares to its root. A positive supply of good square fibres does not give that upper bound.

The separate [square-compatibility bridge](../explorer_b/SQUARE_COMPATIBILITY_RIGIDITY.md) is now complete: a four-segment polynomial identity at 67 and 201 turns square compatibility into the prior guarded-tripling criterion. All four researchers reconstructed it, the new kernel compiles locally, and the coordinator replayed PR146's 283-class affine descent at its exact pin. [The directed refinement](../explorer_a/DIRECTED_SPARSE_SQUARE_TESTS.md) uses the cited outside branch-separation theorem to require only two opposite square implications on paired progressions and to force a near-linear logarithmic lower bound for failures under a nonstandard fate. The universal implications or an upper bound below that lower threshold have not been proved. The research focus is on this missing actual fate comparison, rather than further equivalent formulations alone.

The investigation is now concentrated on constraints that retain several actual dates on the same ordinary trajectory, selected arithmetic phases beyond their native input-digit horizon, and properties that apply specifically to an escaping component or nonstandard cycle. The arithmetic predecessor results are useful supply theorems, but they do not themselves force a supplied prime, square, or cluster into the basin of one.
