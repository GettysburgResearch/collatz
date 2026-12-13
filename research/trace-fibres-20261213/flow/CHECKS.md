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

## Additive and multiplicative controls

[Shift.lean](Shift.lean) checks (4) of
[TRANSLATE](TRANSLATE.md), including the precision of the
lift, and the fractional-part identity in (9) of
[TRANSITION](TRANSITION.md). The Subspace Theorem and
probability steps are outside this check. To run both files
in the same directory with the repository's Lean environment
augmented by this directory on the search path, use

```sh
lean -DwarningAsError=true -o CutClock.olean CutClock.lean
LEAN_PATH=".:$LEAN_PATH" lean -DwarningAsError=true Shift.lean
./sample_clock --neighbors
```

For the last command compile as above. At each D we draw
n uniformly in $[D,2D)$ and a trit unit u uniformly modulo
$3^n$. Use the odd representatives of [NEIGHBORS](NEIGHBORS.md)
at u, $u+3$ and $2u$ in the same trial. Here are the sample
covariances of the normalized clocks and of the indicators of
landing on 1, each against the control u. The last pair gives
frequencies of agreement with the control on the entire landing
value. Each pair lists $u+3$ first, then $2u$. The first 16
triples at each scale are checked against scalar iteration.

| D | Draws | Clock covariances | Indicator covariances | Equal values |
|---:|---:|---:|---:|---:|
| 64 | 50000 | −0.0056, 0.4429 | −0.0004, 0.1335 | 0.2679, 0.6653 |
| 256 | 40000 | 0.0086, 0.5800 | −0.0006, 0.1656 | 0.2676, 0.7667 |
| 1024 | 20000 | −0.0016, 0.7237 | 0.0006, 0.1970 | 0.2704, 0.8582 |
| 4096 | 8000 | 0.0032, 0.8505 | 0.0019, 0.2212 | 0.2773, 0.9221 |
| 16384 | 2500 | 0.0094, 0.9080 | 0.0095, 0.2345 | 0.2756, 0.9664 |

**EMPIRICAL.** These are diagnostics of the primitive landing
law. They do not estimate an unknown invariant component or
test the difference of its two means.
