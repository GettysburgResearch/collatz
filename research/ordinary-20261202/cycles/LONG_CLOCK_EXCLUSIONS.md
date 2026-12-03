# Continued fractions extend two positive-cycle exclusions beyond seventy million bits

Let \(s>1\) be the least odd state and \(M\) the greatest odd state of a primitive positive ordinary cycle. The following implications hold throughout the indicated finite ranges.

| Hypothesis | Excluded range for the minimum |
|---|---|
| Every odd valuation is one or two, and \(M\le(16s+7)/3\) | \(s\le 2^{70,050,979}\) |
| All valuations, with \(M\le39999s/10000\) | \(s\le 2^{93,206,697}\) |
| All valuations, with \(M\le301s/100\) | \(s\le 2^{159,025,744}\) |

The first line includes the entire bounded least-tripling-disagreement alternative. The remaining two imply lower bounds on the physical odd spread of every positive cycle in their ranges. The new portion in each line starts at \(\log_2s=65536\). Smaller minima use the previously established finite certificates and the published direct convergence verification below \(2^{71}\). [Bounded binary strip](../coordinator/MIXED_MINIMUM_WINDOW.md) · [Unrestricted 3.9999 strip](../creative/FINITE_FOUR.md) · [Unrestricted 3.01 strip](../coordinator/MANY_SMALLER_PRECURSORS.md) · [Bařina](https://doi.org/10.1007/s11227-025-07337-0)

## A shared prefix on both sides of the logarithm

Put \(\gamma=\log_23\), \(B=67,109,888\), \(N=\lfloor 2^B\gamma\rfloor\). The independently run [direct FLINT verifier](check_long_cf_prefix.py) computes \(N\) from directed Arb arithmetic. The SHA-256 of its unsigned big-endian bytes is \(\mathtt{5b34369efdda5df4a3f350066be8c78f18cb715d2a7dbd0055e0f7e324520044}\).

The verifier computes the first 19,599,474 ordinary continued-fraction quotients of **each** of \(N/2^B\) and \((N+1)/2^B\), compares every entry exactly, and reconstructs the last convergent from the common quotient array. The largest entry is 14,465,967. The final denominator has 33,554,441 bits. A fixed continued-fraction prefix occupies an interval, so the irrational number between these two rationals has the same prefix. In particular, all next partial quotients after convergent denominators \(q\le 2^{33,554,432}\) are included.

The earlier Woods audit verified a weaker power-law inequality through this denominator range by determinant witnesses. The published top-slab log also reported the maximum quotient. The present check uses FLINT's public continued-fraction routine on both complete rational endpoints in place of the original custom half-GCD counter. The arithmetic here uses neither the subsequent analytic mesh nor an asymptotic irrationality-exponent conjecture. The direct replay ran with python-flint 0.9.0 and FLINT 3.6.0 on 64-bit Linux. [Earlier source audit](../square/WOODS_ALL_HEIGHT_AUDIT.md) · [Pinned source of the original bridge](https://github.com/jamescwoods/effective-diophantine-constants/blob/8f245373ce2844e07093c05d4575e7faf99ef2eb/audit/cfbridge.py) · [FLINT continued fractions](https://flintlib.org/doc/fmpq.html#continued-fractions)

For every integer \(a\) and every \(1\le p\le2^{33,554,432}\) this gives
\[
        \left|\gamma-\frac{a}{p}\right|>\frac{1}{14,465,969\,p^2}.       \tag{1}
\]
Reduce the fraction to denominator \(q\le p\). If it is not a convergent, Legendre's criterion gives an error at least \(1/(2q^2)\). Otherwise the exact convergent error is strictly greater than \(1/((a_{j+1}+2)q^2)\) by the formula using the next complete quotient. This also covers a clock initially presented with a common factor.

## Applying the three period bounds

Write \(z=\log_2s\) and let \(p\) count the odd sites of the least period. The product of the native edge equations gives \(0<A/p-\gamma<1/(2s)\). In the three strips the existing effective estimates, in the same order as the table, are
\[
 p\le2^{13}s^{479/1000},\qquad p<2^{21}s^{36/100},\qquad
 p<s^{211/1000}\quad(z\ge65536).
\]
For the first bound the required landing inequality for a valuation-two edge follows directly from its predecessor ceiling, since \(4x'=3x+1\le16s+8\). Thus it applies to every binary cycle in that physical strip. The second estimate follows from the shortened Sidon word calculation before that proof invokes its finite convergent table. The third follows from the actual unrestricted integer three-sum calculation throughout the strip of ratio 3.01. Its derivation bounds the number of columns before any restriction on valuation-three frequency. [Binary period bound](../coordinator/BOUNDED_MINIMUM_INTERVAL.md) · [Shortened Sidon estimate](../creative/FINITE_FOUR.md) · [Unrestricted triple-code exponent](../creative/ANCHORED_SIXTH_DIFFERENCE.md)

Write any one of these bounds as \(p\le2^c s^d\), with \((c,d)=(13,.479),(21,.36),(0,.211)\), respectively. In its stated range, \(c+dz\le33,554,432\). The three terminal exponents are precisely \(\lfloor(33,554,432-c)/d\rfloor\). Also \(24+2c<(1-2d)65536+1\) in every case, so
\[
       14,465,969\,p^2 < 2^{24+2c}s^{2d}<2s
\]
throughout this upper range. This contradicts (1).

For a separate lattice computation that needs a bounded-denominator approximation to a large rational, [the companion helper](large_cf_approximants.py) returns the two Farey candidates and checks its answers against Python's exact rational algorithm. It uses python-flint and the [pinned half-GCD source](https://github.com/jamescwoods/effective-diophantine-constants/blob/8f245373ce2844e07093c05d4575e7faf99ef2eb/audit/myhgcd.py). The direct logarithm-prefix proof above has no dependency on that helper.
