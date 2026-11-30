# Checkpoint 12 — independent review and evidence boundaries

**Verdict: accepted at the written scopes below. Collatz remains open.** This checkpoint follows published commit 2b5b4ef5f0e868bd48cead905c792fa9b3715ccf, tree 1b87eee1f38897cd3017cebd8145d7bed2cba5de. It adds an arithmetic source restriction, quantitative native-block information, two proved limitations of stronger entropy methods, and a conditional probe estimate. It does not establish the universal square premise or a complete forward-orbit bound.

## Prescribed binary root prefixes

The coordinator reconstructed [SQUARES_ON_PRESCRIBED_DYADIC_CYLINDERS](../../research/astra-open-range-20261130/explorer_a/SQUARES_ON_PRESCRIBED_DYADIC_CYLINDERS.md) independently.

For \(n=2^H v+r\), the first \(H+1\) square parities are fixed and the actual remaining source is
\[
 G(v)=2^{H-1}3^g v^2+3^g r v+T^{H+1}(r^2).
\]
Its physical prefix stays large. The lower bound \(|3^g r|\ge2^{(H+1)/2}\) follows from positivity of the actual integer endpoint, so it remains valid for a varying signed residue. This is the key bound in the early range, where the quadratic term can disappear modulo a short binary grid.

The three phase regimes were checked separately. Before and near cancellation, partitioning the cofactor progression by the exact binary denominator makes the quadratic phase constant; the remaining linear phase has large real magnitude and an unbounded binary denominator valuation. The rough-part bound and the stated S-adic Subspace-Theorem interface then give a power-saving geometric-sum bound. After cancellation, the same denominator-valuation argument excludes small rational approximants to the smooth quadratic coefficient. Dirichlet approximation supplies a denominator in the range needed for the quadratic Weyl estimate. The final ranges use the real second-derivative estimate and then monotone counting across a full terminal fibre.

The margins in the residue-class, sieve, frequency and interval-counting costs remain positive with the displayed constants. At the initial clock the polynomial has at most two preimages per binary residue, including the \(H=1\) case. The per-fibre physical grade/reset and all-arm target interfaces were already independently reconstructed in earlier checkpoints; their inputs are retained here with the actual polynomial and its fixed prefix. The target-uniform tail supplies the stated first entrance without a preceding dip.

The coordinator checked Davenport's primary statement of Lemma 3.1 on printed page 7 of the linked Cambridge excerpt; its quadratic specialization permits the unrestricted linear coefficient used here. The Subspace-Theorem and short-interval prime interfaces were checked at the earlier primary-source audits and are explicitly cited in the manuscript. These are written analytic inputs, not new local Lean proofs. The rough-part condition, growing unread cofactor population, and lack of a joint root/square component assertion are load-bearing scope restrictions.

## Moving power blocks and the tangent obstruction

The coordinator reconstructed [POWER_ARM_LARGE_DEVIATIONS_AND_TANGENCY](../../research/astra-open-range-20261130/explorer_c/POWER_ARM_LARGE_DEVIATIONS_AND_TANGENCY.md).

At a fixed low input prefix, the two aligned power states form one affine line modulo the observation modulus. The power derivative bounds the frequency of any slope residue by \(O((m+1)2^{-h})\), even though the actual grade difference depends on the same prefix. Averaging the exact two-line intersection bound gives squared mass at most \(C(m+1)(k+1)4^{-k}\). The resulting Cauchy–Schwarz comparison transfers independent-model exponential block tails, and a finite blocking argument gives the conservative stated concentration constant. Direct residue counting then pays for the small positive fractional extension beyond \(\log_2 X\); the prime version incurs only an extra logarithmic factor.

The entropy conditional on a fixed positive-mass event is explicitly distinguished from entropy conditional on the entire low-bit sigma-field. The latter reveals the line and has only one fresh word's entropy. Earlier native pair normality and Brownian limits are credited to this pass's polynomial-diagonal note and are not claimed again as new.

For the opposite bound, on \(n=1+2^M z\), every power \(n^{2^j}\) has the displayed exact normalized Taylor congruence. The binomial-coefficient valuation is uniform in growing \(j\). After the fixed prefix, adjacent model arms have a counted affine comparison with level difference zero or one and uniformly bounded normalized offset. A burn \(J^2\ll b\ll M\) fuses all \(J+1\) arms with probability \(1-o(1)\) while preserving the fresh high bits. A single fair suffix then gives the common-clock large-deviation lower bound. The loss from returning to the common physical deadline is at most \(J\) bits.

