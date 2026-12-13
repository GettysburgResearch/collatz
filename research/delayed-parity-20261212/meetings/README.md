# Meetings, first arrivals and a finite correction certificate

**PROPOSED written research. Positive Collatz remains open.**
Use $T(2u)=u,\ T(2u+1)=3u+2$. The elementary calculation
below requires no external verification of trajectories.
The distributional results use analytic inputs, including
earlier written proposals cited in the individual notes.
No file here is a formal proof.

## 1. What a single observation can establish

[BUDGET](BUDGET.md) bounds the log correction on any
path still free of repetition,
$$
    \log\frac{2^t T^t x}{3^{Q_t(x)}x}<0.498 ,
$$
where $Q_t(x)$ counts odd departures. It follows that
**if $T^t x=T^t(5x)\ge3$, the common state lies on an
extra cycle**. This holds at every finite x and t.
Indeed the two corrections cannot absorb the distance
of 5 from the adjacent powers 3 and 9. Independently,
if the displayed ratio ever reaches $5/3$, the path
is already periodic at that date. An escape is precisely
a path that never crosses this fixed threshold.
No crossing bound is known.

The proof combines [CEILING](../poles/CEILING.md)'s
disjoint calendars with a table of ternary weights
that can be checked by integer arithmetic. It gives
strict upper bounds on the log correction of high
simple paths and the total over high cycles as follows.

| Lower height | Upper bound |
| --- | ---: |
| $2^{26}$ | 0.2711 |
| $4374\cdot2^{53}$ | 0.0460 |
| $2^{71}$ | 0.0359 |

* [PRESSURE](PRESSURE.md) gives a limit to optimization
  of this table. Two different counts of the same
  transfer bound its best p-th moment at m trits at
  exponential rate $\min(1,3^{p-1}/(2^p-1))$ when
  $p\ge-\log_2(1-\log_3 2)$. The lower bound uses a
  pair of histories with opposite drifts. With the
  additional [TAIL](../harmonic/TAIL.md) input the
  second moment has exact order $1/m$.
* [RETIMED](RETIMED.md) gives an explicit interval
  $(0.2711,\log(4/3))$ disjoint from the standard
  contribution modulo $\log(4/3)$, by erasing the costs
  on a specified finite set. This changes the trace
  of [LATTICES](../poles/LATTICES.md), preserving all
  periods and the residues at zero and all nonstandard
  harmonics. Another choice gives a nonzero first
  standard harmonic and a monotone residue formula.

## 2. Large samples and the distinction between failure types

Let $x$ be uniform in $1,\ldots,X$, let $L=\log_2 X$,
$t_*=L/(1-\tfrac12\log_2 3)$, $n=\lfloor t_*\rfloor$
and $s_*=(\log_2 3)\sqrt{t_*}/(2-\log_2 3)$.
Write $d_C$ for the ordinary density of a component,
defined by intersection of forward orbits. A periodic
component has shortcut period $p_C$. Under the cited
inputs every nonempty component has positive density.

* [AFFINE](AFFINE.md) takes $y=5x$ or $y=X+1-x$.
  The limiting probability of $T^n x=T^n y$ is
  $\tfrac14\sum_{C\ {\rm periodic}}d_C^2/p_C$.
  The upper bound $1/8$ is attained precisely under
  Collatz. This extends the independent-start test of
  [MEET](../trace/MEET.md) to one random integer.
  Together with BUDGET, every extra cycle produces
  a positive limiting frequency of its finite witnesses.
* [FREE](FREE.md) instead tests whether $T^n x\ge3$
  occurs anywhere through n on the second path. Its
  limit is $\tfrac14\sum_{\rm extra}d_C^2+
  \tfrac18\sum_{\rm escaping}d_C^2$. A vanishing
  subsequence would suffice to prove Collatz.
* [ROWS](ROWS.md) gives a uniform first-time bound
  and a local law on the integer clock of each escape.
  [SECOND](SECOND.md) uses it at independent x and y.
  Multiplying $\Pr(T^n x=T^n y\ge3)$ by $s_*$
  gives limit zero under Collatz, finite positive with
  escapes alone, and infinite with any extra cycle.
* [SPECTRUM](SPECTRUM.md) and [SLOPES](SLOPES.md)
  supply the two-clock comparison for signed rational
  affine forms, extending PR 230. [GOWERS](GOWERS.md)
  obtains additive uniformity for the centered indicator
  of a component or a simultaneous meeting, even after
  arbitrary bounded multiplicative weighting.

For comparison the [opposite](../opposite/README.md)
approach uses quantitative transfer for two arms with
opposed slopes. The calculations here for the smaller
meeting scale at a prescribed sum are separate.

## 3. Exact integer sums

For an ordered uniform r-part composition of N, use
$X=N$ in the clocks above. Count all endpoints equal
and at least three at date n and multiply the probability
by $s_*^{r-1}$. [SUMS](SUMS.md) and [ROTATION](ROTATION.md)
give the trichotomy of SECOND, with a different explicit
constant.

* For every $r\ge2$ the finite-valued limits hold in
  Cesàro mean absolute error. In particular this applies
  to $x,N-x$.
* For $r\ge4$ the lower limit itself has these values.
  Even one vanishing subsequence at four summands
  would suffice.
* Full limits hold for $r\ge20$, or $r\ge12$ with
  the additional [FLOOR](../slopes/FLOOR.md) exponent.
  ROTATION gives further ranges with extra inputs or
  along selected intervals. Extra cycles always give
  pointwise divergence, including at two summands.

[ROW_FOURIER](ROW_FOURIER.md) gives logarithmic Fourier
decay on a strict inverse cell at a prescribed pair of
clocks. [POWER](POWER.md) deduces compactness at the
original integer grid spacing. The positivity argument
for four summands needs homogeneity of the limiting
density after truncating cut states.

## 4. Other tests of the trajectory

* [BARRIERS](BARRIERS.md) and [WINDOWS](WINDOWS.md)
  identify the sharp threshold for sparse targets
  before a low visit. If the allowed fraction in
  octave i is $d_i^2$ with $0\le d_i\le1$ nonincreasing,
  the boundary is convergence of $\sum_i d_i$.
  [LANDINGS](LANDINGS.md) treats both clocks, the
  actual integer and the correction at first visit
  to moving targets on the summable side.
* [MASKS](MASKS.md) transfers finitely many short
  windows before the terminal scale. [ASCENTS](ASCENTS.md)
  proves a Fréchet law for the largest increase of a
  multiplicative parity score. [MAXIMUM](MAXIMUM.md)
  goes to $5L$ steps. The limiting distribution of the
  maximum integer ratio at scale L carries the total
  periodic density. A different score on the same
  bits carries just the density reaching one.

## Checks and scope

Run from this directory with Python 3.

~~~sh
for test in check_*.py
do
    python3 -B "$test" || exit 1
done
~~~

* [check_budget.py](check_budget.py) and
  [potential.txt](potential.txt) check the numerical
  certificate itself, with exact counts in BUDGET §4.
* [check_pressure.py](check_pressure.py) checks 780
  inverse words, 120 transfer inequalities and 5399
  first-entrance rows on a smaller finite closure.
* [check_clocks.py](check_clocks.py), [check_rows.py](check_rows.py),
  [check_sums.py](check_sums.py), [check_landings.py](check_landings.py)
  and [check_ascents.py](check_ascents.py) check finite
  identities and decompositions in their respective
  calculations.

The scripts also run with Python optimization enabled.
Finite examples do not verify any asymptotic assertion,
external estimates or the missing universal bounds.
