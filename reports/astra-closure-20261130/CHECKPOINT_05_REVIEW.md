# Fifth continuation checkpoint: positive extremizers and exact state contacts

**Outcome: no full Collatz proof.** This checkpoint records three independently reconstructed written arguments. One constructs long ordinary positive prefixes that resist all competing inverse costs, even in the basin of 1. Another excludes positive-density exact state comparisons with fixed algebraic models on a hypothetical escaping orbit. The third bounds simultaneous binary and ternary contacts at an actual state. None establishes the universal comparison, contact or descent needed for a complete proof.

A fresh GPT-6.2 Astra agent with ultra reasoning joined the continuation after C completed its current packet. The agents remain free to choose a different architecture. The completed original nine-hour pass and the continuation begun at 11:34:37 UTC on 30 November retain separate timing. This report is not a claim that the continuation has run for nine hours.

## Scope and source identities

The coordinator reconstructed the following exact source packets before integration. Local agent commit identities below are provenance, not assertions that those objects are published on GitHub.

| Packet | Local source | Independent review verdict |
|---|---|---|
| [Positive minimizing prefixes](../../research/astra-closure-20261130/explorer_c/POSITIVE_MINIMIZERS_RESIST_EVERY_COMPETING_GRADE.md) | d9cba7f9fe4bcdd750642ac1b6da08befc4010e6 | VERIFIED written deduction using the stated external fixed-total inverse sampling estimate. |
| [Ordered algebraic state contacts](../../research/astra-closure-20261130/explorer_d/ZERO_ORDERED_CONTACT_DENSITY_WITH_ALGEBRAIC_DYNAMICS.md) | 9c49b83addafdfc1e9f6dfc8a6fab3d050005518 | VERIFIED written proof at the fixed-predictor, finite-fiber, actual-state scope. |
| [Mixed contacts at one phase](../../research/astra-closure-20261130/explorer_e/MIXED_CONTACTS_AT_AN_ORDINARY_PHASE.md) | 7628570e37a1aab935d582108e429b53ff89a7a0, with attribution amendment 92107e6bdc077fed3b4459e71ef5b5e39296886e | VERIFIED written deduction using the classical fixed-form p-adic Subspace Theorem. |

These are mathematical proof reconstructions, not local formal verification. The finite replays below check arithmetic interfaces and selected examples. The repository validation gate separately checks the tracked corpus and bounded software regressions.

## Positive minimizers against all rival clocks

Fix a positive endpoint \(v\), and give a genuine positive path with raw clock \(s\) and odd clock \(r\) the inverse cost \(J=2^s/3^r\). Telescoping gives
\[
J=\frac yv\prod_{\text{odd departures }m}\left(1+\frac1{3m}\right)\ge\frac yv.
\]
Because the empty path costs one, every minimizing source is at most \(v\). For each of these finitely many sources that visits \(v\), the first arrival has smallest cost: any additional positive return multiplies the cost by a cycle factor greater than one. Therefore a global minimum exists over every positive incoming path, without a clock bound. Choose the largest source \(x\) attaining it.

At every point on this chosen arm, a cheaper competitor could be followed by the remaining suffix to improve the endpoint minimum. A competitor of equal cost has exactly the same two clocks, by unique factorization; a larger source would contradict the maximal choice of \(x\). The suffix alone also shows that the native prefix has inverse cost at most one, strictly below one at every positive time. This establishes all three claimed predicates along the whole minimizing arm. No genericity assumption or random model is involved.

If \(v=-1\bmod 3^N\), there is a positive all-odd arm of length \(N\) with source \(2^N(v+1)/3^N-1\). Its inverse cost is \((2/3)^N\). Hence the global minimizing arm lasts at least \(N\), and its source satisfies \(x\le v(2/3)^N\).

