# Separate-input rank tests and synchronized Collatz starts

**Exploration, 20 December 2026. PROPOSED, pending independent review.** No solution of Collatz, proof of descent, or exclusion of a cycle or escape is claimed. The [starting note](Collatz-Tate-rank-test.md) was imported unchanged in [the first commit](https://github.com/GettysburgResearch/collatz/commit/2be9cca7e3833d663c7ccba9b3ed36ba7df2550a). It pins the December 19 Tate paper and the analytic inputs for the landing test. The other three investigations below use elementary models inspired by packing, amplification and local intersection. They do not import arithmetic geometry theorems.

## Exact endpoint verification and first descent

[One ordinary descent query](descent/ONE.md) verifies a whole
list of claimed states at their bit lengths. For longer unary
times the test takes odd counts too. [A second reduction](descent/SAMPLER.md)
uses a deterministic batch for proportional gaps in the odd count.
Both are proposed written proofs. P-hardness remains open.
[Guard](descent/Guard.lean) proves the cost of a nonzero signed
integer in a long guard interval. The [replay](descent/check.py)
checks small examples of packing and sampling. The [combined
check script](scales/check.sh) runs both topics.

## Finite dictionaries and a stronger cycle estimate

[The fifth pass](scales/README.md) proposes a uniform obstruction
to an escaping parity word assembled from a bounded dictionary
in any order. [Exponentially growing substitutions](scales/MORPHIC.md)
and [rotation sequences](scales/ROTATION.md) are consequences.
A separate [cycle and enumeration estimate](scales/ORBIT.md)
improves the earlier dependence on the number of minima. Two
additional Lean proofs check the cofactor and primitive height
steps. The Diophantine arguments are written proofs.

## Cycle lengths and escaping trajectories

[The fourth pass](flux/README.md) proposes a subexponential
[cycle period bound](flux/CYCLES.md) in the number of local minima.
The [exceptional-scale count](flux/SCALES.md) is the main arithmetic
argument. [Explicit constants](flux/EXPLICIT.md) and
[enumeration](flux/SEARCH.md) give its consequences.
[Conditional trit probabilities](flux/UNIFORM.md) and
[the upper tail](flux/UPPER.md) isolate a remaining first moment
for escape. Three Lean proofs cover finite steps of the arguments.

## Permanent minima and explicit finite obstructions

[The third pass](synchronous/README.md) proves a Collatz equivalence and
constructs [long simultaneous winners](synchronous/MERSENNE.md) in Lean.
The separate [conditional density theorem](synchronous/DENSITY.md)
combines the new comparison with the work on #248 and #252.

## Continuation

[Fixed neighbors, clocks and inverse winners](CONTINUATION.md) gives the ordinary and rational rare-event calculations, a polynomial-size sampled rank test, and a finite criterion for strict loss to an incoming competitor. Two finite arguments have Lean proofs. The original investigation follows below.

## Main question

At depth $n=2k$ the landing mark is a finite test for missing 1. Each of d cells knows only its own summand. Can their local operators make a matrix with high rank at sum zero and rank loss at least the global test's loss on sums nonzero modulo $3^k$? The desired compressed construction at $d\asymp k^2$ remains **open**. Under the inputs of the starting note, any failure of Collatz makes that loss bounded below. No numerical sample gives such a lower bound.

| Reading order | Result and scope |
|---|---|
| [Posterior](POSTERIOR.md) and [Flags](FLAGS.md) | Finite entropy inequality. With a positive limiting gap, small error and $d\asymp k^2$, direct sums need at least $(1-o(1))3^k$ types at some cell. Low-trit disclosure matches. Flags handles exact degeneration and a specified small-perturbation range. |
| [Masks](MASKS.md) | Assuming the Tate manuscript's exchange obstruction, averaging over decompositions suffices, with a stable-rank version and an exponential set of labels. This handles larger pre-closure errors than Flags, with a weaker rate conclusion. |
| [Diagonal](DIAGONAL.md) | Simultaneous rounding of arbitrary estimators. Reconstructing the actual diagonal in rank distance requires log list budget $(1-o(1))2k$ trits under failure and #239, even at a single restricted cell. Reproducing rank fractions is a different goal. |
| [Slices](SLICES.md), then [Intersection](INTERSECTION.md) | A construction for **every** decomposition of cyclic sums with carries and any mark. The improved range reaches $d\le c\ln k/\ln\ln\ln k$ for fixed $c<1$. Independent linear observations over ternary vectors have a sharp scale $k^{1-1/d}$. |
| [Adaptive](ADAPTIVE.md) | With uniform decompositions and affine posterior fibers, the cost at fixed gap is of order $\log k$ for two cells and $k^{1-1/(d-1)}$ for each fixed $d\ge3$. Nonlinear two-cell tables can use a constant alphabet at fixed tolerance. |
| [Fourier](FOURIER.md) | A finite converse for arbitrary nonlinear channels at $d\ge3$, including cyclic sums. It does not close the intermediate range. |
| [Trits](TRITS.md) and [Optimal masks](OPTIMAL.md) | Second rank test without carries. Conditional on #248 and #239, the best fixed fraction of input digits in squared error is attained asymptotically at the **low** end for ternary landing and the **high** end for ordinary binary inputs. The two means can differ. |

## Three further directions

* [Packing](PACKING.md) gives a computer-assisted lower bound $N_m(X)\gg 2^{23m/40}$ at **every sufficiently large clock excess** for any positive odd X, including $X=1$. Starts reach the same endpoint as X after the same number of odd steps. A separate conditional refinement uses #246. These affine identities compare different launches.
* [Cycles](CYCLES.md) counts near periods by short parity words. It obtains almost full logarithmic label size if a positive fraction of the states fit a polynomial interval, or with a height flag using the minimum estimate in #247. The flag matters on very wide cycles.
* [Heights](HEIGHTS.md) locates a positive fraction of the prime intersections between the synchronized branches of Packing. The stronger largest-prime law uses #246's central estimate. The diameter pays the global height bill.

## Neighboring work and the next obstruction

We used [#239 at 741b359](https://github.com/GettysburgResearch/collatz/tree/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213) for conditional landing laws. [#244](HEIGHTS.md), [#246](PACKING.md) and [#247](CYCLES.md) are pinned at the respective claims. [#248's degree law](TRITS.md) and its later [Bands comparison](OPTIMAL.md) overlap the sparse-erasure calculation. The optimization over all masks uses the additional interval rearrangement. The [ordinary arrival matrix in #248](https://github.com/GettysburgResearch/collatz/blob/ff59f446699f8b8036ef4574d1893789112a12a7/research/complexity-20261220/orbit/FINITE_RANK.md) uses complex approximation rank. [#249's frontier](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/FRONTIER.md) bounds simultaneous nonlinear outputs in a particular affine circuit simulation. Neither is a bound on the template list here.

The most useful next experiment would target **average rank alone** on the failure mark. Compare with the control landing exactly at 1. Seek a way of using invariance under one more integer step that gives compatible choices on different decompositions of the same sum. Any method treating arbitrary marks alike must fail in the long-sum regime. A separate, finite research question is the three-cell nonlinear cost between the Fourier lower bound and the adaptive construction.

## Replay

Run in this directory using Python 3.11+ with assertions enabled.

~~~sh
python3 -B check_rank.py
python3 -B check_diagonal.py
python3 -B check_trits.py
python3 -B check_adaptive.py
python3 -B check_masks.py
c++ -O3 -std=c++17 -Wall -Wextra -Werror capacity.cpp -o /tmp/capacity
/tmp/capacity 10 | python3 -B capacity.py 10
/tmp/capacity 12 | python3 -B capacity.py 12
~~~

The last run needs about 1.03 GB of array storage and proves the stronger finite inequality used in Packing if the code and derivation are correct. [Calibration](CALIBRATION.md) has the GMP commands, fixed seeds, deadline controls and Monte Carlo caveats for [sample.txt](sample.txt). These are finite checks. The rank and packing arguments in this initial investigation have no Lean certification. The repository validation suite covers its own integrity and bounded regressions separately.
