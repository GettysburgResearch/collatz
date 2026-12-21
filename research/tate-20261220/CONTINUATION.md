# Fixed neighbors, clocks and inverse winners

**20 December 2026. PROPOSED research, pending independent review.** The conjecture is open. This is the continuation of [the initial rank and packing investigations](README.md). Two finite arguments have Lean proofs. The limits are written mathematics conditional on the sources at the respective statements. They have no claimed independent verification.

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$. One odd return S includes the subsequent halvings. $Q_t$ counts odd departures in t shortcuts. A meeting allows separate times on the two paths unless a common clock is specified.

## Start with the ordinary test

Draw X uniformly from $[2^n,2^{n+1})$ and let Y be X with any **one fixed free bit** toggled, even the bottom bit. Test each for a visit to 1 by $5n$ shortcuts. Let $p$ be the ordinary density of eventual success, $\mu=1-\tfrac12\log_2 3$, and $A$ the expected absolute difference of the two odd counts in the limit of a long common fair binary input with that bit toggled. Then [Ordinary (1)–(2)](adjacent/ORDINARY.md) give
$$
\begin{array}{ll}
 \sqrt n\Pr(\text{exactly one hits}) &\to 2\sqrt{\mu/\pi}\, A\, 2p(1-p),\\
 \sqrt n\Pr(\text{both hit with different odd counts})
                                   &\to 2\sqrt{\mu/\pi}\, A\, p^2 .
\end{array}
$$
Here $1\le A<\infty$. The second line uses the **first** hit of each arm. It supplies a control with strictly positive coefficient even if all integers reach 1. The ratio of the two probabilities tends to $2(1-p)/p$, independent of the chosen fixed bit. The same conclusions apply at $Y=X+1$ with its own binary constant. Also, the first line and the probability of **no free meeting** have the same vanishing criterion, though their coefficients can differ.

In particular the target upper bound is $o(n^{-1/2})$ for the first line's unscaled probability along even a single subsequence. Under the cited inputs it suffices for full positive Collatz. An estimate that also gives that saving for the visit to 5 would conflict with the same inputs.

**Parallel work.** [PR 251, Local Law](https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/LOCAL_LAW.md) also derives the fixed-bit and fixed-translation coefficients and the adjacent free-meeting limit, adapting the signed comparison from this branch to the ordinary block reference. The arguments share inputs and do not constitute independent verification. Here the comparison acts on states and grades at a common time, including smoothed tests for the deadline. It also yields the distribution of the difference in first-hit odd counts.

### Proof map

1. [Ties](adjacent/TIES.md) and [Tail](adjacent/TAIL.md) concern only a shared fair binary input. The chance of three distinct surviving classes from a fixed list is of smaller order than $1/\sqrt n$. At a tie of grades, any new separation contributes to a finite expected count, which determines the leading constant.
2. [Octaves](adjacent/OCTAVES.md) inserts the sign of the grade difference. Outside the three-class error these signed comparisons add. Comparing each neighbor with the same block index lets [#248, Renewal §7][ren] remove the dependence on a fixed ternary residue. Scaling by two and three forces a single constant. A chain of larger angular shifts calibrates it from [#230, Coalescence][co]. [#251, Octave][oct] provided the ordinary alignment and the earlier bounded-gap result. The new deadline argument uses a smoothed upper bound that dominates the exact error.
3. [Sampled rank](adjacent/RANK.md) converts those estimates into a finite random matrix of polynomial size. Almost all its ones, on the relevant scale, occur on rows with a single change. Counting occupied coordinates gives the limiting rank in every characteristic. A separate-input construction preserving the exceptional sum zero remains open.

## Rational neighbors and prescribed landings

For $x=a/3^n$ in any fixed bounded positive interval with $a$ uniform among numerators prime to six, use $Y=S^n x$, $Y'=S^n(x+2)$. [Local (2)](adjacent/LOCAL.md) obtains a total variation limit on ordered **unequal** landings,
$$
          \sqrt n\,\Pr((Y,Y')\in\cdot,\ Y\ne Y')
               \longrightarrow C_3\,(\pi_*\otimes\pi_*)|_{y\ne z}.
$$
Here $C_3>0$ is a separate binary constant, and $\pi_*$ is the trit-unit landing law of [#239][law]. Thus each prescribed distinct pair occurs at leading order. For any diverging budget of further odd returns on each side, the scaled mass of missed meetings tends to $C_3(1-\sum_C\pi_*(C)^2)$ over integer components. The coefficient cannot be removed by excluding a specific pair of landings.

* [Rotation](adjacent/ROTATION.md) gives the elementary finite reduction, including [Lean](adjacent/Rotation.lean). [Window](adjacent/WINDOW.md) proves a weaker converse without the final signed comparison.
* [Small shifts](adjacent/SMALLSHIFTS.md) gets relative errors by chaining even when the angular shift grows arbitrarily slowly. [Prescribed](adjacent/PRESCRIBED.md) gives a direct lower bound. [Current](adjacent/CURRENT.md) is the signed comparison on trit grids, using [#239, Signed §1][signed] to retain the elapsed clock. [Local](adjacent/LOCAL.md) calibrates and removes the sign. Retaining the clock distribution in that result uses [#239, Flow][flow].

The two settings have different input distributions, time units and means. No equality between the ordinary and trit-grid success masses is assumed.

## A separate elementary route to the inverse test

[Align](winners/ALIGN.md) proves a common-clock test for an odd unit x to lose to a better incoming launch at odd depth l. Let $A$ be its total halving count. It loses exactly when some positive w prime to three satisfies
$$
        T^A w=T^A x,\qquad j=l-Q_A(w)\ge0,\qquad w<3^j x.
$$
The witness can be even. [Lean](winners/Align.lean) checks both implications. [Slope](winners/SLOPE.md) forces agreement of the shortest-clock optimum and the intercept optimum when the shortest suffix clock at length $l-t$ saves at most $4t/3$ against the full clock for each $1\le t<l$. On an escape with sufficiently fast growth of phase minima, the two optima must agree permanently at a positive lower density of phases. No such growth hypothesis is known in general.

The next specific target is to force one synchronized witness for **either member** of every candidate descending pair of [#251, Winner pairs §3][wp]. A positive answer would exclude both escape and additional cycles. A witness with too many odd departures, or one only for almost every candidate, would not establish this.

## Replay and review

* [Checks](adjacent/CHECKS.md) has the integer grid, binary tape, exact compiler commands and limitations of the stochastic estimates. Run **python3 -B adjacent/check_rank.py** for the sampled matrix checks and **python3 -B winners/check.py 10** for [the finite inverse tables](winners/tables.txt).
* Run **lean adjacent/Rotation.lean** and **lean winners/Align.lean** here with Lean 4.24.0 and mathlib revision **f897ebcf72cd16f89ab4577d0c826cd14afaafc7** on the import path. The axiom reports for the rotation, finite adjacency bound and aligned witness theorem contain only propext, Classical.choice and Quot.sound.
* The main points to review independently are the conditional block cost before using total variation in Octaves §2 and Current §2, and uniformity in the small initial separation used in the two chaining arguments. Finite replays do not check these inferences.

[co]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[ren]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/flip_audit/RENEWAL.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/ec2fe24dcfd3870ef579f813bc02d95d527fbae0/research/inverse-circuits-20261220/OCTAVE.md
[wp]: https://github.com/GettysburgResearch/collatz/blob/ec2fe24dcfd3870ef579f813bc02d95d527fbae0/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md
[law]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[signed]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/SIGNED.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FLOW.md
