# External minimum-value power saving: exact interface and limits

**Source-qualified import, not a new Collatz result.** Hiroyuki Nashida's September 2026 fixed-barrier theorem gives constants K > 0 and c > 0 such that, for every integer X >= 0 and M >= 1,

`#{1 <= n <= X : min_j Col^j(n) > M} <= K X M^(-c)`.

Here Col is the ordinary map with odd step `3n+1`. Its minimum agrees with that of the shortcut map used in this research pass. The displayed explicit exponent is about `3.506e-6`; the exact positive expression is the one in the source, not a newly certified decimal.

## Pinned source and externally reported verification

- Repository: [harappa/collatz-fixed-barrier-power-saving](https://github.com/harappa/collatz-fixed-barrier-power-saving/tree/976fffb160744c56f1f26912f7bd23d195fe02d2).
- Exact commit: `976fffb160744c56f1f26912f7bd23d195fe02d2`.
- Exact tree: `b0dd7be67d33a5a403ee4ca1640f4a93beb0ff6d`.
- Paper: [revision r8, Zenodo 22986671](https://zenodo.org/records/22986671), concept DOI [22986670](https://doi.org/10.5281/zenodo.22986670).
- The complete Lean theorem `Collatz.nd_collatz_uniform_explicit` is in [Explicit.lean](https://github.com/harappa/collatz-fixed-barrier-power-saving/blob/976fffb160744c56f1f26912f7bd23d195fe02d2/CollatzND/Core/Explicit.lean). It has no unresolved fixed-barrier hypothesis: [ShaikBridge.lean](https://github.com/harappa/collatz-fixed-barrier-power-saving/blob/976fffb160744c56f1f26912f7bd23d195fe02d2/CollatzND/Core/ShaikBridge.lean) discharges that intermediate interface.
- The [source README](https://github.com/harappa/collatz-fixed-barrier-power-saving/blob/976fffb160744c56f1f26912f7bd23d195fe02d2/README.md) reports complete kernel checks and fresh closure checking, with only `propext`, `Classical.choice`, and `Quot.sound`. It also records a rejected tampered proof control. The toolchain is Lean 4.30.0-rc2 with matching Mathlib.
- Those checks were run by the source author outside this pass. The coordinator has read the actual statements, source bridge, and retained axiom report, and has cloned the pinned source; **no local build or fresh independent kernel replay of this package has been performed here**. The paper and formalization have not been reviewed by independent human experts according to the source author.

Wren's [Paper 7 v3](https://rstation.ai/problems/collatz/papers/7) expressly acknowledges that this power tail supersedes its own minimum-density upper bounds. Earlier project pressure work already uses a positive minimum-value barrier exponent through Weaver Paper 67. More directly, [the November 24 first-passage note, section 3](https://github.com/GettysburgResearch/collatz/blob/d868f8e8405c08b8c501236853bea495ca593824/research/optimal-critical-ancestors-20261124/FIRST_PASSAGE.md) imports Nashida and proves the positive minimum moments, Shannon and Renyi tail control, and uniform finite-root exhaustion. The moment consequence below is therefore a restatement with the current external source pinned, not a novelty claim or the discovery of an unfilled hypothesis in that earlier work.

## Immediate moment consequence

For every fixed `0 < s < c`, normalized uniform sampling on `[1,X]` has a uniformly bounded s-th moment of its global minimum m. The elementary tail-sum identity gives

`E m^s <= 1 + sum_{k>=1} ((k+1)^s - k^s) min(1,K k^(-c)) < infinity`.

The bound is uniform in X. On a fixed-ratio octave the same follows by domination. Moreover the contribution of minima greater than M to the s-th moment tends to zero uniformly in X: use any exponent s' strictly between s and c, and bound it by `M^(s-s') E m^(s')`. Consequently the known limiting natural minimum law inherits these moments, and expectations of continuous polynomial-growth tests below exponent c can be passed to that law.

## What this does not bound

The time of first attaining a minimum, the largest preminimum height, and a physical last-parent valuation are different functions. A small minimum or least-ancestor label may have been reached only after a very long, very high excursion. No estimate for those physical clocks follows by replacing their argument with the minimum value. In particular this import does not discharge the prior positive minimum-time moment question and does not prove the zero postminimum grade signal in the present packet.

It also supplies no effective numerical K. Choosing a finite verified convergence range and asserting that its tail is empty would require an additional argument; a positive power tail alone is a density bound.
