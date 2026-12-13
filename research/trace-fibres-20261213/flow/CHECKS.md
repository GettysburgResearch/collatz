# Arithmetic and finite illustrations for the clock comparison

[CutClock.lean](CutClock.lean) verifies three pieces used in
[BLOCK](BLOCK.md) and [FLOW](FLOW.md). It transports the
upper-trit difference through the common binary time, proves the
one-step numerator congruence, and checks the position and clock
origins at a cut. The stochastic comparison and convergence
assertions are written mathematics.

[check_flow.py](check_flow.py) tests the cut identity, the
cross-family congruence (3) of BLOCK and the inverse count for
the first gap in (4) of FLOW. The checks use exact arithmetic and
also run under Python optimization. From this directory use
Lean 4.36.0 with Mathlib and Python 3.10 or later.

```sh
lean -DwarningAsError=true CutClock.lean
python3 -X utf8 -B check_flow.py
```

The finite counts are 378,987 shifted-state checks, 72,087
cross-family checks and 6,558 inverse-clock inputs.

## Optional clock experiment

[sample_clock.cpp](sample_clock.cpp) illustrates the first
two-particle case at equal depths d with angular difference
$\sqrt d$. It requires GMP, its C++ wrapper and 64-bit
`unsigned long`. The grouped routine checks that each block
of 32 steps gives an integer numerator. The first eight pairs
at each depth are also compared with scalar odd steps.

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror sample_clock.cpp -lgmpxx -lgmp -o sample_clock
./sample_clock
```

With the fixed seed on our run the observed counts were

| d | Shift | Draws | Equal shifted clocks | Also equal values |
|---:|---:|---:|---:|---:|
| 256 | 16 | 5000 | 1327 | 1309 |
| 1024 | 32 | 5000 | 1989 | 1982 |
| 4096 | 64 | 3000 | 1340 | 1340 |
| 16384 | 128 | 1500 | 836 | 836 |

These samples illustrate appreciable finite-depth effects.
Even the last observed proportion $836/1500$ is well below
the proposed limit $\operatorname{erfc}(1/\sqrt8)=0.617075\ldots$.
The experiment does not establish convergence or a rate.
