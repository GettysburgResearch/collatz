# Relative mixing beyond the input length

**20 December 2026 · PROPOSED, not independently certified.** For the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ let $G(t;n)$ consist of $0<x<2^n$ staying strictly above $x$ at dates $1,\ldots,t$. Let $A(t;n)$ impose also that no smaller positive integer reaches $T^t x$ at **any** time.

Write $H=h_2(\log_3 2)$ for binary entropy in bits. The [previous sandwich](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SANDWICH.md) bounded the extra log cost for divergent sublinear $k$ between $0.05004447\ldots$ and $0.10128516\ldots$ bits per additional step. We propose that the lower cost is sharp up to a **bounded total error**, even on a small fixed linear extension. For $E=G,A$, some $\delta>0$, every fixed $D>0$ and $0\le k\le\delta n$,
$$
 \frac{|E(n+k;n)|}{|E(n+k;n+k)|}
               =2^{-k}(1+O_D(n^{-D})),\qquad
 \frac{|E(n+k;n)|}{|E(n;n)|}\asymp 2^{-(1-h_2(\log_3 2))k}.
$$
For $A$ these ratio statements use the earlier proposed lower bound at $k=0$ from [Tail §4](../growth/TAIL.md), also derived here in [Profile §6](PROFILE.md#6-recovering-the-bit-horizon-lower-bound-within-this-argument). The count estimate with additive error $O_D(n^{-D}2^{-k}2^{H(n+k)}(n+k)^{-3/2})$ needs no such lower bound.

The idea is to count through the **longer** horizon, then require the top $k$ bits of the corresponding launch to vanish. This is an exponentially rare event. In the Fourier calculation, a sparse pattern of carries can keep a frequency alive. We encode its changes of center and show that their timing must agree with a random count hitting a prescribed range. This gives enough cancellation to obtain a relative lower bound too.

| Note | What to check first |
|---|---|
| [Survival](SURVIVAL.md) | Passing from small intervals of the phase to true ordinary launches, including a specified all-zero prefix. |
| [Phase](PHASE.md) | The new sum over exponentially many frequencies. §§2–5 encode sparse changes of arithmetic centers and bound the chance of their timing. The scheduled tests must finish within their own parts. |
| [Ancestors](ANCESTORS.md) | Protecting the comparison against every smaller launch even with a prescribed rare future word. §§1 and 4 handle late arrivals and early fusion separately. |
| [Profile](PROFILE.md) | The factor multiplying $2^{Ht-k}t^{-3/2}$ is a function of the fractional part of $t\log_3 2$, up to a vanishing error. For $A$ the proof reduces the comparison to two bounded windows in an iterated limit. |
| [Probes](PROBES.md) | With a bounded number of adaptive reads of contiguous input blocks totaling a sufficiently small linear budget, the optimal probability of guessing a linear stretch of future parities is the fair-coin probability up to relative error smaller than every inverse power. The observer also sees earlier true answers, the coarse record of departures and low trits. |

The source family is [PR 252 at 38e099e37705d8034fb46dd2f848aefb5ed1349e](https://github.com/GettysburgResearch/collatz/tree/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220) and the earlier [PR 248 at 0c42c2a4bb18fbc5a1ec7d61919f593be9763edb](https://github.com/GettysburgResearch/collatz/tree/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220). The arithmetic input is the Subspace Theorem. Neither the threshold in $n$ nor a useful numerical range is supplied. In particular the fraction of a horizon treated in Phase is small. The bounds do not reach the time needed to force descent on every orbit, or the [ordinary shortfall moment](../response/SPECTRUM.md) at the arrival date. The surviving populations are exponentially rare among all launches.

## Finite replay

Run `python3 -B check_survive.py` here. The standard-library script checks the exact phase and digit identities, separated frequency arithmetic, carry reconstruction including erased excursions, a synthetic pinned arrival, the two minimum decompositions on 860 count cells and ordinary aligned arrivals. It also checks whole forward orbits of the launches below $2^{20}$ by stopping at the forward-closed set of earlier states, initialized with the orbit of 1. A cutoff violation would fail the check. This gives actual unlimited-clock comparisons on that finite range.

| $t$ | $G(t;t)$ | $G(t;t-3)$ | $A(t;t)$ | $A(t;t-3)$ |
|---:|---:|---:|---:|---:|
| 12 | 226 | 30 | 65 | 5 |
| 16 | 2114 | 262 | 646 | 79 |
| 20 | 27328 | 3377 | 7656 | 963 |

These examples illustrate the distinction between a finite count and a relative asymptotic. At $t=12$ some of the 32 joint cells for three leading bits and two future parities on $A_t$ are empty. The script does not establish the asymptotic estimates.
