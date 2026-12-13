# Ternary divisibility on signed inputs

**PROPOSED, conditional.** [Signed mesh](SIGNED_MESH.md) compares
an h-th order divisibility test and the same average taken at h+1
different denominators. It derives the Gaussian derivative with its
coefficient and a test for positive Collatz at order one. The
conditional input (M) is an earlier fixed-interval claim. All the
numerators tested by the theorem are negative. The unknown sign
appears because they can cross to the positive side before the
denominator clears.

[Exact checks](check_signed_mesh.py) run with Python 3.

    python -X utf8 -B research/lichtman-sieve/check_signed_mesh.py

The small calculations cover 13,590 signed denominator shifts,
40,770 mark bounds, 55,095 nonempty prefix intervals and 66 finite
sieves, including 4,686 occurrences of early absorption at zero.
They do not test an asymptotic claim. With a deliberately shortened
one-step mark at depth four the logarithmically smoothed first
difference times $\log 2$ is $-1/128$. The main test uses $r^2$
odd steps at depth r for a reason.

[SignedMesh.lean](SignedMesh.lean) was checked with Lean 4.36.0 and
only its standard library.

    lean research/lichtman-sieve/SignedMesh.lean

It proves the exact denominator shift and the uniform clipped-mark
error including early zero absorption. It also proves finite
numerical versions of (3) on each positive odd integer y. The
integer numerator of the mark is exactly N when the orbit avoids
one and $N\ge100y^4$, and is at most $8j$ if the j-th odd iterate
is one. It does not formalize (M) or the limiting analysis.

## The centered trace

[Tangents](TANGENTS.md) starts from any bounded mark b on the
positive odd integers. Its trace is a periodic function formed by
sampling a real density at positive shifts on a dyadic sequence of
scales. Assuming the real density estimates specified there, the
averaged right jump at $\log_2 N$ has digits
$b(A_d(-N))$ in base three for a Boolean mark. Every marked start
occurs among the digits on every open arc. For nonnegative marks,
a single marked start forces infinite variation on every open arc.
The regularity criterion for Collatz in §3 remains open. It does
not use the equidistribution hypothesis (M) of Signed mesh.

SignedMesh.lean also verifies the two lift identities in (1),
the recovery at every depth $d>2y$ and the accumulating lifts in
§3 of Tangents. The limiting analysis is a written argument.
