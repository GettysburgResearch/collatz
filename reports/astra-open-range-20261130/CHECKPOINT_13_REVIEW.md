# Checkpoint 13 — component incidence and separate physical clocks

**Verdict: accepted at the written scopes below. Collatz remains open.** This checkpoint follows published commit 7da5c09f481ee8a8813c8709e76f452e932b5bb1, tree 739f77b21a564c4d49778abbb0b0f59a6a30fec9. Neither of its two manuscripts supplies the final comparison of ordinary component labels.

## Squaring as a graph between components

The coordinator independently reconstructed [COMPONENTS_AND_EVEN_POWERS](../../research/astra-open-range-20261130/explorer_b/COMPONENTS_AND_EVEN_POWERS.md).

On the fixed class \(q=67+2^{20}v\), the two square paths meet by a polynomial identity already checked locally in Lean, whereas the root paths have different affine endpoints at date 20. The cited directed comparison theorem therefore gives many pairs with opposite values of any nonconstant invariant binary input label. A decoder that sees only the square component must fail on at least one member of each pair. The two source progressions are disjoint modulo four, so the count is injective, and the lower bound is uniform over every choice of decoder, including one chosen after the size cutoff.

Every component occurs as a left vertex. Every component also occurs as a right vertex, by the previously reviewed prime-square predecessor theorem applied to an odd ternary unit in that component. A disconnected bipartite incidence graph would provide two nonconstant labels agreeing along every edge, contradicting the decoder bound. The conclusion concerns the graph with two separate copies of the component set, not just its quotient after identifying the copies.

This connectedness does not forbid a proper one-sided closed set. The small directed example in the manuscript correctly distinguishes the missing directed assertion from the proved two-sided incidence assertion.

## Every fixed even power gives a complete comparison criterion

For \(P(n)=An^d+B>0\) on all positive integers, with \(A>0\) and positive even \(d\), the written proof assumes the full biconditional between reachability of \(n\) and \(P(n)\).

The signed pivot \(-5\) and its triple have different linear grade rates, \(2/3\) and \(1\), while their polynomial values equal the positive values at 5 and 15. Under the assumed biconditional, both of those positive polynomial pilots reach the standard cycle. Their eventual grade difference is consequently bounded.

The divided polynomial on the binary cylinder is integral, has an odd linear term and has even higher terms. Its divided difference is odd, giving a permutation on every binary quotient. The normalized polynomial endpoint pair therefore belongs to one finite set of resonant affine pairs, independent of the growing cylinder depth. Counted affine fusion supplies a finite extra prefix for each such pair. The linear grade gap can be made larger than all these extra depths, so after refining the cylinder the polynomial arms agree on every lift while the root arms retain distinct affine slopes.

The fixed-class directed cut theorem then contradicts any nonconstant reachability label on this cylinder. The coordinator reopened Paper 227/v1 and checked that its statement covers every fixed class with distinct linear affine endpoints; it is not limited to the earlier 67/201 example. The finite affine-fusion input is the previously checked Paper 21/v2, equation (23), with its exact-cylinder interpretation. These outside analytic statements are cited written inputs. Their reported formal verification was not rebuilt locally.

Negative integers are used only to select finite parity cylinders. No negative component label is transferred to a positive integer. Positivity of \(P(n)\), the biconditional assumption and the fixed even degree are explicit hypotheses.

The universal square instance already has a complete local Lean proof from checkpoint 11. This new generalization and the graph theorem are not additional local Lean formalizations.

## Joint parity windows through separate descent clocks

The coordinator independently reconstructed [PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS](../../research/astra-open-range-20261130/explorer_c/PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md).

The real grid uses simultaneous linear and quadratic phases at the actual positive input. If the quadratic frequency is nonzero, the second-derivative estimate is independent of the linear coefficient. If it is zero, the remaining small linear increment is bounded by a geometric series. Two-dimensional discrepancy, followed by the explicit cost of summing grid cells, gives the claimed total-variation margin. The bound is uniform over every prospective pair of grades and every integer physical offset in the established range.

The one-arm controls retain the earlier quadratic descent proof's bound on the actual additive intercept; the linear arm has the simpler monotone grid. At selected dates the two current states therefore lie among only polynomially many translated grid choices. The exceptional sets are unioned on the original parameter space before selecting the true histories. This order avoids an unjustified conditional independence claim.

After discarding an \(O(\sqrt{L\log L})\) boundary region, the available phase budget is proportional to the smaller distance from the two endpoints of the common macro-time interval. Geometrically sized blocks stay within that budget, and the sum of their square roots is \(O(\sqrt L)\). This proves the stated discrepancy for every prefix. Passing from odd integers to primes costs only a logarithmic factor, which is absorbed by choosing the original exceptional exponent more strongly. For clocks \(a=1,b=2\), the root and square reach their respective descent scales together in macro-time.

For disjointness, the coordinator supplied the shorter interval proof now included in the manuscript. A common state above \(L^G\) forces
\[
 |\beta n^2-\alpha n|\le L^D,\qquad \beta N^2\gg L^G.
\]
For a fixed date and grade quadruple, the possible \(n\) occupy an interval of length \(O(NL^{D-G})\). There are only \(O(L^4)\) quadruples. A sufficiently large fixed \(G\) gives any desired negative logarithmic power, including the extra prime-counting factor. This proof also covers early dates, where the real product grid is unnecessary or unavailable.

The theorem is a physical ordinary-parameter statement, but it is not a martingale assertion relative to the complete past, a joint terminal Brownian law, or a distributional comparison of the final small states. Disjoint initial path segments may still enter the same component.

## Verification and publication identity

There are no new scripts or Lean modules in this checkpoint. The recorded local total remains **43 selected Lean root checks**, plus **two separately counted PR224 roots**. The coordinator's proof reconstruction is separate from those kernel checks.

The complete-tree receipt for checkpoint 12 is preserved in [CHECKPOINT_12_INTEGRITY.json](CHECKPOINT_12_INTEGRITY.json). All eleven commands passed on local commit cbb3a0b41177298e8af49a7b04153914c08ce51d, whose tree exactly matches the published tree 739f77b21a564c4d49778abbb0b0f59a6a30fec9.

Checkpoint 13 is frozen before validation. The complete resulting checkout must pass the repository gate, and its tree must match the API-created tree before the branch advances. Those integrity checks do not substitute for mathematical proof verification.
