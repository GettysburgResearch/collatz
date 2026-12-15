# Which estimates would force ordinary Collatz?

**Exploratory packet, 14–15 December 2026. The conjecture remains open.** For the positive shortcut $T(2x)=x$, $T(2x+1)=3x+2$, write $Q_n(x)$ for the odd departures through n steps and $b_n(x)=2Q_n(x)-n$. The standard cycle is $1,2$. Failure means either reaching another positive cycle or escaping to infinity. All logarithms with base indicated have that base.

Start with the first two sections below. The [initial review](START.md) records the original three bets. The final priority order changed after finding an elementary way to compare signed reciprocal sums and an amplification of small cycle basins in one narrow band of the odd-count histogram.

**Evidence.** All written theorems here are **proposed**. An elementary argument requires no previous analytic conjecture. A source-qualified argument uses the indicated earlier draft results and their dependencies. Each note gives its own scope. Finite scripts check examples, normalizations, or identities. The Lean modules check the individual reductions listed in the [formal guide](formal/README.md) and [single-clock guide](trits/README.md). The asymptotic theorems in this guide have not been formalized.

## 1. First priority for a proof audit — one signed row

Initialize $c_0(y)=1/y$, $d_0(y)=0$ for $y\ge3$. With $U h(y)=h(2y)$ and $V h(y)=\mathbf1_{y\equiv 2\bmod3}h((2y-1)/3)$, omitting the second branch when disallowed, iterate
$$
 c_{n+1}=(U+V)c_n,\qquad d_{n+1}=(U+V)d_n+(V-U)c_n.
$$
Then
$$
 F_n(y)=d_n(y)/n=\sum_{T^n x=y}\frac{b_n(x)}{nx}.
$$
The main elementary implication is
$$
 \boxed{\quad v\text{ never reaches }1\quad\Longrightarrow\quad
         \liminf_n F_n(T^n v)\ge 1/(8v).\quad}
$$
Consequently it suffices to show $\liminf_n\max_{3\le y\le4^n} F_n(y)\le0$. **This upper estimate is open.** The finite cutoff works because $T^n v\le(3/2)^n(v+1)$.

A signed statistic could have lost a single fixed witness among negative contributions from much larger starts. The following three notes address that problem.

1. [TWO_DATES §2](coordinator/TWO_DATES.md) bounds large negative excursions by using successive records of the logarithmic multiplier. At each record a whole integer interval supplies enough free parity bits for another part of the path. The multiplicity loss is paid separately on each interval.
2. [ONE_DATE](independent/ONE_DATE.md) charges one start at many short strict records. At a nonperiodic target each cut state specifies its date. On an extra cycle, using multiples of its period transfers a negative contribution to a positive one at exactly the same target.
3. [UNIFORM_SIGN](coordinator/UNIFORM_SIGN.md) makes the comparison uniform over every target and period. If $P_n,N_n$ are the positive and negative contributions to $F_n=P_n-N_n$, then
   $$
         N_n(y)\ll n^{-1/4}\ln^3(2+n)
          \left(1+\sum_{\substack{T^n x=y\\ b_n(x)\ge n/400}}\frac{b_n(x)}{nx}\right).
   $$
   For periods longer than $\lceil\sqrt n\ln(2+n)\rceil$, including nonperiodic sites, the 1 alone suffices in parentheses. This also limits what an argument based only on cancellation of the two signs can achieve.

For the converse under analytic inputs see [RESPONSE](independent/RESPONSE.md) and [RESPONSE_LAW](independent/RESPONSE_LAW.md). A distinct target for a direct estimate is the second difference of **unsigned** $c_n$ in [THREE_DATES](algebra/THREE_DATES.md). Its normalized absolute sum gives exactly $\nu$ times the density of escapes, $\nu=\ln2-\frac12\ln3$. Overlap of consecutive positive increments gives the corresponding extra-cycle density. [RANKS](algebra/RANKS.md) reconstructs the sorted row including the harmonic background. [SOURCE](algebra/SOURCE.md) retains both time and grade.

## 2. First priority for excluding cycles — the narrow band

This argument is source-qualified, principally on [PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md). It allows escapes throughout the cycle test.

Choose a uniformly random integer x in $[2^n,2^{n+1})$. Put $\mu=1-(\log_2 3)/2$, $L=\lfloor n/\mu\rfloor$, $Z=L/2-Q_L(x)$ and $w=\lceil\log_2(n+1)\rceil$. Measure only
$$
 B_n=2\Pr(Z>0),\qquad J_n=\sqrt{\pi/(2\mu)}\,(\sqrt n/w)\Pr(w<Z<2w).
$$
[MAJORITY](trits/MAJORITY.md) gives
$$
 B_n\to1-d_{\rm escape},\qquad
 \lim_n(J_n-B_n)\gg\sum_{C\text{ extra cycle}}\operatorname{period}(C)
$$
with shortcut periods and an absolute implied constant under its inputs. A small cycle basin could hide in a broad statistic. Here its small drift per lap increases its time in the narrow band. The lower bound on the mass entering the cycle pays for the reciprocal of that drift. Check §§4–5, especially the local clock estimate and disjointness of the entering families.

