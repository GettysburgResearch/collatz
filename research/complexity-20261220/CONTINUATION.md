# What a bounded first descent can tell us about a fixed orbit

**20 December 2026 · PROPOSED research for review.** [First pass and sources](README.md) · [Reproduction](README.md#verification). The shortcut is $T(2a)=a,\ T(2a+1)=3a+2$. Clocks below count shortcut steps. The oracle $G(X)$ is one bit answering whether a positive integer $X$ drops strictly below itself within its own bit length. The source $x$ is an ordinary positive integer. Write $\tau(x)$ for its first visit to 1, with infinity allowed.

## The two results to review first

**1. A fixed source.** [Signal](oracle/SIGNAL.md) gives an explicit family of positive encoded launches. For $2^k\le x<2^{k+1}$, $m\ge32$, $2m\ge k$, the simplest encoding has $16m+1$ bits and satisfies
$$
      \tau(x)\le8m+k\quad\Longrightarrow\quad G(X)=1
                 \quad\Longrightarrow\quad\tau(x)\le10m+k+100.
$$
Thus one yes certifies convergence of that particular source. If it converges, all sufficiently large encodings answer yes. [Lean](lean/Signal.lean) checks the implication, construction and fixed-source equivalence, including the possibility of extra high bits. The remaining quantifier is substantial. We do not know that each source ever has a yes.

**2. An exact date.** [Clock](residue/CLOCK.md) gives a written reduction of $[\tau(x)=i]$ to **two nonadaptive** descent questions of bit length $O(i+\ell(x))$, using uniform threshold arithmetic for unary deadlines. Recovering the first date up to $t$ takes at most $2+\lceil\log_2 t\rceil$ adaptive questions. The shorter clock rules out earlier visits and gives a one-sided bound on the odd count. The confirmation rejects larger counts and tests the remaining endpoint by a string of halvings. This works even if a nontrivial cycle exists.

The first question alone exactly tests a deadline through 90 million steps. For arbitrarily large deadlines the same clock eventually detects **boundedness** on each fixed input. Compare its limiting bit with the signal above.

| Source behavior | Original clock | Signal |
|---|---:|---:|
| Hits 1 | 1 | 1 |
| Eventually cycles without 1 | 1 | 0 |
| Escapes | 0 | 0 |

A finite change in the clock from no to yes followed by a failed confirmation would certify a nontrivial cycle. We have found no such example. A run of zero answers gives no all-time certificate of escape.

The main proof inputs are [the prefix cover](oracle/DEADLINE.md) and [the mod-nine residue estimate](residue/BALANCE.md). The latter proposes $\rho<1.692$ on every positive segment with distinct inputs greater than 1, using exact arithmetic and direct exhaustion through 2,359,296. A stronger estimate $\rho<1.294$ uses the separately stated large delay input. Only the first bound is needed here. The cover, the balance estimate and the exact clock reduction are written proofs with finite scripts, outside Lean. [Records](oracle/RECORDS.md) gives uniform verification of any specified state and recovery of all running minima, including when there is no visit to 1.

## What changes for prediction?

| Question | Main argument and limit |
|---|---|
| How many input bits are needed to predict parity? | [Prediction guide](prediction/README.md), [late horizons](prediction/HORIZON.md) and [Walsh degree](landing/PARITY.md) propose linear expected classical and quantum input probes for fixed advantage on uniform n-bit starts at $n\le N\le(1-\epsilon)n/\mu$, $\mu=1-(\log_2 3)/2$. The late proof uses several earlier analytic proposals, particularly the transfer in Horizon §§1–2. |
| Which digits of a source matter? | [Sparse bit changes](landing/FLIPS.md) → [ordinary degree](landing/BINARY.md) → [bands](landing/BANDS.md) → [arbitrary masks](landing/MASKS.md). The proposed optimum for squared error shows the most significant ordinary free bits. [Trit changes](landing/TRITS.md) and [ternary degree](landing/DEGREE.md) concern a separate landing experiment. |
| What is predictable about a first hit? | [Arrival clocks](landing/CLOCKS.md) and [bounded tests](landing/SUMMARY.md) treat first-arrival times, odd counts and tests of both. [Phase](orbit/PHASE.md) distinguishes those times from clocks relative to an escaping component. |
| Can hard inputs be close to their initial value? | [Critical guide](critical/README.md) separates a hard one-date dip with a shorter no-merger promise from a count with full no-merger exclusion. [Dip.lean](critical/Dip.lean) verifies both a finite readout and a forced smaller partner, limiting the construction. |
| Can we speed up a finite census? | [Time guide](time/README.md) proposes nearly linear bit time for ranking all states, first drops and mergers across supplied trajectories, with numerical step budgets charged. It also treats independent restrictions on single-tape time, parallel depth and delayed recovery. |

These are different models. A linear lower bound for reading individual input bits leaves open parallel evaluation and arithmetic shortcuts. The search reductions count oracle calls. We have no P-hardness proof or unrestricted sequential lower bound.

## Three concrete gaps to attack

* **Approximation on the encoded sources.** [Signal §3](oracle/SIGNAL.md) and [Binary §5](landing/BINARY.md) would turn a vanishing squared-error upper bound at any degree fraction strictly below $1/2$ on the free **source** bits into convergence, conditional on the stated analytic inputs. Visiting 5 is a control label that would block an argument applying equally to all invariant marks.
* **Rank along one ordinary escape.** [Staircase](orbit/STAIRCASE.md) and [Spectrum](orbit/SPECTRUM.md) constrain merger clocks. [Finite rank](orbit/FINITE_RANK.md) asks for a low-rank approximation bound on a finite complex matrix of first visits, uniformly over targets. It proposes a dichotomy for escape only. No such uniform upper bound has been obtained.
* **Rational closures of one trajectory.** [Denominators](extensions/DENOMINATORS.md) → [two blocks](extensions/BLOCKS.md) → [height](extensions/HEIGHT.md) would force at least linear multiplicative rank for the constructed rational points from a fixed nonconvergent source. A short recurrence alone does not bound this rank. [Sum representation](extensions/SUMS.md), [short periods](extensions/PERIOD.md) and [period separation](extensions/LONG.md) concern finite reductions. The last uses a varying additive constant.

## Relation to concurrent work

[PR 249 at c47976b](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/README.md) supplied the ascent encoding, the critical return and the clock viewpoint. Our exact reductions specialize the question to get deterministic uniform encoders. Its general trajectory reconstruction has different advice or randomness requirements.

[PR 250 at 5705663](https://github.com/GettysburgResearch/collatz/blob/57056632aa4c177ae13cbbe661d563364d2bb947/research/tate-20261220/README.md) studies distributed rank, diagonal recovery and digit masks. Its Optimal note and our Masks note share the same binary proof using Bands. Our version spells out a quantitative loss for misplaced bits and includes sublinear extra queries. The cited trit argument uses our earlier Degree note. Neither that note nor our ordinary comparison assumes the resulting optimal-mask conclusions. The matrix in Finite rank has different observations and a different field from the distributed test.

The [original import](https://github.com/GettysburgResearch/collatz/commit/ce4dba4a2a597c3476e252a8d95fa165d19f12a6) and [first-pass head](https://github.com/GettysburgResearch/collatz/commit/a46e559177507109b9afae60331c6798a8649940) remain available separately. This draft proposes no change to the accepted baseline.
