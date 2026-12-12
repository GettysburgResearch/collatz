# Source checks on 12 December 2026

The starting checkout had 193 pull request heads, including closed
pull requests. The six most recent are pinned below. Main alone omits
all six investigations. A search index of research, claims, literature,
reports, experiments and documentation at the local tips included 7,950
distinct Markdown blobs and 2,161 Lean blobs. These are coverage counts.
A text search does not establish mathematical correctness.

| PR | Head at intake | Subject |
|---|---|---|
| [229](https://github.com/GettysburgResearch/collatz/pull/229) | [5b8a18d5af76c266a52251877620e2b554e6d0d7](https://github.com/GettysburgResearch/collatz/tree/5b8a18d5af76c266a52251877620e2b554e6d0d7) | repetitions and additive constraints |
| [230](https://github.com/GettysburgResearch/collatz/pull/230) | [f5fd2bf15543c05146dcfd4d0561eea82cfcb07b](https://github.com/GettysburgResearch/collatz/tree/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b) | first arrival at 4 |
| [231](https://github.com/GettysburgResearch/collatz/pull/231) | [a73ba2968d8a53010349ba275ee7034a74fad55d](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d) | ordinary descent and inverse entropy |
| [232](https://github.com/GettysburgResearch/collatz/pull/232) | [fa63693e44312363bec66d8d3acb71dd55c68248](https://github.com/GettysburgResearch/collatz/tree/fa63693e44312363bec66d8d3acb71dd55c68248) | pointwise estimates and recovered manuscripts |
| [233](https://github.com/GettysburgResearch/collatz/pull/233) | [52975dae3138620482529508193c898321e9c367](https://github.com/GettysburgResearch/collatz/tree/52975dae3138620482529508193c898321e9c367) | coordinate changes and low bit bounds |
| [234](https://github.com/GettysburgResearch/collatz/pull/234) | [7a521357da683410d34f8963ebe83f1968a6d4cf](https://github.com/GettysburgResearch/collatz/tree/7a521357da683410d34f8963ebe83f1968a6d4cf) | integer fibres and cycle shifts |

## Recovery

I checked the paths identified in the earlier
[recovery record](https://github.com/GettysburgResearch/collatz/blob/7a521357da683410d34f8963ebe83f1968a6d4cf/research/integer-fibres-20261212/RECOVERY.md)
against the pinned trees.

* PR 231 has the [190-bit search transcript](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/dimer/j190.txt)
  and [PowerOrbit.lean](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/powers/PowerOrbit.lean).
* PR 232 has [nine recovered notes](https://github.com/GettysburgResearch/collatz/tree/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered)
  and the [three marked-path Lean sources](https://github.com/GettysburgResearch/collatz/tree/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/marked).
* PR 234 was still advancing at intake. Changes to other authors'
  working trees were left alone. A Git tree cannot account for work
  that was never written down.

## External manuscripts

I inspected the [OpenAI release history](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md)
and the source of the December 11 editions, released December 12.
The [tensor geometry paper](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026)
bounds the cost of representing shared indices in the presence of
two types of error. Its direct application would require an actual
tensor approximation with controlled precision. An ordinary trajectory
does not provide such a representation merely by admitting two digit
expansions. The usable statement for the first argument here is the
binary form theorem of the [abc paper](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026).
The coefficient-height term in that theorem matters because the set
of odd dates can change with the starting integer. This packet makes
no assumption about a separate announcement of results by Alpöge
and a collaborator. No external proof has been reverified here.

## Subsequent cross-checks

During this pass I checked later heads for related work, including
the [polynomial observations in PR 234](https://github.com/GettysburgResearch/collatz/blob/6af041c96d954c6876041ee2695b5811a1c163bc/research/integer-fibres-20261212/directions/FAMILIES.md),
the [passage operators in PR 236](https://github.com/GettysburgResearch/collatz/blob/aeb629d40907cff63813649932ffada17fb5361d/research/dec12_integral_orbits/ladder/PRESSURE.md)
and the [multiple-track carry estimates in PR 237](https://github.com/GettysburgResearch/collatz/blob/f68cda5324fe4fe85331ca250b385e5e543c0428/research/delayed-parity-20261212/cycles/CARRY_BUDGET.md).
The synchronized ordinary predecessor construction can use
[PR 231's logarithmic routing theorem](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/LOGARITHMIC.md).
These references are pinned to the versions consulted.
