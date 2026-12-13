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

## A harmonic calculation of the sign

[Harmonic](HARMONIC.md) proves a one-sided identity at every
assigned denominator with the kernel $h(x)=\mathbb E(1/(x+R))$.
For invariant marks the signed sum equals the contribution of
first-step crossings, with the adverse sign for the proposed
order-one test. This identity uses no external density estimate.
We also derive the average over depths from the pointwise density
equation and bounds, independently of (M). The proposed quantitative
error for the cumulative sum is $O(\sqrt{d\log(2d)})$ with
the additional estimate in §5.

SignedMesh.lean checks reverse gap words, the first-passage
inequalities and the pairing condition at the cutoff. Run the
additional [finite tests](check_harmonic.py) with

    python -X utf8 -B research/lichtman-sieve/check_harmonic.py

These check 3,533 negative lifts including 367 first passages,
10,599 reciprocal identities, 9,841 cutoff pairs, 692 residue
frequencies on 16,368 odd labels and 16,849 binary cuts.
Neither the finite counts nor the Lean code verify a limit theorem.

## A density-free short-word estimate

[Short words](SHORT_WORDS.md) uses two cutoffs in the total
length of a gap word. Tilt the geometric letter law and take
an inverse power of the distance between the least odd trit
representative and the real offset. For the longer cutoff the
sum tends to that inverse power summed over odd failures, with
exponentially summable upward variation. The shorter cutoff has
the same limit restricted to escaping starts, with summable
shortfall at power two. These statements need no real density
or arrival-time hypothesis. The vanishing estimate is open.

SignedMesh.lean checks the uncapped clock, capture by the
longer cutoff and the no-return inequality for its indicator.
For a finite comparison use

    python -X utf8 -B research/lichtman-sieve/check_short_words.py

This covers 4,110 longer words including 953 shorter words,
12,330 rational tilted identities, and 172,764 instances of the
no-return inequality.

Sections 4–6 of Short words add a second filter to the longer
list. Every escaping path retains at least $1/16$ in the product
of $3x/(3x+1)$ over its odd departures. Thus the real-offset
cutoff $16B\le15\cdot2^t y$ detects escape with an exponentially
small upper error just as for the larger list. Its opposite,
together with exclusion of a finite verified set of endpoints,
certifies a genuine nonstandard cycle. No such witness is known.

    python -X utf8 -B research/lichtman-sieve/check_survival.py

This script verifies first descent below $2^{20}$ and a rational
upper bound for the sum of reciprocals of odd states at or above
that threshold on any simple path. The path argument and estimates
past the finite calculation are written proofs. Lean checks the
algebraic identity and no-return comparison for the new filter.

At the higher floor $2^{68}$ the same certificate gives a
stronger restriction in [Short words §7](SHORT_WORDS.md).
On any forward-invariant set where T acts injectively, the
combined base-two logarithmic loss of all odd states above
that floor is less than one. For any finite family of distinct
cycles above the floor, the sum of their shortcut periods is
the ceiling of $\log_2 3$ times the sum of their odd counts.
Applying that conclusion to every nonstandard cycle uses the
external computational input specified in §7.
