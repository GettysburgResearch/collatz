# Computation and prediction

These proposed results concern finite observations of the shortcut map $T(2a)=a,\ T(2a+1)=3a+2$. No result here resolves eventual convergence of positive integers.

## Predicting parity on a random positive integer

For an $N$-bit ordinary input $X$ predict $T^N(X)\bmod2$. The following argument is independent of the logspace compiler.

1. [SENSITIVITY](SENSITIVITY.md) gives the initial signed-digit split and an average sensitivity lower bound. [CORRELATION](CORRELATION.md) uses the Fourier spectrum of the high-bit function after fixing the low bits.
2. [POWER](../feedback/POWER.md) strengthens the signed-digit lemma by choosing time intervals adaptively. [INTERVALS](../feedback/INTERVALS.md) obtains exponent $3/10$ in the mean reciprocal transition bound.
3. [CARRIES](CARRIES.md) transfers this to Walsh coefficients and random erasures, with no logarithmic loss. At fixed positive advantage the expected cost is $\Omega(N^{3/20})$ input-bit queries, even quantum. For the query model see [UNIFORM_PROBES](../space/UNIFORM_PROBES.md). Constant-depth polynomial-size AND/OR circuits have only $O(N^{-3/40}\operatorname{polylog} N)$ correlation.

## Deliberately constructed positive integers

The [source guide](../sources/computation.md) identifies Stérin's work and the status of the upstream draft. [PHYSICAL](PHYSICAL.md) constructs switches, and [DERANDOMIZATION](DERANDOMIZATION.md) gives a polynomial-time generator for their constants. [REDUCTION](REDUCTION.md) programs first descent using reversible logspace computation. [RESET](RESET.md) considers synchronization. [BALANCED](BALANCED.md) and [GAUSSIAN](GAUSSIAN.md) keep every long window contracting for a different prediction task. [READOUTS](READOUTS.md) obtains a height gap. These hardness reductions use nonuniform TC⁰.

## Infinite and rational continuations

[STREAMS](STREAMS.md) describes infinite controls. [CYCLIC](CYCLIC.md) and [CLOSE](CLOSE.md) study rational periods, equivalently periodic positive integers for a varying additive parameter. [PERIOD_MACHINES](PERIOD_MACHINES.md) gives a separate five-label example using three finite instruction rows. These rational results do not produce a nontrivial cycle for the usual integer map.

## Checks

From this directory run the following finite checks with Python 3.10 or later.

~~~sh
python3 -B check_sensitivity.py
python3 -B check_carries.py
python3 -B check_periods.py
python3 -B check_reset.py
~~~
