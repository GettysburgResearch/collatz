# Checkpoint 10: square compatibility is a complete Collatz criterion

This is an intermediate checkpoint of the nine-hour pass ending at 2026-11-30 07:43:10 UTC. The new reduction is complete at the stated hypotheses; those hypotheses remain open. No full proof of Collatz is claimed.

## The exact arithmetic bridge

[Square compatibility rigidity](../../research/astra-open-range-20261130/explorer_b/SQUARE_COMPATIBILITY_RIGIDITY.md) proves that full positive Collatz convergence is equivalent to equality of the basin-of-one indicators of \(n\) and \(n^2\) for every positive integer. It is enough to impose this equality on three explicit families:
\[
 n=243(2h+1),\qquad
 n=67+2^{20}h,\qquad
 n=3(67+2^{20}h),\qquad h\ge0.
\]
Eventual merger of the two trajectories, with independent clocks, is an equivalent sufficient hypothesis on the same families. The implication from convergence to all these conditions is immediate; the converse is the substantive reduction.

The coordinator and both other agents independently reconstructed the written bridge. Its four native segments are

| Start | Shortcut clock | Odd departures | Endpoint |
| ---: | ---: | ---: | ---: |
| 67 | 19 | 8 | 1 |
| 201 | 14 | 4 | 1 |
| 4489 | 13 | 7 | 1199 |
| 40401 | 13 | 5 | 1199 |

At \(z=67+2^{20}h\), the ordinary prefix-lift identity makes \(z^2\) and \(9z^2\) meet at shortcut date 13 for every \(h\). The larger input differs from its seed square by nine times as much, exactly cancelling its deficit of two odd steps. This is an all-parameter polynomial identity, not an extrapolation from the four seeds.

Let \(f\) be any invariant label and \(J(t)=f(1+t)\). The ordinary two-step identity gives \(J(4t)=J(3t)\). If the two required square equalities hold at \(z\) and \(3z\), the square collision gives \(f(z)=f(3z)\). Their linear seed lifts, followed by three uses of that two-step identity, yield
\[
                         J(2\cdot3^8h)=J(3^8h).
\]
For odd \(x\) divisible by \(3^7\), this forces \(f(x)=f(3x)\). Squaring an odd multiple of \(3^5=243\) raises its ternary valuation above that guard; the square equalities at \(x\) and \(3x\) then give \(f(x)=f(3x)\) on every odd multiple of 243.

