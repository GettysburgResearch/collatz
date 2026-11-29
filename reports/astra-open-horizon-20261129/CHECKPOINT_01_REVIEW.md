# Checkpoint 1 — independent reconstruction

**Verdict: the weighted semiprime theorem survives the coordinator's reconstruction with the stated external inputs. Collatz remains open.**

## Scientific result and source

Explorer A authored [Weighted semiprime sampling](../../research/astra-open-horizon-20261129/explorer_a/WEIGHTED_SEMIPRIME_SAMPLING.md) at commit `763f77ae42ebc73ae23a429f90499038f463677b`, source SHA-256 `aa47b24be3df8712c563e03f80abc117d52fe3a5e2eb9f94910a3787183f3a1b`. The coordinator reconstructed the estimates before importing it.

For fixed \(2/3<a<b<1\), the smaller-prime band \(\exp((\log Y)^a)<p\le\exp((\log Y)^b)\) carries a fraction \(b-a\) of all squarefree semiprimes in an octave. In this band the actual ordinary component bit of \(pq\) becomes independent, in total variation, of the exact smaller prime. The proof permits arbitrary bounded smaller-factor weights, an odd multiplier with \(\log D=o(\log Y)\), and scale-dependent bounded component marks. It does not evaluate the ordinary component mean or give a path from a product to its factor.

## Reconstructed estimates

1. The logarithmic-window Plancherel identity has the correct \(1/r\) and \(1/s\) normalization. The low-frequency and far-frequency errors are \(O(V^{-3})\) and \(O(H^{-2})\).
2. The high moment of the small-prime polynomial uses unique factorization and at most \(k!\) ordered representations, allowing arbitrary bounded complex weights. At \(k=\lceil2\log Y/\log P\rceil\), its exceptional-frequency measure is \(\exp(O_K((\log Y)^{1-a}\log\log Y))\).
3. Jain's primary Lemma 2.6 and its definition of \(\sigma_0\) were checked. The ambient parameter \(Y^2\) covers the four long-prime blocks. Choosing \(1-a<\sigma<1/3\) makes both terms in that bound dominate the exceptional measure. [Primary article and lemma](https://academic.oup.com/qjmath/article/77/2/397/8677316).
4. The long-window prime asymptotic is uniform in the smaller-prime band. Arbitrary logarithmic saving pays for the growing number of blocks.
5. Native fusion is charged on the sparse semiprime scale, using Brun–Titchmarsh separately in every failed binary residue. The \(O(H)\) displacements cancel against the \(O(1/H)\) window kernel. The odd multiplier permutes residues; its growth stays in the error. Tiling by \(D\) translates recovers the full product-octave mean.
6. Signs of the per-prime discrepancies give the Boolean total-variation conclusion. They do not give a relative assertion at each individual prime.

The balanced binary-cylinder and uniform pair-fusion theorems retain the exact source-qualified scope frozen in PR217. Their external formal evidence was not rebuilt here. This review reconstructs the present deduction under those inputs.

## Verification actually performed

The coordinator freshly compiled the Std-only module and separately imported, type-checked and axiom-audited six public roots under Lean 4.36.0. Only `propext` and `Quot.sound` appeared. The finite controls ran in normal and optimized Python with identical output. They check counted lifts, common deadlines, protected visit transport and the finite weighted-discrepancy identity, not the analytic asymptotic.

[Coordinator receipt](CHECKPOINT_01_COORDINATOR_REPLAY.json) · [Author receipt](explorer_a/WEIGHTED_SAMPLING_CHECKS.json).

## A separate attempted global estimate

The coordinator explored full-conductor ternary intercept concentration. Explorer A supplied an exact exponential obstruction to an unrestricted maximum-row estimate: a final odd run concentrates in the cylinder of the negative fixed point. The [proof and positive-window distinction](../../research/astra-open-horizon-20261129/CONDITIONAL_RESIDUE_ATTEMPT.md) preserve this failed target. The [finite census](CONDITIONAL_RESIDUE_CENSUS.json) was independently replayed through all 16-bit native sources.

A genuine dynamical upper bound or ordinary descent is still needed. A new reduction alone does not complete the requested resolution.

