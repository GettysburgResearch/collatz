# How much of the past can predict the future?

**Draft proofs for review.** This pass attacks the normalization problem in [Bridge](../signed/BRIDGE.md) by looking at every incoming depth at once, and attacks persistent growth separately on a single parity word. We did not prove the missing lower bound, exclude every escape or rule out another positive cycle. The notes here have finite replays. None of the new asymptotic proofs is formalized in Lean.

## Main calculation

On positive odds let $Sx=(3x+1)/2^{v_2(3x+1)}$. If $S^d x=y$, let $t_d$ be the number of halvings during this path. Give the visit weight $(3^d/2^{t_d})^2$, including 1 at depth zero. G is the sum of these weights over **all** positive odd starts, depths and repeated visits at y.

For an odd y sampled uniformly in $[Y,2Y)$ the proposed law is
$$
             \Pr(G(y)>u)\sim\frac{1}{mu},\qquad
           m=\log9-\tfrac43\log4,\quad 1/m=2.8667086886\ldots,
           \qquad u\to\infty,\quad u\le Y^{1/25}.
$$
The argument on the ternary integers alone would say nothing about this sample. [Ordinary](ORDINARY.md) controls the integer paths beyond the last full ternary period by counting the union of entire forward orbits, including late returns.

Condition on this event and select one arrival proportionally to its weight. Read its gaps **backward**, starting at y. The proposed description draws independent gaps g with law $3/4^g$ until the sum of $\log(9/4^g)$ first crosses $\log u$. Only a tight number of terminal letters needs changing in a coupling. In particular the depth fluctuates on a Gaussian scale around $(\log u)/m$. Most of this incoming history is readable from the low ternary digits of y.

The future has a different law. For $u\le Y^{1/100}$ the sampled history becomes independent in total variation of the pair consisting of the odd count and the state after $\lfloor.95\log_2Y\rfloor$ shortcuts. That pair has its **unconditional** law on the same odd interval up to vanishing error. This comparison includes the entire subsequent trajectory. Even a perfect test on the sampled past then has vanishing advantage for predicting eventual arrival at 1 over the ordinary success proportion. This does not show what that proportion is.

## What happens to a single escape?

At these thresholds the sampled source has size comparable in probability to $Y/\sqrt u$, which still grows. A **fixed** escaping source instead contributes order $y^2$ along its orbit. [Extremes](EXTREMES.md) characterizes all positive limiting values of $G(y)/y^2$ at nonperiodic targets, and recovers the individual component masses in the sum norm at first entries above each height. Existence of any such positive mass is open. Thus there is a concrete gap between the conditional calculation and a proof for a bounded source.

Two independent arguments constrain what an individual escaping parity word could do. [Surgery](SURGERY.md) bounds how much of a long high segment can be copied from repeated blocks, including overlaps. [Escape](ESCAPE.md) gives an explicit exceptional-scale count. In particular the number of distinct length-n parity blocks of an escaping orbit would exceed
$$
             c n\,\frac{\log^{(3)} n}{\log^{(4)} n}
$$
throughout $[2^j,2^{j+1})$ for a density-one set of indices j. Superscripts in parentheses denote iterated logarithms. This is a restriction on repetition, with no general computational time lower bound implied.

## Proof map

| Note | What to inspect | Main inputs |
|---|---|---|
| [Green](GREEN.md) | Exact inverse tail on ternary Haar space, and the constant | Entropy of the unseen clock, separate truncations of dependent branches |
| [Ordinary](ORDINARY.md) | Integer tails at all depths | Green, orbit union bound and elementary parity lifting |
| [Clock](CLOCK.md) | Gaussian depth, decoding with diverging lookahead, independent low bits | Green and Ordinary |
| [Lift](LIFT.md) | Exponential separation of distinct affine descriptions of the tilted ternary law | Synchronized parity reads and the real affine offset |
| [Stop](STOP.md) | Coupling up to a tight terminal edit and real source size | Clock and Lift |
| [Isolation](ISOLATION.md) | Large weights are separated among neighboring integers yet transported along nearby dates | Lift and the quantitative upper bounds of Green and Ordinary |
| [Bands](BANDS.md) | Total variation comparison for every translated interval and one prescribed trit class of power-size modulus | A simultaneous real and ternary bound at the end of long stretches, elementary proof |
| [Linear](LINEAR.md) | Sharp denominator threshold $\log_3 2-1/2$ for the paired Fourier coefficient | Bands, p-adic Subspace Theorem |
| [Erase](ERASE.md) | Modulus through $H^{.033}$ in an interval of length H, at date $\lfloor .95\log_2 H\rfloor$ | Linear, Bands and the transfer in Memory. Sharpness of the full TV range remains open |
| [Memory](MEMORY.md) | Conditional independence for the whole future at a small power, fixed labels through $Y^{1/25}$ | Clock and Bands. The wider fixed-label result uses PR 230 Flow |
| [Extremes](EXTREMES.md) | Pointwise limits and ranked masses at first crossings | Elementary orbit counting |
| [Surgery](SURGERY.md) and [Escape](ESCAPE.md) | Arithmetic bounds on repetitions for integer starts | Subspace Theorem and quantitative Diophantine inputs named in those notes |
| [Sites](SITES.md) | Longest repeat in a balanced word selected by the single congruence has the fair critical distribution | Bridge, Heat and Renewal |
| [Fourier](FOURIER.md) | Exact exponential rates of trit moments at all geometric parameters and a counting law for one lag | Sections 4 and 6 give the independent upper argument. Section 5 adds the named supplied-state lower estimate |
| [Color §8](COLOR.md#8-one-depth-suffices) | A one-depth reciprocal statistic of the **fair** law has positive excess exactly when there is escape | Renewal, component exhaustion and bounded correction. The separate grid argument also uses the cited PR 246 inputs |

The tilted gap law in Green and the fair gap law in Color are different measures. G here is a sum of squared visit multipliers, unrelated to the earlier Boolean oracle with a similar letter. The older [balanced count](../signed/BRIDGE.md) still needs a multiplicative constant. Neither a zero exponential loss in Fourier nor fair local repeat statistics after conditioning in Sites supply it.

## Finite checks

From this directory run the following with Python 3.10 or later.

~~~sh
python3 -B check_green.py
python3 -B check_lift.py
python3 -B check_erase.py
python3 -B check_surgery.py
python3 -B check_color.py
~~~

These check forward and inverse identities, complete small trit periods, posterior entropy bookkeeping, first entries, synchronized affine rows, stopping probabilities on a finite alphabet, overlap ranks and finite grid and cycle formulas. The optional `--table 13` argument to the first script gives a floating-point table for **truncated** G. At such short depths much of the limiting tail is missing. The finite experiments cannot verify the claimed limits.
