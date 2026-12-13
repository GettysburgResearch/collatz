# Source notes for the December 12 investigation

At the start of this investigation main was at
`ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. The starting inventory
of 215 named remote branches, excluding the symbolic HEAD, contained
17,832 distinct Git file blobs. A full text index included Markdown,
Lean, plain text, TeX, Python and Sage sources. We used it to locate
overlapping arguments. We have not reviewed every individual proof.

| PR | Starting head | Why it matters here |
|---|---|---|
| [229](https://github.com/GettysburgResearch/collatz/tree/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211) | 5b8a18d5af76c266a52251877620e2b554e6d0d7 | Finite circle test, rotation, periodic clocks |
| [230](https://github.com/GettysburgResearch/collatz/tree/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212) | f5fd2bf15543c05146dcfd4d0561eea82cfcb07b | Additive growth, high frequencies, density at 4 |
| [231](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212) | a73ba2968d8a53010349ba275ee7034a74fad55d | Strict record cones, clocks and stationary measures |
| [232](https://github.com/GettysburgResearch/collatz/tree/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212) | fa63693e44312363bec66d8d3acb71dd55c68248 | Fourier restriction, erasures and lifted sums |
| [233](https://github.com/GettysburgResearch/collatz/tree/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212) | 52975dae3138620482529508193c898321e9c367 | Entropy rigidity and ordinary parity bounds |
| [234](https://github.com/GettysburgResearch/collatz/tree/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212) | 85e0e791ee2021a2570f1882660a49d38cb4b568 | Moving bands, signed remainders and cycles |

The following later heads were also used for comparisons and the
explicitly identified written inputs. Neither branch is a dependency
of the local Lean build.

| PR | Later head | Uses |
|---|---|---|
| [234](https://github.com/GettysburgResearch/collatz/tree/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212) | 20b078a76ecd09b2a12f22e931da2d972ed71821 | Negative cycles and exits |
| [237](https://github.com/GettysburgResearch/collatz/tree/c3f835d39544f66026c2ee5580ecc8ccd173a084/research/delayed-parity-20261212) | c3f835d39544f66026c2ee5580ecc8ccd173a084 | Interval counts, odd-state test and real correction |

## Recovery

We checked the file listings at these commits against the
[prior recovery account](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/RECOVERY.md).
PR 231 contains the 190-bit dimer transcript and PowerOrbit.lean.
PR 232 contains the nine recovered notes on real tilts and related
questions, and the three Lean modules on marked minima. The earlier
replays recorded by PR 234 concern named modules only. None of those
listings implies that the real tilt proof is complete. A comparison of
the available older November 20 structural-reset drafts also found
the published arguments at fe40bb6f88e8094290ef01207d9bf7c4798d35d0,
with corrections to the attribution of the starting branch and an
explicit fixed-parameter qualifier in the published version. We did
not replace these with earlier drafts. Work never recorded in a file
or commit cannot be accounted for by this check.

## Arithmetic sources

The [OpenAI update](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md)
of December 12 separates arithmetic tensor geometry (family 382)
from the Diophantine manuscripts (family 383). The abc manuscript
uses the effective truncated Vojta inequality for its explicit
conclusion and gives a separate argument about occupied height scales.
A citation to an announcement or a related formal declaration does
not verify these manuscripts. We do not assume these results in the
local digit test. The separate
[effective subspace discussion in PR 233](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/EFFECTIVE.md)
states the precise conditional use made there of the December announcements.
