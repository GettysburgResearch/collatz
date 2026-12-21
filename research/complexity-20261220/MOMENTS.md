# Balanced words, trajectories and the cost of convergence

**20 December 2026 · proposed research for review.** Collatz remains open. Use $T(2a)=a$, $T(2a+1)=3a+2$. Write $Q_t(x)$ for the number of odd inputs in the first t steps. The main reduction uses the written one-input estimates in [Renewal](flip_audit/RENEWAL.md). Its analytic claims are outside the Lean proofs.

## 1. Which question would settle Collatz?

Choose a length-$2m$ word with m ones at zero-based positions $i_1<\cdots<i_m$ and set $D=\sum_{j=1}^m 2^{i_j}3^{m-j}$. Sum over the words ending in 00 with $D\equiv 4^m\bmod 3^m$. Put
$$
 B_m^*=\frac{3^m}{\binom{2m}m}\sum\frac1{1-D/4^m},
 \qquad c=\log(2/\sqrt3).
$$

**The open estimate is $\limsup B_m^*\ge c$.** There is no input x to this test. It asks for the weight in one prescribed congruence class. The proposed reduction has three steps.

1. [The finite identity](signed/BRIDGE.md) relates each accepted word to exactly one positive integer $x=(4^m-D)/3^m$ reaching 1 for the first time at date $2m$ with m odd departures. [Lean](lean/TwoCounts.lean) verifies the correspondence and uniqueness. Thus the summands after normalization are proportional to $1/x$.
2. [Bridge §§3–4](signed/BRIDGE.md) transfers this one coefficient to the mass of the whole central strip by [the binomial recurrence](signed/HEAT.md). It gives $B_m^*\to p c$, where p is the ordinary density of reaching 1. The argument requires the translated-class comparison in [Renewal (14)](flip_audit/RENEWAL.md) and the first-visit estimates. A central limit in distribution alone would give no such local result.
3. Every failing integer would have a basin of positive density by [Renewal §7](flip_audit/RENEWAL.md). Thus $p=1$ would suffice. The missing step is getting enough mass at a **single** residue among $3^m$ possibilities, with the real weight and the last two letters retained. An inverse-polynomial absolute error could conceal the entire contribution.

[An alternative ensemble](continuity/BRIDGE.md) restricts to words with at least as many ones as zeros through every prefix up to the final r letters for arbitrarily slowly diverging r. Renormalize by the size of that ensemble. Only the last r letters are needed for the approximate real weight. The congruence still uses all letters.

## 2. How strong is an error estimate?

The [census](signed/CENSUS.md) crosses above the full target at 78. At 80 the 76,849,892 matches give $B_{80}^*/c\simeq1.00219327$. There is no density lower bound of that size. [Rate](signed/RATE.md) allows an excess of order $1/m$ with an unknown constant. The opposite error can reflect exceptionally long successful trajectories.

[Time](signed/TIME.md) and [Expansion](signed/EXPANSION.md) connect asymptotic precision to **individual** successful starts. If $B_m^*\ge pc-O(1/m)$ then $\tau(x)=o(\sqrt x)$ on successes. An expansion in inverse powers of m to every order is equivalent to $\tau(x)=O_\epsilon(x^\epsilon)$ on successes for every $\epsilon>0$. Neither regularity assertion is proved. One long computation supplies a band of contributions to the displaced rows $\tau=5i,Q=3i$. Conversely, cutting at the first maximum of $11t-20Q_t$ gives a rare suffix long enough to control those rows under an assumed time bound.

This suggests aiming for a **subsequence** lower bound with no prescribed rate. Proving a fast rate for all m would silently add a worst-case trajectory question. All lengths here count actual iterations. Predicting the endpoint could in principle be faster.

## 3. Cycles can be separated

For a simpler finite test seek **one** x with
$$
        2.1(4/3)^m\le x<2.3(4/3)^m,\qquad Q_{2m}(x)=m.
$$
[Cycles](signed/CYCLES.md) forces its terminal state onto a nontrivial positive cycle. The Lean theorem uses the explicit correction hypothesis of [Balance](residue/BALANCE.md), which has a written argument and finite replay. [Padding](signed/PADDING.md) constructs witnesses at more than $M/10$ consecutive indices from any cycle of minimum M. It also gives one witness with odd part at most $20m/\log m$. There is no bound on the needed index.

* [Heat](signed/HEAT.md) turns finiteness of the cycle set into a summability question at $Q_{5m}=3m$ in a different interval. [Ray](reverse/RAY.md) gives summability with an extra factor $\log(2m)/m$. Removing that factor is open. [Endpoint weights](slope/README.md) and [strict records](reverse/README.md) give other partial bounds.
* [Clock averaging](signed/AVERAGE.md), [local estimates](signed/LOCAL.md) and [gap](signed/GAP.md) treat unrepeated segments. [Law](signed/LAW.md) links weak convergence of the positive part of one signed count at the arrival date to existence of a logarithmic growth rate on every trajectory. A zero rate on an escape is allowed.

## 4. Prediction and neighboring work

* [One-bit changes](continuity/README.md) treat the sign of the sensitivity across the arrival window and a sharp deadline for excess even departures. [Low bits](micro/README.md) give polynomial tests and the cost of hiding or redrawing input digits under additional comparisons.
* [Computations](logic/README.md) give P-completeness for a modified map preserving all binary parity tables on complete periods and the indegrees. Producing a matching ordinary input is itself P-hard in this construction. The modification and [the planted cycles](slope/PLANT.md) expose weaknesses of arguments based only on these invariants. Ordinary P-hardness remains open.
* [Survivors](survive/README.md) propose the cost $1-h_2(\log_3 2)$ bits per additional step for a small linear extension, even with an unlimited smaller-ancestor test. There is overlap with [PR 251](https://github.com/GettysburgResearch/collatz/blob/44dfe098db0777b2901653d2965de7524989073b/research/inverse-circuits-20261220/mixing/GROWTH.md) and [PR 252](https://github.com/GettysburgResearch/collatz/blob/daf60498b3aad04f8752da19b8c620586ac76219/research/survival-mixing-20261220/ANCESTORS.md). Compare their stronger or complementary restrictions directly. [The shortcut algorithms](https://github.com/GettysburgResearch/collatz/blob/44dfe098db0777b2901653d2965de7524989073b/research/inverse-circuits-20261220/mixing/SKIP.md) address selected survivors. [PR 250](https://github.com/GettysburgResearch/collatz/blob/f333cfef869157d1b746ecee271b8ba0f4e427f9/research/tate-20261220/synchronous/EXISTENCE.md) treats minima in synchronous classes. Equal-date comparisons and arbitrary incoming times are different tests.

[Verification instructions](README.md#verification) include the Python replays, the pinned table and six Lean files. The census generator has a separate command. Review the translated-class comparison, uniform inverse-row lower bound, first-exit subtraction and the two directions of the time implication before using the main asymptotic claims.
