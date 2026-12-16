# One ordinary Collatz orbit at all places

**Exploratory work. All new proof claims are PROPOSED. Collatz remains OPEN.** A least positive failure would remain at or above its initial height. Its orbit would either enter a nontrivial cycle or escape every fixed bound. The two possibilities require separate exclusions.

**[Start with the review and next problems](sustain/REVIEW.md).** It covers the late inverse-count results, the recovered proofs and experiments, and the limits of the proposed arguments below.

**[Further results and proof guide](sustain/README.md).** The [inverse law](sustain/dual/LAW.md) gives a sharp distributional prediction for rare large gains. The [ordinary boundary](sustain/dual/INVERSE.md) identifies the pointwise inequality needed to exclude escape. The [cubic comparison](sustain/audit/GRID.md) improves the error exponent below and [bounded rank](sustain/audit/FIXED.md) identifies an exact invariant for each fixed launch. None yet forces universal descent.

## What survives the comparison

**There is a finite upper bound on the total precision at which one orbit can have cheap descriptions at different primes.** It applies even to a single hypothetical escape growing exponentially. We have not shown that avoiding descent forces enough such descriptions to violate the bound.

Start with [Floor](FLOOR.md) for the application to a single orbit. At successive future minima X on an escape, the first order-$\sqrt{\log X}$ odd steps detect total log prime-power weight of order $(\log X)^{3/2}$. Almost all this weight must resist cheap descriptions of the full shortcut cube. [Arrival](ARRIVAL.md) gives a direct local test. A prime dividing an odd state forces a full-rank subcube whose side is one more than the incoming halving count, wherever that box fits.

[Profile §3](PROFILE.md) gives the general comparison. For every prime p and depth a one can choose a different rank $r_{p,a}$ and failed fraction $\epsilon_{p,a}$. The proposed inequality on an escape, for $2\le l\ll\sqrt n$ with a small absolute implied constant, is
$$
  \sum_p\log p\sum_{a\ge1}
   (1-r_{p,a}/l-K l^5\epsilon_{p,a})_+
       \ \le\ \log\max_{t<3n}x_t+\tfrac12\log l .
$$
The constant K is absolute. The left side counts how many independent coordinates can be saved at each precision. The proof uses a single integer determinant for all the selected tests.

Use shortcut time in the main result. Thus
$$
   2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,\qquad
   A_{ijk}=x_{i+j+k}\quad(0\le i,j,k<n).
$$
In the following table take a fixed escaping launch and sufficiently long prefixes. The first three results have elementary written proofs independent of the external comparison papers. For precise finite hypotheses, constants, periodic alternatives and definitions see the linked statements.

| Question | Proposed answer |
| --- | --- |
| How well can separated terms fit this table? | [Wrapped progressions](rank/WRAPPED.md) strengthens [Rigidity](RIGIDITY.md) to slice rank $\gg\min(\sqrt n,\epsilon^{-1/4})$ over characteristic zero, where $0\le\epsilon<1$ is the fraction of wrong cells. For exact fits the lower bound is $\gg\sqrt n$. |
| How many independent prime-power descriptions are possible? | [Budget](BUDGET.md) allows different fits and errors at every prime. At rank at most r, $n\ge Cr^2$, and weighted mean error at most $cr^{-6}$, the log of their combined modulus is at most $12(\log\max_{t<3n} x_t+\tfrac12\log(2r+1))$. |
| Can we use only the initial height? | For **exact** fits at rank at most r, restrict to a short initial cube. At every longer length one common list contains all possible prime powers. The log of its lcm is $O(r^2+\log x_0)$. See [Budget §4](BUDGET.md). The same conclusion for an arbitrary global error fraction would need a local error estimate. |
| What if the orbit is periodic? | [Cycle](CYCLE.md) shows every pair of full prime-power factors of a primitive period must occur together in a Fourier frequency order. This improves the finite-segment alternative, while leaving individual cycles open. |
| Can changes of basis in a diagonal tensor produce the desired deficit? | [Exact](adelic/EXACT.md) gives a global integral determinant identity. [Diagonal](DIAGONAL.md) derives an obstruction for every placement under the price axioms. [Cyclic](CYCLIC.md) treats full cyclic time addition. |

