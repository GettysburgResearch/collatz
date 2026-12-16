# Dependence between the two internal survival events

**Numerical diagnostic.** See the [counts](PAIRS.csv) for all 28
settings. The event here is failure to agree in **both** count
and value at a common date on one binary period. The question in
[Two groups](TWOGROUP.md), [Two pair](../bridge/TWO_PAIR.md)
and [Cross](CROSS.md) is how strongly the two events depend on
the same source. These finite experiments do not verify any
asymptotic or address an individual escaping launch.

## 1. Ratio observed

For $h=\lfloor m\log_2 3\rfloor$ take x uniform modulo $2^{n+h}$,
independently $b$ uniform in $\{0,\ldots,3^m-1\}$, and
$y=\lfloor(3^m x+b)/2^h\rfloor$. Equivalently take a real source
uniform on the complete period and floor the two inputs at
slopes one and $3^m2^{-h}$. Write $E_t(x)$ for survival of
$x,x+1$ through t shortcuts, and $p_t$ for its probability. The
table estimates
$$
                     \frac{\Pr(E_n(x),E_n(y))}{p_n^2}.
$$
A value of one means the two indicators are independent.
The first column of estimates holds m fixed. The others scale
it with $\sqrt n$.

| n | $m=1$ | $\sqrt n/8$ | $\sqrt n/2$ | $\sqrt n$ | $2\sqrt n$ | $4\sqrt n$ | $8\sqrt n$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 256 | 1.287 | 1.141 | 1.032 | 1.015 | 1.003 | 1.000 | 1.001 |
| 1,024 | 1.690 | 1.294 | 1.123 | 1.055 | 1.009 | 1.000 | 1.002 |
| 4,096 | 2.650 | 1.672 | 1.322 | 1.136 | 1.008 | 0.992 | 0.997 |
| 16,384 | 4.855 | 2.528 | 1.640 | 1.193 | 0.969 | 0.983 | 0.999 |

The last row has estimated paired standard errors 0.030, 0.012,
0.008, 0.006, 0.004, 0.004 and 0.003, respectively. For example
at $m=256$ on that row the estimate is $0.96854\pm0.00430$
(one standard error). A universal positive-correlation heuristic
would miss this dip. The high ratios at fixed m also show why a
product estimate based only on the marginal pair bound needs
additional justification. At $8\sqrt n$ there is little visible
dependence at these finite n. None of the fixed multiples
represents the regime $m/\sqrt n\to\infty$.

## 2. Conditional sampling

Write $x=a+2^h u$. With fixed a and b the change from u to y
modulo $2^n$ is a bijection, since its slope is $3^m$.
Consequently $E_h(a)$ and $E_n(y)$ are independent. Draw a and
$y\bmod 2^n$ independently from their surviving residues by
rejection, and b from its full range. Invert the affine map
to recover u. The first test J is then $E_n(a+2^h u)$.
For the control C reuse a with a fresh uniform u. Since
$h\le n$ in all settings and merger is permanent,
$$
           \mathbb E J=\Pr(E_n(x),E_n(y))/(p_h p_n),
             \qquad \mathbb E C=p_n/p_h .
$$
The ratio of the two sample means estimates the desired quotient.
Its standard error uses the sample second moment of $J-\hat r C$
divided by the sample size and the squared mean of C before
taking a square root. This accounts for sharing a. Such errors
are Monte Carlo estimates under independent sampling, with
the usual finite-sample ratio bias and no simultaneous coverage
guarantee.

## 3. Reproduction

The [C++ sampler](two_pair.cpp) uses GMP for exact integer
arithmetic and seeded pseudorandom draws. Its no-argument mode
enumerates 21 small grids and checks the lift and survival counts.
The first 20 accepted samples in each batch are rechecked by
direct stepping. The [driver](sample_pairs.py) specifies batch
sizes and seeds, reuses complete batches, and checks the counts.
The table covers 644 batches, 21,490,000 accepted paired tests
and 144,113,398 candidates across the two rejection samplers.
The fields n00 through n11 are the counts in order (J,C).
Run from this directory.

    g++ -O3 -std=c++17 two_pair.cpp -lgmpxx -lgmp -o /tmp/two_pair
    /tmp/two_pair
    python3 -B sample_pairs.py PAIRS.csv
    python3 -B sample_pairs.py /tmp/pair-samples --exe /tmp/two_pair --workers 2 --save /tmp/paired.csv
    cmp PAIRS.csv /tmp/paired.csv

The third command recomputes all estimates and standard errors
from the saved counts. The final two repeat the simulation and
check its output, which can take several hours of CPU time.
They require the same pseudorandom generator implementation.
