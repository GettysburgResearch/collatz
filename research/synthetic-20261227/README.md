# Collatz after the December 25 arithmetic papers

**Explore · PROPOSED · 27 December 2026.** We found useful methods
for the ordinary positive Collatz map. Neither escape nor a
nonstandard positive cycle is excluded. Nothing here invokes the
truth of the Birch and Swinnerton-Dyer conjecture (BSD). These
are written proofs for review with finite controls. There is no
new Lean verification or claim of priority.

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ and the odd return
$S(x)=(3x+1)/2^{v_2(3x+1)}$. The odd period counts odd departures.
The total halving count is the period under $T$.

## Start with three results

1. **Every large binary window at once.**
   [EveryBand](EveryBand.md) gives the proposed fraction
   $1-(1-1/\log_2 3)(1-r)-o(1)$ of odd dates on a fixed escape
   or on growing primitive cycles. On these same dates every
   interval of relative bit length $r$ contains many copies of
   every word on a fixed finite list. At $r=1/6$ the guarantee
   moves from 7.73% in [PR 259](https://github.com/GettysburgResearch/collatz/pull/259)
   to 69.24%. Both percentages are asymptotic bounds.
   [SparseRows](SparseRows.md) proves the $h^{1/10}$ version
   without the earlier triangle argument, with $h=\log_2 x$.
   The stronger $h^{1-\epsilon}$ version uses PR 259 LOW and
   ROWS as additional proposed inputs. Both use the stationary
   closed-set argument in WORDS. The real and finite place rank
   comparison is proved in [moving_residues](moving_residues.md).
2. **A near-linear cyclic rank bound.**
   [CycleBox](CycleBox.md) gives
   $R\ge(2-\log_2 3-o(1))\varphi(q)$ at **every** choice of origin,
   for the chronological matrix in [CycleChronology](CycleChronology.md).
   Here $q$ is the odd period divided by its gcd with the total
   halving count. The proof combines a positive polynomial annihilator,
   the integral cycle denominator and a classical logarithm estimate.
   The different rank $F$ in [CycleInverse](CycleInverse.md) measures
   short recurrences after rotation and separation into characters.
   It must grow as a positive power of $q$ with no height restriction.
3. **One positive trace.** [Atoms](Atoms.md) recovers all arrivals
   at 1 in a single finite measure, even with collisions. It uses
   fine arithmetic positions. The two-average version recovers
   entire cycle slopes without inverse-ray hypotheses. By contrast
   [CompactWindows](CompactWindows.md) uses a single scalar observation
   per depth in a fixed bounded range. With earlier trace and density
   inputs, a sharp lower bound is equivalent to universal convergence.
   The lower bound is open. [PositiveOverlap](PositiveOverlap.md)
   recovers the individual limiting rows from two histograms of
   arbitrarily slowly improving resolution, using substantially stronger
   separation inputs.

## What transferred

Read against the [December 25 release][history] at the linked revision.
The December 19 [rank paper][rank] used synthetic intersection theory.
[Arithmetic cohomology I][one] §1.1 explains how joint evaluations
record coincidence through a cokernel. Section 3.2, especially
Proposition 3.9, obtains joint distributions of two filtrations by
taking differences of intersection lengths. In our finite-dimensional
versions the length is rank or the log of a finite index.

* In [moving_residues](moving_residues.md) §§3–6, different probes
  on different dates are charged by the rank of the active rows.
  This is why sliding a digit window does not require adding up
  a separate exceptional set for every position. [DigitBands](DigitBands.md)
  and [MixedBases](MixedBases.md) give combined binary and ternary
  restrictions, including multiplicities and powers of mixed bases.
* [Windows](Windows.md) and [Cuts](Cuts.md) use two endpoints to
  test shared parity words even when the path comes back down.
  The rank loss comes from a common kernel. Failure of the stated
  linear factor bound forces an exact identity on a common interval
  of translated dates and a balanced combination of clocks from
  different high excursions. A rank-one combination requires a
  polynomially low intervening state. A real seven-bit cancellation
  starting at 27 illustrates why independence cannot simply be assumed.
* [CycleLayers](CycleLayers.md) computes the integral cokernel before
  separating characters. For the valuation word $(1,1,1,2,1,4)$
  the average misses a denominator of 59. The full list of character
  tests can itself lose a factor dividing $g$.
  [CycleSpread](CycleSpread.md) bounds the exponent range at small
  rank by controlling the minors of a shift at all places.
  [CycleInverse](CycleInverse.md) strengthens its unrestricted bound
  by inverting a binomial. The optional recent curve-period assumption
  in that paper is separate from both the classical result and BSD.
* The positive interpolation construction in [Artin §6][artin] and
  the zero-free test profile of [I, Corollary 13.13][one] motivate
  compact tests in [CompactWindows](CompactWindows.md). Products
  of boxes have a second use on the finite phase circle in CycleBox.

## Where the analogy ends

The forest hypothesis in [I, Theorem 2.8][one] concerns the
positive-energy graph of specified arithmetic section objects. A
forest of parity-copy instructions by itself supplies none of
those section objects. [II][two] compares with Galois cohomology,
[III][three] supplies periods, heights and regulators, and [IV][four]
uses a volume comparison for abelian varieties. The [general
paper, Theorem 1.1][bsd] supplies the leading-coefficient formula.
We found no identification of the Collatz time evolution with
the required Galois or abelian-variety data. In particular, the
signed cancellation in Cuts and the mass lower bound in
CompactWindows would each require a further arithmetic argument.
No independent review of the BSD proofs is claimed here.

## Review and replay

Begin with Atoms §1, CycleBox §2, and the finite lemma of SparseRows.
Then check moving_residues (7), the passage to (11), and the selected
subset implication in PR 259 LOW. For the trace criterion the earlier
FIRST, TAO, BUDGET and TRACE arguments in PR 237 are inputs. The
files specify the frozen source paths and exact dependencies.
A proposed result used as input retains that status throughout.
Finite replays do not verify a limiting theorem.

Run the following from this directory in a POSIX shell with Python
3.10 or newer. The checks use the standard library and import
siblings. Use normal interpreter mode because some checks use
Python assertions.

```bash
for file in check_*.py; do python -X utf8 -B "$file" || exit 1; done
```

[history]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/history.md#december-25-2026
[rank]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf
[one]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf
[two]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/paper.pdf
[three]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/paper.pdf
[four]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/paper.pdf
[bsd]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf
[artin]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf
