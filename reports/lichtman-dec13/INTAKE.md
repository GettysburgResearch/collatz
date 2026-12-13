# Inputs and replay for PR 240

The [research guide](../../research/lichtman-traces/Guide.md) distinguishes
the direct application of the prime-pair estimate from the binary
field experiments. This is an exploration on top of main
`ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`.

## Survey and recovery

The survey included 218 branch names and 196 numbered pull-request
heads. We inspected the research map, relevant source families and
overlapping recent work selectively. The inventory does not certify a
review of every proof or file. For the interrupted work we found the
following saved results, consistent with the
[earlier account](https://github.com/GettysburgResearch/collatz/blob/9a226d22de6c448723039e9f7e15a327554c3874/research/integer-fibres-20261212/RECOVERY.md).

* [PR 231](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212)
  has the dimer transcript at j190 and the combined PowerOrbit file.
* [PR 232](https://github.com/GettysburgResearch/collatz/tree/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212)
  has nine recovered notes and the separate Marked, Uniform and
  Window Lean sources. The survey cannot account for unsaved work.
* [PR 237](https://github.com/GettysburgResearch/collatz/tree/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212)
  supplied prior harmonic, trace and projection arguments.
  Masks uses [the later MEET snapshot](https://github.com/GettysburgResearch/collatz/blob/3cfd6f70ca3fca9dabe8a03cc2531ab3f263314e/research/delayed-parity-20261212/trace/MEET.md).
* [PR 238](https://github.com/GettysburgResearch/collatz/tree/1e8719650267d2585064d650bf0eb35f457a9d84/research/dual-trace-20261213/twins)
  already addresses short shifts and the digital sieve.
  [PR 239](https://github.com/GettysburgResearch/collatz/tree/aa0243f66b1fa7814af0e236f5ba05f9651bc7b5/research/trace-fibres-20261213)
  contains a separate trace survey.
* For the external result we used [the manuscript](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
  directly. The linked social post was inaccessible. The arithmetic
  tensor and abc discussions in [OpenAI math](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md)
  were background. No statement here assumes that abc or recent
  announcements on general Diophantine problems settle the orbit bounds.

## Executed checks

Fetched the published branch into a separate detached worktree at
`4fa77c26c2f964d9b004bf4a7706eccf60becc48`, tree
`de8f5b9eeaf9b09073a5dd684a1db10a9b09b625`.
The following checks completed there, writing Lean object files
outside the checkout. Later revisions to the point comparison and
short-difference criterion are written arguments.

* `python -X utf8 -B tools/validate.py --regressions` passed.
* Lean 4.36.0 with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
  compiled all 17 files with `-DwarningAsError=true`. Put the fresh
  output directory and Mathlib paths on LEAN_PATH. Build TraceEight
  before Windows and Contacts, then Contacts before Synchronize.
* Ran all 20 check*.py files in the four research directories
  with Python in UTF-8 mode and bytecode output disabled, from
  their respective source directories. This includes the C++ moment
  calculation, strict descent through 1,048,576, 40 centered variance
  identities, 3,995 carry tests and 640,000 orbit prefixes for the
  one-point bound. All completed successfully. The external calculation
  through the larger floor cited in Short words §7 was not rerun.
* The checkout remained clean. These results establish finite checks
  and the stated Lean coverage. They cannot verify asymptotic arguments
  or exclude a counterexample outside the tested ranges.
