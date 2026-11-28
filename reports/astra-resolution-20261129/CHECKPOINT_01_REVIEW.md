# Checkpoint 1: reconstructed arguments and exact controls

Date: 28 November 2026, during the active second nine-hour pass.
The interval remains 22:17:05 UTC through 07:17:05 UTC the following day.
This is an intermediate checkpoint, not the end of the pass.

## Mathematical status

No complete proof or counterexample is established. Three arguments have been
reconstructed by the coordinator. They address mechanisms that could cover
whole classes of ordinary orbits, but none presently supplies all the hypotheses
needed for the complete conjecture. The lanes continue independently and may
combine or change direction.

### Every progression carries a nonconstant basin label's value distribution

The analytic note considers a Boolean function constant on ordinary Collatz
components. If it is nonconstant, its restriction to every positive arithmetic
progression is not eventually periodic. The reason uses the full component
form of the Monks arithmetic-progression sufficiency theorem: every progression
meets every ordinary weak component. An eventually periodic restriction would
contain a monochromatic tail progression, forcing the same color on every
component.

For its power series F, Cantor's integral-coefficient bounded-characteristic
theorem then makes the radial mean U(r) of log-plus |F| unbounded. Boas's
finite-alphabet theorem, in the Breuer–Simon presentation, gives the stronger
natural-boundary statement. The note also obtains a value-distribution
conclusion: on any nondegenerate finite line segment of values, for almost
every value w the integrated zero count N(r,w) is asymptotic to U(r).
Consequently these zeros fail the Blaschke condition.

The coordinator reconstructed the value-distribution step directly. The
segment integral of the absolute difference between log|u-w| and log-plus|u|
is bounded uniformly in u. For the negative logarithm this follows by
integrating the length estimate for the intersection of a segment with a disk;
for large u the ratio is uniformly bounded. Jensen and Fubini give a uniform
L1 bound on N-U. Sampling at U(r_k)=k^2, applying Markov and Borel–Cantelli
for countably many tolerances, and then interpolating by monotonicity proves
the full radial asymptotic, not merely a subsequence conclusion.

A positive-length set of values with a Blaschke upper bound for even one
progression would therefore prove constancy of the whole label. Such an upper
bound has not been obtained. The available counted fusion gives only
U(r) <= (1/2)log N - (1/4)log log N + O(1), with r=exp(-1/N).
The coordinator checked the cylinder truncation error and Parseval argument;
this estimate is still divergent.

The exterior-disk control is an actual basin label for the positive 3x-1 map,
whose distinct cycles make it nonconstant. Under inversion its generating
function satisfies the same algebraic plus-map functional equation outside
the unit circle. This correctly limits sign-insensitive boundary reasoning:
the arithmetic of the positive interior problem is essential. The control is
not an ordinary 3x+1 counterexample.

### Primitive cycle denominators and short polynomials

The arithmetic note starts with a genuine cyclic valuation word, including
the case where its length and total valuation have a nontrivial gcd. Rotating
at a minimum discrepancy makes the phase coefficients integral and
nonnegative. In the field with alpha^q=2, the cyclic affine equations give
(alpha^e-3) sum F_i = B(alpha). Bezout supplies a residue u modulo
D=2^e-3^q with u^q=2 and u^e=3, hence D divides c B(u), where c is the common
reduced denominator. For coprime length and total valuation, the principal
ideal and evaluation kernel both have index D, yielding the stated exact
denominator formula. For repeated phases only the weaker divisibility is
used.

The rank-two relation lattice has area of order q. Along slopes tending to
the irrational log_2(3), its shortest vector tends to infinity, so a reduced
basis has maximum size o(q). The coordinator checked the reduction and the
construction of two integer binomials Q_v vanishing at u modulo D. Their
independence prevents a common complex root. For each irreducible factor of
a polynomial P, select a coprime Q_v and use the nonzero resultant. Mahler
measure bounds give the gcd estimate with the declared degree and height
cost. The factorization and content contribution were retained.

Classical two-logarithm bounds, used as an outside mathematical input, give
the quantitative near-critical estimates. They are not newly formalized
here. These estimates imply exponential denominator growth for phase profiles
with sufficiently small polynomial or recurrence complexity. The interior
recurrence reduction uses irreducibility of X^q-2 to ensure its short
remainder is nonzero. For repeated phases the profile consists of aggregated
phase coefficients; it is not silently replaced by the individual word.

