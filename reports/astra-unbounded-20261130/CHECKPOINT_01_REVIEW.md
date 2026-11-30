# First coordinator reconstruction

The polynomial files were read at explorer commit
`8638e8ceeaa36288c573f7d9da1ecdcf0d2f2d8f`. The coordinator reconstructed
the written arguments independently of their author's replay. Their
status remains **source-qualified written mathematics**: the oriented
binary absorption estimate from PR146 is an imported Collatz theorem,
not a formalized result of this checkpoint.

## Polynomial inputs

The derivative-tail estimate uses Lagrange interpolation at `D` distinct
residue classes. Its valuation contradiction retains the valuation of
the actual leading derivative coefficient `Da`; repeated critical roots
and arbitrary lower-coefficient heights are allowed. On a fixed
derivative-valuation stratum the higher polynomial digits are a
permutation of each binary quotient, because the divided difference
has odd slope. The number of required original input bits never exceeds
the physical deadline.

The deterministic initial segment can change the two grades. The proof
tracks that change before applying the remaining-time absorption input,
and restores the exact equation
`J_t(F(n))=s+J_t(3^s F(n)+d)` at the common endpoint. An isolated equality
of low representatives is not treated as a whole-cylinder merger.

## Consecutive-prime tables

The upper sieve discards all small primes through the offset range.
The remaining linear-form roots are distinct, so its constants are
uniform over moving prime offsets. An Euler-product weight and its
logarithmic mean justify the denominator lower bound in the large-sieve
inequality. No prime-tuple lower estimate is assumed. The total span
of a block is handled by summing actual consecutive gaps.

The union over offsets is made before selecting a data-dependent block.
The final exponent is `-1/2+kb+o(1)`, negative in the stated range.
For inequivalent monic shapes, fixed parity cylinders give a nonzero
polynomial equation of bounded degree. Summing its roots over all
independent pairs of clocks gives the stated early nonmeeting bound.
This is early separation; it says nothing about eventual components.

## Local evidence

The coordinator freshly compiled the six displayed integer-polynomial
roots with Lean 4.36.0 and imported the resulting module in a separate
check file. All printed dependencies are standard Lean axioms. The
finite Python replay passed normally and under `-O` with identical
output. [Exact transcript and file hashes](COORDINATOR_POLYNOMIAL_REPLAY.json).
These checks do not formalize the concentration, prime sieve, limiting
density, or infinite coalescence estimates.

## A simplified escape dependency

The coordinator also reconstructed PR224's height-record edit argument
using only the elementary bound
`product_(u in S)(1+1/(3u))≤|S|+1` for distinct positive integers.
The resulting explicit finite integer test and the unchanged asymptotic
square-root coefficient are in
[the record certificate](../../research/astra-unbounded-20261130/ELEMENTARY_RECORD_EDIT_CERTIFICATE.md).
The original square-root coefficient is credited to PR224. No upper
covering theorem or universal convergence is supplied.

## Two-ended periodic edit rigidity

The additional explorer-A source is
`97c9d1b89fb1ccbf8e3a21128210d22eea52996c`. Its new conclusion is
superlogarithmic edit separation from every disjoint fixed positive
cycle, with the comparison ranging over the entire ordinary inverse
tree of a fixed target. The coordinator independently reconstructed
the following critical steps.

First, bounded groups of edits give an affine endpoint relation with
two arbitrary integer endpoint differences and finitely many internal
terms of the form `c_i 2^(t_i) 3^(a-u_i)`. Long intervening matches
make the exponent gaps diverge; bounded groups and endpoint trims
are fixed only after taking a subsequence. Zero group errors may be
discarded without asserting that every edit has a nonzero error.

The two different choices of local forms at infinity, two and three
leave product bounds `C|D_start|2^(-m)` and
`C|D_end|3^(-a)`, respectively. The saving exponents are independent
of the number of edit groups; their ineffective onset need not be.
Dividing an integer vector by its gcd can only improve the required
product bound. The coordinator opened Evertse's statement of
Schlickewei's Subspace Theorem, including its dimension-two example,
and checked this normalization against the stated primitive-vector
version. No local formalization of that theorem is claimed.

The exceptional subspaces are excluded by an actual valuation
contradiction: the last retained error is uniquely smallest at three
in the first coordinate choice, and the first is uniquely smallest
at two in the second. Nonzero endpoint differences and positive
periodic odd frequency are essential. The end-coordinate estimate
then bounds a block with a fixed allowance of edits by the logarithm
of its later height, with a multiplicative coefficient independent
of that allowance. Grouping an entire alignment in blocks of `k`
edits and letting `k` grow after the large-prefix limit gives
`D_b(N)/log N→infinity`.

Together with the elementary escape result above, this gives the
written equivalence between full Collatz and the assertion that
every fixed positive source admits `O_x(log N)` covers by actual
paths ending at one. The coefficient may depend on the source.
**The upper covers are not constructed.** This removes the earlier
finite threshold in the equivalence; it does not establish its
universal hypothesis.

Three finite affine-telescope roots were freshly compiled and
independently imported. The exact replay checked 7,776 short
alignments and 6,797 nonzero dual products; optimized Python was
correctly rejected before assertion checks.
[Exact transcript](COORDINATOR_PERIODIC_EDIT_REPLAY.json).