### Short route through the proofs

1. [Continuation](powers/CONTINUATION.md) extends a short rational recurrence using the quadratic branch equation. The periodic and expanding components separate. Divisibility propagates backwards in the expanding component.
2. [Rigidity §§2–3](RIGIDITY.md) reconstructs a common recurrence in the presence of arbitrary failed cells. The key is a one-sided triangular minor test on shifts of the normalized recurrence state. The following section returns to ordinary integers.
3. [Budget §§2–3](BUDGET.md) samples primes by log precision. If the proposed upper bound fails, a nonzero integer minor would be too divisible for its size. This recovers just the rational matrix tests needed in the preceding proof. It never assumes a simultaneous rational approximation.
4. [Profile](PROFILE.md) selects a single minor by weighting the cells. Its Smith orders account for every local precision layer without double counting.
5. [Wrapped progressions](rank/WRAPPED.md) improves the error exponent for rank at most a small fixed fraction of the tested width. [Floor](FLOOR.md) compares the actual anchor and time-sum layers.
6. [Cycle](CYCLE.md) uses positivity, parity and the rational Fourier spectrum to restrict the periodic alternative. Its asymptotic simplification also uses the classical elementary prime-counting upper bound.

[Escape](ESCAPE.md) and [Primes](PRIMES.md) are independent or intermediate proofs of related obstructions. The latter has a smaller periodic cutoff than Budget and a weaker precision estimate. [Sparse](rotation/SPARSE.md) handles more general aspect ratios and larger starting integers at fixed rank. [Alignment](rank/ALIGN.md) treats matrices. [Branch](rank/BRANCH.md) and [Binary](BINARY.md) explain how to recover global parity information from approximate representations, including at unrelated growing moduli.

## The angle and the two directions of time

Use **odd time** in this section. Write $2^{a_i}x_{i+1}=3x_i+1$ with $a_i=v_2(3x_i+1)$ and all $x_i$ positive odd. This clock differs from the shortcut clock above.

For an odd time i record its angle $u_i=\{\log_2(x_i/S)\}$ at fixed S, the parity decisions to its right and the inverse decisions to its left. Its angle advances by $\log_2 3+\log_2(1+1/(3x_i))$ modulo one. Its right word of length r fixes $x_i$ modulo $2^{1+\sum_{j=i}^{i+r-1} a_j}$, by subtracting the affine recurrences and using odd endpoints. Its left word of length l fixes it modulo $3^l$ by forward iteration. Thus two distinct states with both words in common must differ by at least the **product** of those moduli. The placement in a single octave matters when turning an angle gap into a height gap.

The aim is to amplify these joint constraints along the *same* orbit via integral minors or higher tensors. A count of likely trajectories, a bound for a single pair, or a construction with a new start at every scale cannot exclude a fixed positive exception. In particular we have to charge the height of auxiliary maps as well as that of the original integer.

[One tensor](ONE_TENSOR.md) puts the ordinary anchor, the real displacement, the two valuation directions and auxiliary-prime orders into one homogeneous Vandermonde tensor. [Windows](adelic/WINDOWS.md) computes the projective Smith orders. [Jets](JETS.md) and [Dual](powers/DUAL.md) extract divisibility from the two ends of a relation. [Multiscale](adelic/MULTISCALE.md) and [Residues](adelic/RESIDUES.md) test simultaneous readings. The large frequencies needed to resolve tiny angular errors carry a height cost. [Phases](rotation/PHASES.md) illustrates the distinction between exact rank and metric closeness to rank one.

## What the OpenAI comparison does and does not supply

The reference snapshot is [openai/math at d8a83e95](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints). The notes cite specific source passages for their external inputs. We use those inputs conditionally and have not independently certified the manuscripts or checked their Lean development.

