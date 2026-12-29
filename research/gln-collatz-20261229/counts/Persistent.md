# A single cutoff can work at every sufficiently large horizon

**Explore · PROPOSED.** This sharpens [Path §5](Path.md). With
the same endpoint progression input as [Split](Split.md), one
can reverse the order of the path choice and the limit inferior.
The path may depend on the failure. In a fixed cycle-slope region
it can even have eventually periodic increments.

Use any of the three families D and regions W of Split, or all
failures with no regional restriction. If D has minimum M, then
**one infinite admissible path** satisfies
$$
 \liminf_{N\to\infty}\frac1N\sum_{t<N}
  \sum_{\substack{1\le x\le2^t,\ Q_t(x)\ge h_t\\(t,Q_t(x))\in W}}
        \frac{3\mathbf1_{x\equiv2\bmod3}-1}{x}>.018/M.          \tag{22}
$$
Thus an upper bound for each fixed infinite path suffices, even
if the starting time for that upper depends on the path.

## 1. Concentration of the auxiliary bits

Use the infinite walk from Path §5 for D, on independent fair
bits, *without* changing the inputs to the finite signed sum.
Write $Y_t$ for the displayed sum at its random cutoff. The
expectation of the averages satisfies the strict limit inferior
bound, by the proof of Path on D and the uniform projection error
in Split §2. The $Y_t$ are uniformly bounded by (12) of Binary.

The deterministic boundary in (18) satisfies
$b_{i+d}-b_i\ge(4/7)d-1$ at every i by monotonicity of the
running maximum. If the minimum defining $K_i$ is restricted
to $i\le j\le i+l$, the result differs from the full minimum
with probability at most $C e^{-c l}$ uniformly in i. Indeed
a later value doing better even than the candidate at i
requires at least $(4/7)d-1$ successes in d tosses for some
$d>l$. Sum the tilt estimate preceding (11) in Binary.

For $t<u$ truncate only $K_{t+1}$ with $l=u-t$.
The resulting summand is independent of $Y_u$, since the
latter uses only bits strictly after $u+1$. Consequently
$|\operatorname{Cov}(Y_t,Y_u)|\ll e^{-c(u-t)}$. The centered
sum to N has variance $O(N)$. Chebyshev and Borel–Cantelli
on $N=j^2$, followed by boundedness between squares, give
almost sure convergence of the centered average to zero.
This proves (22). The probability space here supplies a
cutoff, not a probability distribution on possible failures.

## 2. Eventually periodic paths for an individual rational slope

In the third row of Split, let the eventual cycle of M have
shortcut period p and r odd terms. Then $r/p=\alpha$ and
$q_{t+p}=q_t+r$ eventually. The same identity holds for
$b_t$, since the running maximum of $q_t-(4/7)t$ is eventually
realized within the most recent p dates. Indeed advancing a
full period strictly improves the score on the periodic tail,
and the finite initial part eventually falls behind. The same
argument for the preceding running maximum gives periodicity
of the record flags.

The law of $K_{t+p}$ is therefore the law of $K_t+r$ eventually.
To turn this into one legal path choose one uniform real
$u\in(0,1)$ and take the lower u-quantile of $K_t$ at **every**
date. The increments remain zero or one, since the original
coupling gives $K_t\le K_{t+1}\le K_t+1$ almost surely and
these two stochastic inequalities pass to quantiles. Form the
same clamped cutoff from these quantiles. For every fixed u
it eventually advances by r every p steps, since $\alpha>.63$.
Its marginal at each date is unchanged, so the expectations
of the averages retain the bound of (22).

For every such path the averages have an actual limit. At any
fixed finite launch cutoff, all starts outside D eventually
leave W. For a fixed x in D the differences $Q_t(x)-h_t$ are
eventually periodic, by taking a common period of its cycle and
the cutoff. The discarded tail is uniformly small by (12).
This proves existence of the limit. Bounded convergence in u
now gives a choice of u with limit strictly above $.018/M$.
No numerical bound on the period or transient of that cutoff
has been obtained. This argument gives no periodicity on escape.
