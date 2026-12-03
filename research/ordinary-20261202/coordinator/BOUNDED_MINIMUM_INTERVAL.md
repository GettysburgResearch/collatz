# An interval excluded for the ordinary bounded least-disagreement cycle

**Proposed theorem with an exact integer certificate.** In the bounded alternative of PR205, the minimum odd integer s of the specified nonstandard cycle cannot lie in

    2^199 ≤ s ≤ 2^65536.

The result applies to all cycle words allowed by this alternative, including nonmechanical words and arbitrary common factors of the two clocks. It requires no exhaustive forward Collatz verification over the interval. It leaves smaller and larger possible minima, other cycles outside the PR205 alternative, and the alternative in which the trajectory crosses the height ceiling. [PR205, ordinary excursion](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md)

## Available clock range

Write p for the least number of odd steps around the cycle and h for their total valuation. Write gamma = log₂ 3. All odd sites x lie in [s,(16s+7)/3], the valuations are 1 or 2, and the landing site of every step of valuation 2 is at most 4s+2. The latter is an odd-run entry. Summing logarithms over the exact odd steps gives

    h/p − gamma = p⁻¹ Σ log₂(1+1/(3x)).

For s ≥ 2^71 this is strictly between 1/(12s) and 1/(2s). Indeed log(1+t) lies between t/(1+t) and t, and 2/3 < log 2 < 7/10. The first bound on log 2 follows from the first term of 2 atanh(1/3), and the upper bound follows by bounding its tail by a geometric series with all subsequent odd denominators at least 3.

The earlier strip recurrence bounds the possible past words of length j. Each such word prescribes the terminal y modulo 3^j, using the fact that every division by two is invertible there. The prior 4096-step count gives C < 2^3106. Write C_j for its intermediate overcount at length j. The supplied replay additionally checks min(2^j,C_j) ≤ 2^(10+3106j/4096) at every residual length 1 ≤ j < 4096. Splitting a past of arbitrary length k into complete blocks and one residual now costs at most 2^(10+3106k/4096) words. At k = ceil(log₃(6s)) there is at most one allowed positive integer per terminal residue. Integer comparison gives 2^(3106·1000) < 3^(479·4096). Thus

    p ≤ 2^13 s^(479/1000).

This makes explicit the constant needed here. The prior work obtained the exponent and the eventual upper-convergent conclusion. [PR200, Theorem S and strip recurrence](https://github.com/GettysburgResearch/collatz/blob/81ea4c1754d73c98d1451447527e6b2ba56977cc/research/regularity-rigidity-20261124/minimum-closure/MINIMUM_CLOSURE.md)

## Sharpening the count for the lower octaves

For a height interval L ≤ s ≤ U with U ≤ 2L, choose a past length k and put w=2·3^k. Partition possible terminal values y by their relative heights in the half-open bins

    1+iw/U ≤ y/s < 1+(i+1)w/U.

Each bin has physical length at most w. Odd endpoints belonging to one length-k word agree modulo w. It follows that a word accounts for at most one actual odd endpoint per bin, including at equality of the bin length and w. The extra terminal bin in the code covers the additive 7/3 in the original ceiling, since w ≥ 6 and U ≤ 2s.

Starting at y and following a reverse word of j edges with total valuation A, the ancestor divided by s equals (y/s) 2^A / (3^j Q_j), with 1 ≤ Q_j ≤ 1/(1−k/(3s)). The latter follows by multiplying the native corrections, then majorizing their binomial expansion by a geometric series. All uses here have k < 4096. The generally allowed normalized height times Q_j is at most 533335/100000. At a landing from valuation 2 its upper bound times Q_j is at most 400001/100000. These rational constants use only s ≥ 2^71. Thus a grade A at depth j can survive only if

    (U+(i+1)w) 2^A ≥ U 3^j,
    (U+iw) 2^A ≤ (533335/100000) U 3^j.

A reverse edge of valuation 2 can leave that site only if the second inequality also holds with 400001/100000. At each surviving grade the recurrence adds the allowed outgoing choices to grades A+1 and A+2. The global bounds on both the true terminal and ancestor heights give 1/5.334 < 2^A/3^j < 5.334. Thus A differs from floor(log₂(3^j)) by at most 3. The checker sums over terminal bins, using a slightly enlarged grade window, and takes the least upper bound among tested values of k. The count uses a new terminal partition adapted to the odd ternary lattice.

On each closed height interval, a possible fraction h/p is enclosed between a lower rational bound on gamma plus 1/(12U) and an upper rational bound on gamma plus 1/(2L). The simplest rational in this closed interval has a denominator at most p. To compute it, return an integer in the interval whenever available. Otherwise remove the common integer part and invert the positive remainders, reversing their order. Undo the operations in reverse. At the integer base case the chosen smallest integer has numerator and denominator no larger than those of any fraction in the interval. Each reverse map sends (p,q) to (a p+q,p), preserving this simultaneous comparison. This justifies the calculation even when h and p have a common divisor.

From exponents 199 through 1151 inclusive, 710 octaves are excluded by the original forward count with its intermediate values, 242 by the reverse count, and one by subdividing it into eight equal intervals of height. In every case the largest possible p is strictly smaller than the minimum admissible denominator.

## The upper octaves

For 2^1152 ≤ s ≤ 2^65536, the clock bound gives 1/(2s) < 1/(2p²). The reduced clock fraction is then a continued-fraction convergent to gamma by Legendre's criterion. Its denominator q ≤ p is at most 2^32768. The checker computes common partial quotients of rigorous lower and upper rational bounds for gamma until the denominator exceeds this cutoff. All 19,238 quotients encountered are at most 24,477, including the next quotient after every denominator at or below the cutoff. Hence the absolute error of any such convergent is greater than 1/((32768+2)q²), by the exact formula for the error using the next complete quotient. Since (32768+2)·2^26 < 2·s^(42/1000), this contradicts the upper clock error 1/(2s).

The logarithm bracket uses gamma = atanh(1/2)/atanh(1/3). At precision B, the summation uses integer floors of 2^B/((2j+1)b^(2j+1)) for b=2,3. Nested integer divisions give these floors exactly. The missing terms after the first zero numerator power contribute less than 2 in scaled units. Adding one unit per retained term and a further two units provides an upper bound. The entire certificate uses integer arithmetic and rational comparisons. [Replay](check_bounded_interval.py)