The lower bound prevents the specified full-Haar rare-event estimate from paying the ordinary individual-residue loss at the linear minimum clock. Its large tangent cylinder has no representative in the ordinary parameter octave at that scale. Individual terminal clocks and estimates retaining the ordinary real location are not excluded.

The scalar counted-fusion input was checked against Paper 21/v2, equation (23), and its exact-cylinder formulation. The manuscript cites the outside mathematical statement. No local rebuilding of the outside reported formal verification is claimed.

The coordinator replayed the standalone exact verifier: 14,880 aligned lifts, 150 incidence ceilings, 5,456 tangent endpoints, four simultaneous five-arm prefixes and 20 certified lifts. These finite checks support the algebraic interfaces; the asymptotic argument is written.

## Fractional-root probes

The coordinator reconstructed [DYADIC_SQUARE_OFFSETS](../../research/astra-open-range-20261130/explorer_b/DYADIC_SQUARE_OFFSETS.md).

The strict normalized prefix-offset bound follows by comparing the same word at its preceding negative lift. For \(u=2^k m+j\), the first scalar fusion has level at most \(k\). For the square comparison, freezing \(m\) modulo \(2^k\) makes the low square residue fixed. The remaining divided quadratic polynomial is a permutation on every binary quotient because its divided difference is odd. Thus every residue class has a bounded density relative to one Haar parity class, without a factor \(2^k\) in the averaged error. The available cofactor interval exceeds the tested binary modulus throughout the stated range.

All physical paths in this comparison remain above the fixed boundary through their deadlines. Composing the directed square premise proves the displayed per-probe bound and its independently selected average version. It does not prove simultaneous agreement on the whole mesh or control the ordinary integers between mesh points. The original directed square premise remains unproved.

## A refuted mixed-sign candidate

The coordinator found the exact rational cycle and seventeen-arm certificate in [RATIONAL_MIXED_SIGN_ENTROPY_FLOOR](../../research/astra-open-range-20261130/coordinator/RATIONAL_MIXED_SIGN_ENTROPY_FLOOR.md). Explorer A independently reconstructed the cylinder argument and strengthened it by retaining the fair suffix marginal of each arm. The coordinator then independently checked that strengthening.

Every certified rational arm has eventual grade ratio \(17/27\). Fixing a prefix of length slightly greater than \(27H/35\) at threshold \(3/5\), then applying a binomial tail bound separately to each odd affine suffix and a finite union bound, gives entropy at least \(8\log2/35\). No independence between arms is assumed. This exceeds the proposed closing exponent even as the finite verified range tends to infinity. The specific full-residue entropy target for arms \(1,-1,-3,\ldots,-31\) at threshold \(3/5\) is therefore false.

The exact verifier certifies all first cycles, a uniform prefix deficit of 95,794 and the integer comparisons used in the note. Its transcript digest and full finite output appear in the replay record. The asymptotic deduction is a written argument from the finite periodic certificates and the exact binary-prefix property. The certificate does not rule out other arm families, thresholds, or estimates that retain the least positive representative.

## Verification status and publication identity

There are no additional Lean declarations in this checkpoint. The total remains **43 selected locally replayed roots**, including the complete conditional universal square equivalence, plus **two separately counted PR224 roots**. Those counts concern the specified statements and do not formalize all surrounding analytic manuscripts.

The successful complete-tree receipt for checkpoint 11 is included as [CHECKPOINT_11_INTEGRITY.json](CHECKPOINT_11_INTEGRITY.json). Its local commit was 82849ad2052058d2a28d3802ba6a6605980840db, with exactly the published tree 1b87eee1f38897cd3017cebd8145d7bed2cba5de. All eleven validation commands passed. An initial checkout attempt had inherited the temporary Git-index environment and therefore lacked its own populated index; that setup error was corrected before the successful complete-tree gate. It was not a failed mathematical replay. The successful receipt is preserved without rewriting its recorded scope.

Checkpoint 12 is prepared from explicitly frozen files. The whole resulting checkout must pass the repository gate, and the API-created tree must equal the locally validated tree before the branch advances. Repository integrity and bounded regressions are distinct from proof verification.
