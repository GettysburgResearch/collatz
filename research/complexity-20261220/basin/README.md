# What survives a first descent through many scales?

**Proposed research, 20 December 2026.** The setting is the shortcut $T(2a)=a$, $T(2a+1)=3a+2$ on positive integers. At threshold $M$, record the first state $U\le M$. At a much lower threshold $N$, record the first state $V\le N$ and the exact number of shortcut steps $D$ between the two entrances. A missing answer has its own symbol. We study a uniform source on $[X,2X)$ with $X/M\to\infty$, $M/N\to\infty$ and $N\to\infty$, including the limit as the source scale grows first.

## What the lower readout tells you

Set $R=M/N$, $L=\log_2 R$. Under the analytic inputs identified in the linked notes, the following estimates hold.

| Observation or task | Conclusion |
|---|---|
| Given $(D,V)$, list candidates for $U$ with fixed positive success | Optimal list size of order $R/\sqrt L$ by [Readout (1)](READOUT.md) |
| Conditional entropy of $U$ given $(D,V)$, for $M\le N^C$ | $L-\tfrac12\log_2 L+O(1)$ bits by [Readout (7)](READOUT.md#2-conditional-entropy) |
| Real position $2U/M$ | Recoverable with error $O_{\Pr}(1/N)$, even though the exact integer remains uncertain |
| Low digits of $2U$ in base three | [Address (3)–(4)](ADDRESS.md#4-a-positive-fraction-of-trits-with-an-exact-entropy-deficit) gives their conditional law and the constant entropy deficit through a small linear fraction of $L$, even with some low binary digits given |
| Predicting the log of the scaled entrance probability | [Address (2)](ADDRESS.md#2-exact-and-rounded-times-give-strictly-different-prediction-errors) gives a strictly positive optimal error. It increases strictly if the elapsed time is rounded into finitely many fixed bins at the central limit scale |

These are inverse prediction results. They impose no lower bound on forward simulation time or arithmetic circuit depth. In particular the list upper bound charges no work for constructing a list.

## Relation to eventual convergence

[Flow](FLOW.md) differentiates the law of first entrance when the threshold decreases by one. The mass at the old threshold moves to the next strict lower record, or disappears into the missing outcome. At any odd launch coprime to three a positive overlap with already present mass is equivalent to actual descent. Summing the overlaps gives the probability of equal all-time minima for independent starts. [Finite §3](FINITE.md#3-the-constant-term-of-the-transfer-sum) gives the entropy of the minimum law as a constant term in the sum of entropy losses from these same transfers. Its vanishing would settle Collatz. We have no computation or estimate determining this constant.

The question motivating this approach was whether a strict upper bound on eventual failure disagreement could beat $0.927511604\ldots\,p(1-p)$ for a uniformly toggled middle-third bit, where $p$ is the limiting failure probability. Such an improvement for $0<p<1$ would imply convergence under [Flips](../landing/FLIPS.md). [Weighted flips](WEIGHTED.md) finds a limitation. Even weighting by the entropy lost in each actual first drop gives the **same** coefficient. The result survives replacing eventual failure by a miss of one through $5n$ steps on an octave with $n$ free bits. This leaves the strict improvement open.

## Proof inputs and order of reading

1. [Entrance](ENTRANCE.md) proves a finite concentration estimate for arbitrary landing sets. It takes as inputs proposed translated interval and strict cone estimates in PRs 237 and 231. The exponent $.08873$ uses the longer translated barrier. A weaker version uses a direct binomial tail.
2. [Profile](PROFILE.md) constructs a table of inverse words giving a limiting density on a real interval and the ternary integers. The density is unbounded but has all finite moments. The empirical moment statement for the actual integer probabilities has a smaller proved range.
3. [Finite §1](FINITE.md#1-date-and-landing-label) separates the date on its central limit scale from arbitrary sets of landing labels. Together these inputs lead to [Readout](READOUT.md) and [Address](ADDRESS.md). Address uses [pair absorption](../logspace_audit/PAIR.md), and its last section additionally uses the translated progression comparison in PR 225.
4. [Flow](FLOW.md) → [Tangent](TANGENT.md) → [Weighted flips](WEIGHTED.md) is the separate route to the disagreement calculation. Tangent treats the exact threshold, where equal multipliers can have different affine constants and choosing the wrong tie convention changes an answer.
5. The minimum and entropy results in [Finite §§2–3](FINITE.md#2-finite-minima-retain-all-the-entropy) use the deterministic transfer formulas. The two-copy conclusion additionally uses Flips. The constant term split by minimum uses pair absorption.

All six local Python checks can be run with the packet verifier or individually using Python 3.10 or later and no external dependencies. They test finite identities and examples. They do not establish the asymptotic inputs, determine the behavior of unknown launches, or certify the written proofs formally.