The final input is the prior [PR146 stabilized-core descent at 6863d298](https://github.com/GettysburgResearch/collatz/blob/6863d298187af8b2619efbf78cc4b0aa8e627393/research/upper-bit-mergers/STABILIZED_CORE_DESCENT.md). The coordinator checked its extension from component labels to any invariant binary label. Stabilization under high powers of three gives a label invariant under multiplication by two and three. An arbitrarily large CRT lift and four adjacent native-word certificates identify it with the original label at every ternary unit. The exact finite affine descent then makes it constant; every positive orbit enters a ternary unit. Applied to the basin-of-one indicator, whose value at one is one, this proves the converse.

The coordinator independently replayed the pinned verifier with its exact archived dependency. It covered **283** residue classes, with maximum modulus **41,472** and sole boundary input **1**. Explorer A separately obtained the same result. The finite coverage and the symbolic arguments surrounding it are both needed.

## What was actually checked in Lean

[SquareCompatibility.lean](../../research/astra-open-range-20261130/explorer_b/SquareCompatibility.lean) was compiled by the author and independently by the coordinator with local Lean 4.36.0 at commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. It proves the arbitrary prefix lift, the four numerical segments, the universal square collision, and the implication from exactly the three restricted square hypotheses to guarded tripling for an arbitrary invariant label.

The three selected root checks report:

| Declaration | Reported axioms |
| --- | --- |
| SquareCompatibility.four_segments | None |
| SquareCompatibility.square_pair_meets | propext, Classical.choice, Quot.sound |
| SquareCompatibility.square_to_guarded_tripling | propext, Classical.choice, Quot.sound |

The final invocation of PR146's stabilized descent is a written composition with the locally replayed finite coverage. The file does not prove the open square hypotheses, and it does not claim to formalize the entire composed convergence criterion. The cumulative selected finite/algebraic Lean root count is now **40**, plus the two separately recorded PR224 roots. [Exact replay record](CHECKPOINT_10_REPLAY.json).

## Two directed families suffice with a cited analytic input

[Directed sparse square tests](../../research/astra-open-range-20261130/explorer_a/DIRECTED_SPARSE_SQUARE_TESTS.md) gives a second route which does not require the odd-multiple-of-243 family. For \(q\equiv67\bmod2^{20}\), it is enough that
\[
 R(q)\Longrightarrow R(q^2),\qquad
 R((3q)^2)\Longrightarrow R(3q),
\]
apart from finitely many exceptions. Reversing both implications also suffices.

The new application uses the same literal square collision while the two linear arms have different affine endpoints at date 20:
\[
               T^{20}q=2+3^9h,\qquad T^{20}(3q)=1+3^8h.
\]
[Lean Assurance Lab, Paper 225/v1](https://rstation.ai/problems/collatz/papers/225/v1) supplies a directed-disagreement estimate for such distinct branches and every nonconstant invariant binary label. The coordinator opened and checked its exact fixed-class statement. For some comparison-dependent finite \(B\), failure of Collatz would force the count \(E(X)\) of square-test failures to satisfy
\[
                   \limsup_{X\to\infty}
                    (\log X)^B E(X)/X=+\infty.
\]
Each directed cut between \(q\) and \(3q\) must cross one of the two square implications, because their square values agree. Therefore an \(O(X/(\log X)^B)\) upper bound for these failures would close the conjecture. That upper bound is open.

The note imports the weighted-path selection interface from [Paper 227/v1](https://rstation.ai/problems/collatz/papers/227/v1), also checked in its primary text. For an existential fixed integer \(p\), the tests can be restricted to a decidable set with \(o((\log X)^p)\) roots through \(X\), robust under every finite deletion. The fixed \(p\) is not numerically supplied. A completely specified faster-decaying price instead permits successively finer classes and gives a set of size \(X^{o(1)}\). This is an application of the outside selection theorem, not a new proof of that general theorem.

### A signed center certifies the changing positive classes

The changing classes can approach \(q_-=-1048509=67-2^{20}\) simultaneously modulo arbitrarily high powers of two and three. The coordinator exactly replayed \(q_-\) reaching the signed cycle of \(-5\) after 81 steps and its triple reaching the signed fixed point \(-1\) after 39. Their odd counts are 40 and 11. These cycles are disjoint, so the corresponding affine endpoint functions cannot coincide.

Every root actually tested is positive. On a fixed mixed class, evaluating the endpoint functions at the preceding negative lift proves that their positive intercepts lie strictly below their ternary-power slopes. This permits the cited relifting construction into two genuine common-depth binary branches. The directed-disagreement theorem is applied to those branches only after imposing the entire mixed congruence. The signed calculation certifies affine distinctness; it does not equate positive and negative orbit labels.

## What remains to close

The bounded-gap prime-product theorem provides many actual square and product continuations, and the large-progression theorem gives strong physical restart supply. Neither establishes the two directed implications above or equality of the factor and square fates on the elementary three-family test.

The team is now attacking this concrete interface while retaining the freedom to leave it if a stronger direction appears. The rounded-root manuscript also records its prior logarithmic-circle and harmonic arguments explicitly; its expanding-angle finite-block discrepancy theorem is separate from the exact-square arithmetic criterion here.

The outside-only Mazur formal build retains its previously recorded status and was not rebuilt locally. Paper 225's directed asymptotic estimate and Paper 227's full selection argument are written dependencies; their advertised Lean kernels are not local formalizations of those analytic statements. Clean complete-tree repository validation remains a structural and bounded-regression gate, not a proof of the infinite claims.
