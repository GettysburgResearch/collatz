# Single-toggle audit scope

This is a mathematical proof audit with **PROPOSED** replacements. The target is specifically $r=1$ of [PR 248, Flips (2)][F] at the pinned head, applied to the positive shortcut $T(2x)=x,\ T(2x+1)=3x+2$. The low word has $n$ free bits in $[2^n,2^{n+1})$. An average over a proportional interval of these bits and an assertion at one prescribed sequence of positions are different questions. Only the average is established by this route.

## Narrow verdicts

| Pinned claim | Scope of check | Finding |
|---|---|---|
| [PR 248, Flips (1)][F] | One active interval, reflected difference motion | VERIFIED by [Haar §§4–5](HAAR.md), including the factor from changing the time scale. |
| [PR 230, Slices §6][S] | Every uncovered point supplies a changed bit near its horizontal position on the floor row | REJECTED as a pointwise implication for the open tiles of [Quadratic (2)][Q]. See [Geometry §1](GEOMETRY.md) for an infinite family and a replacement using the preceding integer at an exact birth. |
| [PR 232, Towers (6)][T] | Only the pure $g=1$ count-tie sum used in Haar (2) | VERIFIED WITH FIXES as a written deduction from the rational Subspace Theorem and the scalar pair estimate. [Geometry](GEOMETRY.md) details the slice correction and the conditional restart computation. No statement about all sparse signed multipliers is covered. |
| [PR 230, Spectrum (1)][A] | Integer octaves, bounded invariant-above-cutoff marks | VERIFIED as a deduction subject to the fixed irrationality bound, scalar pair and translated trit inputs spelled out in [Angular](ANGULAR.md). That proof also supplies an extension to the negative half-line. |
| [PR 248, Flips (2)][F] | Mean absolute covariance error for **one** bit, including a prescribed value of that bit | VERIFIED WITH FIXES as a deduction under the inputs of [Single §1](SINGLE.md), via the replacement path proof below. No verdict on the multibit proof. |

These verdicts are confined to the indicated mathematical deductions and their named premises. They do not confer formal verification or integration status on the proposed proofs, branch heads, or underlying arithmetic estimates.

## Which dependencies are needed?

* [Reference](REFERENCE.md) transfers ordinary joint count paths to an unconditioned long binary sample, preserving **the same translations**. It uses short prospective maps, a rational Subspace Theorem estimate and the [scalar pair proof](../logspace_audit/PAIR.md). This route bypasses the need for an active-interval theorem at arbitrary prospective input grades.
* [Geometry](GEOMETRY.md) treats pure powers of three, and [Haar](HAAR.md) averages their tie estimate directly against the initial binomial counts. The second part of Haar derives the mismatch frequency away from tied grades. The return after the activation cutoff is a first return surviving the short integer joining delay.
* [Renewal](RENEWAL.md) uses the pairing argument of [PR 248, Phase (2)][P] and its rational extension. It gives an independent route to natural means, positive basin mass, maximal counts, finite-floor access and the $5n$ deadline. The translated comparison enters [Angular](ANGULAR.md) as well. A density premise alone would leave a missing inference at the rotation averages.
* [Single](SINGLE.md) localizes at a common linear crossing, compares all nearby integer representatives in each chosen cell and grade bin, and uses the off-diagonal density for the last color average. It gives the two constants, their normalizations and the covariance version. The cutoff for the time table is $5n$ **shortcut** steps.
* [Window](WINDOW.md) and [Probes](PROBES.md) are new proposed applications, outside the pinned verdicts. Their one-parity random-high-word variants additionally use [Kernel](../response/KERNEL.md) and its Wiener input. The unpadded count, low-word and four-corner variants describe exactly where these additional inputs can be avoided.
* [Guard](GUARD.md) supplies a rational proof of the distinct-segment estimate in [Two counts](../response/TWO_COUNTS.md), and a second finite certificate with a short lookahead. Its finite soundness uses no probability estimates.

Run the three scripts with ordinary Python 3 and assertions enabled. [check_single.py](check_single.py) encloses the constants rationally and tests the finite toggle and squared Walsh identities. [check_renewal.py](check_renewal.py) checks the finite affine, ternary and inverse-word identities, and the birth example. [check_probes.py](check_probes.py) checks the terminal experiments. None tests a limiting distribution.

The main remaining inference for a convergence application is a **vanishing** estimate for one of the ordinary failure-sensitive tests, or a strict bound of the kind in [Probes (4)](PROBES.md). The equality laws alone allow positive disagreement. A single early finite value cannot establish an all-depth bound.

[F]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/landing/FLIPS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/prediction/PHASE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md
[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
