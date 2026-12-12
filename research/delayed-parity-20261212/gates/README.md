# Joining an ordinary climb from below

**Exploratory written proofs, 12 December 2026. Collatz remains open.**
The shortcut map is \(T(2k)=k,\ T(2k+1)=3k+2\). A visitor starts
at a smaller positive integer and reaches a specified forward state,
possibly on a different clock.

* [Full binary expansions](GROWTH.md) bounds the proportion of
  **digits** belonging to runs at least a fraction \(\delta\) of
  a state's length. On every nonrepeating positive odd orbit
  the upper proportion is at most
  \((1-\delta^2)(1-1/\log_2 3)\). There is a separate bound in
  terms of the logarithmic growth rate when it exists and is
  positive.
* [Realization of absorption patterns](REALIZATION.md) answers
  the converse question for the Haar crossover in the
  [grid notes](../grid/ABSORPTION.md). Two finite-sublist tests
  characterize all limiting triangle lists. A list with total
  height M is approached by \(2^{(1-M+o(1))k}\) odd shifts modulo
  \(2^k\), the best possible exponent. [Variance](VARIANCE.md)
  gives the exact exponential cost of reducing the expected
  disagreement count. A single initial precision range is optimal.
  [Terminal ties](TIES.md) gives the corresponding cost for
  increasing the probability of exact count equality, or of
  any gap of size \(o(\sqrt{k})\) or less. It also gives joint
  rates for any finite selection of absolute moments of orders
  from zero through one. Here a single final precision range
  is optimal.
* [Inverse branching](BRANCHING.md) gives at least a constant
  times \((743/500)^s\) odd starts in \((N-2^s,N)\) that meet
  \(N-2^s\) at date \(2s\) with s odd moves, for every sufficiently
  large s and every positive N divisible by \(2^{2s}\). Its odd
  part lowers each such start by a factor greater than \(2^s\).
* [Prescribed descent](STEER.md) constructs an infinite class
  of Mersenne exponents k for every requested delay h and reduction
  s. It counts at most \(3(h+s)+30\) further steps after the delay.
  For every \(\alpha<1/3\) there are exponents with mandatory
  logarithmic delay for all counted siblings where the construction
  still lowers the ordinary odd source by a factor \(>k^\alpha\).
* [Exponent windows](EXPONENTS.md) reduces **all** counted
  siblings of all dyadic lifts early in a long climb to comparing
  smaller exponents. In every K-window the limiting proportion
  with an exponent drop at least \(a\sqrt{\log_2 K}\) by a
  logarithmic deadline is \(\operatorname{erfc}(a)\).
  There is also a formula inside thinning delayed slices.
  The window laws use the cited PR 231 estimates.
* [More than two arms](SEPARATE.md) gives a positive lower bound
  on the first-merger coefficient for any fixed number of arms
  with sufficiently large minimum grade gap, uniformly in the
  offsets and total spread. It uses PR 233 and the [wide-range
  comparison](../probe/WIDE.md). Two applications cover an
  ordinary four-term progression and five fixed translates.
* [Consecutive starts](CONSECUTIVE.md) gives a sharp transition.
  For two through five consecutive starts the first counted merger
  has a power-law tail. Every six-block merges a pair, with exact
  tail \(2^{1-n}\) for \(n\ge5\). Seven starts suffice for a
  uniform deadline of four shortcut steps.
* [Odd starts only](ODD.md) proves that every 18 consecutive odds
  contain a counted merger, with an exact test for late mergers.
  Every 25 consecutive odds have a pair by date 10, whereas 24
  can avoid merging for arbitrarily long.
* [The entire ascent](PRECISIONS.md) treats
  \(x\equiv1\pmod{3^h}\), x odd, and **every** date
  \(0\le i\le v_2(x+1)\). In any window of N positive precisions h,
  outside a fraction tending to zero, every visitor requires at least
  \(i+h+(0.4608)\log_2 N\) odd departures. This numerical rate
  uses the cited irrationality exponent bound. There is a separate
  elementary lower bound of order \(\log\log N\) on the surplus.
  The proof charges either a small positive iterate or a visit near
  a power of two. It leaves sparse exceptional precisions open.
* [All centers](CENTERS.md) classifies scaled reductions at arbitrary
  centers by binary prefixes of a finite list of actual positive
  iterates. The moving minimum in (3) must diverge to exclude escape.
  Its divergence is unproved.
* [A specified joining edge](SHADOW.md) gives exact minimum clocks
  when the visitor arrives by the opposite last edge on a climb of
  i consecutive odd moves. The visitor needs more than twice i odd
  departures with an excess tending to infinity. The argument also
  treats lifts of supercritical periodic words.
  [The finite certificate](FINITE.md) gives the exact minima through
  117. At dates 41 and 53 they are respectively 103 and 127 odd
  departures, or 139 and 170 total steps. Returns with intervening
  even steps require separate treatment.
* [Unrestricted visitor times](DENSITY.md) bounds the probability
  of a smaller meeting anywhere through a prescribed initial ascent
  among those ordinary lifts. Averaged over an N-window of h the
  bound is \(O(1/\log N)\) plus a vanishing finite-size error.
  For periodic lifts, (1) gives a weighted summability theorem
  for visitors using different last edges.

[PR 228](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/sibling/OPTIMAL_ANCESTORS_THROUGH_THE_FULL_ASCENT.md)
provides the prior signed comparison and exact ring problem.
[PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/README.md)
provides the dyadic returns motivating the clock test. The estimates
here concern restricted climbs. The general question of forcing
a decrease along the selected returns of one fixed source remains
unresolved.

## Replay

From this directory, `python3 -B check_gates.py` completed successfully
with assertions enabled. It verifies the signed constant below 6,
the integer inequalities certifying every minimum through date 117,
and an explicit positive pair at each of these dates. The output
rows are in [FINITE](FINITE.md). The asymptotic results are written
arguments, with no Lean replay claimed.

The following commands also completed successfully with assertions
enabled in this directory.

* `python3 -B check_exponents.py` checked 12,868 ordinary comparisons
  including 289 positive cases, the pilots through \(h=s=128\), and
  two large modular witnesses. At \(k=311539574540146851083\),
  \(\nu_2(3^k+5)=64\) and every gap 1 through 64 meets by
  native date \(k+64+2879\).
* `python3 -B steer_exponents.py` built and checked 4,608 exponent
  classes plus three CRT intersections. For \(h=J=64,\ s=256\)
  the constructed k has 661 bits and its counted merger uses 496
  dates after the delay.
* `python3 -B check_blocks.py` checked the ordinary five-block
  witnesses and the prefix sets and signed pilots in [ODD](ODD.md).
* `python3 -B check_branching.py` verified the base cases and
  strict transfer inequalities on all 4,374 ternary units modulo
  \(3^8\), plus the separate 162-unit upper certificate.
