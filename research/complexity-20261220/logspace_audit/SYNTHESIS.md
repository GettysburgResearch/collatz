# Generating and checking the exchange advice

**PROPOSED corollary.** Use the scales and notation of [the exchange construction](../programs/PHYSICAL.md). A polynomial list of adjacent switches on polynomially many slots admits an offline Las Vegas polynomial-time algorithm to generate valid advice. It uses no switch settings. The compiled constants and the length of the final program may depend on the successful randomness. The algorithm never returns an erroneous switch list.

This concerns circuit synthesis before receiving the data bits. It does not turn an offline randomized synthesis into a logspace-uniform circuit family or a uniform deterministic reduction. A fixed choice of a correct output at each input length is still nonuniform advice. A separate deterministic construction, if available, would supersede the randomized bound.

## Exact tests for the samples

For any nonzero rational direction vector $v$, draw the $L$ digits of a tracking block independently and uniformly. For each chosen arm compute its number of odd departures $u_i$ by iterating the affine record with the drawn representative. Put $z_i=u_i-L/2$. Require $|z_i|\le L/10$ and $v\cdot z\le-\|v\|_2$. For zero $v$ substitute a coordinate direction. By [STEERING, (2)](STEERING.md), the probability to pass is at least $1/(2000w)$ at every valid call. The dot-product test is a sign and a comparison of squares. Even in a block where some copies are omitted from the test, their updates are computed on the same bits. The improvement test is used for the included records only.

Every direction needed in the exchange algorithm can be rational. Interpolate linearly in a fixed number of equal steps, taking ceilings by integer square comparisons to ensure the required motion bound. Positions are half-integers. The clamp, selection of copies and target drift can all be evaluated exactly. The path lengths are polynomial, and each interpolation endpoint uses only the current positions and fixed target grid. No iterated irrational approximation occurs.

For the long absorption block, retain the exact incoming records. Draw $F$ bits and simulate the copies on that word. One can test all of the following simultaneously.

1. The marginal count bounds after $B$ and $F$ bits from the exchange construction hold. Compare fourth powers or squares to remove fractional exponents.
2. Each spectator pair has equal final intercept and exponent. This is checked as rational equality, including the exponent of the continuation. The selected labels and distinct groups retain the required separations.
3. The additive contribution created within this block on each canonical trajectory is at most $F^2$. Track it using the recurrence $b'=(3^e b+e)/2$ from zero and the actual departure bits. One may also directly check the boundary bound for the carried contributions.

The success probability tends to one uniformly at a valid entry and in particular is at least one half for sufficiently large $w$. On a failed sample restart **that block** from the saved records. A bit choice that met the preceding tests, however unlikely, still has the invariants required for the next call. This is why one pays a sum of costs over calls rather than a product of inverse probabilities over gates.

The deterministic two-record stage chooses each parity by solving a linear equation modulo two, whose coefficient is always odd. Rational records may be maintained as pairs of signed integers with reduced denominators. Throughout a gate the division by two cancels a factor of the numerator after clearing powers of three. All exponents, denominators' bit lengths, dyadic additive-term bit lengths and real log magnitudes are polynomial by the size bounds in [PHYSICAL §7](../programs/PHYSICAL.md). Thus a trial has polynomial bit cost. There are polynomially many block calls even on the longest sequence of successes. Fresh trials and the conditional bounds above prove polynomial expected time, almost sure termination and zero error. Capping the number of draws at $2000w\lceil\log(P/\epsilon)\rceil$ per call for an upper bound $P$ on the number of calls gives failure probability at most $\epsilon$ by a union bound, with failures signaled explicitly.

The polynomial degree and lower cutoff for $w$ in this statement are absolute existence constants as in the steering theorem. The asymptotic result makes no small-instance performance claim.

## A deterministic local verifier

A witness can include the ordered list of chosen block residues at each gate, the orientation bit of each switch, its two exceptional residues and the list of slot formulas at each gate boundary. Keep the following exact recurrence. At a block of length $l$ and residue $r$, replace each record $(b,a)$ by
$$
 \big(T^l(b+3^a r),\,a+Q_l(b+3^a r)\big),
$$
where $Q_l$ counts odd departures. For a single gate, run it from every incoming slot separately with each of the two possible settings. The resulting records must equal the same outgoing list, permuted according to the requested exchange. Check both the no-exchange and exchange cases. Also check that only the programmable residue depends on the bit and that its difference is the prescribed power of three with the correct sign. Concatenate the shifts in the common variable and compare the resulting constant and coefficients with the claimed packing. Check initial labels, terminal exponents and any numerical length and spacing promises used downstream.

A verifier may expand every claimed exponent and time in unary in the witness, so there is no subroutine for creating a huge integer from a short unchecked exponent. Under the polynomial scales the expanded witness still has polynomial length. The independence of the outgoing list proves correctness by induction on gates. Only $2m$ trajectories per gate need to be checked, with no enumeration of all $2^g$ global settings. The witness checks a specific finite list. The existence proof for arbitrary list length is the separate argument in PHYSICAL.