* The December 11 arithmetic tensor geometry method underlies [Triangle](rank/TRIANGLE.md). The December 14 simultaneous adelic law and price rules underlie [One tensor](ONE_TENSOR.md), [Diagonal](DIAGONAL.md) and [Dependent registers](adelic/DEPENDENT.md). The global determinant identity itself is elementary.
* The December 14 absolute spectral height inequalities, the Beal cover and the powerful progressions construction motivate [Four flags](powers/FOUR_FLAGS.md). The December 11 moving-forms estimate is used conditionally in [Anchor](adelic/ANCHOR.md). Neither estimate by itself produces a low-rank description modulo a prime dividing a state.
* [Exact shift](powers/EXACT_SHIFT.md) bounds the additional price of short, unwrapped time shifts under the stated axioms. [Continuation](powers/CONTINUATION.md) supplies the rational column-rank hypothesis through square-root widths on escapes. The macroscopic cube in Budget is outside that full-column-rank regime. A tensor price also differs from agreement slice rank.
* [Slopes](rotation/SLOPES.md), [Rotate](rotation/ROTATE.md) and several Fourier variants specify the proposed results imported from other branches. [Power](rotation/POWER.md) gives a separate route with a classical irrationality input. These claims are unnecessary for the Budget proof.

## Decisive open tests

* For an escaping launch, produce actual low-rank congruences on the **same** time-sum cube with high weighted coverage. The immediate target is to deduce a violation of [Budget (2)](BUDGET.md) from non-descent. Any deduction from simple factors of individual states must explain how the other time rows are covered. An exact fit on isolated dates is insufficient.
* Seek a stricter determinant upper bound from the real rotation errors on the **very same progression minors** used in Budget. It must account for the cost of scaling away nearly proportional rows and preserve their modular divisibility. The determinant of a freely transformed diagonal cannot close this gap.
* On a primitive cycle, test whether the two branch identities force a frequency of full order when the period has three or more distinct prime factors. See [Walsh](sustain/circle/WALSH.md) for the balanced blocks forced by a missing triple and [Reversals](sustain/circle/REVERSAL.md) for additional integer constraints. Pairwise coverage alone does not imply this. Even a full-order mode would require an independent upper restriction.
* Negative controls include the orbit of 1 for an expanding clock tensor, long prescribed binary words from changing launches, and nearly rank-one phase approximations. None supplies an escaping ordinary integer.

## Finite checks

Run each script with Python 3 from this directory. They exercise identities and bounded constructions, with no inference of all-depth verification.

- [check_synthesis.py](check_synthesis.py) checks Vandermonde factors, endpoint jets, integral restrictions and the circular covering count.
- [check_profile.py](check_profile.py) checks Smith layers, multilinear selection and positive cycle rectangles.
- [check_exact.py](adelic/check_exact.py) and [check_windows.py](adelic/check_windows.py) check determinant extraction and Smith profiles.
- [check_four_flags.py](powers/check_four_flags.py) checks finite constants for the conditional spectral application.
- [check_branch.py](rank/check_branch.py) and [check_rigidity.py](rank/check_rigidity.py) check parity, prime powers, scalarization and triangular restrictions.
- [check_wrapped.py](rank/check_wrapped.py) counts all integer sum classes for three wrapped progressions of length one million and verifies the arrival planes.
- [check_rotation.py](rotation/check_rotation.py) checks shortcut identities, substitutions and volume calculations.

## Starting points

Frozen research heads for comparison, without blanket reliance on their proposed analytic claims.

- [#234, folded cycles and waves](https://github.com/GettysburgResearch/collatz/tree/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212)
- [#236, endpoint and boundary](https://github.com/GettysburgResearch/collatz/tree/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor)
- [#238, Fourier and tensor tests](https://github.com/GettysburgResearch/collatz/tree/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213)
- [#239, sampled minor](https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/RANK.md)