This is not an exclusion of all integer cycles. No low-complexity recurrence
for every hypothetical cycle has been proved, and high-complexity profiles
remain outside the conclusion.

### Independently chosen depths of a single persistent boundary

The unrestricted note uses the two orientations of the same persistent
dyadic color boundary. Its lower numerators always have one color and its
upper numerators the other. Thus the two depths may be chosen independently;
synchronous depth is unnecessary.

For an eventually periodic binary tail r, the endpoints after the matching
number of actual shortcut steps are A 3^{q_k(u)} + T^k(u), with rational
shadows u=-r and 1-r. If both shadows enter nonzero cycles, choose progression
depths for each cycle and then subsample to equalize their positive odd-count
increments. The resulting positive ordinary columns are X_j=a3^{Qj}+b and
Y_j=3^d X_j+D, with integer D. The established adjusted affine merger theorem
and open power-column sampling force a merger in this column. Opposite fixed
colors are impossible.

The coordinator checked that integrality of D follows from j=0, that the
multiplicative closure of 3^Q is open, and that a closed Haar-null exceptional
set has upper Banach density zero along the column by finite cylinder covers.
The proof does not treat a distributional almost-everywhere assertion as a
pointwise assertion on an arbitrary fixed orbit.

The arbitrary-affine merger itself is credited to the earlier PR221 and
PR222 arguments. The contribution here is independent clocks on a single
oriented boundary at arbitrary odd rational denominator, and the resulting
finite-run exclusion. The corrected note explicitly cites PR222's
RATIONAL_ROOT_TANGENTS.

For the block 1011, the two shadow periods and odd frequencies differ.
Their selected depths nevertheless give X_j and 9X_j+2. Exact finite
witnesses cover all 32 relevant binary cosets and rule out 2,359,288
consecutive copies after a different four-bit block. This number is a
finite illustrative consequence, not a horizon after which Collatz is known.

The later correction also records that ternary-power denominators at least
nine were already excluded unconditionally by PR221's forbidden factor 100.
Among the 494 paired templates excluded here, 92 survive every earlier
same-date counted-factor screen. The coordinator checked the finite decision:
once both rational arms have reached cycles, a first later meeting is
impossible by injectivity on the cycle; an earlier meeting persists with its
odd-count difference. The new checker therefore decides this comparison
exactly, without merely stopping at an empirical horizon.

Zero shadows and general irrational addresses are still untreated by this
argument. The lane is continuing with these cases and other full-proof
mechanisms.

## Exact computation and execution scope

The local execution environment disconnected shortly after the initial
publication. The initial clean checkout passed the five default repository
integrity gates before that failure. No subsequent local Python, repository
integrity run, or Lean build is claimed.

Both supplied JavaScript checkers were read and independently replayed by the
coordinator in the functions.exec ECMAScript V8 runtime using exact BigInt
trajectory arithmetic. Only their final console entrypoint was changed to
return the result. The scripts contain no filesystem or network operations.
Their exact source blobs and resulting counts are in CHECKPOINT_01_CHECKS.json.

- Rotation checker: 2,883 rational cycles, including 881 repeated reduced-phase
  cases; 14,569 field-coefficient checks; 531 resultant divisibility controls.
- Boundary checker: 510 paired-alphabet blocks, consisting of 494 with two
  nonzero cyclic shadows, eight alternating zero-shadow cases, and eight
  all-ones cases; 92 nonzero cases survive every synchronous counted-factor
  screen; 320 independent-clock pairs; 32 merger cosets.

These checks test identities and finite certificates. They do not prove the
infinite number-theoretic estimates, outside theorems, or a complete Collatz
result.

## Source and publication pins

Analytic input commit: dac3626702fc46a0d917463e3b9a199516c14454.
Arithmetic input commit: 417d10ab7446ccf1cf73ccf0e4dcd778a017079f.
Corrected unrestricted input commit: 0142b9b27d044ae71d65a31ac8bf7721df3b4c48.

The five lane files are imported by their exact Git blob identifiers into
the coordinator tree. GitHub verifies the object creation, expected parent
lease, and resulting PR head. There is no local-tree comparison after the
environment failure. The root continues to write and review through the
GitHub connector. No merge into main is requested.