To place these endpoints in a specified positive component, the manuscript uses the fixed-total sampling estimate stated as Input 3.3 of [Paper 200/v1](https://rstation.ai/problems/collatz/papers/200/v1). The coordinator retrieved its full statement and derivation, including the extra \(h\) ternary digits and the \(1/\sqrt{k}\) factor. At inverse odd depth \(k=BN\), raw total \(2k\), and extra precision \(h=N\), the single residue prescription in the manuscript forces \(v=-1\bmod3^N\). With \(B\) sufficiently large and absolute, the number of such endpoints is exponential in \(N\), and their heights are at most a fixed multiple of \(b(4/3)^{BN}\). Integrality of the composite forces each inverse step to be an actual positive odd step; it is not enough merely to solve an unrestricted affine endpoint equation.

The first-arrival argument remains valid when the target is periodic, including \(b=1\). Two bounded-exponent odd parents of \(b\) are available; at most one can be on its cycle. The chosen nonperiodic parent \(b'\) is never visited by the forward orbit of \(b\). All sampled endpoints first reach \(b'\) at the same two clocks, then first reach \(b\) at a common suffix clock. A minimizing source cannot visit \(b\) before its associated endpoint. That endpoint is consequently the unique state a fixed number of steps before the source's first visit to \(b\). This proves injectivity after minimization, even though the minimizing prefix lengths differ.

Thus, for every large \(N\), exponentially many inputs \(x\le b\exp(CN)\) eventually reach \(b\) and resist every rival inverse cost through time \(N\). Removing the smaller inputs gives a horizon comparable to bit length for fixed \(b\). These inputs vary with \(N\). The result does not furnish one fixed ordinary input whose witness-free prefix continues forever.

The positive extremization is credited against earlier corrected-height minima, division-minimality and PR227's frontier constructions. The synchronized exponential supply is an application of the cited outside theorem, not a new formalized sampling theorem.

## Algebraic predictors: a uniform two-clock statement

The new state-contact theorem fixes a rational dynamical system \(F\), one model orbit \(p_j\), a closed algebraic relation \(V\) and a finite fiber bound \(D\). At each model date, the candidates are the at most \(D\) points of \(V_{p_j}\); a larger fiber contributes no candidates. For any one nonperiodic positive Collatz orbit \(x_i\), the largest order-preserving matching between independently translated length-\(N\) windows of the two sequences is \(o(N)\), uniformly in both translations.

The proof retains the original physical states and both clocks. It is not a theorem about parity words, and the predictor is not allowed to change with \(N\).

The coordinator checked the complete minimality and fiber argument:

1. If a closed subset of the contact relation has positive asymptotic matching capacity, Noetherianity supplies a minimal such closed subset \(Y\). Finite-union subadditivity makes it irreducible.
2. In any matching of at least \(\eta N\) points, the sum of successive physical and model clock gaps is at most \(2N\). A positive proportion therefore has both gaps bounded in terms of \(\eta\). One pair of gaps and one genuine native Collatz word occurs in matchings of positive capacity.
3. On the open set where the required model iterate is defined, these pairs lie in \(Y\cap G^{-1}Y\), with \(G=(F^d,L_w)\). The relative closure is a closed subset of \(Y\) of positive capacity, hence all of \(Y\). Regularity on that open set gives \(G(Y)\subset Y\) at every marked model state. This avoids any assumption about unmarked indeterminacies.
4. Partition successful contacts by the model index modulo \(d\) and by the finite size of the \(Y\)-fiber. One class contains infinitely many distinct physical states. Starting at one date in that class, the affine map \(L_w^s\) injects the initial finite fiber into each later fiber of equal size, so it exhausts the later candidates.
5. One initial candidate must therefore have infinitely many distinct integer outputs under the same affine map
   \[
   L_w(z)=\frac{3^kz+\beta}{2^\ell}.
   \]
   Its fixed point \(b=\beta/(2^\ell-3^k)\) has odd denominator. One rational output makes the initial candidate rational. Unless that candidate is \(b\), the valuation
   \[
   v_2(L_w^s(z)-b)=v_2(z-b)-s\ell
   \]
   eventually becomes negative, which is impossible for an integer minus \(b\). At the fixed point the outputs are all equal. Both cases contradict the distinct physical matches.

The fixed-predictor conclusion includes a finite algebraic readout and arbitrary mistakes at other times. It also includes positive-density sampled physical states when the sample sequence is P-recursive: time and a finite coefficient vector provide a rational companion update after finitely many exceptional leading-coefficient zeros. Arbitrary order-preserving matches, rather than just synchronous dates, are required for this deduction. An escaping orbit has positive lower density of odd departures by its exact logarithmic growth identity, so fixed strides of odd departures are covered.

The coordinator retrieved [Weaver's Paper 106](https://rstation.ai/problems/collatz/papers/106), whose Theorem 1 already proves P-recursive ordinary and fixed-stride odd states imply periodicity. That qualitative conclusion is not claimed as new here. The broader finite-valued observations, errors and independently moving windows are the current statement. The Noetherian method is credited to [Bell, Ghioca and Tucker](https://arxiv.org/html/1401.6659v1); their primary Corollary 1.5 was retrieved and does indeed use zero upper Banach density for rational maps defined along the orbit. The present proof establishes its needed propagation directly and does not import that corollary as a black box.

What remains absent is a positive-density comparison for an arbitrary hypothetical escaping orbit. Eventual periodicity alone would still require exclusion of nonstandard cycles.

## Two arithmetic places at the same actual state

The mixed-contact argument compares a genuine rational state \(p/q\) to one future reference \(a/b\) and one past reference \(c/d\), with reduced denominators coprime to six. Matching \(F\) future raw parities gives binary divisibility; matching the complete incoming word with \(K\) odd steps gives ternary divisibility. With
\[
X=d(bp-aq),\qquad Y=b(dp-cq),
\]
the coordinator checked
\[
2^F\mid X,\qquad 3^K\mid Y,\qquad X-Y=q(bc-ad).
\]
The references can move and need not be periodic. Their determinant is paid explicitly.

The classical two-dimensional fixed-form p-adic Subspace Theorem gives, for nonzero distinct integers \(X,Y\),
\[
2^{v_2(X)}3^{v_3(Y)}
 \ll_\epsilon |X-Y|\max(|X|,|Y|)^{1+\epsilon}.
\]
At infinity use the independent forms \(X-Y,Y\); at each finite place use the two coordinates. A violation of the desired bound makes their total product smaller than the required negative height power. Dividing by the common gcd decreases that product and the height. The resulting primitive exceptions lie on finitely many rational lines. On each such line the left side grows at most linearly in the integer multiplier, whereas the right side grows with exponent \(2+\epsilon\). This supplies one constant depending only on \(\epsilon\), including all exceptional lines and all moving anchors.

The coordinator retrieved Evertse's [Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) through the primary search index after the first direct PDF request timed out. The fixed-form primitive-vector formulation is exactly the one used. The coordinator also retrieved [Bugeaud, Evertse and Győry's Theorem 2.1](https://arxiv.org/html/1708.08290v1), which supplies the already known fixed-integral-anchor version through a squarefree quadratic polynomial. Neither outside theorem was re-proved or compiled locally.

For the actual pair cells \(I(t)=3t/4\), \(E(t)=(6561t+5153)/4096\), a junction \(I^i|E^e\) gives
\[
3^i\mid p,\qquad 2^{12e}\mid2465p+5153q.
\]
The resulting joint bound is uniform over cell orders. The denominator stays the true common cycle denominator under the change of coordinate because each cell output is \(1\bmod3\). The CRT examples realize both incoming and outgoing segments at genuine positive integers of height comparable to \(3^i2^{12e}\); they do not create a periodic return.

The logarithmic-guard family uses a balanced middle with independently swappable disjoint pairs. Its prefix gain stays within a fixed factor of a line segment whose two endpoint gains tend to infinity. On sufficiently late rows this makes the seam a true minimum. The total positive logarithmic correction bounds the minimum above by \(O(s^2)\); bounding the maximum by \(Cs^\lambda\) times the minimum, with \(\lambda<0.4\), bounds the minimum below by \(cs^{1.6}\). Both individual moduli remain at most \(s^{1.5}\), while their product is bounded below by a constant times \(s^3\). The joint inequality therefore yields \(q\ge s^{1/2-o(1)}\), uniformly in the specified family.

The earlier repository [moving-center window argument](https://github.com/GettysburgResearch/collatz/blob/4bec21d9257348588710a3c635af14f4486e72e8/research/astra-closure-attack-20261124/CYCLE_EXTENSION.md) already qualitatively excludes integer cycles in this logarithmic-guard family. The coordinator checked this directly and requested the explicit attribution amendment: its two-window raw length costs approximately \(3.3928\log s\), while the initial height costs at most \(2.3928\log s+O(1)\). The new manuscript does not claim that qualitative exclusion as a fresh breakthrough.

No argument forces an arbitrary positive cycle or escaping orbit to supply references and precisions that violate the mixed-contact inequality. The CRT examples explain why contacts at the critical height alone cannot give that implication.

## Executed evidence

The coordinator independently ran both new Python scripts in normal and optimized modes, inspected their explicit checks, and compared the exact outputs. [Observed replay record](CHECKPOINT_05_REPLAY.json).

- Positive minimizers: 133 fixed-tree test rows, 79 distinct endpoint minima, and 445 full-prefix minima. The proof-derived bound makes all relevant competing sources at most 32,767 in the largest test; those sources were exhausted and their tested orbits were classified. Four elementary examples improve strictly on the all-odd competitor.
- Mixed contacts: 2,464 genuine rational reference configurations, 644 positive CRT pairs with 222,824 ordinary arm ticks, and three exact rational cell laps of assigned raw length 20,912. The sample row has only one expanding guard cell and its designated seam is not its minimum. This is disclosed in the manuscript; no finite example is presented as an execution of the sufficiently-late asymptotic minimum claim.

No new Lean module is added. The continuation retains **29 locally audited auxiliary roots across seven Std-only modules**, with the prior build receipts unchanged. The full positive-minimizer, algebraic-contact and mixed-contact theorems remain written mathematics. The universal positive Collatz conclusion remains unresolved.

