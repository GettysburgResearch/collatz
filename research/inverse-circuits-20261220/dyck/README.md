# First passage at height one

**Proposed deductions, 21 December 2026.** These are written arguments with explicit arithmetic dependencies. No proof of descent for all positive inputs or universal time bound is claimed.

For $t=2n+1$, write the Catalan parentheses as zeros and ones, with zero opening, and append one. For each resulting word take the unique positive integer below $2^t$ with this shortcut parity tape, given by the modular formula in [Law](LAW.md). Let $Z_t=(\log 2)2^{-t}\binom t{n+1}$ and $\mu=1-\frac12\log_2 3$.

**A 13-letter test.** Keep only words with at least eight ones in the final thirteen letters. By [Suffix §4](SUFFIX.md), the liminf of the sum of reciprocal integers over the retained words, divided by $Z_t$, equals
$$
                  (1-\mu)\frac{991}{1024}
$$
if and only if all positive integers reach one. Any failed path forces a strictly positive excess. The fair combinatorial fraction tends to $991/1024$ unconditionally. Proving the requisite upper bound with actual reciprocal weights remains open. A 1024-letter version compares **probabilities**, cancelling the total reciprocal weight. With slowly growing windows the filter recovers the entire excess.

## Argument and independent checks

1. [Grid](GRID.md) uses [PR 248, Erase][erase] to keep an exact initial word together with a fine mesh of counts. [Meander](MEANDER.md) handles a barrier at distance one, including a second comparison for hits in the initial gap.
2. [Law](LAW.md) evaluates the mass across first heights from one through a constant times the square root of t. The normalized log-size distribution at height one has a continuous part and a possible atom at $\mu$. The proof uses [Flux](../records/FLUX.md) and its renewal inputs. **Concurrent overlap** with [PR 252, Catalan][other] includes the height-one total and the terminal-level Rayleigh law. The arguments were developed separately. This packet uses the grid and the two-gap estimate. No priority claim is intended.
3. [Mirror](MIRROR.md) compares heights a quarter of the way from either end of the Dyck word. [Suffix](SUFFIX.md) separates the two contributions even with fixed filters. It uses a deterministic count of missed first levels valid without a limiting escape speed.
4. [Cutoff](CUTOFF.md) separates escape and other cycles by the triangular Fourier cutoff $3^{n+1}$. [Slopes](SLOPES.md) reads the distribution of possible cycle odd fractions from a continuum of launch-size thresholds. No cycle search or numerical inversion is needed for the statement.
5. Independently, [Rate](RATE.md) gives the exponential rate of late score records just above the typical deadline using [PR 248, Fourier][fourier]. Its lower input includes the supplied-state estimates cited there. [Gap](GAP.md) gives an alternative for a single biased layer. Even a small exponential saving at one fixed bias strictly between .5 and .55 would imply a universal logarithmic hitting-time bound and sharp entropy rates in a neighborhood of .5. Selecting the branch is open.

## Replay

From this directory with Python 3.10+ and GCC supporting unsigned 128-bit arithmetic, run

~~~sh
python3 -B check_walk.py
python3 -B check_words.py
python3 -B check_filters.py
g++ -std=c++17 -Wall -Wextra -O3 layers.cpp -o /tmp/catalan251
/tmp/catalan251 14
~~~

The integer checks include both signs through t = 17, the involution for the mirrored sums, exact suffix histograms, and the rational constants in the fixed tests. The C++ program sums floors after multiplication by $2^{80}$, with total rounding loss below the Catalan count in those units. The optional trigonometric column is floating point. Passing 19 instead of 14 reaches t = 39. That layer has 1,767,263,190 words, minimum positive representative 30736 and normalized sums about 0.724994 and 1.159620. The positive sum is still below the entire limiting range. This is a check of finite arithmetic, with no extrapolation or Lean verification of limits.

[erase]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/ERASE.md
[fourier]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/FOURIER.md
[other]: https://github.com/GettysburgResearch/collatz/blob/9f4a4f3f3b1e560f7570bc8e2db848f40727fbfb/research/survival-mixing-20261220/CATALAN.md
