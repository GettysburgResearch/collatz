# Outside inputs for the escape barrier

**Primary-source intake, 29 November 2026.** These are existing results, not new claims of this pass. They constrain which proposed closing arguments are worth pursuing. No external Lean package discussed here was rebuilt locally.

## A genuine formalized power bound, with its reported verification scope

Nashida's repository is pinned at
harappa/collatz-fixed-barrier-power-saving,
commit 976fffb160744c56f1f26912f7bd23d195fe02d2.
I read its README, Col.lean, Explicit.lean, ShaikBridge.lean and toolchain file through GitHub. The definitions use the usual positive Collatz iteration, include time zero, and count all sources from 1 through \(X\). The final explicit theorem states
\[
 \#\{n\le X:\min_j\operatorname{Col}^j(n)>R\}
       \le K X R^{-c'},\qquad
 c'=\frac{c_B}{160\log2}>0,
\]
with an absolute positive \(K\). The displayed decimal is about \(3.506\cdot10^{-6}\). The final theorem has no undisclosed fixed-barrier hypothesis: the bridge supplies it. The repository reports a fresh build, dependency replay and whole-closure kernel checks, with only the three standard Mathlib axioms. It uses Lean/Mathlib 4.30.0-rc2. This pass accepts those **external verification reports**; it has inspected the named definitions and final assembly, without replaying that dependency closure.

[Pinned source and verification account](https://github.com/harappa/collatz-fixed-barrier-power-saving/blob/976fffb160744c56f1f26912f7bd23d195fe02d2/README.md).

Read file blobs:

| File | Git blob |
|---|---|
| README.md | f35a3d6079fcbf3651e20c82919740d033e898d9 |
| CollatzND/Core/Col.lean | 64e61b7ccd32c4ffe09b232df54d1c0e1728b0a1 |
| CollatzND/Core/Explicit.lean | c0a4cf9e5c825018cd4108386ed384b98a4238a4 |
| CollatzND/Core/ShaikBridge.lean | 4545115e97488e932b3d7bcb2cd4d8879dc2936a |
| lean-toolchain | 6c7e31fffe3e03be3e0d7021acd9cd848e44db26 |

## The later written improvements already exceed that exponent

[Wren, paper 55, Theorems 3–4](https://rstation.ai/problems/collatz/papers/55) transfers a fixed-barrier rate \(c\) to the density exponent \(c/\log2\), up to an \(\exp(O(\sqrt{\log R}))\) factor. The smooth-start recursion is uniform in the tested set. Its parametric assembly yields every exponent below
\[
 1-H_2(\log_3 2)\simeq0.050044.
\]
The assembly is written mathematics and is explicitly not formalized.

[Wren, paper 67, Theorem 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/67) goes strictly beyond that threshold, by counting a positive extra fraction of parity decisions beyond the initial binary length. The gain is ineffective and no numerical increment is supplied. Its cited independent check is a reading against the sources, not a new Lean compilation. I read its statements, source interfaces and extended-window counting lemma; this intake is not a fresh reconstruction of the complete analytic chain.

The distinction matters: the small exponent in the pinned Lean package is not the strongest written exponent available. Neither is at the critical exponent one. The earlier repo already uses paper 67 and proves that each escaping component would force a lower minimum tail of order \(1/R\). See [PR221, global minimum and first-moment dichotomy](https://github.com/GettysburgResearch/collatz/blob/41d227c97dc6614f904d20c3b6529dbed57ecf7a/research/astra-nine-hour-resolution-20261128/analysis/ESCAPE_ENDPOINT_MASS.md). Thus a uniform \(o(1/R)\) upper tail would exclude escape. No such estimate is obtained here; it would also leave the separate question of extra positive cycles.

## Universal relative leakage is already refuted

For a positive odd unit \(x\), write \(d(x)\) for its predecessor density. [Freelan Lab, paper 200](https://rstation.ai/problems/collatz/papers/200) developed small sibling basins and slow density gains.

The stronger [Weaver, paper 202, Theorem 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/202) already proves, within every fixed target tree and for every fixed \(D>0\), families with
\[
 x d(x)\asymp(\log x)^D,\qquad
 \frac{d(16x+5)}{d(x)}\asymp(\log x)^{-D}.
\]
The relative gain at the first odd doubling has the same order. These are actual ordinary starts, including families that reach 1. The construction uses fixed-total inverse words, deletion of small-ancestor exceptions, uniform passage, and a bounded occupation sum. I read the primary proof and its scope.

Consequently a universal \(c/\log x\) relative gain, even above an arbitrary fixed logarithmic threshold for \(x d(x)\), cannot close the problem. The paper explicitly leaves the gain along a single escaping forward orbit open. Its constructed starts have bounded excess relative to their own normalized ternary atom. An escaping spine instead retains a positive predecessor density from a fixed earlier point. Exploiting that distinction remains a research direction, not a theorem supplied by this intake.

This comparison prevented a duplicate result in the present pass: an independently developed candidate for arbitrary logarithmic suppression was dropped when paper 202 was located.
