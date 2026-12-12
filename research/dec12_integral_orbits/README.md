# Ordinary Collatz orbits and the information carried by their digits

**OPEN.** The goal is to prove that every positive integer hits 1 under
\(T(2u)=u,\ T(2u+1)=3u+2\), or to verify a counterexample.
Both escape and a second cycle remain possible in the current arguments.

## A deterministic reduction

[Three-fifths graph](ladder/GRAPH.md) and [Lean proof](ladder/Ladder.lean)
give a partial map on \(x=4u-1\ge320\) by selecting the longest of at
most three edges. Existence of an infinite walk is equivalent to failure
of Collatz. The only increases are \(u\mapsto 3u/2\) and
\(u\mapsto(9u+1)/8\). They form a partial bijection. An infinite path
could mix increases with decreases.

[Summing downhill runs](ladder/PASSAGE.md) gives two tests by summable
fixed points, one detecting all failures and one detecting escape alone.
It proves a uniform bound for omitting runs of long total duration.
[A second clock](ladder/WINDOW.md) lowers the exponent required for both
tests using a proposed p-adic projection estimate from PRs 230–231.

[The exact radii](ladder/PRESSURE.md) gives a formula for the growth
of word operators and computes the rate 243/256 per completed drop,
using the stationary trit theorem of PR 231. [The leading
mode](ladder/PEAK.md) gives an independent elementary proof for the
operators with uphill moves. After normalization by 3/2, their
limiting trit rows charge negative integers only. On the positive
side the fixed-point question is at the smaller normalized value 2/3.

[The uphill search](coordinates/GROWTH.md) proves the exact connection
to a first 00 or 010 in the parity tape. The finite search through
67 bits of u puts the first such word at date at most 153 for every
positive input below 2 to the power 69.

## Constraints on a counterexample

* [Local digit tests](excursions/LOCAL.md) bounds the fraction of dates
  near a lower barrier from which any prescribed band sees too few hits
  of a fixed binary word in the next logarithmically many steps. The band
  may be at the very bottom. The proof compares sums of rounded quotients
  with a Fourier estimate for one orbit.
* [Finite tests for binary words](coordinates/LOW_BAND.md) classifies the
  words and starting positions admitting the stated uniform count
  inequality. In particular the lower frequency of odd states containing
  111 among their six low bits is at least \(33/512\) on an escape.
* [Integer projections](tensor/PROJECTIONS.md) compares additive energies
  and entropies of full blocks at a common calendar.
* [Balanced inverse paths](independent/CATALAN.md),
  [first passage](independent/FIRST_PASSAGE.md) and
  [negative levels](independent/LEVELS.md) study uniform counts at a fixed
  target and a limiting law along the negative levels of an escaping
  component. The forward positive levels pose a separate problem.
  [Weak descents](independent/WEAK_DESCENT.md) treats the other factor
  in the ballot decomposition and gives an endpoint-uniform mixing law.

## How to check

Run `bash replay.sh` here with Lean 4.36.0, Mathlib revision
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842` available on LEAN_PATH,
Python 3.11+ and a C++17 compiler. The default replay checks the
recorded uphill transcripts. Use `bash replay.sh --growth67` with
Clang 23 and GCC on Linux to also run direct small comparisons and
regenerate the 67-bit search. Each Lean file prints the axioms of
key declarations. The individual notes specify which parts are checked.
The asymptotic counting, analysis and outside mathematical inputs are
written arguments. The separate repository validation commands check
the main project and its existing regressions.

[Source notes](SOURCES.md) identifies earlier interrupted work, branch
versions and the new arithmetic manuscripts. This is an exploratory
packet. No new claim here has received independent project review.