The two missing bounds are $\limsup B_n\ge1$ for boundedness and $\liminf (J_n-B_n)\le0$ for exclusion of extra cycles. A weaker but consequential intermediate target is an $O(1/\sqrt n)$ upper bound at the **one exact grade** $Q_L=\lfloor L/2\rfloor-w$ on an unbounded subsequence. By §7 this would leave only finitely many positive cycles. Values of n accessible by direct simulation cannot decide these limits.

## 3. How much arithmetic freedom is actually required?

* [LOCAL_WINDOW](coordinator/LOCAL_WINDOW.md) gives an individual count in **every** prescribed terminal trit class of a strict inverse path with central grade q. For a unit target the count is asymptotic to $\Lambda(y)\binom nq/(3^q M)$, $M=3^l$, if $\log_2 M\le (\mu-\epsilon)n$. Above the threshold by a linear margin the occupied fraction tends to zero. [JOINT_WINDOW](coordinator/JOINT_WINDOW.md) gives the joint total-variation result with parity bits.
* [BRIDGE](coordinator/BRIDGE.md) removes the strictness restriction. The same formula at any **fixed** positive unit has the full ternary density H in place of $\Lambda$. For moving targets a delay of order $\sqrt n$ already affects the count. The second cut at the largest multiplier removes any bound on the size of y. [THIN_PEAKS](coordinator/THIN_PEAKS.md) uses one residue class in a test for both types of failure.
* [UNWEIGHTED_TV](algebra/UNWEIGHTED_TV.md) needs only the starts $J^k,2J^k,\ldots,J^{k+1}$ for $J=3^m$ and any fixed positive integer k. At $10(k+1)m$ steps the fraction above two tends to the ordinary failure density. Comparing that histogram with the one at $11(k+1)m$ gives the escape density in total variation. The main inputs are PR 231 and [PR 230, PAIR](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md).
* [MEETING](trits/MEETING.md) and [LAGS](trits/LAGS.md) use neighboring starts. At $5n$ steps condition on different pairs of state and odd count. The conditional probability of different states tends to $1/2$ under convergence and is at least $1/2+p/6$ in the limit if p is the failure density. Two alignment distances of order $\sqrt n$ isolate escaping components. These conclusions use additional joint and angular limit theorems.

All these statements permit the starts to vary. In particular a large number of valid inverse words in a prescribed progression gives no freedom to resample the remaining digits of one fixed ordinary start.

## 4. What became of the initial directions?

| Direction | What survived | First missing step |
|---|---|---|
| Positive trit endpoints | [Lean witness and decoder](formal/README.md), [single admissible total](trits/README.md), [arithmetic transport](formal/TRANSPORT.md) | Exclude the specified integral witnesses uniformly over unbounded lengths. The Lean theorems take this premise explicitly. |
| Cancellation over $\mathbf F_2$ | [LEADING](algebra/LEADING.md) compresses the equations. [FILTERED](algebra/FILTERED.md) identifies arbitrary row descent at each cutoff with a graph merger. [AFFINE](coordinator/AFFINE.md) lifts a synchronization identity to integral coefficients. | Establish mergers below the requisite ranks. Larger linear combinations alone cannot bypass the graph test. |
| Inverse mass | [ENVELOPE](coordinator/ENVELOPE.md), [LINEAR](weights/LINEAR.md) and [RAYS](weights/RAYS.md) identify surviving contributions with actual components. | Force the limiting increments to vanish or exclude every infinite selected ray. |
| New Fourier route | [DILATION](global/DILATION.md) recovers simultaneous parity limits. [FILTERS](global/FILTERS.md) makes one finite right derivative of an admissible filtered series sufficient. [LEFT](global/LEFT.md) gives a negative-cycle obstruction on the other side. | Obtain one-sided regularity at zero for a filter with nonzero coefficient sum. |
| Critical negative tree | [TREE](formal/TREE.md) determines local empirical rates. [LOOPS](weights/LOOPS.md) and [JOINT_POWER](weights/JOINT_POWER.md) reduce zero moment pressure to integer collisions and relate it to joint Fourier integrability. | At bias $1/3$ even the sixth moment pressure bound is open. These auxiliary estimates alone would not prove convergence. |

Further navigation is in the [global guide](global/README.md) and [weights guide](weights/README.md). For finite stopping times, [TRACE](independent/TRACE.md) tests all terminating starts by a rate at the address 8. [NEAR_FAIR](independent/NEAR_FAIR.md) treats a quadratic logarithmic bound. Those questions by themselves allow starts which never terminate.

## Replay

From a clean repository root with Python, Bash and Lean 4.36.0 on PATH, run

```bash
python -X utf8 -B tools/validate.py --regressions
python -X utf8 -B research/closure-20261214/replay.py -j 4 --lean
```

The [packet runner](replay.py) runs the Python scripts in the seven subdirectories and, with the flag, the two Lean groups. It propagates failures. [formal/replay.sh](formal/replay.sh) builds in a temporary directory. The repository validation checks integrity and its own bounded regressions. Both checks leave the analytic inputs and the open inequalities above for mathematical review.
